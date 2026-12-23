// 1단계 5번 묶음: 기간 비교·추이 (uBM582, 583, 591, 592, 563, 586, 587, 588, 992, 994~998)
import { z } from 'zod';
import { ALL_BRANCHES, KIND_NAMES, PLAN_GROUPS, ratio, YEARS, type Row, type ScreenId } from '../shared/screens.ts';
import { requireBranch, type User } from './auth.ts';
import type { DataSource } from './db/source.ts';
import {
  bucket, dashedKey, deliveryQuery, merge, netOf, posQuery, sales, scopeOfChecks, tradeRows, where, type Scope, type Where,
} from './reports-analysis.ts';
import { code, date, define, period, text, type Report } from './report-kit.ts';
import { groupList } from './reports-branch.ts';

const SALEDE = '(select * from salede union all select * from tsalede)';
const n = (v: unknown) => Number(v ?? 0);
const SIGN = "(case when d.state_flag = '2' then 1 else -1 end)";
const DELIVERY_LINES = `delivery d join biz b on b.bizcode = d.bizcode
  join deliveryde de on de.branchcode = d.branchcode and de.deli_no = d.deli_no`;

/** 1=일요일 … 7=토요일 */
const weekday = (ymd: string) => new Date(Date.UTC(+ymd.slice(0, 4), +ymd.slice(4, 6) - 1, +ymd.slice(6, 8))).getUTCDay() + 1;
const addDays = (ymd: string, days: number) =>
  new Date(Date.UTC(+ymd.slice(0, 4), +ymd.slice(4, 6) - 1, +ymd.slice(6, 8) + days)).toISOString().slice(0, 10).replaceAll('-', '');

const checks = { branch: code, group: code.optional(), sales };
interface Condition extends Where {
  sales: string;
}
const check = (user: User, p: { branch: string }) => requireBranch(user, p.branch, { allowAll: true });

// ── 위탁/현매 매출분석 (uBM582 출판사, 583 일자) ──
const publishers = define('bm582', period({ ...checks, kind: code, pubName: text }), async (source, user, p) => {
  check(user, p);
  const rows = await tradeRows(source, scopeOfChecks(p.sales), p, { by: ['pub'], kind: p.kind, pubName: p.pubName });
  return rows.sort((a, b) => String(a.pubname).localeCompare(String(b.pubname), 'ko') || String(a.pubcode).localeCompare(String(b.pubcode)));
});
const tradeByDate = define('bm583', period({ ...checks, kind: code }), async (source, user, p) => {
  check(user, p);
  return tradeRows(source, scopeOfChecks(p.sales), p, { by: ['date'], kind: p.kind });
});

// ── 과세/면세 (uBM591 매입처, 592 일자, 563 월) ──
const TAX_FIELDS = ['price', 'discount', 'sale_money', 'free', 'taxed', 'supply'];

async function taxRows(source: DataSource, scope: Scope, w: Where, by: 'date' | 'month' | 'biz', kind: string, bizName = ''): Promise<Row[]> {
  const sums = (p: string, ea: string, paid: string, sale: string, sign: string) => `
    sum(${sign} * ${p}.price * ${p}.${ea}) as price, sum(${sign} * (${p}.price - ${p}.${paid}) * ${p}.${ea}) as discount,
    sum(${sign} * ${sale}) as sale_money,
    sum(case when ${p}.vat_flag = 'F' then ${sign} * ${sale} else 0 end) as free,
    sum(case when ${p}.vat_flag = 'D' then ${sign} * ${sale} else 0 end) as taxed,
    sum(case when ${p}.vat_flag = 'D' then ${sign} * trunc((${sale}) * 10 / 11) else 0 end) as supply`;
  const kindCond = kind === '0' ? '' : 'and g.book_or_not = :kind ';
  const keys = (p: string, day: string) => (by === 'biz' ? `${p}.bizcode` : bucket(day, by === 'month'));
  const nameJoin = (p: string) => (bizName ? ` left join biz b2 on b2.bizcode = ${p}.bizcode` : '');
  const nameCond = (p: string) => (bizName ? `and coalesce(b2.name, ${p}.bizcode) like '%' || :bizName || '%' ` : '');
  const bound: DataSource = {
    ...source,
    query: (sql, params) => source.query(sql, { ...params, ...(kind === '0' ? {} : { kind }), ...(bizName ? { bizName } : {}) }),
  };
  const pos = await posQuery(bound, scope, w, 's.branchcode', (join, cond) => `
    select ${keys('s', 's.sale_date')} as k, ${sums('s', 'ea', 'dc_price', 's.sale_money', '1')}
    from ${SALEDE} s left join goods g on g.goodscode = s.goodscode${join}${nameJoin('s')}
    where ${cond}s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate ${kindCond}${nameCond('s')}
    group by ${keys('s', 's.sale_date')}`);
  const delivery = await deliveryQuery(bound, scope, w, (cond) => `
    select ${keys('de', 'd.complete_date')} as k, ${sums('de', 'deli_ea', 'offercost', 'de.offercost * de.deli_ea', SIGN)}
    from ${DELIVERY_LINES} left join goods g on g.goodscode = de.goodscode${nameJoin('de')}
    where ${cond} ${kindCond}${nameCond('de')}
    group by ${keys('de', 'd.complete_date')}`);
  const names = by === 'biz'
    ? new Map((await source.query('select bizcode, name from biz')).map((r) => [String(r.bizcode).trimEnd(), String(r.name ?? '')]))
    : null;
  const rows: Row[] = merge((r) => String(r.k ?? '').trimEnd(), pos, delivery).map(([key, v]) => ({
    ...(names ? { bizcode: key, bizname: names.get(key) || key } : { sale_date: dashedKey(key) }),
    ...Object.fromEntries(TAX_FIELDS.map((f) => [f, n(v[f])])),
    vat: n(v.taxed) - n(v.supply),
  }));
  return names ? rows.sort((a, b) => String(a.bizname).localeCompare(String(b.bizname), 'ko') || String(a.bizcode).localeCompare(String(b.bizcode))) : rows;
}

const taxByDate = (screen: 'bm592' | 'bm563'): Report =>
  define(screen, period({ ...checks, kind: code }), async (source, user, p) => {
    check(user, p);
    return taxRows(source, scopeOfChecks(p.sales), p, screen === 'bm563' ? 'month' : 'date', p.kind);
  });
const taxBySupplier = define('bm591', period({ ...checks, kind: code, bizName: text }), async (source, user, p) => {
  check(user, p);
  return taxRows(source, scopeOfChecks(p.sales), p, 'biz', p.kind, p.bizName);
});

// ── 요일×구간 (uBM586 시간대, 588 금액대) ──
export const HOUR_BANDS = ['10시 이전', '10:00 ~ 11:00', '11:00 ~ 12:00', '12:00 ~ 13:00', '13:00 ~ 14:00', '14:00 ~ 15:00',
  '15:00 ~ 16:00', '16:00 ~ 17:00', '17:00 ~ 18:00', '18:00 ~ 19:00', '19:00 ~ 20:00', '20:00 ~ 21:00', '21:00 ~ 22:00', '22시 이후'];
const hourBand = (hour: number) => (hour <= 9 ? 0 : hour >= 22 ? 13 : hour - 9);
const LIMITS = [10_000, 20_000, 30_000, 40_000, 50_000, 60_000, 70_000, 80_000, 90_000, 100_000, 200_000, 300_000, 400_000,
  500_000, 600_000, 700_000, 800_000, 900_000, 1_000_000];
export const AMOUNT_BANDS = [...LIMITS.map((v) => `${v.toLocaleString('ko-KR')}원 미만`), '1,000,000원 이상'];

const ITEMS = [['money', '판매금액'], ['ea', '판매수량'], ['cnt', '고객수']] as const;

/**
 * 행: 판매일수, 구간마다 (판매금액·수량·고객수·구성비), 합계 4줄. 열: 요일, 일평균, 합계.
 * 구간의 구성비는 그 요일(열) 판매금액 안에서의 비중, 합계의 구성비는 요일별 비중(원본과 같음)
 */
export function weekdayMatrix(rows: Row[], bands: string[], from: string, to: string): Row[] {
  const days = Array<number>(7).fill(0);
  for (let d = from; d <= to; d = addDays(d, 1)) days[weekday(d) - 1]++;
  const dayCount = days.reduce((a, b) => a + b, 0);
  const zero = () => Array<number>(7).fill(0);
  const cells = bands.map(() => ({ money: zero(), ea: zero(), cnt: zero() }));
  const all = { money: zero(), ea: zero(), cnt: zero() };
  for (const r of rows) {
    const day = weekday(String(r.sale_date)) - 1;
    for (const [field] of ITEMS) {
      cells[Number(r.band)][field][day] += n(r[field]);
      all[field][day] += n(r[field]);
    }
  }
  const sum = (v: number[]) => v.reduce((a, b) => a + b, 0);
  const line = (band: string, item: string, values: number[], extra: Row = {}): Row => ({
    band, item, ...Object.fromEntries(values.map((v, i) => [`d${i}`, v])), avg: Math.round(sum(values) / dayCount), total: sum(values), ...extra,
  });
  const grand = sum(all.money);
  const block = (band: string, v: typeof all) => ITEMS.map(([field, label], i) => line(i ? '' : band, label, v[field]));
  const share = (values: number[], whole: number[]): Row => ({
    band: '', item: '구성비', pct: 1,
    ...Object.fromEntries(values.map((v, i) => [`d${i}`, ratio(v, whole[i])])),
    avg: ratio(sum(values), sum(whole)), total: ratio(sum(values), sum(whole)),
  });
  return [
    line('', '판매일수', days, { avg: null }),
    ...cells.flatMap((v, i) => [...block(bands[i], v), share(v.money, all.money)]),
    ...block('합   계', all).map((r) => ({ ...r, tone: 'sub' })),
    {
      band: '', item: '구성비', pct: 1, tone: 'sub',
      ...Object.fromEntries(all.money.map((v, i) => [`d${i}`, ratio(v, grand)])), avg: grand ? 100 : 0, total: grand ? 100 : 0,
    },
  ];
}

/** 전표마다 한 행(수량, 판매가 합, 정가 합). sale과 salede, tsale과 tsalede를 짝지어 읽는다 */
const slips = (cond: string, lineCond: string) => ['', 't']
  .map((t) => `select s.branchcode, s.sale_date, s.sale_time, s.pos_no, s.salecode, sd.ea, sd.price, sd.dc_price, sd.goodscode
               from ${t}sale s join ${t}salede sd on s.branchcode = sd.branchcode and s.pos_no = sd.pos_no and s.salecode = sd.salecode
               where ${cond}s.cancel_flag = '0' and ${lineCond} and s.sale_date between :fromDate and :toDate`)
  .join(' union all ');
const PER_SLIP = 'l.branchcode, l.sale_date, l.sale_time, l.pos_no, l.salecode';

const byWeekdayHour = define('bm586', period({ branch: code }), async (source, user, p) => {
  check(user, p);
  const { cond, params } = where(p, 's.branchcode');
  const rows = await source.query(
    `select sale_date, substr(sale_time, 1, 2) as hh, count(*) as cnt, sum(ea) as ea, sum(paid) as money
     from (select ${PER_SLIP}, sum(l.ea) as ea, sum(l.ea * l.dc_price) as paid
           from (${slips(cond, "sd.salediv_flag in ('1', '2')")}) l group by ${PER_SLIP}) t
     group by sale_date, substr(sale_time, 1, 2)`, params);
  if (!rows.length) return [];
  return weekdayMatrix(rows.map((r) => ({ ...r, band: hourBand(Number(r.hh)) })), HOUR_BANDS, p.from, p.to);
});

const byWeekdayAmount = define('bm588', period({ branch: code }), async (source, user, p) => {
  check(user, p);
  const { cond, params } = where(p, 's.branchcode');
  // 반품으로 금액이 음수인 전표는 가장 낮은 구간에 넣는다(원본은 직전 전표의 구간에 섞였다)
  const band = `case ${LIMITS.map((v, i) => `when money < ${v} then ${i}`).join(' ')} else ${LIMITS.length} end`;
  const rows = await source.query(
    `select sale_date, ${band} as band, count(*) as cnt, sum(ea) as ea, sum(money) as money
     from (select s.branchcode, s.sale_date, s.pos_no, s.salecode, sum(s.ea) as ea, sum(s.sale_money) as money
           from ${SALEDE} s
           where ${cond}s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate
           group by s.branchcode, s.sale_date, s.pos_no, s.salecode) t
     group by sale_date, ${band}`, params);
  if (!rows.length) return [];
  return weekdayMatrix(rows, AMOUNT_BANDS, p.from, p.to);
});

// ── 시간대별 (uBM587) ──
const byHour = define('bm587', period({ branch: code, kind: code, weekday: z.enum(['0', '1', '2', '3', '4', '5', '6', '7']) }), async (source, user, p) => {
  check(user, p);
  const { cond, params } = where(p, 's.branchcode');
  const rows = await source.query(
    `select sale_date, substr(sale_time, 1, 2) as hh, count(*) as cnt, sum(ea) as ea, sum(list) as list, sum(paid) as paid
     from (select ${PER_SLIP}, sum(l.ea) as ea, sum(l.ea * l.price) as list, sum(l.ea * l.dc_price) as paid
           from (${slips(cond, "sd.salediv_flag in ('1', '2')")}) l left join goods g on g.goodscode = l.goodscode
           ${p.kind === '0' ? '' : 'where g.book_or_not = :kind'}
           group by ${PER_SLIP}) t
     group by sale_date, substr(sale_time, 1, 2)`, { ...params, kind: p.kind });
  const chosen = p.weekday === '0' ? rows : rows.filter((r) => weekday(String(r.sale_date)) === Number(p.weekday));
  if (!chosen.length) return [];
  const total = (list: Row[], f: string) => list.reduce((a, r) => a + n(r[f]), 0);
  const whole = Object.fromEntries(['cnt', 'ea', 'list', 'paid'].map((f) => [f, total(chosen, f)]));
  return HOUR_BANDS.map((hour, band) => {
    const mine = chosen.filter((r) => hourBand(Number(r.hh)) === band);
    const v = Object.fromEntries(['cnt', 'ea', 'list', 'paid'].map((f) => [f, total(mine, f)]));
    const discount = v.list - v.paid;
    return {
      hour, ...v, discount,
      cnt_p: ratio(v.cnt, whole.cnt), ea_p: ratio(v.ea, whole.ea), list_p: ratio(v.list, whole.list), paid_p: ratio(v.paid, whole.paid),
      discount_p: ratio(discount, v.list),
      per: v.cnt ? Math.round(v.paid / v.cnt) : 0,
    };
  });
});

// ── 추이·실적 (uBM994~998): (지점, 구분)별 금액 ──
/**
 * 긴 기간은 `months`달씩 나눠 조회한다. 업무 DB는 한 번에 30초 제한이 있다.
 * 전 지점 조회는 기간이 짧아도 상품 명세 전체를 읽으므로(색인이 지점+일자) 잘게 나누면 더 느리다. 1년 단위로 나눈다
 */
export function splitMonths(from: string, to: string, months: number): { from: string; to: string }[] {
  const out: { from: string; to: string }[] = [];
  for (let start = from; start <= to;) {
    const next = new Date(Date.UTC(+start.slice(0, 4), +start.slice(4, 6) - 1 + months, 1)).toISOString().slice(0, 10).replaceAll('-', '');
    const end = addDays(next, -1);
    out.push({ from: start, to: end < to ? end : to });
    start = next;
  }
  return out;
}

/** POS를 지점 구분으로 거를 때 남길 지점. null이면 전부 */
async function branchesOf(source: DataSource, kinds: string[] | null) {
  const rows = await source.query('select branchcode, biz_kind from branch');
  return new Set(rows.filter((r) => !kinds || kinds.includes(String(r.biz_kind).trim())).map((r) => String(r.branchcode)));
}

/** 기간 안의 (지점, 구분, 날짜 앞 `length`자리)별 매출과 매입원가. 구분은 도서~잡화 */
async function kindSales(source: DataSource, scope: Scope, w: Where, length: number): Promise<Row[]> {
  const kinds = `g.book_or_not in (${Object.keys(KIND_NAMES).map((k) => `'${k}'`).join(', ')})`;
  const out: Row[] = [];
  // 지점 구분(biz_kind)은 조인하지 않고 받은 뒤 거른다: branch를 조인하면 실행 계획이 바뀌어 1년 조회가 10초에서 30초로 늘었다
  const posBranches = scope.posKinds?.length === 0 ? null : await branchesOf(source, scope.posKinds);
  for (const part of splitMonths(w.from, w.to, 12)) {
    const chunk = { ...w, ...part };
    // 두 테이블을 합친 뷰로 읽으면 전 지점 1년이 제한 시간을 넘는다. 따로 조회해 더한다
    for (const table of posBranches ? ['salede', 'tsalede'] : []) {
      const { cond, params } = where(chunk, 's.branchcode');
      const rows = await source.query(`
        select s.branchcode, g.book_or_not as kind, substr(s.sale_date, 1, ${length}) as k,
               sum(s.sale_money) as money, sum(trunc(s.price * s.ea * s.buy_rate / 100)) as buy
        from ${table} s join goods g on g.goodscode = s.goodscode
        where ${cond}s.salediv_flag in ('1', '2') and ${kinds} and s.sale_date between :fromDate and :toDate
        group by s.branchcode, g.book_or_not, substr(s.sale_date, 1, ${length})`, params);
      out.push(...rows.filter((r) => posBranches!.has(String(r.branchcode))));
    }
    out.push(...await deliveryQuery(source, scope, chunk, (cond) => `
      select d.branchcode, g.book_or_not as kind, substr(d.complete_date, 1, ${length}) as k,
             sum(${SIGN} * de.offercost * de.deli_ea) as money, sum(${SIGN} * trunc(de.price * de.deli_ea * de.buyrate / 100)) as buy
      from ${DELIVERY_LINES} join goods g on g.goodscode = de.goodscode
      where ${cond} and ${kinds}
      group by d.branchcode, g.book_or_not, substr(d.complete_date, 1, ${length})`));
  }
  return out.map((r) => ({ ...r, branchcode: String(r.branchcode), kind: String(r.kind).trim(), k: String(r.k) }));
}

/** 월 목표. special_flag 1: 일반, 2: 특판, 3: 지점간, 4: 온라인 */
async function plans(source: DataSource, w: Where, years: string, month: string | null, flags: string[]): Promise<Row[]> {
  if (!flags.length) return [];
  const { cond, params } = where(w, 'branchcode');
  const rows = await source.query(
    `select branchcode, kind_flag as kind, special_flag, month, sum(plan_money) as plan
     from offer_plan
     where ${cond}year = :year ${month ? 'and month = :month' : ''} and special_flag in (${flags.map((f) => `'${f}'`).join(', ')})
     group by branchcode, kind_flag, special_flag, month`,
    { ...params, year: years, ...(month ? { month } : {}) });
  return rows.map((r) => ({ ...r, branchcode: String(r.branchcode), kind: String(r.kind).trim() }));
}
/** 원본과 같이 POS를 보면 일반 목표, 특판을 보면 특판 목표를 더한다 */
const planFlags = (scope: Scope) => [...(scope.posKinds?.length === 0 ? [] : ['1']), ...(scope.styles?.length === 0 ? [] : ['2'])];

type Cells = Map<string, Row>;
function put(cells: Cells, r: Row, field: string, value: number) {
  const key = `${r.branchcode}|${r.kind}`;
  const row = cells.get(key) ?? { branchcode: r.branchcode, kind: r.kind };
  row[field] = n(row[field]) + value;
  cells.set(key, row);
}
/** 지점·구분 순으로, 이름을 붙이고 없는 값은 0 */
async function finish(source: DataSource, user: User, cells: Cells, fields: string[]): Promise<Row[]> {
  const names = new Map((await source.query('select branchcode, name, nickname from branch'))
    .map((r) => [String(r.branchcode), String(r.nickname || r.name)]));
  const everything = user.branches.some((b) => b.code === ALL_BRANCHES);
  return [...cells.entries()].sort(([a], [b]) => (a < b ? -1 : 1))
    .map(([, v]) => v)
    .filter((v) => names.has(String(v.branchcode)) && KIND_NAMES[String(v.kind)] && (everything || user.branches.some((b) => b.code === v.branchcode)))
    .map((v) => ({
      ...v, ...Object.fromEntries(fields.map((f) => [f, n(v[f])])),
      branchname: names.get(String(v.branchcode))!, kindname: KIND_NAMES[String(v.kind)],
    }));
}

const year = z.string().regex(/^(19|20)\d{2}$/, '조회년도를 확인하세요');

const yearly = define('bm998', z.object({ ...checks, year }), async (source, user, p) => {
  check(user, p);
  const y = Number(p.year);
  const rows = await kindSales(source, scopeOfChecks(p.sales), { ...p, from: `${y - YEARS + 1}0101`, to: `${y}1231` }, 4);
  const cells: Cells = new Map();
  for (const r of rows) {
    const i = y - Number(r.k);
    put(cells, r, `m${i}`, n(r.money));
    put(cells, r, `b${i}`, n(r.buy));
  }
  return finish(source, user, cells, Array.from({ length: YEARS }, (_, i) => [`m${i}`, `b${i}`]).flat());
});

/** 월별(한 해) / 일별(한 달). `last`는 자료가 있는 마지막 달(일) */
async function spread(source: DataSource, user: User, p: Condition, length: 6 | 8): Promise<Row[]> {
  const rows = await kindSales(source, scopeOfChecks(p.sales), p, length);
  const cells: Cells = new Map();
  let last = 0;
  for (const r of rows) {
    const index = Number(String(r.k).slice(length - 2));
    last = Math.max(last, index);
    put(cells, r, `p${index}`, n(r.money));
    put(cells, r, 'total', n(r.money));
  }
  const fields = Array.from({ length: last }, (_, i) => `p${i + 1}`);
  return (await finish(source, user, cells, [...fields, 'total'])).map((r) => ({ ...r, last }));
}
const monthly = define('bm996', z.object({ ...checks, year }), async (source, user, p) => {
  check(user, p);
  return spread(source, user, { ...p, from: `${p.year}0101`, to: `${p.year}1231` }, 6);
});
const daily = define('bm997', z.object({ ...checks, month: z.string().regex(/^(19|20)\d{2}(0[1-9]|1[0-2])$/, '조회월을 확인하세요') }), async (source, user, p) => {
  check(user, p);
  const end = new Date(Date.UTC(+p.month.slice(0, 4), +p.month.slice(4), 0)).getUTCDate();
  return spread(source, user, { ...p, from: `${p.month}01`, to: `${p.month}${end}` }, 8);
});

/** 1년 전 같은 날. 2월 29일은 28일 */
export function yearBefore(ymd: string): string {
  const y = Number(ymd.slice(0, 4)) - 1;
  const last = new Date(Date.UTC(y, Number(ymd.slice(4, 6)), 0)).getUTCDate();
  return `${y}${ymd.slice(4, 6)}${String(Math.min(Number(ymd.slice(6, 8)), last)).padStart(2, '0')}`;
}
const monthEnd = (ymd: string) => `${ymd.slice(0, 6)}${new Date(Date.UTC(+ymd.slice(0, 4), +ymd.slice(4, 6), 0)).getUTCDate()}`;

const dailyReport = define('bm994', z.object({ ...checks, date }), async (source, user, p) => {
  check(user, p);
  const scope = scopeOfChecks(p.sales);
  const before = yearBefore(p.date);
  const cells: Cells = new Map();
  for (const [day, fields] of [[p.date, ['day', 'mtd', 'month']], [before, ['last_day', 'last_mtd', 'last_month']]] as const) {
    const [same, toDate, whole] = fields;
    const rows = await kindSales(source, scope, { ...p, from: `${day.slice(0, 6)}01`, to: monthEnd(day) }, 8);
    for (const r of rows) {
      if (r.k === day) put(cells, r, same, n(r.money));
      if (String(r.k) <= day) put(cells, r, toDate, n(r.money));
      put(cells, r, whole, n(r.money));
    }
  }
  for (const r of await plans(source, { ...p, from: p.date, to: p.date }, p.date.slice(0, 4), p.date.slice(4, 6), planFlags(scope))) put(cells, r, 'plan', n(r.plan));
  return finish(source, user, cells, ['day', 'last_day', 'mtd', 'last_mtd', 'month', 'last_month', 'plan']);
});

const monthlyParams = z.object({ ...checks, from: date, to: date, from2: date, to2: date }).superRefine((v, ctx) => {
  for (const [from, to] of [[v.from, v.to], [v.from2, v.to2]]) {
    for (const issue of period({}).safeParse({ from, to }).error?.issues ?? []) ctx.addIssue({ code: 'custom', message: issue.message });
  }
});
const monthlyReport = define('bm995', monthlyParams, async (source, user, p) => {
  check(user, p);
  const scope = scopeOfChecks(p.sales);
  const cells: Cells = new Map();
  // 진도는 조회기간·대비기간 시작일이 속한 해 전체로 본다. 기간이 그 해 안이면 한 번 읽어 둘 다 구한다
  for (const [from, to, money, buy, whole] of [[p.from, p.to, 'now', 'now_buy', 'year'], [p.from2, p.to2, 'before', 'before_buy', 'last_year']]) {
    const y = from.slice(0, 4);
    const inside = to.slice(0, 4) === y;
    const rows = await kindSales(source, scope, { ...p, from: `${y}0101`, to: `${y}1231` }, 8);
    for (const r of rows) put(cells, r, whole, n(r.money));
    const period = inside ? rows.filter((r) => String(r.k) >= from && String(r.k) <= to) : await kindSales(source, scope, { ...p, from, to }, 8);
    for (const r of period) {
      put(cells, r, money, n(r.money));
      put(cells, r, buy, n(r.buy));
    }
  }
  // 원본과 같이 목표는 조회기간 종료일의 해 전체
  for (const r of await plans(source, p, p.to.slice(0, 4), null, planFlags(scope))) put(cells, r, 'plan', n(r.plan));
  return finish(source, user, cells, ['now', 'now_buy', 'before', 'before_buy', 'plan', 'year', 'last_year']);
});

// ── 매출실적현황 (uBM992): 월별 목표 대비 실적 ──
const planResult = define('bm992', z.object({ branch: code, kind: code, year }), async (source, user, p) => {
  check(user, p);
  const w: Where = { branch: p.branch, from: `${p.year}0101`, to: `${p.year}1231` };
  const kindCond = p.kind === '0' ? '' : 'and g.book_or_not = :kind ';
  const bound: DataSource = { ...source, query: (sql, params) => source.query(sql, { ...params, ...(p.kind === '0' ? {} : { kind: p.kind }) }) };
  const months = new Map<string, Row>();
  const add = (month: string, field: string, value: number) => {
    const row = months.get(month) ?? {};
    row[field] = n(row[field]) + value;
    months.set(month, row);
  };
  // 묶음 번호: 0 일반(오프라인 POS), 1 특판(유형 0), 2 지점간(유형 1), 3 온라인(온라인 POS와 유형 2)
  const take = (rows: Row[], group: number) => {
    for (const r of rows) {
      add(String(r.k), `sale${group}`, n(r.money));
      add(String(r.k), `net${group}`, n(r.net));
    }
  };
  const [offline, online] = [await branchesOf(source, ['0']), await branchesOf(source, ['1'])];
  for (const part of splitMonths(w.from, w.to, 12)) {
    for (const table of ['salede', 'tsalede']) {
      const { cond, params } = where({ ...w, ...part }, 's.branchcode');
      const rows = await bound.query(`
        select s.branchcode, substr(s.sale_date, 5, 2) as k, sum(s.sale_money) as money, sum(${netOf('s.sale_money', 'round')}) as net
        from ${table} s left join goods g on g.goodscode = s.goodscode
        where ${cond}s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate ${kindCond}
        group by s.branchcode, substr(s.sale_date, 5, 2)`, params);
      take(rows.filter((r) => offline.has(String(r.branchcode))), 0);
      take(rows.filter((r) => online.has(String(r.branchcode))), 3);
    }
    for (const [style, group] of [['0', 1], ['1', 2], ['2', 3]] as const) {
      take(await deliveryQuery(bound, { posKinds: [], styles: [style] }, { ...w, ...part }, (cond) => `
        select substr(d.complete_date, 5, 2) as k, sum(${SIGN} * de.offercost * de.deli_ea) as money,
               sum(${SIGN} * (${netOf('de.offercost * de.deli_ea', 'round')})) as net
        from ${DELIVERY_LINES} left join goods g on g.goodscode = de.goodscode
        where ${cond} ${kindCond}
        group by substr(d.complete_date, 5, 2)`), group);
    }
  }
  for (const r of await plans(source, w, p.year, null, ['1', '2', '3', '4'])) {
    if (p.kind === '0' || r.kind === p.kind) add(String(r.month).trim(), `plan${Number(r.special_flag) - 1}`, n(r.plan));
  }
  const last = PLAN_GROUPS.length;
  return [...months.entries()].sort(([a], [b]) => (a < b ? -1 : 1)).map(([month, v]) => {
    const row: Row = { month };
    for (const name of ['plan', 'sale', 'net']) {
      for (let i = 0; i < last; i++) row[`${name}${i}`] = n(v[`${name}${i}`]);
      row[`${name}${last}`] = PLAN_GROUPS.reduce((a, _, i) => a + n(v[`${name}${i}`]), 0);
    }
    for (let i = 0; i <= last; i++) row[`rate${i}`] = n(row[`plan${i}`]) && n(row[`sale${i}`]) ? (n(row[`sale${i}`]) / n(row[`plan${i}`])) * 100 : null;
    return row;
  });
});

const trendIds: ScreenId[] = ['bm582', 'bm583', 'bm591', 'bm592', 'bm563', 'bm998', 'bm996', 'bm997', 'bm994', 'bm995'];
export const TREND_REPORTS: Record<string, Report> = {
  bm582: publishers,
  bm583: tradeByDate,
  bm591: taxBySupplier,
  bm592: taxByDate('bm592'),
  bm563: taxByDate('bm563'),
  bm586: byWeekdayHour,
  bm587: byHour,
  bm588: byWeekdayAmount,
  bm998: yearly,
  bm996: monthly,
  bm997: daily,
  bm994: dailyReport,
  bm995: monthlyReport,
  bm992: planResult,
  ...Object.fromEntries(trendIds.map((id) => [`${id}/groups`, groupList(id)])),
};
