// 화면 정의: 열 구성은 Specs의 추출 결과(원본 DFM/PAS)를 옮긴 것

export type Row = Record<string, string | number | null>;

export type ColumnType = 'rowno' | 'text' | 'code' | 'qty' | 'money' | 'percent';

export interface Column {
  field: string;
  header: string;
  group?: string; // 2단 머리글의 윗단
  type: ColumnType;
  width: number;
  /** 합계 행: 더하기(sum) 또는 합계 값에서 다시 계산 */
  total?: 'sum' | ((totals: Row) => number);
}

/** 원가(%) 표시: 0이면 "0"(원본과 같음, 담당자 확인 2026-12-23), 아니면 소수 둘째 자리까지 */
export const formatPercent = (value: unknown): string => (Number(value) === 0 ? '0' : Number(value).toFixed(2));

/** uBM651 원가(%): 분자나 분모가 0이면 0 */
export const ratio = (num: number, den: number): number => (num === 0 || den === 0 ? 0 : (num / den) * 100);

const rowno: Column = { field: 'no', header: 'No', type: 'rowno', width: 56 };
const c = (field: string, header: string, type: ColumnType, width: number, extra: Partial<Column> = {}): Column => ({
  field, header, type, width, ...extra,
});
const sum = { total: 'sum' } as const;

const saleAmounts = (qtyField = 'sale_ea'): Column[] => [
  c(qtyField, '수량', 'qty', 80, { group: '판매내역', ...sum }),
  c('sale_price', '금액', 'money', 110, { group: '판매내역', ...sum }),
  c('sale_discount', '할인금액', 'money', 100, sum),
  c('sale_cost', '실판매액', 'money', 110, sum),
];
const buyAmount = c('sale_buy', '매입가액', 'money', 110, sum);
const goodsColumns: Column[] = [c('writer', '저자명', 'text', 110), c('price', '정가', 'money', 80)];

export const COLUMNS = {
  bm659: [
    rowno,
    c('barcode', '바코드', 'code', 130),
    c('goodsname', '상품명', 'text', 240),
    c('bizname', '매입처명', 'text', 150),
    c('pubname', '제작사명', 'text', 130),
    c('dc_price', '판매가', 'money', 90),
    c('buy_rate', '(%)', 'code', 60),
    c('sale_ea', '판매수량', 'qty', 90, sum),
    c('sale_money', '판매금액', 'money', 120, sum),
  ],
  bm151Main: [rowno, c('bizname', '매입처명', 'text', 150), ...saleAmounts()],
  bm151Pub: [rowno, c('pubname', '출판사명', 'text', 150), ...saleAmounts(), buyAmount],
  bm151Goods: [
    rowno,
    c('goodsname', '도서명', 'text', 220),
    c('pubname', '출판사명', 'text', 130),
    ...goodsColumns,
    ...saleAmounts(),
    buyAmount,
  ],
  bm651: [
    rowno,
    c('branchname', '지점명', 'text', 90),
    c('bizname', '매입처명', 'text', 160),
    c('bizcode', '매입처코드', 'code', 100),
    ...saleAmounts(),
    buyAmount,
    c('rate_price', '정가', 'percent', 80, { group: '원가(%)', total: (t) => ratio(Number(t.sale_buy), Number(t.sale_price)) }),
    c('rate_cost', '판매가', 'percent', 80, { group: '원가(%)', total: (t) => ratio(Number(t.sale_buy), Number(t.sale_cost)) }),
  ],
  bm652Pub: [rowno, c('pubname', '출판사명', 'text', 150), c('pubcode', '출판사코드', 'code', 100), ...saleAmounts(), buyAmount],
  bm152Main: [rowno, c('pubname', '출판사명', 'text', 170), ...saleAmounts()],
  bm654: [
    rowno,
    c('branchname', '지점명', 'text', 90),
    c('pubname', '출판사명', 'text', 160),
    c('pubcode', '출판사코드', 'code', 100),
    ...saleAmounts(),
    buyAmount,
    c('rate_price', '정가', 'percent', 80, { group: '원가(%)', total: (t) => ratio(Number(t.sale_buy), Number(t.sale_price)) }),
    c('rate_cost', '판매가', 'percent', 80, { group: '원가(%)', total: (t) => ratio(Number(t.sale_buy), Number(t.sale_cost)) }),
  ],
  bm661: [
    rowno,
    c('bizcode', '매입처코드', 'code', 100),
    c('bizname', '매입처명', 'text', 180),
    c('pubcode', '제작사코드', 'code', 100),
    c('pubname', '제작사명', 'text', 180),
    c('sale_ea', '판매수량', 'qty', 90, sum),
    c('sale_money', '판매금액', 'money', 120, sum),
  ],
  bm652Goods: [
    rowno,
    c('pubname', '출판사명', 'text', 130),
    c('goodsname', '도서명', 'text', 220),
    ...goodsColumns,
    ...saleAmounts(),
    buyAmount,
  ],
} satisfies Record<string, Column[]>;

/** 구분 목록에서 "전체"(구분 조건 없음)를 뜻하는 항목: 이름이 전체이거나 구분 값이 0 (담당자 확인 2026-12-23) */
export const isAllKind = (k: { kind: string; name: string }) => k.kind === '0' || k.name.trim() === '전체';
/** 서버로 보내는 구분 값. 서버는 '0'이면 구분 조건을 붙이지 않는다 */
export const kindParam = (k: { kind: string; name: string }) => (isAllKind(k) ? '0' : k.kind);

/** uBM653: 지점이 열이 되는 화면. 열은 운영 중인 지점 전체이고(담당자 확인), 권한 없는 지점의 값은 가린다 */

export function bm653Columns(branches: { code: string; name: string }[]): Column[] {
  return [
    rowno,
    c('goodsname', '도서명', 'text', 220),
    c('pubname', '출판사명', 'text', 130),
    ...goodsColumns,
    c('buydiv_text', '구분', 'code', 60),
    c('buy_rate', '(%)', 'code', 60),
    c('dc_price', '판매가', 'money', 80),
    ...branches.map((b) => c(`b${b.code}`, b.name, 'qty', 70, { group: '판매현황', ...sum })),
    c('barcode', '바코드', 'code', 130),
  ];
}

/** uBM656: 출판사의 도서를 지점별 수량으로 펼친다 */
export function bm656Columns(branches: { code: string; name: string }[]): Column[] {
  return [
    rowno,
    c('goodsname', '도서명', 'text', 220),
    c('pubname', '출판사명', 'text', 130),
    ...goodsColumns,
    c('buydiv_text', '구분', 'code', 60),
    c('buy_rate', '(%)', 'code', 60),
    c('dc_price', '판매가', 'money', 80),
    ...branches.map((b) => c(`b${b.code}`, b.name, 'qty', 70, { group: '지점현황', ...sum })),
  ];
}

export function totals(columns: Column[], rows: Row[]): Row {
  const out: Row = {};
  for (const col of columns) {
    // 값이 모두 비어 있으면(가려진 열) 합계도 비운다
    if (col.total === 'sum') out[col.field] = rows.every((r) => r[col.field] == null) ? null : rows.reduce((a, r) => a + Number(r[col.field] ?? 0), 0);
  }
  for (const col of columns) if (typeof col.total === 'function') out[col.field] = col.total(out);
  const label = columns.find((x) => x.type === 'text');
  if (label) out[label.field] = '합  계';
  return out;
}

export const SCREENS = {
  bm151: { progId: '4101', title: '매입처별 판매현황' },
  bm152: { progId: '4102', title: '출판사별 판매현황' },
  bm651: { progId: '4111', title: '매입처별 판매현황(II)' },
  bm654: { progId: '4112', title: '출판사별 판매현황(II)' },
  bm659: { progId: '4115', title: '상품별 판매현황' },
  bm661: { progId: '4117', title: '매입처별 집계현황' },
} as const;
export type ScreenId = keyof typeof SCREENS;
export const ALL_BRANCHES = '200';

export interface Me {
  name: string;
  branchCode: string;
  branches: { code: string; name: string }[];
  operatingBranches: { code: string; name: string }[];
  menu: ScreenId[];
  kinds: { kind: string; name: string }[];
  source: 'sample' | 'oracle';
}

export interface QueryResult<T = Row> {
  rows: T[];
  /** live: 업무 DB(샘플 모드에서는 샘플 원천), duckdb: 저장소(asOf일 24:00 기준) */
  meta: { source: 'live' | 'duckdb'; asOf?: string; sample: boolean; queriedAt: string };
}
