// 주문 (uBM166 주문예정, 167 전송실패, 168 주문현황). 4단계 4번 묶음. 업무 DB에서 읽고 조회만 한다.
// 주문 상태(orderstate_flag): '1' 예정, '3' 확정 전(전송실패), '4' 확정
import { z } from 'zod';
import { type Row } from '../shared/screens.ts';
import { requireBranch } from './auth.ts';
import { CATEGORY_REPORTS } from './reports-category.ts';
import type { Params } from './db/source.ts';
import { code, date, define, period, text, type Report } from './report-kit.ts';
import { s } from './reports-purchase.ts';

const METHODS: Record<string, string> = { '1': 'FaxServer', '2': 'E-Mail', '3': 'Fax', '4': 'Tel' };
const day = (value: unknown) => {
  const d = s(value);
  return d.length === 8 ? `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}` : '';
};
const n = (value: unknown) => Number(value ?? 0);

/** 주문현황의 검색 기준. 원본은 '출판사명'과 '매입처명'의 조건이 서로 바뀌어 있어 이름표대로 거른다 */
function find(by: 'pub' | 'biz' | 'name' | 'code', value: string): { cond: string; params: Params } {
  const q = value.trim();
  if (!q) return { cond: '', params: {} };
  if (by === 'pub') return { cond: `and p.name like '%' || :q || '%'`, params: { q } };
  if (by === 'biz') return { cond: `and b.name like '%' || :q || '%'`, params: { q } };
  // 도서명은 공백을 무시해서도 찾는다
  const byName = { cond: `and (replace(g.name, ' ', '') like '%' || :packed || '%' or g.name like '%' || :q || '%')`, params: { q, packed: q.replaceAll(' ', '') } };
  if (by === 'name') return byName;
  // 바코드: 숫자가 있는 6자 이상의 영숫자면 상품코드·바코드, 아니면 도서명
  return /^(?=.*\d)[A-Za-z0-9]{6,}$/.test(q) ? { cond: 'and (g.goodscode = :q or g.barcode = :q)', params: { q } } : byName;
}

const conditions = {
  branch: code, by: z.enum(['pub', 'biz', 'name', 'code']), text,
  // 내용분류를 고르지 않으면 bookKind를 보내지 않는다
  bookKind: code.optional(), cate1: code.optional(), cate2: z.string().regex(/^\w{1,4}$/).default('0'),
};
/** 주문기간을 끄면 from·to를 보내지 않는다. 보내면 다른 화면처럼 검증한다 */
const orderSearch = z.object({ ...conditions, from: date.optional(), to: date.optional() }).superRefine((v, ctx) => {
  if (!v.from && !v.to) return;
  const checked = period({}).safeParse({ from: v.from, to: v.to });
  for (const issue of checked.error?.issues ?? []) ctx.addIssue({ code: 'custom', message: issue.message });
});

export const ORDER_REPORTS: Record<string, Report> = {
  // ── uBM166 주문예정현황 ── 고른 지점의 예정 주문 전체(원본은 로그인 지점 고정). 원본 화면의 상품 구분 단추는 조회에 쓰이지 않는다
  bm166: define('bm166', z.object({ branch: code }), async (source, user, p) => {
    requireBranch(user, p.branch);
    const rows = await source.query(
      `select g.barcode, g.name as goodsname, p.name as pubname, g.writer, g.price, b.name as bizname, o.goods_ea, o.order_flag
       from orders o
       join goods g on g.goodscode = o.goodscode
       join pub p on p.pubcode = g.pubcode
       join biz b on b.bizcode = o.bizcode
       where o.orderstate_flag = '1' and o.branchcode = :branchCode
       order by pubname, goodsname`,
      { branchCode: p.branch },
    );
    return rows.map((r): Row => ({
      barcode: s(r.barcode), goodsname: s(r.goodsname), pubname: s(r.pubname), writer: s(r.writer), price: n(r.price),
      bizname: s(r.bizname), goods_ea: n(r.goods_ea), method: METHODS[s(r.order_flag)] ?? '',
    }));
  }),

  // ── uBM167 전송실패현황 ── 고른 지점이 주문 지점인 확정 전 주문. 다른 지점 것이 섞이면 '(일원화)'
  bm167: define('bm167', z.object({ branch: code }), async (source, user, p) => {
    requireBranch(user, p.branch);
    const rows = await source.query(
      `select b.bizcode, b.name, sum(case when o.branchcode <> :branchCode then 1 else 0 end) as others
       from (select bizcode, branchcode from orders where orderstate_flag = '3' and order_branchcode = :branchCode
             union all
             select bizcode, branchcode from orders2 where orderstate_flag = '3' and order_branchcode = :branchCode) o
       join biz b on b.bizcode = o.bizcode
       group by b.bizcode, b.name
       order by b.name`,
      { branchCode: p.branch },
    );
    return rows.map((r): Row => ({ bizcode: s(r.bizcode), bizname: n(r.others) > 0 ? `${s(r.name)} (일원화)` : s(r.name) }));
  }),
  // 매입처의 도서. 총판 주문(orders2)은 도서명·출판사명이 주문에 적혀 있다.
  // 원본 상세는 상품·담당자 정보가 없는 주문을 빼지만, 목록과 맞추려고 넣는다
  'bm167/lines': define('bm167', z.object({ branch: code, bizCode: code }), async (source, user, p) => {
    requireBranch(user, p.branch);
    const rows = await source.query(
      `select t.gname, t.pname, t.writer, t.kind, t.special_flag, t.buydiv_flag, t.goods_ea, t.order_index, e.name as ename,
              case when t.branchcode <> :branchCode then bh.nickname end as other
       from (select coalesce(g.name, o.goodscode) as gname, p.name as pname, g.writer, '일반' as kind, o.special_flag, o.buydiv_flag,
                    o.goods_ea, 0 as order_index, o.emp_no, o.branchcode
             from orders o
             left join goods g on g.goodscode = o.goodscode
             left join pub p on p.pubcode = g.pubcode
             where o.orderstate_flag = '3' and o.order_branchcode = :branchCode and o.bizcode = :bizCode
             union all
             select goodsname as gname, pubname as pname, null as writer, '총판' as kind, special_flag, buydiv_flag,
                    goods_ea, order_index, emp_no, branchcode
             from orders2
             where orderstate_flag = '3' and order_branchcode = :branchCode and bizcode = :bizCode) t
       left join employeemanage e on e.emp_no = t.emp_no
       left join branch bh on bh.branchcode = t.branchcode
       order by t.gname, t.pname, t.special_flag, t.buydiv_flag, t.order_index`,
      { branchCode: p.branch, bizCode: p.bizCode },
    );
    return rows.map((r): Row => ({
      goodsname: s(r.gname), pubname: s(r.pname), writer: s(r.writer), kind: s(r.kind),
      buydiv: ({ '1': '위탁', '3': '현매' } as Record<string, string>)[s(r.buydiv_flag)] ?? '', goods_ea: n(r.goods_ea),
      ename: s(r.ename), note: s(r.other),
    }));
  }),

  // ── uBM168 주문현황 ── 확정 주문. 주문기간을 끄면 전체 기간
  bm168: define('bm168', orderSearch, async (source, user, p) => {
    requireBranch(user, p.branch);
    const f = find(p.by, p.text);
    const cate = p.bookKind && p.cate1
      ? {
        cond: `and g.book_or_not = :bookKind and g.oncate1_code = :cate1 ${p.cate2 === '0' ? '' : 'and g.oncate2_code = :cate2'}`,
        params: { bookKind: p.bookKind, cate1: p.cate1, ...(p.cate2 === '0' ? {} : { cate2: p.cate2 }) },
      }
      : { cond: '', params: {} };
    const rows = await source.query(
      `select b.name as bizname, o.order_date, o.fax_date, g.name as goodsname, p.name as pubname, g.writer, o.special_flag,
              o.goods_ea, o.instock_ea, o.order_flag
       from orders o
       join goods g on g.goodscode = o.goodscode
       join biz b on b.bizcode = o.bizcode
       join pub p on p.pubcode = g.pubcode
       join onlinecategory1 o1 on o1.oncate_kind = g.book_or_not and o1.oncate1_code = g.oncate1_code
       join onlinecategory2 o2 on o2.oncate_kind = g.book_or_not and o2.oncate1_code = g.oncate1_code and o2.oncate2_code = g.oncate2_code
       where o.orderstate_flag = '4' and o.branchcode = :branchCode ${p.from ? 'and o.order_date between :fromDate and :toDate' : ''}
         ${f.cond} ${cate.cond}
       order by bizname, goodsname, o.order_date, pubname, o.special_flag, o.buydiv_flag`,
      { branchCode: p.branch, ...(p.from ? { fromDate: p.from, toDate: p.to! } : {}), ...f.params, ...cate.params },
    );
    return rows.map((r): Row => ({
      bizname: s(r.bizname), order_date: day(r.order_date), fax_date: day(r.fax_date), goodsname: s(r.goodsname),
      pubname: s(r.pubname), writer: s(r.writer), special: s(r.special_flag) === '0' ? '일반' : '특판',
      goods_ea: n(r.goods_ea), instock_ea: n(r.instock_ea), method: METHODS[s(r.order_flag)] ?? '',
    }));
  }),
  'bm168/categories': { ...CATEGORY_REPORTS['bm154/categories'], screen: 'bm168' },
};
