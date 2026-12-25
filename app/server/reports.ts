// 시범 화면 3개의 조회. SQL은 Specs의 추출 결과를 바탕으로 표준 SQL로 다듬은 것.
import { ALL_BRANCHES, ratio, type Row, type ScreenId } from '../shared/screens.ts';
import { requireBranch } from './auth.ts';
import { base, branchCond, code, define, period, pivotBranches, pivotByBranch, pubCode, text, type Report } from './report-kit.ts';
import { ANALYSIS_REPORTS } from './reports-analysis.ts';
import { BRANCH_REPORTS } from './reports-branch.ts';
import { TREND_REPORTS } from './reports-trend.ts';
import { CATEGORY_REPORTS } from './reports-category.ts';
import { goodsDetailReports } from './reports-goods.ts';
import { BASIC_REPORTS } from './reports-basic.ts';
import { BEST_REPORTS } from './reports-best.ts';
import { ORDER_REPORTS } from './reports-order.ts';
import { LOGIS_REPORTS } from './reports-logis.ts';
import { LOGIS2_REPORTS } from './reports-logis2.ts';
import { MEMBER_REPORTS } from './reports-member.ts';
import { PURCHASE_REPORTS } from './reports-purchase.ts';
import { PURCHASE2_REPORTS } from './reports-purchase2.ts';
import { RETURN_REPORTS } from './reports-return.ts';
import { RETURN2_REPORTS } from './reports-return2.ts';
import { RETURN3_REPORTS } from './reports-return3.ts';
import { STOCK_REPORTS } from './reports-stock.ts';
import { STOCK2_REPORTS } from './reports-stock2.ts';
import { STOCKFLOW_REPORTS } from './reports-stockflow.ts';
import { DEPOSIT_REPORTS } from './reports-deposit.ts';
import { SPECIAL_REPORTS } from './reports-special.ts';
import { SPECIAL2_REPORTS } from './reports-special2.ts';
import { SPECIAL3_REPORTS } from './reports-special3.ts';
import { PAY_REPORTS } from './reports-pay.ts';
import { PAY2_REPORTS } from './reports-pay2.ts';
import { LEDGER_REPORTS } from './reports-ledger.ts';
import { BALANCE_REPORTS } from './reports-balance.ts';
import { ADJUST_REPORTS } from './reports-adjust.ts';
import { INOUT_REPORTS } from './reports-inout.ts';
import { POS_REPORTS } from './reports-pos.ts';

export { MAX_DAYS, pivotByBranch, type Report } from './report-kit.ts';

const SALES = '(select * from salede union all select * from tsalede)';

/** 매입처 → 출판사/도서 집계 (uBM151, uBM652). 매입가액은 행마다 소수점을 버리고 합산한다(담당자 확인 2026-12-23) */
const salesByGoods = (where: string, extraColumns = '') => `
  select ${extraColumns} goodscode, sum(ea) as sale_ea, sum(ea * price) as sale_price,
         sum((ea * price) - (ea * dc_price)) as sale_discount, sum(ea * dc_price) as sale_cost,
         sum(trunc(ea * price * buy_rate * 0.01)) as sale_buy
  from ${SALES} t
  where ${where} and sale_date between :fromDate and :toDate and salediv_flag in ('1', '2')
  group by ${extraColumns} goodscode`;

const SUMS = `sum(s.sale_ea) as sale_ea, sum(s.sale_price) as sale_price, sum(s.sale_discount) as sale_discount,
  sum(s.sale_cost) as sale_cost, sum(s.sale_buy) as sale_buy`;

/** 상품·출판사 정보가 없는 판매도 빼지 않는다: 목록과 상세 합계가 항상 같아야 함(담당자 확인 2026-12-23) */
const NO_PUB = '(미등록)';
const NO_PUBCODE = '-';
const joins = (sales: string) =>
  `(${sales}) s left join goods g on g.goodscode = s.goodscode left join pub p on p.pubcode = g.pubcode`;
const PUBNAME = `coalesce(p.name, '${NO_PUB}')`;
const PUBCODE = `coalesce(g.pubcode, '${NO_PUBCODE}')`;
const GOODSNAME = 'coalesce(g.name, s.goodscode)';

const pubReport = (where: string) => `
  select ${PUBCODE} as pubcode, ${PUBNAME} as pubname, ${SUMS}
  from ${joins(salesByGoods(where))}
  group by ${PUBNAME}, ${PUBCODE}
  order by pubname, pubcode`;

const goodsReport = (where: string, pubFilter = '') => `
  select ${GOODSNAME} as goodsname, ${PUBNAME} as pubname, g.writer, g.price, ${SUMS}
  from ${joins(salesByGoods(where))}
  ${pubFilter ? `where ${PUBCODE} = :pubCode` : ''}
  group by ${PUBNAME}, ${GOODSNAME}, g.writer, g.price
  order by goodsname, pubname, writer`;

const branchBiz = (branch: string) => `${branchCond(branch)}bizcode = :bizCode`;
/** 지점만 거르는 조건(전 지점이면 조건 없음) */
const branchOnly = (branch: string) => (branch === ALL_BRANCHES ? '1 = 1' : 'branchcode = :branchCode');
/** 원가(%) 두 열(정가·판매가 대비) */
const withRates = (r: Row): Row => ({
  ...r,
  rate_price: ratio(Number(r.sale_buy), Number(r.sale_price)),
  rate_cost: ratio(Number(r.sale_buy), Number(r.sale_cost)),
});
/** 이름이 비어 있는 매입처는 매입처코드로 대신한다(담당자 확인 2026-12-23) */
const bizName = (name: string, code: string) => `coalesce(nullif(${name}, ''), ${code})`;

export const REPORTS: Record<string, Report> = {
  ...POS_REPORTS,
  ...BASIC_REPORTS,
  ...BEST_REPORTS,
  ...ORDER_REPORTS,
  ...LOGIS_REPORTS,
  ...LOGIS2_REPORTS,
  ...PURCHASE_REPORTS,
  ...PURCHASE2_REPORTS,
  ...RETURN_REPORTS,
  ...RETURN2_REPORTS,
  ...RETURN3_REPORTS, ...goodsDetailReports('bm359'),
  ...STOCK2_REPORTS,
  ...DEPOSIT_REPORTS,
  ...SPECIAL_REPORTS,
  ...SPECIAL2_REPORTS,
  ...SPECIAL3_REPORTS,
  ...PAY_REPORTS,
  ...PAY2_REPORTS,
  ...LEDGER_REPORTS,
  ...BALANCE_REPORTS,
  ...ADJUST_REPORTS,
  ...INOUT_REPORTS,
  ...STOCKFLOW_REPORTS, ...goodsDetailReports('bm971'),
  ...STOCK_REPORTS, ...goodsDetailReports('bm951'), ...goodsDetailReports('bm952'), ...goodsDetailReports('bm953'), ...goodsDetailReports('bm957'),
  ...BRANCH_REPORTS, ...ANALYSIS_REPORTS, ...TREND_REPORTS, ...CATEGORY_REPORTS, ...goodsDetailReports('bm154'), ...goodsDetailReports('bm584'), ...MEMBER_REPORTS,
  // ── uBM659 상품별 판매현황 ──
  'bm659': define('bm659', period({ branch: code, bizName: text, bizCode: code.optional(), kind: code }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const name = bizName('b.name', 's.bizcode');
    return source.query(
      `select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, g.pubcode, ${name} as bizname,
              s.bizcode, s.dc_price, s.buy_rate, sum(s.ea) as sale_ea, sum(s.sale_money) as sale_money
       from ${SALES} s
       join goods g on s.goodscode = g.goodscode
       join pub p on g.pubcode = p.pubcode
       left join biz b on s.bizcode = b.bizcode
       where s.salediv_flag in ('1', '2') and ${branchCond(p.branch, 's.branchcode')}s.sale_date between :fromDate and :toDate
         and ${p.bizCode ? 's.bizcode = :bizCode' : `${name} like '%' || :bizName || '%'`}
         ${p.kind === '0' ? '' : 'and g.book_or_not = :kind'} and g.book_or_not <> '1'
       group by g.goodscode, g.barcode, g.name, p.name, g.pubcode, ${name}, s.bizcode, s.dc_price, s.buy_rate
       order by goodsname, pubname, bizname, s.dc_price, s.buy_rate`,
      { ...base(p), branchCode: p.branch, bizName: p.bizName, bizCode: p.bizCode ?? '', kind: p.kind },
    );
  }),

  // ── uBM151 매입처별 판매현황 ──
  'bm151': define('bm151', period({ branch: code, bizName: text, bizCode: code.optional() }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const shown = bizName('b.name', 's.bizcode');
    const name = p.bizCode ? 'where s.bizcode = :bizCode' : p.bizName.trim() ? `where ${shown} like '%' || :bizName || '%'` : '';
    return source.query(
      `select ${shown} as bizname, s.bizcode, sum(s.sale_ea) as sale_ea,
              sum(s.sale_price) as sale_price, sum(s.sale_discount) as sale_discount, sum(s.sale_cost) as sale_cost
       from (select bizcode, sum(ea) as sale_ea, sum(ea * price) as sale_price,
                    sum((ea * price) - (ea * dc_price)) as sale_discount, sum(ea * dc_price) as sale_cost
             from ${SALES} t
             where ${branchCond(p.branch)}sale_date between :fromDate and :toDate and salediv_flag in ('1', '2')
             group by bizcode) s
       left join biz b on s.bizcode = b.bizcode
       ${name}
       group by ${shown}, s.bizcode
       order by bizname, s.bizcode`,
      { ...base(p), branchCode: p.branch, bizName: p.bizName, bizCode: p.bizCode ?? '' },
    );
  }),
  'bm151/pubs': define('bm151', period({ branch: code, bizCode: code }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    return source.query(pubReport(branchBiz(p.branch)), { ...base(p), branchCode: p.branch, bizCode: p.bizCode });
  }),
  'bm151/goods': define('bm151', period({ branch: code, bizCode: code, pubCode }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    return source.query(goodsReport(branchBiz(p.branch), 'pub'), {
      ...base(p), branchCode: p.branch, bizCode: p.bizCode, pubCode: p.pubCode,
    });
  }),
  /** 엑셀용: 원본은 행마다 다시 조회한다. 여기서는 출판사·도서를 한 번에 읽는다 */
  'bm151/export': define('bm151', period({ branch: code }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const sales = salesByGoods(branchCond(p.branch).replace(/ and $/, '') || '1 = 1', 'bizcode,');
    const params = { ...base(p), branchCode: p.branch };
    const pubs = await source.query(
      `select s.bizcode, ${PUBCODE} as pubcode, ${PUBNAME} as pubname, ${SUMS}
       from ${joins(sales)}
       group by s.bizcode, ${PUBNAME}, ${PUBCODE} order by s.bizcode, pubname, pubcode`,
      params,
    );
    const goods = await source.query(
      `select s.bizcode, ${PUBCODE} as pubcode, ${GOODSNAME} as goodsname, ${PUBNAME} as pubname, g.writer, g.price, ${SUMS}
       from ${joins(sales)}
       group by s.bizcode, ${PUBCODE}, ${PUBNAME}, ${GOODSNAME}, g.writer, g.price
       order by s.bizcode, pubcode, goodsname, pubname, writer`,
      params,
    );
    return [...pubs.map((r) => ({ ...r, level: 'pub' })), ...goods.map((r) => ({ ...r, level: 'goods' }))];
  }),

  // ── uBM651 매입처별 판매현황(II) ──
  'bm651': define('bm651', period({ branch: code, kind: code, bizName: text, bizCode: code.optional() }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const all = p.branch === ALL_BRANCHES;
    const shown = bizName('z.name', 's.bizcode');
    const rows = await source.query(
      `select b.branchcode, b.nickname as branchname, ${shown} as bizname, s.bizcode, ${SUMS}
       from (select s.branchcode, s.bizcode, sum(s.ea) as sale_ea, sum(s.ea * s.price) as sale_price,
                    sum((s.ea * s.price) - (s.ea * s.dc_price)) as sale_discount, sum(s.ea * s.dc_price) as sale_cost,
                    sum(trunc(s.ea * s.price * s.buy_rate * 0.01)) as sale_buy
             from ${SALES} s left join goods g on s.goodscode = g.goodscode
             where s.sale_date between :fromDate and :toDate and s.salediv_flag in ('1', '2')
               ${all ? '' : 'and s.branchcode = :branchCode'}
               ${p.kind === '0' ? '' : 'and g.book_or_not = :kind'}
             group by s.branchcode, s.bizcode) s
       join branch b on b.branchcode = s.branchcode
       left join biz z on z.bizcode = s.bizcode
       ${p.bizCode ? 'where s.bizcode = :bizCode' : p.bizName.trim() ? `where ${shown} like '%' || :bizName || '%'` : ''}
       group by b.branchcode, b.nickname, ${shown}, s.bizcode
       order by bizname, s.bizcode, b.branchcode`,
      { ...base(p), branchCode: p.branch, kind: p.kind, bizName: p.bizName, bizCode: p.bizCode ?? '' },
    );
    return rows.map(withRates);
  }),
  // uBM652 상세 팝업: 출판사별(trunc 없음) / 도서별(trunc 있음) — 원본과 같음
  'bm651/pubs': define('bm651', period({ branch: code, bizCode: code }), async (source, user, p) => {
    requireBranch(user, p.branch);
    return source.query(pubReport(branchBiz(p.branch)), { ...base(p), branchCode: p.branch, bizCode: p.bizCode });
  }),
  'bm651/goods': define('bm651', period({ branch: code, bizCode: code }), async (source, user, p) => {
    requireBranch(user, p.branch);
    return source.query(goodsReport(branchBiz(p.branch)), { ...base(p), branchCode: p.branch, bizCode: p.bizCode });
  }),
  // uBM653 상세 팝업: 지점이 열. 세로 결과를 조회해 여기서 펼친다(FR-GRD-13).
  // 원본은 지점 권한을 보지 않지만, 웹은 허용 지점만 포함한다(PRD FR-BR-03).
  'bm651/by-branch': define('bm651', period({ bizCode: code }), async (source, user, p) => {
    const { allowed, columns } = pivotBranches(user);
    const long = await source.query(
      `select g.barcode, ${GOODSNAME} as goodsname, ${PUBNAME} as pubname, g.writer, g.price, s.goodscode, s.buydiv_flag,
              case when s.buydiv_flag = '1' then '위탁' else '현매' end as buydiv_text, s.buy_rate, s.dc_price,
              s.branchcode, s.ea
       from (select branchcode, goodscode, buydiv_flag, buy_rate, dc_price, sum(ea) as ea
             from ${SALES} t
             where sale_date between :fromDate and :toDate and salediv_flag in ('1', '2') and bizcode = :bizCode
             group by branchcode, goodscode, buydiv_flag, buy_rate, dc_price) s
       left join goods g on g.goodscode = s.goodscode left join pub p on p.pubcode = g.pubcode
       order by goodsname, pubname, g.writer, g.price, s.buydiv_flag, s.buy_rate, s.goodscode, s.dc_price`,
      { ...base(p), bizCode: p.bizCode },
    );
    return pivotByBranch(long, columns, allowed, ['goodscode', 'buydiv_flag', 'buy_rate', 'dc_price']);
  }),

  // ── uBM152 출판사별 판매현황 ──
  'bm152': define('bm152', period({ branch: code, pubName: text }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const name = p.pubName.trim() ? `where ${PUBNAME} like '%' || :pubName || '%'` : '';
    return source.query(
      `select ${PUBCODE} as pubcode, ${PUBNAME} as pubname, ${SUMS}
       from ${joins(salesByGoods(branchOnly(p.branch)))}
       ${name}
       group by ${PUBNAME}, ${PUBCODE}
       order by pubname, pubcode`,
      { ...base(p), branchCode: p.branch, pubName: p.pubName },
    );
  }),
  'bm152/goods': define('bm152', period({ branch: code, pubCode }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    return source.query(goodsReport(branchOnly(p.branch), 'pub'), { ...base(p), branchCode: p.branch, pubCode: p.pubCode });
  }),
  /** 엑셀용: 출판사별 도서를 한 번에 읽는다 */
  'bm152/export': define('bm152', period({ branch: code }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    return source.query(
      `select ${PUBCODE} as pubcode, ${GOODSNAME} as goodsname, ${PUBNAME} as pubname, g.writer, g.price, ${SUMS}
       from ${joins(salesByGoods(branchOnly(p.branch)))}
       group by ${PUBCODE}, ${PUBNAME}, ${GOODSNAME}, g.writer, g.price
       order by pubcode, goodsname, pubname, writer`,
      { ...base(p), branchCode: p.branch },
    );
  }),

  // ── uBM654 출판사별 판매현황(II) ──
  'bm654': define('bm654', period({ branch: code, pubName: text }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const name = p.pubName.trim() ? `where ${PUBNAME} like '%' || :pubName || '%'` : '';
    const rows = await source.query(
      `select b.branchcode, b.nickname as branchname, ${PUBCODE} as pubcode, ${PUBNAME} as pubname, ${SUMS}
       from (select branchcode, goodscode, sum(ea) as sale_ea, sum(ea * price) as sale_price,
                    sum((ea * price) - (ea * dc_price)) as sale_discount, sum(ea * dc_price) as sale_cost,
                    sum(trunc(ea * price * buy_rate * 0.01)) as sale_buy
             from ${SALES} t
             where ${branchOnly(p.branch)} and sale_date between :fromDate and :toDate and salediv_flag in ('1', '2')
             group by branchcode, goodscode) s
       join branch b on b.branchcode = s.branchcode
       left join goods g on g.goodscode = s.goodscode left join pub p on p.pubcode = g.pubcode
       ${name}
       group by b.branchcode, b.nickname, ${PUBNAME}, ${PUBCODE}
       order by pubname, pubcode, b.branchcode`,
      { ...base(p), branchCode: p.branch, pubName: p.pubName },
    );
    return rows.map(withRates);
  }),
  // uBM655: 한 지점·출판사의 도서별
  'bm654/goods': define('bm654', period({ branch: code, pubCode }), async (source, user, p) => {
    requireBranch(user, p.branch);
    return source.query(goodsReport('branchcode = :branchCode', 'pub'), { ...base(p), branchCode: p.branch, pubCode: p.pubCode });
  }),
  // uBM656: 지점이 열. 원본은 지점 10곳이 고정이지만 uBM653과 같이 운영 중인 지점 전체를 열로 만든다
  'bm654/by-branch': define('bm654', period({ pubCode }), async (source, user, p) => {
    const { allowed, columns } = pivotBranches(user);
    const long = await source.query(
      `select ${GOODSNAME} as goodsname, ${PUBNAME} as pubname, g.writer, s.price, s.buydiv_flag,
              case when s.buydiv_flag = '1' then '위탁' else '현매' end as buydiv_text, s.buy_rate, s.dc_price,
              s.branchcode, s.ea
       from (select branchcode, goodscode, price, buydiv_flag, buy_rate, dc_price, sum(ea) as ea
             from ${SALES} t
             where sale_date between :fromDate and :toDate and salediv_flag in ('1', '2')
             group by branchcode, goodscode, price, buydiv_flag, buy_rate, dc_price) s
       left join goods g on g.goodscode = s.goodscode left join pub p on p.pubcode = g.pubcode
       where ${PUBCODE} = :pubCode
       order by goodsname, pubname, g.writer, s.price, s.buydiv_flag, s.buy_rate, s.dc_price`,
      { ...base(p), pubCode: p.pubCode },
    );
    return pivotByBranch(long, columns, allowed, ['goodsname', 'writer', 'price', 'buydiv_flag', 'buy_rate', 'dc_price']);
  }),

  // ── uBM661 매입처별 집계현황 ── (조인은 원본대로: 매입처·상품·출판사가 모두 있는 판매)
  'bm661': define('bm661', period({ branch: code, kind: code }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const name = bizName('b.name', 's.bizcode');
    return source.query(
      `select s.bizcode, ${name} as bizname, p.pubcode, p.name as pubname, sum(s.ea) as sale_ea, sum(s.sale_money) as sale_money
       from ${SALES} s
       join goods g on g.goodscode = s.goodscode
       join pub p on p.pubcode = g.pubcode
       join biz b on b.bizcode = s.bizcode
       where s.salediv_flag in ('1', '2') and ${branchCond(p.branch, 's.branchcode')}s.sale_date between :fromDate and :toDate
         ${p.kind === '0' ? '' : 'and g.book_or_not = :kind'}
       group by ${name}, s.bizcode, p.name, p.pubcode
       order by bizname, s.bizcode, pubname, p.pubcode`,
      { ...base(p), branchCode: p.branch, kind: p.kind },
    );
  }),
  // uBM661_1: 매입처·제작사의 상품별
  'bm661/goods': define('bm661', period({ branch: code, kind: code, bizCode: code, pubCode: code }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const name = bizName('b.name', 's.bizcode');
    return source.query(
      `select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, g.pubcode, ${name} as bizname,
              s.bizcode, s.dc_price, s.buy_rate, sum(s.ea) as sale_ea, sum(s.sale_money) as sale_money
       from ${SALES} s
       join goods g on g.goodscode = s.goodscode
       join pub p on p.pubcode = g.pubcode
       join biz b on b.bizcode = s.bizcode
       where s.salediv_flag in ('1', '2') and ${branchCond(p.branch, 's.branchcode')}s.sale_date between :fromDate and :toDate
         and s.bizcode = :bizCode and g.pubcode = :pubCode
         ${p.kind === '0' ? '' : 'and g.book_or_not = :kind'}
       group by g.goodscode, g.barcode, g.name, p.name, g.pubcode, ${name}, s.bizcode, s.dc_price, s.buy_rate
       order by goodsname, pubname, bizname, s.dc_price, s.buy_rate`,
      { ...base(p), branchCode: p.branch, kind: p.kind, bizCode: p.bizCode, pubCode: p.pubCode },
    );
  }),
};
