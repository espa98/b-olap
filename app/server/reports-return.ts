// 반품 화면 (2단계 3번 묶음: uBM351, 352, 354, 356, 357). 확정(decision_flag '1')한 전표를 확정일자로 읽는다.
// 매입 화면과 같은 틀을 쓰도록 열 이름을 맞춘다(reg_date = 반품일자, buy_ea·buy_money = 반품 수량·금액)
import { z } from 'zod';
import type { Row } from '../shared/screens.ts';
import type { Params } from './db/source.ts';
import { code, define, period, text, type Report } from './report-kit.ts';
import { at, BIZNAME, bizCond, BUYDIV, check, pubCode, PUBNAME, s, slipNo } from './reports-purchase.ts';
import { goodsFilter } from './reports-category.ts';

const n = (v: unknown) => Number(v ?? 0);
const dashed = (v: unknown) => {
  const d = s(v);
  return d.length === 8 ? `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}` : d.length === 6 ? `${d.slice(0, 4)}-${d.slice(4, 6)}` : d;
};
const goodsCode = z.string().regex(/^\w{1,13} *$/);
/** uBM351의 일자 기준: 0 확정일자, 1 등록일자 */
export const basis = z.enum(['0', '1']).default('0');

/** 전표(r)의 지점·기간 조건 */
const head = (dateColumn = 'decision_date') =>
  `r.branchcode = :branchCode and r.${dateColumn} between :fromDate and :toDate and r.decision_flag = '1'`;
export const HEAD = head();
export const dateBasis = (v: '0' | '1') => head(v === '1' ? 'reg_date' : 'decision_date');
export const bizJoin = 'left join biz z on z.bizcode = r.bizcode';
export const bizKind = (kind: string) => (kind === '0' ? '' : 'and z.biz_kind = :kind');
export const biz = (p: { bizName: string; bizCode?: string }) => bizCond(p).replace('b.bizcode', 'r.bizcode');
export const bizName = BIZNAME.replace('b.bizcode', 'r.bizcode');
/** 출판사가 없는 상품(원본 이름 그대로) */
export const PUB_NAME = PUBNAME.replace('(미등록)', '미지정출판사');
export const PUB_CODE = "coalesce(g.pubcode, '-')";

export const LINES = `return r join returnde d on d.branchcode = r.branchcode and d.return_no = r.return_no
  left join goods g on g.goodscode = d.goodscode left join pub p on p.pubcode = g.pubcode`;
export const LINE_COLUMNS = `d.buydiv_flag, d.price as goods_price, d.buy_rate, d.return_cost as buy_cost, d.return_ea as buy_ea,
  d.return_price as buy_money, coalesce(g.name, 'BK::' || trim(d.goodscode)) as goodsname, ${PUB_NAME} as pubname`;

const slipText = (v: unknown) => {
  const no = s(v);
  return /^\d{12}$/.test(no) ? `${no.slice(0, 8)}-${no.slice(8)}` : no;
};
/** 전표 줄. `buy_no`는 상세를 찾는 키, `slip`은 보이는 전표번호 */
const slip = (r: Row): Row => ('return_no' in r ? { ...r, buy_no: s(r.return_no), slip: slipText(r.return_no) } : r);
export const lineRow = (r: Row): Row => slip({ ...r, reg_date: dashed(r.reg_date), buydiv_text: BUYDIV[s(r.buydiv_flag)] ?? '' });
export const withTotal = (r: Row): Row => slip({
  ...r, reg_date: dashed(r.reg_date),
  total_ea: n(r.commit_ea) + n(r.sellout_ea) + n(r.cashbuy_ea),
  total_money: n(r.commit_money) + n(r.sellout_money) + n(r.cashbuy_money),
});
export const HEAD_SUMS = ['commit', 'sellout', 'cashbuy']
  .flatMap((k) => [`sum(r.${k}_ea) as ${k}_ea`, `sum(r.${k}_tmoney) as ${k}_money`]).join(', ');
export const SLIP_GROUP = 'r.return_no, r.decision_date, r.reg_date, r.bizcode';

/** 반품일보·월보의 요약 줄. `key`는 일자 또는 월 */
const summary = (key: string, kind: string) => `
  select ${key} as reg_date, count(distinct r.bizcode) as bizcnt, count(r.return_no) as buycnt, ${HEAD_SUMS}
  from return r ${bizJoin}
  where ${HEAD} ${bizKind(kind)}
  group by ${key}
  order by reg_date`;
const summaryRow = (r: Row): Row => withTotal({ ...r, key: s(r.reg_date) });

/** 한 전표의 도서. `cond`는 출판사 조건 */
export const slipLines = (cond = '') => `
  select ${LINE_COLUMNS}
  from ${LINES}
  where r.branchcode = :branchCode and r.return_no = :buyNo and r.decision_flag = '1' ${cond}
  order by d.goods_index`;
const oneSlip = period({ branch: code, buyNo: slipNo });

const bizSearch = { branch: code, kind: code, bizName: text, bizCode: code.optional(), basis };
const searchParams = (p: any): Params => at(p, { kind: p.kind, bizName: p.bizName, bizCode: p.bizCode ?? '' });

/**
 * uBM352의 상품 구분은 원본대로 상품코드 첫 글자로 거른다(다른 화면의 book_or_not과 아주 적게 다름).
 * 원본은 전표·상세에는 걸지 않아 목록과 합계가 달랐다. 같은 조건을 건다
 */
const codeKind = (kind: string) => (kind === '0' ? '' : 'and substr(d.goodscode, 1, 1) = :kind');
const pubList = { branch: code, kind: code, pubName: text };
const pubName = (name: string) => (name.trim() ? `and ${PUB_NAME} like '%' || :pubName || '%'` : '');
const byBuyDiv = ['commit', 'sellout', 'cashbuy'].flatMap((name, i) => [
  `sum(case when d.buydiv_flag = '${i + 1}' then d.return_ea else 0 end) as ${name}_ea`,
  `sum(case when d.buydiv_flag = '${i + 1}' then d.return_price else 0 end) as ${name}_money`,
]).join(', ');
const publisherSlips = (cond: string) => `
  select ${PUB_CODE} as pubcode, r.return_no, r.decision_date as reg_date, ${bizName} as bizname, ${byBuyDiv}
  from ${LINES} ${bizJoin}
  where ${HEAD} ${cond}
  group by ${PUB_CODE}, r.return_no, r.decision_date, ${bizName}
  order by r.decision_date, r.return_no`;
const pubRow = (r: Row) => withTotal({ ...r, pubcode: s(r.pubcode) });

/** uBM354의 도서 조건 */
function goodsCond(search: string) {
  const filter = goodsFilter(search);
  return { cond: filter.cond ? `and ${filter.cond.replace(/ and $/, '')}` : '', params: filter.params };
}

export const RETURN_REPORTS: Record<string, Report> = {
  // ── uBM351 매입처별 반품현황 ──
  'bm351': define('bm351', period(bizSearch), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select r.bizcode, ${bizName} as bizname, sum(r.commit_ea + r.sellout_ea + r.cashbuy_ea) as buy_ea,
              sum(r.commit_tmoney + r.sellout_tmoney + r.cashbuy_tmoney) as buy_money
       from return r ${bizJoin}
       where ${dateBasis(p.basis)} ${bizKind(p.kind)} ${biz(p)}
       group by r.bizcode, ${bizName}
       order by bizname, r.bizcode`,
      searchParams(p),
    );
    return rows.map((r) => ({ ...r, bizcode: s(r.bizcode) }));
  }),
  'bm351/slips': define('bm351', period({ branch: code, bizCode: code, basis }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select r.return_no, r.decision_date as reg_date, r.bizcode, ${HEAD_SUMS}
       from return r
       where ${dateBasis(p.basis)} and r.bizcode = :bizCode
       group by ${SLIP_GROUP}
       order by r.reg_date, r.return_no`,
      at(p, { bizCode: p.bizCode }),
    );
    return rows.map((r) => withTotal({ ...r, bizcode: s(r.bizcode) }));
  }),
  'bm351/lines': define('bm351', oneSlip, async (source, user, p) => {
    check(user, p);
    return (await source.query(slipLines(), at(p, { buyNo: p.buyNo }))).map(lineRow);
  }),
  'bm351/export': define('bm351', period(bizSearch), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select r.return_no, r.decision_date as reg_date, r.bizcode, ${HEAD_SUMS}
       from return r ${bizJoin}
       where ${dateBasis(p.basis)} ${bizKind(p.kind)} ${biz(p)}
       group by ${SLIP_GROUP}
       order by r.reg_date, r.return_no`,
      searchParams(p),
    );
    return rows.map((r) => withTotal({ ...r, bizcode: s(r.bizcode) }));
  }),

  // ── uBM352 출판사별 반품현황 ──
  'bm352': define('bm352', period(pubList), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select ${PUB_CODE} as pubcode, ${PUB_NAME} as pubname, sum(d.return_ea) as buy_ea, sum(d.return_price) as buy_money
       from ${LINES}
       where ${HEAD} ${codeKind(p.kind)} ${pubName(p.pubName)}
       group by ${PUB_CODE}, ${PUB_NAME}
       order by pubname, pubcode`,
      at(p, { kind: p.kind, pubName: p.pubName }),
    );
    return rows.map((r) => ({ ...r, pubcode: s(r.pubcode) }));
  }),
  'bm352/slips': define('bm352', period({ branch: code, kind: code, pubCode }), async (source, user, p) => {
    check(user, p);
    const cond = `and ${PUB_CODE} = :pubCode ${codeKind(p.kind)}`;
    return (await source.query(publisherSlips(cond), at(p, { kind: p.kind, pubCode: p.pubCode }))).map(pubRow);
  }),
  'bm352/lines': define('bm352', period({ branch: code, kind: code, pubCode, buyNo: slipNo }), async (source, user, p) => {
    check(user, p);
    const cond = `and ${PUB_CODE} = :pubCode ${codeKind(p.kind)}`;
    return (await source.query(slipLines(cond), at(p, { kind: p.kind, pubCode: p.pubCode, buyNo: p.buyNo }))).map(lineRow);
  }),
  'bm352/export': define('bm352', period(pubList), async (source, user, p) => {
    check(user, p);
    const cond = `${codeKind(p.kind)} ${pubName(p.pubName)}`;
    return (await source.query(publisherSlips(cond), at(p, { kind: p.kind, pubName: p.pubName }))).map(pubRow);
  }),

  // ── uBM354 도서별 반품현황 ──
  'bm354': define('bm354', period({ branch: code, goods: text }), async (source, user, p) => {
    check(user, p);
    const { cond, params } = goodsCond(p.goods);
    return source.query(
      `select d.goodscode, coalesce(g.name, 'BK::' || trim(d.goodscode)) as goodsname, ${PUB_NAME} as pubname, g.price,
              sum(d.return_ea) as buy_ea, sum(d.return_price) as buy_money
       from ${LINES}
       where ${HEAD} ${cond}
       group by d.goodscode, coalesce(g.name, 'BK::' || trim(d.goodscode)), ${PUB_NAME}, g.price
       order by goodsname, d.goodscode`,
      at(p, params),
    );
  }),
  'bm354/lines': define('bm354', period({ branch: code, goodscode: goodsCode }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select r.return_no, r.decision_date as reg_date, ${bizName} as bizname, ${LINE_COLUMNS}
       from ${LINES} ${bizJoin}
       where ${HEAD} and d.goodscode in (:goodscode, rpad(:goodscode, 13, ' '))
       order by r.decision_date, r.return_no, d.goods_index`,
      at(p, { goodscode: p.goodscode }),
    );
    return rows.map(lineRow);
  }),
  'bm354/export': define('bm354', period({ branch: code, goods: text }), async (source, user, p) => {
    check(user, p);
    const { cond, params } = goodsCond(p.goods);
    const rows = await source.query(
      `select d.goodscode, r.return_no, r.decision_date as reg_date, ${bizName} as bizname, ${LINE_COLUMNS}
       from ${LINES} ${bizJoin}
       where ${HEAD} ${cond}
       order by r.decision_date, r.return_no, d.goods_index`,
      at(p, params),
    );
    return rows.map(lineRow);
  }),

  // ── uBM356 반품일보 ──
  'bm356': define('bm356', period({ branch: code, kind: code }), async (source, user, p) => {
    check(user, p);
    return (await source.query(summary('r.decision_date', p.kind), at(p, { kind: p.kind }))).map(summaryRow);
  }),
  // from = to = 고른 날
  'bm356/slips': define('bm356', period({ branch: code, kind: code }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select r.return_no, r.decision_date as reg_date, ${bizName} as bizname, ${HEAD_SUMS}
       from return r ${bizJoin}
       where ${HEAD} ${bizKind(p.kind)}
       group by ${SLIP_GROUP}, ${bizName}
       order by bizname, r.return_no`,
      at(p, { kind: p.kind }),
    );
    return rows.map(withTotal);
  }),
  'bm356/lines': define('bm356', oneSlip, async (source, user, p) => {
    check(user, p);
    return (await source.query(slipLines(), at(p, { buyNo: p.buyNo }))).map(lineRow);
  }),

  // ── uBM357 반품월보 ──
  'bm357': define('bm357', period({ branch: code, kind: code }), async (source, user, p) => {
    check(user, p);
    return (await source.query(summary('substr(r.decision_date, 1, 6)', p.kind), at(p, { kind: p.kind }))).map(summaryRow);
  }),
  'bm357/days': define('bm357', period({ branch: code, kind: code }), async (source, user, p) => {
    check(user, p);
    return (await source.query(summary('r.decision_date', p.kind), at(p, { kind: p.kind }))).map(summaryRow);
  }),
};
