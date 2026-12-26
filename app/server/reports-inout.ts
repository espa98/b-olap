// 수불현황 (원본에 없는 새 화면. 매입처별 2026-12-24, 나머지 2026-12-26 요청).
// 매입 화면과 반품 화면의 조회를 그대로 쓰고, 같은 대상(키)이면 한 줄에 둔다. 상세 창도 두 화면의 것
import { z } from 'zod';
import { HEAD as PURCHASE_HEAD } from './reports-purchase.ts';
import type { Row } from '../shared/screens.ts';
import { code, define, period, text, type Report } from './report-kit.ts';
import { cate, categoryCode, LINE_SUMS as PURCHASE_SUMS, PURCHASE2_REPORTS } from './reports-purchase2.ts';
import { at, check, LINES as PURCHASE_LINES, PURCHASE_REPORTS, PUBNAME, s, withTotal as total } from './reports-purchase.ts';
import { goodsFilter } from './reports-category.ts';
import { LINE_SUMS as RETURN_SUMS, RETURN2_REPORTS } from './reports-return2.ts';
import { basis, HEAD, LINES, RETURN_REPORTS, withTotal } from './reports-return.ts';

const FIELDS = ['commit', 'sellout', 'cashbuy', 'total'].flatMap((k) => [`${k}_ea`, `${k}_money`]);
const compare = (a: unknown, b: unknown) => (String(a) < String(b) ? -1 : String(a) > String(b) ? 1 : 0);
const sorted = (rows: Row[], ...keys: string[]) =>
  rows.sort((a, b) => keys.reduce((found, k) => found || compare(a[k], b[k]), 0));

/** 매입 줄과 반품 줄을 `keys`가 같으면 한 줄로. `heads`는 그 줄에 남길 이름 열 */
function combine(bought: Row[], returned: Row[], keys: string[], heads: string[] = []): Row[] {
  const rows = new Map<string, Row>();
  const put = (list: Row[], prefix: 'buy' | 'ret') => {
    for (const r of list) {
      const key = keys.map((k) => r[k]).join('|');
      const row = rows.get(key) ?? {
        ...Object.fromEntries([...keys, ...heads].map((k) => [k, r[k]])),
        ...Object.fromEntries(FIELDS.flatMap((f) => [[`buy_${f}`, 0], [`ret_${f}`, 0]])),
      };
      for (const f of FIELDS) row[`${prefix}_${f}`] = Number(row[`${prefix}_${f}`]) + Number(r[f] ?? 0);
      rows.set(key, row);
    }
  };
  put(bought, 'buy');
  put(returned, 'ret');
  return [...rows.values()];
}

/** 상세 창은 원래 화면의 것을 쓰고, 조회 권한은 수불현황 화면을 따른다 */
const popups = (screen: Report['screen'], side: 'buy' | 'return', from: Record<string, Report>, source: string, parts: string[]) =>
  Object.fromEntries(parts.map((part) => [`${screen}/${side}/${part}`, { ...from[`${source}/${part}`], screen } as Report]));

const params = period({ branch: code, kind: code, bizName: text, bizCode: code.optional(), basis });

const bm299 = define('bm299', params, async (source, user, p: z.infer<typeof params>) => {
  // 지점 권한 확인은 두 조회가 한다
  const bought = await PURCHASE2_REPORTS.bm291.run(source, user, p);
  const returned = await RETURN2_REPORTS.bm391.run(source, user, p);
  return sorted(combine(bought, returned, ['branchcode', 'bizcode'], ['branchname', 'bizname']), 'bizname', 'bizcode', 'branchcode');
});

// 출판사별: 매입현황(II)(uBM295)와 반품현황(II)(uBM395)
const byPublisher = period({ branch: code, kind: code, pubName: text });
const bm2991 = define('bm2991', byPublisher, async (source, user, p: z.infer<typeof byPublisher>) => {
  const bought = await PURCHASE2_REPORTS.bm295.run(source, user, p);
  const returned = await RETURN2_REPORTS.bm395.run(source, user, p);
  return sorted(combine(bought, returned, ['branchcode', 'pubcode'], ['branchname', 'pubname']), 'pubname', 'pubcode', 'branchcode');
});

// 분류별: 분류별 매입현황(uBM253)의 분류 규칙 하나로 양쪽을 묶는다. 분류별 반품현황(uBM353)은 연결 안 된 도서를
// 상품코드 첫 글자·'99'로 나눠 매입 쪽과 줄이 맞지 않는다
const byCategory = period({ branch: code, kind: code });
const bm2992 = define('bm2992', byCategory, async (source, user, p: z.infer<typeof byCategory>) => {
  const bought = await PURCHASE2_REPORTS.bm253.run(source, user, p);
  const returned = await source.query(
    `select ${cate('g.book_or_not')} as book_kind, ${cate('g.oncate1_code')} as cate1,
            coalesce(o.oncate1_name, '미연결도서') as name, ${RETURN_SUMS}
     from ${LINES} left join onlinecategory1 o on o.oncate_kind = g.book_or_not and o.oncate1_code = g.oncate1_code
     where ${HEAD} ${p.kind === '0' ? '' : 'and g.book_or_not = :kind'}
     group by ${cate('g.book_or_not')}, ${cate('g.oncate1_code')}, coalesce(o.oncate1_name, '미연결도서')`,
    at(p, { kind: p.kind }),
  );
  const rows = returned.map((r) => ({ ...withTotal(r), book_kind: s(r.book_kind), cate1: s(r.cate1) }));
  return sorted(combine(bought, rows, ['book_kind', 'cate1'], ['name']), 'book_kind', 'cate1');
});

const oneCategory = period({ branch: code, bookKind: categoryCode, cate1: categoryCode });
const bm2992Sub = define('bm2992', oneCategory, async (source, user, p: z.infer<typeof oneCategory>) => {
  check(user, p);
  const bought = await PURCHASE2_REPORTS['bm253/sub'].run(source, user, p);
  const returned = await source.query(
    `select ${cate('g.oncate2_code')} as cate2, coalesce(o.oncate2_name, '미연결도서') as name, ${RETURN_SUMS}
     from ${LINES} left join onlinecategory2 o
       on o.oncate_kind = g.book_or_not and o.oncate1_code = g.oncate1_code and o.oncate2_code = g.oncate2_code
     where ${HEAD} and ${cate('g.book_or_not')} = :bookKind and ${cate('g.oncate1_code')} = :cate1
     group by ${cate('g.oncate2_code')}, coalesce(o.oncate2_name, '미연결도서')`,
    at(p, { bookKind: p.bookKind, cate1: p.cate1 }),
  );
  return sorted(combine(bought, returned.map(withTotal), ['cate2'], ['name']), 'cate2');
});

// 도서별: 도서별 매입·반품현황(uBM254·354)은 구분별 열이 없어 같은 조건으로 구분별 합을 읽는다
const byBook = period({ branch: code, kind: code, goods: text });
const bm2993 = define('bm2993', byBook, async (source, user, p: z.infer<typeof byBook>) => {
  check(user, p);
  const filter = goodsFilter(p.goods);
  const cond = [filter.cond.replace(/ and $/, ''), p.kind === '0' ? '' : 'g.book_or_not = :kind'].filter(Boolean).map((c) => `and ${c}`).join(' ');
  const read = async (lines: string, head: string, sums: string) => (await source.query(
    `select d.goodscode, coalesce(g.name, trim(d.goodscode)) as goodsname, ${PUBNAME} as pubname, g.price, ${sums}
     from ${lines} where ${head} ${cond}
     group by d.goodscode, coalesce(g.name, trim(d.goodscode)), ${PUBNAME}, g.price`,
    at(p, { ...filter.params, kind: p.kind }),
  )).map((r) => total({ ...r, goodscode: s(r.goodscode) }));
  const bought = await read(PURCHASE_LINES, PURCHASE_HEAD, PURCHASE_SUMS);
  const returned = await read(LINES, HEAD, RETURN_SUMS);
  return sorted(combine(bought, returned, ['goodscode'], ['goodsname', 'pubname', 'price']), 'goodsname', 'pubname', 'goodscode');
});

// 일보·월보: 매입일보·월보(uBM256·257)와 반품일보·월보(uBM356·357). 매입은 매입일자, 반품은 확정일자
/** 기간 조회 두 개를 일자(월)마다 한 줄로. `reg_date`는 보이는 일자 */
const byDate = (screen: Report['screen'], buy: Report, back: Report) =>
  define(screen, byCategory, async (source, user, p: z.infer<typeof byCategory>) =>
    sorted(combine(await buy.run(source, user, p), await back.run(source, user, p), ['key'], ['reg_date']), 'key'));

const PARTS = ['slips', 'lines', 'by-branch'];
export const INOUT_REPORTS: Record<string, Report> = {
  bm299,
  ...popups('bm299', 'buy', PURCHASE2_REPORTS, 'bm291', PARTS),
  ...popups('bm299', 'return', RETURN2_REPORTS, 'bm391', PARTS),
  bm2991,
  ...popups('bm2991', 'buy', PURCHASE2_REPORTS, 'bm295', PARTS),
  ...popups('bm2991', 'return', RETURN2_REPORTS, 'bm395', PARTS),
  bm2992,
  'bm2992/sub': bm2992Sub,
  bm2994: byDate('bm2994', PURCHASE_REPORTS.bm256, RETURN_REPORTS.bm356),
  ...popups('bm2994', 'buy', PURCHASE_REPORTS, 'bm256', ['slips', 'lines']),
  ...popups('bm2994', 'return', RETURN_REPORTS, 'bm356', ['slips', 'lines']),
  bm2995: byDate('bm2995', PURCHASE_REPORTS.bm257, RETURN_REPORTS.bm357),
  'bm2995/days': byDate('bm2995', PURCHASE_REPORTS['bm257/days'], RETURN_REPORTS['bm357/days']),
  bm2993,
  ...popups('bm2993', 'buy', PURCHASE_REPORTS, 'bm254', ['lines']),
  ...popups('bm2993', 'return', RETURN_REPORTS, 'bm354', ['lines']),
};
