// 매입 화면 (2단계 1번 묶음: uBM251, 252, 254~257). SQL은 Specs의 추출 결과를 표준 SQL로 다듬은 것.
// 1·2단계의 담당자 결정과 같이, 매입처·상품·출판사 정보가 없는 줄도 빼지 않는다(목록과 상세 합계가 같아야 함)
import { z } from 'zod';
import type { Row } from '../shared/screens.ts';
import { requireBranch, type User } from './auth.ts';
import type { Params } from './db/source.ts';
import { base, code, define, period, text, type Report } from './report-kit.ts';
import { goodsFilter } from './reports-category.ts';

export const n = (v: unknown) => Number(v ?? 0);
export const s = (v: unknown) => String(v ?? '').trimEnd();
export const dashed = (v: unknown) => {
  const d = s(v);
  return d.length === 8 ? `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}` : d.length === 6 ? `${d.slice(0, 4)}-${d.slice(4, 6)}` : d;
};
export const BUYDIV: Record<string, string> = { '1': '위탁', '2': '매절', '3': '현매' };
export const BIZNAME = "coalesce(nullif(z.name, ''), b.bizcode)";
export const PUBNAME = "coalesce(p.name, '(미등록)')";
export const PUBCODE = "coalesce(g.pubcode, '-')";
export const pubCode = z.union([code, z.literal('-')]);
/** 상품코드는 CHAR(13)이라 12자리 코드는 뒤에 공백이 붙어 있다 */
const goodsCode = z.string().regex(/^\w{1,13} *$/);
export const slipNo = z.string().regex(/^[\w-]{1,20}$/);

export const check = (user: User, p: { branch: string }) => requireBranch(user, p.branch);
export const at = (p: { branch: string; from: string; to: string }, extra: Params = {}): Params => ({ ...base(p), branchCode: p.branch, ...extra });

/** 전표(b)의 기간 조건 */
export const HEAD = 'b.branchcode = :branchCode and b.reg_date between :fromDate and :toDate';
export const LINES = `buy b join buyde d on d.branchcode = b.branchcode and d.buy_no = b.buy_no
  left join goods g on g.goodscode = d.goodscode left join pub p on p.pubcode = g.pubcode`;
export const LINE_COLUMNS = `d.buydiv_flag, d.goods_price, d.buy_rate, d.buy_cost, d.buy_ea, d.buy_money, d.buy_tax,
  g.barcode, coalesce(g.name, d.goodscode) as goodsname, ${PUBNAME} as pubname`;
export const lineRow = (r: Row): Row => ({
  ...r, reg_date: dashed(r.reg_date), chit_date: s(r.chit_date), buydiv_text: BUYDIV[s(r.buydiv_flag)] ?? '',
});
export const HEAD_SUMS = ['commit', 'sellout', 'cashbuy']
  .flatMap((k) => [`sum(b.${k}_tea) as ${k}_ea`, `sum(b.${k}_tmoney) as ${k}_money`]).join(', ');
/** 위탁·매절·현매를 더한 합계 열 */
export const withTotal = (r: Row): Row => ({
  ...r,
  total_ea: n(r.commit_ea) + n(r.sellout_ea) + n(r.cashbuy_ea),
  total_money: n(r.commit_money) + n(r.sellout_money) + n(r.cashbuy_money),
});
export const slipRow = (r: Row): Row => withTotal({ ...r, reg_date: dashed(r.reg_date), chit_date: s(r.chit_date), buy_no: s(r.buy_no), bizcode: s(r.bizcode) });

/** 매입처 유형(원본 biz_kind). '0'은 전체 */
export const bizKind = (kind: string) => (kind === '0' ? '' : 'and z.biz_kind = :kind');
export const bizJoin = 'left join biz z on z.bizcode = b.bizcode';

/** 매입일보·월보의 요약 줄. `key`는 일자 또는 월 */
const summary = (key: string, kind: string, where = HEAD) => `
  select ${key} as reg_date, count(distinct b.bizcode) as bizcnt, count(b.buy_no) as buycnt, ${HEAD_SUMS}
  from buy b ${bizJoin}
  where ${where} ${bizKind(kind)}
  group by ${key}
  order by reg_date`;
const summaryRow = (r: Row): Row => withTotal({ ...r, key: s(r.reg_date), reg_date: dashed(r.reg_date) });

/** 전표 상세 줄(uBM251·256의 아래 표). `pubFilter`는 uBM252 */
export const slipLines = (pubFilter = '') => `
  select b.reg_date, b.chit_date, ${LINE_COLUMNS}
  from ${LINES}
  where ${HEAD} and b.buy_no = :buyNo ${pubFilter}
  order by d.goods_index`;
const oneSlip = period({ branch: code, buyNo: slipNo });

const bizSearch = { branch: code, kind: code, bizName: text, bizCode: code.optional() };
/** uBM251: 매입처 조건. 팝업에서 고르면 코드, 아니면 이름 일부 */
export const bizCond = (p: { bizName: string; bizCode?: string }) =>
  p.bizCode ? 'and b.bizcode = :bizCode' : p.bizName.trim() ? "and z.name like '%' || :bizName || '%'" : '';

/** 상품별 화면의 조건: 도서명·코드, 상품 구분(book_or_not) */
function goodsCond(p: { goods: string; kind: string }) {
  const filter = goodsFilter(p.goods);
  const cond = filter.cond ? `and ${filter.cond.replace(/ and $/, '')}` : '';
  return { cond: `${cond} ${p.kind === '0' ? '' : 'and g.book_or_not = :kind'}`, params: { ...filter.params, kind: p.kind } };
}

export const PURCHASE_REPORTS: Record<string, Report> = {
  // ── uBM251 매입처별 매입현황: 매입처 → 전표 → 도서 ──
  'bm251': define('bm251', period(bizSearch), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select b.bizcode, ${BIZNAME} as bizname,
              sum(b.commit_tea + b.sellout_tea + b.cashbuy_tea) as buy_ea, sum(b.commit_tmoney + b.sellout_tmoney + b.cashbuy_tmoney) as buy_money
       from buy b ${bizJoin}
       where ${HEAD} ${bizKind(p.kind)} ${bizCond(p)}
       group by b.bizcode, ${BIZNAME}
       order by bizname, b.bizcode`,
      at(p, { kind: p.kind, bizName: p.bizName, bizCode: p.bizCode ?? '' }),
    );
    return rows.map((r) => ({ ...r, bizcode: s(r.bizcode) }));
  }),
  'bm251/slips': define('bm251', period({ branch: code, bizCode: code }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select b.buy_no, b.reg_date, b.chit_date, b.bizcode, ${HEAD_SUMS}
       from buy b
       where ${HEAD} and b.bizcode = :bizCode
       group by b.buy_no, b.reg_date, b.chit_date, b.bizcode
       order by b.reg_date, b.chit_date, b.buy_no`,
      at(p, { bizCode: p.bizCode }),
    );
    return rows.map(slipRow);
  }),
  'bm251/lines': define('bm251', oneSlip, async (source, user, p) => {
    check(user, p);
    return (await source.query(slipLines(), at(p, { buyNo: p.buyNo }))).map(lineRow);
  }),
  /** 엑셀: 모든 매입처의 전표 */
  'bm251/export': define('bm251', period(bizSearch), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select b.buy_no, b.reg_date, b.chit_date, b.bizcode, ${HEAD_SUMS}
       from buy b ${bizJoin}
       where ${HEAD} ${bizKind(p.kind)} ${bizCond(p)}
       group by b.buy_no, b.reg_date, b.chit_date, b.bizcode
       order by b.reg_date, b.chit_date, b.buy_no`,
      at(p, { kind: p.kind, bizName: p.bizName, bizCode: p.bizCode ?? '' }),
    );
    return rows.map(slipRow);
  }),

  // ── uBM252 출판사별 매입현황 ──
  'bm252': define('bm252', period({ branch: code, kind: code, pubName: text }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select ${PUBCODE} as pubcode, ${PUBNAME} as pubname, sum(d.buy_ea) as buy_ea, sum(d.buy_money) as buy_money
       from ${LINES}
       where ${HEAD} ${p.pubName.trim() ? `and ${PUBNAME} like '%' || :pubName || '%'` : ''} ${p.kind === '0' ? '' : 'and g.book_or_not = :kind'}
       group by ${PUBCODE}, ${PUBNAME}
       order by pubname, pubcode`,
      at(p, { kind: p.kind, pubName: p.pubName }),
    );
    return rows.map((r) => ({ ...r, pubcode: s(r.pubcode) }));
  }),
  // 원본은 전표·상세에서 상품 구분을 거르지 않아 목록과 합계가 달랐다. 목록과 같은 조건을 건다
  'bm252/slips': define('bm252', period({ branch: code, kind: code, pubCode }), async (source, user, p) => {
    check(user, p);
    return publisherSlips(source.query, at(p, { kind: p.kind, pubCode: p.pubCode }), p.kind, `and ${PUBCODE} = :pubCode`);
  }),
  'bm252/lines': define('bm252', period({ branch: code, kind: code, pubCode, buyNo: slipNo }), async (source, user, p) => {
    check(user, p);
    const filter = `and ${PUBCODE} = :pubCode ${p.kind === '0' ? '' : 'and g.book_or_not = :kind'}`;
    return (await source.query(slipLines(filter), at(p, { kind: p.kind, pubCode: p.pubCode, buyNo: p.buyNo }))).map(lineRow);
  }),
  'bm252/export': define('bm252', period({ branch: code, kind: code, pubName: text }), async (source, user, p) => {
    check(user, p);
    const name = p.pubName.trim() ? `and ${PUBNAME} like '%' || :pubName || '%'` : '';
    return publisherSlips(source.query, at(p, { kind: p.kind, pubName: p.pubName }), p.kind, name);
  }),

  // ── uBM254 도서별 매입현황 ──
  'bm254': define('bm254', period({ branch: code, kind: code, goods: text }), async (source, user, p) => {
    check(user, p);
    const { cond, params } = goodsCond(p);
    return source.query(
      `select d.goodscode, coalesce(g.name, d.goodscode) as goodsname, ${PUBNAME} as pubname, g.price,
              sum(d.buy_ea) as buy_ea, sum(d.buy_money) as buy_money
       from ${LINES}
       where ${HEAD} ${cond}
       group by d.goodscode, coalesce(g.name, d.goodscode), ${PUBNAME}, g.price
       order by goodsname, d.goodscode`,
      at(p, params),
    );
  }),
  'bm254/lines': define('bm254', period({ branch: code, goodscode: goodsCode }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select b.reg_date, b.chit_date, ${BIZNAME} as bizname, ${LINE_COLUMNS}
       from ${LINES} ${bizJoin}
       where ${HEAD} and d.goodscode in (:goodscode, rpad(:goodscode, 13, ' '))
       order by b.reg_date, b.chit_date, b.buy_no, d.goods_index`,
      at(p, { goodscode: p.goodscode }),
    );
    return rows.map(lineRow);
  }),
  'bm254/export': define('bm254', period({ branch: code, kind: code, goods: text }), async (source, user, p) => {
    check(user, p);
    const { cond, params } = goodsCond(p);
    const rows = await source.query(
      `select d.goodscode, b.reg_date, b.chit_date, ${BIZNAME} as bizname, ${LINE_COLUMNS}
       from ${LINES} ${bizJoin}
       where ${HEAD} ${cond}
       order by b.reg_date, b.chit_date, b.buy_no, d.goods_index`,
      at(p, params),
    );
    return rows.map(lineRow);
  }),

  // ── uBM255 전표별 매입현황: 하루의 전표 → 도서. 화면은 from = to로 보낸다 ──
  'bm255': define('bm255', period({ branch: code, buyNo: z.string().max(20).default('') }), async (source, user, p) => {
    check(user, p);
    // 전표번호는 보이는 모양(yyyymmdd-nnnn)으로 입력해도 된다
    const buyNo = p.buyNo.replace(/[-\s]/g, '');
    const rows = await source.query(
      `select b.buy_no, b.chit_date, b.bizcode, ${BIZNAME} as bizname,
              b.commit_tea + b.sellout_tea + b.cashbuy_tea as buy_ea, b.commit_tmoney + b.sellout_tmoney + b.cashbuy_tmoney as buy_money
       from buy b ${bizJoin}
       where ${HEAD} ${buyNo ? 'and b.buy_no = :buyNo' : ''}
       order by b.buy_no, b.chit_date`,
      at(p, { buyNo }),
    );
    return rows.map((r) => {
      const no = s(r.buy_no);
      return { ...r, buy_no: no, slip: `${no.slice(0, 8)}-${no.slice(8, 12)}`, chit_date: s(r.chit_date) };
    });
  }),
  'bm255/lines': define('bm255', oneSlip, async (source, user, p) => {
    check(user, p);
    return (await source.query(slipLines(), at(p, { buyNo: p.buyNo }))).map(lineRow);
  }),
  'bm255/export': define('bm255', period({ branch: code }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select b.buy_no, b.reg_date, b.chit_date, ${LINE_COLUMNS}
       from ${LINES}
       where ${HEAD}
       order by b.buy_no, d.goods_index`,
      at(p),
    );
    return rows.map((r) => ({ ...lineRow(r), buy_no: s(r.buy_no) }));
  }),

  // ── uBM256 매입일보: 일자 → 전표 → 도서 ──
  'bm256': define('bm256', period({ branch: code, kind: code }), async (source, user, p) => {
    check(user, p);
    return (await source.query(summary('b.reg_date', p.kind), at(p, { kind: p.kind }))).map(summaryRow);
  }),
  // from = to = 고른 날
  'bm256/slips': define('bm256', period({ branch: code, kind: code }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select b.buy_no, b.reg_date, b.chit_date, b.bizcode, ${BIZNAME} as bizname, ${HEAD_SUMS}
       from buy b ${bizJoin}
       where ${HEAD} ${bizKind(p.kind)}
       group by b.buy_no, b.reg_date, b.chit_date, b.bizcode, ${BIZNAME}
       order by bizname, b.chit_date, b.buy_no`,
      at(p, { kind: p.kind }),
    );
    return rows.map(slipRow);
  }),
  'bm256/lines': define('bm256', oneSlip, async (source, user, p) => {
    check(user, p);
    return (await source.query(slipLines(), at(p, { buyNo: p.buyNo }))).map(lineRow);
  }),

  // ── uBM257 매입월보: 월 → 일. 화면은 한 해(또는 한 달)를 from~to로 보낸다 ──
  'bm257': define('bm257', period({ branch: code, kind: code }), async (source, user, p) => {
    check(user, p);
    return (await source.query(summary('substr(b.reg_date, 1, 6)', p.kind), at(p, { kind: p.kind }))).map(summaryRow);
  }),
  'bm257/days': define('bm257', period({ branch: code, kind: code }), async (source, user, p) => {
    check(user, p);
    return (await source.query(summary('b.reg_date', p.kind), at(p, { kind: p.kind }))).map(summaryRow);
  }),
};

/** uBM252의 전표 줄(출판사별). `cond`는 출판사 조건 */
export async function publisherSlips(query: (sql: string, params?: Params) => Promise<Row[]>, params: Params, kind: string, cond: string) {
  const byKind = ['1', '2', '3'].flatMap((flag, i) => {
    const name = ['commit', 'sellout', 'cashbuy'][i];
    return [
      `sum(case when d.buydiv_flag = '${flag}' then d.buy_ea else 0 end) as ${name}_ea`,
      `sum(case when d.buydiv_flag = '${flag}' then d.buy_money else 0 end) as ${name}_money`,
    ];
  }).join(', ');
  const rows = await query(
    `select ${PUBCODE} as pubcode, b.buy_no, b.reg_date, b.chit_date, ${BIZNAME} as bizname, ${byKind}
     from ${LINES} ${bizJoin}
     where ${HEAD} ${cond} ${kind === '0' ? '' : 'and g.book_or_not = :kind'}
     group by ${PUBCODE}, b.buy_no, b.reg_date, b.chit_date, ${BIZNAME}
     order by b.reg_date, b.chit_date, b.buy_no`,
    params,
  );
  return rows.map((r) => slipRow({ ...r, pubcode: s(r.pubcode) }));
}
