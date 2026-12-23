// 기간 비교·추이 화면(1단계 5번 묶음)
import assert from 'node:assert/strict';
import { after, before, test } from 'node:test';
import { buildApp } from '../server/app.ts';
import { sampleSetup, SAMPLE_PASSWORD } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { splitMonths, yearBefore } from '../server/reports-trend.ts';
import { openWebDb } from '../server/webdb.ts';
import { dailyDerive, spanDerive, trendTables, type Row } from '../shared/screens.ts';

const today = new Date(2026, 11, 13);
const range = { from: '20261001', to: '20261213', branch: '200', sales: 'all' };
const sales = { branch: '200', sales: 'all' };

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

test('매출분석: 출판사별·일자별 합계가 매입처별(uBM581)과 같다', async () => {
  const q = { ...range, kind: '0' };
  const [pubs, days, biz] = await Promise.all([
    rows('bm582', { ...q, pubName: '' }), rows('bm583', q), rows('bm581', { ...q, bizName: '' }),
  ]);
  for (const f of ['total_ea', 'total_money', 'sale_money', 'net', 'vat', 'buy_money']) {
    assert.equal(sum(pubs, f), sum(biz, f), f);
    assert.equal(sum(days, f), sum(biz, f), f);
  }
  const one = await rows('bm582', { ...q, pubName: '출판사1' });
  assert.ok(one.length < pubs.length && one.every((r) => String(r.pubname).includes('출판사1')));
});

test('과세/면세: 일자·월·매입처 합계가 같고, 과세 + 면세 = 매출금액', async () => {
  const q = { ...range, kind: '0' };
  const [day, month, biz] = await Promise.all([rows('bm592', q), rows('bm563', q), rows('bm591', { ...q, bizName: '' })]);
  for (const f of ['price', 'discount', 'sale_money', 'free', 'taxed', 'supply', 'vat']) {
    assert.equal(sum(month, f), sum(day, f), f);
    assert.equal(sum(biz, f), sum(day, f), f);
  }
  assert.equal(sum(day, 'free') + sum(day, 'taxed'), sum(day, 'sale_money'));
  assert.equal(sum(day, 'supply') + sum(day, 'vat'), sum(day, 'taxed'));
  assert.deepEqual(month.map((r) => r.sale_date), ['2026-10', '2026-11', '2026-12']);
});

test('요일×구간: 구간 합이 합계와 같고, 시간대 화면과도 같다', async () => {
  const q = { from: '20261101', to: '20261114', branch: '201' };
  const [hours, amounts, byHour] = await Promise.all([rows('bm586', q), rows('bm588', q), rows('bm587', { ...q, kind: '0', weekday: '0' })]);
  assert.deepEqual([0, 1, 2, 3, 4, 5, 6].map((i) => hours[0][`d${i}`]), [2, 2, 2, 2, 2, 2, 2]);
  for (const matrix of [hours, amounts]) {
    const bands = matrix.slice(1, -4);
    const total = matrix.slice(-4);
    for (let item = 0; item < 3; item++) {
      assert.equal(sum(bands.filter((_, i) => i % 4 === item), 'total'), total[item].total);
    }
    assert.equal(total[3].total, 100);
  }
  // 587·588은 판매구분 1·2, 586은 원본대로 취소(4)만 빼므로 586이 크거나 같다
  assert.equal(sum(byHour, 'paid'), amounts.at(-4)!.total);
  assert.equal(sum(byHour, 'ea'), amounts.at(-3)!.total);
  assert.equal(sum(byHour, 'cnt'), amounts.at(-2)!.total);
  assert.ok(Number(hours.at(-3)!.total) >= sum(byHour, 'ea'));
  const sunday = await rows('bm587', { ...q, kind: '0', weekday: '1' });
  assert.equal(sum(sunday, 'paid'), amounts.at(-4)!.d0);
});

test('추이: 년·월·일 화면의 같은 기간 금액이 같고, 소계·요약이 전체와 같다', async () => {
  const [years, months, days] = await Promise.all([
    rows('bm998', { ...sales, year: '2026' }), rows('bm996', { ...sales, year: '2026' }), rows('bm997', { ...sales, month: '202611' }),
  ]);
  assert.equal(sum(years, 'm0'), sum(months, 'total'));
  assert.equal(sum(days, 'total'), sum(months, 'p11'));
  assert.equal(sum(years, 'm1'), 0);
  const { rows: listed, summary } = trendTables(months, spanDerive);
  assert.equal(sum(listed.filter((r) => r.tone === 'sub'), 'total'), sum(months, 'total'));
  assert.equal(summary.at(-1)!.total, sum(months, 'total'));
});

test('실적 일보·월보·현황: 같은 기간 금액이 추이와 같고, 목표가 붙는다', async () => {
  const report = await rows('bm994', { ...sales, date: '20261110' });
  const days = await rows('bm997', { ...sales, month: '202611' });
  assert.equal(sum(report, 'month'), sum(days, 'total'));
  assert.equal(sum(report, 'day'), sum(days, 'p10'));
  assert.equal(sum(report, 'mtd'), Array.from({ length: 10 }, (_, i) => sum(days, `p${i + 1}`)).reduce((a, b) => a + b, 0));
  assert.ok(sum(report, 'plan') > 0);
  const derived = trendTables(report, dailyDerive).rows[0];
  assert.ok(derived.achieve !== null && derived.day_growth === null); // 샘플에는 작년 자료가 없다

  const monthly = await rows('bm995', { ...sales, from: '20261101', to: '20261130', from2: '20261001', to2: '20261031' });
  assert.equal(sum(monthly, 'now'), sum(days, 'total'));

  const result = await rows('bm992', { branch: '200', kind: '0', year: '2026' });
  const months = await rows('bm996', { ...sales, year: '2026' });
  // uBM992의 매출은 구분 5(F/B)도 넣지만 샘플에는 없다
  assert.equal(sum(result, 'sale4'), sum(months, 'total'));
  assert.equal(sum(result, 'sale4'), sum(result, 'sale0') + sum(result, 'sale1') + sum(result, 'sale2') + sum(result, 'sale3'));
  assert.ok(sum(result, 'plan0') > 0 && sum(result, 'plan4') > 0);
});

test('기간 나누기, 1년 전 날짜, 조건 검증', async () => {
  assert.deepEqual(splitMonths('20261115', '20270210', 2), [
    { from: '20261115', to: '20261231' }, { from: '20270101', to: '20270210' },
  ]);
  assert.equal(yearBefore('20280229'), '20270228');
  assert.equal((await get('bm998', { ...sales, year: '26' })).status, 400);
  assert.equal((await get('bm997', { ...sales, month: '202613' })).status, 400);
  assert.equal((await get('bm992', { branch: '201', kind: '0', year: '2026' }, staff)).status, 403);
});
