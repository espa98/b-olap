// 공통 검색 (FR-FND). 검색어는 바인드 변수로만 넘긴다.
import { z } from 'zod';
import { FIND_TARGETS, type FindId, type FindResult } from '../shared/find.ts';
import type { Row } from '../shared/screens.ts';
import { HttpError, type User } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';

export const FIND_LIMIT = 500; // (제안)
/** 회원 검색은 이 화면(회원별 판매현황, 원본에서 회원 검색을 쓰는 유일한 화면)의 권한이 필요 */
const MEMBER_PROGRAM = '1091';

const code = z.string().regex(/^\w{1,20}$/);
export const findBody = z.object({
  target: z.enum(Object.keys(FIND_TARGETS) as [FindId, ...FindId[]]),
  q: z.string().trim().max(50),
  /** 매입처: 'trade'는 원본 uBizFind3(매입처 구분 1 제외, 거래처 전화번호) */
  variant: z.enum(['trade']).optional(),
  /** 내용분류: 구분(book_or_not)과 상위 분류 코드 */
  kind: code.optional(),
  code1: code.optional(),
  code2: code.optional(),
});
type Body = z.infer<typeof findBody>;

/** LIKE의 % _ 를 글자 그대로 찾는다 */
export const escapeLike = (s: string) => s.replace(/[\\%_]/g, '\\$&');
const contains = (column: string) => `${column} like '%' || :q || '%' escape '\\'`;
const startsWith = (column: string) => `${column} like :q || '%' escape '\\'`;

function statement(body: Body, user: User): { sql: string; params: Params } {
  const q = escapeLike(body.q);
  switch (body.target) {
    case 'biz':
      if (body.variant === 'trade') {
        return {
          sql: `select bizcode, name, tel1_no as tel1, tel2_no as tel2, fax_no as fax from biz
                where biz_div in ('1', '3') and biz_kind <> '1' and ${contains('name')} order by name, bizcode`,
          params: { q },
        };
      }
      return {
        sql: `select b.bizcode, b.name, d.manager, d.tel1, d.tel2, d.fax
              from biz b left join bizde d on b.bizcode = d.bizcode and d.branchcode = :branchCode
              where b.biz_div in ('1', '3') and ${contains('b.name')} order by b.name, b.bizcode`,
        params: { q, branchCode: user.branchCode },
      };
    case 'customer':
      return {
        sql: `select b.bizcode, b.name, d.manager, d.tel1, d.fax
              from biz b left join bizde d on b.bizcode = d.bizcode and d.branchcode = :branchCode
              where b.biz_div in ('2', '3') and ${startsWith('b.name')} order by b.name, b.bizcode`,
        params: { q, branchCode: user.branchCode },
      };
    case 'goods':
      return {
        sql: `select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, g.writer, g.price
              from goods g, pub p where g.pubcode = p.pubcode and ${contains('g.name')}
              order by goodsname, pubname, g.writer, g.price desc`,
        params: { q },
      };
    case 'pub':
      return {
        sql: `select p.pubcode, p.name as pubname, p.tel1, m.bizcode, m.bizname
              from pub p left join
                   (select mb.pubcode, mb.bizcode, b.name as bizname from main_biz mb, biz b
                    where mb.branchcode = :branchCode and mb.bizcode = b.bizcode) m on p.pubcode = m.pubcode
              where ${contains('p.name')} order by pubname, p.pubcode`,
        params: { q, branchCode: user.branchCode },
      };
    case 'category': {
      const { kind, code1, code2 } = body;
      if (!kind || (code2 && !code1)) throw new HttpError(400, '분류 검색에는 구분과 상위 분류가 필요합니다');
      const level = code2 ? 3 : code1 ? 2 : 1;
      const parents = [...(code1 ? ['oncate1_code = :code1'] : []), ...(code2 ? ['oncate2_code = :code2'] : [])];
      return {
        sql: `select oncate${level}_code as code, oncate${level}_name as name from onlinecategory${level}
              where ${['book_or_not = :kind', ...parents, contains(`oncate${level}_name`)].join(' and ')}
              order by oncate${level}_code, oncate${level}_name`,
        params: { q, kind, ...(code1 ? { code1 } : {}), ...(code2 ? { code2 } : {}) },
      };
    }
    case 'locate':
      return {
        sql: `select locate_code, locate_name from locate_base where ${contains('locate_name')} order by locate_name, locate_code`,
        params: { q },
      };
    case 'member':
      return {
        sql: `select mem_no, name, tel, hp, birth from membermanage where ${contains('name')} order by name, mem_no`,
        params: { q },
      };
  }
}

/** 전화번호는 앞 3자리와 뒤 4자리만, 생년월일은 연도만 보인다 */
export const maskPhone = (value: string) => {
  const total = value.replace(/\D/g, '').length;
  let seen = 0;
  return value.replace(/\d/g, (digit) => {
    seen++;
    return (seen <= 3 && total > 7) || seen > total - 4 ? digit : '*';
  });
};
export const maskName = (value: string) => (value.length <= 1 ? '*' : value[0] + '*'.repeat(value.length - 1));
const maskMember = (r: Row): Row => ({
  ...r,
  tel: maskPhone(String(r.tel ?? '')),
  hp: maskPhone(String(r.hp ?? '')),
  birth: r.birth ? `${String(r.birth).slice(0, 4)}-**-**` : '',
});

export async function find(source: DataSource, user: User, body: Body): Promise<FindResult> {
  const target = FIND_TARGETS[body.target];
  if (body.q.length < target.minLength) throw new HttpError(400, `${target.label}을(를) ${target.minLength}글자 이상 입력하세요`);
  if (!user.menu.length) throw new HttpError(403, '접근 권한이 없습니다');
  if (body.target === 'member') {
    const rights = await source.query(
      `select access_flag from ${source.rightTable} where emp_no = :empNo and prog_id = :progId`,
      { empNo: user.empNo, progId: MEMBER_PROGRAM },
    );
    if (!rights.length || ['1', '2'].includes(String(rights[0].access_flag))) throw new HttpError(403, '회원 조회 권한이 없습니다');
  }
  const { sql, params } = statement(body, user);
  // Oracle에는 LIMIT이 없다(계획서 6.5: ROWNUM은 헬퍼로)
  const max = FIND_LIMIT + 1;
  const limited = source.kind === 'oracle' ? `select * from (${sql}) where rownum <= ${max}` : `${sql} limit ${max}`;
  const rows = await source.query(limited, params);
  return {
    rows: rows.slice(0, FIND_LIMIT).map((r) => (body.target === 'member' ? maskMember(r) : r)),
    truncated: rows.length > FIND_LIMIT,
  };
}
