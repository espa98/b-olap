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

test('전표 정산서: 환불이면 환불 금액을, 거스름돈·교환권 발행은 제 값을 쓴다', async () => {
  const { receiptInfo, receiptNo } = await import('../shared/receipt.ts');
  assert.equal(receiptNo('U1', '202611280007'), 'U1-261128-0007');
  const head = { branch: '지점', date: '2026-11-28', pos: '1번포스', uniNo: 'U1' };
  const sale = { salecode: '202611280007', sale_money: 10000, dc_money: 9000, discount: 1000, cash_money: 10000, return_money: 1000, exchange_repay: 500, card_repay: 0 };
  const text = receiptInfo(sale, head).flat().join('\n');
  assert.match(text, /거스름돈 : 1,000 원/);
  assert.match(text, /교환권 발행 : 500 원/);
  const back = receiptInfo({ salecode: '202611280008', sale_money: -3000, dc_money: -3000, cash_repay: 3000 }, head).flat().join('\n');
  assert.match(back, /환불금액 : 3,000 원/);
});
