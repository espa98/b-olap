import assert from 'node:assert/strict';
import { test } from 'node:test';
import { COLUMNS } from '../shared/screens.ts';
import { bm151Workbook, gridWorkbook } from '../web/src/excel.ts';

const amounts = { sale_ea: 2, sale_price: 2000, sale_discount: 200, sale_cost: 1800, sale_buy: 1200 };

test('엑셀: 2단 머리글, 숫자 셀, 합계 행', () => {
  const rows = [{ branchname: '종로점', bizname: '가', bizcode: '1', ...amounts, rate_price: 60, rate_cost: 66.67 }];
  const sheet = gridWorkbook('매입처별 판매현황(II)', '조건', COLUMNS.bm651, [...rows, ...rows]).worksheets[0];
  assert.equal(sheet.getCell('E2').value, '판매내역');
  assert.equal(sheet.getCell('E3').value, '수량');
  assert.ok(sheet.getCell('F2').isMerged);
  assert.equal(sheet.getCell('E4').value, 2);
  assert.equal(sheet.getCell('E6').value, 4); // 합계
  assert.equal(sheet.getCell('J6').value, 60); // 원가(%)는 더하지 않고 다시 계산
  assert.equal(sheet.getCell('B6').value, '합  계');
});

test('엑셀: uBM151은 매입처 → 출판사 → 도서 순으로 펼친다', () => {
  const main = [{ bizname: '매입처A', bizcode: '1', ...amounts }];
  const detail = [
    { level: 'pub', bizcode: '1', pubcode: 'P1', pubname: '출판사A', ...amounts },
    { level: 'goods', bizcode: '1', pubcode: 'P1', goodsname: '도서A', pubname: '출판사A', writer: '저자', price: 1000, ...amounts },
  ];
  const sheet = bm151Workbook('조건', { main: COLUMNS.bm151Main, pub: COLUMNS.bm151Pub, goods: COLUMNS.bm151Goods }, main, detail).worksheets[0];
  const found: string[] = [];
  sheet.eachRow((row) => row.eachCell((cell) => ['매입처A', '출판사A', '도서A'].includes(String(cell.value)) && found.push(`${cell.col}:${cell.value}`)));
  assert.deepEqual([...new Set(found)], ['2:매입처A', '3:출판사A', '4:도서A', '5:출판사A']);
});
