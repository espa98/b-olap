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
import { route, SCREEN_ROUTING, useBranchIndex } from '../server/router.ts';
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
    const params = report.params.parse({ ...extra, ...straddling }) as { to?: string };
    const target = await route(report.screen, params, source, warehouse, log);
    const live = await report.run(source, user, params);
    assert.ok(live.length, `${path} 결과가 있어야 비교가 의미 있음`);
    assert.deepEqual(await report.run(target.source, user, params), live, path);
    origins.add(target.origin());
    compared.push(path);
  }
  assert.equal(compared.length, 27 + 7 + 5 + 5); // 4·5번 묶음 27개 + 6번 묶음(uBM153·562·584·154·155와 팝업) + 베스트셀러 3개와 목록 2개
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
