// 재고 시제·조사·조정·로스 (2단계 7번 묶음: uBM954, 955, 956, 923, 931, 977, 978). 모두 업무 DB에서 읽고 조회만 한다.
// (uBM956의 "주매입처로변경"·"매입처변경"·"매입율변경"은 만들지 않는다)
import { z } from 'zod';
import { ALL_BRANCHES, type Row } from '../shared/screens.ts';
import type { User } from './auth.ts';
import type { Params } from './db/source.ts';
import { base, code, define, period, text, type Report } from './report-kit.ts';
import { at, BUYDIV, check, PUBNAME, s } from './reports-purchase.ts';

const n = (v: unknown) => Number(v ?? 0);
const dashed = (v: unknown) => {
  const d = s(v);
  return d.length === 8 ? `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}` : d;
};
const QTY = 's.commit_ea + s.sellout_ea + s.cashbuy_ea';

/** 시제현황(uBM954, 955): 도서의 현재고를 매입처·출판사 × 지점으로. 전 지점 권한이 없으면 허용 지점만 */
function branchTable(user: User, p: { name: string }, key: { code: string; name: string; join: string; cond: string }) {
  const everything = user.branches.some((b) => b.code === ALL_BRANCHES);
  const own: Params = everything ? {} : Object.fromEntries(user.branches.map((b, i) => [`br${i}`, b.code]));
  const cond = [
    !everything && `s.branchcode in (${Object.keys(own).map((k) => `:${k}`).join(', ')})`,
    p.name.trim() && `${key.name} like '%' || :name || '%'`,
    key.cond,
  ].filter(Boolean).map((c) => `and ${c}`).join(' ');
  const branchName = "coalesce(nullif(r.nickname, ''), r.name)";
  return {
    sql: `select s.branchcode, ${branchName} as branchname, ${key.code} as code, ${key.name} as name,
                 sum(${QTY}) as ea, sum((${QTY}) * g.price * s.buy_rate * 0.01) as money
          from stock s join goods g on g.goodscode = s.goodscode ${key.join}
          left join branch r on r.branchcode = s.branchcode
          where g.book_or_not = '1' and ${QTY} <> 0 ${cond}
          group by s.branchcode, ${branchName}, ${key.code}, ${key.name}
          order by name, code, s.branchcode`,
    params: { ...own, name: p.name },
  };
}
const longRow = (r: Row): Row => ({ ...r, branchcode: s(r.branchcode), code: s(r.code), ea: n(r.ea), money: n(r.money) });

/** 조사 구분(원본 콤보): 1 매입처별, 2 출판사별 */
const checkDiv = z.enum(['1', '2']);
const CHECK_TEXT: Record<string, string> = { '1': '매입처별', '2': '출판사별', '3': '상품별', '4': '전체' };
const surveyMoney = (column: string) => `sum(sd.buy_rate * 0.01 * sd.${column} * g.price) as ${column.replace('_ea', '_money')}`;
const SURVEY_SUMS = ['stock_ea', 'real_ea', 'differ_ea'].flatMap((c) => [`sum(sd.${c}) as ${c}`, surveyMoney(c)]).join(', ');

const lossQuery = z.object({ branch: code, goodsName: text });
const COST = 'price * buy_rate * 0.01';
const LOSS_COLUMNS = `goodscode, goodsname, bizname, pubname, price, buy_rate, silsa_quty, stock_quty + sale_quty as stock_ea, loss_quty,
  ${COST} as buy_cost, (${COST}) * loss_quty as loss_money`;
const lossRow = (r: Row): Row => ({ ...r, goodscode: s(r.goodscode) });

export const STOCK2_REPORTS: Record<string, Report> = {
  // ── uBM954 매입처별 / 955 출판사별 재고시제 ──
  'bm954': define('bm954', z.object({ name: text }), async (source, user, p) => {
    // 954는 원본대로 매입처가 정해지지 않은 재고('00000')를 뺀다. 955는 빼지 않는다
    const q = branchTable(user, p, {
      code: 's.bizcode', name: "coalesce(nullif(z.name, ''), s.bizcode)",
      join: 'left join biz z on z.bizcode = s.bizcode', cond: "s.bizcode <> '00000'",
    });
    return (await source.query(q.sql, q.params)).map(longRow);
  }),
  'bm955': define('bm955', z.object({ name: text }), async (source, user, p) => {
    const q = branchTable(user, p, { code: "coalesce(g.pubcode, '-')", name: PUBNAME, join: 'left join pub p on p.pubcode = g.pubcode', cond: '' });
    return (await source.query(q.sql, q.params)).map(longRow);
  }),

  // ── uBM956 주매입처 재고시제: 주매입처의 출판사 → 도서 → 매입처별 재고 ──
  // 원본대로 출판사 금액은 위탁+매절+현매, 도서·상세는 위탁+현매(수량)와 반품·납품예정까지의 금액이다
  'bm956': define('bm956', z.object({ branch: code, bizCode: code }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      // 현재고가 있는 도서부터 모아 결합한다. 힌트가 없으면 출판사가 많은 주매입처에서 30초를 넘겼다(개발DB).
      // 그래서 현재고(위탁+매절+현매)가 0인 줄만 가진 출판사는 목록에 없다
      `select /*+ leading(x g mb p) use_hash(g mb p) */ p.pubcode, p.name as pubname, sum(x.amount * g.price * 0.01) as stock_money
       from (select /*+ no_merge */ s.goodscode, sum((${QTY}) * s.buy_rate) as amount from stock s
             where s.branchcode = :branchCode and ${QTY} <> 0
             group by s.goodscode) x
       join goods g on g.goodscode = x.goodscode and g.book_or_not = '1'
       join main_biz mb on mb.pubcode = g.pubcode and mb.branchcode = :branchCode and mb.bizcode = :bizCode
       join pub p on p.pubcode = mb.pubcode
       group by p.pubcode, p.name
       order by pubname, p.pubcode`,
      { branchCode: p.branch, bizCode: p.bizCode },
    );
    return rows.map((r) => ({ ...r, pubcode: s(r.pubcode) }));
  }),
  'bm956/books': define('bm956', z.object({ branch: code, pubCode: code }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select g.goodscode, g.name as goodsname, g.writer, g.price, sum(s.commit_ea + s.cashbuy_ea) as stock_ea,
              sum(s.return_ea) as return_ea, sum(s.deli_ea) as deli_ea,
              sum((s.commit_ea + s.cashbuy_ea + s.return_ea + s.deli_ea) * g.price * s.buy_rate * 0.01) as stock_money
       from stock s join goods g on g.goodscode = s.goodscode
       where s.branchcode = :branchCode and g.pubcode = :pubCode
         and not (s.commit_ea = 0 and s.sellout_ea = 0 and s.cashbuy_ea = 0 and s.return_ea = 0 and s.deli_ea = 0)
       group by g.goodscode, g.name, g.writer, g.price
       order by goodsname, g.writer, g.price desc, g.goodscode`,
      { branchCode: p.branch, pubCode: p.pubCode },
    );
    return rows.map((r) => ({ ...r, goodscode: s(r.goodscode), total_ea: n(r.stock_ea) + n(r.return_ea) + n(r.deli_ea) }));
  }),
  'bm956/stock': define('bm956', z.object({ branch: code, goodscode: z.string().regex(/^\w{1,13} *$/) }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select coalesce(nullif(z.name, ''), s.bizcode) as bizname, s.buydiv_flag, s.buy_rate, g.price * s.buy_rate * 0.01 as goods_cost,
              s.commit_ea + s.cashbuy_ea as stock_ea, s.return_ea, s.deli_ea,
              (s.commit_ea + s.cashbuy_ea + s.return_ea + s.deli_ea) * g.price * s.buy_rate * 0.01 as stock_money
       from stock s join goods g on g.goodscode = s.goodscode left join biz z on z.bizcode = s.bizcode
       where s.branchcode = :branchCode and s.goodscode in (:goodscode, rpad(:goodscode, 13, ' '))
       order by bizname, s.buydiv_flag, s.buy_rate`,
      { branchCode: p.branch, goodscode: p.goodscode },
    );
    return rows.map((r) => ({
      ...r, buydiv_text: BUYDIV[s(r.buydiv_flag)] ?? '', total_ea: n(r.stock_ea) + n(r.return_ea) + n(r.deli_ea),
    }));
  }),

  // ── uBM923 재고조사 현황 ──
  'bm923': define('bm923', period({ branch: code, checkDiv }), async (source, user, p) => {
    check(user, p);
    const join = p.checkDiv === '1' ? 'left join biz o on o.bizcode = sd.pubbiz_code' : 'left join pub o on o.pubcode = sd.pubbiz_code';
    const name = "coalesce(nullif(o.name, ''), sd.pubbiz_code)";
    const rows = await source.query(
      `select sd.deci_date, sd.reg_date, sd.reg_index, sd.pubbiz_code, ${name} as name, ${SURVEY_SUMS}
       from stock_decision sd join goods g on g.goodscode = sd.goodscode ${join}
       where sd.branchcode = :branchCode and sd.deci_date between :fromDate and :toDate and sd.check_div = :checkDiv
       group by sd.deci_date, sd.reg_date, sd.reg_index, sd.pubbiz_code, ${name}
       order by name, sd.deci_date, sd.reg_date, sd.reg_index`,
      at(p, { checkDiv: p.checkDiv }),
    );
    return rows.map((r) => ({
      ...r, deci_key: s(r.deci_date), reg_key: s(r.reg_date), pubbiz_code: s(r.pubbiz_code),
      deci_date: dashed(r.deci_date), reg_date: dashed(r.reg_date),
    }));
  }),
  'bm923/lines': define('bm923', z.object({ branch: code, checkDiv, deciKey: code, regKey: code, regIndex: code, pubbizCode: code }), async (source, user, p) => {
    check(user, p);
    return source.query(
      `select coalesce(g.name, sd.goodscode) as goodsname, ${PUBNAME} as pubname, g.writer, g.price, ${SURVEY_SUMS}
       from stock_decision sd join goods g on g.goodscode = sd.goodscode left join pub p on p.pubcode = g.pubcode
       where sd.branchcode = :branchCode and sd.deci_date = :deciKey and sd.reg_date = :regKey and sd.reg_index = :regIndex
         and sd.check_div = :checkDiv and sd.pubbiz_code = :pubbizCode
       group by coalesce(g.name, sd.goodscode), ${PUBNAME}, g.writer, g.price
       order by goodsname, pubname, g.writer`,
      { branchCode: p.branch, checkDiv: p.checkDiv, deciKey: p.deciKey, regKey: p.regKey, regIndex: Number(p.regIndex), pubbizCode: p.pubbizCode },
    );
  }),

  // ── uBM931 재고조정현황 ──
  'bm931': define('bm931', period({ branch: code }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select coalesce(g.name, trim(sd.goodscode)) as goodsname, ${PUBNAME} as pubname, g.writer, g.price, sd.deci_date, sd.check_div,
              coalesce(nullif(b.name, ''), sd.bizcode) as bizname, sd.buydiv_flag, sd.buy_rate, g.price * sd.buy_rate * 0.01 as buy_cost,
              sd.stock_ea, sd.real_ea, sd.differ_ea
       from stock_decision sd
       left join goods g on g.goodscode = sd.goodscode left join pub p on p.pubcode = g.pubcode
       left join biz b on b.bizcode = sd.bizcode
       where sd.branchcode = :branchCode and sd.deci_date between :fromDate and :toDate
       order by goodsname, pubname, g.writer, g.price desc, sd.deci_date`,
      { ...base(p), branchCode: p.branch },
    );
    return rows.map((r) => ({
      ...r, deci_date: dashed(r.deci_date), check_text: CHECK_TEXT[s(r.check_div)] ?? '', buydiv_text: BUYDIV[s(r.buydiv_flag)] ?? '',
    }));
  }),

  // ── uBM977 도서별 재고로스 ──
  'bm977': define('bm977', lossQuery, async (source, user, p) => {
    check(user, p);
    const name = p.goodsName.trim();
    const rows = await source.query(
      `select ${LOSS_COLUMNS} from stock_loss
       where branchcode = :branchCode and loss_quty <> 0
         ${name ? "and (replace(goodsname, ' ', '') like :compact or goodsname like :goodsName)" : ''}
       order by bizname, goodsname, goodscode`,
      { branchCode: p.branch, compact: `%${name.replaceAll(' ', '')}%`, goodsName: `%${name}%` },
    );
    return rows.map(lossRow);
  }),

  // ── uBM978 매입처별 로스 ──
  'bm978': define('bm978', z.object({ branch: code }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select bizcode, bizname, sum(loss_quty) as loss_quty, sum((${COST}) * loss_quty) as loss_money
       from stock_loss where branchcode = :branchCode
       group by bizcode, bizname
       order by bizname, bizcode`,
      { branchCode: p.branch },
    );
    return rows.map((r) => ({ ...r, bizcode: s(r.bizcode) }));
  }),
  'bm978/books': define('bm978', z.object({ branch: code, bizCode: code }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select ${LOSS_COLUMNS} from stock_loss
       where branchcode = :branchCode and bizcode = :bizCode and loss_quty <> 0
       order by goodsname, goodscode`,
      { branchCode: p.branch, bizCode: p.bizCode },
    );
    return rows.map(lossRow);
  }),
};
