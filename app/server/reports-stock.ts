// 재고현황 (2단계 6번 묶음: uBM951, 952, 953, 957과 팝업 952_1, 953_1, 957_1, 957_2). 현재고는 업무 DB에서 읽는다.
// 팝업의 조회 권한은 부모 화면을 따른다. 상품·출판사·매입처 정보가 없는 재고도 넣는다(목록과 상세 합계가 같아야 함)
import { z } from 'zod';
import type { Row } from '../shared/screens.ts';
import type { User } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';
import { code, define, text, type Report } from './report-kit.ts';
import { goodsFilter } from './reports-category.ts';
import { check, PUBNAME, s } from './reports-purchase.ts';
import { categoryCode, cate } from './reports-purchase2.ts';

const n = (v: unknown) => Number(v ?? 0);
const flag = z.enum(['0', '1']).default('1');
const off = z.enum(['0', '1']).default('0');
const day = z.string().regex(/^\d{8}$/).optional();

/** 도서 단위 목록에서 화면에 보내는 최대 줄 수(원본에는 없음). 합계는 전체로 계산한다 */
export const STOCK_LIMIT = 5000;

const QTY = 's.commit_ea + s.sellout_ea + s.cashbuy_ea';
/** 다섯 수량이 모두 0인 재고 줄은 뺀다(원본의 "재고 0 제외") */
const NONZERO = 'not (s.commit_ea = 0 and s.sellout_ea = 0 and s.cashbuy_ea = 0 and s.return_ea = 0 and s.deli_ea = 0)';
/** 매입처가 정해지지 않은 재고(원본이 모든 화면에서 뺌) */
const REAL_BIZ = "s.bizcode <> '00000'";
const money = (qty: string) => `trunc(g.price * (${qty}) * s.buy_rate * 0.01)`;
const bookKind = (kind: string) => (kind === '0' ? '' : 'and g.book_or_not = :kind');
const SOLD_OUT = "coalesce(g.soldout_flag, '0') <> '1'";

const withTotal = (r: Row): Row => ({ ...r, total_ea: n(r.stock_ea) + n(r.return_ea) + n(r.deli_ea) });
const PAIRS = ['commit', 'sellout', 'cashbuy'];
const byKind = (r: Row): Row => ({
  ...r,
  total_ea: PAIRS.reduce((a, k) => a + n(r[`${k}_ea`]), 0) + n(r.return_ea) + n(r.deli_ea),
  total_money: PAIRS.reduce((a, k) => a + n(r[`${k}_money`]), 0),
});
const KIND_SUMS = [
  ...PAIRS.map((k) => `sum(s.${k}_ea) as ${k}_ea`), 'sum(s.return_ea) as return_ea', 'sum(s.deli_ea) as deli_ea',
  ...PAIRS.map((k) => `sum(${money(`s.${k}_ea`)}) as ${k}_money`),
].join(', ');
const ROW_COLUMNS = [...PAIRS.map((k) => `x.${k}_ea`), 'x.return_ea', 'x.deli_ea', ...PAIRS.map((k) => `x.${k}_money`)].join(', ');

/**
 * 도서 단위 결과를 앞의 STOCK_LIMIT줄만 읽되, 줄 수와 합계는 전체로 계산한다.
 * `inner`는 goodscode, stock_ea, return_ea, deli_ea, stock_money를 내야 한다
 */
const limited = (inner: string, order: string) => `
  select * from (
    select x.*, row_number() over (order by ${order}) as seq, count(*) over () as all_rows,
           sum(x.stock_ea) over () as all_stock_ea, sum(x.return_ea) over () as all_return_ea,
           sum(x.deli_ea) over () as all_deli_ea, sum(x.stock_money) over () as all_money
    from (${inner}) x
  ) t where seq <= ${STOCK_LIMIT} order by seq`;
const bookRow = (r: Row): Row => ({ ...withTotal(r), goodscode: s(r.goodscode) });
const BOOK_ORDER = 'x.goodsname, x.pubname, x.writer, x.price desc, x.goodscode';
/** 상품 기준정보 열과 그 group by */
const BOOK = `s.goodscode, g.barcode, coalesce(g.name, trim(s.goodscode)) as goodsname, ${PUBNAME} as pubname, g.writer, g.price`;
const BOOK_GROUP = `s.goodscode, g.barcode, coalesce(g.name, trim(s.goodscode)), ${PUBNAME}, g.writer, g.price`;
const SUMS = `sum(${QTY}) as stock_ea, sum(s.return_ea) as return_ea, sum(s.deli_ea) as deli_ea, sum(${money(QTY)}) as stock_money`;
const GOODS_JOIN = 'left join goods g on g.goodscode = s.goodscode left join pub p on p.pubcode = g.pubcode';

const books = z.object({
  branch: code, stockZero: flag, noSoldout: off, pubName: text, goodsName: text, contains: flag,
  pubFrom: day, pubTo: day, cate1: code.optional(), cate2: code.optional(),
});

const bizList = z.object({ branch: code, kind: code, bizName: text, stockZero: flag });
const bizBooks = z.object({ branch: code, kind: code, bizCode: code, stockZero: flag, noSoldout: off });
const pubList = z.object({ branch: code, kind: code, pubName: text, stockZero: flag });
const pubBooks = z.object({ branch: code, kind: code, pubCode: z.union([code, z.literal('-')]), stockZero: flag, noSoldout: off });
const PUB_CODE = "coalesce(g.pubcode, '-')";

const BOOK_KIND = cate('g.book_or_not');
const KIND_TEXT: Record<string, string> = { '1': '도서', '2': '음반', '3': '문구', '4': '잡화' };
const CATE_SUMS = `sum(${QTY}) as stock_ea, sum(s.return_ea) as return_ea, sum(s.deli_ea) as deli_ea,
  sum(g.price * (${QTY}) * s.buy_rate * 0.01) as stock_money`;
/** 구성비: 그 줄의 합계 수량·금액이 전체에서 차지하는 비율 */
function withShares(rows: Row[]): Row[] {
  const out = rows.map((r) => ({ ...withTotal(r), stock_money: n(r.stock_money) }) as Row & { stock_money: number });
  const qty = out.reduce((a, r) => a + n(r.total_ea), 0);
  const amount = out.reduce((a, r) => a + r.stock_money, 0);
  return out.map((r) => ({
    ...r, ea_share: qty ? (n(r.total_ea) / qty) * 100 : 0, money_share: amount ? (r.stock_money / amount) * 100 : 0,
  }));
}
const category = z.object({ branch: code, bookKind: categoryCode, cate1: categoryCode });

/** 진열위치 표시: [구역 스탠드-단-칸]  이름 */
const location = (r: Row) => (r.section_code == null ? ''
  : `[${s(r.section_code)}${Number(r.stand_code) || s(r.stand_code)}-${Number(r.layer_no) || s(r.layer_no)}-${Number(r.layer_sort) || s(r.layer_sort)}]  ${s(r.layer_name)}`);

async function categories(source: DataSource, p: Params): Promise<Row[]> {
  const one = await source.query('select oncate1_code as cate1, oncate1_name as name from onlinecategory1 where oncate_kind = :bookKind order by oncate1_code', p);
  const two = await source.query(
    'select oncate1_code as cate1, oncate2_code as cate2, oncate2_name as name from onlinecategory2 where oncate_kind = :bookKind order by oncate1_code, oncate2_code', p);
  return [
    ...one.map((r) => ({ level: 1, cate1: s(r.cate1), cate2: '', name: s(r.name) })),
    ...two.map((r) => ({ level: 2, cate1: s(r.cate1), cate2: s(r.cate2), name: s(r.name) })),
  ];
}

const run = <S extends z.ZodType<{ branch: string }>>(screen: Parameters<typeof define>[0], params: S, sql: (p: z.infer<S>, user: User) => [string, Params], map: (r: Row) => Row) =>
  define(screen, params, async (source, user, p) => {
    check(user, p as { branch: string });
    const [text_, values] = sql(p, user);
    return (await source.query(text_, values)).map(map);
  });

export const STOCK_REPORTS: Record<string, Report> = {
  // ── uBM951 도서별 재고현황 (도서만) ──
  'bm951': run('bm951', books, (p) => {
    const params: Params = { branchCode: p.branch };
    const cond: string[] = ["g.book_or_not = '1'"];
    if (p.pubName.trim()) {
      cond.push("p.name like '%' || :pubName || '%'");
      params.pubName = p.pubName;
    }
    const name = p.goodsName.trim();
    if (name) {
      const head = p.contains === '1' ? '%' : '';
      cond.push("(replace(g.name, ' ', '') like :compact or g.name like :goodsName)");
      params.compact = `${head}${name.replaceAll(' ', '')}%`;
      params.goodsName = `${head}${name}%`;
    }
    if (p.noSoldout === '1') cond.push(SOLD_OUT);
    if (p.pubFrom && p.pubTo) {
      cond.push('g.pub_date between :pubFrom and :pubTo');
      Object.assign(params, { pubFrom: p.pubFrom, pubTo: p.pubTo });
    }
    if (p.cate1) {
      cond.push('g.oncate1_code = :cate1');
      params.cate1 = p.cate1;
      if (p.cate2) {
        cond.push('g.oncate2_code = :cate2');
        params.cate2 = p.cate2;
      }
    }
    return [limited(
      `select ${BOOK}, g.soldout_flag, ${SUMS}
       from stock s join goods g on g.goodscode = s.goodscode left join pub p on p.pubcode = g.pubcode
       where s.branchcode = :branchCode and ${REAL_BIZ} ${p.stockZero === '1' ? `and ${NONZERO}` : ''} and ${cond.join(' and ')}
       group by ${BOOK_GROUP}, g.soldout_flag`, BOOK_ORDER), params];
  }, bookRow),
  'bm951/categories': define('bm951', z.object({ bookKind: code }), async (source, _user, p) => categories(source, p)),

  // ── uBM952 매입처별 재고현황. "재고 0 제외"를 끄면 재고가 없는 매입처도 보인다(원본) ──
  'bm952': run('bm952', bizList, (p) => {
    const stock = `select s.bizcode, ${KIND_SUMS} from stock s left join goods g on g.goodscode = s.goodscode
      where s.branchcode = :branchCode and ${REAL_BIZ} ${bookKind(p.kind)}
      group by s.bizcode`;
    const name = p.bizName.trim() ? "and z.name like '%' || :bizName || '%'" : '';
    const sql = p.stockZero === '1'
      ? `select x.bizcode, coalesce(nullif(z.name, ''), x.bizcode) as bizname, ${ROW_COLUMNS}
         from (${stock}) x left join biz z on z.bizcode = x.bizcode
         where not (x.commit_ea = 0 and x.sellout_ea = 0 and x.cashbuy_ea = 0 and x.return_ea = 0 and x.deli_ea = 0) ${name}
         order by bizname, x.bizcode`
      : `select z.bizcode, coalesce(nullif(z.name, ''), z.bizcode) as bizname, ${ROW_COLUMNS}
         from biz z left join (${stock}) x on x.bizcode = z.bizcode
         where 1 = 1 ${name}
         order by bizname, z.bizcode`;
    return [sql, { branchCode: p.branch, kind: p.kind, bizName: p.bizName }];
  }, (r) => byKind({ ...r, bizcode: s(r.bizcode) })),
  // uBM952_1: 매입처의 도서별. 최종판매일·진열위치(1번)
  'bm952/books': run('bm952', bizBooks, (p) => [limited(
    `select ${BOOK}, sm.last_saledate, lb.section_code, lb.section_name, lb.stand_info, ${SUMS}
     from stock s ${GOODS_JOIN}
     left join stockmanage sm on sm.branchcode = s.branchcode and sm.goodscode = s.goodscode
     left join locate_goods lg on lg.branchcode = s.branchcode and lg.goodscode = s.goodscode
     left join locate_base lb on lb.branchcode = lg.branchcode and lb.locate_code = lg.locate1_code
     where s.branchcode = :branchCode and s.bizcode = :bizCode ${p.stockZero === '1' ? `and ${NONZERO}` : ''}
       ${bookKind(p.kind)} ${p.noSoldout === '1' ? `and ${SOLD_OUT}` : ''}
     group by ${BOOK_GROUP}, sm.last_saledate, lb.section_code, lb.section_name, lb.stand_info`, BOOK_ORDER),
    { branchCode: p.branch, bizCode: p.bizCode, kind: p.kind }], (r) => {
    const sold = s(r.last_saledate);
    return {
      ...bookRow(r), last_saledate: sold.length === 8 ? `${sold.slice(0, 4)}-${sold.slice(4, 6)}-${sold.slice(6)}` : '',
      location: [r.section_code, r.section_name, r.stand_info].map(s).filter(Boolean).join(' '),
    };
  }),

  // ── uBM953 출판사별 재고현황 ──
  'bm953': run('bm953', pubList, (p) => [
    `select ${PUB_CODE} as pubcode, ${PUBNAME} as pubname, ${KIND_SUMS}
     from stock s ${GOODS_JOIN}
     where s.branchcode = :branchCode and ${REAL_BIZ} ${p.stockZero === '1' ? `and ${NONZERO}` : ''} ${bookKind(p.kind)}
       ${p.pubName.trim() ? `and ${PUBNAME} like '%' || :pubName || '%'` : ''}
     group by ${PUB_CODE}, ${PUBNAME}
     order by pubname, pubcode`,
    { branchCode: p.branch, kind: p.kind, pubName: p.pubName }], (r) => byKind({ ...r, pubcode: s(r.pubcode) })),
  // uBM953_1: 출판사의 도서별. "재고 0 제외"를 끄면 재고가 없는 도서도 보인다.
  // 원본은 켜도 모든 도서가 보였고, 매입처 '00000' 재고를 더해 목록과 합계가 달랐다
  'bm953/books': run('bm953', pubBooks, (p) => {
    const stock = `select s.goodscode, s.buy_rate, sum(${QTY}) as ea, sum(s.return_ea) as return_ea, sum(s.deli_ea) as deli_ea
      from stock s join goods g2 on g2.goodscode = s.goodscode
      where s.branchcode = :branchCode and ${REAL_BIZ} and coalesce(g2.pubcode, '-') = :pubCode ${p.stockZero === '1' ? `and ${NONZERO}` : ''}
      group by s.goodscode, s.buy_rate`;
    return [limited(
      `select g.goodscode, g.barcode, g.name as goodsname, ${PUBNAME} as pubname, g.writer, g.price, g.soldout_flag,
              coalesce(sum(s.ea), 0) as stock_ea, coalesce(sum(s.return_ea), 0) as return_ea, coalesce(sum(s.deli_ea), 0) as deli_ea,
              coalesce(sum(${money('s.ea')}), 0) as stock_money
       from goods g left join pub p on p.pubcode = g.pubcode ${p.stockZero === '1' ? '' : 'left'} join (${stock}) s on s.goodscode = g.goodscode
       where ${PUB_CODE} = :pubCode ${bookKind(p.kind)} ${p.noSoldout === '1' ? `and ${SOLD_OUT}` : ''}
       group by g.goodscode, g.barcode, g.name, ${PUBNAME}, g.writer, g.price, g.soldout_flag`, BOOK_ORDER),
      { branchCode: p.branch, pubCode: p.pubCode, kind: p.kind }];
  }, bookRow),

  // ── uBM957 분류별 재고현황 ──
  'bm957': define('bm957', z.object({ branch: code, kind: code, stockZero: flag }), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select x.book_kind, x.cate1, coalesce(o.oncate1_name, '미분류') as name, x.stock_money, x.stock_ea, x.return_ea, x.deli_ea
       from (select ${BOOK_KIND} as book_kind, ${cate('g.oncate1_code')} as cate1, ${CATE_SUMS}
             from stock s join goods g on g.goodscode = s.goodscode
             where s.branchcode = :branchCode and ${REAL_BIZ} ${bookKind(p.kind)} ${p.stockZero === '1' ? `and ${NONZERO}` : ''}
             group by ${BOOK_KIND}, ${cate('g.oncate1_code')}) x
       left join onlinecategory1 o on o.oncate_kind = x.book_kind and o.oncate1_code = x.cate1
       order by x.book_kind, x.cate1`,
      { branchCode: p.branch, kind: p.kind },
    );
    return withShares(rows.map((r) => ({ ...r, book_kind: s(r.book_kind), cate1: s(r.cate1), kind_text: KIND_TEXT[s(r.book_kind)] ?? '' })));
  }),
  // uBM957_1: 고른 대분류의 중분류
  'bm957/sub': define('bm957', category, async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select x.cate2, coalesce(o.oncate2_name, '미분류') as name, x.stock_money, x.stock_ea, x.return_ea, x.deli_ea
       from (select ${cate('g.oncate2_code')} as cate2, ${CATE_SUMS}
             from stock s join goods g on g.goodscode = s.goodscode
             where s.branchcode = :branchCode and ${REAL_BIZ} and ${BOOK_KIND} = :bookKind and ${cate('g.oncate1_code')} = :cate1
             group by ${cate('g.oncate2_code')}) x
       left join onlinecategory2 o on o.oncate_kind = :bookKind and o.oncate1_code = :cate1 and o.oncate2_code = x.cate2
       order by x.cate2`,
      { branchCode: p.branch, bookKind: p.bookKind, cate1: p.cate1 },
    );
    return withShares(rows.map((r) => ({ ...r, cate2: s(r.cate2) })));
  }),
  // uBM957_2: 고른 대분류의 도서
  'bm957/books': run('bm957', category, (p) => [limited(
    `select ${BOOK}, coalesce(o2.oncate2_name, '미분류') as oncate2_name, lb.section_code, lb.stand_code, lb.layer_no, lb.layer_sort, lb.layer_name,
            ${SUMS}
     from stock s join goods g on g.goodscode = s.goodscode left join pub p on p.pubcode = g.pubcode
     left join onlinecategory2 o2 on o2.oncate_kind = g.book_or_not and o2.oncate1_code = g.oncate1_code and o2.oncate2_code = g.oncate2_code
     left join locate_goods lg on lg.branchcode = s.branchcode and lg.goodscode = s.goodscode
     left join locate_base lb on lb.branchcode = lg.branchcode and lb.locate_code = lg.locate1_code
     where s.branchcode = :branchCode and ${REAL_BIZ} and ${BOOK_KIND} = :bookKind and ${cate('g.oncate1_code')} = :cate1
     group by ${BOOK_GROUP}, coalesce(o2.oncate2_name, '미분류'), lb.section_code, lb.stand_code, lb.layer_no, lb.layer_sort, lb.layer_name`,
    'x.oncate2_name, x.goodsname, x.goodscode'),
    { branchCode: p.branch, bookKind: p.bookKind, cate1: p.cate1 }], (r) => ({ ...bookRow(r), location: location(r) })),
};
