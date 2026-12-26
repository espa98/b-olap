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
  /** 'last'는 잔액처럼 마지막 값 */
  total?: 'sum' | 'last' | ((totals: Row) => number);
  /** 열 전체를 연한 형광색으로 칠한다 */
  highlight?: boolean;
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

// ── 전표·정산 화면 (1단계 2번 묶음) ──
const money = (field: string, header: string, group?: string, width = 100) => c(field, header, 'money', width, { group, ...sum });
const qty = (field: string, header: string, width = 80) => c(field, header, 'qty', width, sum);
const RECEIVED = '받은금액';
const REPAID = '환불금액';
const received = (mileage: string): Column[] => [
  money('cash_money', '현금', RECEIVED), money('card_money', '카드', RECEIVED), money('coupon_money', '상품권', RECEIVED),
  money('exchange_money', '교환권', RECEIVED), money('mileage_money', mileage, RECEIVED), money('coupon1_money', '기프트', RECEIVED),
  money('coupon2_money', '모바일', RECEIVED),
];
/** 전표 목록(uBM554, uBM553 팝업)에만 있는 간편결제 열. 일자·시간대 집계는 원본처럼 카드에 더한다(담당자 답변 2차 12번) */
const withEasypay = (columns: Column[], after: string, group: string): Column[] => {
  const at = columns.findIndex((x) => x.field === after) + 1;
  return [...columns.slice(0, at), money(after.replace('coupon2', 'easypay'), '간편결제', group), ...columns.slice(at)];
};
const repaid: Column[] = [
  money('cash_repay', '현금', REPAID), money('card_repay', '카드', REPAID), money('coupon_repay', '상품권', REPAID),
  money('exchange_repay', '교환권', REPAID), money('mileage_repay', '적립금', REPAID), money('coupon1_repay', '기프트', REPAID),
  money('coupon2_repay', '모바일', REPAID), money('return_money', '거스름돈'),
];
const salesHead: Column[] = [money('sale_money', '판매금액', undefined, 110), money('discount', '할인금액'), money('dc_money', '실판매액', undefined, 110)];
const posColumns: Column[] = [
  c('item', '항목', 'text', 130),
  ...[1, 2, 3, 4, 5].flatMap((i) => [
    c(`c${i}`, '건수', 'qty', 60, { group: `제${i}포스` }),
    c(`m${i}`, '금액', 'money', 100, { group: `제${i}포스` }),
  ]),
  c('ct', '건수', 'qty', 70, { group: '합계' }),
  c('mt', '금액', 'money', 110, { group: '합계' }),
];
const dateCol = c('sale_date', '판매일자', 'code', 100);
const bookCols: Column[] = [c('pubname', '출판사명', 'text', 130), c('goodsname', '도서명', 'text', 220), c('writer', '저자명', 'text', 100)];
const empCol = c('emp_name', '담당자', 'text', 90);
const cardColumns = (withTotals: boolean): Column[] => {
  const t = withTotals ? sum : {};
  return [
    c('cardname', '카드사명', 'text', 150), c('inputcnt', '건수', 'qty', 70, t), c('supply', '공급가액', 'money', 110, t),
    c('vat', '부가세액', 'money', 100, t), c('taxfree', '면세금액', 'money', 100, t), c('total', '매출금액', 'money', 120, t),
  ];
};

export const POS_COLUMNS = {
  bm552: posColumns,
  bm553: [c('pos_no', 'POS NO', 'text', 80), ...salesHead, ...received('적립금'), ...repaid],
  bm554: [rowno, c('sale_time', '판매시간', 'code', 90), ...salesHead,
    ...withEasypay(received('적립금'), 'coupon2_money', RECEIVED), ...withEasypay(repaid, 'coupon2_repay', REPAID)],
  bm554Items: [
    rowno, ...bookCols, c('price', '정가', 'money', 80), c('dc_price', '판매가', 'money', 80), qty('ea', '수량', 60),
    money('sale_money', '판매금액'), money('discount', '할인금액'), c('note', '비고', 'code', 60),
  ],
  bm555: [c('sale_date', '판매일자', 'text', 100), ...salesHead, ...received('마일리지')],
  bm556: [
    rowno, dateCol, ...bookCols, c('goods_price', '정가', 'money', 80), c('price', '판매가', 'money', 80),
    c('ea', '판매수량', 'qty', 80), empCol,
  ],
  bm557: [
    rowno, dateCol, c('pos_no', '포스번호', 'code', 80), c('sale_time', '취소시간', 'code', 80), ...bookCols,
    c('goods_price', '정가', 'money', 80), c('price', '판매가', 'money', 80), c('ea', '판매수량', 'qty', 80), empCol,
  ],
  bm558: [
    rowno, c('sale_date', '판매일자', 'text', 100), c('pos_no', '포스번호', 'code', 80), c('sale_time', '반품시간', 'code', 80),
    ...bookCols, c('price', '정가', 'money', 80), c('dc_price', '판매가', 'money', 80), qty('ea', '수량', 70), money('sale_money', '반품금액'), empCol,
  ],
  bm559: [
    rowno, c('sale_date', '판매일자', 'text', 100), c('pos_no', '포스번호', 'code', 80), c('sale_time', '판매시간', 'code', 80),
    c('goodsname', '도서명', 'text', 220), c('price', '정가', 'money', 80), money('dc_price', '판매가'), qty('ea', '판매수량'),
    money('sale_money', '판매금액'), empCol,
  ],
  bm572: posColumns,
  bm574: [
    c('hour', '시간대', 'text', 100), qty('sale_count', '고객수', 70), money('cash_money', '현금'), money('card_money', '신용카드'),
    money('coupon_money', '상품권'), money('mileage_money', '적립금'), money('exchange_money', '교환권'),
    money('coupon1_money', '기프트사용'), money('coupon2_money', '모바일상품권'), money('easypay_money', '간편결제'),
    money('sale_money', '판매금액', undefined, 110), money('discount_money', '할인금액'), money('dc_money', '실판매액', undefined, 110),
  ],
  bm575: cardColumns(true),
  bm575Cash: cardColumns(false),
} satisfies Record<string, Column[]>;

// ── 지점·일자가 열인 화면 (1단계 3번 묶음) ──
type Named = { code: string; name: string };
const itemColumn = c('item', '항목', 'text', 120);
const countMoney = (code: string, name: string): Column[] => [
  c(`c${code}`, '건수', 'qty', 70, { group: name }),
  c(`m${code}`, '금액', 'money', 110, { group: name }),
];
/** uBM551은 합계가 끝, uBM571은 합계가 앞 */
export const settlementColumns = (branches: Named[], totalFirst: boolean): Column[] => {
  const total = countMoney('t', '합계').map((col) => ({ ...col, field: col.field === 'ct' ? 'ct' : 'mt' }));
  const each = branches.flatMap((b) => countMoney(b.code, b.name));
  return [itemColumn, ...(totalFirst ? [...total, ...each] : [...each, ...total])];
};
export const bookColumns = (branches: Named[]): Column[] => [
  itemColumn,
  ...[{ code: 't', name: '합계' }, ...branches].flatMap((b) => {
    const [book, other] = b.code === 't' ? ['tb', 'tn'] : [`b${b.code}`, `n${b.code}`];
    return [c(book, '도서', 'money', 110, { group: b.name }), c(other, '도서외', 'money', 100, { group: b.name })];
  }),
];
export const hourColumns = (branches: Named[]): Column[] => [
  c('hour', '시간대', 'text', 110),
  ...branches.flatMap((b) => {
    const pct = (m: string) => c(`${m}p${b.code}`, '(%)', 'percent', 80, { group: b.name, total: () => 100 });
    const value = (m: string, header: string, type: ColumnType, width: number) => c(`${m}${b.code}`, header, type, width, { group: b.name, ...sum });
    return [
      value('cnt', '고객수', 'qty', 70), pct('cnt'), value('ea', '수량', 'qty', 70), pct('ea'),
      value('list', '금액(정가)', 'money', 110), pct('list'), value('paid', '판매금액', 'money', 110), pct('paid'),
      c(`per${b.code}`, '객단가', 'money', 80, {
        group: b.name,
        total: (t) => (Number(t[`cnt${b.code}`]) ? Math.round(Number(t[`paid${b.code}`]) / Number(t[`cnt${b.code}`])) : 0),
      }),
    ];
  }),
];
export const categoryColumns = (branches: Named[]): Column[] => [
  c('kindtext', '구분', 'code', 70),
  c('catename', '대분류명', 'text', 150),
  c('total', '판매금액', 'money', 120, { group: '합계', ...sum }),
  c('totalp', '(%)', 'percent', 80, { group: '합계', total: () => 100 }),
  ...branches.flatMap((b) => [
    c(`m${b.code}`, '판매금액', 'money', 110, { group: b.name, ...sum }),
    c(`p${b.code}`, '(%)', 'percent', 80, { group: b.name, total: () => 100 }),
  ]),
];
export const dayColumns = (lastDay: number): Column[] => [
  rowno, c('bizname', '매입처명', 'text', 140), c('pubname', '제작사명', 'text', 120), c('barcode', '바코드', 'code', 130),
  c('goodsname', '상품명', 'text', 220), c('dc_price', '판매가', 'money', 80), c('buy_rate', '(%)', 'code', 55),
  c('total', '합계', 'qty', 70, sum),
  ...Array.from({ length: lastDay }, (_, i) => c(`d${String(i + 1).padStart(2, '0')}`, `${i + 1}일`, 'qty', 55, sum)),
];

// ── 영업분석 (1단계 4번 묶음): uBM1011~1016, 1023 ──
// 원본의 매입원가 열들은 숨겨져 있어 만들지 않는다
const analysisHead = (header: string): Column[] => [c('sale_date', header, 'text', 100), qty('sale_count', '매출건수', 80), qty('sale_ea', '매출수량')];
const analysisTail: Column[] = [money('vat', '부가세액'), money('net', '순매출액', undefined, 110)];
export const paymentColumns = (header: string): Column[] => [
  ...analysisHead(header),
  money('sale_money', '매출금액', undefined, 110),
  ...[['cash_money', '현 금'], ['card_money', '카 드'], ['coupon_money', '상품권'], ['exchange_money', '교환증'],
    ['mileage_money', '적립금'], ['coupon1_money', '교환권'], ['coupon2_money', '모바일'], ['bill_money', '특 판']]
    .map(([field, name]) => money(field, name, '결제내역')),
  ...analysisTail,
];
const GOODS_GROUPS = [['book', '도  서'], ['study', '학  습'], ['child', '어린이/유아'], ['music', '음  반'], ['stationery', '문  구'],
  ['misc', '잡  화'], ['food', 'F / B'], ['signing', '사인회']];
const goodsAmounts: Column[] = [
  ...GOODS_GROUPS.map(([field, name]) => money(field, name, '상품분류')),
  money('summary', '일반매출', undefined, 110), money('special', '특판매출'), money('total', '매출금액', undefined, 110),
  ...analysisTail,
];
export const goodsSalesColumns = (header: string): Column[] => [...analysisHead(header), ...goodsAmounts];
export const majorCategoryColumns: Column[] = [
  c('kindtext', '구분', 'code', 70), c('catename', '분류명', 'text', 160), qty('sale_ea', '매출수량'), ...goodsAmounts,
];

// ── 지점별/매입처별 매출분석 (uBM581, 589, 598) ──
const percentOf = (field: string, num: string, den: string, group?: string): Column =>
  c(field, '(%)', 'percent', 70, { group, total: (t) => ratio(Number(t[num]), Number(t[den])) });
const tradeColumns: Column[] = [
  qty('commit_ea', '수량'), money('commit_money', '금액', '위탁판매'), qty('sellout_ea', '수량'), money('sellout_money', '금액', '현매/매절판매'),
  qty('total_ea', '수량'), money('total_money', '금액', '합계(정가)'), money('discount_money', '할인금액'), money('sale_money', '매출금액', undefined, 110),
  money('vat', '부가세액'), money('net', '순매출액', undefined, 110), money('buy_money', '매입원가'),
  percentOf('buy_rate', 'buy_money', 'sale_money'), money('buy_vat', '매입부가액'), money('buy_net', '순매입원가'), percentOf('buy_net_rate', 'buy_net', 'net'),
].map((col) => {
  // 수량·금액 머리글의 윗단
  const group = { commit_ea: '위탁판매', sellout_ea: '현매/매절판매', total_ea: '합계(정가)' }[col.field];
  return group ? { ...col, group } : col;
});
export const supplierColumns: Column[] = [rowno, c('bizname', '매입처명', 'text', 160), c('bizcode', '매입처코드', 'code', 100), ...tradeColumns];
export const supplierBranchColumns: Column[] = [
  c('no', 'No', 'code', 56), c('bizname', '매입처명', 'text', 160), c('branchname', '지점명', 'text', 100), ...tradeColumns,
];
/** 원본은 매입원가가 0이면 이익률도 0으로 보인다 */
const marginRate = (field: string, margin: string, sales: string, cost: string, group: string): Column =>
  c(field, '(%)', 'percent', 70, { group, total: (t) => (Number(t[cost]) ? ratio(Number(t[margin]), Number(t[sales])) : 0) });
export const branchSalesColumns: Column[] = [
  rowno, c('branchname', '지점명', 'text', 100), ...tradeColumns,
  money('margin', '금액', '매출이익'), marginRate('margin_rate', 'margin', 'sale_money', 'buy_money', '매출이익'),
  money('net_margin', '금액', '순매출이익'), marginRate('net_margin_rate', 'net_margin', 'net', 'buy_net', '순매출이익'),
];

const TRADE_SUMS = ['commit_ea', 'commit_money', 'sellout_ea', 'sellout_money', 'total_ea', 'total_money', 'discount_money', 'sale_money',
  'vat', 'net', 'buy_money', 'buy_vat', 'buy_net'];
/** 합계 값에서 비율 열을 다시 계산해 한 행을 만든다(소계·지점별 요약) */
function tradeTotal(rows: Row[], head: Row): Row {
  const out: Row = { ...head };
  for (const f of TRADE_SUMS) out[f] = rows.reduce((a, r) => a + Number(r[f] ?? 0), 0);
  for (const col of supplierColumns) if (typeof col.total === 'function') out[col.field] = col.total(out);
  return out;
}
/** uBM598: 매입처마다 지점 행 뒤에 소계. 번호와 매입처명은 첫 행에만. 입력은 매입처 순으로 정렬돼 있어야 한다 */
export function withSupplierSubtotals(rows: Row[], branch: string = ALL_BRANCHES): Row[] {
  // 지점 하나면 지점명 열이 없어 "소계"를 매입처명 칸에 둔다
  const label = branch === ALL_BRANCHES ? { bizname: '', branchname: '소계' } : { bizname: '소계', branchname: '' };
  const groups = new Map<string, Row[]>();
  for (const r of rows) {
    const key = String(r.bizcode);
    groups.set(key, [...(groups.get(key) ?? []), r]);
  }
  return [...groups.values()].flatMap((list, i) => [
    ...list.map((r, j) => (j ? { ...r, no: null, bizname: '' } : { ...r, no: i + 1 })),
    tradeTotal(list, { no: null, ...label, nosum: 1, tone: 'sub' }),
  ]);
}
/** uBM598 아래 표: 지점별 합계 */
export function branchSummary(rows: Row[]): Row[] {
  const codes = [...new Set(rows.map((r) => String(r.branchcode)))].sort();
  return codes.map((code) => {
    const list = rows.filter((r) => String(r.branchcode) === code);
    return tradeTotal(list, { bizname: '', branchname: list[0].branchname });
  });
}

// ── 특판·베스트 (uBM593~597) ──
export const BIZ_STYLES: Record<string, string> = { '0': '특판매출', '1': '내부거래', '2': '인 터 넷', '3': '영 업 외' };
export const styleName = (style: unknown) => BIZ_STYLES[String(style ?? '').trim()] ?? '일반매출';
export const styleBranchColumns: Column[] = [c('branchname', '지점명', 'text', 110), c('stext', '구분', 'code', 90), ...tradeColumns];
export const customerColumns: Column[] = [rowno, c('bizname', '매출처명', 'text', 180), c('stext', '매출구분', 'code', 90), ...tradeColumns];
/** uBM593: 지점마다 구분 행 뒤에 소계. 지점명은 첫 행에만. 입력은 지점 순으로 정렬돼 있어야 한다 */
export function withBranchSubtotals(rows: Row[]): Row[] {
  const codes = [...new Set(rows.map((r) => String(r.branchcode)))];
  return codes.flatMap((code) => {
    const list = rows.filter((r) => String(r.branchcode) === code);
    return [
      ...list.map((r, i) => (i ? { ...r, branchname: '' } : r)),
      tradeTotal(list, { branchname: '', stext: '소계', nosum: 1, tone: 'sub' }),
    ];
  });
}
/** uBM593 아래 표: 매출 구분별 합계 */
export function styleSummary(rows: Row[]): Row[] {
  const styles = [...new Set(rows.map((r) => String(r.style)))].sort();
  return styles.map((style) => tradeTotal(rows.filter((r) => String(r.style) === style), { branchname: '', stext: styleName(style) }));
}

/** uBM595, 596: 조회기간과 대비기간. (%)는 그 열 합계에 대한 비중 */
export function bestColumns(nameHeader: string): Column[] {
  const share = (field: string, of: string, group: string) => c(field, '(%)', 'percent', 70, { group, total: (t) => (Number(t[of]) ? 100 : 0) });
  return [
    rowno, c('name', nameHeader, 'text', 180),
    c('sale_ea', '수 량', 'qty', 80, { group: '조 회 기 간', ...sum }), money('price1', '매출금액', '조 회 기 간', 120), share('price1_share', 'price1', '조 회 기 간'),
    money('paid1', '실매출액', '조 회 기 간', 120), share('paid1_share', 'paid1', '조 회 기 간'),
    money('price2', '매출금액', '대 비 기 간', 120), share('price2_share', 'price2', '대 비 기 간'),
    money('paid2', '실매출액', '대 비 기 간', 120), share('paid2_share', 'paid2', '대 비 기 간'),
    c('price_change', '매출', 'code', 60, { group: '증감', total: (t) => decreased(t.price1, t.price2) as unknown as number }),
    c('paid_change', '실매출', 'code', 60, { group: '증감', total: (t) => decreased(t.paid1, t.paid2) as unknown as number }),
  ];
}
export const decreased = (now: unknown, before: unknown) => (Number(now) < Number(before) ? '감소' : '');

export const returnColumns: Column[] = [
  rowno, c('goodsname', '도서명', 'text', 240), c('pubname', '출판사명', 'text', 150), c('writer', '저자명', 'text', 120),
  c('price', '정가', 'money', 90), c('dc_price', '판매가', 'money', 90), qty('ea', '수량'), money('amount', '반품금액', undefined, 110),
];

// ── 기간 비교·추이 (1단계 5번 묶음) ──
export const publisherColumns: Column[] = [rowno, c('pubname', '출판사명', 'text', 170), c('pubcode', '출판사코드', 'code', 100), ...tradeColumns];
export const dailyTradeColumns: Column[] = [rowno, c('sale_date', '매출일자', 'text', 100), ...tradeColumns];

/** uBM591, 592, 563: 과세/면세 */
const taxAmounts: Column[] = [
  money('price', '매출합계(정가)', undefined, 120), money('discount', '할인금액'), money('sale_money', '매출금액', undefined, 120),
  money('free', '면세금액', undefined, 110), money('taxed', '과세금액', '과세현황', 110), money('supply', '공급가액', '과세현황', 110),
  money('vat', '부가세액', '과세현황'),
];
export const taxDateColumns: Column[] = [rowno, c('sale_date', '매출일자', 'text', 100), ...taxAmounts];
export const taxSupplierColumns: Column[] = [rowno, c('bizname', '매입처명', 'text', 170), c('bizcode', '매입처코드', 'code', 100), ...taxAmounts];

/** uBM587: 시간대별. 할인금액의 (%)는 정가에 대한 할인율 */
export const hourSalesColumns: Column[] = [
  c('hour', '시간대', 'text', 110),
  qty('cnt', '고객수'), c('cnt_p', '(%)', 'percent', 70, { total: () => 100 }),
  qty('ea', '판매수량', 90), c('ea_p', '(%)', 'percent', 70, { total: () => 100 }),
  money('list', '매출금액(정가)', undefined, 120), c('list_p', '(%)', 'percent', 70, { total: () => 100 }),
  money('discount', '할인금액'), c('discount_p', '(%)', 'percent', 70, { total: (t) => ratio(Number(t.discount), Number(t.list)) }),
  money('paid', '매출금액', undefined, 120), c('paid_p', '(%)', 'percent', 70, { total: () => 100 }),
  c('per', '객단가', 'money', 90, { total: (t) => (Number(t.cnt) ? Math.round(Number(t.paid) / Number(t.cnt)) : 0) }),
];

/** uBM586, 588: 행이 구간×항목, 열이 요일. `pct` 행은 비율이다 */
export const WEEKDAY_NAMES = ['일요일', '월요일', '화요일', '수요일', '목요일', '금요일', '토요일'];
export const weekdayColumns = (bandHeader: string): Column[] => [
  c('band', bandHeader, 'text', 130), c('item', '항목', 'code', 90),
  ...WEEKDAY_NAMES.map((name, i) => c(`d${i}`, name, 'money', 100)),
  c('avg', '일평균', 'money', 100), c('total', '합  계', 'money', 120),
];

// 추이·실적: 서버는 (지점, 구분)별 금액만 주고, 비율·소계·요약은 여기서 만든다
export const KIND_NAMES: Record<string, string> = { '1': '도서', '2': '음반', '3': '문구', '4': '잡화' };
export type Derive = (r: Row) => Row;
const num = (v: unknown) => Number(v ?? 0);
/** 두 값이 모두 있을 때만 비율. 원본은 하나라도 0이면 빈칸 */
const pctOf = (a: unknown, b: unknown) => (num(a) && num(b) ? (num(a) / num(b)) * 100 : null);
const growth = (now: unknown, before: unknown) => (num(now) && num(before) ? (num(now) / num(before)) * 100 - 100 : null);
const diff = (now: unknown, before: unknown) => (num(now) && num(before) ? num(now) - num(before) : null);

function addUp(rows: Row[], head: Row, derive: Derive): Row {
  const out: Row = {};
  for (const r of rows) for (const [k, v] of Object.entries(r)) if (typeof v === 'number') out[k] = num(out[k]) + v;
  return derive({ ...out, ...head });
}
/** 지점마다 구분 행 뒤에 소계, 아래 표는 구분별 합계와 전체 */
export function trendTables(data: Row[], derive: Derive): { rows: Row[]; summary: Row[] } {
  const codes = [...new Set(data.map((r) => String(r.branchcode)))];
  const rows = codes.flatMap((code) => {
    const list = data.filter((r) => String(r.branchcode) === code);
    return [
      ...list.map((r, i) => derive({ ...r, branchname: i ? '' : r.branchname })),
      addUp(list, { branchname: '', kindname: '소계', nosum: 1, tone: 'sub' }, derive),
    ];
  });
  const kinds = [...new Set(data.map((r) => String(r.kind)))].sort();
  const summary = kinds.map((kind) => addUp(data.filter((r) => String(r.kind) === kind), { branchname: '구분별', kindname: KIND_NAMES[kind] }, derive));
  if (data.length) summary.push(addUp(data, { branchname: '', kindname: '계', nosum: 1, tone: 'sub' }, derive));
  return { rows, summary };
}

const trendHead: Column[] = [c('branchname', '지점명', 'text', 100), c('kindname', '구분', 'code', 70)];
const amount = (field: string, header: string, group?: string, width = 110) => c(field, header, 'money', width, { group });
const rate = (field: string, header: string, group?: string) => c(field, header, 'percent', 80, { group });

/** uBM998: 고른 해부터 거꾸로 6년. m0이 고른 해 */
export const YEARS = 6;
export const yearColumns = (year: number): Column[] => [
  ...trendHead,
  ...Array.from({ length: YEARS }, (_, i) => [
    amount(`m${i}`, '매출금액', `${year - i}년`), amount(`b${i}`, '매출원가', `${year - i}년`), rate(`r${i}`, '(%)', `${year - i}년`),
  ]).flat(),
];
export const yearDerive: Derive = (r) => ({ ...r, ...Object.fromEntries(Array.from({ length: YEARS }, (_, i) => [`r${i}`, pctOf(r[`b${i}`], r[`m${i}`])])) });

/** uBM996(월), 997(일): 합계 열과 자료가 있는 마지막 달(일)까지의 열 */
export const spanColumns = (count: number, unit: '월' | '일'): Column[] => [
  ...trendHead, amount('total', '합  계', undefined, 120),
  ...Array.from({ length: count }, (_, i) => amount(`p${i + 1}`, `${i + 1}${unit}`, undefined, unit === '월' ? 110 : 90)),
];
export const spanCount = (data: Row[]) => Math.max(0, ...data.map((r) => Number(r.last ?? 0)));
export const spanDerive: Derive = (r) => {
  const out = { ...r };
  delete out.last; // 행마다의 마지막 달(일)은 더하는 값이 아니다
  return out;
};

/** uBM994: 당일·당월 누계·월 목표 */
export function dailyReportColumns(labels: { day: string; lastDay: string; mtd: string; lastMtd: string; month: string; lastMonth: string }): Column[] {
  return [
    ...trendHead,
    amount('day', labels.day, '당일'), amount('last_day', labels.lastDay, '당일'), rate('day_growth', '(%)', '당일'),
    amount('mtd', labels.mtd, '누계'), amount('last_mtd', labels.lastMtd, '누계'), amount('mtd_diff', '증감액', '누계'), rate('mtd_growth', '(%)', '누계'),
    amount('plan', '목표금액', '진도'), rate('achieve', '달성율', '진도'), amount('month', labels.month, '진도'),
    amount('last_month', labels.lastMonth, '진도'), rate('progress', '진도율', '진도'),
  ];
}
export const dailyDerive: Derive = (r) => ({
  ...r, day_growth: growth(r.day, r.last_day), mtd_diff: diff(r.mtd, r.last_mtd), mtd_growth: growth(r.mtd, r.last_mtd),
  achieve: pctOf(r.month, r.plan), progress: pctOf(r.month, r.last_month),
});

/** uBM995: 조회기간과 대비기간, 연간 목표 */
export function monthlyReportColumns(labels: { now: string; before: string; year: string; lastYear: string }): Column[] {
  return [
    ...trendHead,
    amount('now', '매출금액', labels.now), amount('now_buy', '매입원가', labels.now), rate('now_rate', '(%)', labels.now),
    amount('before', '매출금액', labels.before), amount('before_buy', '매입원가', labels.before), rate('before_rate', '(%)', labels.before),
    amount('diff', '증감액'), rate('growth', '(%)'),
    amount('plan', '목표금액', '진도'), rate('achieve', '달성율', '진도'), amount('year', labels.year, '진도'),
    amount('last_year', labels.lastYear, '진도'), rate('progress', '진도율', '진도'),
  ];
}
export const monthlyDerive: Derive = (r) => ({
  ...r, now_rate: pctOf(r.now_buy, r.now), before_rate: pctOf(r.before_buy, r.before), diff: diff(r.now, r.before),
  growth: growth(r.now, r.before), achieve: pctOf(r.year, r.plan), progress: pctOf(r.year, r.last_year),
});

/** uBM992: 월별 목표 대비 실적. 네 묶음은 일반, 특판, 지점간, 온라인 */
export const PLAN_GROUPS = ['일반매출', '특판매출', '지점간이동', '온라인매출'];
export const planColumns: Column[] = [
  c('month', '월', 'text', 60),
  ...[...PLAN_GROUPS, '합  계'].flatMap((group, i) => [
    money(`plan${i}`, '목표금액', group), money(`sale${i}`, '매출금액', group),
    c(`rate${i}`, '달성율', 'percent', 70, { group, total: (t) => (pctOf(t[`sale${i}`], t[`plan${i}`]) ?? null) as number }),
    money(`net${i}`, '순매출액', group),
  ]),
];

// ── 분류·위치·재고 (1단계 6번 묶음) ──
const percent = (field: string, header: string, width: number, total: (t: Row) => number, group?: string) => c(field, header, 'percent', width, { group, total });
/** 증감이나 대비가 0이면 0(원본) */
const rateOf = (diff: unknown, before: unknown) => (Number(diff) && Number(before) ? (Number(diff) / Number(before)) * 100 : 0);
const signed = (field: string, header: string, group: string, width = 100) => c(field, header, 'money', width, { group, ...sum });

/** uBM153, 562: 조회기간과 대비기간. `cost`는 uBM562의 판매원가 */
export function classColumns(money: string, cost: boolean): Column[] {
  return [
    c('cate1', '코드', 'code', 60), c('catename', '대분류', 'text', 160),
    signed('ea1', '조회', '수량', 80), signed('ea2', '대비', '수량', 80), signed('ea_diff', '증감', '수량', 80),
    signed('money1', '조회', money, 110), signed('money2', '대비', money, 110), signed('money_diff', '증감', money, 110),
    percent('money_rate', '증감율', 80, (t) => rateOf(t.money_diff, t.money2), money),
    percent('ea_share', '수량', 70, (t) => (Number(t.ea1) ? 100 : 0), '판매비(%)'),
    percent('money_share', '금액', 70, (t) => (Number(t.money1) ? 100 : 0), '판매비(%)'),
    ...(cost ? [
      signed('buy1', '조회', '판매원가', 110), signed('buy2', '대비', '판매원가', 110), signed('buy_diff', '증감', '판매원가', 110),
      percent('buy_rate', '증감율', 80, (t) => rateOf(t.buy_diff, t.buy2), '판매원가'),
    ] : []),
  ];
}
const stock = qty('stock_ea', '재고', 70);
export const classGoodsColumns: Column[] = [
  rowno, c('oncate2_name', '중분류명', 'text', 110), c('goodsname', '도서명', 'text', 240), c('pubname', '출판사명', 'text', 130), c('price', '정가', 'money', 80),
  qty('sale_ea', '수량'), money('sale_price', '판매금액', '판매현황', 110), money('sale_cost', '실판매액', '판매현황', 110), stock,
].map((col) => (col.field === 'sale_ea' ? { ...col, group: '판매현황' } : col));
export const detailColumns: Column[] = [
  rowno, c('oncate2_name', '중분류명', 'text', 110), c('goodsname', '도서명', 'text', 220), c('pubname', '출판사명', 'text', 120),
  c('writer', '저자명', 'text', 90), c('price', '정가', 'money', 80), c('sale_ea', '수량', 'qty', 70, { group: '판매내역', ...sum }),
  money('sale_price', '판매금액', '판매내역', 110), money('sale_cost', '실판매액', '판매내역', 110), stock,
  c('bizname', '매입처명', 'text', 130), c('location', '위치분류', 'text', 240),
];
export const goodsSalesMain: Column[] = [rowno, c('goodsname', '도서명', 'text', 260), c('pubname', '출판사명', 'text', 130), qty('sale_ea', '판매수량'), money('sale_price', '판매금액')];
export const goodsDayColumns: Column[] = [
  rowno, c('sale_date', '판매일자', 'text', 100), c('bizname', '매입처명', 'text', 160), qty('sale_ea', '판매수량'), money('sale_price', '판매금액'),
  money('sale_discount', '할인금액'), money('sale_cost', '실판매액'),
];
export const goodsFlowColumns: Column[] = [['buy_ea', '매입수량'], ['return_ea', '반품수량'], ['sale_ea', '판매수량'], ['deli_ea', '납품수량'],
  ['putout_ea', '내부출고'], ['putin_ea', '내부입고'], ['stock_ea', '재고수량']].map(([field, header]) => c(field, header, 'qty', 90));
export const categorySalesColumns = (name: string): Column[] => [
  c('kindtext', '구분', 'code', 70), c('catename', name, 'text', 170), money('price', '매출금액(정가)', undefined, 130), money('discount', '할인금액'),
  money('money', '매출금액', undefined, 120), percent('share', '구성비(%)', 90, (t) => (Number(t.money) ? 100 : 0)),
  money('buy', '판매원가', undefined, 120), money('profit', '판매이익', undefined, 120),
  percent('profit_rate', '이익율', 80, (t) => (Number(t.money) && Number(t.buy) ? 100 - (Number(t.buy) / Number(t.money)) * 100 : 0)),
];
const decreaseColumn = (field: string, group: string, now: string, before: string) =>
  c(field, '증감', 'code', 60, { group, total: (t) => (Number(t[now]) < Number(t[before]) ? '감소' : '') as unknown as number });
export const locationColumns: Column[] = [
  c('stand_info', '위치분류', 'text', 180),
  signed('ea1', '조회', '수량비교', 90), signed('ea2', '비교', '수량비교', 90), decreaseColumn('ea_change', '수량비교', 'ea1', 'ea2'),
  signed('money1', '조회', '금액비교', 110), signed('money2', '비교', '금액비교', 110), decreaseColumn('money_change', '금액비교', 'money1', 'money2'),
  percent('share1', '조회', 70, (t) => (Number(t.money1) ? 100 : 0), '판매비'), percent('share2', '비교', 70, (t) => (Number(t.money2) ? 100 : 0), '판매비'),
  c('share_change', '증감', 'code', 60, { group: '판매비' }),
];

// ── 회원 (1단계 7번 묶음) ──
export const AGE_BANDS = ['20세 미만', '20대', '30대', '40대', '50대', '60대', '70세 이상', '기타'];
export const slipColumns: Column[] = [
  rowno, c('sale_date', '판매일자', 'code', 100), money('dc_money', '판매금액', undefined, 110), c('kind', '구분', 'code', 60), money('saved', '적립금액'),
  money('used', '사용적립금'), c('branchname', '판매지점', 'text', 90), c('pos_no', 'POS번호', 'code', 80), c('salecode', '영수증번호', 'code', 130),
  c('sale_time', '판매시간', 'code', 90), c('empname', '담당자', 'text', 90),
];
export const slipLineColumns: Column[] = [
  rowno, c('pubname', '출판사명', 'text', 130), c('goodsname', '도서명', 'text', 240), c('writer', '저자명', 'text', 100), c('price', '정가', 'money', 80),
  c('dc_price', '판매가', 'money', 80), qty('ea', '수량', 60), money('sale_money', '판매금액'), money('discount', '할인금액'), c('note', '구분', 'code', 60),
];
const memberHead: Column[] = [rowno, c('name', '회원명', 'text', 90), c('mem_no', '회원번호', 'code', 100), c('level', '구분', 'code', 80)];
const phoneColumns: Column[] = [c('tel', '전화번호', 'code', 120), c('hp', '모바일', 'code', 120)];
export const memberListColumns: Column[] = [
  ...memberHead, money('dc_money', '판매금액', undefined, 110), money('saved', '적립금액'), money('used', '사용적립금'), money('point', '현재적립금'), ...phoneColumns,
];
export const savingsColumns: Column[] = [
  ...memberHead, money('point', '현재적립금'), money('period_money', '기간판매금액', undefined, 110), money('total_money', '누적판매금액', undefined, 120),
  money('saved', '누적적립금액'), money('used', '누적사용적립금', undefined, 110), ...phoneColumns,
];

/** 등급별 고객수와 판매금액. 원본은 화면에 따라 "패밀리"·"일반"으로 불렀다. "일반"으로 통일(담당자 답변 2차 22번) */
const LEVEL_KEYS: [string, string][] = [['plat', '플래티넘'], ['prime', '프라임'], ['general', '일반'], ['member', '회원계']];
const pointColumns: Column[] = [money('saved', '적립금액', '적립금현황'), money('used', '사용적립금', '적립금현황')];
const countShare = (field: string, num: string, den: string, group: string) =>
  c(field, '(%)', 'percent', 70, { group, total: (t) => ratio(Number(t[num]), Number(t[den])) });
/** uBM193(일), 194(월·일) */
export function memberTrendColumns(header: string): Column[] {
  const [count, amount_] = ['고객현황 / 명', '판매현황 / 금액'];
  return [
    c('sale_date', header, 'text', 100),
    c('sale_count', '전체', 'qty', 70, { group: count, ...sum }),
    ...LEVEL_KEYS.map(([k, name]) => c(`${k}_count`, name, 'qty', 70, { group: count, ...sum })),
    countShare('count_share', 'member_count', 'sale_count', count),
    money('money', '전체', amount_), ...LEVEL_KEYS.map(([k, name]) => money(`${k}_money`, name, amount_)),
    countShare('money_share', 'member_money', 'money', amount_),
    ...pointColumns,
  ];
}
/** uBM196: (%)는 비회원을 포함한 전체에 대한 비율이라 더해서 합계를 낸다 */
export const ageColumns: Column[] = [
  c('band', '연령', 'text', 100),
  ...(['count', 'money'] as const).flatMap((kind) => {
    const group = kind === 'count' ? '고객현황 / 명' : '판매현황 / 금액';
    return LEVEL_KEYS.flatMap(([k, name]) => [
      c(`${k}_${kind}`, name, kind === 'count' ? 'qty' : 'money', kind === 'count' ? 80 : 110, { group, ...sum }),
      c(`${k}_${kind}_share`, '(%)', 'percent', 70, { group, ...sum }),
    ]);
  }),
  ...pointColumns,
];
/** uBM197: (%)는 그 요일의 전체에 대한 비율 */
export const weekdayMemberColumns: Column[] = [
  c('weekday', '요일', 'text', 90),
  ...(['count', 'money'] as const).flatMap((kind) => {
    const group = kind === 'count' ? '고객현황 / 명' : '판매현황 / 금액';
    const whole = kind === 'count' ? 'sale_count' : 'money';
    return [
      c(whole, '전체', kind === 'count' ? 'qty' : 'money', kind === 'count' ? 70 : 110, { group, ...sum }),
      ...LEVEL_KEYS.flatMap(([k, name]) => [
        c(`${k}_${kind}`, name, kind === 'count' ? 'qty' : 'money', kind === 'count' ? 70 : 110, { group, ...sum }),
        countShare(`${k}_${kind}_share`, `${k}_${kind}`, whole, group),
      ]),
    ];
  }),
  ...pointColumns,
];

// ── 도서 상세 (uGoodsDetail): uBM154·584_2에서 연다 ──
type BranchName = { code: string; name: string };
export const goodsStockColumns = (branches: BranchName[]): Column[] => [
  c('bizname', '매입처명', 'text', 140), c('buydiv_text', '구분', 'code', 60), c('buy_rate', '(%)', 'code', 55),
  ...branches.map((b) => c(`b${b.code}`, b.name, 'qty', 70, sum)), c('total', '합  계', 'qty', 80, sum),
];
export const goodsHistoryColumns: Column[] = [
  c('day', '일자', 'text', 100), qty('buy_ea', '매입', 70), qty('return_ea', '반품', 70), qty('sale_ea', '판매', 70), qty('deli_ea', '납품', 70),
  qty('out_ea', '내부출고'), qty('in_ea', '내부입고'), qty('differ_ea', '재고조정'),
];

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
    // `nosum` 행(취소 줄)은 합계에서 뺀다
    if (col.total === 'sum') out[col.field] = rows.every((r) => r[col.field] == null) ? null : rows.reduce((a, r) => a + (r.nosum ? 0 : Number(r[col.field] ?? 0)), 0);
  }
  for (const col of columns) if (col.total === 'last') out[col.field] = rows.findLast((r) => r[col.field] != null)?.[col.field] ?? null;
  for (const col of columns) if (typeof col.total === 'function') out[col.field] = col.total(out);
  const label = columns.find((x) => x.type === 'text');
  if (label) out[label.field] = '합  계';
  return out;
}

// ── 매입 화면 (2단계 1번 묶음) ──
const BUY_KINDS: [string, string][] = [['commit', '위탁'], ['sellout', '매절'], ['cashbuy', '현매'], ['total', '합계']];
/** 위탁·매절·현매·합계의 수량과 금액 */
const buyPairs: Column[] = BUY_KINDS.flatMap(([k, group]) => [
  c(`${k}_ea`, '수량', 'qty', 82, { group, ...sum }),
  c(`${k}_money`, '금액', 'money', 105, { group, ...sum }),
]);
const buyQtyMoney: Column[] = [qty('buy_ea', '매입수량', 90), money('buy_money', '매입금액', undefined, 120)];
const buyLine: Column[] = [
  c('buydiv_text', '구분', 'code', 60),
  c('goods_price', '정가', 'money', 80),
  c('buy_rate', '(%)', 'code', 60),
  c('buy_cost', '단가', 'money', 80),
  qty('buy_ea', '수량', 70),
  money('buy_money', '금액', undefined, 105),
  money('buy_tax', '부가액', undefined, 90),
];
const goodsName = c('goodsname', '도서명', 'text', 220);
const pubName = c('pubname', '출판사명', 'text', 130);
const regDate = c('reg_date', '매입일자', 'text', 95);
const chitDate = c('chit_date', '전표일자', 'code', 95);
const bizNameCol = c('bizname', '매입처명', 'text', 150);
const dayCounts: Column[] = [c('bizcnt', '매입처수', 'qty', 80), qty('buycnt', '전표건수', 80), ...buyPairs];

export const BUY_COLUMNS = {
  bm251Main: [rowno, bizNameCol, ...buyQtyMoney],
  bm251Slips: [rowno, regDate, chitDate, ...buyPairs],
  bm251Lines: [rowno, c('barcode', '바코드', 'code', 130), goodsName, pubName, ...buyLine],
  bm252Main: [rowno, { ...pubName, width: 170 }, ...buyQtyMoney],
  bm252Slips: [rowno, regDate, chitDate, bizNameCol, ...buyPairs],
  bm252Lines: [rowno, goodsName, pubName, ...buyLine],
  bm254Main: [rowno, goodsName, ...buyQtyMoney],
  bm254Lines: [rowno, regDate, chitDate, bizNameCol, ...buyLine],
  bm255Main: [rowno, c('slip', '전표번호', 'text', 125), chitDate, bizNameCol, ...buyQtyMoney],
  bm255Lines: [rowno, goodsName, pubName, ...buyLine],
  bm256Main: [c('reg_date', '일자(일)', 'text', 95), ...dayCounts],
  bm256Slips: [rowno, bizNameCol, chitDate, ...buyPairs],
  bm257Main: [c('reg_date', '일자(월)', 'text', 90), ...dayCounts],
  bm257Days: [c('reg_date', '일자(일)', 'text', 95), ...dayCounts],
  bm291: [rowno, c('branchname', '지점명', 'text', 100), bizNameCol, c('bizcode', '코드', 'code', 80), ...buyPairs],
  bm293: [rowno, goodsName, pubName, c('writer', '저자명', 'text', 100), ...buyLine],
  bm295: [rowno, c('branchname', '지점명', 'text', 100), pubName, c('pubcode', '코드', 'code', 80), ...buyPairs],
  bm297: [rowno, goodsName, bizNameCol, c('writer', '저자명', 'text', 100), ...buyLine],
  bm253: [rowno, c('name', '대분류명', 'text', 180), ...buyPairs],
  bm253_1: [rowno, c('name', '중분류명', 'text', 180), ...buyPairs],
} satisfies Record<string, Column[]>;

// ── 반품 화면 (2단계 3번 묶음). 매입 화면과 같은 틀이라 열 이름(buy_ea 등)을 그대로 쓰고 제목만 바꾼다 ──
const asReturn = (columns: Column[]): Column[] => columns
  .filter((x) => x.field !== 'buy_tax' && x.field !== 'barcode')
  .map((x) => (x.field === 'chit_date' ? c('slip', '전표번호', 'code', 125)
    : x.field === 'reg_date' && x.header === '매입일자' ? { ...x, header: '반품일자' }
      : { ...x, header: x.header.replace('매입수', '반품수').replace('매입금', '반품금') }));

export const RETURN_COLUMNS = {
  bm351Main: asReturn(BUY_COLUMNS.bm251Main),
  bm351Slips: asReturn(BUY_COLUMNS.bm251Slips),
  bm351Lines: asReturn(BUY_COLUMNS.bm251Lines),
  bm352Main: asReturn(BUY_COLUMNS.bm252Main),
  bm352Slips: asReturn(BUY_COLUMNS.bm252Slips),
  bm352Lines: asReturn(BUY_COLUMNS.bm252Lines),
  bm354Main: asReturn(BUY_COLUMNS.bm254Main),
  bm354Lines: asReturn(BUY_COLUMNS.bm254Lines),
  bm356Main: asReturn(BUY_COLUMNS.bm256Main),
  bm356Slips: asReturn(BUY_COLUMNS.bm256Slips),
  bm356Lines: asReturn(BUY_COLUMNS.bm255Lines),
  bm357Main: asReturn(BUY_COLUMNS.bm257Main),
  bm357Days: asReturn(BUY_COLUMNS.bm257Days),
  bm391: asReturn(BUY_COLUMNS.bm291),
  bm393: asReturn(BUY_COLUMNS.bm293),
  bm395: asReturn(BUY_COLUMNS.bm295),
  bm397: asReturn(BUY_COLUMNS.bm297),
  bm353: asReturn(BUY_COLUMNS.bm253),
  bm353_1: asReturn(BUY_COLUMNS.bm253_1),
  bm355Main: [
    rowno, c('reg_date', '반품일자', 'text', 95), c('slip', '전표번호', 'code', 125), c('decision_date', '확정일자', 'code', 95),
    c('bizname', '매입처명', 'text', 160), qty('buy_ea', '반품수량', 90), money('buy_money', '반품금액', undefined, 120),
  ],
  bm359: [
    rowno, c('goodsname', '도서명', 'text', 240), c('pubname', '출판사명', 'text', 130), c('writer', '저자명', 'text', 100),
    c('price', '정가', 'money', 80), c('stock_ea', '재고', 'qty', 70), c('last_saledate', '최종판매일자', 'code', 105),
    c('last_instockdate', '최종매입일자', 'code', 105), c('last_returndate', '최종반품일자', 'code', 105), c('last_orderdate', '최종주문일자', 'code', 105),
  ],
} satisfies Record<string, Column[]>;

// ── 재고현황 (2단계 6번 묶음) ──
const stockQty = (field: string, header: string) => c(field, header, 'qty', 80, { group: '재고현황', ...sum });
const stockAmount = (field: string, header: string) => c(field, header, 'money', 105, { group: '재고금액', ...sum });
const bookHead: Column[] = [
  rowno, c('barcode', '바코드', 'code', 130), c('goodsname', '도서명', 'text', 240), c('pubname', '출판사명', 'text', 130),
  c('writer', '저자', 'text', 100), c('price', '정가', 'money', 80),
];
const bookStock: Column[] = [
  stockQty('stock_ea', '재고수량'), stockQty('return_ea', '반품예정'), stockQty('deli_ea', '납품예정'), stockQty('total_ea', '합계'),
  money('stock_money', '재고금액', undefined, 110),
];
const kindStock: Column[] = [
  stockQty('commit_ea', '위탁수량'), stockQty('sellout_ea', '매절수량'), stockQty('cashbuy_ea', '현매수량'), stockQty('return_ea', '반품예정'),
  stockQty('deli_ea', '납품예정'), stockQty('total_ea', '합계'),
  stockAmount('commit_money', '위탁금액'), stockAmount('sellout_money', '매절금액'), stockAmount('cashbuy_money', '현매금액'), stockAmount('total_money', '합계'),
];
const shares: Column[] = [
  c('ea_share', '수량', 'percent', 82, { group: '구성비', total: () => 100 }),
  c('money_share', '금액', 'percent', 82, { group: '구성비', total: () => 100 }),
];

export const STOCK_COLUMNS = {
  bm951: [...bookHead, ...bookStock],
  bm952: [rowno, bizNameCol, c('bizcode', '매입처코드', 'code', 90), ...kindStock],
  bm952_1: [...bookHead, ...bookStock, c('last_saledate', '최종판매일', 'code', 100), c('location', '위치분류', 'text', 220)],
  bm953: [rowno, c('pubname', '출판사명', 'text', 160), c('pubcode', '출판사코드', 'code', 90), ...kindStock],
  bm953_1: [...bookHead.filter((x) => x.field !== 'barcode'), ...bookStock],
  bm957: [rowno, c('kind_text', '구분', 'code', 70), c('name', '대분류명', 'text', 180), c('cate1', '분류코드', 'code', 80), ...bookStock, ...shares],
  bm957_1: [rowno, c('name', '중분류명', 'text', 180), c('cate2', '분류코드', 'code', 80), ...bookStock, ...shares],
  bm957_2: [
    rowno, c('oncate2_name', '중분류', 'text', 130), c('barcode', '바코드', 'code', 130), c('goodsname', '도서명', 'text', 240),
    c('pubname', '출판사명', 'text', 130), c('price', '정가', 'money', 80), qty('total_ea', '재고', 80), c('location', '위치분류', 'text', 220),
  ],
} satisfies Record<string, Column[]>;

// ── 재고 시제·조사·조정·로스 (2단계 7번 묶음) ──
const surveyPairs: Column[] = [['stock', '재고현황'], ['real', '실사현황'], ['differ', '차감현황']].flatMap(([k, group]) => [
  c(`${k}_ea`, '수량', 'qty', 70, { group, ...sum }),
  c(`${k}_money`, '금액', 'money', 105, { group, ...sum }),
]);
const stockCounts = [qty('stock_ea', '재고수량'), qty('return_ea', '반품예정'), qty('deli_ea', '납품예정'), qty('total_ea', '재고합계'), money('stock_money', '재고금액', undefined, 110)];
const lossValues = [c('price', '정가', 'money', 80), c('buy_rate', '(%)', 'code', 60), c('buy_cost', '매입가', 'money', 85),
  qty('stock_ea', '재고수량'), qty('silsa_quty', '실사수량'), qty('loss_quty', '로스수량'), money('loss_money', '로스금액', undefined, 105)];

export const SURVEY_COLUMNS = {
  bm956Pubs: [rowno, c('pubname', '출판사명', 'text', 170), money('stock_money', '재고금액', undefined, 120)],
  bm956Books: [rowno, c('goodsname', '도서명', 'text', 220), c('writer', '저자명', 'text', 90), c('price', '정가', 'money', 80), ...stockCounts],
  bm956Stock: [rowno, c('bizname', '매입처명', 'text', 170), c('buydiv_text', '구분', 'code', 60), c('buy_rate', '(%)', 'code', 60), c('goods_cost', '단가금액', 'money', 90), ...stockCounts],
  bm923: [rowno, c('name', '매입처·출판사명', 'text', 170), c('deci_date', '확정일자', 'code', 95), c('reg_date', '생성일자', 'code', 95), ...surveyPairs],
  bm923Lines: [rowno, c('goodsname', '도서명', 'text', 220), pubName, c('writer', '저자명', 'text', 90), c('price', '정가', 'money', 80), ...surveyPairs],
  bm931: [
    rowno, c('goodsname', '도서명', 'text', 220), pubName, c('writer', '저자명', 'text', 90), c('price', '정가', 'money', 80),
    c('deci_date', '조정일자', 'code', 95), c('check_text', '적용구분', 'code', 85), bizNameCol, c('buydiv_text', '구분', 'code', 60),
    c('buy_rate', '(%)', 'code', 60), c('buy_cost', '단가', 'money', 80), qty('stock_ea', '재고수량'), qty('real_ea', '실사수량'), qty('differ_ea', '차감수량'),
  ],
  bm977: [rowno, bizNameCol, c('goodsname', '도서명', 'text', 220), pubName, ...lossValues],
  bm978: [rowno, bizNameCol, qty('loss_quty', '로스수량', 90), money('loss_money', '로스금액', undefined, 120)],
  bm978Books: [rowno, c('goodsname', '도서명', 'text', 220), pubName, ...lossValues],
} satisfies Record<string, Column[]>;

// ── 재고추이 (2단계 8번 묶음). 한 대상을 수량·금액 두 줄로 보인다(원본) ──
const FLOW_FIELDS: [string, string][] = [
  ['prior', '전재고'], ['buy', '매입현황'], ['ret', '반품현황'], ['sale', '매출현황'], ['in', '대체입고'], ['out', '대체출고'],
  ['gift', '증정현황'], ['differ', '재고조정'], ['stock', '현재고'],
];
export const flowColumns = (head: Column[]): Column[] => [
  ...head, c('unit', '수량', 'code', 60), ...FLOW_FIELDS.map(([field, header]) => c(field, header, 'qty', 105)),
];
export const FLOW_COLUMNS = {
  bm971: flowColumns([rowno, c('name', '도서명', 'text', 240)]),
  bm972: flowColumns([rowno, c('name', '매입처명', 'text', 180)]),
  bm973: flowColumns([c('name', '일자', 'text', 110)]),
  bm974: flowColumns([c('name', '월', 'text', 90)]),
};

/**
 * 대상 한 줄(항목별 수량·금액)을 수량 줄과 금액 줄로 나눈다. `total`이 있으면 끝에 합계 두 줄을 붙인다.
 * 값이 없는 칸(일자별 표의 전일재고 줄)은 비운다
 */
export function flowPairs(rows: Row[], name: (r: Row) => string, total?: Row): Row[] {
  const pair = (r: Row, label: string, tone?: string): Row[] => [['ea', '수량'], ['money', '금액']].map(([v, unit]) => ({
    name: label, unit, ...(tone ? { tone } : {}),
    ...Object.fromEntries(FLOW_FIELDS.map(([f]) => [f, r[`${f}_${v}`] == null ? null : Number(r[`${f}_${v}`])])),
    ...(r.goodscode ? { goodscode: r.goodscode } : {}),
  }));
  return [...rows.flatMap((r) => pair(r, name(r))), ...(total ? pair(total, '합  계', 'sub') : [])];
}

/** 합계 줄: 항목은 더하고, `stock`·`prior`를 주면 그 값을 쓴다(일자·월별은 전재고와 마지막 현재고) */
export function flowTotal(rows: Row[], fixed: Row = {}): Row {
  const out: Row = {};
  for (const [f] of FLOW_FIELDS) {
    for (const v of ['ea', 'money']) out[`${f}_${v}`] = rows.reduce((a, r) => a + Number(r[`${f}_${v}`] ?? 0), 0);
  }
  return { ...out, ...fixed };
}

// ── 예금 입금현황 (3단계 1번 묶음) ──
const depositMain = (header: string, width: number): Column[] => [
  rowno, c('nickname', '지점명', 'text', 110), c('label', header, 'code', width), money('deposit_money', '합계금액', undefined, 140),
];
export const DEPOSIT_COLUMNS = {
  bm486: depositMain('계좌구분', 200),
  bm487: depositMain('적요', 180),
  bm488: depositMain('분류', 180),
  lines: [
    rowno, c('deposit_at', '입금일자', 'text', 160), c('deposit_remark', '적요', 'code', 150), money('deposit_money', '금액', undefined, 120),
    c('deposit_kind', '분류', 'code', 150),
  ],
} satisfies Record<string, Column[]>;

// ── 특판 매출 (3단계 2번 묶음) ──
const costRate = (buy: string, sales: string): Column =>
  c('rate', '(%)', 'percent', 70, { total: (t) => ratio(Number(t[buy]), Number(t[sales])) });
const moveColumns = (outLabel: string, inLabel: string): Column[] => [
  qty('out_cnt', outLabel, 85), money('out_money', '매출금액'), qty('in_cnt', inLabel, 85), money('in_money', '반입금액'), money('sales', '실매출액'),
  qty('bill_cnt', '수금건수', 85), money('bill_money', '수금액'), money('fee_money', '장부조정'),
];
const ownerColumns = (label: string, list = false): Column[] => [
  rowno, c('name', label, 'text', 180),
  c('deli_ea', '수량', 'qty', 75, { group: list ? '매출내역(정가)' : '매출내역', ...sum }),
  money('deli_money', '금액', list ? '매출내역(정가)' : '매출내역'),
  c('return_ea', '수량', 'qty', 75, { group: list ? '반입내역(정가)' : '반입내역', ...sum }),
  money('return_money', '금액', list ? '반입내역(정가)' : '반입내역'),
  ...(list ? [money('discount', '할인금액')] : []),
  c('sale_ea', '수량', 'qty', 75, { group: '실매출내역', ...sum }), money('sale_money', '금액', '실매출내역'),
  money('buy_money', '매입원가'), costRate('buy_money', 'sale_money'),
];
export const SPECIAL_COLUMNS = {
  bm451: [
    rowno, c('name', '매출처명', 'text', 180), money('pmoney', '전미수금액'), money('omoney', '매출금액'), money('imoney', '반입금액'),
    money('sales', '실매출액'), money('money1', '수금액'), money('money2', '장부조정'), money('balance', '미수금액'), money('smoney', '매출원가'),
    costRate('smoney', 'sales'),
  ],
  bm453: [c('day', '일자', 'text', 100), ...moveColumns('매출건수', '반입건수')],
  bm453Lines: [rowno, c('name', '매출처명', 'text', 160), ...moveColumns('매출수량', '반입수량')],
  bm454: [c('day', '일자(월)', 'text', 90), ...moveColumns('매출건수', '반입건수')],
  bm454Days: [c('day', '일자', 'text', 100), ...moveColumns('매출수량', '반입수량')],
  bm455: ownerColumns('매입처명'),
  bm456: ownerColumns('매출처명', true),
  bm457: ownerColumns('출판사명'),
  bm458: [rowno, c('goodsname', '도서명', 'text', 240), c('pubname', '출판사명', 'text', 130), c('price', '정가', 'money', 80), qty('deli_ea', '수량')],
  bm458Lines: [
    rowno, c('complete_date', '매출일자', 'text', 95), c('name', '매출처명', 'text', 150), c('price', '정가', 'money', 80),
    c('offerrate', '매출율', 'code', 65), c('offercost', '매출단가', 'money', 85), qty('deli_ea', '매출수량'), money('deli_money', '매출금액'),
    qty('return_ea', '반입수량'), money('return_money', '반입금액'),
  ],
} satisfies Record<string, Column[]>;

// ── 특판 집계·잔액·원장 (3단계 3번 묶음) ──
const inGroup = (group: string, field: string, header: string) => money(field, header, group, 105);
const flowOf = (p: string, group: string): Column[] => [
  inGroup(group, `${p}_out`, '매출금액'), inGroup(group, `${p}_in`, '반입금액'), inGroup(group, `${p}_sales`, '실매출액'),
  inGroup(group, `${p}_paid`, '수금액'), inGroup(group, `${p}_fee`, '조정금액'),
];
/** 합계 줄을 서버가 만드는 표(잔액이 이어져 열 합계를 낼 수 없음) */
const plain = (field: string, header: string) => c(field, header, 'money', 110);
export const LEDGER_COLUMNS = {
  bm459: [
    rowno, c('name', '매출처명', 'text', 180), inGroup('(년)매출내역', 'prev', '전년미수금'), ...flowOf('y', '(년)매출내역'),
    inGroup('(년)매출내역', 'balance', '미수금액'), ...flowOf('m', '(월)매출내역'),
  ],
  bm461: [
    rowno, c('name', '매출처명', 'text', 180), money('prev', '전잔액'), money('out_money', '매출금액'), money('in_money', '반입금액'),
    money('sales', '실매출액'), money('paid', '수금액'), money('fee', '장부조정'), money('balance', '현잔액'),
  ],
  bm460: [
    c('month', '일자(월)', 'code', 80), plain('prev', '전월잔액'), plain('out_money', '매출금액'), plain('in_money', '반입금액'),
    plain('paid', '수금액'), plain('fee', '장부조정'), plain('balance', '금월잔액'),
  ],
  bm452: [
    c('day', '일자', 'code', 100), c('description', '도서명(외)', 'text', 260), plain('out_money', '매출금액'), plain('in_money', '반입금액'),
    plain('paid', '수금액'), plain('fee', '장부조정'), plain('balance', '현잔액'),
  ],
} satisfies Record<string, Column[]>;

// ── 특판 진행현황 (3단계 4번 묶음) ──
const slipHead = (dateLabel: string, rateLabel: string, amounts: Column[], stateLabel: string, numberLabel: string): Column[] => [
  rowno, c('name', '매출처명', 'text', 170), c('slip_date', dateLabel, 'code', 95), c('biz_offerrate', rateLabel, 'code', 70), ...amounts,
  c('state_text', stateLabel, 'code', 85), c('no', numberLabel, 'code', 125), c('memo', '비고', 'text', 200),
];
const slipBook = (label: string, rateLabel: string, amounts: Column[]): Column[] => [
  rowno, c('goodsname', label, 'text', 240), c('pubname', '출판사명', 'text', 130), c('writer', '저자명', 'text', 90), c('price', '정가', 'money', 80),
  c('offerrate', rateLabel, 'code', 65), c('offercost', '단가', 'money', 85), ...amounts,
];
const deliveryQty = [qty('deli_ea', '매출수량'), qty('summary_ea', '집책수량'), money('amount', '매출금액')];
export const SLIP_COLUMNS = {
  bm410: slipHead('작성일자', '견적율', [money('totalmoney', '견적금액')], '견적상태', '견적번호'),
  bm410Lines: slipBook('도서명', '견적율', [qty('ea', '수량'), money('amount', '견적금액')]),
  bm415: slipHead('작성일자', '매출율', [money('out_totalmoney', '매출금액')], '납품상태', '납품번호'),
  bm415Lines: slipBook('도서명', '매출율', deliveryQty),
  bm450: slipHead('작성일자', '매출율', [money('out_totalmoney', '매출금액'), money('in_totalmoney', '반입금액')], '납품상태', '납품번호'),
  bm450Lines: slipBook('도서명', '매출율', [...deliveryQty, money('supply', '공급가액'), money('vat', '부가세액')]),
  bm419: slipHead('반입일자', '매출율', [money('in_totalmoney', '반입금액')], '반입상태', '납품번호'),
  bm419Lines: slipBook('상품명', '매출율', [qty('deli_ea', '수량'), money('amount', '반입금액')]),
  bm423: [
    rowno, c('name', '매출처명', 'text', 180), c('bill_date', '수금일자', 'code', 95), money('cash_money', '현금'), money('online_money', '무통장'),
    money('card_money', '카드'), money('coupon_money', '교환권'), money('dc_money', '할인금액'), money('fee', '장부조정'), c('memo', '비고', 'text', 220),
  ],
} satisfies Record<string, Column[]>;

// ── 지불 목록·일보·월보 (3단계 5번 묶음) ──
const paid: Column[] = [money('cash_money', '수시지불'), money('draft_money', '지불공제'), money('online_money', '정기지불'), money('total', '지불합계')];
const adjusted: Column[] = [money('settle_money', '장부조정'), money('account_money', '장부대조')];
const payByTime = (header: string): Column[] => [c('day', header, 'text', 100), qty('bizcnt', '매입처수', 85), ...paid, ...adjusted];
const fixed = (field: string, header: string) => money(field, header, '지불확정금액', 110);
const planMoney = (field: string, header: string, group?: string) => money(field, header, group, 105);
export const PAY_COLUMNS = {
  bm713: [
    rowno, c('name', '매입처명', 'text', 180), fixed('co_ca_fixedmoney', '위탁/현금'), fixed('co_dr_fixedmoney', '위탁/어음'),
    fixed('ca_ca_fixedmoney', '현매/현금'), fixed('ca_dr_fixedmoney', '현매/어음'), fixed('sum_money', '합계'),
  ],
  bm7113: [
    c('pay_text', '지불형태', 'code', 85), c('bizname', '매입처명', 'text', 170), planMoney('limit_money', '한도금액'), planMoney('guaranty_money', '보증금액'),
    planMoney('buy', '총매입액'), planMoney('ret', '반품금액'), planMoney('net', '순매입액'), planMoney('opening', '기초잔액'), planMoney('closing', '기말잔액'),
    planMoney('prev_stock', '기초재고'), planMoney('stock', '기말재고'), planMoney('sale_cost', '매출원가'), planMoney('sale_list', '총매출금액(판매가)'),
    planMoney('due', '지불예정'), planMoney('gap', '공간금액'), planMoney('paid', '지불금액'),
    ...([['ca', '현매'], ['co', '위탁'], ['se', '매절']] as const).flatMap(([k, group]) => [
      planMoney(`${k}_buy`, '매입', group), planMoney(`${k}_sale`, '매출', group), planMoney(`${k}_stock`, '재고', group),
    ]),
    c('bizcode', '코드', 'code', 80), c('biz_no', '사업자번호', 'code', 110),
  ],
  bm755: payByTime('일자(일)'),
  bm755Lines: [rowno, c('bizname', '매입처명', 'text', 180), ...paid, ...adjusted],
  bm756: payByTime('일자(월)'),
  bm753: [
    rowno, c('branchname', '지점명', 'text', 90), c('bizname', '매입처명', 'text', 170), c('bizcode', '코드', 'code', 80),
    money('cash_money', '수시지불', '지불구분'), money('draft_money', '지불공제', '지불구분'), money('online_money', '정기지불', '지불구분'),
    money('total', '합계금액', '지불구분'), money('settle_money', '장부조정'), money('account_money', '대조금액'),
  ],
  bm753Lines: [rowno, c('day', '지불일자', 'text', 95), ...paid, ...adjusted, c('memo', '지불내역', 'text', 240)],
  // 3단계 6번 묶음. 758의 합계 줄은 서버가 만든다
  bm758: [
    c('month', '일자(월)', 'code', 95), money('buy', '매입금액'), money('ret', '반품금액'), money('paid', '지불금액'), money('settle', '장부조정'),
    money('account', '장부대조'), money('balance', '금월잔액'), money('cashbuy', '현금매입'), money('sale', '판매금액'), money('stock', '재고금액'),
  ],
  bm759: [
    rowno, c('bizname', '매입처명', 'text', 180), money('left_money', '전년잔액', '(년)거래현황'), money('y_buy', '매입금액', '(년)거래현황'),
    money('y_ret', '반품금액', '(년)거래현황'), money('y_paid', '지불금액', '(년)거래현황'), money('y_adjust', '조정+대조', '(년)거래현황'),
    money('balance', '현잔액', '(년)거래현황'), money('buy', '매입금액', '(월)거래현황'), money('ret', '반품금액', '(월)거래현황'),
    money('paid', '지불금액', '(월)거래현황'), money('adjust', '조정+대조', '(월)거래현황'),
  ],
} satisfies Record<string, Column[]>;

// ── 거래원장 (3단계 7번 묶음). 전월잔액·합계 줄은 서버가 만든다 ──
const balanceColumn: Column = c('balance', '잔액', 'money', 120, { total: 'last' });
const moved: Column[] = [
  money('buy1', '위탁', '매입금액'), money('buy2', '현매', '매입금액'), money('ret', '반품금액'), money('paid', '지불금액'),
  money('settle', '장부조정'), money('account', '장부대조'),
];
const payParts = ([['co', '위탁지불내역'], ['ca', '현매지불내역']] as const).flatMap(([k, group]) =>
  ([['ca', '현금'], ['dr', '어음'], ['on', '송금']] as const).map(([m, header]) => money(`${k}_${m}_decisionmoney`, header, group)));
export const LEDGER2_COLUMNS = {
  daily: [c('day', '일자', 'code', 100), ...moved, balanceColumn, c('memo', '비고', 'text', 100)],
  branches: [c('branchname', '지점명', 'text', 100), ...moved, c('memo', '비고', 'text', 100)],
  slips: [
    c('no', 'No', 'code', 55), c('day', '거래일자', 'code', 100), c('rec', 'Rec', 'code', 60), c('kind', '구분', 'code', 60),
    c('remark', '적요', 'text', 230), qty('qty', '부수', 70), money('buy', '매입금액'), money('ret', '반품금액'), money('paid', '지불금액'),
    money('settle', '장부조정'), money('account', '장부대조'), balanceColumn,
  ],
  pays: [rowno, c('day', '지불일자', 'text', 100), ...payParts, money('total', '합계'), c('memo', '지불내역', 'text', 220)],
} satisfies Record<string, Column[]>;

// ── 잔액 추이 (3단계 8번 묶음). 전월잔액·합계 줄은 서버가 만든다 ──
const trend: Column[] = [
  money('buy', '매입현황'), money('ret', '반품현황'), money('paid', '지불현황'), money('settle', '장부조정현황'), money('account', '장부대조현황'),
];
const nowBalance: Column = c('balance', '현잔액', 'money', 130);
export const BALANCE_COLUMNS = {
  bm772: [rowno, c('bizname', '매입처명', 'text', 180), money('left_money', '전잔액'), ...trend, money('right_money', '현잔액')],
  bm773: [c('no', 'No', 'code', 55), c('day', '일자', 'code', 110), ...trend, nowBalance],
  bm774: [c('day', '일자(월)', 'code', 110), ...trend, nowBalance],
  bm774Days: [c('day', '일자', 'code', 110), ...trend, nowBalance],
  buyBiz: [rowno, c('bizname', '매입처명', 'text', 200), qty('ea', '매입수량', 100), money('money', '매입금액', undefined, 130)],
  returnBiz: [rowno, c('bizname', '매입처명', 'text', 200), qty('ea', '반품수량', 100), money('money', '반품금액', undefined, 130)],
  settles: [
    rowno, c('bizname', '매입처명', 'text', 180), c('settle_date', '조정일자', 'text', 100), c('reg_date', '등록일자', 'text', 100),
    money('money', '조정금액'), c('memo', '조정내역', 'text', 280),
  ],
  compares: [
    rowno, c('bizname', '매입처명', 'text', 170), c('compare_date', '대조일자', 'code', 100), c('account_date', '장부일자', 'code', 100),
    c('dd_name', '담당자', 'text', 90), c('biz_name', '매입처 담당자', 'text', 100), money('dd_account_money', '대조금액'),
    money('biz_account_money', '매입처 대조금액', undefined, 125), money('dd_settle_money', '조정금액'),
    money('biz_settle_money', '매입처 조정금액', undefined, 125), c('memo', '조정내역', 'text', 220),
  ],
} satisfies Record<string, Column[]>;

// ── 장부대조·조정 (3단계 9번 묶음) ──
const bizTitle = c('bizname', '매입처명', 'text', 170);
export const ADJUST_COLUMNS = {
  bm709: [
    rowno, bizTitle, c('settle_date', '조정일자', 'code', 100), c('reg_date', '등록일자', 'code', 100), money('money', '조정금액'),
    c('memo', '조정내역', 'text', 280),
  ],
} satisfies Record<string, Column[]>;
/** uBM706: 담당자·금액의 왼쪽 열 머리글은 고른 지점의 약칭(원본) */
export const compareColumns = (branch: string): Column[] => [
  rowno, bizTitle, c('compare_date', '대조일자', 'code', 100), c('account_date', '장부일자', 'code', 100),
  c('dd_name', branch, 'text', 90, { group: '담당자' }), c('biz_name', '매입처', 'text', 90, { group: '담당자' }),
  money('dd_account_money', branch, '대조금액'), money('biz_account_money', '매입처', '대조금액'),
  money('dd_settle_money', branch, '조정금액'), money('biz_settle_money', '매입처', '조정금액'), c('memo', '조정내역', 'text', 220),
];

/** 매입처별 수불현황: 합계·위탁·매절·현매 묶음마다 매입과 반품(2026-12-24 요청한 순서) */
/** 수불현황의 금액 열: 합계·위탁·매절·현매 묶음마다 매입과 반품 */
const INOUT_AMOUNTS: Column[] = ([['total', '합계'], ['commit', '위탁'], ['sellout', '매절'], ['cashbuy', '현매']] as const).flatMap(([k, kind]) =>
  ([['buy', '매입'], ['ret', '반품']] as const).flatMap(([side, word]) => [
    c(`${side}_${k}_ea`, `${word}수량`, 'qty', 85, { group: `${kind} 현황`, ...sum }),
    c(`${side}_${k}_money`, `${word}금액`, 'money', 105, { group: `${kind} 현황`, highlight: side === 'buy', ...sum }),
  ]));
const inoutColumns = (...head: Column[]): Column[] => [...head, ...INOUT_AMOUNTS];
export const INOUT_COLUMNS: Column[] = inoutColumns(
  rowno, c('branchname', '지점명', 'text', 90), c('bizname', '매입처명', 'text', 170), c('bizcode', '코드', 'code', 70),
);
const oneBranchColumns = new WeakMap<Column[], Column[]>();
/** 현황의 열: 지점 하나를 조회하면 지점명이 모두 같아 뺀다. 전 지점이면 그대로(2026-12-26 요청) */
export function branchColumns(columns: Column[], branch: string): Column[] {
  if (branch === ALL_BRANCHES) return columns;
  let one = oneBranchColumns.get(columns);
  if (!one) oneBranchColumns.set(columns, (one = columns.filter((x) => x.header !== '지점명')));
  return one;
}
/** 출판사·분류(대·중)·도서·일보·월보의 수불현황(2026-12-26 요청) */
export const INOUT2_COLUMNS = {
  bm2991: inoutColumns(rowno, c('branchname', '지점명', 'text', 90), c('pubname', '출판사명', 'text', 170), c('pubcode', '코드', 'code', 70)),
  bm2992: inoutColumns(rowno, c('name', '대분류명', 'text', 180)),
  bm2992Sub: inoutColumns(rowno, c('name', '중분류명', 'text', 180)),
  bm2993: inoutColumns(rowno, c('goodsname', '도서명', 'text', 240), c('pubname', '출판사명', 'text', 130), c('price', '정가', 'money', 80)),
  bm2994: inoutColumns(c('reg_date', '일자(일)', 'text', 95)),
  bm2995: inoutColumns(c('reg_date', '일자(월)', 'text', 95)),
} satisfies Record<string, Column[]>;

/** uBM757·761: 매입처가 행, 합계와 지점마다 (매입 또는 매출)·지불·(%). (%)는 지불 ÷ 기준 금액, 하나라도 0이면 0 */
export function ratioPivot(long: Row[], word: string): { columns: Column[]; rows: Row[] } {
  const branches = new Map<string, string>();
  const rows = new Map<string, Row>();
  for (const r of long) {
    const branch = String(r.branchcode);
    branches.set(branch, String(r.branchname));
    const row = rows.get(String(r.bizcode)) ?? { bizcode: r.bizcode, bizname: r.bizname };
    for (const key of ['', branch]) {
      row[`b${key}`] = Number(row[`b${key}`] ?? 0) + Number(r.base);
      row[`p${key}`] = Number(row[`p${key}`] ?? 0) + Number(r.paid);
    }
    rows.set(String(r.bizcode), row);
  }
  const keys = ['', ...[...branches.keys()].sort()];
  for (const row of rows.values()) {
    for (const key of keys) {
      row[`b${key}`] ??= 0;
      row[`p${key}`] ??= 0;
      row[`r${key}`] = ratio(Number(row[`p${key}`]), Number(row[`b${key}`]));
    }
  }
  const columns: Column[] = [c('bizname', '매입처명', 'text', 170), ...keys.flatMap((key) => {
    const group = key ? branches.get(key)! : '합계';
    return [
      c(`b${key}`, `${word}금액`, 'money', 110, { group, ...sum }),
      c(`p${key}`, '지불금액', 'money', 110, { group, ...sum }),
      c(`r${key}`, '(%)', 'percent', 70, { group, total: (t: Row) => ratio(Number(t[`p${key}`]), Number(t[`b${key}`])) }),
    ];
  })];
  return { columns, rows: [...rows.values()] };
}

/** uBM954·955: 매입처·출판사가 행, 지점마다 수량·금액. 열은 재고가 있는 지점 */
export function stockPivot(long: Row[], word: string): { columns: Column[]; rows: Row[] } {
  const branches = new Map<string, string>();
  const rows = new Map<string, Row>();
  for (const r of long) {
    const branch = String(r.branchcode);
    branches.set(branch, String(r.branchname ?? branch));
    const row = rows.get(String(r.code)) ?? { code: r.code, name: r.name };
    row[`q${branch}`] = Number(row[`q${branch}`] ?? 0) + Number(r.ea);
    row[`m${branch}`] = Number(row[`m${branch}`] ?? 0) + Number(r.money);
    rows.set(String(r.code), row);
  }
  const codes = [...branches.keys()].sort();
  for (const row of rows.values()) {
    for (const branch of codes) {
      row[`q${branch}`] ??= 0;
      row[`m${branch}`] ??= 0;
    }
  }
  const columns: Column[] = [
    rowno, c('name', `${word}명`, 'text', 170), c('code', `${word}코드`, 'code', 90),
    ...codes.flatMap((branch) => [
      c(`q${branch}`, '수량', 'qty', 85, { group: branches.get(branch), ...sum }),
      c(`m${branch}`, '금액', 'money', 105, { group: branches.get(branch), ...sum }),
    ]),
  ];
  return { columns, rows: [...rows.values()] };
}

/** uBM294·298(반품은 394·398): 도서별 수량을 지점 열로. 열은 운영 중인 지점 전체(원본은 9곳 고정) */
export const buyByBranchColumns = (branches: { code: string; name: string }[], group = '매입현황'): Column[] => [
  rowno, goodsName, pubName, c('writer', '저자명', 'text', 100), c('price', '정가', 'money', 80),
  c('buydiv_text', '구분', 'code', 60), c('buy_rate', '(%)', 'code', 60), c('buy_cost', '단가', 'money', 80),
  ...branches.map((b) => c(`b${b.code}`, b.name, 'qty', 80, { group, ...sum })),
  c('total', '합계', 'qty', 80, { group, ...sum }),
];

/** uBM258: 매입처가 행, 지점마다 정가금액·단가금액·(%). (%)는 단가 ÷ 정가 */
export function averagePivot(long: Row[]): { columns: Column[]; rows: Row[] } {
  const branches = new Map<string, string>();
  const rows = new Map<string, Row>();
  for (const r of long) {
    const code = String(r.branchcode);
    branches.set(code, String(r.branchname));
    const row = rows.get(String(r.bizcode)) ?? { bizcode: r.bizcode, bizname: r.bizname };
    row[`p${code}`] = Number(row[`p${code}`] ?? 0) + Number(r.list_amount);
    row[`c${code}`] = Number(row[`c${code}`] ?? 0) + Number(r.cost_amount);
    rows.set(String(r.bizcode), row);
  }
  const codes = [...branches.keys()].sort();
  for (const row of rows.values()) {
    for (const code of codes) {
      row[`p${code}`] ??= 0;
      row[`c${code}`] ??= 0;
      row[`r${code}`] = ratio(Number(row[`c${code}`]), Number(row[`p${code}`]));
    }
  }
  const columns: Column[] = [c('bizname', '매입처명', 'text', 170), ...codes.flatMap((code) => {
    const group = branches.get(code)!;
    return [
      c(`p${code}`, '정가금액', 'money', 110, { group, ...sum }),
      c(`c${code}`, '단가금액', 'money', 110, { group, ...sum }),
      c(`r${code}`, '(%)', 'percent', 65, { group, total: (t: Row) => ratio(Number(t[`c${code}`]), Number(t[`p${code}`])) }),
    ];
  })];
  return { columns, rows: [...rows.values()] };
}

/** 거래처현황(uBM135)과 공지사항(uBM123) */
const vendorColumns: Column[] = [
  rowno, c('bizcode', '거래처코드', 'code', 100), c('name', '거래처명', 'text', 200), c('ceo', '대표자명', 'text', 100),
  c('tel1', '전화번호', 'text', 130), c('fax', '팩스번호', 'text', 130), c('manager', '담당자', 'text', 90),
  c('buy_rate', '(%)', 'code', 60), c('biz_div', '거래구분', 'code', 90), c('memo', '비고', 'text', 160),
];
export const BASIC_COLUMNS = {
  bm135: vendorColumns,
  bm135Excel: [...vendorColumns, c('addr', '주소', 'text', 300), c('post', '우편번호', 'text', 90)],
  bm123: [
    rowno, c('noti_caption', '공지사항', 'text', 280), c('from_date', '시작일자', 'code', 100), c('to_date', '종료일자', 'code', 100),
    c('reg_date', '등록일자', 'code', 100), c('emp_name', '등록자', 'text', 90),
  ],
  replies: [rowno, c('emp_name', '등록자', 'code', 90), c('reg_date', '등록일자', 'code', 100), c('noti_reply', '댓글내용', 'text', 420)],
} satisfies Record<string, Column[]>;

/** 베스트셀러(uBM531~533). 533에는 발행일자가 없다 */
const bestColumnsAll: Column[] = [
  c('ranking', '순위', 'code', 60), c('barcode', 'ISBN', 'code', 130), c('goodsname', '도서명', 'text', 280),
  c('pubname', '출판사명', 'text', 140), c('writer', '저자명', 'text', 120), c('price', '정가', 'money', 90),
  c('pub_date', '발행일자', 'code', 100), c('sale_ea', '판매수량', 'qty', 90), c('oncate1_name', '대분류명', 'text', 110),
  c('oncate2_name', '중분류명', 'text', 110),
];
export const BEST_COLUMNS = {
  bm531: bestColumnsAll,
  bm532: bestColumnsAll,
  bm533: bestColumnsAll.filter((x) => x.field !== 'pub_date'),
} satisfies Record<string, Column[]>;

/** 주문(uBM166~168) */
const orderGoods: Column[] = [c('goodsname', '도서명', 'text', 260), c('pubname', '출판사명', 'text', 130), c('writer', '저자명', 'text', 110)];
const plannedTail: Column[] = [c('price', '정가', 'money', 90), c('bizname', '매입처명', 'text', 160), c('goods_ea', '주문', 'qty', 70), c('method', '주문방법', 'code', 100)];
export const ORDER_COLUMNS = {
  bm166: [rowno, ...orderGoods, ...plannedTail],
  // 원본 엑셀은 숨은 표를 내보내며 바코드가 앞에 붙는다
  bm166Excel: [rowno, c('barcode', '바코드', 'code', 130), ...orderGoods, ...plannedTail],
  bm167: [rowno, c('bizcode', '코드', 'code', 80), c('bizname', '매입처명', 'text', 200)],
  lines: [
    rowno, ...orderGoods, c('kind', '구분', 'code', 60), c('buydiv', '매입구분', 'code', 80), c('goods_ea', '수량', 'qty', 70, sum),
    c('ename', '작성자', 'text', 90), c('note', '비고', 'code', 90),
  ],
  bm168: [
    rowno, c('bizname', '매입처명', 'text', 160), c('order_date', '주문일자', 'code', 100), c('fax_date', '확정일자', 'code', 100), ...orderGoods,
    c('special', '구분', 'code', 60), c('goods_ea', '주문', 'qty', 70), c('instock_ea', '입고', 'qty', 70), c('method', '주문방법', 'code', 100),
  ],
} satisfies Record<string, Column[]>;

/** (물류)주문예정현황(2) uBM982: 도서 × 매입처, 지점이 열 */
export const planByBranchColumns = (branches: { code: string; name: string }[]): Column[] => [
  rowno, c('goodsname', '도서명', 'text', 240), c('pubname', '출판사명', 'text', 130), c('price', '정가', 'money', 90),
  c('bizname', '매입처명', 'text', 150),
  ...branches.filter((b) => b.code !== '200').map((b) => c(`b${b.code}`, b.name, 'qty', 90, sum)),
  c('ea_sum', '합계', 'qty', 90, sum),
];

/** 물류관리(985~987, 811, 851~854) */
const itemHead: Column[] = [c('goodsname', '도서명', 'text', 240), c('pubname', '출판사명', 'text', 130)];
const qtyMoney: Column[] = [c('ea', '수량', 'qty', 80, sum), c('money', '금액', 'money', 110, sum)];
const itemTail: Column[] = [c('buydiv', '구분', 'code', 60), c('price', '정가', 'money', 80), c('buy_rate', '(%)', 'code', 60), c('buy_cost', '단가', 'money', 80), ...qtyMoney];
const byWay = <T>(make: (date: Column) => T) => ({ '1': make(c('put_date', '입고일자', 'code', 100)), '2': make(c('put_date', '출고일자', 'code', 100)) });
const divColumns = (field: string, header: string): Column[] => [
  c(`${field}_ea`, '수량', 'qty', 70, { group: header, ...sum }), c(`${field}_money`, '금액', 'money', 100, { group: header, ...sum }),
];
const slipNo = [c('intra_no', '전표번호', 'code', 130), c('kind_name', '구분', 'code', 60)];
export const LOGIS_COLUMNS = {
  bm986: [rowno, c('bizcode', '코드', 'code', 80), c('bizname', '매입처명', 'text', 180)],
  asked: [rowno, c('branchname', '의뢰지점', 'text', 100), ...itemHead, c('writer', '저자명', 'text', 110), c('price', '정가', 'money', 90), c('goods_ea', '주문수량', 'qty', 90, sum)],
  bm987: [rowno, c('bizname', '매입처명', 'text', 170), c('reg_date', '반품일자', 'code', 100), c('money', '반품금액', 'money', 110, sum), c('kind', '구분', 'code', 90)],
  returnLines: [
    rowno, ...itemHead, c('writer', '저자명', 'text', 100), c('price', '정가', 'money', 80), c('buy_rate', '(%)', 'code', 60),
    c('return_cost', '단가', 'money', 80), c('return_ea', '수량', 'qty', 70, sum), c('amount', '반품금액', 'money', 110, sum),
  ],
  bm811: [
    rowno, c('req_date', '의뢰일자', 'code', 100), c('barcode', '바코드', 'code', 130), ...itemHead, c('writer', '저자명', 'text', 110),
    c('price', '정가', 'money', 80), c('req_ea', '의뢰수량', 'qty', 90, sum), c('state', '구분', 'code', 70),
  ],
  bm851: [rowno, c('name', '매입처명', 'text', 180), ...qtyMoney],
  bm852: [rowno, c('name', '출판사명', 'text', 180), ...qtyMoney],
  bm854: [rowno, c('name', '도서명', 'text', 240), ...qtyMoney],
  bm853: byWay((date) => [rowno, date, ...slipNo, ...qtyMoney, c('decided', '확정', 'code', 60)]),
  slips: byWay((date) => [
    rowno, date, ...slipNo, ...divColumns('co', '위탁'), ...divColumns('se', '매절'), ...divColumns('ca', '현매'),
    c('ea', '수량', 'qty', 70, { group: '합계', ...sum }), c('money', '금액', 'money', 110, { group: '합계', ...sum }),
  ]),
  intraLines: [rowno, ...itemHead, ...itemTail],
  slipItems: [rowno, ...itemHead, c('bizname', '매입처명', 'text', 140), ...itemTail],
  goodsLines: byWay((date) => [rowno, date, ...slipNo, c('bizname', '매입처명', 'text', 140), ...itemTail]),
};

export const SCREENS = {
  bm985: { progId: '9805', title: '(물류)주문의뢰현황(1)' },
  bm986: { progId: '9806', title: '주문의뢰현황(2)' },
  bm987: { progId: '9807', title: '물류-반품예정현황' },
  bm811: { progId: '8111', title: '출고의뢰현황' },
  bm851: { progId: '8501', title: '매입처별 내부업무현황' },
  bm852: { progId: '8502', title: '출판사별 내부업무현황' },
  bm853: { progId: '8503', title: '전표별 내부업무현황' },
  bm854: { progId: '8504', title: '도서별 내부업무현황' },
  bm981: { progId: '9801', title: '(물류)주문예정현황(1)' },
  bm982: { progId: '9802', title: '(물류)주문예정현황(2)' },
  bm983: { progId: '9803', title: '주문현황관리(1)' },
  bm166: { progId: '1267', title: '주문예정현황' },
  bm167: { progId: '1268', title: '전송실패현황' },
  bm168: { progId: '1269', title: '주문현황' },
  bm531: { progId: '4531', title: '베스트셀러 - 전체' },
  bm532: { progId: '4532', title: '베스트셀러 - 분류별' },
  bm533: { progId: '4533', title: '베스트셀러 - 독자' },
  bm135: { progId: '1009', title: '매입거래처현황' },
  bm123: { progId: '1023', title: '공지사항' },
  bm951: { progId: '9501', title: '도서별 재고현황' },
  bm952: { progId: '9502', title: '매입처별 재고현황' },
  bm953: { progId: '9503', title: '출판사별 재고현황' },
  bm957: { progId: '9507', title: '분류별 재고현황' },
  bm954: { progId: '9504', title: '매입처별 재고시제현황' },
  bm955: { progId: '9505', title: '출판사별 재고시제현황' },
  bm956: { progId: '9506', title: '주매입처 재고시제현황' },
  bm923: { progId: '9023', title: '재고조사 현황' },
  bm931: { progId: '9031', title: '재고조정현황' },
  bm977: { progId: '9711', title: '도서별 재고로스현황' },
  bm971: { progId: '9701', title: '상품별 재고추이현황' },
  bm972: { progId: '9702', title: '매입처별 재고추이현황' },
  bm973: { progId: '9703', title: '일자별 재고추이현황' },
  bm974: { progId: '9704', title: '월별 재고추이현황' },
  bm978: { progId: '9712', title: '매입처별 로스현황' },
  bm486: { progId: '6286', title: '계좌별 입금현황' },
  bm487: { progId: '6287', title: '적요별 입금현황' },
  bm488: { progId: '6288', title: '분류별 입금현황' },
  bm713: { progId: '7113', title: '지불확정금액현황' },
  bm7113: { progId: '7153', title: '지불예정조회' },
  bm755: { progId: '7505', title: '지불일보' },
  bm756: { progId: '7506', title: '지불월보' },
  bm753: { progId: '7503', title: '매입처별 지불현황' },
  bm757: { progId: '7507', title: '매입대비 지불현황' },
  bm758: { progId: '7508', title: '매입처별 잔액현황' },
  bm759: { progId: '7509', title: '거래집계현황' },
  bm761: { progId: '7511', title: '매출대비 지불현황' },
  bm751: { progId: '7501', title: '매입처별 거래원장' },
  bm760: { progId: '7510', title: '매입처별 상세 거래원장' },
  bm752: { progId: '7502', title: '매입처별 통합원장' },
  bm772: { progId: '7702', title: '매입처별 잔액추이현황' },
  bm773: { progId: '7703', title: '일자별 잔액추이현황' },
  bm774: { progId: '7704', title: '월별 잔액추이현황' },
  bm706: { progId: '7106', title: '장부대조현황' },
  bm709: { progId: '7109', title: '장부조정현황' },
  bm410: { progId: '6201', title: '견적현황' },
  bm415: { progId: '6206', title: '납품대기현황' },
  bm450: { progId: '6250', title: '납품완료현황' },
  bm419: { progId: '6210', title: '특판 반입현황' },
  bm423: { progId: '6213', title: '특판 수금현황' },
  bm451: { progId: '6251', title: '기간별 매출현황' },
  bm452: { progId: '6252', title: '매출처별 거래원장' },
  bm459: { progId: '6259', title: '매출집계현황' },
  bm460: { progId: '6260', title: '매출처/월별 잔액현황' },
  bm461: { progId: '6261', title: '외상매출현황' },
  bm453: { progId: '6253', title: '매출일보' },
  bm454: { progId: '6254', title: '매출월보' },
  bm455: { progId: '6255', title: '매입처별 매출현황' },
  bm456: { progId: '6256', title: '매출처별 매출현황' },
  bm457: { progId: '6257', title: '출판사별 매출현황' },
  bm458: { progId: '6258', title: '상품별 매출현황' },
  bm251: { progId: '6011', title: '매입처별 매입현황' },
  bm351: { progId: '6111', title: '매입처별 반품현황' },
  bm391: { progId: '6191', title: '매입처별 반품현황(II)' },
  bm395: { progId: '6195', title: '출판사별 반품현황(II)' },
  bm353: { progId: '6113', title: '분류별 반품현황' },
  bm358: { progId: '6118', title: '반품평균현황' },
  bm355: { progId: '6115', title: '전표별 반품현황' },
  bm359: { progId: '6119', title: '장기미판매현황' },
  bm352: { progId: '6112', title: '출판사별 반품현황' },
  bm354: { progId: '6114', title: '도서별 반품현황' },
  bm356: { progId: '6116', title: '반품일보' },
  bm357: { progId: '6117', title: '반품월보' },
  bm291: { progId: '6091', title: '매입처별 매입현황(II)' },
  // 원본에 없는 새 화면. 프로그램 번호가 없어 모든 직원에게 연다
  bm299: { progId: '', title: '매입처별 수불현황' },
  bm2991: { progId: '', title: '출판사별 수불현황' },
  bm2992: { progId: '', title: '분류별 수불현황' },
  bm2993: { progId: '', title: '도서별 수불현황' },
  bm2994: { progId: '', title: '수불일보' },
  bm2995: { progId: '', title: '수불월보' },
  bm295: { progId: '6095', title: '출판사별 매입현황(II)' },
  bm253: { progId: '6013', title: '분류별 매입현황' },
  bm258: { progId: '6018', title: '매입평균현황' },
  bm252: { progId: '6012', title: '출판사별 매입현황' },
  bm254: { progId: '6014', title: '도서별 매입현황' },
  bm255: { progId: '6015', title: '전표별 매입현황' },
  bm256: { progId: '6016', title: '매입일보' },
  bm257: { progId: '6017', title: '매입월보' },
  bm151: { progId: '4101', title: '매입처별 판매현황' },
  bm152: { progId: '4102', title: '출판사별 판매현황' },
  bm651: { progId: '4111', title: '매입처별 판매현황(II)' },
  bm654: { progId: '4112', title: '출판사별 판매현황(II)' },
  bm659: { progId: '4115', title: '상품별 판매현황' },
  bm660: { progId: '4116', title: '상품별/일자별 판매현황' },
  bm661: { progId: '4117', title: '매입처별 집계현황' },
  bm551: { progId: '4201', title: '매장별 정산현황' },
  bm552: { progId: '4202', title: '포스별 정산현황' },
  bm553: { progId: '4203', title: '시간대별 집계현황' },
  bm554: { progId: '4204', title: '시간대별 판매현황' },
  bm555: { progId: '4205', title: '일자별 집계현황' },
  bm556: { progId: '4206', title: '매가변경현황' },
  bm557: { progId: '4207', title: '판매취소현황' },
  bm558: { progId: '4208', title: '판매반입현황' },
  bm559: { progId: '4209', title: '임시판매현황' },
  bm571: { progId: '4401', title: '매장별 정산현황(1)' },
  bm572: { progId: '4402', title: '포스별 정산현황' },
  bm573: { progId: '4403', title: '매장별 정산현황(2)' },
  bm574: { progId: '4404', title: '시간대별 정산현황' },
  bm575: { progId: '4405', title: '포스별 신용거래현황' },
  bm560: { progId: '4520', title: '지점별/시간대별 매출분석' },
  bm561: { progId: '4521', title: '분류별/지점별 매출분석' },
  bm1011: { progId: '6601', title: '기간별 결재방법별 현황' },
  bm1012: { progId: '6602', title: '기간별 상품분류별 현황' },
  bm1013: { progId: '6603', title: '결재방법/영업분석 - 일자별' },
  bm1015: { progId: '6605', title: '결재방법/영업분석 - 월별' },
  bm1014: { progId: '6604', title: '상품분류/영업분석 - 일자별' },
  bm1016: { progId: '6606', title: '상품분류/영업분석 - 월별' },
  bm1023: { progId: '6613', title: '대분류/영업분석 - 기간별' },
  bm581: { progId: '4501', title: '지점별/매입처별 매출분석' },
  bm598: { progId: '4518', title: '매입처별/지점별 매출분석' },
  bm589: { progId: '4509', title: '지점별 매출분석현황' },
  bm593: { progId: '4513', title: '특판매출 분석현황' },
  bm594: { progId: '4514', title: '매출처별 분석현황' },
  bm595: { progId: '4515', title: '베스트거래현황-매입처별' },
  bm596: { progId: '4516', title: '베스트거래현황-출판사별' },
  bm597: { progId: '4517', title: '베스트거래현황-반품현황' },
  bm191: { progId: '1091', title: '회원별 판매현황' },
  bm192: { progId: '1092', title: '기간별 회원현황' },
  bm193: { progId: '1093', title: '일별 회원현황' },
  bm194: { progId: '1094', title: '월별 회원현황' },
  bm195: { progId: '1095', title: '회원 적립현황' },
  bm196: { progId: '1096', title: '연령별 회원현황' },
  bm197: { progId: '1097', title: '요일별 회원현황' },
  bm153: { progId: '4103', title: '분류별 판매현황' },
  bm154: { progId: '4104', title: '분류별 상세현황' },
  bm155: { progId: '4105', title: '도서별 판매현황' },
  bm584: { progId: '4504', title: '분류별 매출분석현황' },
  bm585: { progId: '4505', title: '위치분류별 매출분석' },
  bm562: { progId: '4522', title: '분류별 매출대비분석' },
  bm582: { progId: '4502', title: '출판사별 매출분석현황' },
  bm583: { progId: '4503', title: '기간별 매출분석현황' },
  bm592: { progId: '4512', title: '과세/면세 일자별 현황' },
  bm563: { progId: '4536', title: '과세/면세 월별 현황' },
  bm591: { progId: '4511', title: '과세/면세 매입처별 현황' },
  bm586: { progId: '4506', title: '요일별 매출분석현황' },
  bm587: { progId: '4507', title: '시간대별 매출분석현황' },
  bm588: { progId: '4508', title: '금액별 매출분석현황' },
  bm998: { progId: '9908', title: '년별 매출추이현황' },
  bm996: { progId: '9906', title: '월별 매출추이현황' },
  bm997: { progId: '9907', title: '일별 매출추이현황' },
  bm992: { progId: '9902', title: '매출실적현황' },
  bm994: { progId: '9904', title: '매출실적 일보' },
  bm995: { progId: '9905', title: '매출실적 월보' },
} as const;
export type ScreenId = keyof typeof SCREENS;

/** 메뉴: 왼쪽의 분류 → 위쪽의 소묶음별 화면. 묶음과 순서는 원본 주 메뉴(uMainForm.dfm)와 같고, 매입·반품 분류는 "수불관리"로, 특판관리 분류는 판매관리로 합쳤다(2026-12-24 요청) */
export const MENU: { category: string; groups: { title: string; screens: ScreenId[] }[] }[] = [
  { category: '수불관리', groups: [{ title: '매입현황', screens: ['bm251', 'bm291', 'bm252', 'bm295', 'bm253', 'bm254', 'bm255', 'bm256', 'bm257', 'bm258'] },
    { title: '반품현황', screens: ['bm351', 'bm391', 'bm352', 'bm395', 'bm353', 'bm354', 'bm355', 'bm356', 'bm357', 'bm358', 'bm359'] },
    { title: '수불현황', screens: ['bm299', 'bm2991', 'bm2992', 'bm2993', 'bm2994', 'bm2995'] }] },
  {
    category: '판매관리',
    groups: [
      { title: '판매현황', screens: ['bm151', 'bm651', 'bm152', 'bm654', 'bm153', 'bm154', 'bm155', 'bm659', 'bm660', 'bm661'] },
      { title: '정산현황', screens: ['bm551', 'bm552', 'bm553', 'bm554', 'bm555', 'bm556', 'bm557', 'bm558', 'bm559'] },
      { title: '진행현황', screens: ['bm410', 'bm415', 'bm450', 'bm419', 'bm423'] },
      { title: '특판현황', screens: ['bm451', 'bm452', 'bm453', 'bm454', 'bm455', 'bm456', 'bm457', 'bm458', 'bm459', 'bm460', 'bm461'] },
    ],
  },
  { category: '지불관리', groups: [{ title: '지불현황', screens: ['bm713', 'bm7113', 'bm755', 'bm756', 'bm753', 'bm758', 'bm759', 'bm757', 'bm761'] }, { title: '거래원장', screens: ['bm751', 'bm760', 'bm752'] }, { title: '잔액추이', screens: ['bm772', 'bm773', 'bm774'] }, { title: '장부대조·조정', screens: ['bm706', 'bm709'] }] },
  { category: '재고관리', groups: [
    { title: '재고현황', screens: ['bm951', 'bm952', 'bm953', 'bm957', 'bm954', 'bm955', 'bm956'] },
    { title: '재고조정현황', screens: ['bm923', 'bm931'] },
    { title: '재고추이현황', screens: ['bm971', 'bm972', 'bm973', 'bm974'] },
    { title: '재고로스현황', screens: ['bm977', 'bm978'] },
  ] },
  { category: '정산관리', groups: [{ title: '정산관리', screens: ['bm571', 'bm573', 'bm572', 'bm574', 'bm575'] }] },
  { category: '예금관리', groups: [{ title: '입금현황', screens: ['bm486', 'bm487', 'bm488'] }] },
  {
    category: '분석관리',
    groups: [
      { title: '영업분석', screens: ['bm1011', 'bm1012', 'bm1013', 'bm1015', 'bm1014', 'bm1016', 'bm1023'] },
      { title: '매출분석', screens: ['bm581', 'bm598', 'bm582', 'bm583', 'bm589', 'bm560', 'bm584', 'bm562', 'bm561', 'bm585', 'bm586', 'bm587', 'bm588', 'bm591', 'bm592', 'bm563', 'bm593', 'bm594', 'bm595', 'bm596', 'bm597'] },
      { title: '회원분석', screens: ['bm191', 'bm192', 'bm193', 'bm194', 'bm195', 'bm196', 'bm197'] },
      { title: '실적관리', screens: ['bm992', 'bm994', 'bm995', 'bm998', 'bm996', 'bm997'] },
    ],
  },
  { category: '도서관리', groups: [{ title: '베스트셀러', screens: ['bm531', 'bm532', 'bm533'] }] },
  { category: '주문관리', groups: [{ title: '주문', screens: ['bm166', 'bm167', 'bm168'] }] },
  { category: '물류관리(I)', groups: [{ title: '주문예정·현황', screens: ['bm981', 'bm982', 'bm983'] }, { title: '의뢰·반품예정', screens: ['bm985', 'bm986', 'bm987'] }] },
  { category: '물류관리(II)', groups: [{ title: '내부업무', screens: ['bm811', 'bm851', 'bm852', 'bm853', 'bm854'] }] },
  { category: '기본관리', groups: [{ title: '거래처', screens: ['bm135'] }] },
  { category: '공지사항', groups: [{ title: '공지', screens: ['bm123'] }] },
];
/** 권한이 있는 화면만 남긴다. 빈 소묶음과 분류는 뺀다 */
export function menuFor(allowed: ScreenId[]) {
  return MENU.map((m) => ({
    category: m.category,
    groups: m.groups.map((g) => ({ title: g.title, screens: g.screens.filter((id) => allowed.includes(id)) })).filter((g) => g.screens.length),
  })).filter((m) => m.groups.length);
}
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
  /** live: 업무 DB(샘플 모드에서는 샘플 원천), duckdb: 저장소(asOf일 24:00 기준), split: asOf까지 저장소 + 이후 업무 DB */
  meta: { source: 'live' | 'duckdb' | 'split'; asOf?: string; sample: boolean; queriedAt: string };
}
