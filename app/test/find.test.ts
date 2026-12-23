// 공통 검색, 감사 로그, 프록시 뒤 접속 IP
import assert from 'node:assert/strict';
import { after, before, test } from 'node:test';
import { buildApp } from '../server/app.ts';
import { sampleSetup, SAMPLE_PASSWORD } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { maskPhone } from '../server/find.ts';
import { parseTrustProxy } from '../server/proxy.ts';
import { openWebDb, type WebDb } from '../server/webdb.ts';

const today = new Date(2026, 11, 13);
const PERIOD = 'from=20260915&to=20261213';
type App = Awaited<ReturnType<typeof buildApp>>;

let source: DataSource;
let app: App;
let webdb: WebDb;
const cookies: Record<string, string> = {};

before(async () => {
  source = await duckDbSource(sampleSetup(today));
  webdb = openWebDb(':memory:');
  app = await buildApp(source, webdb);
  for (const id of ['hq', 'staff']) cookies[id] = await login(app, id);
});
after(async () => {
  await app.close();
  await source.close();
  webdb.close();
});

async function login(target: App, id: string, extra: { remoteAddress?: string; headers?: Record<string, string> } = {}) {
  const res = await target.inject({ method: 'POST', url: '/api/login', payload: { id, password: SAMPLE_PASSWORD }, ...extra });
  return res.cookies[0] ? `${res.cookies[0].name}=${res.cookies[0].value}` : '';
}
async function post(url: string, user: string, payload: object) {
  const res = await app.inject({ method: 'POST', url, headers: { cookie: cookies[user] }, payload });
  return { status: res.statusCode, body: res.json() };
}
const find = (body: object, user = 'hq') => post('/api/find', user, body);
const events = (name: string) => webdb.auditRows().filter((r) => r.event === name);

test('매입처: 구분 1·3만, 연락처는 내 지점 것, 매입처 검색에 매출처는 없다', async () => {
  const { body } = await find({ target: 'biz', q: '샘플' });
  assert.equal(body.rows.length, 12);
  assert.ok(body.rows.every((r: { bizcode: string }) => r.bizcode.startsWith('1')));
  assert.ok(body.rows[0].tel1);
  const other = (await find({ target: 'biz', q: '샘플' }, 'staff')).body.rows; // 202에는 거래처 담당 정보가 없음
  assert.equal(other[0].tel1, null);
  const trade = (await find({ target: 'biz', q: '샘플', variant: 'trade' })).body.rows;
  assert.ok(trade.length < 12, "구분 '1'은 제외");
});

test('매출처는 앞부분 일치, 매입처는 일부 일치', async () => {
  assert.equal((await find({ target: 'customer', q: '매출처' })).body.rows.length, 0);
  assert.equal((await find({ target: 'customer', q: '샘플매출' })).body.rows.length, 5);
  assert.equal((await find({ target: 'biz', q: '매입처1' })).body.rows.length, 4); // 1, 10, 11, 12
});

test('상품·출판사·분류·위치분류', async () => {
  assert.ok((await find({ target: 'goods', q: '도서' })).body.rows[0].pubname);
  const pubs = (await find({ target: 'pub', q: '출판사' })).body.rows;
  assert.equal(pubs.length, 15);
  assert.equal(pubs.filter((r: { bizname: string | null }) => r.bizname).length, 10, '주매입처가 없어도 출판사는 나온다');
  assert.equal((await find({ target: 'category', q: '샘플', kind: '1' })).body.rows.length, 2);
  assert.equal((await find({ target: 'category', q: '샘플', kind: '1', code1: '01' })).body.rows.length, 2);
  assert.equal((await find({ target: 'category', q: '샘플' })).status, 400);
  const spots = (await find({ target: 'locate', q: '평대' })).body.rows;
  assert.deepEqual(spots, [{ locate_code: 'B01', locate_name: '샘플평대 B-1' }], '내 지점의 위치만');
});

test('검색어 안전: 최소 글자, % _ 는 글자로, 따옴표, 결과 상한', async () => {
  assert.equal((await find({ target: 'biz', q: '' })).status, 400);
  assert.equal((await find({ target: 'goods', q: '도' })).status, 400, '상품은 2글자');
  assert.equal((await find({ target: 'biz', q: '%' })).body.rows.length, 0);
  assert.equal((await find({ target: 'biz', q: '_' })).body.rows.length, 0);
  assert.equal((await find({ target: 'biz', q: "' or '1'='1" })).body.rows.length, 0);
  await source.exec!("insert into locate_base (branchcode, locate_code, stand_info) select '201', 'Z' || i, '상한시험' || i from range(501) t(i)");
  const many = (await find({ target: 'locate', q: '상한시험' })).body;
  assert.deepEqual([many.rows.length, many.truncated], [500, true]);
});

test('회원 검색: 1091 권한이 있어야 하고, 개인정보를 가리며, 로그에도 가린 검색어만 남는다', async () => {
  assert.equal((await find({ target: 'member', q: '가상' }, 'staff')).status, 403);
  const { body } = await find({ target: 'member', q: '가상회원1' });
  assert.match(body.rows[0].hp, /^010-\*{4}-\d{4}$/);
  assert.match(body.rows[0].birth, /^\d{4}-\*\*-\*\*$/);
  const logged = String(events('find').at(-1)!.detail);
  assert.ok(logged.includes('가****') && !logged.includes('가상회원'));
  assert.equal(maskPhone('02-1234-5678'), '02-1***-5678');
});

test('팝업에서 고른 코드는 이름 대신 코드로 거른다', async () => {
  const get = async (path: string) => (await app.inject({ url: `/api/reports/${path}`, headers: { cookie: cookies.hq } })).json().rows;
  for (const path of [`bm151?${PERIOD}&branch=201&bizName=샘플매입처1&bizCode=10001`, `bm651?${PERIOD}&branch=201&kind=0&bizName=샘플매입처1&bizCode=10001`]) {
    const rows = await get(path);
    assert.deepEqual([...new Set(rows.map((r: { bizcode: string }) => r.bizcode))], ['10001'], path);
  }
  const byName = await get(`bm151?${PERIOD}&branch=201&bizName=샘플매입처1`);
  assert.ok(byName.length > 1, '직접 입력하면 원본처럼 일부 일치');
  const goods = await get(`bm659?${PERIOD}&branch=201&bizName=&bizCode=10001&kind=4`);
  assert.ok(goods.every((r: { bizcode: string }) => r.bizcode === '10001'));
});

test('감사 로그: 화면 열기, 엑셀, 인쇄, 로그아웃. 권한 없는 화면의 엑셀은 거부. 고치거나 지울 수 없다', async () => {
  assert.equal((await post('/api/audit', 'hq', { event: 'screen_open', screen: 'bm151' })).status, 200);
  assert.equal((await post('/api/audit', 'hq', { event: 'excel', screen: 'bm151', rows: 3, condition: '지점: 종로점' })).status, 200);
  assert.equal((await post('/api/audit', 'staff', { event: 'excel', screen: 'bm651' })).status, 403);
  assert.equal((await post('/api/audit', 'hq', { event: 'print', screen: 'bm651', rows: 30 })).status, 200);
  assert.equal((await post('/api/audit', 'staff', { event: 'print', screen: 'bm651' })).status, 403, '권한 없는 화면의 인쇄는 거부');
  assert.equal(events('print').length, 1);
  assert.equal((await post('/api/audit', 'hq', { event: 'login', screen: 'bm151' })).status, 400, '로그인 기록은 꾸며 넣을 수 없다');
  assert.equal(events('screen_open').length, 1);
  assert.equal(events('excel').length, 1);
  const extra = await login(app, 'hq');
  await app.inject({ method: 'POST', url: '/api/logout', headers: { cookie: extra }, payload: {} });
  assert.equal(events('logout').length, 1);
  assert.throws(() => webdb.run('delete from audit'), /append-only/);
  assert.throws(() => webdb.run("update audit set event = 'x'"), /append-only/);
});

test('프록시: 믿는 프록시의 X-Forwarded-For만 쓰고, 잠금은 실제 접속 IP별', async () => {
  const db = openWebDb(':memory:');
  const proxied = await buildApp(source, db, { trustProxy: parseTrustProxy('10.0.0.1') });
  const via = (forwarded: string, remoteAddress = '10.0.0.1') => ({ remoteAddress, headers: { 'x-forwarded-for': forwarded } });
  const lastIp = () => db.auditRows().at(-1)!.ip;

  await login(proxied, 'hq', via('203.0.113.7'));
  assert.equal(lastIp(), '203.0.113.7');
  await login(proxied, 'hq', via('1.2.3.4, 203.0.113.7')); // 사용자가 앞에 꾸며 넣은 값은 무시
  assert.equal(lastIp(), '203.0.113.7');
  await login(proxied, 'hq', via('1.2.3.4', '198.51.100.9')); // 프록시를 거치지 않은 접속
  assert.equal(lastIp(), '198.51.100.9');

  for (let i = 0; i < 30; i++) {
    await proxied.inject({ method: 'POST', url: '/api/login', payload: { id: `nobody${i}`, password: 'x' }, ...via('203.0.113.50') });
  }
  assert.equal(await login(proxied, 'hq', via('203.0.113.50')), '', '시도가 많은 IP는 잠김');
  assert.ok(await login(proxied, 'hq', via('203.0.113.60')), '다른 사용자는 영향 없음');
  await proxied.close();
  db.close();

  assert.equal(parseTrustProxy(undefined), false);
  assert.deepEqual(parseTrustProxy('127.0.0.1, 10.0.0.0/24'), ['127.0.0.1', '10.0.0.0/24']);
  for (const bad of ['true', '*', '0.0.0.0/0', '10.0.0.0/33', 'proxy.local']) assert.throws(() => parseTrustProxy(bad), /BOLAP_TRUST_PROXY/, bad);
});
