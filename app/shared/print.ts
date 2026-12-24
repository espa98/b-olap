// 인쇄·미리보기 쪽 나누기 (uBM651 GridPrint): 23행마다 한 쪽, 쪽마다 소계와 누계
import { totals, type Column, type Row } from './screens.ts';

export const ROWS_PER_PAGE = 23;

export interface PrintPage {
  /** 쪽 번호(1부터) */
  page: number;
  /** 이 쪽의 첫 행이 전체에서 몇 번째인지(0부터) */
  offset: number;
  rows: Row[];
  /** 이 쪽 합계 */
  subtotal: Row;
  /** 첫 쪽부터 이 쪽까지 누적 합계 */
  cumulative: Row;
}

/**
 * 원본은 합계 열을 더한 뒤 원가(%)를 합계 금액에서 다시 계산한다.
 * 분모가 0이면 원본은 0으로 나누지만, 웹은 0으로 표시한다(`ratio`, 검토메모 부록).
 */
export function paginate(columns: Column[], rows: Row[], perPage = ROWS_PER_PAGE): PrintPage[] {
  const pages: PrintPage[] = [];
  for (let offset = 0; offset < rows.length; offset += perPage) {
    const slice = rows.slice(offset, offset + perPage);
    pages.push({
      page: pages.length + 1,
      offset,
      rows: slice,
      subtotal: totals(columns, slice),
      cumulative: totals(columns, rows.slice(0, offset + slice.length)),
    });
  }
  return pages;
}

/** 금액의 한글 표기(반품서 합계). 음수는 앞에 '-' */
export function hangulNumber(value: number): string {
  let rest = Math.abs(Math.trunc(value));
  if (rest === 0) return '영';
  const digits = ['', '일', '이', '삼', '사', '오', '육', '칠', '팔', '구'];
  let out = '';
  for (const big of ['', '만', '억', '조']) {
    const group = rest % 10000;
    rest = Math.floor(rest / 10000);
    if (group) {
      const part = ['천', '백', '십', ''].map((unit, i) => {
        const d = Math.floor(group / 10 ** (3 - i)) % 10;
        return d ? digits[d] + unit : '';
      }).join('');
      out = part + big + out;
    }
    if (!rest) break;
  }
  return (value < 0 ? '-' : '') + out;
}
