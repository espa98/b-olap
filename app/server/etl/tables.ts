// 적재 대상(FR-ETL-01). 시범 화면이 읽는 테이블만 있다. 화면을 늘릴 때 계획서 6.2를 따라 더한다.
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
}

const saleDetail = {
  columns: {
    branchcode: 'text', sale_date: 'text', goodscode: 'text', bizcode: 'text', ea: 'int', price: 'money',
    dc_price: 'money', buy_rate: 'rate', sale_money: 'money', salediv_flag: 'text', buydiv_flag: 'text',
  } as Record<string, ColumnType>,
  dateColumn: 'sale_date',
  branchColumn: 'branchcode',
  sums: ['ea', 'price', 'dc_price', 'sale_money'],
};

export const TABLES: TableConfig[] = [
  { name: 'branch', mode: 'full', columns: { branchcode: 'text', name: 'text', nickname: 'text', display_flag: 'text' } },
  { name: 'branch_kind', mode: 'full', columns: { kind: 'text', kindname: 'text' } },
  { name: 'biz', mode: 'full', columns: { bizcode: 'text', name: 'text' } },
  { name: 'pub', mode: 'full', columns: { pubcode: 'text', name: 'text' } },
  {
    name: 'goods', mode: 'full',
    columns: { goodscode: 'text', barcode: 'text', name: 'text', pubcode: 'text', writer: 'text', price: 'money', book_or_not: 'text' },
  },
  { name: 'salede', mode: 'full', ...saleDetail },
  { name: 'tsalede', mode: 'archive', ...saleDetail },
];

/** 현재 ∪ 이전 자료 뷰 (FR-ETL-05) */
export const VIEWS: { name: string; tables: [string, string] }[] = [{ name: 'salede_all', tables: ['salede', 'tsalede'] }];
