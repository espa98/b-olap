// 물류 의뢰·반품 예정(6번 묶음)과 내부업무(7번 묶음)
import assert from 'node:assert/strict';
import { before, test } from 'node:test';
import { loadUser, type User } from '../server/auth.ts';
import { sampleSetup } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { REPORTS } from '../server/reports.ts';
import { LOGIS_COLUMNS, type Row } from '../shared/screens.ts';
import { threeLevelWorkbook } from '../web/src/excel.ts';

const d = { from: '20261213', to: '20261213' };
let source: DataSource;
let user: User;

before(async () => {
  source = await duckDbSource(sampleSetup(new Date(2026, 11, 13)));
  user = await loadUser(source, 'S0001');
});

const run = (path: string, params: Record<string, string>) => REPORTS[path].run(source, user, REPORTS[path].params.parse(params));
const total = (rows: Row[], field: string) => rows.reduce((a, r) => a + Number(r[field] ?? 0), 0);

test('의뢰 주문: 다른 지점이 의뢰한 주문만, 매입처 상세', async () => {
  const one = await run('bm985', { orderBranch: '201', branch: '202', by: 'biz', text: '' });
  assert.deepEqual(one.map((r) => r.goods_ea), [6]);
  const list = await run('bm986', { ...d, orderBranch: '201' });
  assert.deepEqual(list.map((r) => r.bizcode), ['10001']);
  const lines = await run('bm986/lines', { ...d, orderBranch: '201', bizCode: '10001' });
  assert.equal(total(lines, 'goods_ea'), 6);
});

test('반품 예정: 확정 전 전표의 상세 합계와 반품서 머리글', async () => {
  const q = { branch: '203', from: '20261014', to: '20261213', bizName: '' };
  const list = await run('bm987', q);
  assert.equal(list.length, 1);
  const at = { branch: '203', returnNo: String(list[0].return_no) };
  assert.equal(total(await run('bm987/lines', at), 'amount'), Number(list[0].money));
  assert.equal((await run('bm987/slip', at))[0].slip, list[0].slip);
});

test('출고의뢰: 대기·등록', async () => {
  const rows = await run('bm811', { ...d, branch: '201', other: '202' });
  assert.deepEqual(rows.map((r) => r.state).sort(), ['대기', '등록']);
});

test('내부업무: 네 화면의 합계가 같고, 목록·전표·상세가 맞는다(매절 포함)', async () => {
  const out = { ...d, way: '2', branch: '201', other: '202' };
  const biz = await run('bm851', out);
  for (const screen of ['bm852', 'bm853', 'bm854']) {
    const rows = await run(screen, screen === 'bm854' ? { ...out, goodsName: '' } : out);
    assert.equal(total(rows, 'ea'), total(biz, 'ea'), screen);
    assert.equal(total(rows, 'money'), total(biz, 'money'), screen);
  }
  // 입고로 보면 지점과 상대 지점이 바뀐다
  assert.equal(total(await run('bm851', { ...d, way: '1', branch: '202', other: '201' }), 'ea'), total(biz, 'ea'));
  assert.equal((await run('bm851', { ...d, way: '1', branch: '201', other: '202' })).length, 0);
  const at = { ...out, key: String(biz[0].key) };
  const slips = await run('bm851/slips', at);
  assert.equal(total(slips, 'ea'), Number(biz[0].ea));
  assert.equal(total(slips, 'se_ea'), 5);
  for (const slip of slips) {
    assert.equal(total([slip], 'co_ea') + total([slip], 'se_ea') + total([slip], 'ca_ea'), slip.ea);
    const lines = await run('bm851/lines', { ...at, intraNo: String(slip.intra_no), kind: String(slip.kind) });
    assert.equal(total(lines, 'money'), slip.money);
  }
  const all = await run('bm851/export', out);
  assert.equal(total(all.filter((r) => r.level === 'slip'), 'ea'), total(biz, 'ea'));
  assert.equal(total(all.filter((r) => r.level === 'line'), 'ea'), total(biz, 'ea'));
  assert.deepEqual((await run('bm853', out)).map((r) => [r.intra_no, r.kind_name, r.decided]).sort(), [['I1', '일반', 'O'], ['I2', '물류', 'O']]);
  assert.equal((await run('bm854', { ...out, goodsName: '없는도서' })).length, 0);
});

test('내부업무 엑셀: 목록 아래에 전표, 전표 아래에 품목이 붙는다', async () => {
  const out = { ...d, way: '2', branch: '201', other: '202' };
  const [main, detail] = [await run('bm851', out), await run('bm851/export', out)];
  const book = threeLevelWorkbook('시험', '조건', { main: LOGIS_COLUMNS.bm851, slips: LOGIS_COLUMNS.slips['2'], lines: LOGIS_COLUMNS.intraLines }, main, detail);
  // 조건 1줄 + 목록 머리글·합계 + 매입처마다 (자기 줄, 전표 머리글) + 전표마다 (자기 줄, 품목 머리글) + 품목
  const slips = detail.filter((r) => r.level === 'slip').length;
  const lines = detail.filter((r) => r.level === 'line').length;
  const headerRows = (columns: { group?: string }[]) => (columns.some((c) => c.group) ? 2 : 1);
  const expected = 1 + headerRows(LOGIS_COLUMNS.bm851) + 1 + main.length * (1 + headerRows(LOGIS_COLUMNS.slips['2'])) + slips * 2 + lines;
  assert.equal(book.worksheets[0].rowCount, expected);
});
