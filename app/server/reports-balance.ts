// 잔액 추이 (3단계 8번 묶음: uBM772, 773, 774와 팝업 774_1~5). 업무 DB에서 읽는다.
// 장부대조는 원본처럼 본표가 `compare_date`, 대조 창(774_5)이 `account_date`를 본다
import { z } from 'zod';
import type { Row, ScreenId } from '../shared/screens.ts';
import type { User } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';
import { base, code, define, period, text, type Report } from './report-kit.ts';
import { groupList } from './reports-branch.ts';
import { PAY_REPORTS, scope } from './reports-pay.ts';
import { PURCHASE_REPORTS, s } from './reports-purchase.ts';
import { ADJUST_REPORTS } from './reports-adjust.ts';
import { PURCHASE2_REPORTS } from './reports-purchase2.ts';
import { RETURN_REPORTS, withTotal as returnSlip } from './reports-return.ts';
import { RETURN2_REPORTS } from './reports-return2.ts';
import { pays } from './reports-ledger.ts';

const n = (v: unknown) => Number(v ?? 0);
const START = '20180101';
const START_MONTH = '201801';
const AMOUNT = 'commit_tmoney + sellout_tmoney + cashbuy_tmoney';
const PAID = 'co_ca_decisionmoney + co_dr_decisionmoney + co_on_decisionmoney + ca_ca_decisionmoney + ca_dr_decisionmoney + ca_on_decisionmoney';
const dashed = (v: unknown) => {
  const d = s(v);
  return d.length === 8 ? `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}` : `${d.slice(0, 4)}-${d.slice(4, 6)}`;
};
const dayBefore = (day: string) => new Date(Date.UTC(+day.slice(0, 4), +day.slice(4, 6) - 1, +day.slice(6, 8) - 1)).toISOString().slice(0, 10).replaceAll('-', '');
const lastDay = (month: string) => `${month}${new Date(Date.UTC(+month.slice(0, 4), +month.slice(4, 6), 0)).getUTCDate()}`;

/** 지점·지점 분류·상품 구분(·매입처명) 조건 */
interface Where { branch: string; group?: string; kind: string; bizName?: string }
function filters(user: User, p: Where) {
  const at = scope(user, p);
  const biz = `${p.kind === '0' ? '' : 'and z.biz_kind = :kind'} ${p.bizName?.trim() ? "and z.name like '%' || :bizName || '%'" : ''}`;
  return { cond: at.cond, biz, params: { ...at.params, kind: p.kind, bizName: p.bizName ?? '' } as Params };
}

const FIELDS = ['buy', 'ret', 'paid', 'settle', 'account'] as const;
/** 잔액에 더하는 값 */
const NET = 'buy - ret - paid + settle + account';
/** 매입·반품(확정)·지불·장부조정·장부대조. `carried`는 2018-01 요약의 이월 잔액(날짜 없음) */
function movements(cond: string) {
  const part = (table: string, day: string, values: Partial<Record<(typeof FIELDS)[number], string>>, extra = '') =>
    `select branchcode, bizcode, ${day} as day, ${FIELDS.map((f) => `${values[f] ?? '0'} as ${f}`).join(', ')}, 0 as carried
     from ${table} where ${cond} and ${day} between :startDate and :endDate${extra}`;
  return [
    part('buy', 'reg_date', { buy: AMOUNT }),
    part('return', 'decision_date', { ret: AMOUNT }, " and decision_flag = '1'"),
    part('pay', 'pay_date', { paid: PAID }),
    part('settle', 'settle_date', { settle: 'money' }),
    part('account_compare', 'compare_date', { account: 'dd_settle_money' }),
    `select branchcode, bizcode, '' as day, ${FIELDS.map((f) => `0 as ${f}`).join(', ')}, coalesce(prev_left_money, 0) as carried
     from month_summary where ${cond} and summary_date = :startMonth`,
  ].join(' union all ');
}
const from_ = (cond: string) => `from (${movements(cond)}) m join biz z on z.bizcode = m.bizcode join branch b on b.branchcode = m.branchcode`;
/** `from`보다 앞의 거래와 이월 잔액 */
const BEFORE = `sum(m.carried + case when m.day between :startDate and :prevTo then ${NET} else 0 end)`;
const during = (f: string) => `sum(case when m.day between :fromDate and :endDate then m.${f} else 0 end) as ${f}`;
const range = (from: string, to: string): Params => {
  const start = from < START ? START : from;
  return { startDate: START, startMonth: START_MONTH, prevTo: dayBefore(start), fromDate: start, endDate: to };
};

/** 전월잔액 줄, 기간(일 또는 월) 줄, 합계 줄. 합계의 잔액은 마지막 잔액 */
async function series(source: DataSource, user: User, p: Where, from: string, to: string, key: string): Promise<Row[]> {
  const at = filters(user, p);
  const params = { ...at.params, ...range(from, to) };
  const [first] = await source.query(`select ${BEFORE} as money ${from_(at.cond)} where 1 = 1 ${at.biz}`, params);
  const rows = await source.query(
    `select ${key} as k, ${FIELDS.map(during).join(', ')} ${from_(at.cond)}
     where m.day between :fromDate and :endDate ${at.biz} group by ${key} order by k`,
    params,
  );
  let left = n(first?.money);
  const body: Row[] = rows.map((r, i) => {
    left += n(r.buy) - n(r.ret) - n(r.paid) + n(r.settle) + n(r.account);
    return { no: i + 2, key: s(r.k), day: dashed(r.k), ...Object.fromEntries(FIELDS.map((f) => [f, n(r[f])])), balance: left };
  });
  const sum = (f: string) => body.reduce((a, r) => a + n(r[f]), 0);
  const total: Row = { day: '합계', ...Object.fromEntries(FIELDS.map((f) => [f, sum(f)])), balance: left, tone: 'sub' };
  return [{ no: 1, day: '전월잔액', balance: n(first?.money) }, ...body, total];
}

const where = { branch: code, group: code.optional(), kind: code };
const year = z.string().regex(/^20\d{2}$/, '조회년도를 확인하세요');
const month = z.string().regex(/^20\d{2}(0[1-9]|1[0-2])$/, '조회월을 확인하세요');

// ── uBM772 매입처별 잔액추이 ──
const bm772 = define('bm772', period({ ...where, bizName: text }), async (source, user, p) => {
  const at = filters(user, p);
  const rows = await source.query(
    `select m.bizcode, z.name, ${BEFORE} as left_money, ${FIELDS.map(during).join(', ')} ${from_(at.cond)}
     where 1 = 1 ${at.biz} group by m.bizcode, z.name order by z.name, m.bizcode`,
    { ...at.params, ...range(p.from, p.to) },
  );
  return rows.map((r) => ({
    bizcode: s(r.bizcode), bizname: s(r.name), left_money: n(r.left_money), ...Object.fromEntries(FIELDS.map((f) => [f, n(r[f])])),
    right_money: n(r.left_money) + n(r.buy) - n(r.ret) - n(r.paid) + n(r.settle) + n(r.account),
  }));
});

/** uBM772의 상세 창(uBM292, 392, 753_1, 709, 706). 지점 하나를 골라 조회했을 때만 */
const tradePopups = (screen: ScreenId): Record<string, Report> => ({
  [`${screen}/buys`]: { ...PURCHASE2_REPORTS['bm291/slips'], screen },
  [`${screen}/buy-lines`]: { ...PURCHASE2_REPORTS['bm291/lines'], screen },
  [`${screen}/returns`]: { ...RETURN2_REPORTS['bm391/slips'], screen },
  [`${screen}/return-lines`]: { ...RETURN2_REPORTS['bm391/lines'], screen },
  [`${screen}/pays`]: pays(screen),
  [`${screen}/settles`]: { ...ADJUST_REPORTS.bm709, screen },
  [`${screen}/compares`]: { ...ADJUST_REPORTS.bm706, screen },
});

// ── uBM774의 팝업 ──
const popup = period(where);
const popupOne = period({ ...where, bizCode: code });
/** 가지 않은 매입처 조건을 붙인 팝업 조건 */
const popupFilters = (user: User, p: Where & { from: string; to: string }, column: string) => {
  const at = scope(user, p, column);
  return { cond: at.cond, biz: p.kind === '0' ? '' : 'and z.biz_kind = :kind', params: { ...base(p), ...at.params, kind: p.kind } as Params };
};

/** 774_1·774_2: 매입처 목록 → 전표 → 도서 */
function tradeList(table: 'buy' | 'return', word: 'buy' | 'return'): Record<string, Report> {
  const day = table === 'buy' ? 'reg_date' : 'decision_date';
  const qty = table === 'buy' ? 'tea' : 'ea';
  const done = table === 'buy' ? '' : "and t.decision_flag = '1'";
  const no = table === 'buy' ? 'buy_no' : 'return_no';
  const sums = ['commit', 'sellout', 'cashbuy'].flatMap((k) => [`sum(t.${k}_${qty}) as ${k}_ea`, `sum(t.${k}_tmoney) as ${k}_money`]).join(', ');
  const slipDate = table === 'buy' ? 't.chit_date' : 't.reg_date';
  return {
    [`bm774/${word}-biz`]: define('bm774', popup, async (source, user, p) => {
      const at = popupFilters(user, p, 't.branchcode');
      const rows = await source.query(
        `select t.bizcode, z.name as bizname, sum(t.commit_${qty} + t.sellout_${qty} + t.cashbuy_${qty}) as ea,
                sum(t.commit_tmoney + t.sellout_tmoney + t.cashbuy_tmoney) as money
         from ${table} t join biz z on z.bizcode = t.bizcode
         where ${at.cond} and t.${day} between :fromDate and :toDate ${done} ${at.biz}
         group by t.bizcode, z.name order by z.name, t.bizcode`,
        at.params,
      );
      return rows.map((r) => ({ bizcode: s(r.bizcode), bizname: s(r.bizname), ea: n(r.ea), money: n(r.money) }));
    }),
    [`bm774/${word}-slips`]: define('bm774', popupOne, async (source, user, p) => {
      const at = popupFilters(user, p, 't.branchcode');
      const { kind: _, ...params } = at.params;
      const rows = await source.query(
        `select t.branchcode, t.${no}, t.${day} as reg_date, ${slipDate} as chit_date, ${sums}
         from ${table} t where ${at.cond} and t.bizcode = :bizCode and t.${day} between :fromDate and :toDate ${done}
         group by t.branchcode, t.${no}, t.${day}, ${slipDate} order by t.reg_date, t.${no}`,
        { ...params, bizCode: p.bizCode },
      );
      return rows.map((r) => ({ ...returnSlip({ ...r, return_no: r[no] }), buy_no: s(r[no]), chit_date: s(r.chit_date), branchcode: s(r.branchcode) }));
    }),
  };
}

/** 774_4: 장부조정 목록 */
const settles = define('bm774', popup, async (source, user, p) => {
  const at = popupFilters(user, p, 't.branchcode');
  const rows = await source.query(
    `select z.name as bizname, t.settle_date, t.reg_date, t.money, t.memo from settle t join biz z on z.bizcode = t.bizcode
     where ${at.cond} and t.settle_date between :fromDate and :toDate ${at.biz} order by t.settle_date, z.name`,
    at.params,
  );
  return rows.map((r) => ({
    bizname: s(r.bizname), settle_date: dashed(r.settle_date), reg_date: r.reg_date ? dashed(r.reg_date) : '', money: n(r.money), memo: s(r.memo),
  }));
});

/** 774_5: 장부대조 목록. 원본처럼 장부일자(`account_date`)로 거른다 */
const COMPARE_MONEY = ['dd_account_money', 'biz_account_money', 'dd_settle_money', 'biz_settle_money'];
const compares = define('bm774', popup, async (source, user, p) => {
  const at = popupFilters(user, p, 't.branchcode');
  const rows = await source.query(
    `select z.name as bizname, t.compare_date, t.account_date, t.dd_name, t.biz_name, ${COMPARE_MONEY.map((f) => `t.${f}`).join(', ')}, t.memo
     from account_compare t join biz z on z.bizcode = t.bizcode
     where ${at.cond} and t.account_date between :fromDate and :toDate ${at.biz}
     order by t.account_date, t.compare_date, z.name`,
    at.params,
  );
  return rows.map((r) => ({
    bizname: s(r.bizname), compare_date: dashed(r.compare_date), account_date: dashed(r.account_date), dd_name: s(r.dd_name), biz_name: s(r.biz_name),
    ...Object.fromEntries(COMPARE_MONEY.map((f) => [f, n(r[f])])), memo: s(r.memo),
  }));
});

export const BALANCE_REPORTS: Record<string, Report> = {
  bm772,
  'bm772/groups': groupList('bm772'),
  ...tradePopups('bm772'),
  // ── uBM773 일자별 잔액추이 ──
  bm773: define('bm773', period(where), (source, user, p) => series(source, user, p, p.from, p.to, 'm.day')),
  'bm773/groups': groupList('bm773'),
  // ── uBM774 월별 잔액추이: 월별 목록과 고른 달의 일별 ──
  bm774: define('bm774', z.object({ ...where, year }), (source, user, p) =>
    series(source, user, p, `${p.year}0101`, `${p.year}1231`, 'substr(m.day, 1, 6)')),
  'bm774/days': define('bm774', z.object({ ...where, month }), (source, user, p) =>
    series(source, user, p, `${p.month}01`, lastDay(p.month), 'm.day')),
  'bm774/groups': groupList('bm774'),
  ...tradeList('buy', 'buy'),
  ...tradeList('return', 'return'),
  'bm774/buy-lines': { ...PURCHASE_REPORTS['bm251/lines'], screen: 'bm774' },
  'bm774/return-lines': { ...RETURN_REPORTS['bm351/lines'], screen: 'bm774' },
  // 774_3은 uBM753과 같은 조회
  'bm774/pays': { ...PAY_REPORTS.bm753, screen: 'bm774' },
  'bm774/pay-lines': { ...PAY_REPORTS['bm753/lines'], screen: 'bm774' },
  'bm774/settles': settles,
  'bm774/compares': compares,
};
