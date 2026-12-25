// 베스트셀러 (uBM531 전체, 532 분류별, 533 독자대상별). 4단계 2번 묶음.
// 판매수량은 분할 조회(저장소 + 당일)로 상품별로 모으고, 도서 정보는 많이 팔린 순서로 업무 DB에서 읽어 순위를 채운다.
// 업무 DB에서 한 문장으로 조회하면 1년 기간이 30초를 넘는다(개발DB)
import { z } from 'zod';
import { type Row, type ScreenId } from '../shared/screens.ts';
import { requireBranch } from './auth.ts';
import type { Params } from './db/source.ts';
import { merge } from './reports-analysis.ts';
import { CATEGORY_REPORTS } from './reports-category.ts';
import { base, branchCond, code, define, period, type Report } from './report-kit.ts';
import { s } from './reports-purchase.ts';

const SALEDE = '(select * from salede union all select * from tsalede)';
/** 한 번에 도서 정보를 읽는 상품 수(Oracle의 in 목록 한도 1000 아래) */
export const CHUNK = 900;

const shape = { branch: code, rank: z.string().regex(/^[1-9]\d{0,2}$/, '순위는 1~999') };
/** `goods`는 판매를 모을 때 상품에 거는 조건(저장소에 있는 컬럼만), `info`는 도서 정보를 읽을 때의 조건 */
type Filter = { goods: string; info: string; params: Params };

function best<T extends z.ZodRawShape>(screen: ScreenId, extra: T, filter: (p: any) => Filter): Report {
  return define(screen, period({ ...shape, ...extra }), async (source, user, q) => {
    const p = q as unknown as { from: string; to: string; branch: string; rank: string };
    requireBranch(user, p.branch, { allowAll: true });
    const f = filter(p);
    const sold = await source.query(
      `select s.goodscode, sum(s.ea) as sale_ea
       from ${SALEDE} s ${f.goods ? 'join goods g on g.goodscode = s.goodscode' : ''}
       where ${branchCond(p.branch, 's.branchcode')}${f.goods}s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate
       group by s.goodscode`,
      { ...base(p), ...(f.goods ? f.params : {}), branchCode: p.branch },
    );
    const ordered = merge((r) => s(r.goodscode), sold)
      .map(([goodscode, v]) => ({ goodscode, ea: Number(v.sale_ea) }))
      .sort((a, b) => b.ea - a.ea || (a.goodscode < b.goodscode ? -1 : 1));

    const top = Number(p.rank);
    const out: Row[] = [];
    let ranking = 0;
    for (let at = 0; at < ordered.length; at += CHUNK) {
      // 다음 묶음의 가장 큰 수량이 마지막 순위보다 작고 순위가 이미 찼으면 끝. 동순위는 모두 넣는다
      if (out.length >= top && ordered[at].ea < Number(out.at(-1)!.sale_ea)) break;
      const part = ordered.slice(at, at + CHUNK);
      const rows = await source.query(
        `select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, g.writer, g.price, g.pub_date,
                o1.oncate1_name, o2.oncate2_name
         from goods g
         join pub p on p.pubcode = g.pubcode
         join onlinecategory1 o1 on o1.oncate_kind = g.book_or_not and o1.oncate1_code = g.oncate1_code
         join onlinecategory2 o2 on o2.oncate_kind = g.book_or_not and o2.oncate1_code = g.oncate1_code and o2.oncate2_code = g.oncate2_code
         where g.goodscode in (${part.map((_, i) => `:g${i}`).join(', ')})${f.info}`,
        { ...f.params, ...Object.fromEntries(part.map((x, i) => [`g${i}`, x.goodscode])) },
      );
      const info = new Map(rows.map((r) => [s(r.goodscode), r]));
      for (const { goodscode, ea } of part) {
        const g = info.get(goodscode);
        if (!g) continue;
        // rank(): 앞선 줄과 수량이 같으면 같은 순위
        if (!out.length || ea < Number(out.at(-1)!.sale_ea)) ranking = out.length + 1;
        if (ranking > top) return out;
        const d = s(g.pub_date);
        out.push({
          ranking: String(ranking), barcode: s(g.barcode), goodsname: s(g.goodsname), pubname: s(g.pubname), writer: s(g.writer),
          price: Number(g.price ?? 0), pub_date: d.length === 8 ? `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}` : d,
          sale_ea: ea, oncate1_name: s(g.oncate1_name), oncate2_name: s(g.oncate2_name),
        });
      }
    }
    return out;
  });
}

/** 도서이고 ISBN(978, 979)이 있는 상품 */
const BOOKS = "g.book_or_not = '1' and (g.barcode like '978%' or g.barcode like '979%') and ";

export const BEST_REPORTS: Record<string, Report> = {
  bm531: best('bm531', {}, () => ({ goods: BOOKS, info: '', params: {} })),
  bm532: best('bm532', { bookKind: code, cate1: code, cate2: z.string().regex(/^\w{1,4}$/).default('0') }, (p) => {
    const sub = p.cate2 === '0' ? '' : 'g.oncate2_code = :cate2 and ';
    return {
      goods: `g.book_or_not = :bookKind and g.oncate1_code = :cate1 and ${sub}`, info: '',
      params: { bookKind: p.bookKind, cate1: p.cate1, ...(sub ? { cate2: p.cate2 } : {}) },
    };
  }),
  // 독자대상(obj_code)은 저장소에 없어 도서 정보를 읽을 때 거른다
  bm533: best('bm533', { object: z.string().regex(/^\d{1,4}$/) }, (p) => ({ goods: '', info: ' and g.obj_code = :obj', params: { obj: Number(p.object) } })),
  'bm532/categories': { ...CATEGORY_REPORTS['bm154/categories'], screen: 'bm532' },
  'bm533/objects': define('bm533', z.object({}), async (source) =>
    (await source.query('select obj_code, obj_name from objectcategory order by obj_code'))
      .map((r): Row => ({ code: s(r.obj_code), name: s(r.obj_name) }))),
};
