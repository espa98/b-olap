// 영업분석 화면(1단계 4번 묶음: uBM1011~1016, 1023)
import assert from 'node:assert/strict';
import { after, before, test } from 'node:test';
import { buildApp } from '../server/app.ts';
import { sampleSetup, SAMPLE_PASSWORD, ymd } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { openWebDb } from '../server/webdb.ts';
import { bestColumns, branchSummary, styleSummary, supplierBranchColumns, totals, withBranchSubtotals, withSupplierSubtotals, type Row } from '../shared/screens.ts';

const today = new Date(2026, 11, 13);
const range = { from: ymd(new Date(2026, 8, 20)), to: ymd(today), branch: '201' };
const ALL = '200';

let source: DataSource;
let app: Awaited<ReturnType<typeof buildApp>>;
let cookie = '';
let staff = '';
const webdb = openWebDb(':memory:');

before(async () => {
  source = await duckDbSource(sampleSetup(today));
  // 학습(16)·어린이(12)·사인회(음반 99/88) 열을 확인할 상품
  await source.exec!("update goods set oncate1_code = '16' where goodscode = 'G00002'");
  await source.exec!("update goods set oncate1_code = '12' where goodscode = 'G00003'");
  await source.exec!("update goods set book_or_not = '2', oncate1_code = '99', oncate2_code = '88' where goodscode = 'G00004'");
  app = await buildApp(source, webdb);
  const login = async (id: string) => {
    const res = await app.inject({ method: 'POST', url: '/api/login', payload: { id, password: SAMPLE_PASSWORD } });
    return `${res.cookies[0].name}=${res.cookies[0].value}`;
  };
  cookie = await login('hq');
  staff = await login('staff');
});
after(async () => {
  await app.close();
  await source.close();
  webdb.close();
});

async function get(path: string, query: Record<string, string>, as = cookie) {
  const res = await app.inject({ method: 'GET', url: `/api/reports/${path}?${new URLSearchParams(query)}`, headers: { cookie: as } });
  return { status: res.statusCode, rows: (res.json().rows ?? []) as Row[], body: res.json() };
}
const sum = (rows: Row[], field: string) => rows.reduce((a, r) => a + Number(r[field] ?? 0), 0);
const rows = async (path: string, extra: Record<string, string>) => {
  const res = await get(path, { ...range, ...extra });
  assert.equal(res.status, 200, JSON.stringify(res.body));
  return res.rows;
};

test('결재방법별: 전체 = 일반 + 특판, 결제수단 합과 특판·부가세', async () => {
  const [all, pos, bill] = await Promise.all(['0', '1', '2'].map((kind2) => rows('bm1011', { kind2 })));
  assert.ok(pos.length && bill.length);
  for (const f of ['sale_count', 'sale_ea', 'sale_money', 'net', 'vat']) assert.equal(sum(all, f), sum(pos, f) + sum(bill, f), f);
  assert.equal(sum(bill, 'bill_money'), sum(bill, 'sale_money'));
  assert.equal(sum(pos, 'sale_money'), sum(pos, 'cash_money') + sum(pos, 'card_money'));
  assert.equal(sum(all, 'vat'), sum(all, 'sale_money') - sum(all, 'net'));
});

test('결재방법별 일자·월: 체크 구분을 나눠 조회한 합이 전체와 같고, 월 합계가 일 합계와 같다', async () => {
  const branch = ALL;
  const whole = await rows('bm1013', { branch, sales: 'all' });
  const parts = await Promise.all(['pos', 'dv1', 'dv2', 'dv3'].map((sales) => rows('bm1013', { branch, sales })));
  for (const f of ['sale_count', 'sale_ea', 'sale_money', 'net']) assert.equal(parts.reduce((a, p) => a + sum(p, f), 0), sum(whole, f), f);
  assert.ok(parts.every((p) => p.length));
  const monthly = await rows('bm1015', { branch, sales: 'all', from: '20260901', to: '20261231' });
  const daily = await rows('bm1013', { branch, sales: 'all', from: '20260901', to: '20261231' });
  assert.deepEqual(monthly.map((r) => r.sale_date), ['2026-09', '2026-10', '2026-11', '2026-12']);
  for (const f of ['sale_count', 'sale_money', 'net']) assert.equal(sum(monthly, f), sum(daily, f), f);
});

test('상품분류별: 분류 열의 합이 매출금액과 맞고, 대분류별 합계와 같다', async () => {
  const goods = ['book', 'study', 'child', 'music', 'stationery', 'misc', 'food', 'signing'];
  const pos = await rows('bm1012', { kind2: '1' });
  assert.equal(goods.reduce((a, f) => a + sum(pos, f), 0), sum(pos, 'summary'));
  assert.equal(sum(pos, 'total'), sum(pos, 'summary'));
  for (const f of ['study', 'child', 'signing']) assert.ok(sum(pos, f) !== 0, f);
  const bill = await rows('bm1012', { kind2: '2' });
  assert.equal(goods.reduce((a, f) => a + sum(bill, f), 0), sum(bill, 'special'));
  assert.equal(sum(bill, 'summary'), 0);

  const daily = await rows('bm1014', { sales: 'all' });
  const monthly = await rows('bm1016', { sales: 'all', from: '20260901', to: '20261231' });
  const wholeDaily = await rows('bm1014', { sales: 'all', from: '20260901', to: '20261231' });
  const category = await rows('bm1023', { sales: 'all' });
  for (const f of [...goods, 'summary', 'special', 'total', 'net', 'sale_ea']) {
    assert.equal(sum(category, f), sum(daily, f), f);
    assert.equal(sum(monthly, f), sum(wholeDaily, f), f);
  }
  assert.ok(category.some((r) => r.catename === '샘플문학'));
});

test('지점 분류는 전 지점일 때만 적용되고, 권한 없는 사용자·잘못된 구분은 거절', async () => {
  const every = await rows('bm1013', { branch: ALL, sales: 'pos' });
  const direct = await rows('bm1013', { branch: ALL, sales: 'pos', group: '1' }); // 지점코드 2로 시작
  assert.ok(sum(direct, 'sale_money') > 0 && sum(direct, 'sale_money') < sum(every, 'sale_money'));
  const one = await rows('bm1013', { sales: 'pos' });
  assert.deepEqual(await rows('bm1013', { sales: 'pos', group: '1' }), one);
  assert.equal((await get('bm1013', { ...range, sales: 'x' })).status, 400);
  assert.equal((await get('bm1011', { ...range, kind2: '0' }, staff)).status, 403);
});

test('매입처별·지점별 매출분석: 세 화면의 합계가 서로 맞고, 소계·요약도 같다', async () => {
  const q = { branch: ALL, sales: 'all', kind: '0', bizName: '' };
  const [supplier, both] = await Promise.all([rows('bm581', q), rows('bm598', q)]);
  const branch = await rows('bm589', { sales: 'all', kind: '0' });
  assert.ok(supplier.length && branch.length && both.length > supplier.length);
  const paid = await rows('bm1013', { branch: ALL, sales: 'all' });
  for (const f of ['total_ea', 'total_money', 'sale_money', 'discount_money', 'net', 'vat', 'buy_money', 'buy_net']) {
    assert.equal(sum(supplier, f), sum(branch, f), f);
    assert.equal(sum(both, f), sum(branch, f), f);
  }
  // 매출금액은 상품 명세의 판매가 × 수량 + 특판 공급가: 결재방법별 화면의 수량과 같은 전표를 센다
  assert.equal(sum(supplier, 'total_ea'), sum(paid, 'sale_ea'));
  for (const r of supplier) assert.equal(r.total_money, Number(r.sale_money) + Number(r.discount_money), String(r.bizcode));

  const listed = withSupplierSubtotals(both);
  assert.equal(sum(listed.filter((r) => r.tone === 'sub'), 'sale_money'), sum(both, 'sale_money'));
  assert.equal(totals(supplierBranchColumns, listed).sale_money, sum(both, 'sale_money'));
  assert.equal(sum(branchSummary(both), 'sale_money'), sum(both, 'sale_money'));
  assert.equal(branchSummary(both).length, branch.length);
});

test('매입처별 매출분석: 매입처명·상품 구분 조건, 지점 조건', async () => {
  const q = { sales: 'all', kind: '0', bizName: '' };
  const all = await rows('bm581', q);
  const named = await rows('bm581', { ...q, bizName: '매입처1' });
  assert.ok(named.length && named.length < all.length);
  assert.ok(named.every((r) => String(r.bizname).includes('매입처1')));
  const books = await rows('bm581', { ...q, kind: '1' });
  assert.ok(sum(books, 'sale_money') < sum(all, 'sale_money'));
  const one = await rows('bm589', { sales: 'pos', kind: '0' });
  assert.equal(sum(all.length ? await rows('bm581', { ...q, sales: 'pos' }) : [], 'sale_money'), sum(one.filter((r) => r.branchcode === '201'), 'sale_money'));
});

test('특판: 지점×구분, 매출처별, 매출 집계의 특판분이 모두 같은 합계', async () => {
  const [styles, customerRows, trade] = await Promise.all([
    rows('bm593', {}),
    rows('bm594', { branch: ALL, kind: '0', bizName: '' }),
    rows('bm589', { sales: 'dv1,dv2', kind: '0' }), // 온라인(dv3)은 POS도 포함하므로 뺀다
  ]);
  assert.ok(styles.length && customerRows.length);
  for (const f of ['total_ea', 'sale_money', 'net', 'vat', 'buy_money']) {
    assert.equal(sum(styles, f), sum(customerRows, f), f);
    assert.equal(sum(styles.filter((r) => r.style === '0' || r.style === '1'), f), sum(trade, f), f);
  }
  const listed = withBranchSubtotals(styles);
  assert.equal(sum(listed.filter((r) => r.tone === 'sub'), 'sale_money'), sum(styles, 'sale_money'));
  assert.equal(sum(styleSummary(styles), 'sale_money'), sum(styles, 'sale_money'));
  assert.deepEqual([...new Set(styles.map((r) => r.stext))].sort(), ['내부거래', '인 터 넷', '특판매출']);
  const named = await rows('bm594', { branch: ALL, kind: '0', bizName: '매출처1' });
  assert.ok(named.length && named.every((r) => r.bizname === '샘플매출처1'));
});

test('베스트 거래: 두 기간 비교, 비중 합 100, 정렬, 일반+특판 = 전체', async () => {
  const q = { from: '20261101', to: '20261130', from2: '20261001', to2: '20261031', sort: '0' };
  for (const screen of ['bm595', 'bm596']) {
    const [all, pos, bill] = await Promise.all(['0', '1', '2'].map((kind2) => rows(screen, { ...q, kind2 })));
    for (const f of ['sale_ea', 'price1', 'paid1', 'price2', 'paid2']) assert.equal(sum(all, f), sum(pos, f) + sum(bill, f), `${screen} ${f}`);
    assert.ok(Math.abs(sum(all, 'price1_share') - 100) < 1e-6);
    assert.deepEqual(all.map((r) => r.price1), [...all.map((r) => Number(r.price1))].sort((a, b) => b - a));
    for (const r of all) assert.equal(r.price_change, Number(r.price1) < Number(r.price2) ? '감소' : '');
    assert.equal(totals(bestColumns('이름'), all).price1_share, 100);
  }
  assert.equal((await get('bm595', { ...range, ...q, kind2: '1', from2: '20261105', to2: '20261101' })).status, 400);
});

test('반품현황: 수량·금액은 부호를 뒤집어 보인다', async () => {
  const list = await rows('bm597', {});
  assert.ok(list.length && list.every((r) => Number(r.ea) > 0 && Number(r.amount) > 0));
});

test('담당자 답변(2차): 특판 반품 수량은 빼고, 특판 매출건수는 결재방법별·상품분류별이 같다', async () => {
  // 상품 줄이 없는 특판 전표도 건수에 들어간다
  await source.exec!("insert into delivery (branchcode, deli_no, bizcode, state_flag, complete_date) values ('201', 'EMPTY1', '20001', '2', '20261101')");
  const [pay, goods] = await Promise.all([rows('bm1011', { kind2: '2' }), rows('bm1012', { kind2: '2' })]);
  assert.equal(sum(pay, 'sale_count'), sum(goods, 'sale_count'));
  assert.equal(sum(pay, 'sale_ea'), sum(goods, 'sale_ea'));
});

test('담당자 답변: 특판 순매출의 부가세는 모든 화면이 버림', async () => {
  // 과세 1,000원 × 1: 1000 / 1.1 = 909.09…, 15원: 13.6…은 버리면 13(반올림이면 14)
  await source.exec!("insert into delivery (branchcode, deli_no, bizcode, state_flag, complete_date) values ('201', 'VAT1', '20001', '2', '20270101')");
  await source.exec!("insert into deliveryde (branchcode, deli_no, deli_index, goodscode, price, offercost, deli_ea, bizcode, buyrate, buydiv_flag, vat_flag, offerrate, pubcode) values ('201', 'VAT1', 1, 'G00001', 20, 15, 1, '10001', 60, '1', 'D', 80, 'P001')");
  const q = { from: '20270101', to: '20270101', kind2: '2' };
  const [pay, goods] = await Promise.all([rows('bm1011', q), rows('bm1012', q)]);
  assert.equal(sum(pay, 'net'), 13);
  assert.equal(sum(goods, 'net'), 13);
});
