// 거래처현황·공지사항(4단계 1번 묶음)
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

const run = (path: string, params: Record<string, string>) =>
  REPORTS[path].run(source, user, REPORTS[path].params.parse(path === 'bm135' ? { branch: '201', ...params } : params));

test('거래처현황: 구분은 겸업 거래처를 포함하고, 코드는 5자리로 채워 그 뒤를 보인다', async () => {
  const all = await run('bm135', { div: '0', by: 'name', text: '' });
  const buy = await run('bm135', { div: '1', by: 'name', text: '' });
  const sell = await run('bm135', { div: '2', by: 'name', text: '' });
  const both = await run('bm135', { div: '3', by: 'name', text: '' });
  assert.ok(both.length > 0);
  assert.equal(buy.length + sell.length - both.length, all.length);
  const from = await run('bm135', { div: '0', by: 'code', text: '20000' });
  assert.ok(from.length > 0 && from.every((r) => String(r.bizcode) >= '20000'));
  assert.equal((await run('bm135', { div: '0', by: 'code', text: '' })).length, all.length);
  await assert.rejects(run('bm135', { div: '0', by: 'code', text: 'abc' }), /숫자/);
  assert.equal(all.find((r) => r.bizcode === '10001')?.memo, '직거래 , 한도');
  assert.equal(all.find((r) => r.bizcode === '10002')?.memo, '거래종료');
  assert.equal(all.find((r) => r.bizcode === '10001')?.post, '123-456');
});

test('공지사항: 최근 공지가 먼저이고 댓글은 등록 순서', async () => {
  const notices = await run('bm123', {});
  assert.deepEqual(notices.map((r) => [r.noti_code, r.status]), [['00000002', '게시중'], ['00000001', '게시종료']]);
  const replies = await run('bm123/replies', { code: '00000002' });
  assert.deepEqual(replies.map((r) => r.noti_reply), ['첫 번째 댓글', '두 번째 댓글']);
});
