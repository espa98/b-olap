// 기대값은 원본 .pas/.dfm을 직접 읽고 적은 것이다
import assert from 'node:assert/strict';
import { resolve } from 'node:path';
import { test } from 'node:test';
import { readSource } from '../src/source.ts';
import { extractSpec } from '../src/spec.ts';
import { concatToSql, toStandardSql } from '../src/sql.ts';
import { parseProcs, tokenizePascal } from '../src/pascal.ts';

const dir = resolve(import.meta.dirname, '../../../SourceFiles');
const spec = (unit: string) => extractSpec(dir, unit);
const titles = (s: ReturnType<typeof spec>, grid: string) => s.grids.find((g) => g.name === grid)!.columns.map((c) => c.title);

test('접속 정보가 있는 유닛은 읽지 않는다', () => {
  assert.throws(() => readSource(dir, 'uDataUnit', 'pas'), /읽지 않는 유닛/);
  assert.throws(() => readSource(dir, '../x', 'pas'), /읽지 않는 유닛/);
});

test('문자열 연결을 바인드 변수로 바꾼다', () => {
  const src = `'a = ''' + edtFindBizCode.Text + ''' and n like ''%' + edtFindBizName.Text + '%'' '`;
  const r = concatToSql(src, tokenizePascal(src));
  assert.equal(r.sql, `a = :bizCode and n like '%' || :bizName || '%' `);
  assert.deepEqual(r.params.map((p) => p.name), ['bizCode', 'bizName']);
});

test('세미콜론 없이 끝나는 try 본문 뒤의 except를 구분한다', () => {
  const src = `implementation
procedure TX.A;
begin
  try
    Show(1)
  except
    Rollback;
  end;
end;
procedure TX.B;
begin
end;`;
  assert.deepEqual(parseProcs(src).map((p) => p.name), ['A', 'B']);
});

test('decode와 nvl을 표준 SQL로 바꾼다', () => {
  assert.equal(
    toStandardSql(`nvl(sum(decode(branchcode,'201', ea)),0), decode(f, '1', '가', '나')`).sql,
    `coalesce(sum(case when branchcode = '201' then ea end),0), case when f = '1' then '가' else '나' end`,
  );
});

test('uBM659: 조건, 열, 쿼리', () => {
  const s = spec('uBM659');
  assert.equal(s.progId, '4115');
  assert.deepEqual(titles(s, 'grdDetail'), ['No', '바코드', '상품명', '매입처명', '제작사명', '판매가', '(%)', '판매수량', '판매금액']);
  assert.equal(s.conditions.find((c) => c.control === 'cmbbxKind')!.default, 'ItemIndex=4');
  const q = s.queries.find((x) => x.grid === 'grdDetail')!;
  assert.deepEqual(q.params.map((p) => p.name), ['branchCode', 'fromDate', 'toDate', 'bizName', 'kind']);
  assert.deepEqual(q.tables, ['biz', 'goods', 'pub', 'salede', 'tsalede']);
});

test('uBM151: 마스터-디테일 3단과 병합 헤더', () => {
  const s = spec('uBM151');
  assert.deepEqual(titles(s, 'grdMain'), ['No', '매입처명', '판매내역>수량', '판매내역>금액', '할인금액', '실판매액']);
  assert.deepEqual(s.interactions.map((i) => i.target).sort(), ['q2 → grdDetail', 'q3 → grdDetail2']);
  assert.deepEqual(s.queries[2].params.map((p) => p.name), ['branchCode', 'bizcode', 'fromDate', 'toDate', 'pubcode']);
  // 검색어가 있을 때만 붙는 조건
  assert.equal(s.queries[0].fragments[1].when, 'Length(Trim(edtFindBizName.Text)) <> 0');
  assert.ok(s.warnings.some((w) => w.includes('grdExcel')));
});

test('uBM651: 조건부 지점, 비율 열, 상세 팝업', () => {
  const s = spec('uBM651');
  const q = s.queries.find((x) => x.grid === 'grdMain')!;
  assert.deepEqual(
    q.fragments.filter((f) => f.when).map((f) => f.when),
    [
      "not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0))",
      'cmbbxKind1.ItemIndex <> 0',
      'Length(Trim(edtFindBizName.Text)) <> 0',
    ],
  );
  const ratio = s.grids[0].columns[9];
  assert.equal(ratio.title, '원가(%)>정가');
  assert.ok(ratio.footer!.every((f) => !f.expr.startsWith('ColumnSum')), '비율 합계는 더하지 않고 다시 계산');
  assert.deepEqual([...new Set(s.interactions.map((i) => i.target))].sort(), ['uBM652', 'uBM653']);
});

test('uBM251: if/else 두 벌은 한 쿼리이고, 벌마다 조건이 붙는다', () => {
  const q = spec('uBM251').queries.filter((x) => x.grid === 'grdMain');
  assert.equal(q.length, 1);
  const tail = q[0].fragments.at(-1)!;
  assert.equal(tail.when, undefined, 'if/else 밖에서 붙는 group by는 공통');
  assert.ok(tail.sql.includes('group by'));
  assert.ok(q[0].fragments.slice(0, -1).every((f) => f.when?.includes('edtFindBizCode')), '나머지는 어느 벌인지 밝혀야 함');
});

test('uBM1012: SQLText1·SQLText2를 펼쳐 한 쿼리로 만든다', () => {
  const data = spec('uBM1012').queries.filter((x) => !x.lookupFor);
  assert.equal(data.length, 1);
  assert.equal(data[0].grid, 'grdMain');
  const sql = data[0].fragments.map((f) => f.sql).join(' ');
  assert.ok(!/:sQLText/i.test(sql), 'SQL 변수가 바인드 변수로 남으면 안 됨');
  assert.ok(data[0].fragments.every((f) => f.when?.includes('cmbbxKind2.ItemIndex')));
});

test('uBM951: 다른 처리기에서 채우는 그리드도 조회와 연결한다', () => {
  const s = spec('uBM951');
  assert.ok(s.queries.some((q) => q.grid === 'grdMain' && !q.lookupFor));
  assert.equal(s.grids.find((g) => g.name === 'grdMain')!.columns[1].field, 'barcode');
});

test('uBM957: 계산 전용 처리기의 구성비 열을 읽는다', () => {
  const cols = spec('uBM957').grids.find((g) => g.name === 'grdMain')!.columns;
  for (const i of [9, 10]) assert.ok(cols[i].computed?.some((c) => c.expr.startsWith('Format(')), `${i}열`);
});

test('uBM653: 지점별 열', () => {
  const s = spec('uBM653');
  assert.equal(titles(s, 'grdDetail2').length, 21);
  assert.equal(titles(s, 'grdDetail2')[8], '판  매  현  황>종로점');
});
