// 물류관리(I) 주문 예정·현황(4단계 5번 묶음)
import assert from 'node:assert/strict';
import { before, test } from 'node:test';
import { loadUser, type User } from '../server/auth.ts';
import { sampleSetup } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { REPORTS } from '../server/reports.ts';

let source: DataSource;
let hq: User;

before(async () => {
  source = await duckDbSource(sampleSetup(new Date(2026, 11, 13)));
  hq = await loadUser(source, 'S0001');
});

const run = (path: string, params: Record<string, string>) => REPORTS[path].run(source, hq, REPORTS[path].params.parse(params));
const today = { from: '20261213', to: '20261213' };

test('주문예정(1): 고른 지점의 예정 주문, 검색 기준', async () => {
  const all = await run('bm981', { branch: '201', by: 'biz', text: '' });
  assert.deepEqual(all.map((r) => r.goods_ea).sort(), [1, 3]);
  assert.equal((await run('bm981', { branch: '201', by: 'biz', text: '매입처3' })).length, 1);
  assert.equal((await run('bm981', { branch: '201', by: 'name', text: '없는도서' })).length, 0);
});

test('주문예정(2): 지점이 열이고, 합계는 지점 합', async () => {
  const rows = await run('bm982', today);
  const shared = rows.find((r) => r.b201 === 3)!;
  assert.equal(shared.b202, 4);
  assert.equal(shared.ea_sum, 7);
});

test('주문현황(1): 분류를 고른 확정 주문', async () => {
  const cates = await run('bm983/categories', { bookKind: '1' });
  let total = 0;
  for (const cate of cates.filter((r) => r.level === 1)) {
    total += (await run('bm983', { ...today, branch: '201', bookKind: '1', cate1: String(cate.cate1) })).length;
  }
  assert.equal(total, 2);
});
