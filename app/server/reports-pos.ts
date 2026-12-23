// 1단계 2번 묶음: 전표(sale·tsale) 화면. 업무 DB에서 바로 조회한다(1년 조회도 5초 안, 계획서 6.4).
import { z } from 'zod';
import { ALL_BRANCHES, type Row, type ScreenId } from '../shared/screens.ts';
import { requireBranch } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';
import { base, branchCond, code, define, period, type Report } from './report-kit.ts';

const SALE = '(select * from sale union all select * from tsale)';
const where = (branch: string, col = 'branchcode') => `${branchCond(branch, col)}`;
const n = (v: unknown) => Number(v ?? 0);
const ymdDash = (v: unknown) => String(v ?? '').replace(/^(\d{4})(\d{2})(\d{2}).*$/, '$1-$2-$3');
const hms = (v: unknown) => String(v ?? '').replace(/^(\d{2})(\d{2})(\d{2}).*$/, '$1:$2:$3');

const oneBranch = period({ branch: code });
const withPos = period({ branch: code, posNo: code.optional() });
const oneSale = period({ branch: code, posNo: code, salecode: code });

// ── 포스별 정산현황 (uBM552, uBM572): 행이 항목, 열이 포스 ──
/** pos_no 4~5번째 자리 → 포스 순번(원본 case 문) */
const POS_SLOT: Record<string, number> = { '11': 1, '21': 2, '12': 2, '31': 3, '41': 4, '51': 5 };

/** [행 이름, 건수 필드, 금액(행 값 계산)] */
export type Item = [string, string | null, ((r: Row) => number) | null];
export const f = (name: string) => (r: Row) => n(r[name]);
const net = (a: string, b: string) => (r: Row) => n(r[a]) - n(r[b]);

export const HEAD: Item[] = [
  ['매출금액', 'sale_count', f('sale_money')],
  ['할인금액', 'dc_count', f('discount_money')],
  ['실매출액', 'sale_count', f('dc_money')],
  ['현금', 'cash_count', f('cash_net')],
  ['신용카드', 'card_count', f('card_net')],
  ['상품권', 'coupon_count', f('coupon_net')],
];
export const exchange = (suffix: '' | '2'): Item[] => [
  ['교환권', null, net(`exchange${suffix}_money`, `exchange${suffix}_repay`)],
  ['　회수', `exchange${suffix}_count`, f(`exchange${suffix}_money`)],
  ['　발행', `exchangerepay${suffix}_count`, f(`exchange${suffix}_repay`)],
];
export const mileage: Item[] = [
  ['적립금', null, net('mileage_money', 'mileage_repay')],
  ['　사용', 'mileage_count', f('mileage_money')],
  ['　환불', 'mileagerepay_count', f('mileage_repay')],
];
const ITEMS_552: Item[] = [
  ...HEAD, ...exchange(''), ...mileage,
  ['기프트', 'coupon1_count', f('coupon1_net')],
  ['모바일', 'coupon2_count', f('coupon2_net')],
  ['외상금액', 'credit_count', f('credit_money')],
];
export const ITEMS_572: Item[] = [
  ...HEAD,
  ['애경상품권', 'coupon4_count', f('coupon4_net')],
  ['롯데상품권', 'coupon5_count', f('coupon5_net')],
  ...exchange(''), ...exchange('2'), ...mileage,
  ['기프트', 'coupon1_count', f('coupon1_net')],
  ['간편 결제', 'easypay_count', f('easypay_net')],
  ['(모)문화상품', 'coupon2_count', f('coupon2_net')],
  // 원본은 '(모)해피머니' 행에 외상금액을 넣었다. 두 행 모두 0으로 표기한다(담당자 답변 2차 10번)
  ['(모)해피머니', null, () => 0],
  ['외상금액', null, () => 0],
];

const nonzero = (expr: string, as: string) => `count(case when ${expr} <> 0 then 1 end) as ${as}`;
const minus = (name: string, as = `${name}_net`) => `sum(${name}_money - ${name}_repay) as ${as}`;

/** 전표 합계 SQL. `key`로 묶고 `cond`로 거른다(포스별은 pos_no, 매장별은 branchcode) */
export function settlementSql(key: string, cond: string, is572: boolean) {
  const columns = [
    key, 'count(salecode) as sale_count', 'sum(sale_money) as sale_money', 'sum(dc_money) as dc_money',
    nonzero('cash_money', 'cash_count'), 'sum(cash_money - cash_repay - return_money) as cash_net',
    nonzero(is572 ? 'card_money' : 'card_money + easypay_money', 'card_count'),
    is572 ? 'sum(card_money - card_repay) as card_net' : 'sum(card_money - card_repay + easypay_money - easypay_repay) as card_net',
    nonzero('coupon_money', 'coupon_count'), minus('coupon'),
    ...(is572 ? ['', '2'] : ['']).flatMap((s) => [
      nonzero(`exchange${s}_money`, `exchange${s}_count`), nonzero(`exchange${s}_repay`, `exchangerepay${s}_count`),
      `sum(exchange${s}_money) as exchange${s}_money`, `sum(exchange${s}_repay) as exchange${s}_repay`,
    ]),
    nonzero('mileage_money', 'mileage_count'), nonzero('mileage_repay', 'mileagerepay_count'),
    'sum(mileage_money) as mileage_money', 'sum(mileage_repay) as mileage_repay',
    nonzero('coupon1_money', 'coupon1_count'), minus('coupon1'),
    nonzero('coupon2_money', 'coupon2_count'), minus('coupon2'),
    ...(is572
      ? [nonzero('easypay_money', 'easypay_count'), minus('easypay'), nonzero('coupon4_money', 'coupon4_count'), minus('coupon4'),
         nonzero('coupon5_money', 'coupon5_count'), minus('coupon5')]
      : []),
    nonzero('credit_money', 'credit_count'), 'sum(credit_money) as credit_money',
    nonzero('sale_money - dc_money', 'dc_count'), 'sum(sale_money - dc_money) as discount_money',
  ];
  return `select ${columns.join(', ')} from ${SALE} s
    where ${cond}sale_date between :fromDate and :toDate and cancel_flag = '0'
    group by ${key}`;
}

export function pivotByPos(rows: Row[], items: Item[]): Row[] {
  return items.map(([label, countField, amount]) => {
    const out: Row = { item: label };
    let totalCount = 0;
    let totalAmount = 0;
    for (let slot = 1; slot <= 5; slot++) {
      const mine = rows.filter((r) => POS_SLOT[String(r.pos_no).slice(3, 5)] === slot);
      const count = countField ? mine.reduce((a, r) => a + n(r[countField]), 0) : 0;
      const money = amount ? mine.reduce((a, r) => a + amount(r), 0) : 0;
      out[`c${slot}`] = amount ? count : null;
      out[`m${slot}`] = amount ? money : null;
      totalCount += count;
      totalAmount += money;
    }
    out.ct = amount ? totalCount : null;
    out.mt = amount ? totalAmount : null;
    return out;
  });
}

// ── 시간대별 정산현황 (uBM574) ──
const HOURS = ['10:00 이전', '10시~11시', '11시~12시', '12시~13시', '13시~14시', '14시~15시', '15시~16시', '16시~17시',
  '17시~18시', '18시~19시', '19시~20시', '20시~21시', '21시~22시', '22시 이후'];
const hourSlot = (hour: number) => (hour <= 9 ? 0 : hour >= 22 ? 13 : hour - 9);
const HOUR_FIELDS = ['sale_count', 'cash_money', 'card_money', 'coupon_money', 'mileage_money', 'exchange_money',
  'coupon1_money', 'coupon2_money', 'easypay_money', 'sale_money', 'discount_money', 'dc_money'];

// ── 상품 단위 내역 (uBM556~559) ──
/** 전표(sale)와 명세(salede)를 이은 것. 원본처럼 현재·이전 자료를 각각 이어 합친다 */
const lines = (extra: string, branch: string) =>
  ['', 't']
    .map(
      (t) => `select sd.sale_date, s.sale_time, s.pos_no, s.emp_no, sd.goodscode, sd.goodsname, sd.goods_price, sd.price,
                     sd.dc_price, sd.ea, sd.sale_money
              from ${t}sale s join ${t}salede sd
                on s.branchcode = sd.branchcode and s.pos_no = sd.pos_no and s.salecode = sd.salecode
              where ${where(branch, 'sd.branchcode')}sd.sale_date between :fromDate and :toDate and ${extra}`,
    )
    .join(' union all ');

const lineParams = (p: { from: string; to: string; branch: string; posNo?: string }): Params => ({
  ...base(p), branchCode: p.branch, posNo: p.posNo ?? '',
});
const posFilter = (posNo?: string) => (posNo ? 'and l.pos_no = :posNo' : '');
const stamp = (r: Row): Row => ({ ...r, sale_date: ymdDash(r.sale_date), sale_time: hms(r.sale_time) });

/** 반품(2)·임시(3)·취소(4) 내역. 정가 등 상품 기준정보와 이어진 것만 나온다(원본과 같음) */
const lineReport = (source: DataSource, flag: string, p: { from: string; to: string; branch: string; posNo?: string }, order: string) =>
  source.query(
    `select l.*, p.name as pubname, g.writer, em.name as emp_name
     from (${lines(`sd.salediv_flag = '${flag}'`, p.branch)}) l
     join goods g on g.goodscode = l.goodscode join pub p on p.pubcode = g.pubcode
     join employeemanage em on em.emp_no = l.emp_no
     where 1 = 1 ${posFilter(p.posNo)}
     order by ${order}`,
    lineParams(p),
  );

// ── 시간대별 판매현황 (uBM554): 전표 목록과 명세. 회원 테이블을 읽으므로 업무 DB에서만 조회한다 ──
function saleList(screen: ScreenId): Report {
  return define(screen, period({ branch: code, posNo: code }), async (source, user, p) => {
    requireBranch(user, p.branch);
    const rows = await source.query(
      `select s.sale_time, s.pos_no, s.salecode, s.cancel_flag, s.sale_money, s.dc_money, s.cash_money, s.card_money,
              s.coupon_money, s.exchange_money, s.mileage_money, s.coupon1_money, s.coupon2_money, s.easypay_money, s.easypay_repay,
              s.cash_repay, s.card_repay, s.coupon_repay, s.exchange_repay, s.mileage_repay, s.coupon1_repay, s.coupon2_repay,
              s.return_money, s.mem_no, em.name as emp_name, m.name as membername
       from ${SALE} s
       left join employeemanage em on em.emp_no = s.emp_no
       left join membermanage m on m.mem_no = s.mem_no
       where s.branchcode = :branchCode and s.pos_no = :posNo and s.sale_date between :fromDate and :toDate
       order by s.sale_date, s.salecode`,
      { ...base(p), branchCode: p.branch, posNo: p.posNo },
    );
    return rows.map((r) => ({
      ...r,
      sale_time: hms(r.sale_time),
      discount: n(r.sale_money) - n(r.dc_money),
      tone: String(r.cancel_flag) === '1' ? 'red' : null,
    }));
  });
}

const SALE_DIV: Record<string, string> = { '2': '반품', '3': '임시', '4': '취소' };

function saleItems(screen: ScreenId): Report {
  return define(screen, oneSale, async (source, user, p) => {
    requireBranch(user, p.branch);
    const one = (t: string) => `select salede_index, goodscode, goodsname, ea, price, dc_price, sale_money, salediv_flag
      from ${t}salede where branchcode = :branchCode and pos_no = :posNo and salecode = :salecode`;
    const rows = await source.query(
      `select s.goodsname, s.ea, s.price, s.dc_price, s.sale_money, s.salediv_flag, g.writer, p.name as pubname
       from (${one('')} union all ${one('t')}) s
       left join goods g on g.goodscode = s.goodscode left join pub p on p.pubcode = g.pubcode
       order by s.salede_index`,
      { branchCode: p.branch, posNo: p.posNo, salecode: p.salecode },
    );
    return rows.map((r) => {
      const flag = String(r.salediv_flag).trim();
      const bundle = n(r.sale_money) === 0 && n(r.dc_price) === 0;
      return {
        ...r,
        discount: n(r.price) !== 0 && n(r.dc_price) !== 0 ? (n(r.price) - n(r.dc_price)) * n(r.ea) : 0,
        note: bundle ? '묶음' : (SALE_DIV[flag] ?? ''),
        // 취소 줄은 합계에서 빼고 빨갛게 표시한다
        nosum: flag === '4' ? 1 : null,
        tone: flag === '4' ? 'red' : null,
      };
    });
  });
}

function posList(screen: ScreenId): Report {
  return define(screen, z.object({ branch: code }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    if (p.branch === ALL_BRANCHES) return [];
    return source.query(`select pos_no, name, uni_no from posip where pos_no like :branchCode || '%' order by pos_no`, { branchCode: p.branch });
  });
}

// ── 카드 (uBM575) ──
/** 승인일시는 yymmddHHMMSS 문자열 */
const cardParams = (p: { from: string; to: string; branch: string }): Params => ({
  acceptFrom: `${p.from.slice(2)}000000`, acceptTo: `${p.to.slice(2)}999999`, branchCode: p.branch,
});
const cardRow = (r: Row, supply: number, vat: number): Row => ({
  cardname: String(r.inputname ?? '').trim(), inputcnt: n(r.inputcnt), supply, vat, taxfree: n(r.salemoney1),
  total: supply + vat + n(r.salemoney1),
});

export const POS_REPORTS: Record<string, Report> = {
  bm552: define('bm552', oneBranch, async (source, user, p) => {
    requireBranch(user, p.branch);
    return pivotByPos(await source.query(settlementSql('pos_no', where(p.branch), false), { ...base(p), branchCode: p.branch }), ITEMS_552);
  }),
  bm572: define('bm572', oneBranch, async (source, user, p) => {
    requireBranch(user, p.branch);
    return pivotByPos(await source.query(settlementSql('pos_no', where(p.branch), true), { ...base(p), branchCode: p.branch }), ITEMS_572);
  }),
  bm553: define('bm553', oneBranch, async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const sums = ['sale_money', 'dc_money', 'cash_money', 'coupon_money', 'exchange_money', 'mileage_money', 'coupon1_money',
      'coupon2_money', 'cash_repay', 'coupon_repay', 'exchange_repay', 'mileage_repay', 'coupon1_repay', 'coupon2_repay', 'return_money'];
    const rows = await source.query(
      `select pos_no, ${sums.map((c) => `sum(${c}) as ${c}`).join(', ')},
              sum(card_money + easypay_money) as card_money, sum(card_repay + easypay_repay) as card_repay
       from ${SALE} s where ${where(p.branch)}sale_date between :fromDate and :toDate
       group by pos_no order by pos_no`,
      { ...base(p), branchCode: p.branch },
    );
    return rows.map((r) => ({ ...r, discount: n(r.sale_money) - n(r.dc_money) }));
  }),
  'bm553/sales': saleList('bm553'),
  'bm553/items': saleItems('bm553'),
  bm554: saleList('bm554'),
  'bm554/items': saleItems('bm554'),
  'bm554/pos': posList('bm554'),
  bm555: define('bm555', oneBranch, async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const nets = ['coupon', 'exchange', 'mileage', 'coupon1', 'coupon2'].map((c) => `sum(${c}_money - ${c}_repay) as ${c}_money`);
    const rows = await source.query(
      `select sale_date, sum(sale_money) as sale_money, sum(dc_money) as dc_money,
              sum(cash_money - cash_repay - return_money) as cash_money,
              sum(card_money - card_repay + easypay_money - easypay_repay) as card_money, ${nets.join(', ')}
       from ${SALE} s where ${where(p.branch)}sale_date between :fromDate and :toDate
       group by sale_date order by sale_date`,
      { ...base(p), branchCode: p.branch },
    );
    return rows.map((r) => ({ ...r, sale_date: ymdDash(r.sale_date), discount: n(r.sale_money) - n(r.dc_money) }));
  }),
  bm574: define('bm574', oneBranch, async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const nets = ['card', 'easypay', 'coupon', 'exchange', 'mileage', 'coupon1', 'coupon2']
      .map((c) => `sum(${c}_money - ${c}_repay) as ${c}_money`);
    const rows = await source.query(
      `select substr(sale_time, 1, 2) as hh, count(distinct salecode) as sale_count, sum(sale_money) as sale_money,
              sum(dc_money) as dc_money, sum(cash_money - cash_repay - return_money) as cash_money,
              sum(sale_money - dc_money) as discount_money, ${nets.join(', ')}
       from ${SALE} s where ${where(p.branch)}sale_date between :fromDate and :toDate and cancel_flag = '0'
       group by substr(sale_time, 1, 2)`,
      { ...base(p), branchCode: p.branch },
    );
    if (!rows.length) return [];
    return HOURS.map((hour, slot) => {
      const mine = rows.filter((r) => hourSlot(Number(r.hh)) === slot);
      return { hour, ...Object.fromEntries(HOUR_FIELDS.map((c) => [c, mine.reduce((a, r) => a + n(r[c]), 0)])) };
    });
  }),
  bm556: define('bm556', oneBranch, async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const rows = await source.query(
      `select l.sale_date, p.name as pubname, g.name as goodsname, g.writer, l.goods_price, l.price, l.ea, l.goodscode, em.name as emp_name
       from (${lines("sd.salediv_flag in ('1', '2') and sd.goods_price <> sd.price", p.branch)}) l
       join goods g on g.goodscode = l.goodscode join pub p on p.pubcode = g.pubcode
       join employeemanage em on em.emp_no = l.emp_no
       order by l.sale_date, pubname, goodsname`,
      lineParams(p),
    );
    return rows.map((r) => ({ ...r, sale_date: ymdDash(r.sale_date) }));
  }),
  bm557: define('bm557', withPos, async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    return (await lineReport(source, '4', p, 'l.sale_date, l.pos_no, l.sale_time, pubname, l.goodsname')).map(stamp);
  }),
  'bm557/pos': posList('bm557'),
  bm558: define('bm558', withPos, async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const rows = await lineReport(source, '2', p, 'l.sale_date, l.pos_no, l.sale_time, pubname, l.goodsname');
    // 반품은 음수로 저장되어 있어 부호를 바꿔 보인다
    return rows.map((r) => ({ ...stamp(r), ea: 0 - n(r.ea), sale_money: 0 - n(r.sale_money) }));
  }),
  'bm558/pos': posList('bm558'),
  bm559: define('bm559', withPos, async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const rows = await source.query(
      `select l.*, em.name as emp_name
       from (${lines("sd.salediv_flag = '3'", p.branch)}) l
       left join employeemanage em on em.emp_no = l.emp_no
       where 1 = 1 ${posFilter(p.posNo)}
       order by l.sale_date, l.pos_no, l.sale_time, l.goodsname`,
      lineParams(p),
    );
    return rows.map(stamp);
  }),
  'bm559/pos': posList('bm559'),
  bm575: define('bm575', oneBranch, async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    // 부가세가 없는 승인은 공급가액에서 1.1로 나눠 계산한다(원본 SQL)
    const signed = (c: string) => `sum(case when workflag = 'D1' then ${c} when workflag = 'D4' then -1 * ${c} end)`;
    const rows = await source.query(
      `select inputcode, inputname, inputcnt, salemoney1, salemoney2, salemoney3 from (
         select inputcode, inputname, count(inputcode) as inputcnt, ${signed('salemoney1')} as salemoney1,
                ${signed('supply')} as salemoney2, ${signed('vat')} as salemoney3
         from (select /*+ full(sale_cards) */ inputcode, inputname, workflag, salemoney1,
                      case when salemoney3 = 0 then case when salemoney2 = 0 then 0 else trunc(salemoney2 * 10 / 11) end else salemoney2 end as supply,
                      case when salemoney3 = 0 then salemoney2 - trunc(salemoney2 * 10 / 11) else salemoney3 end as vat
               from sale_cards
               where ${where(p.branch)}acceptdate between :acceptFrom and :acceptTo and workflag in ('D1', 'D4')) c
         group by inputcode, inputname) t
       where salemoney1 + salemoney2 + salemoney3 <> 0
       order by inputcode`,
      cardParams(p),
    );
    return rows.map((r) => cardRow(r, n(r.salemoney2), n(r.salemoney3)));
  }),
  'bm575/cash': define('bm575', oneBranch, async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const signed = (c: string) => `sum(case when workflag = 'B1' then ${c} when workflag = 'B2' then -1 * ${c} end)`;
    const receipts = `${where(p.branch)}acceptdate between :acceptFrom and :acceptTo and workflag in ('B1', 'B2')`;
    const issued = await source.query(
      `select /*+ full(sale_cards) */ '01' as inputcode, '현금(소득공제)' as inputname, count(cardname) as inputcnt,
              ${signed('salemoney1')} as salemoney1, ${signed('salemoney2')} as salemoney2, ${signed('salemoney3')} as salemoney3
       from sale_cards where ${receipts} group by inputcode, inputname`,
      cardParams(p),
    );
    // 영수증을 발급하지 않은 현금·상품권 전표
    const rest = await source.query(
      `select '02' as inputcode, '현금(소득공제 제외)' as inputname, count(salecode) as inputcnt,
              sum(salemoney1) as salemoney1, 0 as salemoney2, 0 as salemoney3
       from (select branchcode, pos_no, salecode,
                    (cash_money - cash_repay - return_money + coupon_money + coupon2_money - coupon_repay - coupon2_repay) as salemoney1
             from sale where ${where(p.branch)}sale_date between :fromDate and :toDate) s
       where salemoney1 <> 0 and not exists (
         select 1 from sale_cards c where c.acceptdate between :acceptFrom and :acceptTo and c.workflag in ('B1', 'B2')
           and c.branchcode = s.branchcode and c.pos_no = s.pos_no and c.salecode = s.salecode)`,
      { ...cardParams(p), ...base(p) },
    );
    return [...issued, ...rest.filter((r) => n(r.inputcnt) > 0)].map((r) => {
      const supply = n(r.salemoney2);
      const vat = n(r.salemoney3);
      const net = Math.trunc((supply * 10) / 11); // ÷1.1. 그대로 나누면 11000이 9999가 된다
      if (supply !== 0 && vat === 0) return cardRow(r, net, supply - net);
      return cardRow(r, supply, vat);
    });
  }),
};
