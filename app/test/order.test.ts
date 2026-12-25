// 주문 화면(4단계 4번 묶음)
import assert from 'node:assert/strict';
import { before, test } from 'node:test';
import { loadUser, type User } from '../server/auth.ts';
import { sampleSetup } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { REPORTS } from '../server/reports.ts';

let source: DataSource;
let user: User;

before(async () => {
  source = await duckDbSource(sampleSetup(new Date(2026, 11, 13)));
  user = await loadUser(source, 'S0001');
});

const run = (path: string, params: Record<string, string>) => REPORTS[path].run(source, user, REPORTS[path].params.parse(params));
const base = { branch: '201', by: 'pub', text: '' };
const today = { from: '20261213', to: '20261213' };

test('주문예정은 고른 지점의 예정 주문만', async () => {
  const rows = await run('bm166', { branch: '201' });
  assert.deepEqual(rows.map((r) => r.goods_ea).sort(), [1, 3]);
});

test('전송실패: 총판 주문과 다른 지점 몫이 상세에 함께 나온다', async () => {
  const list = await run('bm167', { branch: '201' });
  const main = list.find((r) => r.bizcode === '10001')!;
  assert.match(String(main.bizname), /\(일원화\)$/);
  assert.doesNotMatch(String(list.find((r) => r.bizcode === '10003')!.bizname), /일원화/);
  const lines = await run('bm167/lines', { branch: '201', bizCode: '10001' });
  assert.equal(lines.reduce((a, r) => a + Number(r.goods_ea), 0), 2 + 5 + 9);
  assert.equal(lines.filter((r) => r.kind === '총판').length, 1);
  assert.equal(lines.filter((r) => r.note !== '').length, 1);
});

test('주문현황: 기간을 끄면 전체, 매입처명·도서명·분류 조건', async () => {
  const all = await run('bm168', base);
  const inPeriod = await run('bm168', { ...base, ...today });
  assert.ok(all.length > inPeriod.length && inPeriod.length > 0);
  const biz = await run('bm168', { ...base, by: 'biz', text: '매입처4' });
  assert.ok(biz.length > 0 && biz.every((r) => r.bizname === '샘플매입처4'));
  assert.equal((await run('bm168', { ...base, by: 'pub', text: '없는출판사' })).length, 0);
  const name = String(all[0].goodsname);
  assert.ok((await run('bm168', { ...base, by: 'name', text: name.replaceAll(' ', '') })).some((r) => r.goodsname === name));
  assert.equal((await run('bm168', { ...base, by: 'code', text: 'G00002' })).length, 1);
  assert.equal((await run('bm168', { ...base, bookKind: '2', cate1: '01' })).length, 0);
  // 기간을 쓰면 한쪽만 보내거나 366일을 넘길 수 없다
  assert.throws(() => REPORTS.bm168.params.parse({ ...base, from: '20261201' }));
  assert.throws(() => REPORTS.bm168.params.parse({ ...base, from: '20200101', to: '20261213' }));
});
