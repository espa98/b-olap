// 적재 대상(FR-ETL-01). 저장소를 읽는 화면의 테이블만 있다. 화면을 늘릴 때 계획서 6.2를 따라 더한다.
// 컬럼 타입은 추정이며 개발DB를 받으면 실제 정의와 맞춘다.

export type ColumnType = 'text' | 'int' | 'money' | 'rate';

export interface TableConfig {
  name: string;
  columns: Record<string, ColumnType>;
  /**
   * full    매일 전체 다시 받기 (기준정보, 판매 현재 자료)
   * monthly 최근 3개월만 다시 받고, 오래된 월은 주간 비교
   * archive 이전 자료: 한 번 받고, 매일 행 수·최대 일자로 이관을 감지. 합계는 주간 작업에서 비교
   */
  mode: 'full' | 'monthly' | 'archive';
  /** 거래 테이블의 'yyyymmdd' 일자 컬럼. 적재 기준일 이후 자료는 받지 않는다 */
  dateColumn?: string;
  branchColumn?: string;
  /** 검증에서 합계를 비교할 컬럼 */
  sums?: string[];
  /** 원천에서 테이블 대신 읽는 하위 쿼리. 상세 테이블에 일자 컬럼이 없어 전표에서 가져올 때 */
  sourceSql?: string;
}

const saleDetail = {
  columns: {
    branchcode: 'text', sale_date: 'text', goodscode: 'text', bizcode: 'text', ea: 'int', price: 'money',
    dc_price: 'money', buy_rate: 'rate', sale_money: 'money', salediv_flag: 'text', buydiv_flag: 'text',
    vat_flag: 'text', pos_no: 'text', salecode: 'text',
  } as Record<string, ColumnType>,
  dateColumn: 'sale_date',
  branchColumn: 'branchcode',
  sums: ['ea', 'price', 'dc_price', 'sale_money'],
};

/** 전표의 결제 금액. 영업분석(결재방법별)이 읽는다 */
const PAYMENT_COLUMNS = ['dc_money', 'return_money', ...['cash', 'card', 'easypay', 'coupon', 'exchange', 'mileage', 'coupon1', 'coupon2']
  .flatMap((c) => [`${c}_money`, `${c}_repay`])];
const saleSlip = {
  columns: {
    branchcode: 'text', pos_no: 'text', salecode: 'text', sale_date: 'text', sale_time: 'text', cancel_flag: 'text',
    ...Object.fromEntries(PAYMENT_COLUMNS.map((c) => [c, 'money'])),
  } as Record<string, ColumnType>,
  dateColumn: 'sale_date',
  branchColumn: 'branchcode',
  sums: ['dc_money', 'cash_money', 'card_money'],
};

export const TABLES: TableConfig[] = [
  { name: 'branch', mode: 'full', columns: { branchcode: 'text', name: 'text', nickname: 'text', display_flag: 'text', biz_kind: 'text' } },
  { name: 'branch_kind', mode: 'full', columns: { kind: 'text', kindname: 'text' } },
  { name: 'biz', mode: 'full', columns: { bizcode: 'text', name: 'text', biz_style: 'text', biz_kind: 'text' } },
  { name: 'pub', mode: 'full', columns: { pubcode: 'text', name: 'text' } },
  {
    name: 'goods', mode: 'full',
    columns: {
      goodscode: 'text', barcode: 'text', name: 'text', pubcode: 'text', writer: 'text', price: 'money', book_or_not: 'text',
      oncate1_code: 'text', oncate2_code: 'text',
    },
  },
  { name: 'salede', mode: 'full', ...saleDetail },
  { name: 'tsalede', mode: 'archive', ...saleDetail },
  { name: 'sale', mode: 'full', ...saleSlip },
  { name: 'tsale', mode: 'archive', ...saleSlip },
  // 매입(2단계). 상세에는 일자가 없어 전표의 매입일자를 함께 받는다
  {
    name: 'buy', mode: 'monthly', dateColumn: 'reg_date', branchColumn: 'branchcode',
    sums: ['commit_tea', 'commit_tmoney', 'sellout_tea', 'sellout_tmoney', 'cashbuy_tea', 'cashbuy_tmoney'],
    columns: {
      branchcode: 'text', buy_no: 'text', reg_date: 'text', chit_date: 'text', bizcode: 'text', commit_tea: 'int', commit_tmoney: 'money',
      sellout_tea: 'int', sellout_tmoney: 'money', cashbuy_tea: 'int', cashbuy_tmoney: 'money',
    },
  },
  {
    name: 'buyde', mode: 'monthly', dateColumn: 'reg_date', branchColumn: 'branchcode', sums: ['buy_ea', 'buy_money', 'buy_tax'],
    sourceSql: '(select d.*, h.reg_date from buyde d join buy h on h.branchcode = d.branchcode and h.buy_no = d.buy_no) buyde',
    columns: {
      branchcode: 'text', buy_no: 'text', reg_date: 'text', goods_index: 'int', goodscode: 'text', goods_price: 'money', buy_rate: 'rate',
      buy_cost: 'money', buy_ea: 'int', buy_money: 'money', buydiv_flag: 'text', buy_tax: 'money',
    },
  },
  // 반품: 화면은 확정분만 확정일자로 읽는다. 늦게 확정된 전표도 최근 월에 들어오도록 확정일자로 나눈다
  {
    name: 'return', mode: 'monthly', dateColumn: 'decision_date', branchColumn: 'branchcode',
    sums: ['commit_ea', 'commit_tmoney', 'sellout_ea', 'sellout_tmoney', 'cashbuy_ea', 'cashbuy_tmoney'],
    sourceSql: "(select * from return where decision_flag = '1') return",
    columns: {
      branchcode: 'text', return_no: 'text', reg_date: 'text', decision_date: 'text', decision_flag: 'text', bizcode: 'text',
      commit_ea: 'int', commit_tmoney: 'money', sellout_ea: 'int', sellout_tmoney: 'money', cashbuy_ea: 'int', cashbuy_tmoney: 'money',
    },
  },
  {
    name: 'returnde', mode: 'monthly', dateColumn: 'decision_date', branchColumn: 'branchcode', sums: ['return_ea', 'return_price'],
    sourceSql: "(select d.*, h.decision_date from returnde d join return h on h.branchcode = d.branchcode and h.return_no = d.return_no where h.decision_flag = '1') returnde",
    columns: {
      branchcode: 'text', return_no: 'text', decision_date: 'text', goods_index: 'int', goodscode: 'text', buydiv_flag: 'text',
      buy_rate: 'rate', price: 'money', return_cost: 'money', return_ea: 'int', return_price: 'money',
    },
  },
  // 재고추이: 건수가 적어 매일 전부 받는다
  {
    name: 'intrade', mode: 'full',
    columns: { intra_no: 'text', f_branchcode: 'text', t_branchcode: 'text', putout_date: 'text', putin_date: 'text', flow_flag: 'text' },
  },
  { name: 'intradede', mode: 'full', sums: ['intra_ea', 'buy_money'], columns: { intra_no: 'text', goodscode: 'text', bizcode: 'text', intra_ea: 'int', buy_money: 'money' } },
  { name: 'gift', mode: 'full', sums: ['ea', 'gift_money'], columns: { branchcode: 'text', gift_no: 'text', goodscode: 'text', bizcode: 'text', ea: 'int', gift_money: 'money' } },
  {
    name: 'stock_decision', mode: 'full', sums: ['differ_ea'],
    columns: { branchcode: 'text', deci_date: 'text', goodscode: 'text', bizcode: 'text', buy_rate: 'rate', price: 'money', differ_ea: 'int' },
  },
  // 특판: 건수가 적어 매일 전부 받는다
  {
    name: 'delivery', mode: 'full', dateColumn: 'complete_date', branchColumn: 'branchcode',
    columns: { branchcode: 'text', deli_no: 'text', bizcode: 'text', state_flag: 'text', complete_date: 'text' },
  },
  {
    name: 'deliveryde', mode: 'full', sums: ['deli_ea', 'price', 'offercost'],
    columns: {
      branchcode: 'text', deli_no: 'text', deli_index: 'int', goodscode: 'text', price: 'money', offercost: 'money', deli_ea: 'int',
      bizcode: 'text', buyrate: 'rate', buydiv_flag: 'text', vat_flag: 'text',
    },
  },
];

/** 현재 ∪ 이전 자료 뷰 (FR-ETL-05) */
export const VIEWS: { name: string; tables: [string, string] }[] = [{ name: 'salede_all', tables: ['salede', 'tsalede'] }];
