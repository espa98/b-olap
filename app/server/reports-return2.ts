// 반품 화면 (2단계 4번 묶음: uBM391~398, 353, 353_1, 358). 매입 II(reports-purchase2)와 같은 틀.
// 소분류 팝업 uBM353_2는 만들지 않는다: 개발DB에 onlinecategory3가 없다(결정 2026-12-24)
import { z } from 'zod';
import { ALL_BRANCHES, type Row, type ScreenId } from '../shared/screens.ts';
import { requireBranch } from './auth.ts';
import type { Params } from './db/source.ts';
import { base, branchCond, code, define, period, pivotBranches, pivotByBranch, text, type Report } from './report-kit.ts';
import { at, bizCond, BUYDIV, check, pubCode, s, slipNo } from './reports-purchase.ts';
import { cate, categoryCode } from './reports-purchase2.ts';
import {
  basis, bizJoin, bizKind, bizName, HEAD, HEAD_SUMS, lineRow, LINE_COLUMNS, LINES, PUB_CODE, PUB_NAME, SLIP_GROUP, slipLines, withTotal,
} from './reports-return.ts';

const n = (v: unknown) => Number(v ?? 0);
const allowAll = { allowAll: true };
const branchName = "coalesce(nullif(s.nickname, ''), s.name)";
const branchJoin = 'left join branch s on s.branchcode = r.branchcode';
const goodsKind = (kind: string) => (kind === '0' ? '' : 'and g.book_or_not = :kind');
/** 일자 기준에 따른 기간 조건(확정 전표만) */
const dateCond = (v: '0' | '1') => `r.${v === '1' ? 'reg_date' : 'decision_date'} between :fromDate and :toDate and r.decision_flag = '1'`;
const KINDS = ['commit', 'sellout', 'cashbuy'];
export const LINE_SUMS = KINDS.flatMap((name, i) => [
  `sum(case when d.buydiv_flag = '${i + 1}' then d.return_ea else 0 end) as ${name}_ea`,
  `sum(case when d.buydiv_flag = '${i + 1}' then d.return_price else 0 end) as ${name}_money`,
]).join(', ');

/** 지점이 열인 도서별 반품(uBM394, 398) */
function byBranch(screen: ScreenId, shape: z.ZodRawShape, cond: string) {
  return define(screen, period(shape), async (source, user, p: any) => {
    const { allowed, columns } = pivotBranches(user);
    const long = await source.query(
      `select coalesce(g.name, '미등록::' || trim(d.goodscode)) as goodsname, ${PUB_NAME} as pubname, g.writer,
              coalesce(g.price, d.price) as price, d.goodscode, d.buydiv_flag, d.buy_rate, d.return_cost as buy_cost,
              r.branchcode, sum(d.return_ea) as ea
       from ${LINES}
       where ${dateCond(p.basis ?? '0')} and ${cond}
       group by coalesce(g.name, '미등록::' || trim(d.goodscode)), ${PUB_NAME}, g.writer, coalesce(g.price, d.price), d.goodscode,
                d.buydiv_flag, d.buy_rate, d.return_cost, r.branchcode
       order by goodsname, pubname, g.writer, price, d.buydiv_flag, d.buy_rate, d.goodscode, d.return_cost`,
      { ...base(p), bizCode: p.bizCode ?? '', pubCode: p.pubCode ?? '' },
    );
    return pivotByBranch(long, columns, allowed, ['goodscode', 'buydiv_flag', 'buy_rate', 'buy_cost', 'price']).map((r) => ({
      ...r, buydiv_text: BUYDIV[s(r.buydiv_flag)] ?? '', total: allowed.reduce((a, b) => a + n(r[`b${b}`]), 0),
    }));
  });
}

const bizList = { branch: code, kind: code, bizName: text, bizCode: code.optional(), basis };
const pubList = { branch: code, kind: code, pubName: text };
const oneSlip = period({ branch: code, buyNo: slipNo });

/**
 * uBM353의 분류(원본): 분류 테이블에 연결되는 상품만 그 구분·대분류, 아니면 상품코드 첫 글자와 '99'(미분류)
 */
const CATEGORY_LINES = `${LINES} left join onlinecategory1 o on o.oncate_kind = g.book_or_not and o.oncate1_code = g.oncate1_code`;
const BOOK_KIND = 'case when o.oncate1_code is null then substr(d.goodscode, 1, 1) else g.book_or_not end';
const CATE1 = "coalesce(trim(o.oncate1_code), '99')";

export const RETURN2_REPORTS: Record<string, Report> = {
  // ── uBM391 매입처별 반품현황(II): 지점 × 매입처 ──
  'bm391': define('bm391', period(bizList), async (source, user, p) => {
    requireBranch(user, p.branch, allowAll);
    const rows = await source.query(
      `select r.branchcode, ${branchName} as branchname, r.bizcode, ${bizName} as bizname, ${HEAD_SUMS}
       from return r ${bizJoin} ${branchJoin}
       where ${branchCond(p.branch, 'r.branchcode')}${dateCond(p.basis)} ${bizKind(p.kind)} ${bizCond(p).replace('b.bizcode', 'r.bizcode')}
       group by r.branchcode, ${branchName}, r.bizcode, ${bizName}
       order by bizname, r.bizcode, r.branchcode`,
      at(p, { kind: p.kind, bizName: p.bizName, bizCode: p.bizCode ?? '' }),
    );
    return rows.map((r) => ({ ...withTotal(r), branchcode: s(r.branchcode), bizcode: s(r.bizcode) }));
  }),
  // uBM392. 원본은 목록이 등록일자 기준이어도 팝업은 확정일자로 걸렀다. 목록과 같은 기준을 쓴다
  'bm391/slips': define('bm391', period({ branch: code, bizCode: code, basis }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select r.return_no, r.decision_date as reg_date, ${HEAD_SUMS}
       from return r where r.branchcode = :branchCode and ${dateCond(p.basis)} and r.bizcode = :bizCode
       group by ${SLIP_GROUP}
       order by r.reg_date, r.return_no`,
      at(p, { bizCode: p.bizCode }),
    );
    return rows.map(withTotal);
  }),
  // uBM393
  'bm391/lines': define('bm391', oneSlip, async (source, user, p) => {
    check(user, p);
    const sql = slipLines().replace('select ', 'select g.writer, ');
    return (await source.query(sql, at(p, { buyNo: p.buyNo }))).map(lineRow);
  }),
  // uBM394
  'bm391/by-branch': byBranch('bm391', { bizCode: code, basis }, 'r.bizcode = :bizCode'),

  // ── uBM395 출판사별 반품현황(II): 지점 × 출판사 ──
  'bm395': define('bm395', period(pubList), async (source, user, p) => {
    requireBranch(user, p.branch, allowAll);
    const name = p.pubName.trim() ? `and ${PUB_NAME} like '%' || :pubName || '%'` : '';
    const rows = await source.query(
      `select r.branchcode, ${branchName} as branchname, ${PUB_CODE} as pubcode, ${PUB_NAME} as pubname, ${LINE_SUMS}
       from ${LINES} ${branchJoin}
       where ${branchCond(p.branch, 'r.branchcode')}${dateCond('0')} ${goodsKind(p.kind)} ${name}
       group by r.branchcode, ${branchName}, ${PUB_CODE}, ${PUB_NAME}
       order by pubname, pubcode, r.branchcode`,
      at(p, { kind: p.kind, pubName: p.pubName }),
    );
    return rows.map((r) => ({ ...withTotal(r), branchcode: s(r.branchcode), pubcode: s(r.pubcode) }));
  }),
  // uBM396. 목록과 같은 상품 구분 조건을 건다
  'bm395/slips': define('bm395', period({ branch: code, kind: code, pubCode }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select r.return_no, r.decision_date as reg_date, ${bizName} as bizname, ${LINE_SUMS}
       from ${LINES} ${bizJoin}
       where ${HEAD} and ${PUB_CODE} = :pubCode ${goodsKind(p.kind)}
       group by r.return_no, r.decision_date, ${bizName}
       order by r.decision_date, r.return_no`,
      at(p, { kind: p.kind, pubCode: p.pubCode }),
    );
    return rows.map(withTotal);
  }),
  // uBM397
  'bm395/lines': define('bm395', period({ branch: code, kind: code, pubCode, buyNo: slipNo }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select g.writer, ${bizName} as bizname, ${LINE_COLUMNS}
       from ${LINES} ${bizJoin}
       where r.branchcode = :branchCode and r.return_no = :buyNo and r.decision_flag = '1'
         and ${PUB_CODE} = :pubCode ${goodsKind(p.kind)}
       order by d.goods_index`,
      at(p, { kind: p.kind, pubCode: p.pubCode, buyNo: p.buyNo }),
    );
    return rows.map(lineRow);
  }),
  // uBM398
  'bm395/by-branch': byBranch('bm395', { pubCode }, `${PUB_CODE} = :pubCode`),

  // ── uBM353 분류별 반품현황 ──
  'bm353': define('bm353', period({ branch: code, kind: code }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select ${BOOK_KIND} as book_kind, ${CATE1} as cate1, coalesce(o.oncate1_name, '미분류') as name, ${LINE_SUMS}
       from ${CATEGORY_LINES}
       where ${HEAD} ${p.kind === '0' ? '' : `and ${BOOK_KIND} = :kind`}
       group by ${BOOK_KIND}, ${CATE1}, coalesce(o.oncate1_name, '미분류')
       order by book_kind, cate1, name`,
      at(p, { kind: p.kind }),
    );
    return rows.map((r) => ({ ...withTotal(r), book_kind: s(r.book_kind), cate1: s(r.cate1) }));
  }),
  // uBM353_1. 원본은 중분류가 없는 도서를 빼서 위 줄과 합계가 달랐다. "미분류"로 넣는다
  'bm353/sub': define('bm353', period({ branch: code, bookKind: categoryCode, cate1: categoryCode }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select ${cate('o2.oncate2_code')} as cate2, coalesce(o2.oncate2_name, '미분류') as name, ${LINE_SUMS}
       from ${CATEGORY_LINES} left join onlinecategory2 o2
         on o2.oncate_kind = g.book_or_not and o2.oncate1_code = g.oncate1_code and o2.oncate2_code = g.oncate2_code
       where ${HEAD} and ${BOOK_KIND} = :bookKind and ${CATE1} = :cate1
       group by ${cate('o2.oncate2_code')}, coalesce(o2.oncate2_name, '미분류')
       order by cate2`,
      at(p, { bookKind: p.bookKind, cate1: p.cate1 }),
    );
    return rows.map(withTotal);
  }),

  // ── uBM358 반품평균현황: 매입처 × 지점. 정가금액 = 정가×수량, 단가금액 = 단가×수량 ──
  'bm358': define('bm358', period({ group: code.optional(), kind: code }), async (source, user, p) => {
    const everything = user.branches.some((b) => b.code === ALL_BRANCHES);
    const own: Params = everything ? {} : Object.fromEntries(user.branches.map((b, i) => [`br${i}`, b.code]));
    const prefix = everything && p.group && p.group !== '0' ? String(Number(p.group) + 1) : '';
    const cond = [
      !everything && `r.branchcode in (${Object.keys(own).map((k) => `:${k}`).join(', ')})`,
      prefix && "r.branchcode like :prefix || '%'",
    ].filter(Boolean).map((c) => `and ${c}`).join(' ');
    const rows = await source.query(
      `select r.branchcode, ${branchName} as branchname, r.bizcode, ${bizName} as bizname,
              sum(d.price * d.return_ea) as list_amount, sum(d.return_cost * d.return_ea) as cost_amount
       from ${LINES} ${bizJoin} ${branchJoin}
       where ${dateCond('0')} ${cond} ${goodsKind(p.kind)}
       group by r.branchcode, ${branchName}, r.bizcode, ${bizName}
       order by bizname, r.bizcode, r.branchcode`,
      { ...base(p), ...own, prefix, kind: p.kind },
    );
    return rows.map((r): Row => ({ ...r, branchcode: s(r.branchcode), bizcode: s(r.bizcode) }));
  }),
  'bm358/groups': define('bm358', z.object({}), async (source, user) =>
    user.branches.some((b) => b.code === ALL_BRANCHES) ? source.query('select kind, kindname from branch_branch order by kind') : []),
};
