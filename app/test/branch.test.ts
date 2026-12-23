// 지점·일자가 열인 화면(1단계 3번 묶음)
import assert from 'node:assert/strict';
import { after, before, test } from 'node:test';
import { buildApp } from '../server/app.ts';
import { sampleSetup, SAMPLE_PASSWORD, ymd } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { openWebDb } from '../server/webdb.ts';
import type { Row } from '../shared/screens.ts';

const today = new Date(2026, 11, 13);
const range = { from: ymd(new Date(2026, 10, 1)), to: ymd(new Date(2026, 10, 30)) };
const day = { from: '20261110', to: '20261110' };

let source: DataSource;
let app: Awaited<ReturnType<typeof buildApp>>;
let cookie = '';
const webdb = openWebDb(':memory:');

before(async () => {
  source = await duckDbSource(sampleSetup(today));
  app = await buildApp(source, webdb);
  const res = await app.inject({ method: 'POST', url: '/api/login', payload: { id: 'hq', password: SAMPLE_PASSWORD } });
  cookie = `${res.cookies[0].name}=${res.cookies[0].value}`;
});
after(async () => {
  await app.close();
  await source.close();
  webdb.close();
});

async function rows(path: string, query: Record<string, string> = {}) {
  const res = await app.inject({ method: 'GET', url: `/api/reports/${path}?${new URLSearchParams(query)}`, headers: { cookie } });
  assert.equal(res.statusCode, 200, `${path}: ${res.json().message}`);
  return res.json().rows as Row[];
}
const sum = (list: Row[], field: string) => list.reduce((a, r) => a + Number(r[field] ?? 0), 0);
const codes = async (path: string, q: Record<string, string>) => (await rows(`${path}/branches`, q)).map((r) => String(r.code));

test('매장별 정산 3종: 지점 합이 합계와 같고 서로 맞는다', async () => {
  const branches = await codes('bm571', range);
  assert.ok(branches.length > 1);
  const one = await rows('bm571', range);
  assert.equal(one.length, 23);
  for (const r of [one[0], one[2], one[22]]) assert.equal(sum([Object.fromEntries(branches.map((c, i) => [`x${i}`, r[`m${c}`]]))], 'x0') >= 0, true);
  assert.equal(branches.reduce((a, c) => a + Number(one[0][`m${c}`]), 0), one[0].mt);
  const books = await rows('bm573', range);
  assert.equal(books.length, 23);
  assert.equal(books.at(-1)!.item, '부가세액');
  assert.equal(Number(books.at(-1)!.tb) + Number(books.at(-1)!.tn), one.at(-1)!.mt, '부가세 합계가 두 화면에서 같다');
  assert.equal(books[3].tb, one[3].mt, '현금 합계가 두 화면에서 같다');
  const daily = await rows('bm551', day);
  assert.equal(daily.length, 16); // 모바일 행을 따로 두었다
});

test('지점 분류는 지점코드 앞자리로 거른다', async () => {
  const all = await codes('bm571', range);
  const group = await codes('bm571', { ...range, group: '1' });
  assert.ok(group.length && group.length < all.length && group.every((c) => c.startsWith('2')));
});

test('시간대·분류 피벗: 비율 합이 100, 요일 조건', async () => {
  const [c] = await codes('bm560', range);
  const hours = await rows('bm560', { ...range, kind: '0', weekday: '0' });
  assert.equal(hours.length, 14);
  assert.ok(Math.abs(sum(hours, `paidp${c}`) - 100) < 1e-6);
  const sunday = await rows('bm560', { ...range, kind: '0', weekday: '1' });
  assert.ok(sum(sunday, `paid${c}`) < sum(hours, `paid${c}`));
  const cats = await rows('bm561', { ...range, kind: '0' });
  assert.ok(Math.abs(sum(cats, 'totalp') - 100) < 1e-6);
  assert.ok(cats.some((r) => r.catename === '분류미지정'));
});

test('상품별/일자별: 일자 합이 행 합계, 도서는 빠진다', async () => {
  const list = await rows('bm660', { ...range, branch: '201', kind: '0', bizName: '' });
  assert.ok(list.length);
  for (const r of list) assert.equal(Array.from({ length: 31 }, (_, i) => Number(r[`d${String(i + 1).padStart(2, '0')}`])).reduce((a, b) => a + b, 0), Number(r.total));
  assert.equal((await rows('bm660/days', range))[0].last_day, '30');
});
