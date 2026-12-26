// 지점을 고를 수 있는 현황: 지점 하나를 조회하면 지점명 열을 빼고, 전 지점이면 보인다(2026-12-26 요청)
import assert from 'node:assert/strict';
import { test } from 'node:test';
import {
  branchColumns, BUY_COLUMNS, COLUMNS, DEPOSIT_COLUMNS, INOUT_COLUMNS, INOUT2_COLUMNS, PAY_COLUMNS, RETURN_COLUMNS,
  supplierBranchColumns, withSupplierSubtotals, yearColumns, type Column,
} from '../shared/screens.ts';

const lists: Record<string, Column[]> = {
  bm299: INOUT_COLUMNS, bm2991: INOUT2_COLUMNS.bm2991, bm651: COLUMNS.bm651, bm654: COLUMNS.bm654,
  bm291: BUY_COLUMNS.bm291, bm295: BUY_COLUMNS.bm295, bm391: RETURN_COLUMNS.bm391, bm395: RETURN_COLUMNS.bm395,
  bm598: supplierBranchColumns, bm998: yearColumns(2026), bm753: PAY_COLUMNS.bm753, bm486: DEPOSIT_COLUMNS.bm486,
};

test('지점 하나면 지점명 열만 빠지고, 전 지점이면 그대로다', () => {
  for (const [screen, columns] of Object.entries(lists)) {
    assert.ok(columns.some((c) => c.header === '지점명'), screen);
    assert.equal(branchColumns(columns, '200'), columns, screen);
    assert.deepEqual(branchColumns(columns, '201'), columns.filter((c) => c.header !== '지점명'), screen);
    // 표가 다시 만들어지지 않게 같은 목록을 돌려준다
    assert.equal(branchColumns(columns, '201'), branchColumns(columns, '202'), screen);
  }
});

test('uBM598: 지점명 열이 없으면 "소계" 표시를 매입처명 칸에 둔다', () => {
  const rows = [{ bizcode: '1', bizname: '가', branchcode: '201', branchname: '종로' }];
  const all = withSupplierSubtotals(rows, '200').at(-1)!;
  assert.deepEqual([all.bizname, all.branchname], ['', '소계']);
  assert.equal(withSupplierSubtotals(rows, '201').at(-1)!.bizname, '소계');
});
