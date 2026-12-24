// 지불 잔액·집계·대비 (3단계 6번 묶음: uBM758, 759, 757, 761). 업무 DB에서 읽는다.
// 758·759의 장부대조는 원본처럼 `account_date`를 본다(5번 묶음의 화면은 원본처럼 `compare_date`)
import { z } from 'zod';
import { ALL_BRANCHES, type Row, type ScreenId } from '../shared/screens.ts';
import { requireBranch, type User } from './auth.ts';
import type { Params } from './db/source.ts';
import { code, date, define, period, type Report } from './report-kit.ts';
import { groupList } from './reports-branch.ts';
import { scope } from './reports-pay.ts';
import { s } from './reports-purchase.ts';

const n = (v: unknown) => Number(v ?? 0);
const START = '20180101';
const START_MONTH = '201801';
const PAID = 'co_ca_decisionmoney + co_dr_decisionmoney + co_on_decisionmoney + ca_ca_decisionmoney + ca_dr_decisionmoney + ca_on_decisionmoney';
const AMOUNT = 'commit_tmoney + sellout_tmoney + cashbuy_tmoney';

const FIELDS = ['buy', 'ret', 'paid', 'settle', 'account'] as const;
const cols = (values: Partial<Record<string, string>>, names: readonly string[]) => names.map((f) => `${values[f] ?? '0'} as ${f}`).join(', ');
/** 매입·반품(확정)·지불·장부조정·장부대조를 같은 열로. `where(날짜 열)`이 조건 */
const ledger = (where: (day: string) => string, extra: readonly string[] = []) => {
  const names = [...FIELDS, ...extra];
  const part = (table: string, day: string, values: Partial<Record<string, string>>, cond = '') =>
    `select bizcode, ${day} as day, ${cols(values, names)} from ${table} where ${where(day)}${cond}`;
  return [
    part('buy', 'reg_date', { buy: AMOUNT, cashbuy: 'cashbuy_tmoney' }),
    part('return', 'decision_date', { ret: AMOUNT }, " and decision_flag = '1'"),
    part('pay', 'pay_date', { paid: PAID }),
    part('settle', 'settle_date', { settle: 'money' }),
    part('account_compare', 'account_date', { account: 'dd_settle_money' }),
  ];
};
/** 잔액에 더하는 값 */
const NET = 'buy - ret - paid + settle + account';

// ── uBM758 매입처별 잔액현황 ──
const balance = z.object({ branch: code, bizCode: code, year: z.string().regex(/^20\d{2}$/, '조회년도를 확인하세요') });

const bm758 = define('bm758', balance, async (source, user, p) => {
  requireBranch(user, p.branch);
  const key = { branchCode: p.branch, bizCode: p.bizCode };
  const mine = (day: string) => `branchcode = :branchCode and bizcode = :bizCode and ${day} between :fromDate and :toDate`;

  // 전월잔액: 2018-01 요약의 이월 잔액 + 2018-01-01부터 전년 말까지의 거래
  const carried = await source.query(
    `select coalesce(prev_left_money, 0) as money from month_summary
     where branchcode = :branchCode and bizcode = :bizCode and summary_date = :month`,
    { ...key, month: START_MONTH },
  );
  const past = await source.query(
    `select sum(${NET}) as money from (${ledger(mine).join(' union all ')}) m`,
    { ...key, fromDate: START, toDate: `${Number(p.year) - 1}1231` },
  );
  const opening = n(carried[0]?.money) + n(past[0]?.money);

  const extra = ['cashbuy', 'sale', 'stock'] as const;
  const names = [...FIELDS, ...extra];
  const sale = (table: string) => `select bizcode, sale_date as day, ${cols({ sale: 'price * buy_rate * ea * 0.01' }, names)}
    from ${table} where ${mine('sale_date')} and salediv_flag in ('1', '2')`;
  const stock = `select bizcode, summary_date as day, ${cols({ stock: 'stock_co_money + stock_se_money + stock_ca_money' }, names)}
    from month_summary where branchcode = :branchCode and bizcode = :bizCode and summary_date like :year || '%'`;
  const months = await source.query(
    `select substr(m.day, 1, 6) as k, ${names.map((f) => `sum(m.${f}) as ${f}`).join(', ')}
     from (${[...ledger(mine, extra), sale('salede'), sale('tsalede'), stock].join(' union all ')}) m
     group by substr(m.day, 1, 6) order by k`,
    { ...key, fromDate: `${p.year}0101`, toDate: `${p.year}1231`, year: p.year },
  );

  let left = opening;
  const rows: Row[] = months.map((r) => {
    left += n(r.buy) - n(r.ret) - n(r.paid) + n(r.settle) + n(r.account);
    const month = s(r.k);
    return {
      month: `${month.slice(0, 4)}-${month.slice(4, 6)}`, buy: n(r.buy), ret: n(r.ret), paid: n(r.paid), settle: n(r.settle),
      account: n(r.account), balance: left, cashbuy: n(r.cashbuy), sale: n(r.sale), stock: n(r.stock),
    };
  });
  const sum = (f: string) => rows.reduce((a, r) => a + n(r[f]), 0);
  // 합계 줄: 잔액과 재고는 마지막 달 값
  const total: Row = {
    month: '합계', ...Object.fromEntries(['buy', 'ret', 'paid', 'settle', 'account', 'cashbuy', 'sale'].map((f) => [f, sum(f)])),
    balance: left, stock: rows.at(-1)?.stock ?? 0, tone: 'sub',
  };
  return [{ month: '전월잔액', balance: opening }, ...rows, total];
});

// ── uBM759 거래집계현황: 전년잔액, 올해 1월부터 종료일까지, 조회 기간 ──
/** 원본: 405 지점 사용자는 2021-08-01부터 더한다(대표자 변경) */
const START_BY_BRANCH: Record<string, string> = { '405': '20210801' };

const summary = period({ branch: code, group: code.optional(), kind: code, noEmpty: z.enum(['0', '1']).default('1') });
const SUMMARY_FIELDS = ['left_money', 'y_buy', 'y_ret', 'y_paid', 'y_settle', 'y_account', 'buy', 'ret', 'paid', 'settle', 'account'];

const bm759 = define('bm759', summary, async (source, user, p) => {
  const at = scope(user, p);
  const year = p.from.slice(0, 4);
  const prevFrom = START_BY_BRANCH[user.branchCode] ?? START;
  const prevTo = `${Number(year) - 1}1231`;
  const currFrom = `${year}0101`;
  const startDate = prevFrom < currFrom ? prevFrom : currFrom;
  const inRange = (from: string, to: string, expr: string) => `sum(case when m.day between :${from} and :${to} then ${expr} else 0 end)`;
  const moves = ledger((day) => `${at.cond} and ${day} between :startDate and :toDate`).map((q) => q.replace(' from ', ', 0 as carried from '));
  const carried = `select bizcode, '' as day, ${cols({}, FIELDS)}, coalesce(prev_left_money, 0) as carried
    from month_summary where ${at.cond} and summary_date = :month`;
  const rows = await source.query(
    `select m.bizcode, coalesce(nullif(z.name, ''), m.bizcode) as bizname,
            sum(m.carried) + ${inRange('prevFrom', 'prevTo', NET)} as left_money,
            ${FIELDS.map((f) => `${inRange('currFrom', 'toDate', `m.${f}`)} as y_${f}`).join(', ')},
            ${FIELDS.map((f) => `${inRange('fromDate', 'toDate', `m.${f}`)} as ${f}`).join(', ')}
     from (${[...moves, carried].join(' union all ')}) m join biz z on z.bizcode = m.bizcode
     where z.biz_div in ('1', '3') ${p.kind === '0' ? '' : 'and z.biz_kind = :kind'}
     group by m.bizcode, coalesce(nullif(z.name, ''), m.bizcode)
     order by bizname, m.bizcode`,
    { ...at.params, month: START_MONTH, startDate, prevFrom, prevTo, currFrom, fromDate: p.from, toDate: p.to, kind: p.kind },
  );
  return rows
    .filter((r) => p.noEmpty === '0' || SUMMARY_FIELDS.some((f) => n(r[f]) !== 0))
    .map((r) => {
      const yAdjust = n(r.y_settle) + n(r.y_account);
      return {
        bizcode: s(r.bizcode), bizname: s(r.bizname), left_money: n(r.left_money), y_buy: n(r.y_buy), y_ret: n(r.y_ret), y_paid: n(r.y_paid),
        y_adjust: yAdjust, balance: n(r.left_money) + n(r.y_buy) - n(r.y_ret) - n(r.y_paid) + yAdjust,
        buy: n(r.buy), ret: n(r.ret), paid: n(r.paid), adjust: n(r.settle) + n(r.account),
      };
    });
});

// ── uBM757 매입대비 지불, uBM761 매출대비 지불: 지점 × 매입처의 세로 행(화면에서 지점을 열로) ──
const compare = period({ payFrom: date, payTo: date, kind: code, group: code.default('0') }).superRefine((v, ctx) => {
  const days = (a: string, b: string) => (Date.parse(dashed(b)) - Date.parse(dashed(a))) / 86_400_000;
  if (v.payFrom > v.payTo) ctx.addIssue({ code: 'custom', message: '지불일자를 확인하세요' });
  else if (days(v.payFrom, v.payTo) >= 366) ctx.addIssue({ code: 'custom', message: '지불일자는 최대 366일까지 조회할 수 있습니다' });
});
function dashed(d: string) {
  return `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}`;
}

/** 볼 수 있는 지점. 지점 분류 k는 지점코드가 k+1로 시작하는 지점(원본) */
function visible(user: User, group: string) {
  const prefix = group === '0' ? '' : String(Number(group) + 1);
  return new Set(user.branches.map((b) => b.code).filter((c) => c !== ALL_BRANCHES && c.startsWith(prefix)));
}

const BUY = [`select branchcode, bizcode, ${AMOUNT} as base, 0 as paid from buy where reg_date between :fromDate and :toDate`];
const SALE = [
  `select branchcode, bizcode, trunc(price * ea * buy_rate * 0.01) as base, 0 as paid
   from salede where sale_date between :fromDate and :toDate and salediv_flag in ('1', '2')`,
  `select d.branchcode, d.bizcode, case when h.state_flag = '2' then 1 else -1 end * trunc(d.price * d.deli_ea * d.buyrate * 0.01), 0
   from delivery h join deliveryde d on d.branchcode = h.branchcode and d.deli_no = h.deli_no
   where h.state_flag in ('2', '4') and h.complete_date between :fromDate and :toDate`,
];

function ratioReport(screen: ScreenId, bases: string[]): Report {
  return define(screen, compare, async (source, user, p) => {
    const allowed = visible(user, p.group);
    const params: Params = { fromDate: p.from, toDate: p.to, payFrom: p.payFrom, payTo: p.payTo, kind: p.kind };
    const paid = `select branchcode, bizcode, 0 as base, ${PAID} as paid from pay where pay_date between :payFrom and :payTo`;
    const rows = await source.query(
      `select m.branchcode, coalesce(nullif(r.nickname, ''), r.name) as branchname, m.bizcode,
              coalesce(nullif(z.name, ''), m.bizcode) as bizname, m.base, m.paid
       from (select branchcode, bizcode, sum(base) as base, sum(paid) as paid
             from (${[...bases, paid].join(' union all ')}) u group by branchcode, bizcode) m
       join biz z on z.bizcode = m.bizcode join branch r on r.branchcode = m.branchcode
       where 1 = 1 ${p.kind === '0' ? '' : 'and z.biz_kind = :kind'}
       order by bizname, m.bizcode, m.branchcode`,
      params,
    );
    return rows
      .map((r): Row => ({ branchcode: s(r.branchcode), branchname: s(r.branchname), bizcode: s(r.bizcode), bizname: s(r.bizname), base: n(r.base), paid: n(r.paid) }))
      .filter((r) => allowed.has(String(r.branchcode)));
  });
}

export const PAY2_REPORTS: Record<string, Report> = {
  bm758,
  bm759,
  'bm759/groups': groupList('bm759'),
  bm757: ratioReport('bm757', BUY),
  'bm757/groups': groupList('bm757'),
  bm761: ratioReport('bm761', SALE),
  'bm761/groups': groupList('bm761'),
};
