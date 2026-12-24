// 지불 목록·일보·월보 (3단계 5번 묶음: uBM713, 7113, 755, 756, 753). 업무 DB에서 읽는다
import { z } from 'zod';
import { ALL_BRANCHES, type Row, type ScreenId } from '../shared/screens.ts';
import { requireBranch, type User } from './auth.ts';
import type { Params } from './db/source.ts';
import { base, code, define, period, text, type Report } from './report-kit.ts';
import { s } from './reports-purchase.ts';
import { groupList } from './reports-branch.ts';

const n = (v: unknown) => Number(v ?? 0);
const dashed = (v: unknown) => {
  const d = s(v);
  return d.length === 8 ? `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}` : `${d.slice(0, 4)}-${d.slice(4, 6)}`;
};
const BIZ = (column: string) => `coalesce(nullif(z.name, ''), ${column})`;

// ── 지불·장부조정·장부대조 (uBM755, 756, 753) ──
const AMOUNTS = ['cash_money', 'draft_money', 'online_money', 'settle_money', 'account_money'];
const SUMS = AMOUNTS.map((f) => `sum(m.${f}) as ${f}`).join(', ');

/**
 * "전 지점"(200)은 전 지점 권한이 있을 때만. 지점 분류 k는 지점코드가 k+1로 시작하는 지점(원본).
 * 고른 지점이 있으면 분류는 보지 않는다
 */
export function scope(user: User, p: { branch: string; group?: string }, column = 'branchcode') {
  requireBranch(user, p.branch, { allowAll: true });
  if (p.branch !== ALL_BRANCHES) return { cond: `${column} = :branchCode`, params: { branchCode: p.branch } as Params };
  if (p.group && p.group !== '0') return { cond: `${column} like :prefix || '%'`, params: { prefix: String(Number(p.group) + 1) } as Params };
  return { cond: '1 = 1', params: {} as Params };
}
const movements = (cond: string) => `
  select branchcode, bizcode, pay_date as day, co_ca_decisionmoney + ca_ca_decisionmoney as cash_money,
         co_dr_decisionmoney + ca_dr_decisionmoney as draft_money, co_on_decisionmoney + ca_on_decisionmoney as online_money,
         0 as settle_money, 0 as account_money, memo
  from pay where ${cond} and pay_date between :fromDate and :toDate
  union all
  select branchcode, bizcode, settle_date, 0, 0, 0, money, 0, memo from settle where ${cond} and settle_date between :fromDate and :toDate
  union all
  select branchcode, bizcode, compare_date, 0, 0, 0, 0, dd_settle_money, memo
  from account_compare where ${cond} and dd_settle_money <> 0 and compare_date between :fromDate and :toDate`;

const withTotal = (r: Row): Row => ({ ...r, total: n(r.cash_money) + n(r.draft_money) + n(r.online_money) });
const bizKind = (kind: string) => (kind === '0' ? '' : 'and z.biz_kind = :kind');
const list = { branch: code, group: code.optional(), kind: code };

/** 일자·월별 요약(uBM755·756). `key`는 묶는 식 */
function byTime(screen: ScreenId, name: string, key: string): Record<string, Report> {
  return { [name]: define(screen, period(list), async (source, user, p) => {
    const at = scope(user, p);
    const rows = await source.query(
      `select ${key} as k, count(distinct m.bizcode) as bizcnt, ${SUMS}
       from (${movements(at.cond)}) m join biz z on z.bizcode = m.bizcode
       where 1 = 1 ${bizKind(p.kind)}
       group by ${key} order by k`,
      { ...base(p), ...at.params, kind: p.kind },
    );
    return rows.map((r) => withTotal({ ...r, key: s(r.k), day: dashed(r.k) }));
  }) };
}

const pay = period({ branch: code, group: code.optional(), kind: code, bizName: text });

// ── 지불예정조회(uBM7113) ──
const START = '20180101';
const plan = period({ branch: code, payKind: code, payBill: z.string().max(10).default(''), kind: code });
/** 전월(2018-01-01 ~ 시작 전날)은 `j`, 조회 기간은 `c` */
const split = (name: string) => `sum(case when m.day < :fromDate then m.${name} else 0 end) as j_${name},
  sum(case when m.day >= :fromDate then m.${name} else 0 end) as c_${name}`;
const MOVE = ['buy', 'buy_co', 'buy_se', 'buy_ca', 'ret', 'paid', 'settle', 'account'];
const PAY_DIV: Record<string, string> = { '1': '공간', '2': '판매금액', '3': '한도금액', '4': '한도(%)', '5': '월말지불', '6': '잔고(%)', '7': '현매' };
const between = (column: string) => `${column} between :startDate and :toDate`;
const zero = Object.fromEntries(MOVE.map((f) => [f, 0]));
const rowOf = (values: Record<string, string>) => MOVE.map((f) => `${values[f] ?? '0'} as ${f}`).join(', ');
const PLAN_MOVES = `
  select bizcode, reg_date as day, ${rowOf({
    buy: 'commit_tmoney + sellout_tmoney + cashbuy_tmoney', buy_co: 'commit_tmoney', buy_se: 'sellout_tmoney', buy_ca: 'cashbuy_tmoney',
  })} from buy where branchcode = :branchCode and ${between('reg_date')}
  union all
  select bizcode, decision_date, ${rowOf({ ret: 'commit_tmoney + sellout_tmoney + cashbuy_tmoney' })}
  from return where branchcode = :branchCode and decision_flag = '1' and ${between('decision_date')}
  union all
  select bizcode, pay_date, ${rowOf({
    paid: 'co_ca_decisionmoney + co_dr_decisionmoney + co_on_decisionmoney + ca_ca_decisionmoney + ca_dr_decisionmoney + ca_on_decisionmoney',
  })} from pay where branchcode = :branchCode and ${between('pay_date')}
  union all
  select bizcode, settle_date, ${rowOf({ settle: 'money' })} from settle where branchcode = :branchCode and ${between('settle_date')}
  union all
  select bizcode, compare_date, ${rowOf({ account: 'dd_settle_money' })}
  from account_compare where branchcode = :branchCode and ${between('compare_date')}`;

export const PAY_REPORTS: Record<string, Report> = {
  // ── uBM713 지불확정금액현황 ──
  'bm713': define('bm713', z.object({ branch: code, month: z.string().regex(/^\d{6}$/, '지불월을 확인하세요') }), async (source, user, p) => {
    requireBranch(user, p.branch);
    const rows = await source.query(
      `select p.bizcode, ${BIZ('p.bizcode')} as name, p.co_ca_fixedmoney, p.co_dr_fixedmoney, p.ca_ca_fixedmoney, p.ca_dr_fixedmoney,
              p.co_ca_fixedmoney + p.co_dr_fixedmoney + p.ca_ca_fixedmoney + p.ca_dr_fixedmoney as sum_money
       from payplan p left join biz z on z.bizcode = p.bizcode
       where p.branchcode = :branchCode and p.pay_month = :month
         and p.co_ca_fixedmoney + p.co_dr_fixedmoney + p.ca_ca_fixedmoney + p.ca_dr_fixedmoney <> 0
       order by name, p.bizcode`,
      { branchCode: p.branch, month: p.month },
    );
    return rows.map((r) => ({ ...r, bizcode: s(r.bizcode), name: s(r.name) }));
  }),

  // ── uBM7113 지불예정조회 (매입원가 기준). 판매는 원본처럼 salede와 특판만 읽는다 ──
  'bm7113': define('bm7113', plan, async (source, user, p) => {
    requireBranch(user, p.branch);
    const params = { ...base(p), branchCode: p.branch, startDate: p.from < START ? p.from : START };
    const cond = [
      p.kind !== '0' && 'z.biz_kind = :kind', p.payKind !== '0' && 'z.pay_div = :payKind', p.payBill && 'z.paybill_date = :payBill',
    ].filter(Boolean).map((c) => `and ${c}`).join(' ');
    const bizzes = await source.query(
      `select z.bizcode, z.name, z.pay_div, z.left_money, z.biz_no, coalesce(d.guaranty_money, 0) as guaranty_money,
              coalesce(d.limit_money, 0) as limit_money
       from biz z left join bizde d on d.bizcode = z.bizcode and d.branchcode = :branchCode
       where 1 = 1 ${cond}
       order by z.name, z.bizcode`,
      { ...params, kind: p.kind, payKind: p.payKind, payBill: p.payBill },
    );
    const byBiz = async (sql: string, extra: Params = {}) =>
      new Map((await source.query(sql, { ...params, ...extra })).map((r) => [s(r.bizcode), r]));
    const moves = await byBiz(`select m.bizcode, ${MOVE.map(split).join(', ')} from (${PLAN_MOVES}) m group by m.bizcode`);
    const sales = await byBiz(
      `select bizcode, sum(amount) as sale0, sum(case when buydiv_flag = '1' then amount else 0 end) as sale1,
              sum(case when buydiv_flag = '2' then amount else 0 end) as sale2, sum(case when buydiv_flag = '3' then amount else 0 end) as sale3,
              sum(listed) as sale9
       from (
         select bizcode, buydiv_flag, trunc(sale_money * buy_rate * 0.01) as amount, ea * dc_price as listed
         from salede where branchcode = :branchCode and sale_date between :fromDate and :toDate and salediv_flag in ('1', '2')
         union all
         select d.bizcode, d.buydiv_flag, case when h.state_flag = '2' then 1 else -1 end * trunc(d.deli_ea * d.price * d.buyrate * 0.01),
                case when h.state_flag = '2' then 1 else -1 end * trunc(d.deli_ea * d.price * d.offerrate * 0.01)
         from delivery h join deliveryde d on d.branchcode = h.branchcode and d.deli_no = h.deli_no
         where h.branchcode = :branchCode and h.state_flag in ('2', '4') and h.complete_date between :fromDate and :toDate
       ) x group by bizcode`,
    );
    const stocks = await byBiz(
      `select bizcode, prev_co_money + prev_se_money + prev_ca_money as prev_stock, stock_co_money + stock_se_money + stock_ca_money as stock0,
              stock_co_money as stock1, stock_se_money as stock2, stock_ca_money as stock3
       from month_summary where branchcode = :branchCode and summary_date = :month and stock_co_money + stock_se_money + stock_ca_money <> 0`,
      { month: p.to.slice(0, 6) },
    );
    const out: Row[] = [];
    for (const z of bizzes) {
      const code_ = s(z.bizcode);
      const m = moves.get(code_);
      const sale = sales.get(code_);
      const stock = stocks.get(code_);
      const v = (name: string) => n(m?.[name] ?? zero[name]);
      // 매입·반품·지불·매출·재고가 모두 없는 매입처는 뺀다(원본)
      if (![v('c_buy'), v('c_ret'), v('c_paid'), n(sale?.sale9), n(stock?.stock0)].some((x) => x !== 0)) continue;
      const left = n(z.left_money);
      // 원본처럼, 거래가 전혀 없는 매입처는 잔액을 0으로 두고 재고 요약이 없으면 공간금액도 0이다
      const opening = m ? left + v('j_buy') - v('j_ret') - v('j_paid') + v('j_settle') + v('j_account') : 0;
      const closing = m ? opening + v('c_buy') - v('c_ret') - v('c_paid') + v('c_settle') + v('c_account') : 0;
      out.push({
        pay_text: PAY_DIV[s(z.pay_div)] ?? '', bizname: s(z.name) || code_, limit_money: n(z.limit_money), guaranty_money: n(z.guaranty_money),
        buy: v('c_buy'), ret: v('c_ret'), net: v('c_buy') - v('c_ret'), opening, closing,
        prev_stock: n(stock?.prev_stock), stock: n(stock?.stock0), sale_cost: n(sale?.sale0), sale_list: n(sale?.sale9), due: n(sale?.sale0),
        gap: stock && m ? closing - n(stock.stock0) : 0, paid: v('c_paid'),
        ca_buy: v('c_buy_ca'), ca_sale: n(sale?.sale3), ca_stock: n(stock?.stock3),
        co_buy: v('c_buy_co'), co_sale: n(sale?.sale1), co_stock: n(stock?.stock1),
        se_buy: v('c_buy_se'), se_sale: n(sale?.sale2), se_stock: n(stock?.stock2),
        bizcode: code_, biz_no: s(z.biz_no),
      });
    }
    return out;
  }),

  // ── uBM755 지불일보, uBM756 지불월보 ──
  ...byTime('bm755', 'bm755', 'm.day'),
  // from = to = 고른 날
  'bm755/lines': define('bm755', period(list), async (source, user, p) => {
    const at = scope(user, p);
    const rows = await source.query(
      `select m.bizcode, ${BIZ('m.bizcode')} as bizname, ${SUMS}
       from (${movements(at.cond)}) m join biz z on z.bizcode = m.bizcode
       where 1 = 1 ${bizKind(p.kind)}
       group by m.bizcode, ${BIZ('m.bizcode')} order by bizname, m.bizcode`,
      { ...base(p), ...at.params, kind: p.kind },
    );
    return rows.map(withTotal);
  }),
  'bm755/groups': groupList('bm755'),
  ...byTime('bm756', 'bm756', 'substr(m.day, 1, 6)'),
  ...byTime('bm756', 'bm756/days', 'm.day'),
  'bm756/groups': groupList('bm756'),

  // ── uBM753 매입처별 지불현황: 지점 × 매입처 ──
  'bm753': define('bm753', pay, async (source, user, p) => {
    const at = scope(user, p, 'branchcode');
    const branchName = "coalesce(nullif(r.nickname, ''), r.name)";
    const rows = await source.query(
      `select m.branchcode, ${branchName} as branchname, m.bizcode, ${BIZ('m.bizcode')} as bizname, ${SUMS}
       from (${movements(at.cond)}) m join biz z on z.bizcode = m.bizcode left join branch r on r.branchcode = m.branchcode
       where 1 = 1 ${bizKind(p.kind)} ${p.bizName.trim() ? "and z.name like '%' || :bizName || '%'" : ''}
       group by m.branchcode, ${branchName}, m.bizcode, ${BIZ('m.bizcode')}
       order by bizname, m.bizcode, m.branchcode`,
      { ...base(p), ...at.params, kind: p.kind, bizName: p.bizName },
    );
    return rows.map((r) => withTotal({ ...r, branchcode: s(r.branchcode), bizcode: s(r.bizcode) }));
  }),
  // 고른 지점·매입처의 일자별. 같은 날이라도 비고가 다르면 줄을 나눈다(원본)
  'bm753/lines': define('bm753', period({ branch: code, bizCode: code }), async (source, user, p) => {
    requireBranch(user, p.branch);
    const rows = await source.query(
      `select m.day, m.memo, ${SUMS}
       from (${movements('branchcode = :branchCode and bizcode = :bizCode')}) m
       where m.cash_money <> 0 or m.draft_money <> 0 or m.online_money <> 0 or m.settle_money <> 0 or m.account_money <> 0
       group by m.day, m.memo order by m.day, m.memo`,
      { ...base(p), branchCode: p.branch, bizCode: p.bizCode },
    );
    return rows.map((r) => withTotal({ ...r, day: dashed(r.day), memo: s(r.memo).replaceAll('\n\n', ' ') }));
  }),
  'bm753/groups': groupList('bm753'),
};
