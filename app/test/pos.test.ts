// 전표·정산 화면(1단계 2번 묶음)
import assert from 'node:assert/strict';
import { after, before, test } from 'node:test';
import { buildApp } from '../server/app.ts';
import { sampleSetup, SAMPLE_PASSWORD, ymd } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { openWebDb } from '../server/webdb.ts';
import { POS_COLUMNS, totals, type Row } from '../shared/screens.ts';

const today = new Date(2026, 11, 13);
const day = ymd(new Date(2026, 11, 3));
const range = { from: ymd(new Date(2026, 11, 13 - 90)), to: ymd(today), branch: '201' };
const one = { from: day, to: day, branch: '201' };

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
  assert.equal(res.status, 200, `${path}: ${res.body.message}`);
  assert.ok(res.rows.length, `${path}: 결과 없음`);
  return res.rows;
};
const sum = (list: Row[], field: string) => list.reduce((a, r) => a + Number(r[field] ?? 0), 0);

test('일자별·시간대별 합계가 서로 맞는다(취소 전표는 시간대·포스별에서 뺀다)', async () => {
  const byDay = await rows('bm555', range);
  const byPos = await rows('bm553', one);
  const thatDay = byDay.filter((r) => String(r.sale_date).replaceAll('-', '') === day);
  assert.equal(sum(byPos, 'sale_money'), sum(thatDay, 'sale_money'));
  const hours = await rows('bm574', one);
  assert.equal(hours.length, 14);
  const pos = await rows('bm552', one);
  const sales = pos.find((r) => r.item === '매출금액')!;
  assert.equal(sum(hours, 'sale_money'), sales.mt);
  assert.equal(Number(sales.m1) + Number(sales.m2), sales.mt);
});

test('포스별 정산(정산관리): (모)해피머니와 외상금액 행은 0', async () => {
  const list = await rows('bm572', one);
  assert.equal(list.length, 22);
  assert.deepEqual(list.slice(-2).map((r) => [r.item, r.ct, r.mt, r.m1]), [['(모)해피머니', 0, 0, 0], ['외상금액', 0, 0, 0]]);
});

test('전표 목록과 명세: 팝업과 화면이 같고, 취소 줄은 합계에서 뺀다', async () => {
  const [pos] = await rows('bm554/pos', { branch: '201' });
  const q = { ...one, posNo: String(pos.pos_no) };
  const sales = await rows('bm554', q);
  assert.deepEqual(await rows('bm553/sales', q), sales);
  const items = await rows('bm554/items', { ...q, salecode: String(sales[0].salecode) });
  assert.equal(totals(POS_COLUMNS.bm554Items, [...items, { ...items[0], ea: 99, nosum: 1 }]).ea, totals(POS_COLUMNS.bm554Items, items).ea);
});

test('매가변경·취소·반품·임시 내역과 카드', async () => {
  for (const path of ['bm556', 'bm557', 'bm558', 'bm559']) await rows(path, range);
  const returns = await rows('bm558', range);
  assert.ok(returns.every((r) => Number(r.ea) > 0), '반품 수량은 양수로 보인다');
  const card = { from: ymd(today), to: ymd(today), branch: '201' };
  const [cards] = await rows('bm575', card);
  // D1 11000(부가세 0 → 10000 + 1000) + D1 10000 + 1000 - D4 2200(2000 + 200)
  assert.deepEqual([cards.supply, cards.vat, cards.taxfree, cards.total], [18000, 1800, 500, 20300]);
  const cash = await rows('bm575/cash', card);
  assert.deepEqual([cash[0].supply, cash[0].vat], [5000, 500]);
});

test('전표 화면도 지점·화면 권한을 서버가 강제한다', async () => {
  assert.equal((await get('bm555', range, staff)).status, 403);
  assert.equal((await get('bm552', { ...one, branch: '200' })).status, 400, '포스별은 전 지점 없음');
});
