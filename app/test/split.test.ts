// 분할 조회(FR-QRY-05): 기준일까지는 저장소, 이후는 업무 DB에서 읽어 합친 결과가 업무 DB 한 번 조회와 같다 (FR-VAL-03)
import assert from 'node:assert/strict';
import { mkdtempSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { after, before, test } from 'node:test';
import { loadUser, type User } from '../server/auth.ts';
import { sampleSetup, ymd } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { runLoad } from '../server/etl/load.ts';
import { openWarehouse, type Warehouse } from '../server/etl/warehouse.ts';
import { REPORTS } from '../server/reports.ts';
import { route, SCREEN_ROUTING, splitSource, useBranchIndex } from '../server/router.ts';
import { openWebDb } from '../server/webdb.ts';

const today = new Date(2026, 11, 13);
const d = (offset: number) => ymd(new Date(2026, 11, 13 + offset));
const log = { warn: (_: unknown, message: string) => assert.fail(message) };

let source: DataSource;
let dir: string;
let warehouse: Warehouse;
let user: User;
const webdb = openWebDb(':memory:');

before(async () => {
  source = await duckDbSource(sampleSetup(today));
  // 당일 특판도 있어야 저장소에 없는 부분이 합쳐지는지 확인된다
  dir = mkdtempSync(join(tmpdir(), 'bolap-split-'));
  await runLoad({ source, dir, today });
  warehouse = openWarehouse(dir);
  user = await loadUser(source, 'S0001');
});
after(async () => {
  warehouse.close();
  await source.close();
  webdb.close();
  rmSync(dir, { recursive: true, force: true });
});

const straddling = { from: d(-70), to: d(0), branch: '200' };
const extra = {
  sales: 'all', kind: '0', kind2: '0', bizName: '', pubName: '', weekday: '0', year: '2026', month: '202612', date: d(0),
  from2: d(-100), to2: d(-71), bookKind: '1', cate1: '01', goodscode: 'G00001', rank: '20', object: '1',
};

test('분할 조회 화면은 모두, 저장소 + 당일의 합이 업무 DB 조회와 같다', async () => {
  const compared: string[] = [];
  const origins = new Set<string>();
  for (const [path, report] of Object.entries(REPORTS)) {
    // 도서 상세 창의 조회는 업무 DB만 읽는다
    if (!SCREEN_ROUTING[report.screen].split || path.endsWith('/groups') || /\/(info|stockBranches|stock|history)$/.test(path)) continue;
    // 재고추이는 전 지점을 받지 않는다
    const branch = /^bm97[1-4]$/.test(path) ? '201' : straddling.branch;
    const params = report.params.parse({ ...extra, ...straddling, branch }) as { to?: string };
    const target = await route(report.screen, params, source, warehouse, log);
    const live = await report.run(source, user, params);
    assert.ok(live.length, `${path} 결과가 있어야 비교가 의미 있음`);
    assert.deepEqual(await report.run(target.source, user, params), live, path);
    origins.add(target.origin());
    compared.push(path);
  }
  assert.equal(compared.length, 27 + 7 + 5 + 5 + 4); // 4·5번 묶음 27개 + 6번 묶음(uBM153·562·584·154·155와 팝업) + 베스트셀러 3개와 목록 2개 + 재고추이 4개
  assert.ok(origins.has('split'));
});

test('기간에 따라 저장소만, 업무 DB만, 둘 다 읽는다', async () => {
  const origin = async (from: string, to: string) => {
    const report = REPORTS.bm1011;
    const params = report.params.parse({ from, to, branch: '201', kind2: '0' }) as { to: string };
    const target = await route('bm1011', params, source, warehouse, log);
    await report.run(target.source, user, params);
    return target.origin();
  };
  assert.equal(await origin(d(-30), d(-1)), 'duckdb');
  assert.equal(await origin(d(0), d(0)), 'live');
  assert.equal(await origin(d(-30), d(0)), 'split');
});

test('적재 컬럼이 모자란 이전 저장소 파일은 분할 조회에 쓰지 않는다', async () => {
  const old: Warehouse = { current: async () => ({ source, asOf: d(-1), complete: false }), close() {} };
  const target = await route('bm998', {}, source, old, log);
  assert.equal(target.source, source);
  assert.equal(target.origin(), 'live');
});

test('당일분 조회에는 지점 목록 조건을 붙여 색인을 타게 한다', () => {
  assert.equal(
    useBranchIndex('where x = 1 and sd.sale_date between :fromDate and :toDate union all select 1 where d.complete_date between :fromDate and :toDate'),
    'where x = 1 and sd.branchcode in (select branchcode from branch) and sd.sale_date between :fromDate and :toDate union all select 1 where d.complete_date between :fromDate and :toDate',
  );
  const joined = 'from salede s join branch bh on 1 = 1 where s.sale_date between :fromDate and :toDate';
  assert.equal(useBranchIndex(joined), joined);
});

// 재고추이: 2018년부터의 누계라 당일이 들어가도 지난 기간은 저장소에서 읽어야 한다
async function stockFlow(path: string) {
  const report = REPORTS[path];
  const params = report.params.parse({ from: d(-10), to: d(0), branch: '201', kind: '0' }) as { to: string };
  const target = await route(report.screen, params, source, warehouse, log);
  const live = await report.run(source, user, params);
  assert.ok(live.length > 0, path);
  assert.deepEqual(await report.run(target.source, user, params), live, path);
  assert.equal(target.origin(), 'split', path);
}

test('일자별 재고추이(uBM973): 당일이 들어가면 저장소 + 당일로 나눠 읽고 결과가 같다', () => stockFlow('bm973'));
test('월별 재고추이(uBM974): 저장소 + 당일', () => stockFlow('bm974'));
test('매입처별 재고추이(uBM972): 저장소 + 당일', () => stockFlow('bm972'));
test('상품별 재고추이(uBM971): 저장소 + 당일', () => stockFlow('bm971'));

/** 5,000종이 넘는 재고 이동: 지난 자료에 5,099종, 마지막 상품(Z005100)은 당일에만. 당일에는 5,000번째 밖의 상품도 움직인다 */
async function manyGoods(run: (many: DataSource, stored: Warehouse, total: (to: string) => Promise<number>) => Promise<void>) {
  const many = await duckDbSource(sampleSetup(today));
  const folder = mkdtempSync(join(tmpdir(), 'bolap-flow-'));
  const move = (date: string, where: string) => many.exec!(
    `insert into stock_decision (branchcode, deci_date, goodscode, differ_ea, bizcode, buy_rate, price)
     select '201', '${date}', goodscode, 1, '10001', 60, 1000 from goods where ${where}`);
  await many.exec!(
    `insert into goods (goodscode, name, pubcode, writer, price, book_or_not)
     select 'Z' || lpad(cast(i as varchar), 6, '0'), '힣' || lpad(cast(i as varchar), 6, '0'), 'P001', 'w', 1000, '1' from range(1, 5101) t(i)`);
  await move(d(-5), "goodscode like 'Z%' and goodscode <> 'Z005100'");
  await move(d(0), "goodscode in ('Z000001', 'Z005050', 'Z005100')");
  await runLoad({ source: many, dir: folder, today });
  const stored = openWarehouse(folder);
  /** 정답: 넣은 Z상품 수 + 샘플에 원래 있던 상품 수(`source`는 Z상품이 없는 같은 샘플) */
  const total = async (to: string) => {
    const params = REPORTS.bm971.params.parse({ from: d(-10), to, branch: '201', kind: '0' });
    return (await REPORTS.bm971.run(source, user, params)).length + (to >= d(0) ? 5100 : 5099);
  };
  try {
    await run(many, stored, total);
  } finally {
    stored.close();
    await many.close();
    rmSync(folder, { recursive: true, force: true });
  }
}

const flowOf = async (many: DataSource, stored: Warehouse, to: string) => {
  const report = REPORTS.bm971;
  const params = report.params.parse({ from: d(-10), to, branch: '201', kind: '0' }) as { to: string };
  let asked = 0; // 업무 DB가 받은 누계 조회 수
  const spy: DataSource = { ...many, query: (sql, values) => (/:startDate\b/.test(sql) && asked++, many.query(sql, values)) };
  const target = await route('bm971', params, spy, stored, log);
  const rows = await report.run(target.source, user, params);
  return { rows, asked, origin: target.origin(), live: () => report.run(many, user, params) };
};

test('상품별 재고추이(uBM971): 저장소에서 5,000종이 넘어도 전체 종수를 바르게 센다', () => manyGoods(async (many, stored, total) => {
  const { rows, origin, asked } = await flowOf(many, stored, d(-1));
  assert.equal(origin, 'duckdb');
  assert.equal(asked, 0, '지난 기간은 업무 DB를 읽지 않는다');
  assert.equal(rows.length, 5000);
  assert.equal(Number(rows[0].all_rows), await total(d(-1)));
}));

test('상품별 재고추이(uBM971): 당일이 들어가고 5,000종이 넘어도 목록과 전체 종수가 맞는다', () => manyGoods(async (many, stored, total) => {
  const { rows, origin, live } = await flowOf(many, stored, d(0));
  assert.equal(origin, 'split');
  assert.equal(Number(rows[0].all_rows), await total(d(0)));
  // 업무 DB 조회(샘플)의 종수는 위와 같은 DuckDB 동작으로 믿을 수 없어 목록만 비교한다
  const list = (found: typeof rows) => found.map(({ all_rows, ...r }) => r);
  assert.deepEqual(list(rows), list(await live()));
}));

test('누계 조회의 당일분에만 조건 밀어넣기를 막는 힌트를 붙인다(긴 기간에는 힌트가 더 느리다)', async () => {
  const sent: string[] = [];
  const live: DataSource = { ...source, query: async (sql) => (sent.push(sql), []) };
  const stored: DataSource = { ...source, query: async () => [] };
  const sql = 'select k from moves m where m.day between :startDate and :toDate and m.day >= :fromDate';
  const ask = (asOf: string) => splitSource(live, stored, asOf).source.query(sql, { startDate: '20180101', fromDate: d(-10), toDate: d(0) });
  await ask(d(-1)); // 당일 하루만 업무 DB
  await ask(d(-200)); // 적재가 오래 밀려 긴 구간
  assert.deepEqual(sent, [sql.replace('select', 'select /*+ no_push_pred */'), sql]);
});
