// 1단계 6번 묶음: 분류·위치·재고 (uBM153, 154, 155, 562, 584, 585)
import { z } from 'zod';
import { ALL_BRANCHES, ratio, type Row } from '../shared/screens.ts';
import { requireBranch, type User } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';
import { deliveryQuery, merge, posQuery, sales, scopeOfChecks, where, type Where } from './reports-analysis.ts';
import { code, date, define, period, text, type Report } from './report-kit.ts';
import { groupList } from './reports-branch.ts';

const SALEDE = '(select * from salede union all select * from tsalede)';
const n = (v: unknown) => Number(v ?? 0);
const s = (v: unknown) => String(v ?? '').trimEnd();
const check = (user: User, p: { branch: string }) => requireBranch(user, p.branch, { allowAll: true });
const KIND_TEXT: Record<string, string> = { '1': '도서', '2': '음반', '3': '문구', '4': '잡화' };
const kindText = (kind: unknown) => KIND_TEXT[s(kind)] ?? '기타';
/** 분류 코드. 없는 상품은 '' */
const category = z.string().regex(/^\w{0,4}$/).default('');

async function categoryNames(source: DataSource) {
  const rows = await source.query('select oncate_kind, oncate1_code, oncate1_name from onlinecategory1');
  return new Map(rows.map((r) => [`${s(r.oncate_kind)}|${s(r.oncate1_code)}`, s(r.oncate1_name)]));
}

/** 분류 조건. 코드가 없는 상품은 is null (Oracle은 ''가 null) */
function categoryCond(bookKind: string, cate1: string) {
  const params: Params = { bookKind, ...(cate1 ? { cate1 } : {}) };
  return { cond: `g.book_or_not = :bookKind and ${cate1 ? 'g.oncate1_code = :cate1' : "coalesce(g.oncate1_code, '') = ''"} and `, params };
}

/** 코드 목록을 900개씩 나눠 조회한다(IN 목록 상한 1000) */
async function byCodes(source: DataSource, codes: string[], sql: (list: string) => string, extra: Params = {}): Promise<Row[]> {
  const out: Row[] = [];
  for (let i = 0; i < codes.length; i += 900) {
    const part = codes.slice(i, i + 900);
    const params: Params = { ...extra, ...Object.fromEntries(part.map((c, j) => [`g${j}`, c])) };
    out.push(...await source.query(sql(part.map((_, j) => `:g${j}`).join(', ')), params));
  }
  return out;
}

// ── 분류별 판매현황 (uBM153), 매출대비분석 (uBM562): 조회기간과 대비기간 ──
const twoPeriods = z.object({ branch: code, kind: code, from: date, to: date, from2: date, to2: date }).superRefine((v, ctx) => {
  for (const [from, to] of [[v.from, v.to], [v.from2, v.to2]]) {
    for (const issue of period({}).safeParse({ from, to }).error?.issues ?? []) ctx.addIssue({ code: 'custom', message: issue.message });
  }
});
/** 원본은 증감이나 대비가 0이면 0 */
const changeRate = (diff: number, before: number) => (diff && before ? (diff / before) * 100 : 0);

/** 판매금액은 판매가 × 수량(담당자 답변 2차 20번. 원본 uBM153은 sale_money) */
const byClass = (screen: 'bm153' | 'bm562'): Report =>
  define(screen, twoPeriods, async (source, user, p) => {
    check(user, p);
    const parts: Row[][] = [];
    for (const [from, to, i] of [[p.from, p.to, '1'], [p.from2, p.to2, '2']] as const) {
      const { cond, params } = where({ branch: p.branch, from, to }, 's.branchcode');
      const rows = await source.query(
        `select g.book_or_not, g.oncate1_code, sum(s.ea) as ea, sum(s.dc_price * s.ea) as money, sum(trunc(s.price * s.ea * s.buy_rate / 100)) as buy
         from ${SALEDE} s left join goods g on g.goodscode = s.goodscode
         where ${cond}s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate
           ${p.kind === '0' ? '' : 'and g.book_or_not = :kind'}
         group by g.book_or_not, g.oncate1_code`,
        { ...params, ...(p.kind === '0' ? {} : { kind: p.kind }) });
      parts.push(rows.map((r) => ({ key: `${s(r.book_or_not)}|${s(r.oncate1_code)}`, [`ea${i}`]: n(r.ea), [`money${i}`]: n(r.money), [`buy${i}`]: n(r.buy) })));
    }
    const merged = merge((r) => String(r.key), ...parts);
    const names = await categoryNames(source);
    const total = (f: string) => merged.reduce((a, [, v]) => a + n(v[f]), 0);
    const [eaAll, moneyAll] = [total('ea1'), total('money1')];
    return merged.map(([key, v]) => {
      const [bookKind, cate1] = key.split('|');
      const [ea1, ea2, money1, money2, buy1, buy2] = ['ea1', 'ea2', 'money1', 'money2', 'buy1', 'buy2'].map((f) => n(v[f]));
      return {
        bookKind, cate1, catename: names.get(key) || '미분류',
        ea1, ea2, ea_diff: ea1 - ea2,
        money1, money2, money_diff: money1 - money2, money_rate: changeRate(money1 - money2, money2),
        ea_share: ratio(ea1, eaAll), money_share: ratio(money1, moneyAll),
        buy1, buy2, buy_diff: buy1 - buy2, buy_rate: changeRate(buy1 - buy2, buy2),
      };
    });
  });

/** 팝업 uBM153_1: 한 대분류의 도서별 판매와 현재고 */
const classGoods = (screen: 'bm153' | 'bm562'): Report =>
  define(screen, period({ branch: code, bookKind: code, cate1: category }), async (source, user, p) => {
    check(user, p);
    const { cond, params } = where(p, 's.branchcode');
    const cate = categoryCond(p.bookKind, p.cate1);
    const sold = await source.query(
      `select s.goodscode, sum(s.ea) as sale_ea, sum(s.ea * s.price) as sale_price, sum(s.ea * s.dc_price) as sale_cost
       from ${SALEDE} s join goods g on g.goodscode = s.goodscode
       where ${cond}${cate.cond}s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate
       group by s.goodscode`,
      { ...params, ...cate.params });
    const merged = merge((r) => s(r.goodscode), sold);
    const codes = merged.map(([k]) => k);
    const info = new Map((await byCodes(source, codes, (list) => `
      select g.goodscode, g.name as goodsname, p.name as pubname, g.price, o2.oncate2_code, o2.oncate2_name
      from goods g left join pub p on p.pubcode = g.pubcode
      left join onlinecategory2 o2 on o2.oncate_kind = g.book_or_not and o2.oncate1_code = g.oncate1_code and o2.oncate2_code = g.oncate2_code
      where g.goodscode in (${list})`)).map((r) => [s(r.goodscode), r]));
    const stock = await stockOf(source, codes, p.branch);
    return merged.map(([goodscode, v]) => {
      const g = info.get(goodscode) ?? {};
      return {
        goodscode, cate2: s(g.oncate2_code), oncate2_name: s(g.oncate2_name), goodsname: s(g.goodsname), pubname: s(g.pubname), price: n(g.price),
        sale_ea: n(v.sale_ea), sale_price: n(v.sale_price), sale_cost: n(v.sale_cost), stock_ea: stock.get(goodscode) ?? 0,
      };
    }).sort((a, b) => byText(a, b, 'cate2', 'goodsname', 'pubname'));
  });

const byText = (a: Row, b: Row, ...keys: string[]) => {
  for (const k of keys) {
    const c = String(a[k] ?? '').localeCompare(String(b[k] ?? ''), 'ko');
    if (c) return c;
  }
  return 0;
};

/** 현재고: 위탁 + 현매 + 매절. 전 지점이면 지점 합 */
async function stockOf(source: DataSource, codes: string[], branch: string) {
  const one = branch !== ALL_BRANCHES;
  const rows = await byCodes(source, codes, (list) => `
    select goodscode, sum(commit_ea + sellout_ea + cashbuy_ea) as stock_ea from stock
    where ${one ? 'branchcode = :branchCode and ' : ''}goodscode in (${list}) group by goodscode`, one ? { branchCode: branch } : {});
  return new Map(rows.map((r) => [s(r.goodscode), n(r.stock_ea)]));
}

/** 진열위치 문구 "[구역+대-단-순]  단이름". 위치 1~3을 " , "로 잇는다. 전 지점이면 칸마다 가장 큰 값(원본) */
async function locationsOf(source: DataSource, codes: string[], branch: string) {
  const one = branch !== ALL_BRANCHES;
  const out = new Map<string, string[]>();
  for (const slot of [1, 2, 3]) {
    const rows = await byCodes(source, codes, (list) => `
      select lg.goodscode, lb.section_code, lb.stand_code, lb.layer_no, lb.layer_sort, lb.layer_name
      from locate_goods lg join locate_base lb on lb.branchcode = lg.branchcode and lb.locate_code = lg.locate${slot}_code
      where ${one ? 'lg.branchcode = :branchCode and ' : ''}lg.goodscode in (${list})`, one ? { branchCode: branch } : {});
    const number = (v: unknown) => (s(v).trim() === '' ? '' : String(Number(v)));
    for (const r of rows) {
      const text = `[${s(r.section_code)}${number(r.stand_code)}-${number(r.layer_no)}-${number(r.layer_sort)}]  ${s(r.layer_name)}`;
      const slots = out.get(s(r.goodscode)) ?? ['', '', ''];
      if (text > slots[slot - 1]) slots[slot - 1] = text;
      out.set(s(r.goodscode), slots);
    }
  }
  return new Map([...out].map(([k, v]) => [k, v.filter(Boolean).join(' , ')]));
}

// ── 분류별 상세 (uBM154, 팝업 uBM584_2): 도서 × 매입처 ──
/** `paid`: 실판매액 식. uBM154는 판매가 × 수량, uBM584_2는 판매금액 */
async function detailRows(source: DataSource, p: { branch: string; from: string; to: string; bookKind: string; cate1: string; cate2: string }, paid: string) {
  const { cond, params } = where(p, 's.branchcode');
  const cate = categoryCond(p.bookKind, p.cate1);
  const sold = await source.query(
    `select s.goodscode, s.bizcode, sum(s.ea) as sale_ea, sum(s.ea * s.price) as sale_price, sum(${paid}) as sale_cost
     from ${SALEDE} s join goods g on g.goodscode = s.goodscode
     where ${cond}${cate.cond}${p.cate2 === '0' ? '' : 'g.oncate2_code = :cate2 and '}s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate
     group by s.goodscode, s.bizcode`,
    { ...params, ...cate.params, ...(p.cate2 === '0' ? {} : { cate2: p.cate2 }) });
  const merged = merge((r) => `${s(r.goodscode)}|${s(r.bizcode)}`, sold).filter(([, v]) => n(v.sale_price) !== 0);
  const codes = [...new Set(merged.map(([k]) => k.split('|')[0]))];
  const info = new Map((await byCodes(source, codes, (list) => `
    select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, g.writer, g.price, g.oncate2_code, o2.oncate2_name
    from goods g left join pub p on p.pubcode = g.pubcode
    left join onlinecategory2 o2 on o2.oncate_kind = g.book_or_not and o2.oncate1_code = g.oncate1_code and o2.oncate2_code = g.oncate2_code
    where g.goodscode in (${list})`)).map((r) => [s(r.goodscode), r]));
  const stock = await stockOf(source, codes, p.branch);
  const locations = await locationsOf(source, codes, p.branch);
  const biz = new Map((await source.query('select bizcode, name from biz')).map((r) => [s(r.bizcode), s(r.name)]));
  return merged.map(([key, v]) => {
    const [goodscode, bizcode] = key.split('|');
    const g = info.get(goodscode) ?? {};
    return {
      cate2: s(g.oncate2_code), oncate2_name: s(g.oncate2_name), goodsname: s(g.goodsname), pubname: s(g.pubname), writer: s(g.writer), price: n(g.price),
      sale_ea: n(v.sale_ea), sale_price: n(v.sale_price), sale_cost: n(v.sale_cost), stock_ea: stock.get(goodscode) ?? 0,
      bizname: biz.get(bizcode) ?? '', location: locations.get(goodscode) ?? '', barcode: s(g.barcode), goodscode,
    };
  }).sort((a, b) => byText(a, b, 'cate2', 'goodsname', 'pubname', 'writer', 'bizname'));
}
const detailShape = { branch: code, bookKind: code, cate1: category, cate2: z.string().regex(/^\w{1,4}$/).default('0') };
const detail = (screen: 'bm154' | 'bm584', paid: string): Report =>
  define(screen, period(detailShape), async (source, user, p) => {
    check(user, p);
    return detailRows(source, p, paid);
  });

/** uBM154의 분류 목록: 상품 구분의 대분류(level 1)와 중분류(level 2) */
const categories = define('bm154', z.object({ bookKind: code }), async (source, _user, p) => {
  const one = await source.query('select oncate1_code as cate1, oncate1_name as name from onlinecategory1 where oncate_kind = :bookKind order by oncate1_code', p);
  const two = await source.query(
    'select oncate1_code as cate1, oncate2_code as cate2, oncate2_name as name from onlinecategory2 where oncate_kind = :bookKind order by oncate1_code, oncate2_code', p);
  return [...one.map((r) => ({ level: 1, cate1: s(r.cate1), cate2: '', name: s(r.name) })), ...two.map((r) => ({ level: 2, cate1: s(r.cate1), cate2: s(r.cate2), name: s(r.name) }))];
});

// ── 도서별 판매현황 (uBM155) ──
/** 검색어가 코드 모양(숫자가 있는 6자 이상의 영숫자)이면 상품코드·바코드, 아니면 도서명(공백 무시) */
export function goodsFilter(search: string): { cond: string; params: Params } {
  const q = search.trim();
  if (!q) return { cond: '', params: {} };
  if (/^(?=.*\d)[A-Za-z0-9]{6,}$/.test(q)) return { cond: '(g.goodscode = :goods or g.barcode = :goods) and ', params: { goods: q } };
  return { cond: "(replace(g.name, ' ', '') like :compact or g.name like :goods) and ", params: { compact: `%${q.replaceAll(' ', '')}%`, goods: `%${q}%` } };
}

const byGoods = define('bm155', period({ branch: code, goods: text }), async (source, user, p) => {
  check(user, p);
  const { cond, params } = where(p, 's.branchcode');
  const filter = goodsFilter(p.goods);
  // 원본은 salede와 tsalede를 union(중복 제거)해, 값이 같은 판매 줄이 하나로 합쳐졌다. union all로 모두 센다
  const rows = await source.query(
    `select g.goodscode, g.name as goodsname, p.name as pubname, sum(s.ea) as sale_ea, sum(s.ea * s.price) as sale_price
     from ${SALEDE} s join goods g on g.goodscode = s.goodscode left join pub p on p.pubcode = g.pubcode
     where ${cond}${filter.cond}s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate
     group by g.goodscode, g.name, p.name`,
    { ...params, ...filter.params });
  // 분할 조회는 같은 도서가 두 번 온다
  const out = new Map<string, Row>();
  for (const r of rows) {
    const seen = out.get(s(r.goodscode));
    out.set(s(r.goodscode), seen ? { ...seen, sale_ea: n(seen.sale_ea) + n(r.sale_ea), sale_price: n(seen.sale_price) + n(r.sale_price) } : r);
  }
  return [...out.values()].sort((a, b) => byText(a, b, 'goodsname', 'pubname', 'goodscode'));
});

const oneGoods = { branch: code, goodscode: code };
const goodsByDay = define('bm155', period(oneGoods), async (source, user, p) => {
  check(user, p);
  const { cond, params } = where(p, 's.branchcode');
  const rows = await source.query(
    `select s.sale_date, s.bizcode, b.name as bizname, sum(s.ea) as sale_ea, sum(s.ea * s.price) as sale_price,
            sum(s.ea * s.price - s.ea * s.dc_price) as sale_discount, sum(s.ea * s.dc_price) as sale_cost
     from ${SALEDE} s left join biz b on b.bizcode = s.bizcode
     where ${cond}s.goodscode = :goodscode and s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate
     group by s.sale_date, s.bizcode, b.name`,
    { ...params, goodscode: p.goodscode });
  return rows.map((r) => ({ ...r, sale_date: `${s(r.sale_date).slice(0, 4)}-${s(r.sale_date).slice(4, 6)}-${s(r.sale_date).slice(6, 8)}`, bizname: s(r.bizname) || s(r.bizcode) }))
    .sort((a, b) => byText(a, b, 'sale_date', 'bizname'));
});

/** 매입·반품·판매·납품·내부출고·내부입고·현재고 수량 */
const goodsFlow = define('bm155', period(oneGoods), async (source, user, p) => {
  check(user, p);
  const one = p.branch !== ALL_BRANCHES;
  const at = (column: string) => (one ? `${column} = :branchCode and ` : '');
  // 판매·특판은 저장소에도 있어 `:fromDate`(분할 조회)를, 매입·반품·점간이동은 업무 DB에만 있어 `:dayFrom`을 쓴다
  const params: Params = { fromDate: p.from, toDate: p.to, dayFrom: p.from, dayTo: p.to, goodscode: p.goodscode, ...(one ? { branchCode: p.branch } : {}) };
  const sum = async (sql: string) => (await source.query(sql, params)).reduce((a, r) => a + n(r.q), 0);
  const within = (column: string) => `${column} between :fromDate and :toDate`;
  const during = (column: string) => `${column} between :dayFrom and :dayTo`;
  const delivered = (state: string) => sum(
    `select sum(dd.deli_ea) as q from delivery d join deliveryde dd on dd.branchcode = d.branchcode and dd.deli_no = d.deli_no
     where ${at('d.branchcode')}d.state_flag = '${state}' and ${within('d.complete_date')} and dd.goodscode = :goodscode`);
  const moved = (branch: string, day: string) => sum(
    `select sum(id.intra_ea) as q from intrade i join intradede id on id.intra_no = i.intra_no
     where ${at(`i.${branch}`)}${during(`i.${day}`)} and id.goodscode = :goodscode`);
  return [{
    buy_ea: await sum(`select sum(bd.buy_ea) as q from buy b join buyde bd on bd.branchcode = b.branchcode and bd.buy_no = b.buy_no
      where ${at('b.branchcode')}${during('b.reg_date')} and bd.goodscode = :goodscode`),
    return_ea: await sum(`select sum(rd.return_ea) as q from return r join returnde rd on rd.branchcode = r.branchcode and rd.return_no = r.return_no
      where ${at('r.branchcode')}${during('r.reg_date')} and rd.goodscode = :goodscode`),
    sale_ea: await sum(`select sum(ea) as q from ${SALEDE} t where ${at('branchcode')}salediv_flag in ('1', '2') and ${within('sale_date')} and goodscode = :goodscode`),
    deli_ea: (await delivered('2')) - (await delivered('4')),
    putout_ea: await moved('f_branchcode', 'putout_date'),
    putin_ea: await moved('t_branchcode', 'putin_date'),
    // 원본의 이 화면은 sellout_ea를 뺐다. uBM153·154처럼 셋 다 더한다(담당자 답변 2차 18번)
    stock_ea: await sum(`select sum(commit_ea + sellout_ea + cashbuy_ea) as q from stock where ${at('branchcode')}goodscode = :goodscode`),
  }];
});

// ── 분류별 매출분석 (uBM584, 팝업 uBM584_1) ──
const analysisShape = { branch: code, group: code.optional(), sales, kind: code };

/** `cate`: null이면 구분·대분류별, 아니면 그 대분류의 중분류별 */
async function analysis(source: DataSource, p: Where & { sales: string; kind: string }, cate: { bookKind: string; cate1: string } | null): Promise<Row[]> {
  const scope = scopeOfChecks(p.sales);
  const level = cate ? 'g.oncate2_code' : 'g.oncate1_code';
  const fixed = cate ? categoryCond(cate.bookKind, cate.cate1) : { cond: '', params: {} };
  const kindCond = `${fixed.cond}${p.kind === '0' ? '' : 'g.book_or_not = :kind and '}`;
  const bound: DataSource = {
    ...source,
    query: (sql, params) => source.query(sql, { ...params, ...fixed.params, ...(p.kind === '0' ? {} : { kind: p.kind }) }),
  };
  const pos = await posQuery(bound, scope, p, 's.branchcode', (join, cond) => `
    select g.book_or_not, ${level} as cate, sum(s.price * s.ea) as price, sum(s.sale_money) as money,
           sum(trunc(s.price * s.ea * s.buy_rate / 100)) as buy
    from ${SALEDE} s left join goods g on g.goodscode = s.goodscode${join}
    where ${cond}${kindCond}s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate
    group by g.book_or_not, ${level}`);
  const sign = "(case when d.state_flag = '2' then 1 else -1 end)";
  const delivery = await deliveryQuery(bound, scope, p, (cond) => `
    select g.book_or_not, ${level} as cate, sum(${sign} * de.price * de.deli_ea) as price, sum(${sign} * de.offercost * de.deli_ea) as money,
           sum(${sign} * trunc(de.price * de.deli_ea * de.buyrate / 100)) as buy
    from delivery d join biz b on b.bizcode = d.bizcode
    join deliveryde de on de.branchcode = d.branchcode and de.deli_no = d.deli_no
    left join goods g on g.goodscode = de.goodscode
    where ${kindCond}${cond}
    group by g.book_or_not, ${level}`);
  const names = cate
    ? new Map((await source.query(
      'select oncate2_code, oncate2_name from onlinecategory2 where oncate_kind = :bookKind and oncate1_code = :cate1',
      { bookKind: cate.bookKind, cate1: cate.cate1 })).map((r) => [`${cate.bookKind}|${s(r.oncate2_code)}`, s(r.oncate2_name)]))
    : await categoryNames(source);
  const merged = merge((r) => `${s(r.book_or_not)}|${s(r.cate)}`, pos, delivery);
  const all = merged.reduce((a, [, v]) => a + n(v.money), 0);
  return merged.map(([key, v]) => {
    const [bookKind, c] = key.split('|');
    const [price, money, buy] = [n(v.price), n(v.money), n(v.buy)];
    return {
      bookKind, cate1: cate ? cate.cate1 : c, cate2: cate ? c : '', kindtext: kindText(bookKind), catename: names.get(key) || '분류미지정',
      price, discount: price - money, money, share: ratio(money, all), buy, profit: money - buy,
      profit_rate: money && buy ? 100 - (buy / money) * 100 : 0,
    };
  });
}

const byAnalysis = define('bm584', period(analysisShape), async (source, user, p) => {
  check(user, p);
  return analysis(source, p, null);
});
const bySubCategory = define('bm584', period({ ...analysisShape, bookKind: code, cate1: category }), async (source, user, p) => {
  check(user, p);
  return analysis(source, p, { bookKind: p.bookKind, cate1: p.cate1 });
});

// ── 위치분류별 (uBM585) ──
const locationParams = z.object({ branch: code, kind2: z.enum(['0', '1', '2']), from: date, to: date, from2: date, to2: date }).superRefine((v, ctx) => {
  for (const [from, to] of [[v.from, v.to], [v.from2, v.to2]]) {
    for (const issue of period({}).safeParse({ from, to }).error?.issues ?? []) ctx.addIssue({ code: 'custom', message: issue.message });
  }
});
const byLocation = define('bm585', locationParams, async (source, user, p) => {
  check(user, p);
  const join = (t: string) => `join locate_goods lg on lg.branchcode = ${t}.branchcode and lg.goodscode = ${t}.goodscode
    join locate_base lb on lb.branchcode = lg.branchcode and lb.locate_code = lg.locate1_code`;
  const parts: Row[][] = [];
  for (const [from, to, i] of [[p.from, p.to, '1'], [p.from2, p.to2, '2']] as const) {
    const rename = (rows: Row[]) => rows.map((r) => ({ key: `${s(r.locate_code)}|${s(r.stand_info)}`, [`ea${i}`]: n(r.ea), [`money${i}`]: n(r.money) }));
    if (p.kind2 !== '2') {
      // 임시·취소 줄은 빼고 판매가 × 수량으로 센다(담당자 답변 2차 20번. 원본은 모두 포함, sale_money)
      const { cond, params } = where({ branch: p.branch, from, to }, 's.branchcode');
      parts.push(rename(await source.query(
        `select lb.locate_code, lb.stand_info, sum(t.ea) as ea, sum(t.money) as money
         from (select s.branchcode, s.goodscode, sum(s.ea) as ea, sum(s.dc_price * s.ea) as money from ${SALEDE} s
               where ${cond}s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate group by s.branchcode, s.goodscode) t ${join('t')}
         group by lb.locate_code, lb.stand_info`, params)));
    }
    if (p.kind2 !== '1') {
      const { cond, params } = where({ branch: p.branch, from, to }, 'd.branchcode');
      const sign = "(case when d.state_flag = '2' then 1 else -1 end)";
      parts.push(rename(await source.query(
        `select lb.locate_code, lb.stand_info, sum(t.ea) as ea, sum(t.money) as money
         from (select d.branchcode, de.goodscode, sum(${sign} * de.deli_ea) as ea, sum(${sign} * de.deli_ea * de.offercost) as money
               from delivery d join deliveryde de on de.branchcode = d.branchcode and de.deli_no = d.deli_no
               where ${cond}d.state_flag in ('2', '4') and d.complete_date between :fromDate and :toDate
               group by d.branchcode, de.goodscode) t ${join('t')}
         group by lb.locate_code, lb.stand_info`, params)));
    }
  }
  const merged = merge((r) => String(r.key), ...parts);
  const total = (f: string) => merged.reduce((a, [, v]) => a + n(v[f]), 0);
  const [all1, all2] = [total('money1'), total('money2')];
  return merged.map(([key, v]) => {
    const [locate_code, stand_info] = key.split('|');
    const [ea1, ea2, money1, money2] = ['ea1', 'ea2', 'money1', 'money2'].map((f) => n(v[f]));
    const [share1, share2] = [ratio(money1, all1), ratio(money2, all2)];
    return {
      locate_code, stand_info, ea1, ea2, ea_change: ea1 < ea2 ? '감소' : '', money1, money2, money_change: money1 < money2 ? '감소' : '',
      share1, share2, share_change: share1 < share2 ? '감소' : '',
    };
  });
});

export const CATEGORY_REPORTS: Record<string, Report> = {
  bm153: byClass('bm153'),
  'bm153/goods': classGoods('bm153'),
  bm562: byClass('bm562'),
  'bm562/goods': classGoods('bm562'),
  bm154: detail('bm154', 's.ea * s.dc_price'),
  'bm154/categories': categories,
  bm155: byGoods,
  'bm155/detail': goodsByDay,
  'bm155/summary': goodsFlow,
  bm584: byAnalysis,
  'bm584/sub': bySubCategory,
  'bm584/goods': detail('bm584', 's.sale_money'),
  'bm584/groups': groupList('bm584'),
  bm585: byLocation,
};
