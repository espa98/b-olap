// Home 요약: 지점별 매입·반품·지불·판매·회원. 화면 번호가 없는 새 화면이라 로그인한 직원 모두에게 연다. 업무 DB에서 읽는다
import { z } from 'zod';
import { HOME_FIELDS, homeRange, type HomeResult } from '../shared/home.ts';
import { ALL_BRANCHES, type Row } from '../shared/screens.ts';
import type { User } from './auth.ts';
import type { DataSource } from './db/source.ts';
import { date } from './report-kit.ts';

export const homeParams = z.object({ unit: z.enum(['day', 'week', 'month', 'quarter']), date });

const AMOUNT = 'commit_tmoney + sellout_tmoney + cashbuy_tmoney';
const PAID = 'co_ca_decisionmoney + co_dr_decisionmoney + co_on_decisionmoney + ca_ca_decisionmoney + ca_dr_decisionmoney + ca_on_decisionmoney';
/** 지점 목록 조건: (지점, 일자) 색인을 타게 한다 */
const within = (day: string) => `branchcode in (select branchcode from branch) and ${day} between :fromDate and :toDate`;
/**
 * 판매 상품 줄은 테이블마다 안에서 거른다. `|| ''`는 Oracle이 구분(salediv_flag) 색인을 고르지 않게 막는다.
 * 개발DB에서 9초 걸리던 조회가 2초대가 됐다
 */
const saleLines = (table: string) =>
  `select branchcode, ea, price, dc_price from ${table} where ${within('sale_date')} and salediv_flag || '' in ('1', '2')`;
/** 기간에 구매한 회원의 전표 */
const MEMBER_SALES = `(select * from sale union all select * from tsale) t
  where ${within('sale_date')} and cancel_flag = '0' and length(trim(mem_no)) > 0`;

/** 지점마다 한 줄씩 나오는 집계들. 열 이름이 화면의 항목 이름 */
const QUERIES = [
  `select branchcode, sum(${AMOUNT}) as buy from buy where ${within('reg_date')} group by branchcode`,
  `select branchcode, sum(${AMOUNT}) as ret from return where ${within('decision_date')} and decision_flag = '1' group by branchcode`,
  `select branchcode, sum(${PAID}) as paid from pay where ${within('pay_date')} group by branchcode`,
  `select branchcode, sum(ea * price) as list, sum(ea * dc_price) as sale, sum(ea * price - ea * dc_price) as discount
   from (${saleLines('salede')} union all ${saleLines('tsalede')}) t group by branchcode`,
  `select branchcode, count(*) as joined from membermanage where reg_date between :fromDate and :toDate group by branchcode`,
  `select branchcode, count(distinct mem_no) as users from ${MEMBER_SALES} group by branchcode`,
  `select branchcode, sum(case when save_or_use in ('0', '2', '4', '9') then lay else 0 end) as saved,
          sum(case when save_or_use = '1' then lay else 0 end) as used
   from (select * from accumulation union all select * from taccumulation) t where write_date between :fromDate and :toDate group by branchcode`,
];

export async function home(source: DataSource, user: User, p: z.infer<typeof homeParams>): Promise<HomeResult> {
  const range = homeRange(p.unit, p.date);
  const params = { fromDate: range.from, toDate: range.to };
  const rows = new Map<string, Row>(user.operating.filter((b) => b.code !== ALL_BRANCHES).map((b) =>
    [b.code, { branchcode: b.code, branchname: b.name, ...Object.fromEntries(HOME_FIELDS.map((f) => [f, 0])) }]));
  for (const found of await Promise.all(QUERIES.map((sql) => source.query(sql, params)))) {
    for (const { branchcode, ...values } of found) {
      const row = rows.get(String(branchcode));
      if (row) for (const [k, v] of Object.entries(values)) row[k] = Number(v ?? 0);
    }
  }
  const list = [...rows.values()];
  const total: Row = Object.fromEntries(HOME_FIELDS.map((f) => [f, list.reduce((a, r) => a + Number(r[f]), 0)]));
  // 회원 한 사람이 여러 지점을 쓰면 지점 합보다 적다
  const [members] = await source.query(`select count(distinct mem_no) as users from ${MEMBER_SALES}`, params);
  total.users = Number(members?.users ?? 0);
  return { ...range, rows: list, total };
}
