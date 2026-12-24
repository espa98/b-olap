// 적재·검증·라우팅 시험. 기준 날짜를 바꿔 가며 운영 상황을 흉내 낸다 (FR-ETL-13)
import assert from 'node:assert/strict';
import { mkdtempSync, readdirSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { after, beforeEach, test } from 'node:test';
import { buildApp } from '../server/app.ts';
import { loadUser } from '../server/auth.ts';
import { sampleSetup, SAMPLE_PASSWORD, ymd } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { readManifest, runLoad } from '../server/etl/load.ts';
import { nextRun } from '../server/etl/schedule.ts';
import { TABLES, type TableConfig } from '../server/etl/tables.ts';
import { openWarehouse } from '../server/etl/warehouse.ts';
import { REPORTS } from '../server/reports.ts';
import { SCREEN_ROUTING } from '../server/router.ts';
import { openWebDb } from '../server/webdb.ts';

const today = new Date(2026, 11, 13);
const day = (offset: number) => new Date(2026, 11, 13 + offset);
const d = (offset: number) => ymd(day(offset));

const dirs: string[] = [];
let source: DataSource;
let dir: string;

beforeEach(async () => {
  source = await duckDbSource(sampleSetup(today));
  dir = mkdtempSync(join(tmpdir(), 'bolap-'));
  dirs.push(dir);
});
after(() => {
  for (const path of dirs) rmSync(path, { recursive: true, force: true });
});

const load = (on = today, extra: Partial<Parameters<typeof runLoad>[0]> = {}) => runLoad({ source, dir, today: on, ...extra });
const change = (sql: string) => source.exec!(sql);
const num = async (query: DataSource['query'], sql: string) => Number((await query(sql))[0].v);

async function stored<T>(use: (query: DataSource['query'], asOf: string) => Promise<T>): Promise<T> {
  const warehouse = openWarehouse(dir);
  try {
    const now = (await warehouse.current())!;
    return await use(now.source.query, now.asOf);
  } finally {
    warehouse.close();
  }
}

test('초기 적재: 기준일(전날)까지만 받고, 모든 화면 조회가 업무 DB와 같다', async () => {
  const log = await load();
  assert.equal(log.asOf, d(-1));
  await stored(async (query) => {
    assert.equal(await num(query, `select count(*) as v from salede where sale_date > '${d(-1)}'`), 0);
    assert.equal(
      await num(query, 'select count(*) as v from salede_all'),
      await num(source.query, `select count(*) as v from (select * from salede union all select * from tsalede) t where sale_date <= '${d(-1)}'`),
    );
  });

  // FR-VAL-02: 같은 조건에서 업무 DB 결과와 DuckDB 결과 비교
  const webdb = openWebDb(':memory:');
  const user = await loadUser(source, webdb, 'S0001');
  const period = { from: d(-90), to: d(-1) };
  const [first] = await REPORTS.bm151.run(source, user, { ...period, branch: '201', bizName: '' });
  const [pub] = await REPORTS['bm151/pubs'].run(source, user, { ...period, branch: '201', bizCode: first.bizcode });
  const all = { ...period, branch: '201', bizName: '', pubName: '', kind: '4', bizCode: first.bizcode, pubCode: pub.pubcode };
  const warehouse = openWarehouse(dir);
  const target = (await warehouse.current())!.source;
  // 저장소를 쓰는 화면만 비교한다
  for (const [path, report] of Object.entries(REPORTS).filter(([, r]) => SCREEN_ROUTING[r.screen].duckdb && !/^bm(2[59]|3[59]|41|42|45|46|48|71|75|76|97)/.test(r.screen))) { // 매입 화면은 purchase.test
    // 매입처별 집계 상세는 그 매입처의 제작사로 조회해야 결과가 있다
    const own = path === 'bm661/goods' ? (await REPORTS.bm661.run(source, user, { ...all, kind: '0' }))[0] : undefined;
    const params = { ...all, kind: path === 'bm651' || own ? '0' : '4', ...(own ? { bizCode: own.bizcode, pubCode: own.pubcode } : {}) };
    const live = await report.run(source, user, params);
    assert.ok(live.length > 0, `${path} 결과가 있어야 비교가 의미 있음`);
    assert.deepEqual(await report.run(target, user, params), live, path);
  }
  warehouse.close();
  webdb.close();
});

test('라우터: 어제까지는 DuckDB(업무 DB 자료 조회 0회), 오늘이 포함되면 업무 DB, 새 파일은 재시작 없이 반영', async () => {
  const sql: string[] = [];
  const spy: DataSource = { ...source, query: (text, params) => (sql.push(text), source.query(text, params)) };
  const webdb = openWebDb(':memory:');
  const warehouse = openWarehouse(dir);
  const app = await buildApp(spy, webdb, { warehouse });
  const login = await app.inject({ method: 'POST', url: '/api/login', payload: { id: 'hq', password: SAMPLE_PASSWORD } });
  const cookie = `${login.cookies[0].name}=${login.cookies[0].value}`;
  const ask = async (to: string) => {
    sql.length = 0;
    const res = await app.inject({ url: `/api/reports/bm151?from=${d(-10)}&to=${to}&branch=201&bizName=`, headers: { cookie } });
    const body = res.json();
    return { ...body.meta, total: body.rows.reduce((a: number, r: { sale_ea: number }) => a + r.sale_ea, 0), salesSql: sql.filter((s) => s.includes('salede')).length };
  };

  assert.equal((await ask(d(-1))).source, 'live', '적재 전에는 업무 DB');
  await load();
  const past = await ask(d(-1));
  assert.deepEqual([past.source, past.asOf, past.salesSql], ['duckdb', d(-1), 0]);
  const todayIncluded = await ask(d(0));
  assert.deepEqual([todayIncluded.source, todayIncluded.salesSql], ['live', 1]);

  await load(day(1)); // 다음 날 적재: 기준일이 오늘로
  assert.deepEqual((await ask(d(0))).source, 'duckdb');
  assert.ok(webdb.auditRows().some((r) => String(r.detail).includes('"source":"duckdb"')));

  await app.close();
  warehouse.close();
  webdb.close();
});

test('검증 불일치면 전날 파일을 그대로 쓰고 기록한다', async () => {
  await load();
  const before = readManifest(dir)!;
  // 적재가 읽는 값과 검증이 읽는 합계가 어긋나는 상황
  const broken: DataSource = {
    ...source,
    stream: (sql, params, onRows) => source.stream(sql, params, (rows) => onRows(sql.includes('from salede') ? rows.slice(1) : rows)),
  };
  await assert.rejects(load(day(1), { source: broken }), /검증 불일치 — salede/);
  assert.deepEqual(readManifest(dir), before);
  const last = JSON.parse(readFileSync(join(dir, 'runs.jsonl'), 'utf-8').trim().split('\n').at(-1)!);
  assert.equal(last.ok, false);
  assert.ok(!readdirSync(dir).includes('load.lock'), '실패해도 잠금을 푼다');
  await load(day(1)); // 다시 실행하면 성공
  assert.equal(readManifest(dir)!.asOf, d(0));
});

test('초기 적재가 중간에 끊기면 끝난 월은 건너뛰고 이어받는다', async () => {
  const read: string[] = [];
  let failures = 1;
  const flaky: DataSource = {
    ...source,
    stream: async (sql, params, onRows) => {
      if (sql.includes('from tsalede')) {
        if (String(params.monthFrom).endsWith('1001') && failures-- > 0) throw new Error('네트워크 끊김');
        read.push(String(params.monthFrom));
      }
      return source.stream(sql, params, onRows);
    },
  };
  await assert.rejects(load(today, { source: flaky }), /네트워크 끊김/);
  assert.equal(readManifest(dir), null);
  const firstRun = [...read];
  assert.ok(firstRun.length > 0);
  read.length = 0;
  await load(today, { source: flaky });
  assert.ok(!read.some((m) => firstRun.includes(m)), '끝난 월은 다시 읽지 않는다');
  await stored(async (query) => {
    assert.equal(await num(query, 'select count(*) as v from tsalede'), await num(source.query, 'select count(*) as v from tsalede'));
  });
});

test('이관 감지: salede에서 tsalede로 옮긴 기간을 그날 받는다', async () => {
  await load();
  const moved = `sale_date <= '${d(-50)}'`;
  await change(`insert into tsalede select * from salede where ${moved}`);
  await change(`delete from salede where ${moved}`);
  const log = await load(day(1));
  assert.ok(log.reloaded.some((x) => x.startsWith('tsalede:')));
  await stored(async (query) => {
    for (const t of ['salede', 'tsalede']) {
      assert.equal(await num(query, `select sum(ea) as v from ${t}`), await num(source.query, `select sum(ea) as v from ${t} where sale_date <= '${d(0)}'`), t);
    }
  });

  // 최대 일자보다 앞선 자료가 생기면 전체를 다시 받는다
  await change(`insert into tsalede select * from tsalede where sale_date = '${d(-100)}'`);
  assert.ok((await load(day(1))).reloaded.includes('tsalede:전체'));
});

test('이전 자료: 매일은 합계를 집계하지 않고, 값만 바뀐 월은 주간 비교가 다시 받는다', async () => {
  await load();
  await change(`update tsalede set ea = ea + 1 where sale_date = '${d(-100)}'`); // 행 수·최대 일자는 그대로
  const total = () => stored((q) => num(q, 'select sum(ea) as v from tsalede'));
  const before = await total();

  const sql: string[] = [];
  const spy: DataSource = { ...source, query: (text, params) => (sql.push(text), source.query(text, params)) };
  await load(day(1), { source: spy }); // 값이 달라도 매일 적재는 성공
  assert.equal(await total(), before);
  const archive = sql.filter((s) => /from tsalede/.test(s));
  assert.ok(archive.length > 0 && archive.every((s) => /count\(\*\) as n, max\(/.test(s)), '행 수·최대 일자만 묻는다');

  const weekly = await load(day(1), { job: 'weekly' });
  assert.deepEqual(weekly.reloaded.filter((x) => x.startsWith('tsalede:')), [`tsalede:${d(-100).slice(0, 6)}`]);
  assert.equal(await total(), await num(source.query, 'select sum(ea) as v from tsalede'));
});

test('이전 자료: 이관된 날에는 새로 받은 기간의 합계를 확인한다', async () => {
  await load();
  const before = readManifest(dir)!;
  const moved = `sale_date <= '${d(-50)}'`;
  await change(`insert into tsalede select * from salede where ${moved}`);
  await change(`delete from salede where ${moved}`);
  // 행 수는 맞지만 값이 잘못 들어온 상황
  const wrong: DataSource = {
    ...source,
    stream: (text, params, onRows) =>
      source.stream(text, params, (rows) => onRows(/from tsalede/.test(text) ? rows.map((r) => ({ ...r, ea: Number(r.ea) + 1 })) : rows)),
  };
  await assert.rejects(load(day(1), { source: wrong }), /검증 불일치 — tsalede/);
  assert.deepEqual(readManifest(dir), before);
});

test('월 단위 테이블: 매일은 최근 3개월만, 오래된 월의 수정은 주간 비교가 반영', async () => {
  const buy: TableConfig = {
    name: 'buy_test', mode: 'monthly', dateColumn: 'reg_date', branchColumn: 'branchcode', sums: ['amount'],
    columns: { branchcode: 'text', reg_date: 'text', amount: 'money' },
  };
  await change('create table buy_test (branchcode varchar, reg_date varchar, amount integer)');
  await change("insert into buy_test values ('201','20260515',100), ('201','20261015',200), ('202','20261201',300)");
  const tables = [...TABLES, buy];
  await load(today, { tables });

  await change("update buy_test set amount = 111 where reg_date = '20260515'"); // 3개월보다 오래됨
  await change("update buy_test set amount = 222 where reg_date = '20261015'"); // 최근 3개월
  const sumOf = (month: string) => stored((q) => num(q, `select sum(amount) as v from buy_test where reg_date like '${month}%'`));

  await load(day(1), { tables }); // 오래된 월이 달라도 매일 적재는 실패하지 않는다
  assert.equal(await sumOf('202610'), 222);
  assert.equal(await sumOf('202605'), 100);

  const weekly = await load(day(1), { tables, job: 'weekly' });
  assert.deepEqual(weekly.reloaded, ['buy_test:202605']);
  assert.equal(await sumOf('202605'), 111);
});

test('동시 적재는 거부하고, 죽은 프로세스의 잠금은 치운다', async () => {
  writeFileSync(join(dir, 'load.lock'), String(process.pid));
  await assert.rejects(load(), /다른 적재가 실행 중/);
  writeFileSync(join(dir, 'load.lock'), '999999');
  await load();
  assert.ok(readdirSync(join(dir, 'parquet')).length === 1);
});

test('예약: 매일 02:00, 토요일 04:00', () => {
  const next = (date: Date) => {
    const n = nextRun(date);
    return [n.job, ymd(n.at), n.at.getHours()];
  };
  assert.deepEqual(next(new Date(2026, 11, 13, 9)), ['daily', '20261214', 2]);
  assert.deepEqual(next(new Date(2026, 11, 19, 3)), ['weekly', '20261219', 4]); // 토요일
  assert.deepEqual(next(new Date(2026, 11, 19, 1)), ['daily', '20261219', 2]);
});
