// xlsx 만들기. 화면 그리드와 같은 열 정의(머리글 병합, 합계 행)를 쓴다.
import ExcelJS from 'exceljs';
import { totals, type Column, type Row } from '../../shared/screens.ts';

const numFmt: Partial<Record<Column['type'], string>> = { qty: '#,##0', money: '#,##0', percent: '0.00;-0.00;0' };

function addData(sheet: ExcelJS.Worksheet, columns: Column[], row: Row, no: number | '', offset = 0) {
  const line = sheet.addRow([]);
  columns.forEach((col, i) => {
    const cell = line.getCell(offset + i + 1);
    const value = col.type === 'rowno' ? no : row[col.field];
    cell.value = value ?? null;
    const format = row.pct && col.type !== 'code' ? numFmt.percent : numFmt[col.type];
    if (format && typeof value === 'number') cell.numFmt = format;
  });
  return line;
}

function addHeader(sheet: ExcelJS.Worksheet, columns: Column[], offset = 0) {
  const top = sheet.addRow([]);
  const grouped = columns.some((c) => c.group);
  const bottom = grouped ? sheet.addRow([]) : top;
  columns.forEach((col, i) => {
    const at = offset + i + 1;
    if (!col.group) {
      top.getCell(at).value = col.header;
      if (grouped) sheet.mergeCells(top.number, at, bottom.number, at);
      return;
    }
    bottom.getCell(at).value = col.header;
    if (columns[i - 1]?.group !== col.group) {
      top.getCell(at).value = col.group;
      let end = i;
      while (columns[end + 1]?.group === col.group) end++;
      if (end > i) sheet.mergeCells(top.number, at, top.number, offset + end + 1);
    }
  });
  for (const line of new Set([top, bottom])) {
    line.font = { bold: true };
    line.alignment = { horizontal: 'center', vertical: 'middle' };
  }
}

const setWidths = (sheet: ExcelJS.Worksheet, columns: Column[], offset = 0) =>
  columns.forEach((c, i) => {
    const column = sheet.getColumn(offset + i + 1);
    column.width = Math.max(column.width ?? 0, c.width / 7);
  });

/** `noTotals`: 합계 줄이 이미 자료에 들어 있는 표 */
export function gridWorkbook(sheetName: string, condition: string, columns: Column[], rows: Row[], noTotals = false) {
  const book = new ExcelJS.Workbook();
  const sheet = book.addWorksheet(sheetName.replace(/[\\/?*[\]:]/g, ' ').slice(0, 31));
  sheet.addRow([condition]);
  addHeader(sheet, columns);
  rows.forEach((r, i) => addData(sheet, columns, r, i + 1));
  if (!noTotals) addData(sheet, columns, totals(columns, rows), '').font = { bold: true };
  setWidths(sheet, columns);
  return book;
}

/** uBM151: 매입처 → 출판사 → 도서를 모두 펼친 시트 (원본 grdExcel 배치) */
export function bm151Workbook(
  condition: string,
  columns: { main: Column[]; pub: Column[]; goods: Column[] },
  main: Row[],
  detail: Row[],
) {
  const book = new ExcelJS.Workbook();
  const sheet = book.addWorksheet('매입처별 판매현황');
  sheet.addRow([condition]);
  addHeader(sheet, columns.main);
  main.forEach((biz, i) => {
    addData(sheet, columns.main, biz, i + 1).font = { bold: true };
    const pubs = detail.filter((r) => r.level === 'pub' && r.bizcode === biz.bizcode);
    addHeader(sheet, columns.pub, 1);
    pubs.forEach((pub, j) => {
      addData(sheet, columns.pub, pub, j + 1, 1);
      const goods = detail.filter((r) => r.level === 'goods' && r.bizcode === biz.bizcode && r.pubcode === pub.pubcode);
      addHeader(sheet, columns.goods, 2);
      goods.forEach((g, k) => addData(sheet, columns.goods, g, k + 1, 2));
    });
  });
  setWidths(sheet, columns.main);
  setWidths(sheet, columns.pub, 1);
  setWidths(sheet, columns.goods, 2);
  return book;
}

/** uBM152: 출판사 → 도서를 펼친 시트 (원본 grdExcel 배치) */
export function bm152Workbook(condition: string, columns: { main: Column[]; goods: Column[] }, main: Row[], detail: Row[]) {
  const book = new ExcelJS.Workbook();
  const sheet = book.addWorksheet('출판사별 판매현황');
  sheet.addRow([condition]);
  addHeader(sheet, columns.main);
  main.forEach((pub, i) => {
    addData(sheet, columns.main, pub, i + 1).font = { bold: true };
    addHeader(sheet, columns.goods, 2);
    detail.filter((r) => r.pubcode === pub.pubcode).forEach((g, k) => addData(sheet, columns.goods, g, k + 1, 2));
  });
  setWidths(sheet, columns.main);
  setWidths(sheet, columns.goods, 2);
  return book;
}

/** 매입 화면: 목록 줄마다 그 아래 상세를 펼친 시트(원본 grdExcel 배치). 열은 화면과 같다 */
export function nestedWorkbook(
  sheetName: string, condition: string, columns: { main: Column[]; detail: Column[] }, main: Row[], detail: Row[], key: string,
) {
  const book = new ExcelJS.Workbook();
  const sheet = book.addWorksheet(sheetName);
  sheet.addRow([condition]);
  addHeader(sheet, columns.main);
  const groups = Map.groupBy(detail, (r) => r[key]);
  main.forEach((row, i) => {
    addData(sheet, columns.main, row, i + 1).font = { bold: true };
    addHeader(sheet, columns.detail, 1);
    (groups.get(row[key]) ?? []).forEach((d, k) => addData(sheet, columns.detail, d, k + 1, 1));
  });
  addData(sheet, columns.main, totals(columns.main, main), '').font = { bold: true };
  setWidths(sheet, columns.main);
  setWidths(sheet, columns.detail, 1);
  return book;
}

/** 목록 → 전표 → 품목의 3단 시트(uBM851·852). 상세 줄은 level과 parent로 윗줄에 붙인다 */
export function threeLevelWorkbook(
  sheetName: string, condition: string, columns: { main: Column[]; slips: Column[]; lines: Column[] }, main: Row[], detail: Row[],
) {
  const book = new ExcelJS.Workbook();
  const sheet = book.addWorksheet(sheetName);
  sheet.addRow([condition]);
  addHeader(sheet, columns.main);
  const groups = Map.groupBy(detail, (r) => `${r.level}:${r.parent}`);
  main.forEach((row, i) => {
    addData(sheet, columns.main, row, i + 1).font = { bold: true };
    addHeader(sheet, columns.slips, 1);
    (groups.get(`slip:${row.key}`) ?? []).forEach((slip, k) => {
      addData(sheet, columns.slips, slip, k + 1, 1);
      addHeader(sheet, columns.lines, 2);
      (groups.get(`line:${row.key}|${slip.kind}|${slip.intra_no}`) ?? []).forEach((line, j) => addData(sheet, columns.lines, line, j + 1, 2));
    });
  });
  addData(sheet, columns.main, totals(columns.main, main), '').font = { bold: true };
  setWidths(sheet, columns.main);
  setWidths(sheet, columns.slips, 1);
  setWidths(sheet, columns.lines, 2);
  return book;
}

export async function download(book: ExcelJS.Workbook, name: string) {
  const blob = new Blob([await book.xlsx.writeBuffer()], {
    type: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  });
  const link = document.createElement('a');
  link.href = URL.createObjectURL(blob);
  link.download = `B-OLAP_${name}_${new Date().toISOString().slice(0, 19).replace(/[-:T]/g, '')}.xlsx`;
  link.click();
  URL.revokeObjectURL(link.href);
}
