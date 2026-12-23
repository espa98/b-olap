import assert from 'node:assert/strict';
import { test } from 'node:test';
import { paginate, ROWS_PER_PAGE } from '../shared/print.ts';
import { COLUMNS, type Row } from '../shared/screens.ts';

const row = (i: number, buy = 50): Row => ({
  sale_ea: 1, sale_price: 100, sale_discount: 10, sale_cost: 90, sale_buy: buy, bizname: `b${i}`,
});

test('인쇄: 23행마다 쪽을 나누고 소계는 쪽별, 누계는 처음부터 더한다', () => {
  const pages = paginate(COLUMNS.bm651, Array.from({ length: 50 }, (_, i) => row(i)));
  assert.deepEqual(pages.map((p) => p.rows.length), [23, 23, 4]);
  assert.deepEqual(pages.map((p) => p.subtotal.sale_ea), [23, 23, 4]);
  assert.deepEqual(pages.map((p) => p.cumulative.sale_ea), [23, 46, 50]);
  assert.equal(pages[2].cumulative.sale_price, 5000);
  assert.equal(pages[1].offset, ROWS_PER_PAGE);
});

test('인쇄: 정확히 23행이면 빈 쪽을 만들지 않고, 자료가 없으면 쪽도 없다', () => {
  assert.equal(paginate(COLUMNS.bm651, Array.from({ length: 23 }, (_, i) => row(i))).length, 1);
  assert.equal(paginate(COLUMNS.bm651, []).length, 0);
});

test('인쇄: 원가(%)는 소계·누계 금액에서 다시 계산하고, 분모가 0이면 0', () => {
  const [page] = paginate(COLUMNS.bm651, [row(1, 50), row(2, 30)]);
  assert.equal(page.subtotal.rate_price, 40); // 매입가액 80 / 금액 200
  assert.ok(Math.abs(Number(page.subtotal.rate_cost) - (80 / 180) * 100) < 1e-9); // 매입가액 80 / 실판매액 180
  const [zero] = paginate(COLUMNS.bm651, [{ ...row(1, 0), sale_price: 0, sale_cost: 0 }]);
  assert.equal(zero.subtotal.rate_price, 0);
  assert.equal(zero.subtotal.rate_cost, 0);
});
