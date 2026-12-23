// 시범 화면 3개의 조회. SQL은 Specs의 추출 결과를 바탕으로 표준 SQL로 다듬은 것.
import { z } from 'zod';
import { ALL_BRANCHES, BM653_BRANCHES, ratio, type Row, type ScreenId } from '../shared/screens.ts';
import { HttpError, requireBranch, type User } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';

export const MAX_DAYS = 366; // (제안) 화면별 조회 기간 상한

const date = z.string().regex(/^\d{8}$/, '날짜 형식은 yyyymmdd').refine((s) => !Number.isNaN(toTime(s)), '없는 날짜입니다');
function toTime(s: string) {
  const d = new Date(Date.UTC(+s.slice(0, 4), +s.slice(4, 6) - 1, +s.slice(6, 8)));
  return d.getUTCMonth() === +s.slice(4, 6) - 1 ? d.getTime() : NaN;
}
const code = z.string().regex(/^\w{1,20}$/);
const text = z.string().max(50).default('');

function period<T extends z.ZodRawShape>(shape: T) {
  return z.object({ from: date, to: date, ...shape }).superRefine((v, ctx) => {
    const { from, to } = v as unknown as { from: string; to: string };
    if (from > to) ctx.addIssue({ code: 'custom', message: '판매일자를 확인하세요' });
    else if ((toTime(to) - toTime(from)) / 86_400_000 >= MAX_DAYS) {
      ctx.addIssue({ code: 'custom', message: `이 화면은 최대 ${MAX_DAYS}일까지 조회할 수 있습니다` });
    }
  });
}

const SALES = '(select * from salede union all select * from tsalede)';

/** 매입처 → 출판사/도서 집계 (uBM151, uBM652). trunc 여부는 원본 쿼리를 따른다 */
const salesByGoods = (where: string, trunc: boolean, extraColumns = '') => `
  select ${extraColumns} goodscode, sum(ea) as sale_ea, sum(ea * price) as sale_price,
         sum((ea * price) - (ea * dc_price)) as sale_discount, sum(ea * dc_price) as sale_cost,
         sum(${trunc ? 'trunc(ea * price * buy_rate * 0.01)' : 'ea * price * buy_rate * 0.01'}) as sale_buy
  from ${SALES} t
  where ${where} and sale_date between :fromDate and :toDate and salediv_flag in ('1', '2')
  group by ${extraColumns} goodscode`;

const SUMS = `sum(s.sale_ea) as sale_ea, sum(s.sale_price) as sale_price, sum(s.sale_discount) as sale_discount,
  sum(s.sale_cost) as sale_cost, sum(s.sale_buy) as sale_buy`;

const pubReport = (where: string, trunc = false) => `
  select g.pubcode, p.name as pubname, ${SUMS}
  from goods g, pub p, (${salesByGoods(where, trunc)}) s
  where g.pubcode = p.pubcode and s.goodscode = g.goodscode
  group by p.name, g.pubcode
  order by pubname, g.pubcode`;

const goodsReport = (where: string, trunc: boolean, pubFilter = '') => `
  select g.name as goodsname, p.name as pubname, g.writer, g.price, ${SUMS}
  from goods g, pub p, (${salesByGoods(where, trunc)}) s
  where g.pubcode = p.pubcode and s.goodscode = g.goodscode ${pubFilter}
  group by p.name, g.name, g.writer, g.price
  order by goodsname, pubname, writer`;

const BRANCH_BIZ = 'branchcode = :branchCode and bizcode = :bizCode';

export interface Report {
  screen: ScreenId;
  params: z.ZodType;
  run(source: DataSource, user: User, params: any): Promise<Row[]>;
}

const define = <S extends z.ZodType>(screen: ScreenId, params: S, run: (source: DataSource, user: User, p: z.infer<S>) => Promise<Row[]>): Report => ({
  screen, params, run,
});

const base = (p: { from: string; to: string }): Params => ({ fromDate: p.from, toDate: p.to });

export const REPORTS: Record<string, Report> = {
  // ── uBM659 상품별 판매현황 ──
  'bm659': define('bm659', period({ branch: code, bizName: text, bizCode: code.optional(), kind: code }), async (source, user, p) => {
    requireBranch(user, p.branch);
    return source.query(
      `select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, g.pubcode, b.name as bizname,
              s.bizcode, s.dc_price, s.buy_rate, sum(s.ea) as sale_ea, sum(s.sale_money) as sale_money
       from ${SALES} s, goods g, pub p, biz b
       where s.salediv_flag in ('1', '2') and s.goodscode = g.goodscode and g.pubcode = p.pubcode
         and s.bizcode = b.bizcode and s.branchcode = :branchCode and s.sale_date between :fromDate and :toDate
         and ${p.bizCode ? 's.bizcode = :bizCode' : "b.name like '%' || :bizName || '%'"} and g.book_or_not = :kind and g.book_or_not <> '1'
       group by g.goodscode, g.barcode, g.name, p.name, g.pubcode, b.name, s.bizcode, s.dc_price, s.buy_rate
       order by goodsname, pubname, bizname, s.dc_price, s.buy_rate`,
      { ...base(p), branchCode: p.branch, bizName: p.bizName, bizCode: p.bizCode ?? '', kind: p.kind },
    );
  }),

  // ── uBM151 매입처별 판매현황 ──
  'bm151': define('bm151', period({ branch: code, bizName: text, bizCode: code.optional() }), async (source, user, p) => {
    requireBranch(user, p.branch);
    const name = p.bizCode ? 'where s.bizcode = :bizCode' : p.bizName.trim() ? "where b.name like '%' || :bizName || '%'" : '';
    return source.query(
      `select coalesce(b.name, s.bizcode) as bizname, s.bizcode, sum(s.sale_ea) as sale_ea,
              sum(s.sale_price) as sale_price, sum(s.sale_discount) as sale_discount, sum(s.sale_cost) as sale_cost
       from (select bizcode, sum(ea) as sale_ea, sum(ea * price) as sale_price,
                    sum((ea * price) - (ea * dc_price)) as sale_discount, sum(ea * dc_price) as sale_cost
             from ${SALES} t
             where branchcode = :branchCode and sale_date between :fromDate and :toDate and salediv_flag in ('1', '2')
             group by bizcode) s
       left join biz b on s.bizcode = b.bizcode
       ${name}
       group by b.name, s.bizcode
       order by b.name, s.bizcode`,
      { ...base(p), branchCode: p.branch, bizName: p.bizName, bizCode: p.bizCode ?? '' },
    );
  }),
  'bm151/pubs': define('bm151', period({ branch: code, bizCode: code }), async (source, user, p) => {
    requireBranch(user, p.branch);
    return source.query(pubReport(BRANCH_BIZ), { ...base(p), branchCode: p.branch, bizCode: p.bizCode });
  }),
  'bm151/goods': define('bm151', period({ branch: code, bizCode: code, pubCode: code }), async (source, user, p) => {
    requireBranch(user, p.branch);
    return source.query(goodsReport(BRANCH_BIZ, false, 'and p.pubcode = :pubCode'), {
      ...base(p), branchCode: p.branch, bizCode: p.bizCode, pubCode: p.pubCode,
    });
  }),
  /** 엑셀용: 원본은 행마다 다시 조회한다. 여기서는 출판사·도서를 한 번에 읽는다 */
  'bm151/export': define('bm151', period({ branch: code }), async (source, user, p) => {
    requireBranch(user, p.branch);
    const sales = salesByGoods('branchcode = :branchCode', false, 'bizcode,');
    const params = { ...base(p), branchCode: p.branch };
    const pubs = await source.query(
      `select s.bizcode, g.pubcode, p.name as pubname, ${SUMS}
       from goods g, pub p, (${sales}) s
       where g.pubcode = p.pubcode and s.goodscode = g.goodscode
       group by s.bizcode, p.name, g.pubcode order by s.bizcode, pubname, g.pubcode`,
      params,
    );
    const goods = await source.query(
      `select s.bizcode, g.pubcode, g.name as goodsname, p.name as pubname, g.writer, g.price, ${SUMS}
       from goods g, pub p, (${sales}) s
       where g.pubcode = p.pubcode and s.goodscode = g.goodscode
       group by s.bizcode, g.pubcode, p.name, g.name, g.writer, g.price
       order by s.bizcode, g.pubcode, goodsname, pubname, writer`,
      params,
    );
    return [...pubs.map((r) => ({ ...r, level: 'pub' })), ...goods.map((r) => ({ ...r, level: 'goods' }))];
  }),

  // ── uBM651 매입처별 판매현황(II) ──
  'bm651': define('bm651', period({ branch: code, kind: code, bizName: text, bizCode: code.optional() }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const all = p.branch === ALL_BRANCHES;
    const rows = await source.query(
      `select b.branchcode, b.nickname as branchname, z.name as bizname, z.bizcode, ${SUMS}
       from biz z, branch b,
            (select s.branchcode, s.bizcode, sum(s.ea) as sale_ea, sum(s.ea * s.price) as sale_price,
                    sum((s.ea * s.price) - (s.ea * s.dc_price)) as sale_discount, sum(s.ea * s.dc_price) as sale_cost,
                    sum(trunc(s.ea * s.price * s.buy_rate * 0.01)) as sale_buy
             from ${SALES} s, goods g
             where s.goodscode = g.goodscode and s.sale_date between :fromDate and :toDate and s.salediv_flag in ('1', '2')
               ${all ? '' : 'and s.branchcode = :branchCode'}
               ${p.kind === '0' ? '' : 'and g.book_or_not = :kind'}
             group by s.branchcode, s.bizcode) s
       where b.branchcode = s.branchcode and z.bizcode = s.bizcode
         ${p.bizCode ? 'and z.bizcode = :bizCode' : p.bizName.trim() ? "and z.name like '%' || :bizName || '%'" : ''}
       group by b.branchcode, b.nickname, z.name, z.bizcode
       order by z.name, z.bizcode, b.branchcode`,
      { ...base(p), branchCode: p.branch, kind: p.kind, bizName: p.bizName, bizCode: p.bizCode ?? '' },
    );
    return rows.map((r) => ({
      ...r,
      rate_price: ratio(Number(r.sale_buy), Number(r.sale_price)),
      rate_cost: ratio(Number(r.sale_buy), Number(r.sale_cost)),
    }));
  }),
  // uBM652 상세 팝업: 출판사별(trunc 없음) / 도서별(trunc 있음) — 원본과 같음
  'bm651/pubs': define('bm651', period({ branch: code, bizCode: code }), async (source, user, p) => {
    requireBranch(user, p.branch);
    return source.query(pubReport(BRANCH_BIZ), { ...base(p), branchCode: p.branch, bizCode: p.bizCode });
  }),
  'bm651/goods': define('bm651', period({ branch: code, bizCode: code }), async (source, user, p) => {
    requireBranch(user, p.branch);
    return source.query(goodsReport(BRANCH_BIZ, true), { ...base(p), branchCode: p.branch, bizCode: p.bizCode });
  }),
  // uBM653 상세 팝업: 지점이 열. 세로 결과를 조회해 여기서 펼친다(FR-GRD-13).
  // 원본은 지점 권한을 보지 않지만, 웹은 허용 지점만 포함한다(PRD FR-BR-03).
  'bm651/by-branch': define('bm651', period({ bizCode: code }), async (source, user, p) => {
    const allowed = bm653Branches(user);
    if (!allowed.length) throw new HttpError(403, '조회할 수 있는 지점이 없습니다');
    const long = await source.query(
      `select g.barcode, g.name as goodsname, p.name as pubname, g.writer, g.price, s.goodscode, s.buydiv_flag,
              case when s.buydiv_flag = '1' then '위탁' else '현매' end as buydiv_text, s.buy_rate, s.dc_price,
              s.branchcode, s.ea
       from goods g, pub p,
            (select branchcode, goodscode, buydiv_flag, buy_rate, dc_price, sum(ea) as ea
             from ${SALES} t
             where sale_date between :fromDate and :toDate and salediv_flag in ('1', '2') and bizcode = :bizCode
             group by branchcode, goodscode, buydiv_flag, buy_rate, dc_price) s
       where g.goodscode = s.goodscode and g.pubcode = p.pubcode
       order by goodsname, pubname, g.writer, g.price, s.buydiv_flag, s.buy_rate, s.goodscode, s.dc_price`,
      { ...base(p), bizCode: p.bizCode },
    );
    return pivotByBranch(long, allowed, ['goodscode', 'buydiv_flag', 'buy_rate', 'dc_price']);
  }),
};

export const bm653Branches = (user: User) =>
  BM653_BRANCHES.filter((c) => user.level === 'N' || user.branches.some((b) => b.code === c));

/** 지점 피벗: 행 키가 같은 세로 행을 모아 `b<지점코드>` 열로 펼친다. 허용 지점 자료가 없는 행은 뺀다 */
export function pivotByBranch(long: Row[], branches: string[], keys: string[]): Row[] {
  const out = new Map<string, Row>();
  for (const { branchcode, ea, ...rest } of long) {
    if (!branches.includes(String(branchcode))) continue;
    const key = JSON.stringify(keys.map((k) => rest[k]));
    let row = out.get(key);
    if (!row) {
      row = { ...rest, ...Object.fromEntries(branches.map((b) => [`b${b}`, 0])) };
      out.set(key, row);
    }
    row[`b${branchcode}`] = Number(row[`b${branchcode}`]) + Number(ea);
  }
  return [...out.values()];
}
