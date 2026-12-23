// 공통 검색 팝업(SC-COM-05)의 대상 정의. 조회 조건과 열은 원본 u*Find*.pas를 따른다.
import type { Column, ColumnType, Row } from './screens.ts';

const c = (field: string, header: string, width: number, type: ColumnType = 'text'): Column => ({ field, header, width, type });

export interface FindTarget {
  title: string;
  label: string; // 검색 칸 이름
  minLength: number;
  columns: Column[];
  /** 선택한 행에서 조건 칸에 채울 코드와 이름 */
  code: string;
  name: string;
}

const phone = [c('tel1', '전화번호', 120), c('tel2', '전화번호2', 120), c('fax', '팩스번호', 120)];

export const FIND_TARGETS = {
  biz: { title: '매입처 검색', label: '매입처명', minLength: 1, code: 'bizcode', name: 'name', columns: [c('bizcode', '코드', 90, 'code'), c('name', '매입처명', 220), ...phone] },
  customer: {
    title: '매출처 검색', label: '매출처명', minLength: 1, code: 'bizcode', name: 'name',
    columns: [c('bizcode', '코드', 90, 'code'), c('name', '매출처명', 220), c('tel1', '전화번호', 130), c('fax', '팩스번호', 130)],
  },
  goods: {
    title: '상품 검색', label: '상품명', minLength: 2, code: 'goodscode', name: 'goodsname',
    columns: [c('goodscode', '도서코드', 90, 'code'), c('barcode', '바코드', 130, 'code'), c('goodsname', '상품명', 240), c('pubname', '출판사명', 140), c('writer', '저자명', 100), c('price', '정가', 80, 'money')],
  },
  pub: {
    title: '출판사 검색', label: '출판사명', minLength: 1, code: 'pubcode', name: 'pubname',
    columns: [c('pubcode', '코드', 80, 'code'), c('pubname', '출판사명', 200), c('tel1', '전화번호', 130), c('bizname', '주매입처명', 180)],
  },
  category: { title: '내용분류 검색', label: '분류명', minLength: 1, code: 'code', name: 'name', columns: [c('code', '분류코드', 100, 'code'), c('name', '분류명', 260)] },
  locate: { title: '위치분류 검색', label: '분류명', minLength: 1, code: 'locate_code', name: 'locate_name', columns: [c('locate_code', '코드', 100, 'code'), c('locate_name', '위치분류명', 260)] },
  member: {
    title: '회원 검색', label: '이름', minLength: 2, code: 'mem_no', name: 'name',
    columns: [c('mem_no', '회원코드', 100, 'code'), c('name', '회원명', 100), c('tel', '전화번호', 130), c('hp', '휴대번호', 130), c('birth', '생년월일', 100, 'code')],
  },
} satisfies Record<string, FindTarget>;

export type FindId = keyof typeof FIND_TARGETS;

export interface FindResult {
  rows: Row[];
  /** 결과 상한을 넘어 잘렸는지 */
  truncated: boolean;
}
