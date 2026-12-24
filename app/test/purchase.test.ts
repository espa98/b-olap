// 매입 화면(2단계 1번 묶음): 목록·전표·상세 합계가 서로 맞고, 저장소와 업무 DB 결과가 같다
import assert from 'node:assert/strict';
import { mkdtempSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { after, before, test } from 'node:test';
import { loadUser, type User } from '../server/auth.ts';
import { sampleSetup, ymd } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { runLoad } from '../server/etl/load.ts';
import { openWarehouse } from '../server/etl/warehouse.ts';
import { REPORTS } from '../server/reports.ts';
import { openWebDb } from '../server/webdb.ts';
import { hangulNumber } from '../shared/print.ts';
import { averagePivot, flowPairs, flowTotal, LEDGER2_COLUMNS, ratioPivot, stockPivot, totals, type Row } from '../shared/screens.ts';

const today = new Date(2026, 11, 13);
const d = (offset: number) => ymd(new Date(2026, 11, 13 + offset));
let source: DataSource;
let user: User;
const dir = mkdtempSync(join(tmpdir(), 'bolap-buy-'));

before(async () => {
  source = await duckDbSource(sampleSetup(today));
  const webdb = openWebDb(':memory:');
  user = await loadUser(source, webdb, 'S0001');
  webdb.close();
});
after(() => rmSync(dir, { recursive: true, force: true }));

const run = (path: string, params: Record<string, string>, on = source) =>
  REPORTS[path].run(on, user, REPORTS[path].params.parse(params));
const total = (rows: Row[], field: string) => rows.reduce((a, r) => a + Number(r[field] ?? 0), 0);
const period = { branch: '203', from: d(-60), to: d(0) };

test('매입처·출판사·도서별: 목록, 전표, 상세 줄의 합계가 같다', async () => {
  const biz = await run('bm251', { ...period, kind: '0' });
  assert.ok(biz.length > 1);
  const slips = await run('bm251/slips', { ...period, bizCode: String(biz[0].bizcode) });
  assert.equal(total(slips, 'total_money'), Number(biz[0].buy_money));
  const lines = await run('bm251/lines', { ...period, buyNo: String(slips[0].buy_no) });
  assert.equal(total(lines, 'buy_money'), Number(slips[0].total_money));
  assert.equal(total(await run('bm251/export', { ...period, kind: '0' }), 'total_money'), total(biz, 'buy_money'));

  const pubs = await run('bm252', { ...period, kind: '0' });
  assert.equal(total(pubs, 'buy_money'), total(biz, 'buy_money'));
  const pubSlips = await run('bm252/slips', { ...period, kind: '0', pubCode: String(pubs[0].pubcode) });
  assert.equal(total(pubSlips, 'total_money'), Number(pubs[0].buy_money));
  const pubLines = await run('bm252/lines', { ...period, kind: '0', pubCode: String(pubs[0].pubcode), buyNo: String(pubSlips[0].buy_no) });
  assert.equal(total(pubLines, 'buy_money'), Number(pubSlips[0].total_money));

  const goods = await run('bm254', { ...period, kind: '0' });
  assert.equal(total(goods, 'buy_money'), total(biz, 'buy_money'));
  const goodsLines = await run('bm254/lines', { ...period, goodscode: String(goods[0].goodscode) });
  assert.equal(total(goodsLines, 'buy_money'), Number(goods[0].buy_money));
});

test('전표별·일보·월보: 하루의 전표와 일·월 합계가 맞는다', async () => {
  const day = { branch: '203', from: d(-1), to: d(-1) };
  const slips = await run('bm255', day);
  assert.equal(slips.length, 1);
  assert.equal(total(await run('bm255/lines', { ...day, buyNo: String(slips[0].buy_no) }), 'buy_money'), Number(slips[0].buy_money));
  assert.equal((await run('bm255', { ...day, buyNo: '없는전표' })).length, 0);

  const days = await run('bm256', { ...period, kind: '0' });
  const daySlips = await run('bm256/slips', { ...period, from: String(days[0].key), to: String(days[0].key), kind: '0' });
  assert.equal(total(daySlips, 'total_money'), Number(days[0].total_money));

  const months = await run('bm257', { ...period, kind: '0' });
  assert.equal(total(months, 'total_money'), total(days, 'total_money'));
  assert.equal(total(months, 'buycnt'), total(days, 'buycnt'));
});

test('저장소 적재 뒤 매입 화면 결과가 업무 DB와 같다', async () => {
  await runLoad({ source, dir, today });
  const warehouse = openWarehouse(dir);
  const stored = (await warehouse.current())!.source;
  const past = { branch: '203', from: d(-60), to: d(-1) };
  for (const path of ['bm251', 'bm252', 'bm254', 'bm256', 'bm257']) {
    const params = { ...past, kind: '0' };
    const live = await run(path, params);
    assert.ok(live.length > 0, path);
    assert.deepEqual(await run(path, params, stored), live, path);
  }
  const day = { ...past, from: d(-1) };
  assert.deepEqual(await run('bm255', day, stored), await run('bm255', day));
  warehouse.close();
});

test('2번 묶음: 지점별 목록, 전표, 도서, 지점 열, 분류, 평균의 합계가 맞는다', async () => {
  const all = { ...period, branch: '200', kind: '0' };
  const list = await run('bm291', all);
  assert.deepEqual([...new Set(list.map((r) => r.branchcode))].sort(), ['201', '203', '404']);
  const one = list.find((r) => r.branchcode === '203')!;
  const key = { ...period, bizCode: String(one.bizcode) };
  const slips = await run('bm291/slips', key);
  assert.equal(total(slips, 'total_money'), Number(one.total_money));
  assert.equal(total(await run('bm291/lines', { ...period, buyNo: String(slips[0].buy_no) }), 'buy_money'), Number(slips[0].total_money));
  const books = await run('bm291/by-branch', { from: period.from, to: period.to, bizCode: String(one.bizcode) });
  assert.equal(total(books, 'total'), total(list.filter((r) => r.bizcode === one.bizcode), 'total_ea'));

  const pubs = await run('bm295', all);
  assert.equal(total(pubs, 'total_money'), total(list, 'total_money'));
  const pub = pubs.find((r) => r.branchcode === '203')!;
  const pubKey = { ...period, kind: '0', pubCode: String(pub.pubcode) };
  const pubSlips = await run('bm295/slips', pubKey);
  assert.equal(total(pubSlips, 'total_money'), Number(pub.total_money));
  assert.equal(total(await run('bm295/lines', { ...pubKey, buyNo: String(pubSlips[0].buy_no) }), 'buy_money'), Number(pubSlips[0].total_money));
  const pubBooks = await run('bm295/by-branch', { from: period.from, to: period.to, pubCode: String(pub.pubcode) });
  assert.equal(total(pubBooks, 'total'), total(pubs.filter((r) => r.pubcode === pub.pubcode), 'total_ea'));

  const cats = await run('bm253', { ...period, kind: '0' });
  assert.equal(total(cats, 'total_money'), total(list.filter((r) => r.branchcode === '203'), 'total_money'));
  for (const c of cats) {
    const sub = await run('bm253/sub', { ...period, bookKind: String(c.book_kind), cate1: String(c.cate1) });
    assert.equal(total(sub, 'total_money'), Number(c.total_money), String(c.name));
  }

  const long = await run('bm258', { from: period.from, to: period.to, kind: '0' });
  const pivot = averagePivot(long);
  const sums = totals(pivot.columns, pivot.rows);
  assert.equal(sums.c203, total(long.filter((r) => r.branchcode === '203'), 'cost_amount'));
  assert.ok(Number(sums.r203) > 0 && Number(sums.r203) <= 100);
});

test('2번 묶음: 저장소 결과가 업무 DB와 같다', async () => {
  const warehouse = openWarehouse(dir);
  const stored = (await warehouse.current())!.source;
  const past = { from: d(-60), to: d(-1) };
  for (const path of ['bm291', 'bm295']) {
    const params = { ...past, branch: '200', kind: '0' };
    const live = await run(path, params);
    assert.ok(live.length > 0, path);
    assert.deepEqual(await run(path, params, stored), live, path);
  }
  assert.deepEqual(await run('bm258', { ...past, kind: '0' }, stored), await run('bm258', { ...past, kind: '0' }));
  warehouse.close();
});

test('3번 묶음(반품): 확정 전표만, 목록·전표·상세 합계가 맞고 저장소와 같다', async () => {
  const list = await run('bm351', { ...period, kind: '0' });
  assert.ok(list.length > 1);
  const slips = await run('bm351/slips', { ...period, bizCode: String(list[0].bizcode) });
  assert.equal(total(slips, 'total_money'), Number(list[0].buy_money));
  assert.equal(total(await run('bm351/lines', { ...period, buyNo: String(slips[0].buy_no) }), 'buy_money'), Number(slips[0].total_money));
  assert.equal(total(await run('bm351/export', { ...period, kind: '0' }), 'total_money'), total(list, 'buy_money'));
  // 등록일자 기준은 등록일(확정 전날)로 거른다
  const registered = await run('bm351', { ...period, from: d(-2), to: d(-2), kind: '0', basis: '1' });
  assert.equal(total(registered, 'buy_money'), total(await run('bm351', { ...period, from: d(-1), to: d(-1), kind: '0' }), 'buy_money'));
  // 미확정 전표(39일 전 확정 예정)는 빠진다
  assert.equal((await run('bm356', { ...period, from: d(-39), to: d(-39), kind: '0' })).length, 0);

  const pubs = await run('bm352', { ...period, kind: '0' });
  assert.equal(total(pubs, 'buy_money'), total(list, 'buy_money'));
  const pubSlips = await run('bm352/slips', { ...period, kind: '0', pubCode: String(pubs[0].pubcode) });
  assert.equal(total(pubSlips, 'total_money'), Number(pubs[0].buy_money));
  const goods = await run('bm354', period);
  assert.equal(total(goods, 'buy_money'), total(list, 'buy_money'));
  assert.equal(total(await run('bm354/lines', { ...period, goodscode: String(goods[0].goodscode) }), 'buy_money'), Number(goods[0].buy_money));
  const days = await run('bm356', { ...period, kind: '0' });
  assert.equal(total(days, 'total_money'), total(list, 'buy_money'));
  assert.equal(total(await run('bm357', { ...period, kind: '0' }), 'total_money'), total(days, 'total_money'));

  const warehouse = openWarehouse(dir);
  const stored = (await warehouse.current())!.source;
  const past = { branch: '203', from: d(-60), to: d(-1) };
  for (const [path, params] of [['bm352', { ...past, kind: '0' }], ['bm354', past], ['bm356', { ...past, kind: '0' }], ['bm357', { ...past, kind: '0' }]] as const) {
    const live = await run(path, params);
    assert.ok(live.length > 0, path);
    assert.deepEqual(await run(path, params, stored), live, path);
  }
  warehouse.close();
});

test('4번 묶음(반품 II): 지점별 목록, 팝업, 분류, 평균의 합계가 맞는다', async () => {
  const all = { ...period, branch: '200', kind: '0' };
  const list = await run('bm391', all);
  const one = list.find((r) => r.branchcode === '203')!;
  const key = { ...period, bizCode: String(one.bizcode) };
  const slips = await run('bm391/slips', key);
  assert.equal(total(slips, 'total_money'), Number(one.total_money));
  assert.equal(total(await run('bm391/lines', { ...period, buyNo: String(slips[0].buy_no) }), 'buy_money'), Number(slips[0].total_money));
  const books = await run('bm391/by-branch', { from: period.from, to: period.to, bizCode: String(one.bizcode) });
  assert.equal(total(books, 'total'), total(list.filter((r) => r.bizcode === one.bizcode), 'total_ea'));
  // 등록일자 기준은 팝업에도 같이 걸린다
  const registered = { ...period, from: d(-2), to: d(-2) };
  const [r] = await run('bm391', { ...registered, kind: '0', basis: '1' });
  assert.equal(total(await run('bm391/slips', { ...registered, bizCode: String(r.bizcode), basis: '1' }), 'total_money'), Number(r.total_money));

  const pubs = await run('bm395', all);
  assert.equal(total(pubs, 'total_money'), total(list, 'total_money'));
  const pub = pubs.find((x) => x.branchcode === '203')!;
  const pubKey = { ...period, kind: '0', pubCode: String(pub.pubcode) };
  const pubSlips = await run('bm395/slips', pubKey);
  assert.equal(total(pubSlips, 'total_money'), Number(pub.total_money));
  assert.equal(total(await run('bm395/lines', { ...pubKey, buyNo: String(pubSlips[0].buy_no) }), 'buy_money'), Number(pubSlips[0].total_money));
  const pubBooks = await run('bm395/by-branch', { from: period.from, to: period.to, pubCode: String(pub.pubcode) });
  assert.equal(total(pubBooks, 'total'), total(pubs.filter((x) => x.pubcode === pub.pubcode), 'total_ea'));

  const cats = await run('bm353', { ...period, kind: '0' });
  assert.equal(total(cats, 'total_money'), total(list.filter((x) => x.branchcode === '203'), 'total_money'));
  for (const c of cats) {
    const sub = await run('bm353/sub', { ...period, bookKind: String(c.book_kind), cate1: String(c.cate1) });
    assert.equal(total(sub, 'total_money'), Number(c.total_money), String(c.name));
  }
  const long = await run('bm358', { from: period.from, to: period.to, kind: '0' });
  const pivot = averagePivot(long);
  assert.equal(totals(pivot.columns, pivot.rows).c203, total(long.filter((x) => x.branchcode === '203'), 'cost_amount'));

  const warehouse = openWarehouse(dir);
  const stored = (await warehouse.current())!.source;
  const past = { from: d(-60), to: d(-1) };
  for (const [path, params] of [['bm395', { ...past, branch: '200', kind: '0' }], ['bm358', { ...past, kind: '0' }]] as const) {
    const live = await run(path, params);
    assert.ok(live.length > 0, path);
    assert.deepEqual(await run(path, params, stored), live, path);
  }
  warehouse.close();
});

test('5번 묶음: 전표별 반품(반품서)과 장기미판매', async () => {
  const day = { branch: '203', from: d(-1), to: d(-1) };
  const slips = await run('bm355', day);
  assert.equal(slips.length, 1);
  const lines = await run('bm355/lines', { ...day, buyNo: String(slips[0].buy_no) });
  assert.equal(total(lines, 'buy_money'), Number(slips[0].buy_money));
  assert.equal(total(await run('bm355/export', day), 'buy_money'), Number(slips[0].buy_money));
  // 반품일자(등록일) 기준과 전표번호 조회
  assert.equal((await run('bm355', { ...day, from: d(-2), to: d(-2), basis: '1' }))[0].buy_no, slips[0].buy_no);
  assert.equal((await run('bm355', { ...day, from: d(-30), to: d(-30), returnNo: String(slips[0].buy_no) })).length, 1);
  const [head] = await run('bm355/slip', { ...day, buyNo: String(slips[0].buy_no) });
  assert.equal(head.transname, '샘플운송');
  assert.ok(head.branch_name && head.bizname);

  const q = { branch: '201', from: d(0), to: d(0), gubun: '0', lastDate: '20261231', excludeZero: '1' };
  const unsold = await run('bm359', q);
  assert.ok(unsold.length > 0 && unsold.every((r) => Number(r.stock_ea) > 0));
  assert.ok((await run('bm359', { ...q, excludeZero: '0' })).length > unsold.length);
  assert.equal((await run('bm359', { ...q, lastDate: '20260101' })).length, 0);
  const located = await run('bm359', { ...q, locate: 'A02' });
  assert.ok(located.length > 0 && located.length < unsold.length);
  assert.ok((await run('bm359/locations', {})).some((r) => r.code === 'A01'));
});

test('반품서 합계의 한글 금액', () => {
  assert.equal(hangulNumber(0), '영');
  assert.equal(hangulNumber(153000), '일십오만삼천');
  assert.equal(hangulNumber(100000001), '일억일');
  assert.equal(hangulNumber(-12010), '-일만이천일십');
});

test('6번 묶음(재고): 목록과 상세 합계가 맞는다', async () => {
  const q = { branch: '201' };
  const books = await run('bm951', q);
  assert.ok(books.length > 0 && Number(books[0].all_rows) === books.length);
  assert.equal(total(books, 'stock_ea'), Number(books[0].all_stock_ea));
  assert.ok((await run('bm951', { ...q, goodsName: String(books[0].goodsname) })).length >= 1);

  const biz = await run('bm952', { ...q, kind: '0' });
  const mine = await run('bm952/books', { ...q, kind: '0', bizCode: String(biz[0].bizcode) });
  for (const f of ['stock_ea', 'return_ea', 'total_ea']) assert.equal(total(mine, f), Number(biz[0][f === 'stock_ea' ? 'commit_ea' : f]) + (f === 'stock_ea' ? Number(biz[0].sellout_ea) + Number(biz[0].cashbuy_ea) : 0), f);
  assert.ok((await run('bm952', { ...q, kind: '0', stockZero: '0' })).length >= biz.length);

  const pubs = await run('bm953', { ...q, kind: '0' });
  assert.equal(total(pubs, 'total_ea'), total(biz, 'total_ea'));
  const theirs = await run('bm953/books', { ...q, kind: '0', pubCode: String(pubs[0].pubcode) });
  assert.equal(total(theirs, 'total_ea'), Number(pubs[0].total_ea));
  assert.ok((await run('bm953/books', { ...q, kind: '0', pubCode: String(pubs[0].pubcode), stockZero: '0' })).length >= theirs.length);

  const cats = await run('bm957', { ...q, kind: '0' });
  assert.equal(total(cats, 'total_ea'), total(biz, 'total_ea'));
  assert.ok(Math.abs(total(cats, 'ea_share') - 100) < 0.001);
  for (const c of cats) {
    const key = { ...q, bookKind: String(c.book_kind), cate1: String(c.cate1) };
    assert.equal(total(await run('bm957/sub', key), 'total_ea'), Number(c.total_ea), String(c.name));
    assert.equal(total(await run('bm957/books', key), 'total_ea'), Number(c.total_ea), String(c.name));
  }
});

test('7번 묶음(시제·조사·조정·로스): 합계가 맞는다', async () => {
  for (const [path, word] of [['bm954', '매입처'], ['bm955', '출판사']] as const) {
    const long = await run(path, {});
    const pivot = stockPivot(long, word);
    assert.ok(pivot.rows.length > 0, path);
    assert.equal(totals(pivot.columns, pivot.rows).q201, total(long.filter((r) => r.branchcode === '201'), 'ea'), path);
  }
  const pubs = await run('bm956', { branch: '201', bizCode: '10001' });
  assert.ok(pubs.length > 0);
  const books = await run('bm956/books', { branch: '201', pubCode: String(pubs[0].pubcode) });
  const stock = await run('bm956/stock', { branch: '201', goodscode: String(books[0].goodscode) });
  assert.equal(total(stock, 'total_ea'), Number(books[0].total_ea));

  const q = { branch: '201', from: d(0), to: d(0) };
  const surveys = await run('bm923', { ...q, checkDiv: '1' });
  assert.ok(surveys.length > 0);
  const s0 = surveys[0];
  const lines = await run('bm923/lines', {
    branch: '201', checkDiv: '1', deciKey: String(s0.deci_key), regKey: String(s0.reg_key), regIndex: String(s0.reg_index), pubbizCode: String(s0.pubbiz_code),
  });
  assert.equal(total(lines, 'differ_ea'), Number(s0.differ_ea));
  assert.equal(total(await run('bm931', q), 'differ_ea'), total(surveys, 'differ_ea'));

  const loss = await run('bm978', { branch: '201' });
  const lost = await run('bm978/books', { branch: '201', bizCode: String(loss[0].bizcode) });
  assert.equal(total(lost, 'loss_quty'), Number(loss[0].loss_quty));
  assert.equal(total(await run('bm977', { branch: '201' }), 'loss_quty'), total(loss, 'loss_quty'));
});

test('8번 묶음(재고추이): 현재고 식, 네 화면의 합이 맞고 전재고가 이어진다', async () => {
  const q = { branch: '201', from: d(-10), to: d(0), kind: '0' };
  const goods = await run('bm971', q);
  const biz = await run('bm972', q);
  const days = await run('bm973', q);
  const months = await run('bm974', q);
  assert.ok(goods.length > 0 && biz.length > 0 && days.length > 1);
  const r = goods[0];
  assert.equal(Number(r.stock_ea), Number(r.prior_ea) + Number(r.buy_ea) - Number(r.ret_ea) - Number(r.sale_ea)
    + Number(r.in_ea) - Number(r.out_ea) - Number(r.gift_ea) + Number(r.differ_ea));
  // 매입처가 정해진 줄만 매입처별·일자별에 들어간다. 샘플은 모두 매입처가 있다
  assert.equal(total(biz, 'stock_ea'), total(goods, 'stock_ea'));
  assert.equal(Number(days.at(-1)!.stock_ea), total(biz, 'stock_ea'));
  assert.equal(Number(months.at(-1)!.stock_ea), total(biz, 'stock_ea'));
  assert.equal(Number(days[0].stock_ea), total(biz, 'prior_ea'));
  assert.equal(total(days, 'sale_ea'), total(biz, 'sale_ea'));
  // 앞 기간의 현재고 = 다음 기간의 전재고(점간이동 포함)
  const before = await run('bm972', { ...q, from: d(-40), to: d(-11) });
  assert.equal(total(before, 'stock_ea'), total(biz, 'prior_ea'));

  // 저장소에서 읽어도 같다
  await runLoad({ source, dir, today });
  const warehouse = openWarehouse(dir);
  const stored = (await warehouse.current())!.source;
  const past = { ...q, to: d(-1) };
  for (const path of ['bm971', 'bm972', 'bm973', 'bm974']) {
    const live = await run(path, past);
    assert.ok(live.length > 0, path);
    assert.deepEqual(await run(path, past, stored), live, path);
  }
  warehouse.close();

  const pairs = flowPairs(biz, (x) => String(x.bizname), flowTotal(biz));
  assert.equal(pairs.length, biz.length * 2 + 2);
  assert.equal(pairs.at(-2)!.stock, total(biz, 'stock_ea'));
});

test('예금 입금현황: 목록과 상세 합계가 맞고, 지점 권한을 지킨다', async () => {
  const q = { branch: '200', from: d(-29), to: d(0) };
  let all = 0;
  for (const path of ['bm486', 'bm487', 'bm488']) {
    const rows = await run(path, q);
    assert.ok(rows.length > 0, path);
    for (const row of rows) {
      const lines = await run(`${path}/lines`, { ...q, branch: String(row.branchcode), key: String(row.key) });
      assert.equal(total(lines, 'deposit_money'), Number(row.deposit_money), path);
    }
    all ||= total(rows, 'deposit_money');
    assert.equal(total(rows, 'deposit_money'), all, path);
  }
  assert.ok((await run('bm486', { ...q, branch: '202' })).every((r) => r.branchcode === '202'));
  // 지점 하나만 허용된 사용자는 전 지점과 다른 지점을 볼 수 없다
  const one = { ...user, branches: [{ code: '201', name: '' }] };
  for (const branch of ['200', '202']) {
    await assert.rejects(REPORTS.bm486.run(source, one, REPORTS.bm486.params.parse({ ...q, branch })));
  }
});

test('특판 매출: 일보·월보·매입처·매출처·출판사·상품의 합계가 서로 맞는다', async () => {
  const q = { branch: '200', from: d(-100), to: d(0) };
  const days = await run('bm453', q);
  const months = await run('bm454', q);
  for (const f of ['out_money', 'in_money', 'bill_money', 'fee_money']) assert.equal(total(months, f), total(days, f), f);
  assert.ok(total(days, 'out_money') > 0 && total(days, 'in_money') > 0 && total(days, 'bill_money') > 0);
  const day = String(days[0].key);
  assert.equal(total(await run('bm453/lines', { ...q, from: day, to: day }), 'sales'), Number(days[0].sales));
  assert.equal(total(await run('bm454/days', q), 'sales'), total(days, 'sales'));

  const suppliers = await run('bm455', q);
  const customersRows = await run('bm456', q);
  const pubs = await run('bm457', q);
  assert.equal(total(suppliers, 'sale_money'), total(days, 'sales'));
  assert.equal(total(customersRows, 'sale_money'), total(days, 'sales'));
  assert.equal(total(pubs, 'sale_money'), total(days, 'sales'));
  assert.equal(total(suppliers, 'buy_money'), total(customersRows, 'buy_money'));

  const balance = await run('bm451', q);
  assert.equal(total(balance, 'sales'), total(days, 'sales'));
  for (const r of balance) assert.equal(Number(r.balance), Number(r.pmoney) + Number(r.sales) - Number(r.money1) - Number(r.money2));
  // 앞 기간의 미수금액이 다음 기간의 전미수금액이 된다
  const before = await run('bm451', { ...q, from: d(-200), to: d(-101) });
  assert.equal(total(before, 'balance'), total(balance, 'pmoney'));

  const goods = await run('bm458', { ...q, goods: '' });
  const lines = await run('bm458/lines', { ...q, goodscode: String(goods[0].goodscode) });
  assert.equal(total(lines, 'deli_ea') + total(lines, 'return_ea'), Number(goods[0].deli_ea));
});

test('특판 집계·잔액·원장: 네 화면과 451의 잔액이 같다', async () => {
  const q = { branch: '201', from: d(-40), to: d(0) };
  const credit = await run('bm461', { ...q, noZero: '0', onlySales: '0', bizName: '' });
  const summaryRows = await run('bm459', q);
  const period451 = await run('bm451', q);
  assert.ok(credit.length > 0);
  assert.equal(total(credit, 'balance'), total(period451, 'balance'));
  assert.equal(total(summaryRows, 'balance'), total(credit, 'balance'));
  assert.equal(total(summaryRows, 'm_sales'), total(credit, 'sales'));
  const one = credit.find((r) => Number(r.sales) !== 0)!;
  const key = { ...q, bizCode: String(one.bizcode) };
  const book = await run('bm452', key);
  assert.equal(book[0].balance, one.prev);
  assert.equal(book.at(-1)!.balance, one.balance);
  assert.ok(book.slice(1, -1).every((r) => r.description));
  const months = await run('bm460', { ...key, from: `${d(0).slice(0, 4)}0101`, to: d(0) });
  assert.equal(months.length, 13);
  assert.equal(months.at(-1)!.balance, one.balance);
  assert.ok((await run('bm461', { ...q, noZero: '1', onlySales: '1', bizName: '' })).every((r) => Number(r.balance) !== 0));
});

test('특판 진행현황: 목록의 금액과 전표 도서의 합이 같고, 수금·견적이 조회된다', async () => {
  const q = { branch: '201', from: d(-100), to: d(0), bizName: '' };
  for (const [path, money, sign] of [['bm450', 'out_totalmoney', '2'], ['bm419', 'in_totalmoney', '4']] as const) {
    const list = await run(path, q);
    assert.ok(list.length > 0, path);
    const one = list.find((r) => r.state === sign)!;
    const lines = await run(`${path}/lines`, { ...q, no: String(one.no) });
    assert.equal(total(lines, 'amount'), Number(one[money]), path);
    assert.equal(total(lines, 'supply') + total(lines, 'vat'), total(lines, 'amount'));
    assert.ok((await run(`${path}/head`, { ...q, no: String(one.no) }))[0].branch_name);
  }
  assert.ok((await run('bm415', q)).every((r) => r.state === '1' || r.state === '3'));
  const quotes = await run('bm410', q);
  assert.equal(total(await run('bm410/lines', { ...q, no: String(quotes[0].no) }), 'amount'), Number(quotes[0].totalmoney));
  const bills = await run('bm423', q);
  assert.equal(total(bills, 'cash_money'), total(await run('bm451', { branch: '201', from: q.from, to: q.to }), 'money1') / 3);
  const name = String(bills[0].name);
  assert.ok((await run('bm423', { ...q, bizName: name.slice(0, 3) })).length > 0);
  assert.equal((await run('bm423', { ...q, bizName: name.slice(1) })).length, 0);
});

test('지불: 일보·월보·매입처별 합계가 같고, 지불예정의 잔액 식이 맞는다', async () => {
  const q = { branch: '200', from: d(-60), to: d(0), kind: '0' };
  const days = await run('bm755', q);
  const months = await run('bm756', q);
  const suppliers = await run('bm753', { ...q, bizName: '' });
  assert.ok(days.length > 1 && total(days, 'total') > 0);
  for (const f of ['total', 'settle_money', 'account_money']) {
    assert.equal(total(months, f), total(days, f), f);
    assert.equal(total(suppliers, f), total(days, f), f);
  }
  const day = String(days.at(-1)!.key);
  assert.equal(total(await run('bm755/lines', { ...q, from: day, to: day }), 'total'), Number(days.at(-1)!.total));
  const one = suppliers[0];
  const lines = await run('bm753/lines', { ...q, branch: String(one.branchcode), bizCode: String(one.bizcode) });
  assert.equal(total(lines, 'total'), Number(one.total));
  // 지점 분류 2는 '3'으로 시작하는 지점이라 샘플에 없다
  assert.equal((await run('bm755', { ...q, group: '2' })).length, 0);

  const fixedRows = await run('bm713', { branch: '201', month: d(0).slice(0, 6) });
  assert.equal(fixedRows.length, 1);
  assert.equal(fixedRows[0].sum_money, 123);

  const planRows = await run('bm7113', { branch: '201', from: d(-10), to: d(0), kind: '0', payKind: '0', payBill: '' });
  const mine = planRows.find((r) => r.bizcode === '10001')!;
  assert.equal(mine.net, Number(mine.buy) - Number(mine.ret));
  assert.equal(mine.closing, Number(mine.opening) + Number(mine.buy) - Number(mine.ret) - Number(mine.paid) + 700 + 90);
  assert.equal(mine.gap, Number(mine.closing) - 150);
  assert.equal(mine.prev_stock, 60);
  // 다음 기간의 기초잔액은 앞 기간의 기말잔액
  const next = await run('bm7113', { branch: '201', from: d(-30), to: d(-11), kind: '0', payKind: '0', payBill: '' });
  assert.equal(next.find((r) => r.bizcode === '10001')!.closing, mine.opening);
});

test('지불 잔액·집계·대비: 758의 잔액과 759의 현잔액이 같고, 757의 지불이 753과 같다', async () => {
  const year = d(0).slice(0, 4);
  const months = await run('bm758', { branch: '201', bizCode: '10001', year });
  assert.equal(months[0].month, '전월잔액');
  const sum = months.at(-1)!;
  const body = months.slice(1, -1);
  assert.ok(body.length > 0);
  for (const f of ['buy', 'ret', 'paid', 'settle', 'account', 'sale']) assert.equal(total(body, f), Number(sum[f]), f);
  assert.equal(sum.balance, Number(months[0].balance) + Number(sum.buy) - Number(sum.ret) - Number(sum.paid) + Number(sum.settle) + Number(sum.account));
  // 전년 말 잔액은 다음 해의 전월잔액
  assert.equal((await run('bm758', { branch: '201', bizCode: '10001', year: String(Number(year) + 1) }))[0].balance, sum.balance);

  const q = { branch: '201', from: `${year}0101`, to: d(0), kind: '0' };
  const rows = await run('bm759', q);
  const mine = rows.find((r) => r.bizcode === '10001')!;
  assert.equal(mine.left_money, months[0].balance);
  assert.equal(mine.balance, sum.balance);
  assert.ok((await run('bm759', { ...q, noEmpty: '0' })).length >= rows.length);

  const range = { from: d(-60), to: d(0), payFrom: d(-60), payTo: d(0), kind: '0' };
  const paid = total(await run('bm753', { branch: '200', from: d(-60), to: d(0), kind: '0', bizName: '' }), 'total');
  const buys = await run('bm757', range);
  assert.equal(total(buys, 'paid'), paid);
  const sales = await run('bm761', range);
  assert.equal(total(sales, 'paid'), paid);
  assert.ok(total(sales, 'base') > 0);
  const pivot = ratioPivot(buys, '매입');
  assert.equal(total(pivot.rows, 'b'), total(buys, 'base'));
  const t = totals(pivot.columns, pivot.rows);
  assert.equal(t.r, (Number(t.p) / Number(t.b)) * 100);
  // 지점 분류 2는 '3'으로 시작하는 지점이라 샘플에 없다
  assert.equal((await run('bm757', { ...range, group: '2' })).length, 0);
});

test('거래원장: 751·760·752의 잔액이 759와 같고, 상세 창의 합이 원장과 같다', async () => {
  const q = { branch: '201', bizCode: '10001', from: d(-60), to: d(0) };
  const daily = await run('bm751', q);
  const last = daily.at(-1)!;
  const body = daily.slice(1, -1);
  assert.equal(daily[0].day, '전월잔액');
  assert.ok(body.length > 1);
  for (const f of ['buy1', 'buy2', 'ret', 'paid', 'settle', 'account']) assert.equal(total(body, f), Number(last[f]), f);
  assert.equal(last.balance, body.at(-1)!.balance);
  const year = (await run('bm759', { branch: '201', from: q.from, to: q.to, kind: '0', noEmpty: '0' })).find((r) => r.bizcode === '10001')!;
  assert.equal(last.balance, year.balance);
  // 앞 기간의 잔액이 다음 기간의 전월잔액
  assert.equal((await run('bm751', { ...q, from: d(-30) }))[0].balance, (await run('bm751', { ...q, to: d(-31) })).at(-1)!.balance);

  const slipRows = await run('bm760', q);
  assert.equal(slipRows[0].balance, daily[0].balance);
  assert.equal(slipRows.at(-1)!.balance, last.balance);
  assert.equal(slipRows.at(-1)!.buy, Number(last.buy1) + Number(last.buy2));
  const bought = slipRows.find((r) => r.gubun === '10')!;
  assert.match(String(bought.remark), / \d+종$/);
  const lines = await run('bm760/buy-lines', { ...q, from: String(bought.recDate), to: String(bought.recDate), buyNo: String(bought.slip) });
  assert.ok(lines.length > 0);

  const day = body.find((r) => Number(r.paid) > 0)!;
  const at = { ...q, from: String(day.key), to: String(day.key) };
  assert.equal(total(await run('bm751/pays', at), 'total'), Number(day.paid));
  const buyDay = body.find((r) => Number(r.buy1) + Number(r.buy2) > 0)!;
  const buys = await run('bm751/buys', { ...q, from: String(buyDay.key), to: String(buyDay.key) });
  assert.equal(total(buys, 'total_money'), Number(buyDay.buy1) + Number(buyDay.buy2));

  const all = { branches: '201,203', bizCode: '10001', from: q.from, to: q.to };
  const merged = await run('bm752', all);
  assert.ok(Number(merged.at(-1)!.paid) >= Number(last.paid));
  const d2 = merged.slice(1, -1).find((r) => Number(r.paid) > 0)!;
  const byBranch = await run('bm752/branches', { ...all, from: String(d2.key), to: String(d2.key) });
  for (const f of ['buy1', 'buy2', 'ret', 'paid', 'settle', 'account']) assert.equal(total(byBranch, f), Number(d2[f]), f);
  // 마지막 값 합계: 인쇄의 누계 잔액
  assert.equal(totals(LEDGER2_COLUMNS.daily, daily.slice(0, -1)).balance, last.balance);
});

test('잔액 추이: 772·773·774의 잔액이 같고, 월·일 팝업의 합이 본표와 같다', async () => {
  const q = { branch: '201', from: d(-40), to: d(0), kind: '0' };
  const bySupplier = await run('bm772', { ...q, bizName: '' });
  const daily = await run('bm773', q);
  assert.equal(total(bySupplier, 'left_money'), Number(daily[0].balance));
  assert.equal(total(bySupplier, 'right_money'), Number(daily.at(-1)!.balance));
  for (const f of ['buy', 'ret', 'paid', 'settle', 'account']) assert.equal(total(bySupplier, f), Number(daily.at(-1)![f]), f);

  const year = d(0).slice(0, 4);
  const months = await run('bm774', { branch: '201', kind: '0', year });
  const last = months.at(-2)!;
  const days = await run('bm774/days', { branch: '201', kind: '0', month: String(last.key) });
  assert.equal(days[0].balance, months.at(-3)!.balance);
  assert.equal(days.at(-1)!.balance, last.balance);
  assert.equal(months.at(-1)!.balance, (await run('bm773', { ...q, from: `${year}0101`, to: `${year}1231` })).at(-1)!.balance);

  const m = String(last.key);
  const at = { branch: '201', kind: '0', from: `${m}01`, to: `${m}31` };
  for (const word of ['buy', 'return'] as const) {
    const field = word === 'buy' ? 'buy' : 'ret';
    const list = await run(`bm774/${word}-biz`, at);
    assert.equal(total(list, 'money'), Number(last[field]), word);
    const slips = await run(`bm774/${word}-slips`, { ...at, bizCode: String(list[0].bizcode) });
    assert.equal(total(slips, 'total_money'), Number(list[0].money), word);
    const lines = await run(`bm774/${word}-lines`, { ...at, branch: String(slips[0].branchcode), buyNo: String(slips[0].buy_no) });
    assert.ok(lines.length > 0, word);
  }
  assert.equal(total(await run('bm774/pays', { ...at, bizName: '' }), 'total'), Number(last.paid));
  assert.equal(total(await run('bm774/settles', at), 'money'), Number(last.settle));
  assert.equal(total(await run('bm774/compares', at), 'dd_settle_money'), Number(last.account));
  // 전 지점은 지점 하나의 합보다 크거나 같다
  assert.ok(total(await run('bm772', { ...q, branch: '200', bizName: '' }), 'paid') >= total(bySupplier, 'paid'));
});

test('장부대조·조정: 합이 잔액 화면과 같고, 원장의 상세 창도 같은 조회를 쓴다', async () => {
  const q = { branch: '201', from: d(-40), to: d(0) };
  const settles = await run('bm709', q);
  const compares = await run('bm706', q);
  const last = (await run('bm773', { ...q, kind: '0' })).at(-1)!;
  assert.ok(settles.length > 0 && compares.length > 0);
  assert.equal(total(settles, 'money'), Number(last.settle));
  assert.equal(total(compares, 'dd_settle_money'), Number(last.account));
  // 이름 일부와 고른 코드
  assert.equal((await run('bm709', { ...q, bizName: '없는매입처' })).length, 0);
  const mine = await run('bm709', { ...q, bizCode: '10001' });
  for (const screen of ['bm751', 'bm760', 'bm752', 'bm772']) {
    assert.deepEqual(await run(`${screen}/settles`, { ...q, bizCode: '10001' }), mine, screen);
    assert.equal((await run(`${screen}/compares`, { ...q, bizCode: '10001' })).length, compares.length, screen);
  }
});

test('수불현황: 매입·반품현황(II)와 줄·값이 같고, 상세 창도 같다', async () => {
  const q = { branch: '200', from: d(-90), to: d(0), kind: '0', bizName: '', basis: '0' };
  const inout = await run('bm299', q);
  const bought = await run('bm291', q);
  const returned = await run('bm391', q);
  const keys = (rows: Row[]) => new Set(rows.map((r) => `${r.branchcode}|${r.bizcode}`));
  assert.equal(inout.length, new Set([...keys(bought), ...keys(returned)]).size);
  assert.ok(bought.length > 0 && returned.length > 0);
  for (const f of ['commit_ea', 'commit_money', 'sellout_money', 'cashbuy_money', 'total_ea', 'total_money']) {
    assert.equal(total(inout, `buy_${f}`), total(bought, f), f);
    assert.equal(total(inout, `ret_${f}`), total(returned, f), f);
  }
  const one = inout.find((r) => Number(r.buy_total_ea) && Number(r.ret_total_ea))!;
  const at = { branch: String(one.branchcode), bizCode: String(one.bizcode), from: q.from, to: q.to };
  assert.deepEqual(await run('bm299/buy/slips', at), await run('bm291/slips', at));
  assert.deepEqual(await run('bm299/return/slips', { ...at, basis: '0' }), await run('bm391/slips', { ...at, basis: '0' }));
});

test('수불현황은 프로그램 권한 없이 모든 직원에게 보인다', async () => {
  const webdb = openWebDb(':memory:');
  for (const empNo of ['S0001', 'S0003']) assert.ok((await loadUser(source, webdb, empNo)).menu.includes('bm299'), empNo);
  webdb.close();
});
