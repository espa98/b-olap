// 물류관리(I) (uBM981 주문예정 1, 982 주문예정 2, 983 주문현황 1). 4단계 5번 묶음. 업무 DB에서 읽고 조회만 한다
import { z } from 'zod';
import { type Row } from '../shared/screens.ts';
import { requireBranch } from './auth.ts';
import { code, define, period, pivotBranches, pivotByBranch, text, type Report } from './report-kit.ts';
import { CATEGORY_REPORTS } from './reports-category.ts';
import { s } from './reports-purchase.ts';

const METHODS: Record<string, string> = { '1': 'FaxServer', '2': 'E-Mail', '3': 'Fax', '4': 'Tel' };
const day = (value: unknown) => {
  const d = s(value);
  return d.length === 8 ? `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}` : '';
};
const n = (value: unknown) => Number(value ?? 0);
const FIND = { biz: 'b.name', pub: 'p.name', name: 'g.name' } as const;
const ORDERED = `orders o
  join goods g on g.goodscode = o.goodscode
  join pub p on p.pubcode = g.pubcode
  join biz b on b.bizcode = o.bizcode`;

export const LOGIS_REPORTS: Record<string, Report> = {
  // ── uBM981 (물류)주문예정현황(1) ── 고른 지점의 예정 주문
  bm981: define('bm981', z.object({ branch: code, by: z.enum(['biz', 'pub', 'name']), text }), async (source, user, p) => {
    requireBranch(user, p.branch);
    const q = p.text.trim();
    const rows = await source.query(
      `select g.name as goodsname, p.name as pubname, g.writer, g.price, b.name as bizname, o.goods_ea, o.order_flag
       from ${ORDERED}
       where o.orderstate_flag = '1' and o.branchcode = :branchCode ${q ? `and ${FIND[p.by]} like '%' || :q || '%'` : ''}
       order by goodsname, pubname`,
      { branchCode: p.branch, ...(q ? { q } : {}) },
    );
    return rows.map((r): Row => ({
      goodsname: s(r.goodsname), pubname: s(r.pubname), writer: s(r.writer), price: n(r.price), bizname: s(r.bizname),
      goods_ea: n(r.goods_ea), method: METHODS[s(r.order_flag)] ?? '',
    }));
  }),

  // ── uBM982 (물류)주문예정현황(2) ── 도서 × 매입처, 지점이 열.
  // 원본은 지점 코드가 고정이고 열 제목이 코드와 어긋난다. 운영 중인 지점 전체를 열로 만들고 권한 없는 지점은 가린다(uBM653과 같음)
  bm982: define('bm982', period({}), async (source, user, p) => {
    const { allowed, columns } = pivotBranches(user);
    const long = await source.query(
      `select g.goodscode, g.name as goodsname, p.name as pubname, g.price, b.name as bizname, o.branchcode, sum(o.goods_ea) as ea
       from ${ORDERED}
       where o.orderstate_flag = '1' and o.order_date between :fromDate and :toDate
       group by g.goodscode, g.name, p.name, g.price, b.name, o.branchcode
       order by goodsname, pubname, g.goodscode, bizname`,
      { fromDate: p.from, toDate: p.to },
    );
    const trimmed = long.map((r): Row => ({
      goodscode: s(r.goodscode), goodsname: s(r.goodsname), pubname: s(r.pubname), price: n(r.price), bizname: s(r.bizname),
      branchcode: s(r.branchcode), ea: n(r.ea),
    }));
    return pivotByBranch(trimmed, columns, allowed, ['goodscode', 'bizname'])
      .map((r): Row => ({ ...r, ea_sum: allowed.reduce((a, b) => a + n(r[`b${b}`]), 0) }));
  }),

  // ── uBM983 주문현황관리(1) ── 확정 주문. 원본은 분류 테이블에 없는 열(book_or_not)을 읽어, 상품 구분을 oncate_kind로 고쳤다
  bm983: define('bm983', period({ branch: code, bookKind: code, cate1: code, cate2: z.string().regex(/^\w{1,4}$/).default('0') }), async (source, user, p) => {
    requireBranch(user, p.branch);
    const sub = p.cate2 === '0' ? '' : 'and g.oncate2_code = :cate2';
    const rows = await source.query(
      `select b.name as bizname, o.order_date, o.fax_date, g.name as goodsname, p.name as pubname, g.writer, o.special_flag,
              o.goods_ea, o.instock_ea, o.order_flag
       from ${ORDERED}
       where o.orderstate_flag = '4' and o.branchcode = :branchCode and o.order_date between :fromDate and :toDate
         and g.book_or_not = :bookKind and g.oncate1_code = :cate1 ${sub}
       order by bizname, goodsname, o.order_date, pubname, o.special_flag, o.buydiv_flag`,
      { branchCode: p.branch, fromDate: p.from, toDate: p.to, bookKind: p.bookKind, cate1: p.cate1, ...(sub ? { cate2: p.cate2 } : {}) },
    );
    return rows.map((r): Row => ({
      bizname: s(r.bizname), order_date: day(r.order_date), fax_date: day(r.fax_date), goodsname: s(r.goodsname),
      pubname: s(r.pubname), writer: s(r.writer), special: s(r.special_flag) === '0' ? '일반' : '특판',
      goods_ea: n(r.goods_ea), instock_ea: n(r.instock_ea), method: METHODS[s(r.order_flag)] ?? '',
    }));
  }),
  'bm983/categories': { ...CATEGORY_REPORTS['bm154/categories'], screen: 'bm983' },
};
