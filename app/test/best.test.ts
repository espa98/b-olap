// 베스트셀러(4단계 2번 묶음): 나눠 읽어 매긴 순위가 SQL 한 문장의 rank()와 같다
import assert from 'node:assert/strict';
import { before, test } from 'node:test';
import { loadUser, type User } from '../server/auth.ts';
import { sampleSetup, ymd } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { REPORTS } from '../server/reports.ts';

const d = (offset: number) => ymd(new Date(2026, 11, 13 + offset));
const period = { branch: '200', from: d(-60), to: d(0) };
let source: DataSource;
let user: User;

before(async () => {
  source = await duckDbSource(sampleSetup(new Date(2026, 11, 13)));
  user = await loadUser(source, 'S0001');
});

const run = (path: string, params: Record<string, string>) => REPORTS[path].run(source, user, REPORTS[path].params.parse(params));

const expected = (where: string, top: number) => source.query(
  `select * from (
     select rank() over (order by sum(s.ea) desc) as ranking, g.barcode, sum(s.ea) as sale_ea
     from (select * from salede union all select * from tsalede) s
     join goods g on g.goodscode = s.goodscode join pub p on p.pubcode = g.pubcode
     join onlinecategory1 o1 on o1.oncate_kind = g.book_or_not and o1.oncate1_code = g.oncate1_code
     join onlinecategory2 o2 on o2.oncate_kind = g.book_or_not and o2.oncate1_code = g.oncate1_code and o2.oncate2_code = g.oncate2_code
     where ${where} s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate
     group by g.goodscode, g.barcode) x
   where ranking <= ${top}`,
  { fromDate: period.from, toDate: period.to },
);
const key = (rows: Record<string, unknown>[]) => rows.map((r) => `${r.ranking}|${r.barcode}|${Number(r.sale_ea)}`).sort();

test('세 화면의 순위·수량이 SQL rank()와 같다(동순위 포함)', async () => {
  for (const [path, extra, where] of [
    ['bm531', {}, "g.book_or_not = '1' and (g.barcode like '978%' or g.barcode like '979%') and"],
    ['bm532', { bookKind: '1', cate1: '01' }, "g.book_or_not = '1' and g.oncate1_code = '01' and"],
    ['bm533', { object: '2' }, 'g.obj_code = 2 and'],
  ] as const) {
    for (const top of [1, 5, 999]) {
      const rows = await run(path, { ...period, ...extra, rank: String(top) });
      assert.ok(rows.length > 0, path);
      assert.deepEqual(key(rows), key(await expected(where, top)), `${path} ${top}`);
    }
  }
});

test('분류·독자대상 목록과 조건 검증', async () => {
  assert.deepEqual((await run('bm533/objects', {})).map((r) => r.name), ['샘플일반', '샘플어린이']);
  assert.ok((await run('bm532/categories', { bookKind: '1' })).length > 0);
  assert.throws(() => REPORTS.bm531.params.parse({ ...period, rank: '0' }));
});
