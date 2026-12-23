// 분류·위치·재고 화면(1단계 6번 묶음: uBM153, 154, 155, 562, 584, 585)
import assert from 'node:assert/strict';
import { after, before, test } from 'node:test';
import { buildApp } from '../server/app.ts';
import { sampleSetup, SAMPLE_PASSWORD, ymd } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { goodsFilter } from '../server/reports-category.ts';
import { openWebDb } from '../server/webdb.ts';
import { categorySalesColumns, classColumns, locationColumns, totals, type Row } from '../shared/screens.ts';

const today = new Date(2026, 11, 13);
const range = { from: '20261101', to: '20261130', branch: '201' };
const two = { ...range, from2: '20261001', to2: '20261031' };

let source: DataSource;
let app: Awaited<ReturnType<typeof buildApp>>;
let cookie = '';
let staff = '';
const webdb = openWebDb(':memory:');

before(async () => {
  source = await duckDbSource(sampleSetup(today));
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
const rows = async (path: string, query: Record<string, string>) => {
  const res = await get(path, query);
  assert.equal(res.status, 200, JSON.stringify(res.body));
  assert.ok(res.rows.length, `${path} 결과 없음`);
  return res.rows;
};
const sum = (list: Row[], field: string) => list.reduce((a, r) => a + Number(r[field] ?? 0), 0);

test('분류별 판매현황: 대비기간 합계, 팝업 도서 합이 그 분류 행과 같다', async () => {
  const list = await rows('bm153', { ...two, kind: '0' });
  const total = totals(classColumns('금액', false), list);
  assert.equal(total.ea_diff, Number(total.ea1) - Number(total.ea2));
  assert.ok(Math.abs(sum(list, 'money_share') - 100) < 1e-6);
  const before = await rows('bm153', { ...two, kind: '0', from: two.from2, to: two.to2 });
  assert.equal(sum(before, 'money1'), sum(list, 'money2'));

  for (const row of [list[0], list.find((r) => r.cate1 === '')!]) {
    const goods = await rows('bm153/goods', { ...range, bookKind: String(row.bookKind), cate1: String(row.cate1) });
    assert.equal(sum(goods, 'sale_ea'), row.ea1, String(row.catename));
    assert.ok(goods.some((g) => Number(g.stock_ea) > 0));
  }
});

test('매출대비분석(uBM562): 수량은 uBM153과 같고 금액은 판매가 × 수량, 원가가 붙는다', async () => {
  const [a, b] = await Promise.all([rows('bm153', { ...two, kind: '0' }), rows('bm562', { ...two, kind: '0' })]);
  assert.equal(sum(b, 'ea1'), sum(a, 'ea1'));
  assert.equal(sum(b, 'money1'), sum(a, 'money1')); // 두 화면 모두 판매가 × 수량
  assert.ok(sum(b, 'buy1') > 0 && sum(b, 'buy1') < sum(b, 'money1'));
});

test('분류별 상세(uBM154): 분류 목록, 도서×매입처, 재고와 위치', async () => {
  const list = await rows('bm154/categories', { bookKind: '1' });
  assert.ok(list.some((r) => r.level === 1) && list.some((r) => r.level === 2));
  const all = await rows('bm154', { ...range, bookKind: '1', cate1: '01' });
  const part = await rows('bm154', { ...range, bookKind: '1', cate1: '01', cate2: '01' }).catch(() => []);
  assert.ok(part.length <= all.length);
  const byClass = (await rows('bm153', { ...two, kind: '0' })).find((r) => r.bookKind === '1' && r.cate1 === '01')!;
  assert.equal(sum(all, 'sale_ea'), byClass.ea1);
  assert.ok(all.some((r) => String(r.location).startsWith('[A1-1-')), JSON.stringify(all[0]));
});

test('도서별 판매현황(uBM155): 목록, 일자별 합이 목록 행과 같고, 수량 흐름', async () => {
  const list = await rows('bm155', { ...range, goods: '' });
  const first = list[0];
  const q = { ...range, goodscode: String(first.goodscode) };
  const [days, [flow]] = await Promise.all([rows('bm155/detail', q), rows('bm155/summary', q)]);
  assert.equal(sum(days, 'sale_ea'), first.sale_ea);
  assert.equal(flow.sale_ea, first.sale_ea);
  assert.equal(flow.buy_ea, 0); // 샘플의 매입은 오늘 하루
  const [now] = await rows('bm155/summary', { ...q, from: ymd(today), to: ymd(today) });
  assert.deepEqual([now.buy_ea, now.return_ea, now.putout_ea, now.putin_ea], [10, 2, 3, 0]);
  assert.equal((await rows('bm155', { ...range, goods: String(first.goodscode) })).length, 1);
  assert.equal(goodsFilter('9790000000001').params.goods, '9790000000001');
  assert.equal(goodsFilter('샘플 도서').params.compact, '%샘플도서%');
});

test('분류별 매출분석(uBM584): 중분류·도서 팝업 합이 위 행과 같고, 특판이 더해진다', async () => {
  const q = { ...range, sales: 'all', kind: '0' };
  const list = await rows('bm584', q);
  const posOnly = await rows('bm584', { ...q, sales: 'pos' });
  assert.ok(sum(list, 'money') > sum(posOnly, 'money'));
  const total = totals(categorySalesColumns('대분류명'), list);
  assert.equal(total.profit, Number(total.money) - Number(total.buy));
  assert.equal(total.discount, Number(total.price) - Number(total.money));
  const row = list.find((r) => r.bookKind === '1' && r.cate1 === '01')!;
  const sub = await rows('bm584/sub', { ...q, bookKind: '1', cate1: '01' });
  for (const f of ['price', 'money', 'buy']) assert.equal(sum(sub, f), row[f], f);
  const goods = await rows('bm584/goods', { ...range, bookKind: '1', cate1: '01' });
  assert.equal(sum(goods, 'sale_ea'), (await rows('bm154', { ...range, bookKind: '1', cate1: '01' })).reduce((a, r) => a + Number(r.sale_ea), 0));
});

test('위치분류별(uBM585): 일반 + 특판 = 전체, 감소 표시, 권한', async () => {
  const [all, pos, bill] = await Promise.all(['0', '1', '2'].map((kind2) => rows('bm585', { ...two, kind2 })));
  for (const f of ['ea1', 'ea2', 'money1', 'money2']) assert.equal(sum(all, f), sum(pos, f) + sum(bill, f), f);
  for (const r of all) assert.equal(r.ea_change, Number(r.ea1) < Number(r.ea2) ? '감소' : '');
  assert.ok(Math.abs(sum(all, 'share1') - 100) < 1e-6);
  assert.equal(totals(locationColumns, all).share1, 100);
  assert.equal((await get('bm585', { ...two, kind2: '0' }, staff)).status, 403);
});

test('도서 상세: 기본정보, 매입처×지점 재고, 일자별 이력, 권한', async () => {
  const goodscode = 'G00002';
  const [info] = await rows('bm154/info', { goodscode });
  assert.equal(info.goodscode, goodscode);
  assert.equal(info.real_price, 9000);
  const branches = await rows('bm154/stockBranches', {});
  const stock = await rows('bm154/stock', { goodscode, hideZero: '0' });
  assert.ok(branches.length > 1);
  for (const r of stock) assert.equal(branches.reduce((a, b) => a + Number(r[`b${b.code}`] ?? 0), 0), r.total);
  const history = await rows('bm584/history', { goodscode, from: ymd(today), to: ymd(today) });
  assert.deepEqual([history[0].buy_ea, history[0].return_ea, history[0].out_ea, history[0].in_ea, history[0].differ_ea], [10, 2, 3, 0, -1]);
  assert.equal((await get('bm154/info', { goodscode }, staff)).status, 403);
});
