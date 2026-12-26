// 매입 화면 (2단계 2번 묶음: uBM291~298, 253, 253_1, 258). 팝업의 조회 권한은 부모 화면을 따른다
import { z } from 'zod';
import { ALL_BRANCHES, type Row, type ScreenId } from '../shared/screens.ts';
import { requireBranch } from './auth.ts';
import type { Params } from './db/source.ts';
import { base, branchCond, code, define, period, pivotBranches, pivotByBranch, text, type Report } from './report-kit.ts';
import {
  at, BIZNAME, bizCond, bizJoin, bizKind, BUYDIV, check, HEAD, HEAD_SUMS, LINE_COLUMNS, LINES, lineRow,
  PUBCODE, pubCode, PUBNAME, s, slipNo, slipRow,
} from './reports-purchase.ts';

const n = (v: unknown) => Number(v ?? 0);
const KINDS = ['commit', 'sellout', 'cashbuy'];
/** 상세 줄의 매입 구분별 수량·금액 */
export const LINE_SUMS = KINDS.flatMap((name, i) => [
  `sum(case when d.buydiv_flag = '${i + 1}' then d.buy_ea else 0 end) as ${name}_ea`,
  `sum(case when d.buydiv_flag = '${i + 1}' then d.buy_money else 0 end) as ${name}_money`,
]).join(', ');
const goodsKind = (kind: string) => (kind === '0' ? '' : 'and g.book_or_not = :kind');

/** "전 지점"이면 지점으로 거르지 않는다(원본: 본사 사용자의 첫 항목) */
const period_ = (branch: string) => `${branchCond(branch, 'b.branchcode')}b.reg_date between :fromDate and :toDate`;
const branchName = "coalesce(nullif(r.nickname, ''), r.name)";
const branchJoin = 'left join branch r on r.branchcode = b.branchcode';
const allowAll = { allowAll: true };

/** 지점이 열인 도서별 매입(uBM294, 298). 권한 없는 지점의 값은 비운다 */
function byBranch(screen: ScreenId, shape: z.ZodRawShape, cond: string) {
  return define(screen, period(shape), async (source, user, p: any) => {
    const { allowed, columns } = pivotBranches(user);
    const long = await source.query(
      `select coalesce(g.name, d.goodscode) as goodsname, ${PUBNAME} as pubname, g.writer, g.price, d.goodscode,
              d.buydiv_flag, d.buy_rate, d.buy_cost, b.branchcode, sum(d.buy_ea) as ea
       from ${LINES}
       where b.reg_date between :fromDate and :toDate and ${cond}
       group by coalesce(g.name, d.goodscode), ${PUBNAME}, g.writer, g.price, d.goodscode, d.buydiv_flag, d.buy_rate, d.buy_cost, b.branchcode
       order by goodsname, pubname, g.writer, g.price, d.buydiv_flag, d.buy_rate, d.goodscode, d.buy_cost`,
      { ...base(p), bizCode: p.bizCode ?? '', pubCode: p.pubCode ?? '' },
    );
    return pivotByBranch(long, columns, allowed, ['goodscode', 'buydiv_flag', 'buy_rate', 'buy_cost']).map((r) => ({
      ...r, buydiv_text: BUYDIV[s(r.buydiv_flag)] ?? '', total: allowed.reduce((a, b) => a + n(r[`b${b}`]), 0),
    }));
  });
}

const bizList = { branch: code, kind: code, bizName: text, bizCode: code.optional() };
const pubList = { branch: code, kind: code, pubName: text };
const lines = period({ branch: code, buyNo: slipNo });
export const categoryCode = z.union([code, z.literal('-')]);
/** 분류 코드는 CHAR(2). 없거나 비면 '-' */
export const cate = (column: string) => `coalesce(nullif(trim(${column}), ''), '-')`;

export const PURCHASE2_REPORTS: Record<string, Report> = {
  // ── uBM291 매입처별 매입현황(II): 지점 × 매입처 ──
  'bm291': define('bm291', period(bizList), async (source, user, p) => {
    requireBranch(user, p.branch, allowAll);
    const rows = await source.query(
      `select b.branchcode, ${branchName} as branchname, b.bizcode, ${BIZNAME} as bizname, ${HEAD_SUMS}
       from buy b ${bizJoin} ${branchJoin}
       where ${period_(p.branch)} ${bizKind(p.kind)} ${bizCond(p)}
       group by b.branchcode, ${branchName}, b.bizcode, ${BIZNAME}
       order by bizname, b.bizcode, b.branchcode`,
      at(p, { kind: p.kind, bizName: p.bizName, bizCode: p.bizCode ?? '' }),
    );
    return rows.map((r) => ({ ...slipRow(r), branchcode: s(r.branchcode) }));
  }),
  // uBM292: 한 지점·매입처의 전표. 원본은 합계 열에서 현매를 뺐다. 셋을 모두 더한다
  'bm291/slips': define('bm291', period({ branch: code, bizCode: code }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select b.buy_no, b.reg_date, b.chit_date, ${HEAD_SUMS}
       from buy b where ${HEAD} and b.bizcode = :bizCode
       group by b.buy_no, b.reg_date, b.chit_date
       order by b.reg_date, b.chit_date, b.buy_no`,
      at(p, { bizCode: p.bizCode }),
    );
    return rows.map(slipRow);
  }),
  // uBM293
  'bm291/lines': define('bm291', lines, async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select b.reg_date, b.chit_date, g.writer, ${LINE_COLUMNS}
       from ${LINES} where ${HEAD} and b.buy_no = :buyNo order by d.goods_index`,
      at(p, { buyNo: p.buyNo }),
    );
    return rows.map(lineRow);
  }),
  // uBM294
  'bm291/by-branch': byBranch('bm291', { bizCode: code }, 'b.bizcode = :bizCode'),

  // ── uBM295 출판사별 매입현황(II): 지점 × 출판사 ──
  'bm295': define('bm295', period(pubList), async (source, user, p) => {
    requireBranch(user, p.branch, allowAll);
    const name = p.pubName.trim() ? `and ${PUBNAME} like '%' || :pubName || '%'` : '';
    const rows = await source.query(
      `select b.branchcode, ${branchName} as branchname, ${PUBCODE} as pubcode, ${PUBNAME} as pubname, ${LINE_SUMS}
       from ${LINES} ${branchJoin}
       where ${period_(p.branch)} ${goodsKind(p.kind)} ${name}
       group by b.branchcode, ${branchName}, ${PUBCODE}, ${PUBNAME}
       order by pubname, pubcode, b.branchcode`,
      at(p, { kind: p.kind, pubName: p.pubName }),
    );
    return rows.map((r) => ({ ...slipRow(r), branchcode: s(r.branchcode), pubcode: s(r.pubcode) }));
  }),
  // uBM296. 원본은 팝업에서 상품 구분을 거르지 않아 목록과 합계가 달랐다. 목록과 같은 조건을 건다
  'bm295/slips': define('bm295', period({ branch: code, kind: code, pubCode }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select b.buy_no, b.reg_date, b.chit_date, ${BIZNAME} as bizname, ${LINE_SUMS}
       from ${LINES} ${bizJoin}
       where ${HEAD} and ${PUBCODE} = :pubCode ${goodsKind(p.kind)}
       group by b.buy_no, b.reg_date, b.chit_date, ${BIZNAME}
       order by b.reg_date, b.chit_date, bizname, b.buy_no`,
      at(p, { kind: p.kind, pubCode: p.pubCode }),
    );
    return rows.map(slipRow);
  }),
  // uBM297
  'bm295/lines': define('bm295', period({ branch: code, kind: code, pubCode, buyNo: slipNo }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select b.reg_date, b.chit_date, g.writer, ${BIZNAME} as bizname, ${LINE_COLUMNS}
       from ${LINES} ${bizJoin}
       where ${HEAD} and b.buy_no = :buyNo and ${PUBCODE} = :pubCode ${goodsKind(p.kind)}
       order by d.goods_index`,
      at(p, { kind: p.kind, pubCode: p.pubCode, buyNo: p.buyNo }),
    );
    return rows.map(lineRow);
  }),
  // uBM298
  'bm295/by-branch': byBranch('bm295', { pubCode }, `${PUBCODE} = :pubCode`),

  // ── uBM253 분류별 매입현황 ──
  // 원본은 전표번호를 일자와 비교해(buy_no between 일자) 마지막 날이 빠졌다. 매입일자로 거른다.
  // 분류에 연결되지 않은 도서는 "미연결도서"로 넣는다(원본의 내부 조인은 뺐음)
  'bm253': define('bm253', period({ branch: code, kind: code }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select ${cate('g.book_or_not')} as book_kind, ${cate('g.oncate1_code')} as cate1,
              coalesce(o.oncate1_name, '미연결도서') as name, ${LINE_SUMS}
       from ${LINES} left join onlinecategory1 o on o.oncate_kind = g.book_or_not and o.oncate1_code = g.oncate1_code
       where ${HEAD} ${goodsKind(p.kind)}
       group by ${cate('g.book_or_not')}, ${cate('g.oncate1_code')}, coalesce(o.oncate1_name, '미연결도서')
       order by book_kind, cate1`,
      at(p, { kind: p.kind }),
    );
    return rows.map((r) => ({ ...slipRow(r), book_kind: s(r.book_kind), cate1: s(r.cate1) }));
  }),
  // uBM253_1: 고른 대분류의 중분류
  'bm253/sub': define('bm253', period({ branch: code, bookKind: categoryCode, cate1: categoryCode }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select ${cate('g.oncate2_code')} as cate2, coalesce(o.oncate2_name, '미연결도서') as name, ${LINE_SUMS}
       from ${LINES} left join onlinecategory2 o
         on o.oncate_kind = g.book_or_not and o.oncate1_code = g.oncate1_code and o.oncate2_code = g.oncate2_code
       where ${HEAD} and ${cate('g.book_or_not')} = :bookKind and ${cate('g.oncate1_code')} = :cate1
       group by ${cate('g.oncate2_code')}, coalesce(o.oncate2_name, '미연결도서')
       order by cate2`,
      at(p, { bookKind: p.bookKind, cate1: p.cate1 }),
    );
    return rows.map(slipRow);
  }),

  // ── uBM258 매입평균현황: 매입처 × 지점 ──
  // 지점 분류 값 k는 지점코드가 k+1로 시작하는 지점(원본). 전 지점 권한이 없으면 허용 지점만 본다
  'bm258': define('bm258', period({ group: code.optional(), kind: code }), async (source, user, p) => {
    const everything = user.branches.some((b) => b.code === ALL_BRANCHES);
    const own: Params = everything ? {} : Object.fromEntries(user.branches.map((b, i) => [`br${i}`, b.code]));
    const prefix = everything && p.group && p.group !== '0' ? String(Number(p.group) + 1) : '';
    const cond = [
      !everything && `b.branchcode in (${Object.keys(own).map((k) => `:${k}`).join(', ')})`,
      prefix && "b.branchcode like :prefix || '%'",
    ].filter(Boolean).map((c) => `and ${c}`).join(' ');
    const rows = await source.query(
      `select b.branchcode, ${branchName} as branchname, b.bizcode, ${BIZNAME} as bizname,
              sum(d.goods_price * d.buy_ea) as list_amount, sum(d.buy_cost * d.buy_ea) as cost_amount
       from ${LINES} ${bizJoin} ${branchJoin}
       where b.reg_date between :fromDate and :toDate ${cond} ${goodsKind(p.kind)}
       group by b.branchcode, ${branchName}, b.bizcode, ${BIZNAME}
       order by bizname, b.bizcode, b.branchcode`,
      { ...base(p), ...own, prefix, kind: p.kind },
    );
    return rows.map((r): Row => ({ ...r, branchcode: s(r.branchcode), bizcode: s(r.bizcode) }));
  }),
  'bm258/groups': define('bm258', z.object({}), async (source, user) =>
    user.branches.some((b) => b.code === ALL_BRANCHES) ? source.query('select kind, kindname from branch_branch order by kind') : []),
};
