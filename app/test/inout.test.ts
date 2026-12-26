// 수불현황(출판사·분류·도서·일보·월보): 매입 화면과 반품 화면의 합이 한 줄에 그대로 있어야 한다
import assert from 'node:assert/strict';
import { after, before, test } from 'node:test';
import { loadUser, type User } from '../server/auth.ts';
import { sampleSetup, ymd } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { REPORTS } from '../server/reports.ts';
import { openWebDb } from '../server/webdb.ts';
import { INOUT_COLUMNS, INOUT2_COLUMNS, MENU, type Row } from '../shared/screens.ts';

const today = new Date(2026, 11, 13);
const d = (offset: number) => ymd(new Date(2026, 11, 13 + offset));
let source: DataSource;
let user: User;

before(async () => {
  source = await duckDbSource(sampleSetup(today));
  const webdb = openWebDb(':memory:');
  user = await loadUser(source, 'S0001');
  webdb.close();
});
after(() => source.close());

const run = (path: string, params: Record<string, string>) => REPORTS[path].run(source, user, REPORTS[path].params.parse(params));
const total = (rows: Row[], field: string) => rows.reduce((a, r) => a + Number(r[field] ?? 0), 0);
const period = { from: d(-90), to: d(0) };
const FIELDS = ['commit_ea', 'commit_money', 'sellout_ea', 'sellout_money', 'cashbuy_ea', 'cashbuy_money', 'total_ea', 'total_money'];

/** 수불 줄의 매입·반품 합이 두 원래 화면의 합과 같다 */
function same(inout: Row[], bought: Row[], returned: Row[]) {
  assert.ok(bought.length > 0 && returned.length > 0, '매입과 반품이 모두 있어야 비교가 의미 있음');
  for (const f of FIELDS) {
    assert.equal(total(inout, `buy_${f}`), total(bought, f), `buy_${f}`);
    assert.equal(total(inout, `ret_${f}`), total(returned, f), `ret_${f}`);
  }
}
const distinct = (rows: Row[], key: (r: Row) => string) => new Set(rows.map(key)).size;

test('출판사별 수불현황: 지점·출판사 한 줄에 매입·반품현황(II)의 값이 있고, 상세 창도 같다', async () => {
  const q = { ...period, branch: '200', kind: '0', pubName: '' };
  const [inout, bought, returned] = [await run('bm2991', q), await run('bm295', q), await run('bm395', q)];
  same(inout, bought, returned);
  const key = (r: Row) => `${r.branchcode}|${r.pubcode}`;
  assert.equal(inout.length, distinct([...bought, ...returned], key));
  assert.equal(inout.length, distinct(inout, key));
  const one = inout.find((r) => Number(r.buy_total_ea) && Number(r.ret_total_ea))!;
  const at = { ...period, branch: String(one.branchcode), kind: '0', pubCode: String(one.pubcode) };
  assert.deepEqual(await run('bm2991/buy/slips', at), await run('bm295/slips', at));
  assert.deepEqual(await run('bm2991/return/slips', at), await run('bm395/slips', at));
});

test('분류별 수불현황: 대분류 한 줄에 매입·반품 합이 있고, 중분류의 합이 대분류와 같다', async () => {
  const q = { ...period, branch: '203', kind: '0' };
  const inout = await run('bm2992', q);
  const bought = await run('bm253', q);
  same(inout, bought, await run('bm353', q));
  const key = (r: Row) => `${r.book_kind}|${r.cate1}`;
  assert.equal(inout.length, distinct(inout, key));
  // 매입 쪽 분류 규칙을 쓰므로 매입은 줄까지 같다
  for (const r of bought) assert.equal(Number(inout.find((x) => key(x) === key(r))!.buy_total_money), Number(r.total_money), key(r));
  for (const one of inout) {
    const sub = await run('bm2992/sub', { ...period, branch: '203', bookKind: String(one.book_kind), cate1: String(one.cate1) });
    assert.equal(total(sub, 'buy_total_money'), Number(one.buy_total_money), key(one));
    assert.equal(total(sub, 'ret_total_money'), Number(one.ret_total_money), key(one));
  }
});

test('도서별 수불현황: 도서 한 줄에 매입·반품 합이 있고, 상세는 두 도서별 화면과 같다', async () => {
  const q = { ...period, branch: '203', kind: '0', goods: '' };
  const inout = await run('bm2993', q);
  const bought = await run('bm254', q);
  const returned = await run('bm354', q);
  assert.ok(bought.length > 0 && returned.length > 0);
  for (const unit of ['ea', 'money']) {
    assert.equal(total(inout, `buy_total_${unit}`), total(bought, `buy_${unit}`), unit);
    assert.equal(total(inout, `ret_total_${unit}`), total(returned, `buy_${unit}`), unit);
    // 위탁·매절·현매의 합이 합계
    for (const side of ['buy', 'ret']) {
      assert.equal(['commit', 'sellout', 'cashbuy'].reduce((a, k) => a + total(inout, `${side}_${k}_${unit}`), 0), total(inout, `${side}_total_${unit}`));
    }
  }
  const code = (r: Row) => String(r.goodscode).trim();
  assert.equal(inout.length, distinct([...bought, ...returned], code));
  const one = inout.find((r) => Number(r.buy_total_ea) && Number(r.ret_total_ea))!;
  const at = { ...period, branch: '203', goodscode: String(one.goodscode) };
  assert.deepEqual(await run('bm2993/buy/lines', at), await run('bm254/lines', at));
  assert.deepEqual(await run('bm2993/return/lines', at), await run('bm354/lines', at));
});

test('수불일보: 일자 한 줄에 매입일보·반품일보의 값이 있고, 전표·도서 상세도 같다', async () => {
  const q = { ...period, branch: '203', kind: '0' };
  const inout = await run('bm2994', q);
  const bought = await run('bm256', q);
  const returned = await run('bm356', q);
  same(inout, bought, returned);
  const day = (r: Row) => String(r.key);
  assert.equal(inout.length, distinct([...bought, ...returned], day));
  assert.deepEqual(inout.map(day), inout.map(day).toSorted(), '일자 순');
  for (const [side, screen] of [['buy', 'bm256'], ['return', 'bm356']] as const) {
    const one = (side === 'buy' ? bought : returned)[0];
    const at = { branch: '203', kind: '0', from: String(one.key), to: String(one.key) };
    const slips = await run(`bm2994/${side}/slips`, at);
    assert.ok(slips.length > 0);
    assert.deepEqual(slips, await run(`${screen}/slips`, at));
    const line = { ...at, buyNo: String(slips[0].buy_no) };
    assert.deepEqual(await run(`bm2994/${side}/lines`, line), await run(`${screen}/lines`, line));
  }
});

test('수불월보: 월 한 줄에 매입월보·반품월보의 값이 있고, 일별 합은 월 합과 같다', async () => {
  const q = { ...period, branch: '203', kind: '0' };
  const months = await run('bm2995', q);
  same(months, await run('bm257', q), await run('bm357', q));
  const days = await run('bm2995/days', q);
  assert.deepEqual(days, await run('bm2994', q), '일별은 수불일보와 같다');
  for (const m of months) {
    const mine = days.filter((r) => String(r.key).startsWith(String(m.key)));
    for (const side of ['buy', 'ret']) assert.equal(total(mine, `${side}_total_money`), Number(m[`${side}_total_money`]), `${m.key} ${side}`);
  }
});

test('새 수불현황 5개는 매입처별처럼 프로그램 권한 없이 모든 직원에게 보인다', async () => {
  const webdb = openWebDb(':memory:');
  const added = ['bm2991', 'bm2992', 'bm2993', 'bm2994', 'bm2995'] as const;
  for (const empNo of ['S0001', 'S0003']) {
    const { menu } = await loadUser(source, empNo);
    for (const screen of added) assert.ok(menu.includes(screen), `${empNo} ${screen}`);
  }
  assert.deepEqual(MENU[0].groups.find((g) => g.title === '수불현황')!.screens, ['bm299', ...added]);
  webdb.close();
});

test('새 수불현황의 열: 앞의 이름 열만 다르고 합계·위탁·매절·현매의 매입·반품 16열은 매입처별과 같다', () => {
  const amounts = INOUT_COLUMNS.slice(-16);
  const head = (columns: typeof INOUT_COLUMNS) => columns.slice(0, -16).map((c) => c.field);
  for (const [name, fields] of [
    ['bm2991', ['no', 'branchname', 'pubname', 'pubcode']],
    ['bm2992', ['no', 'name']],
    ['bm2992Sub', ['no', 'name']],
    ['bm2993', ['no', 'goodsname', 'pubname', 'price']],
    ['bm2994', ['reg_date']],
    ['bm2995', ['reg_date']],
  ] as const) {
    assert.deepEqual(head(INOUT2_COLUMNS[name]), fields, name);
    assert.deepEqual(INOUT2_COLUMNS[name].slice(-16), amounts, name);
  }
});
