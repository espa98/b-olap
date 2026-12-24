// 거래원장 (3단계 7번 묶음: uBM751, 760, 752와 지불상세 창 uBM753_1). 업무 DB에서 읽는다.
// 장부대조는 원본처럼 751·752는 `account_date`, 760의 목록은 `compare_date`를 본다(760의 전월잔액은 `account_date`)
import { z } from 'zod';
import type { Row, ScreenId } from '../shared/screens.ts';
import { requireBranch, type User } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';
import { base, code, define, period, type Report } from './report-kit.ts';
import { ADJUST_REPORTS } from './reports-adjust.ts';
import { PURCHASE2_REPORTS } from './reports-purchase2.ts';
import { s } from './reports-purchase.ts';
import { RETURN2_REPORTS } from './reports-return2.ts';

const n = (v: unknown) => Number(v ?? 0);
const START = '20180101';
const START_MONTH = '201801';
const AMOUNT = 'commit_tmoney + sellout_tmoney + cashbuy_tmoney';
const PAY_FIELDS = ['co_ca_decisionmoney', 'co_dr_decisionmoney', 'co_on_decisionmoney', 'ca_ca_decisionmoney', 'ca_dr_decisionmoney', 'ca_on_decisionmoney'];
const PAID = PAY_FIELDS.join(' + ');
const dashed = (v: unknown) => `${s(v).slice(0, 4)}-${s(v).slice(4, 6)}-${s(v).slice(6, 8)}`;
const dayBefore = (day: string) => new Date(Date.UTC(+day.slice(0, 4), +day.slice(4, 6) - 1, +day.slice(6, 8) - 1)).toISOString().slice(0, 10).replaceAll('-', '');

/** 고른 지점들의 조건. 지점마다 권한을 확인한다 */
function branchesOf(user: User, codes: string[]) {
  for (const c of codes) requireBranch(user, c);
  return {
    cond: `branchcode in (${codes.map((_, i) => `:branch${i}`).join(', ')})`,
    params: Object.fromEntries(codes.map((c, i) => [`branch${i}`, c])) as Params,
  };
}

const FIELDS = ['buy1', 'buy2', 'ret', 'paid', 'settle', 'account', 'marked'] as const;
/** 매입(위탁 / 매절·현매)·반품(확정)·지불·장부조정·장부대조. `marked`는 장부대조 자료가 있음 */
function movements(cond: string) {
  const part = (table: string, day: string, values: Partial<Record<(typeof FIELDS)[number], string>>, extra = '') =>
    `select branchcode, ${day} as day, ${FIELDS.map((f) => `${values[f] ?? '0'} as ${f}`).join(', ')}
     from ${table} where ${cond} and bizcode = :bizCode and ${day} between :fromDate and :toDate${extra}`;
  return [
    part('buy', 'reg_date', { buy1: 'commit_tmoney', buy2: 'sellout_tmoney + cashbuy_tmoney' }),
    part('return', 'decision_date', { ret: AMOUNT }, " and decision_flag = '1'"),
    part('pay', 'pay_date', { paid: PAID }),
    part('settle', 'settle_date', { settle: 'money' }),
    part('account_compare', 'account_date', { account: 'dd_settle_money', marked: 'case when dd_settle_money is null then 0 else 1 end' }),
  ].join(' union all ');
}
const SUMS = FIELDS.map((f) => `sum(m.${f}) as ${f}`).join(', ');
const net = (r: Row) => n(r.buy1) + n(r.buy2) - n(r.ret) - n(r.paid) + n(r.settle) + n(r.account);
const amounts = (r: Row): Row => ({
  buy1: n(r.buy1), buy2: n(r.buy2), ret: n(r.ret), paid: n(r.paid), settle: n(r.settle), account: n(r.account), memo: n(r.marked) ? '장부대조' : '',
});

/** 전월잔액: 2018-01 요약의 이월 잔액 + 2018-01-01부터 시작일 전날까지의 거래 */
async function openingOf(source: DataSource, at: ReturnType<typeof branchesOf>, bizCode: string, from: string) {
  const key = { ...at.params, bizCode };
  const carried = await source.query(
    `select coalesce(sum(prev_left_money), 0) as money from month_summary where ${at.cond} and bizcode = :bizCode and summary_date = :month`,
    { ...key, month: START_MONTH },
  );
  const past = await source.query(
    `select sum(buy1 + buy2 - ret - paid + settle + account) as money from (${movements(at.cond)}) m`,
    { ...key, fromDate: START, toDate: dayBefore(from) },
  );
  return n(carried[0]?.money) + n(past[0]?.money);
}

/** 일자별 원장: 전월잔액 줄, 일자 줄, 합계 줄. 합계 줄의 잔액은 마지막 잔액 */
async function dailyLedger(source: DataSource, user: User, codes: string[], p: { from: string; to: string; bizCode: string }) {
  const at = branchesOf(user, codes);
  const opening = await openingOf(source, at, p.bizCode, p.from);
  const days = await source.query(
    `select m.day as k, ${SUMS} from (${movements(at.cond)}) m group by m.day order by k`,
    { ...at.params, ...base(p), bizCode: p.bizCode },
  );
  let left = opening;
  const rows: Row[] = days.map((r) => {
    left += net(r);
    return { key: s(r.k), day: dashed(r.k), ...amounts(r), balance: left };
  });
  const sum = (f: string) => rows.reduce((a, r) => a + n(r[f]), 0);
  const total: Row = { day: '합계', ...Object.fromEntries(FIELDS.slice(0, 6).map((f) => [f, sum(f)])), balance: left, tone: 'sub' };
  return [{ day: '전월잔액', balance: opening }, ...rows, total];
}

const one = period({ branch: code, bizCode: code });
const many = period({ branches: z.string().regex(/^\w{1,20}(,\w{1,20}){0,19}$/, '지점을 고르세요'), bizCode: code });
const list = (v: string) => [...new Set(v.split(','))];

// ── uBM753_1 지불상세 ──
export const pays = (screen: ScreenId): Report => define(screen, one, async (source, user, p) => {
  requireBranch(user, p.branch);
  const rows = await source.query(
    `select pay_date, ${PAY_FIELDS.join(', ')}, memo from pay
     where branchcode = :branchCode and bizcode = :bizCode and pay_date between :fromDate and :toDate
     order by pay_date, pay_no`,
    { ...base(p), branchCode: p.branch, bizCode: p.bizCode },
  );
  return rows.map((r) => ({
    day: dashed(r.pay_date), ...Object.fromEntries(PAY_FIELDS.map((f) => [f, n(r[f])])),
    total: PAY_FIELDS.reduce((a, f) => a + n(r[f]), 0), memo: s(r.memo),
  }));
});

/** 원장의 상세 창. 매입·반품 목록은 2단계의 조회를 쓰고, 권한은 원장 화면을 따른다 */
const popups = (screen: ScreenId): Record<string, Report> => ({
  [`${screen}/buys`]: { ...PURCHASE2_REPORTS['bm291/slips'], screen },
  [`${screen}/buy-lines`]: { ...PURCHASE2_REPORTS['bm291/lines'], screen },
  [`${screen}/returns`]: { ...RETURN2_REPORTS['bm391/slips'], screen },
  [`${screen}/return-lines`]: { ...RETURN2_REPORTS['bm391/lines'], screen },
  [`${screen}/pays`]: pays(screen),
  [`${screen}/settles`]: { ...ADJUST_REPORTS.bm709, screen },
  [`${screen}/compares`]: { ...ADJUST_REPORTS.bm706, screen },
});

// ── uBM760 매입거래원장(상세): 전표·지불·조정·대조를 한 줄씩 ──
const KIND: Record<string, string> = { '10': '매입', '21': '반품', '22': '회송', '30': '지불', '40': '조정', '50': '대조' };
const COLS = ['qty', 'buy', 'ret', 'paid', 'settle', 'account'] as const;
function slips() {
  const part = (gubun: number, table: string, day: string, seq: string, rec: string, values: Partial<Record<(typeof COLS)[number], string>>, extra = '') =>
    `select ${gubun} as gubun, ${day} as day, ${seq} as seq, ${rec} as rec_date, ${COLS.map((f) => `${values[f] ?? '0'} as ${f}`).join(', ')}
     from ${table} where branchcode = :branchCode and bizcode = :bizCode and ${day} between :fromDate and :toDate${extra}`;
  const back = (gubun: number, flag: string) => part(gubun, 'return', 'decision_date', 'return_no', 'reg_date',
    { qty: 'commit_ea + sellout_ea + cashbuy_ea', ret: AMOUNT }, ` and decision_flag = '1' and return_flag = '${flag}'`);
  return [
    part(10, 'buy', 'reg_date', 'buy_no', 'reg_date', { qty: 'commit_tea + sellout_tea + cashbuy_tea', buy: AMOUNT }),
    back(21, '1'),
    back(22, '2'),
    part(30, 'pay', 'pay_date', 'pay_no', 'pay_date', { paid: PAID }),
    part(40, 'settle', 'settle_date', 'settle_no', 'settle_date', { settle: 'money' }),
    part(50, 'account_compare', 'compare_date', "compare_date || '0001'", 'compare_date', { account: 'dd_settle_money' }),
  ].join(' union all ');
}

/** 전표의 적요: 첫 도서명과 종 수 */
async function remarks(source: DataSource, head: string, detail: string, no: string, day: string, params: Params) {
  const rows = await source.query(
    `select no, name, cnt from (
       select d.${no} as no, g.name, count(*) over (partition by d.${no}) as cnt,
              row_number() over (partition by d.${no} order by d.goods_index) as rn
       from ${head} h join ${detail} d on d.branchcode = h.branchcode and d.${no} = h.${no} join goods g on g.goodscode = d.goodscode
       where h.branchcode = :branchCode and h.bizcode = :bizCode and h.${day} between :fromDate and :toDate
     ) x where rn = 1`,
    params,
  );
  return new Map(rows.map((r) => [s(r.no), `${s(r.name)} ${n(r.cnt)}종`]));
}

const bm760 = define('bm760', one, async (source, user, p) => {
  requireBranch(user, p.branch);
  const opening = await openingOf(source, branchesOf(user, [p.branch]), p.bizCode, p.from);
  const params = { ...base(p), branchCode: p.branch, bizCode: p.bizCode };
  const lines = await source.query(`select * from (${slips()}) m order by day, gubun, seq`, params);
  const bought = await remarks(source, 'buy', 'buyde', 'buy_no', 'reg_date', params);
  const returned = await remarks(source, 'return', 'returnde', 'return_no', 'decision_date', params);
  let left = opening;
  const rows: Row[] = lines.map((r, i) => {
    left += n(r.buy) - n(r.ret) - n(r.paid) + n(r.settle) + n(r.account);
    const gubun = s(r.gubun);
    const slip = s(r.seq);
    return {
      no: i + 1, day: dashed(r.day), key: s(r.day), rec: Number(slip.slice(8)) || 0, kind: KIND[gubun] ?? '', gubun,
      remark: (gubun === '10' ? bought : gubun === '21' || gubun === '22' ? returned : null)?.get(slip) ?? '',
      ...Object.fromEntries(COLS.map((f) => [f, n(r[f])])), balance: left, slip, recDate: s(r.rec_date),
    };
  });
  const sum = (f: string) => rows.reduce((a, r) => a + n(r[f]), 0);
  const total: Row = { day: '합계', ...Object.fromEntries(COLS.slice(1).map((f) => [f, sum(f)])), balance: left, tone: 'sub' };
  return [{ day: '전월잔액', balance: opening }, ...rows, total];
});

export const LEDGER_REPORTS: Record<string, Report> = {
  bm751: define('bm751', one, (source, user, p) => dailyLedger(source, user, [p.branch], p)),
  ...popups('bm751'),
  bm760,
  ...popups('bm760'),
  bm752: define('bm752', many, (source, user, p) => dailyLedger(source, user, list(p.branches), p)),
  // 고른 날의 지점별. 원본은 매절 매입·반품을 빠뜨려 위 원장과 달랐다. 원장과 같은 값을 더한다
  'bm752/branches': define('bm752', many, async (source, user, p) => {
    const at = branchesOf(user, list(p.branches));
    const rows = await source.query(
      `select m.branchcode, coalesce(nullif(r.nickname, ''), r.name) as branchname, ${SUMS}
       from (${movements(at.cond)}) m left join branch r on r.branchcode = m.branchcode
       group by m.branchcode, coalesce(nullif(r.nickname, ''), r.name) order by m.branchcode`,
      { ...at.params, ...base(p), bizCode: p.bizCode },
    );
    return rows.map((r) => ({ branchcode: s(r.branchcode), branchname: s(r.branchname), ...amounts(r) }));
  }),
  ...popups('bm752'),
};
