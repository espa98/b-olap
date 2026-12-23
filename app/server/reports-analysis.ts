// 1단계 4번 묶음: 영업분석 (uBM1011~1016, 1023). 전표·상품 명세·특판을 따로 집계해 기간/대분류별로 합친다
import { z } from 'zod';
import { ALL_BRANCHES, decreased, ratio, styleName, type Row, type ScreenId } from '../shared/screens.ts';
import { requireBranch, type User } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';
import { base, code, date, define, period, text, type Report } from './report-kit.ts';
import { groupList } from './reports-branch.ts';

const SALE = '(select * from sale union all select * from tsale)';
const SALEDE = '(select * from salede union all select * from tsalede)';
const n = (v: unknown) => Number(v ?? 0);

/** 과세(vat_flag 'D') 줄은 1.1로 나눠 버린다. `* 10 / 11`은 나누어 떨어지는 값에서 오차가 없다 */
export const netOf = (money: string, round = 'trunc') => `case when vat_flag = 'D' then ${round}((${money}) * 10 / 11) else ${money} end`;

/** 조회 조건: POS는 지점 구분(biz_kind), 특판은 매출처 유형(biz_style)으로 거른다. null이면 거르지 않고, 빈 목록이면 조회하지 않는다 */
export interface Scope {
  posKinds: string[] | null;
  styles: string[] | null;
}

const SALES_KINDS = ['pos', 'dv1', 'dv2', 'dv3'] as const;
/** 체크박스 "전체/일반/특판/지점간이동/온라인" (uBM1013~1023). 온라인은 온라인 지점의 POS와 유형 2 특판 */
export function scopeOfChecks(sales: string): Scope {
  const on = new Set(sales.split(','));
  if (on.has('all')) return { posKinds: ['0', '1'], styles: ['0', '1', '2'] };
  return {
    posKinds: [on.has('pos') ? '0' : '', on.has('dv3') ? '1' : ''].filter(Boolean),
    styles: [on.has('dv1') ? '0' : '', on.has('dv2') ? '1' : '', on.has('dv3') ? '2' : ''].filter(Boolean),
  };
}
/** 구분 목록 "전체/일반/특판" (uBM1011, 1012). 특판은 유형 0만 */
export const scopeOfKind = (kind: '0' | '1' | '2'): Scope => ({ posKinds: kind === '2' ? [] : null, styles: kind === '1' ? [] : ['0'] });

export interface Where {
  from: string;
  to: string;
  branch: string;
  group?: string;
}
const inList = (column: string, values: string[]) => `${column} in (${values.map((v) => `'${v}'`).join(', ')})`; // 값은 위에서 고정한 것만

/** 지점 조건. "전 지점"이면 지점 분류(지점코드 앞자리)로만 거른다 */
export function where(w: Where, column: string): { cond: string; params: Params } {
  if (w.branch !== ALL_BRANCHES) return { cond: `${column} = :branchCode and `, params: { ...base(w), branchCode: w.branch } };
  if (!w.group || w.group === '0') return { cond: '', params: base(w) };
  return { cond: `${column} like :prefix and `, params: { ...base(w), prefix: `${Number(w.group) + 1}%` } };
}

/** 집계 단위: 일자 또는 월 */
export const bucket = (column: string, monthly: boolean) => (monthly ? `substr(${column}, 1, 6)` : column);
export const dashedKey = (key: string) => [key.slice(0, 4), key.slice(4, 6), key.slice(6, 8)].filter(Boolean).join('-');

const posKindJoin = (scope: Scope, column: string) => ({
  join: scope.posKinds ? ` join branch bh on bh.branchcode = ${column} and ${inList('bh.biz_kind', scope.posKinds)}` : '',
  skip: scope.posKinds?.length === 0,
});

export async function posQuery(source: DataSource, scope: Scope, w: Where, column: string, sql: (join: string, cond: string) => string) {
  const { join, skip } = posKindJoin(scope, column);
  if (skip) return [];
  const { cond, params } = where(w, column);
  return source.query(sql(join, cond), params);
}

export async function deliveryQuery(source: DataSource, scope: Scope, w: Where, sql: (cond: string) => string) {
  if (scope.styles?.length === 0) return [];
  const { cond, params } = where(w, 'd.branchcode');
  const style = scope.styles ? `${inList('b.biz_style', scope.styles)} and ` : '';
  return source.query(sql(`${cond}${style}d.state_flag in ('2', '4') and d.complete_date between :fromDate and :toDate`), params);
}

/** 여러 결과를 같은 키끼리 더한다 */
export function merge(keyOf: (r: Row) => string, ...sources: Row[][]): [string, Row][] {
  const out = new Map<string, Row>();
  for (const rows of sources) {
    for (const r of rows) {
      const key = keyOf(r);
      const acc = out.get(key) ?? {};
      for (const [field, value] of Object.entries(r)) if (typeof value === 'number') acc[field] = n(acc[field]) + value;
      out.set(key, acc);
    }
  }
  return [...out.entries()].sort(([a], [b]) => (a < b ? -1 : a > b ? 1 : 0));
}

// ── 결재방법별 (uBM1011, 1013, 1015) ──
const PAYMENTS = ['cash_money', 'card_money', 'coupon_money', 'exchange_money', 'mileage_money', 'coupon1_money', 'coupon2_money'];

async function payments(source: DataSource, scope: Scope, w: Where, monthly: boolean, deliveryRound: 'round' | 'trunc'): Promise<Row[]> {
  const k = bucket('s.sale_date', monthly);
  const net = (x: string) => `sum(coalesce(${x}, 0))`;
  const slips = await posQuery(source, scope, w, 's.branchcode', (join, cond) => `
    select ${k} as k, count(s.salecode) as sale_count, ${net('s.dc_money')} as sale_money,
           sum(s.cash_money - s.cash_repay - s.return_money) as cash_money,
           sum(s.card_money - s.card_repay + s.easypay_money - s.easypay_repay) as card_money,
           sum(s.coupon_money - s.coupon_repay) as coupon_money, sum(s.exchange_money - s.exchange_repay) as exchange_money,
           sum(s.mileage_money - s.mileage_repay) as mileage_money, sum(s.coupon1_money - s.coupon1_repay) as coupon1_money,
           sum(s.coupon2_money - s.coupon2_repay) as coupon2_money
    from ${SALE} s${join}
    where ${cond}s.cancel_flag = '0' and s.sale_date between :fromDate and :toDate
    group by ${k}`);
  const lines = await posQuery(source, scope, w, 's.branchcode', (join, cond) => `
    select ${k} as k, sum(s.ea) as sale_ea, sum(${netOf('s.sale_money')}) as net
    from ${SALEDE} s${join}
    where ${cond}s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate
    group by ${k}`);
  const d = bucket('d.complete_date', monthly);
  const sign = "(case when d.state_flag = '2' then 1 else -1 end)";
  const delivered = await deliveryQuery(source, scope, w, (cond) => `
    select ${d} as k, sum(${sign} * de.deli_ea) as sale_ea,
           sum(${sign} * de.offercost * de.deli_ea) as sale_money, sum(${sign} * de.offercost * de.deli_ea) as bill_money,
           sum(${sign} * (${netOf('de.offercost * de.deli_ea', deliveryRound)})) as net
    from delivery d join biz b on b.bizcode = d.bizcode
    join deliveryde de on de.branchcode = d.branchcode and de.deli_no = d.deli_no
    where ${cond}
    group by ${d}`);
  // 특판 매출건수는 상품 줄이 없는 전표도 센다(담당자 답변 2차 14번)
  const notes = await deliveryQuery(source, scope, w, (cond) => `
    select ${d} as k, count(d.deli_no) as sale_count
    from delivery d join biz b on b.bizcode = d.bizcode
    where ${cond}
    group by ${d}`);
  return merge((r) => String(r.k), slips, lines, delivered, notes).map(([key, v]) => ({
    sale_date: dashedKey(key),
    ...Object.fromEntries(['sale_count', 'sale_ea', 'sale_money', ...PAYMENTS, 'bill_money', 'net'].map((f) => [f, n(v[f])])),
    vat: n(v.sale_money) - n(v.net),
  }));
}

// ── 상품분류별 (uBM1012, 1014, 1016, 1023) ──
const BOOK_KINDS = ['1', '2', '3', '4', '5'];

/** 상품 명세 한 묶음(상품 구분·대분류·중분류)을 화면의 열 값으로 나눈다 */
export function goodsBuckets(r: Row, from: 'pos' | 'delivery'): Row {
  const [kind, c1, c2] = [r.book_or_not, r.oncate1_code, r.oncate2_code].map((v) => String(v ?? '').trim());
  const money = n(r.money);
  const amount = (on: boolean) => (on ? money : 0);
  // 학습·어린이는 도서에서, 사인회는 음반에서 빼서 따로 보인다. 특판에는 사인회가 없다
  const study = amount(kind === '1' && c1 === '16');
  const child = amount(kind === '1' && c1 === '12');
  const signing = amount(from === 'pos' && kind === '2' && c1 === '99' && c2 === '88');
  const known = BOOK_KINDS.includes(kind);
  return {
    sale_ea: n(r.sale_ea), study, child, signing,
    book: amount(kind === '1') - study - child,
    music: amount(kind === '2') - signing,
    stationery: amount(kind === '3'),
    misc: amount(kind === '4'),
    food: amount(kind === '5'),
    // 일반매출은 POS의 다섯 구분 합, 특판매출은 특판 전체
    summary: from === 'pos' && known ? money : 0,
    special: amount(from === 'delivery'),
    net: n(r.net),
  };
}

const GOODS_FIELDS = ['sale_ea', 'book', 'study', 'child', 'music', 'stationery', 'misc', 'food', 'signing', 'summary', 'special', 'net'];
function goodsRow(v: Row): Row {
  const total = n(v.summary) + n(v.special);
  return { ...Object.fromEntries(GOODS_FIELDS.map((f) => [f, n(v[f])])), total, vat: total - n(v.net) };
}

/** `key`: 일자/월. 없으면(uBM1023) 상품 구분·대분류로 묶는다 */
async function goodsLines(source: DataSource, scope: Scope, w: Where, monthly: boolean | null) {
  const select = (column: string) => (monthly === null ? '' : `${bucket(column, monthly)} as k, `);
  const group = (column: string) => (monthly === null ? '' : `${bucket(column, monthly)}, `);
  const pos = await posQuery(source, scope, w, 's.branchcode', (join, cond) => `
    select ${select('s.sale_date')}g.book_or_not, g.oncate1_code, g.oncate2_code,
           sum(s.ea) as sale_ea, sum(s.sale_money) as money, sum(${netOf('s.sale_money')}) as net
    from ${SALEDE} s join goods g on g.goodscode = s.goodscode${join}
    where ${cond}s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate
    group by ${group('s.sale_date')}g.book_or_not, g.oncate1_code, g.oncate2_code`);
  // 수량·금액 모두 반품을 뺀다. 원본은 수량에 반품을 더했다(담당자 답변 2차 13번)
  const sign = "(case when d.state_flag = '2' then 1 else -1 end)";
  const delivery = await deliveryQuery(source, scope, w, (cond) => `
    select ${select('d.complete_date')}g.book_or_not, g.oncate1_code, g.oncate2_code,
           sum(${sign} * de.deli_ea) as sale_ea, sum(${sign} * de.offercost * de.deli_ea) as money,
           sum(${sign} * (${netOf('de.offercost * de.deli_ea')})) as net
    from delivery d join biz b on b.bizcode = d.bizcode
    join deliveryde de on de.branchcode = d.branchcode and de.deli_no = d.deli_no
    join goods g on g.goodscode = de.goodscode
    where ${cond}
    group by ${group('d.complete_date')}g.book_or_not, g.oncate1_code, g.oncate2_code`);
  const split = (rows: Row[], from: 'pos' | 'delivery') =>
    rows.map((r) => ({
      ...goodsBuckets(r, from),
      key: monthly === null ? `${String(r.book_or_not ?? '').trim()}|${String(r.oncate1_code ?? '').trim()}` : String(r.k),
    }));
  return [split(pos, 'pos'), split(delivery, 'delivery')];
}

async function goodsByDate(source: DataSource, scope: Scope, w: Where, monthly: boolean): Promise<Row[]> {
  const [pos, delivery] = await goodsLines(source, scope, w, monthly);
  const k = bucket('s.sale_date', monthly);
  const slips = await posQuery(source, scope, w, 's.branchcode', (join, cond) => `
    select ${k} as k, count(s.salecode) as sale_count
    from ${SALE} s${join}
    where ${cond}s.cancel_flag = '0' and s.sale_date between :fromDate and :toDate
    group by ${k}`);
  const d = bucket('d.complete_date', monthly);
  const notes = await deliveryQuery(source, scope, w, (cond) => `
    select ${d} as k, count(d.deli_no) as sale_count
    from delivery d join biz b on b.bizcode = d.bizcode
    where ${cond}
    group by ${d}`);
  const keyed = (rows: Row[]) => rows.map((r) => ({ ...r, key: String(r.k) }));
  return merge((r) => String(r.key), pos, delivery, keyed(slips), keyed(notes))
    .map(([key, v]) => ({ sale_date: dashedKey(key), sale_count: n(v.sale_count), ...goodsRow(v) }));
}

const KIND_TEXT: Record<string, string> = { '1': '도서', '2': '음반', '3': '문구', '4': '잡화', '5': 'F/B' };

async function goodsByCategory(source: DataSource, scope: Scope, w: Where): Promise<Row[]> {
  const [pos, delivery] = await goodsLines(source, scope, w, null);
  const names = await source.query('select oncate_kind, oncate1_code, oncate1_name from onlinecategory1');
  const nameOf = new Map(names.map((r) => [`${String(r.oncate_kind).trim()}|${String(r.oncate1_code).trim()}`, String(r.oncate1_name ?? '')]));
  return merge((r) => String(r.key), pos, delivery).map(([key, v]) => {
    const [kind, c1] = key.split('|');
    return { kindtext: KIND_TEXT[kind] ?? '기타', catename: nameOf.get(key) || c1 || '분류미지정', ...goodsRow(v) };
  });
}

/** 매출 구분 체크 값: 'all' 또는 'pos,dv1' */
export const sales = z.string().refine((s) => s.split(',').every((v) => v === 'all' || (SALES_KINDS as readonly string[]).includes(v)), '매출 구분을 확인하세요');

// ── 지점별/매입처별 (uBM581, 589, 598) ──
/** 상품 명세 한 줄의 값. `p`는 테이블 별칭, rate는 매입률 컬럼, paid는 할인 후 단가 */
function tradeSums(p: string, ea: string, rate: string, paid: string, taxed: string, sign: string) {
  const list = `${p}.price * ${p}.${ea}`;
  const sales = `${p}.${paid} * ${p}.${ea}`;
  const cost = `${p}.price * ${p}.${ea} * ${p}.${rate}`;
  const by = (div: string, value: string) => `sum(case when ${p}.buydiv_flag = '${div}' then ${sign} * ${value} else 0 end)`;
  const taxedOnly = (value: string) => `case when ${p}.vat_flag = 'D' then ${value} else 0 end`;
  const net = `case when ${p}.vat_flag = 'D' then trunc((${taxed}) * 10 / 11) else ${taxed} end`;
  return `
    ${by('1', `${p}.${ea}`)} as commit_ea, ${by('1', list)} as commit_money,
    ${by('2', `${p}.${ea}`)} + ${by('3', `${p}.${ea}`)} as sellout_ea, ${by('2', list)} + ${by('3', list)} as sellout_money,
    sum(${sign} * (${list} - ${sales})) as discount_money, sum(${sign} * ${sales}) as sale_money,
    sum(${sign} * (${taxedOnly(`${taxed} - trunc((${taxed}) * 10 / 11)`)})) as vat,
    sum(${sign} * (${net})) as net,
    sum(${sign} * trunc(${cost} / 100)) as buy_money,
    sum(${sign} * (case when ${p}.vat_flag = 'D' then trunc(${cost} / 110) else trunc(${cost} / 100) end)) as buy_net`;
}

/** 묶는 기준별 컬럼. 매출처·매출 구분은 특판에만 있다 */
const TRADE_KEYS = {
  biz: { field: 'bizcode', pos: 's.bizcode', delivery: 'de.bizcode' },
  branch: { field: 'branchcode', pos: 's.branchcode', delivery: 'd.branchcode' },
  customer: { field: 'customercode', pos: '', delivery: 'd.bizcode' },
  style: { field: 'style', pos: '', delivery: 'b.biz_style' },
  pub: { field: 'pubcode', pos: 'g.pubcode', delivery: 'g.pubcode' },
  date: { field: 'ymd', pos: 's.sale_date', delivery: 'd.complete_date' },
} as const;

interface TradeOptions {
  /** 묶는 기준 */
  by: (keyof typeof TRADE_KEYS)[];
  /** 상품 구분(book_or_not). '0'이면 거르지 않는다 */
  kind: string;
  /** 매입처명(상품 명세의 매입처) */
  bizName?: string;
  /** 매출처명(특판 전표의 거래처) */
  customerName?: string;
  /** 출판사명(상품 기준정보의 출판사) */
  pubName?: string;
}

export async function tradeRows(source: DataSource, scope: Scope, w: Where, opt: TradeOptions): Promise<Row[]> {
  const kindCond = opt.kind === '0' ? '' : 'and g.book_or_not = :kind ';
  const nameCond = (p: string) => (opt.bizName ? `and coalesce(b2.name, ${p}.bizcode) like '%' || :bizName || '%' ` : '');
  const customerCond = opt.customerName ? "and coalesce(b.name, d.bizcode) like '%' || :customerName || '%' " : '';
  const nameJoin = (p: string) => (opt.bizName ? ` left join biz b2 on b2.bizcode = ${p}.bizcode` : '')
    + (opt.pubName ? ' left join pub p2 on p2.pubcode = g.pubcode' : '');
  const pubCond = opt.pubName ? "and coalesce(p2.name, g.pubcode) like '%' || :pubName || '%' " : '';
  const extra: Params = {
    ...(opt.kind === '0' ? {} : { kind: opt.kind }),
    ...(opt.bizName ? { bizName: opt.bizName } : {}),
    ...(opt.customerName ? { customerName: opt.customerName } : {}),
    ...(opt.pubName ? { pubName: opt.pubName } : {}),
  };
  const query = (from: string, side: 'pos' | 'delivery', sums: string, cond: string) => `
    select ${opt.by.map((k) => `${TRADE_KEYS[k][side]} as ${TRADE_KEYS[k].field}`).join(', ')}, ${sums}
    from ${from}
    where ${cond}
    group by ${opt.by.map((k) => TRADE_KEYS[k][side]).join(', ')}`;
  const bound: DataSource = { ...source, query: (sql, params) => source.query(sql, { ...params, ...extra }) };

  const pos = await posQuery(bound, scope, w, 's.branchcode', (join, cond) => query(
    `${SALEDE} s left join goods g on g.goodscode = s.goodscode${join}${nameJoin('s')}`, 'pos',
    tradeSums('s', 'ea', 'buy_rate', 'dc_price', 's.sale_money', '1'),
    `${cond}s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate ${kindCond}${nameCond('s')}${pubCond}`));
  const delivery = await deliveryQuery(bound, scope, w, (cond) => query(
    `delivery d join biz b on b.bizcode = d.bizcode
     join deliveryde de on de.branchcode = d.branchcode and de.deli_no = d.deli_no
     left join goods g on g.goodscode = de.goodscode${nameJoin('de')}`, 'delivery',
    tradeSums('de', 'deli_ea', 'buyrate', 'offercost', 'de.offercost * de.deli_ea', "(case when d.state_flag = '2' then 1 else -1 end)"),
    `${cond} ${kindCond}${nameCond('de')}${pubCond}${customerCond}`));

  const fields = opt.by.map((k) => TRADE_KEYS[k].field);
  const keyed = [...pos, ...delivery].map((r) => ({ ...r, ...Object.fromEntries(fields.map((f) => [f, String(r[f] ?? '').trimEnd()])) }));
  const rows = merge((r) => fields.map((f) => r[f]).join('|'), keyed);

  const has = (k: keyof typeof TRADE_KEYS) => opt.by.includes(k);
  const pubNames = has('pub')
    ? new Map((await source.query('select pubcode, name from pub')).map((r) => [String(r.pubcode).trimEnd(), String(r.name ?? '')]))
    : null;
  const bizNames = has('biz') || has('customer')
    ? new Map((await source.query('select bizcode, name from biz')).map((r) => [String(r.bizcode).trimEnd(), String(r.name ?? '')]))
    : null;
  const branchNames = has('branch')
    ? new Map((await source.query('select branchcode, name, nickname from branch')).map((r) => [String(r.branchcode), String(r.nickname || r.name)]))
    : null;

  return rows.map(([key, v]) => {
    const parts = key.split('|');
    const id = Object.fromEntries(fields.map((f, i) => [f, parts[i]]));
    const bizcode = id.bizcode ?? id.customercode;
    const money = n(v.sale_money);
    const cost = n(v.buy_money);
    const margin = money - cost;
    const netMargin = n(v.net) - n(v.buy_net);
    return {
      ...(bizNames ? { bizcode, bizname: bizNames.get(bizcode) || bizcode } : {}),
      ...(branchNames ? { branchcode: id.branchcode, branchname: branchNames.get(id.branchcode) || id.branchcode } : {}),
      ...(has('style') ? { style: id.style, stext: styleName(id.style) } : {}),
      ...(pubNames ? { pubcode: id.pubcode, pubname: pubNames.get(id.pubcode) || id.pubcode || '(미등록)' } : {}),
      ...(has('date') ? { sale_date: dashedKey(id.ymd) } : {}),
      ...Object.fromEntries(['commit_ea', 'commit_money', 'sellout_ea', 'sellout_money', 'discount_money', 'sale_money', 'vat', 'net',
        'buy_money', 'buy_net'].map((f) => [f, n(v[f])])),
      total_ea: n(v.commit_ea) + n(v.sellout_ea),
      total_money: n(v.commit_money) + n(v.sellout_money),
      buy_vat: cost - n(v.buy_net),
      buy_rate: ratio(cost, money),
      buy_net_rate: ratio(n(v.buy_net), n(v.net)),
      margin,
      margin_rate: cost ? ratio(margin, money) : 0,
      net_margin: netMargin,
      net_margin_rate: n(v.buy_net) ? ratio(netMargin, n(v.net)) : 0,
    };
  });
}

const bySupplier = (a: Row, b: Row) =>
  String(a.bizname).localeCompare(String(b.bizname), 'ko') || String(a.bizcode).localeCompare(String(b.bizcode))
  || String(a.branchcode ?? '').localeCompare(String(b.branchcode ?? ''));

const supplier = (screen: ScreenId, by: TradeOptions['by']): Report =>
  define(screen, period({ branch: code, group: code.optional(), sales, kind: code, bizName: text }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    return (await tradeRows(source, scopeOfChecks(p.sales), p, { by, kind: p.kind, bizName: p.bizName })).sort(bySupplier);
  });

/** uBM589는 지점 선택이 없다: 볼 수 있는 지점만 행으로 남긴다 */
const byBranch = define('bm589', period({ group: code.optional(), sales, kind: code }), async (source, user, p) => {
  const rows = await tradeRows(source, scopeOfChecks(p.sales), { ...p, branch: ALL_BRANCHES }, { by: ['branch'], kind: p.kind });
  const everything = user.branches.some((b) => b.code === ALL_BRANCHES);
  return rows.filter((r) => everything || user.branches.some((b) => b.code === r.branchcode));
});

// ── 특판 (uBM593 지점 × 매출 구분, uBM594 매출처) ──
/** 특판만, 거래처 유형으로 거르지 않는다 */
const DELIVERY_ONLY: Scope = { posKinds: [], styles: null };

const styleBranch = define('bm593', period({ group: code.optional() }), async (source, user, p) => {
  const rows = await tradeRows(source, DELIVERY_ONLY, { ...p, branch: ALL_BRANCHES }, { by: ['branch', 'style'], kind: '0' });
  const everything = user.branches.some((b) => b.code === ALL_BRANCHES);
  return rows.filter((r) => everything || user.branches.some((b) => b.code === r.branchcode));
});

const customers = define('bm594', period({ branch: code, group: code.optional(), kind: code, bizName: text }), async (source, user, p) => {
  requireBranch(user, p.branch, { allowAll: true });
  const rows = await tradeRows(source, DELIVERY_ONLY, p, { by: ['customer', 'style'], kind: p.kind, customerName: p.bizName });
  return rows.sort((a, b) => String(a.bizname).localeCompare(String(b.bizname), 'ko')
    || String(a.bizcode).localeCompare(String(b.bizcode)) || String(a.style).localeCompare(String(b.style)));
});

// ── 베스트 거래 (uBM595 매입처, uBM596 출판사): 두 기간 비교 ──
const bestParams = z.object({
  branch: code, kind2: z.enum(['0', '1', '2']), sort: z.enum(['0', '1', '2']), from: date, to: date, from2: date, to2: date,
}).superRefine((v, ctx) => {
  for (const [from, to] of [[v.from, v.to], [v.from2, v.to2]]) {
    const checked = period({}).safeParse({ from, to });
    for (const issue of checked.error?.issues ?? []) ctx.addIssue({ code: 'custom', message: issue.message });
  }
});

function best(screen: 'bm595' | 'bm596'): Report {
  const by = screen === 'bm595' ? 'bizcode' : 'pubcode';
  return define(screen, bestParams, async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const lines: Row[] = [];
    for (const [from, to, suffix] of [[p.from, p.to, '1'], [p.from2, p.to2, '2']] as const) {
      const w = { from, to, branch: p.branch };
      const rename = (rows: Row[]) =>
        rows.map((r) => ({ code: String(r.code ?? '').trimEnd(), [`price${suffix}`]: n(r.price), [`paid${suffix}`]: n(r.paid), [`ea${suffix}`]: n(r.ea) }));
      if (p.kind2 !== '2') {
        // 원본과 같이 판매구분으로 거르지 않는다. 매입률별 집계(salebuyrate)의 sale_cost는 할인 후 단가
        const { cond, params } = where(w, 's.branchcode');
        const table = '(select * from salebuyrate union all select * from tsalebuyrate) s';
        const sums = `sum(s.ea) as ea, sum(s.ea * s.price) as price, sum(s.ea * s.sale_cost) as paid`;
        const within = `${cond}s.sale_date between :fromDate and :toDate`;
        // 출판사는 상품 기준정보에서 온다. 상품별로 먼저 합친 뒤 붙여야 전 지점 조회가 제한 시간에 든다
        lines.push(...rename(await source.query(by === 'bizcode'
          ? `select s.bizcode as code, ${sums} from ${table} where ${within} group by s.bizcode`
          : `select g.pubcode as code, sum(s.ea) as ea, sum(s.price) as price, sum(s.paid) as paid
             from (select s.goodscode, ${sums} from ${table} where ${within} group by s.goodscode) s
             left join goods g on g.goodscode = s.goodscode
             group by g.pubcode`, params)));
      }
      if (p.kind2 !== '1') {
        const { cond, params } = where(w, 'd.branchcode');
        const sign = "(case when d.state_flag = '2' then 1 else -1 end)";
        lines.push(...rename(await source.query(
          `select de.${by} as code, sum(${sign} * de.deli_ea) as ea, sum(${sign} * de.deli_ea * de.price) as price,
                  sum(${sign} * de.deli_ea * de.offercost) as paid
           from delivery d join deliveryde de on de.branchcode = d.branchcode and de.deli_no = d.deli_no
           where ${cond}d.state_flag in ('2', '4') and d.complete_date between :fromDate and :toDate
           group by de.${by}`, params)));
      }
    }
    const merged = merge((r) => String(r.code), lines);
    const names = new Map((await source.query(by === 'bizcode' ? 'select bizcode as code, name from biz' : 'select pubcode as code, name from pub'))
      .map((r) => [String(r.code).trimEnd(), String(r.name ?? '')]));
    const total = (f: string) => merged.reduce((a, [, v]) => a + n(v[f]), 0);
    const totals = { price1: total('price1'), paid1: total('paid1'), price2: total('price2'), paid2: total('paid2') };
    const rows: Row[] = merged.map(([key, v]) => ({
      code: key,
      name: names.get(key) || key || '(미등록)',
      sale_ea: n(v.ea1), // 수량은 조회기간만 보인다
      ...Object.fromEntries(Object.keys(totals).flatMap((f) => [[f, n(v[f])], [`${f}_share`, ratio(n(v[f]), totals[f as keyof typeof totals])]])),
      price_change: decreased(v.price1 ?? 0, v.price2 ?? 0),
      paid_change: decreased(v.paid1 ?? 0, v.paid2 ?? 0),
    }));
    const byName = (a: Row, b: Row) => String(a.name).localeCompare(String(b.name), 'ko') || String(a.code).localeCompare(String(b.code));
    const desc = (first: string, second: string) => (a: Row, b: Row) => n(b[first]) - n(a[first]) || n(b[second]) - n(a[second]) || byName(a, b);
    return rows.sort(p.sort === '0' ? desc('price1', 'paid1') : p.sort === '1' ? desc('paid1', 'price1') : byName);
  });
}

// ── 반품현황 (uBM597) ──
const RETURN_KEYS = ['goodsname', 'pubname', 'writer', 'price', 'dc_price'];
/** 같은 상품 줄을 합치고 도서명·출판사·저자·정가·판매가 순으로. 분할 조회는 같은 줄이 두 번 온다 */
function mergeReturns(rows: Row[]): Row[] {
  const out = new Map<string, Row>();
  for (const r of rows) {
    const key = JSON.stringify(RETURN_KEYS.map((k) => r[k]));
    const seen = out.get(key);
    out.set(key, seen ? { ...seen, ea: n(seen.ea) + n(r.ea), amount: n(seen.amount) + n(r.amount) } : r);
  }
  const compare = (a: Row, b: Row) => {
    for (const k of RETURN_KEYS) {
      const [x, y] = [a[k] ?? '', b[k] ?? ''];
      if (x !== y) return x < y ? -1 : 1;
    }
    return 0;
  };
  return [...out.values()].sort(compare);
}

const returns = define('bm597', period({ branch: code }), async (source, user, p) => {
  requireBranch(user, p.branch, { allowAll: true });
  const { cond, params } = where(p, 's.branchcode');
  const rows = await source.query(
    `select g.name as goodsname, p.name as pubname, g.writer, s.price, s.dc_price, -sum(s.ea) as ea, -sum(s.sale_money) as amount
     from ${SALEDE} s left join goods g on g.goodscode = s.goodscode left join pub p on p.pubcode = g.pubcode
     where ${cond}s.salediv_flag = '2' and s.sale_date between :fromDate and :toDate
     group by g.name, p.name, g.writer, s.price, s.dc_price`, params);
  return mergeReturns(rows);
});

// ── 조회 정의 ──
const kind2 = period({ branch: code, kind2: z.enum(['0', '1', '2']) });
const checks = period({ branch: code, group: code.optional(), sales });

function byKind(screen: ScreenId, run: (source: DataSource, scope: Scope, w: Where) => Promise<Row[]>): Report {
  return define(screen, kind2, async (source, user: User, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    return run(source, scopeOfKind(p.kind2), p);
  });
}
function byChecks(screen: ScreenId, run: (source: DataSource, scope: Scope, w: Where) => Promise<Row[]>): Report {
  return define(screen, checks, async (source, user: User, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    return run(source, scopeOfChecks(p.sales), p);
  });
}

export const ANALYSIS_REPORTS: Record<string, Report> = {
  bm1011: byKind('bm1011', (s, scope, w) => payments(s, scope, w, false, 'round')),
  bm1012: byKind('bm1012', (s, scope, w) => goodsByDate(s, scope, w, false)),
  bm1013: byChecks('bm1013', (s, scope, w) => payments(s, scope, w, false, 'trunc')),
  bm1014: byChecks('bm1014', (s, scope, w) => goodsByDate(s, scope, w, false)),
  bm1015: byChecks('bm1015', (s, scope, w) => payments(s, scope, w, true, 'trunc')),
  bm1016: byChecks('bm1016', (s, scope, w) => goodsByDate(s, scope, w, true)),
  bm1023: byChecks('bm1023', goodsByCategory),
  bm581: supplier('bm581', ['biz']),
  bm598: supplier('bm598', ['biz', 'branch']),
  bm589: byBranch,
  bm593: styleBranch,
  bm594: customers,
  bm595: best('bm595'),
  bm596: best('bm596'),
  bm597: returns,
  'bm593/groups': groupList('bm593'),
  'bm594/groups': groupList('bm594'),
  'bm581/groups': groupList('bm581'),
  'bm598/groups': groupList('bm598'),
  'bm589/groups': groupList('bm589'),
  'bm1013/groups': groupList('bm1013'),
  'bm1014/groups': groupList('bm1014'),
  'bm1015/groups': groupList('bm1015'),
  'bm1016/groups': groupList('bm1016'),
  'bm1023/groups': groupList('bm1023'),
};
