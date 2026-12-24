// 특판 매출 (3단계 2번 묶음: uBM451, 453~458). 업무 DB에서 읽는다.
// 납품(state_flag 2)과 반입(4)을 완료일로 센다. 원본처럼 biz_style '2'인 매출처는 뺀다.
// 원본의 "전 지점" 조회는 명세를 전표번호만으로 결합해 지점끼리 섞일 수 있었다. 지점코드까지 맞춘다
import { z } from 'zod';
import { ratio, type Row, type ScreenId } from '../shared/screens.ts';
import { requireBranch, type User } from './auth.ts';
import type { Params } from './db/source.ts';
import { base, branchCond, code, define, period, text, type Report } from './report-kit.ts';
import { PUBNAME, s } from './reports-purchase.ts';

const n = (v: unknown) => Number(v ?? 0);
const dashed = (v: unknown) => {
  const d = s(v);
  return d.length === 8 ? `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}` : d.length === 6 ? `${d.slice(0, 4)}-${d.slice(4, 6)}` : d;
};
const check = (user: User, p: { branch: string }) => requireBranch(user, p.branch, { allowAll: true });
const at = (p: { branch: string; from: string; to: string }, extra: Params = {}): Params => ({ ...base(p), branchCode: p.branch, ...extra });
/** 특판 대상 매출처(원본 조건) */
const shown = (column: string) => `exists (select 1 from biz x where x.bizcode = ${column} and x.biz_style <> '2')`;
const PAID = 'cash_money + online_money + card_money + coupon_money + dc_money';

/** 일자별 매출·반입·수금 줄. `key`는 묶는 값(일자, 월, 매출처) */
const movements = (branch: string, range: (column: string) => string) => {
  const where = branchCond(branch);
  return `
  select complete_date as day, bizcode, case when state_flag = '2' then 1 else 0 end as out_cnt,
         case when state_flag = '2' then out_totalmoney else 0 end as out_money, case when state_flag = '4' then 1 else 0 end as in_cnt,
         case when state_flag = '4' then in_totalmoney else 0 end as in_money, 0 as bill_cnt, 0 as bill_money, 0 as fee_money
  from delivery where ${where}state_flag in ('2', '4') and ${range('complete_date')} and ${shown('delivery.bizcode')}
  union all
  select bill_date as day, bizcode, 0, 0, 0, 0, 1, ${PAID}, fee
  from bill where ${where}${range('bill_date')} and ${shown('bill.bizcode')}`;
};
const MOVE_FIELDS = ['out_cnt', 'out_money', 'in_cnt', 'in_money', 'bill_cnt', 'bill_money', 'fee_money'];
const MOVE_SUMS = MOVE_FIELDS.map((f) => `sum(m.${f}) as ${f}`).join(', ');
const moveRow = (r: Row): Row => ({ ...r, key: s(r.k), day: dashed(r.k), sales: n(r.out_money) - n(r.in_money) });

/** 일자·월 요약 */
function summary(screen: ScreenId, name: string, key: string) {
  return { [name]: define(screen, period({ branch: code }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select ${key} as k, ${MOVE_SUMS} from (${movements(p.branch, (c) => `${c} between :fromDate and :toDate`)}) m
       group by ${key} order by k`,
      at(p),
    );
    return rows.map(moveRow);
  }) };
}

/** 매입처·매출처·출판사별 매출내역(uBM455~457). `carryin_flag` 0 납품, 1 반입 */
const OUT = "case when d.carryin_flag = '0' then";
const IN = "case when d.carryin_flag = '1' then";
const LINE_SUMS = `
  sum(${OUT} d.deli_ea else 0 end) as deli_ea, sum(${IN} d.deli_ea else 0 end) as return_ea,
  sum(${OUT} d.price * d.deli_ea else 0 end) as list_out, sum(${IN} d.price * d.deli_ea else 0 end) as list_in,
  sum(${OUT} d.offercost * d.deli_ea else 0 end) as offer_out, sum(${IN} d.offercost * d.deli_ea else 0 end) as offer_in,
  sum(${OUT} d.price * d.buyrate * d.deli_ea * 0.01 else 0 end) as buy_out, sum(${IN} d.price * d.buyrate * d.deli_ea * 0.01 else 0 end) as buy_in`;
const LINES = 'delivery h join deliveryde d on d.branchcode = h.branchcode and d.deli_no = h.deli_no';
const lineWhere = (branch: string) =>
  `${branchCond(branch, 'h.branchcode')}h.complete_date between :fromDate and :toDate and h.state_flag in ('2', '4') and ${shown('h.bizcode')}`;

/** 정가 기준(456) 또는 공급가 기준(455, 457)의 금액 열 */
function amounts(r: Row, byList: boolean): Row {
  const sales = n(r.offer_out) - n(r.offer_in);
  const buy = n(r.buy_out) - n(r.buy_in);
  return {
    key: s(r.k), name: s(r.name), deli_ea: n(r.deli_ea), deli_money: n(byList ? r.list_out : r.offer_out),
    return_ea: n(r.return_ea), return_money: n(byList ? r.list_in : r.offer_in),
    discount: (n(r.list_out) - n(r.offer_out)) - (n(r.list_in) - n(r.offer_in)),
    sale_ea: n(r.deli_ea) - n(r.return_ea), sale_money: sales, buy_money: buy, rate: ratio(buy, sales),
  };
}

function byOwner(screen: 'bm455' | 'bm456' | 'bm457', key: string, name: string, join: string) {
  return { [screen]: define(screen, period({ branch: code }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select ${key} as k, ${name} as name, ${LINE_SUMS} from ${LINES} ${join}
       where ${lineWhere(p.branch)} group by ${key}, ${name} order by name, k`,
      at(p),
    );
    return rows.map((r) => amounts(r, screen === 'bm456'));
  }) };
}
const bizJoin = (column: string) => `left join biz z on z.bizcode = ${column}`;
const BIZ = (column: string) => `coalesce(nullif(z.name, ''), ${column})`;

export const SPECIAL_REPORTS: Record<string, Report> = {
  // ── uBM451 기간별 매출현황: 매출처별 미수금. 원본처럼 거래가 없는 매출처도 보인다 ──
  'bm451': define('bm451', period({ branch: code }), async (source, user, p) => {
    check(user, p);
    const where = branchCond(p.branch);
    const before = (column: string) => `${column} < :fromDate`;
    const during = (column: string) => `${column} between :fromDate and :toDate`;
    const rows = await source.query(
      `select b.bizcode, b.name,
              coalesce(j.money, 0) + coalesce(p2.money, 0) - coalesce(p3.money, 0) as pmoney,
              coalesce(p4.omoney, 0) as omoney, coalesce(p4.imoney, 0) as imoney,
              coalesce(p5.money1, 0) as money1, coalesce(p5.money2, 0) as money2, coalesce(p6.smoney, 0) as smoney
       from biz b
       left join (select bizcode, sum(money) as money from delivery_jank where ${where}1 = 1 group by bizcode) j on j.bizcode = b.bizcode
       left join (select bizcode, sum(out_totalmoney - in_totalmoney) as money from delivery
                  where ${where}${before('complete_date')} and state_flag in ('2', '4') group by bizcode) p2 on p2.bizcode = b.bizcode
       left join (select bizcode, sum(${PAID} + fee) as money from bill where ${where}${before('bill_date')} group by bizcode) p3
                 on p3.bizcode = b.bizcode
       left join (select bizcode, sum(out_totalmoney) as omoney, sum(in_totalmoney) as imoney from delivery
                  where ${where}${during('complete_date')} and state_flag in ('2', '4') group by bizcode) p4 on p4.bizcode = b.bizcode
       left join (select bizcode, sum(${PAID}) as money1, sum(fee) as money2 from bill where ${where}${during('bill_date')} group by bizcode) p5
                 on p5.bizcode = b.bizcode
       left join (select h.bizcode, sum(case when h.state_flag = '2' then 1 else -1 end * d.deli_ea * d.price * d.buyrate * 0.01) as smoney
                  from ${LINES} where ${branchCond(p.branch, 'h.branchcode')}${during('h.complete_date')} and h.state_flag in ('2', '4')
                  group by h.bizcode) p6 on p6.bizcode = b.bizcode
       where b.biz_div = '2' and b.biz_style <> '2'
       order by b.name, b.bizcode`,
      at(p),
    );
    return rows.map((r): Row => {
      const sales = n(r.omoney) - n(r.imoney);
      return {
        bizcode: s(r.bizcode), name: s(r.name), pmoney: n(r.pmoney), omoney: n(r.omoney), imoney: n(r.imoney), sales,
        money1: n(r.money1), money2: n(r.money2), balance: n(r.pmoney) + sales - n(r.money1) - n(r.money2),
        smoney: n(r.smoney), rate: ratio(n(r.smoney), sales),
      };
    });
  }),

  // ── uBM453 매출일보, uBM454 매출월보 ──
  ...summary('bm453', 'bm453', 'm.day'),
  'bm453/lines': define('bm453', period({ branch: code }), async (source, user, p) => {
    check(user, p);
    // from = to = 고른 날
    const rows = await source.query(
      `select m.bizcode as k, ${BIZ('m.bizcode')} as name, ${MOVE_SUMS}
       from (${movements(p.branch, (c) => `${c} between :fromDate and :toDate`)}) m ${bizJoin('m.bizcode')}
       group by m.bizcode, ${BIZ('m.bizcode')} order by name, k`,
      at(p),
    );
    return rows.map((r) => ({ ...r, key: s(r.k), name: s(r.name), sales: n(r.out_money) - n(r.in_money) }));
  }),
  ...summary('bm454', 'bm454', 'substr(m.day, 1, 6)'),
  ...summary('bm454', 'bm454/days', 'm.day'),

  // ── uBM455 매입처별, 456 매출처별, 457 출판사별 ──
  ...byOwner('bm455', 'd.bizcode', BIZ('d.bizcode'), bizJoin('d.bizcode')),
  ...byOwner('bm456', 'h.bizcode', BIZ('h.bizcode'), bizJoin('h.bizcode')),
  ...byOwner('bm457', "coalesce(g.pubcode, '-')", PUBNAME, 'left join goods g on g.goodscode = d.goodscode left join pub p on p.pubcode = g.pubcode'),

  // ── uBM458 상품별 매출현황. 원본처럼 목록의 수량에는 반입 수량도 더한다 ──
  'bm458': define('bm458', period({ branch: code, goods: text }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select d.goodsname, d.goodscode, d.pubname, d.price, sum(d.deli_ea) as deli_ea
       from ${LINES}
       where ${lineWhere(p.branch)} ${p.goods.trim() ? "and d.goodsname like '%' || :goods || '%'" : ''}
       group by d.goodsname, d.goodscode, d.pubname, d.price
       order by d.goodsname, d.pubname, d.price desc, d.goodscode`,
      at(p, { goods: p.goods }),
    );
    return rows.map((r) => ({ ...r, goodscode: s(r.goodscode), price: n(r.price), deli_ea: n(r.deli_ea) }));
  }),
  'bm458/lines': define('bm458', period({ branch: code, goodscode: z.string().regex(/^\w{1,13} *$/) }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select h.complete_date, ${BIZ('h.bizcode')} as name, d.price, d.offerrate, d.offercost, h.state_flag, d.deli_ea
       from ${LINES} ${bizJoin('h.bizcode')}
       where ${lineWhere(p.branch)} and d.goodscode in (:goodscode, rpad(:goodscode, 13, ' '))
       order by h.complete_date, name`,
      at(p, { goodscode: p.goodscode }),
    );
    return rows.map((r) => {
      const out = s(r.state_flag) === '2';
      const ea = n(r.deli_ea);
      return {
        complete_date: dashed(r.complete_date), name: s(r.name), price: n(r.price), offerrate: n(r.offerrate), offercost: n(r.offercost),
        deli_ea: out ? ea : 0, deli_money: out ? n(r.offercost) * ea : 0, return_ea: out ? 0 : ea, return_money: out ? 0 : n(r.offercost) * ea,
      };
    });
  }),
};
