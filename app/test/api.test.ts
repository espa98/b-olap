import assert from 'node:assert/strict';
import { after, before, test } from 'node:test';
import { buildApp } from '../server/app.ts';
import { sampleSetup, SAMPLE_PASSWORD, ymd } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { openWebDb } from '../server/webdb.ts';
import { COLUMNS, totals, type Row } from '../shared/screens.ts';

const today = new Date(2026, 11, 13);
const daysAgo = (n: number) => ymd(new Date(2026, 11, 13 - n));
const PERIOD = { from: daysAgo(90), to: ymd(today) }; // salede와 tsalede에 걸친 기간

let source: DataSource;
let app: Awaited<ReturnType<typeof buildApp>>;
const webdb = openWebDb(':memory:');

before(async () => {
  source = await duckDbSource(sampleSetup(today));
  app = await buildApp(source, webdb);
});
after(async () => {
  await app.close();
  await source.close();
  webdb.close();
});

async function login(id: string, password = SAMPLE_PASSWORD) {
  const res = await app.inject({ method: 'POST', url: '/api/login', payload: { id, password } });
  return { res, cookie: res.cookies[0] ? `${res.cookies[0].name}=${res.cookies[0].value}` : '' };
}
async function get(cookie: string, path: string, query: Record<string, string> = {}) {
  const res = await app.inject({ method: 'GET', url: `/api/${path}?${new URLSearchParams(query)}`, headers: { cookie } });
  return { status: res.statusCode, body: res.json() as { rows: Row[]; message?: string; [k: string]: any } };
}
const sum = (rows: Row[], field: string) => rows.reduce((a, r) => a + Number(r[field]), 0);
const scalar = async (sql: string) => Number((await source.query(sql))[0].v);
const bothTables = (select: string, where: string) =>
  `select ${select} as v from (select * from salede union all select * from tsalede) t where ${where}`;
const inPeriod = `sale_date between '${PERIOD.from}' and '${PERIOD.to}' and salediv_flag in ('1','2')`;

test('로그인: 틀린 비밀번호, 퇴직 계정, 잠금', async () => {
  assert.equal((await login('hq', 'wrong')).res.statusCode, 401);
  assert.equal((await login('retired')).res.json().message, '퇴직 계정입니다');
  for (let i = 0; i < 5; i++) await login('nobody', 'x');
  assert.equal((await login('nobody', 'x')).res.statusCode, 429);
  assert.ok(!JSON.stringify(webdb.auditRows()).includes(SAMPLE_PASSWORD), '비밀번호는 기록하지 않는다');
});

test('세션 없이는 401, 쿠키는 HttpOnly, 로그아웃 뒤에는 쓸 수 없다', async () => {
  assert.equal((await get('', 'me')).status, 401);
  const { res, cookie } = await login('hq');
  assert.equal(res.cookies[0].httpOnly, true);
  assert.equal((await get(cookie, 'me')).status, 200);
  await app.inject({ method: 'POST', url: '/api/logout', headers: { cookie }, payload: {} });
  assert.equal((await get(cookie, 'me')).status, 401);
});

test('지점·메뉴 권한은 서버가 강제한다', async () => {
  const { cookie } = await login('staff'); // 202 소속, 4111 차단
  const me = (await get(cookie, 'me')).body;
  assert.deepEqual(me.branches.map((b: { code: string }) => b.code), ['202']);
  // 수불현황(bm299)은 프로그램 권한 없이 모두에게 보인다
  assert.deepEqual(me.menu, ['bm299', 'bm151', 'bm152', 'bm654', 'bm659', 'bm661']);
  assert.equal((await get(cookie, 'reports/bm151', { ...PERIOD, branch: '201' })).status, 403);
  assert.equal((await get(cookie, 'reports/bm651', { ...PERIOD, branch: '202', kind: '0' })).status, 403);
  assert.ok(webdb.auditRows().some((r) => r.event === 'denied'));
});

test('지점 예외 설정이 있는 B 권한은 예외 지점을 쓴다', async () => {
  webdb.addBranchException('S0002', '202');
  webdb.addBranchException('S0002', '205');
  const { cookie } = await login('branch');
  const me = (await get(cookie, 'me')).body;
  assert.deepEqual(me.branches.map((b: { code: string }) => b.code), ['202']);
});

test('입력 검증', async () => {
  const { cookie } = await login('hq');
  const bad = async (query: Record<string, string>) => (await get(cookie, 'reports/bm151', { branch: '201', ...query })).status;
  assert.equal(await bad({ from: '20261213', to: '20261201' }), 400);
  assert.equal(await bad({ from: '20260231', to: '20261201' }), 400);
  assert.equal(await bad({ from: '20240101', to: '20261201' }), 400);
  assert.equal(await bad({ from: "2026' or", to: '20261201' }), 400);
  assert.equal((await get((await login('branch')).cookie, 'reports/bm151', { ...PERIOD, branch: '200' })).status, 403, '전 지점은 권한이 있는 사용자만');
});

test('전 지점: 상품별·매입처별 현황이 모든 지점을 합산하고, 상세 합계가 목록과 같다 (담당자 확인)', async () => {
  const { cookie } = await login('hq');
  const all = { ...PERIOD, branch: '200' };
  const main = (await get(cookie, 'reports/bm151', all)).body.rows;
  assert.equal(sum(main, 'sale_ea'), await scalar(bothTables('sum(ea)', `${inPeriod} and salediv_flag in ('1','2')`)));
  const biz = main[0];
  const pubs = (await get(cookie, 'reports/bm151/pubs', { ...all, bizCode: String(biz.bizcode) })).body.rows;
  assert.equal(sum(pubs, 'sale_price'), Number(biz.sale_price), '출판사별 합계 = 목록 금액');
  assert.equal(sum(pubs, 'sale_ea'), Number(biz.sale_ea));
  const goods = (await get(cookie, 'reports/bm151/goods', { ...all, bizCode: String(biz.bizcode), pubCode: String(pubs[0].pubcode) })).body.rows;
  assert.equal(sum(goods, 'sale_price'), Number(pubs[0].sale_price), '도서별 합계 = 출판사 행');
  const one = (await get(cookie, 'reports/bm659', { ...all, bizName: '', kind: '0' })).body.rows;
  assert.ok(one.length > 0, '전체 구분 + 전 지점');
});

test('uBM151: 목록 합계가 원자료와 같고, 상세 합계가 목록 행과 같다', async () => {
  const { cookie } = await login('hq');
  const q = { ...PERIOD, branch: '201' };
  const main = (await get(cookie, 'reports/bm151', q)).body.rows;
  assert.equal(sum(main, 'sale_ea'), await scalar(bothTables('sum(ea)', `branchcode='201' and ${inPeriod}`)));
  const row = main[0];
  const pubs = (await get(cookie, 'reports/bm151/pubs', { ...q, bizCode: String(row.bizcode) })).body.rows;
  assert.equal(sum(pubs, 'sale_price'), row.sale_price);
  const goods = (await get(cookie, 'reports/bm151/goods', { ...q, bizCode: String(row.bizcode), pubCode: String(pubs[0].pubcode) })).body.rows;
  assert.equal(sum(goods, 'sale_ea'), pubs[0].sale_ea);

  // 엑셀용 일괄 조회가 행마다 조회한 것과 같다
  const all = (await get(cookie, 'reports/bm151/export', q)).body.rows;
  const strip = (rows: Row[]) => rows.map(({ level, bizcode, pubcode, ...r }) => r);
  assert.deepEqual(strip(all.filter((r) => r.level === 'pub' && r.bizcode === row.bizcode)), strip(pubs));
  assert.deepEqual(strip(all.filter((r) => r.level === 'goods' && r.bizcode === row.bizcode && r.pubcode === pubs[0].pubcode)), strip(goods));
});

test('uBM651: 전 지점 합계, 원가(%) 합계는 합계 값에서 다시 계산', async () => {
  const { cookie } = await login('hq');
  const rows = (await get(cookie, 'reports/bm651', { ...PERIOD, branch: '200', kind: '0' })).body.rows;
  assert.equal(new Set(rows.map((r) => r.branchcode)).size, 12);
  assert.equal(sum(rows, 'sale_ea'), await scalar(bothTables('sum(ea)', inPeriod)));
  assert.equal(sum(rows, 'sale_buy'), await scalar(bothTables('sum(trunc(ea*price*buy_rate*0.01))', inPeriod)));
  const t = totals(COLUMNS.bm651, rows);
  assert.equal(t.rate_price, (Number(t.sale_buy) / Number(t.sale_price)) * 100);

  const one = rows.find((r) => r.branchcode === '201')!;
  const q = { ...PERIOD, branch: '201', bizCode: String(one.bizcode) };
  for (const path of ['reports/bm651/pubs', 'reports/bm651/goods']) {
    assert.equal(sum((await get(cookie, path, q)).body.rows, 'sale_ea'), one.sale_ea, path);
  }
});

test('uBM653: 열은 운영 중인 지점 전체이고, 권한 없는 지점의 값은 가린다 (담당자 확인)', async () => {
  const q = { ...PERIOD, bizCode: '10001' };
  const hq = (await get((await login('hq')).cookie, 'reports/bm651/by-branch', q)).body.rows;
  const columns = Object.keys(hq[0]).filter((k) => /^b\d{3}$/.test(k));
  assert.ok(columns.length >= 12);
  assert.equal(
    columns.reduce((a, k) => a + sum(hq, k), 0),
    await scalar(bothTables('sum(ea)', `bizcode='10001' and ${inPeriod}`)),
  );
  const branch = (await get((await login('branch')).cookie, 'reports/bm651/by-branch', q)).body.rows;
  assert.deepEqual(Object.keys(branch[0]).filter((k) => /^b\d{3}$/.test(k)), columns, '열은 같다');
  for (const r of branch) {
    assert.equal(typeof r.b202, 'number', '허용 지점은 값이 있다');
    for (const k of columns.filter((c) => c !== 'b202')) assert.equal(r[k], null, `${k}는 가려진다`);
  }
  assert.ok(branch.length <= hq.length, '허용 지점에 판매가 없는 행은 나오지 않는다');
});

test('uBM659: 도서(구분 1)는 나오지 않고 합계가 원자료와 같다', async () => {
  const { cookie } = await login('hq');
  const q = { ...PERIOD, branch: '201', bizName: '' };
  const rows = (await get(cookie, 'reports/bm659', { ...q, kind: '4' })).body.rows;
  assert.ok(rows.length > 0);
  const expected = await scalar(
    bothTables('sum(sale_money)', `branchcode='201' and ${inPeriod} and goodscode in (select goodscode from goods where book_or_not='4')`),
  );
  assert.equal(sum(rows, 'sale_money'), expected);
  assert.equal((await get(cookie, 'reports/bm659', { ...q, kind: '1' })).body.rows.length, 0);
  const everything = (await get(cookie, 'reports/bm659', { ...q, kind: '0' })).body.rows;
  assert.ok(everything.length > rows.length, '구분 "전체"는 구분 조건 없이 조회(도서 제외는 원본과 같음)');
});

test('출판사별 판매현황: 목록·도서·엑셀 합계가 매입처별과 같고, 미등록 출판사 상세도 열린다', async () => {
  const { cookie } = await login('hq');
  const q = { ...PERIOD, branch: '201' };
  const main = (await get(cookie, 'reports/bm152', q)).body.rows;
  const byBiz = (await get(cookie, 'reports/bm151', q)).body.rows;
  assert.equal(sum(main, 'sale_price'), sum(byBiz, 'sale_price'));
  const goods = (await get(cookie, 'reports/bm152/goods', { ...q, pubCode: String(main[0].pubcode) })).body.rows;
  assert.equal(sum(goods, 'sale_price'), Number(main[0].sale_price));
  const all = (await get(cookie, 'reports/bm152/export', q)).body.rows;
  assert.equal(sum(all, 'sale_price'), sum(main, 'sale_price'));
  assert.equal((await get(cookie, 'reports/bm152/goods', { ...q, pubCode: '-' })).status, 200);
});

test('출판사별 판매현황(II): 전 지점 합계, 상세 두 팝업의 수량이 목록과 같다', async () => {
  const { cookie } = await login('hq');
  const rows = (await get(cookie, 'reports/bm654', { ...PERIOD, branch: '200' })).body.rows;
  const first = rows[0];
  const code = String(first.pubcode);
  const books = (await get(cookie, 'reports/bm654/goods', { ...PERIOD, branch: String(first.branchcode), pubCode: code })).body.rows;
  assert.equal(sum(books, 'sale_ea'), Number(first.sale_ea));
  const pivot = (await get(cookie, 'reports/bm654/by-branch', { ...PERIOD, pubCode: code })).body.rows;
  for (const r of rows.filter((x) => x.pubcode === code)) assert.equal(sum(pivot, `b${r.branchcode}`), Number(r.sale_ea));
  const staff = await login('staff');
  assert.equal((await get(staff.cookie, 'reports/bm654', { ...PERIOD, branch: '200' })).status, 403);
  const masked = (await get(staff.cookie, 'reports/bm654/by-branch', { ...PERIOD, pubCode: code })).body.rows;
  assert.ok(masked.every((r) => r.b201 === null && r.b202 !== null));
});

test('매입처별 집계: 상세 합계가 목록 행과 같고, 구분을 거른다', async () => {
  const { cookie } = await login('hq');
  const q = { ...PERIOD, branch: '201', kind: '0' };
  const rows = (await get(cookie, 'reports/bm661', q)).body.rows;
  const first = rows[0];
  const goods = (await get(cookie, 'reports/bm661/goods', { ...q, bizCode: String(first.bizcode), pubCode: String(first.pubcode) })).body.rows;
  assert.equal(sum(goods, 'sale_money'), Number(first.sale_money));
  const books = (await get(cookie, 'reports/bm661', { ...q, kind: '1' })).body.rows;
  assert.ok(sum(books, 'sale_ea') < sum(rows, 'sale_ea'));
});
