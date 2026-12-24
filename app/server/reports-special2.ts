// 특판 집계·잔액·원장 (3단계 3번 묶음: uBM459, 460, 461, 452). 업무 DB에서 읽는다.
// 잔액 = 이월(delivery_jank) + 납품 − 반입 − 수금 − 장부조정. 원본의 "전 지점"은 지점으로 거르지 않는다
import { z } from 'zod';
import type { Row } from '../shared/screens.ts';
import { requireBranch, type User } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';
import { base, branchCond, code, define, period, text, type Report } from './report-kit.ts';
import { s } from './reports-purchase.ts';

const n = (v: unknown) => Number(v ?? 0);
const dashed = (v: unknown) => `${s(v).slice(0, 4)}-${s(v).slice(4, 6)}-${s(v).slice(6, 8)}`;
const PAID = 'cash_money + online_money + card_money + coupon_money + dc_money';
const check = (user: User, p: { branch: string }) => requireBranch(user, p.branch, { allowAll: true });

/** 납품(상태 2·4)과 수금 줄. `cond`는 매출처 조건, `extra`는 끝 일자 */
const movements = (branch: string, cond = '') => `
  select bizcode, complete_date as day, out_totalmoney as out_money, in_totalmoney as in_money, 0 as paid, 0 as fee
  from delivery where ${branchCond(branch)}state_flag in ('2', '4') and complete_date <= :toDate ${cond}
  union all
  select bizcode, bill_date as day, 0, 0, ${PAID}, fee from bill where ${branchCond(branch)}bill_date <= :toDate ${cond}`;
const carried = (branch: string, cond = '') =>
  `select bizcode, sum(money) as money from delivery_jank where ${branchCond(branch)}1 = 1 ${cond} group by bizcode`;

/** `day < :이름`이면 잔액에 더하는 값, `day >= :이름`이면 항목별 합 */
const balanceBefore = (bound: string, name: string) =>
  `sum(case when m.day < :${bound} then m.out_money - m.in_money - m.paid - m.fee else 0 end) as ${name}`;
const during = (bound: string, prefix: string) => ['out_money', 'in_money', 'paid', 'fee']
  .map((f) => `sum(case when m.day >= :${bound} then m.${f} else 0 end) as ${prefix}${f}`).join(', ');

/** 특판 매출처(biz_div 2, biz_style이 '2'가 아닌 곳)별로 한 줄. 이월·납품·수금이 하나라도 있는 곳만 */
async function byCustomer(source: DataSource, branch: string, sums: string, params: Params, name = '') {
  return source.query(
    `select b.bizcode, b.name, coalesce(j.money, 0) as jank, x.*
     from biz b
     left join (${carried(branch)}) j on j.bizcode = b.bizcode
     left join (select m.bizcode as code, ${sums} from (${movements(branch)}) m group by m.bizcode) x on x.code = b.bizcode
     where b.biz_div = '2' and b.biz_style <> '2' and (j.bizcode is not null or x.code is not null)
       ${name.trim() ? "and b.name like '%' || :bizName || '%'" : ''}
     order by b.name, b.bizcode`,
    { ...params, branchCode: branch, bizName: name },
  );
}

const oneCustomer = { branch: code, bizCode: code };
/** 고른 매출처의 `from` 전 잔액과 기간의 일자별 줄 */
async function ledger(source: DataSource, p: { branch: string; bizCode: string; from: string; to: string }) {
  const params = { ...base(p), branchCode: p.branch, bizCode: p.bizCode };
  const cond = 'and bizcode = :bizCode';
  const [jank] = await source.query(carried(p.branch, cond), params);
  const [before] = await source.query(
    `select ${balanceBefore('fromDate', 'money')} from (${movements(p.branch, cond)}) m`, params);
  return { prior: n(jank?.money) + n(before?.money), params, cond };
}

export const SPECIAL2_REPORTS: Record<string, Report> = {
  // ── uBM459 매출집계: 해(1월 1일 ~ 종료일) 구간과 조회 구간 ──
  'bm459': define('bm459', period({ branch: code }), async (source, user, p) => {
    check(user, p);
    const rows = await byCustomer(source, p.branch,
      `${balanceBefore('yearStart', 'before_year')}, ${during('yearStart', 'y_')}, ${during('fromDate', 'm_')}`,
      { ...base(p), yearStart: `${p.from.slice(0, 4)}0101` });
    return rows.map((r): Row => {
      const prev = n(r.jank) + n(r.before_year);
      const ySales = n(r.y_out_money) - n(r.y_in_money);
      return {
        bizcode: s(r.bizcode), name: s(r.name), prev, y_out: n(r.y_out_money), y_in: n(r.y_in_money), y_sales: ySales,
        y_paid: n(r.y_paid), y_fee: n(r.y_fee), balance: prev + ySales - n(r.y_paid) - n(r.y_fee),
        m_out: n(r.m_out_money), m_in: n(r.m_in_money), m_sales: n(r.m_out_money) - n(r.m_in_money), m_paid: n(r.m_paid), m_fee: n(r.m_fee),
      };
    });
  }),

  // ── uBM461 외상매출: 전잔액과 현잔액 ──
  'bm461': define('bm461', period({ branch: code, bizName: text, noZero: z.enum(['0', '1']), onlySales: z.enum(['0', '1']) }), async (source, user, p) => {
    check(user, p);
    const rows = await byCustomer(source, p.branch, `${balanceBefore('fromDate', 'before')}, ${during('fromDate', '')}`, base(p), p.bizName);
    return rows.map((r): Row => {
      const prev = n(r.jank) + n(r.before);
      const sales = n(r.out_money) - n(r.in_money);
      return {
        bizcode: s(r.bizcode), name: s(r.name), prev, out_money: n(r.out_money), in_money: n(r.in_money), sales,
        paid: n(r.paid), fee: n(r.fee), balance: prev + sales - n(r.paid) - n(r.fee),
      };
    }).filter((r) => (p.noZero !== '1' || r.balance !== 0)
      && (p.onlySales !== '1' || [r.out_money, r.in_money, r.paid, r.fee].some((v) => v !== 0)));
  }),

  // ── uBM460 매출처/월별 잔액: 열두 달과 합계 줄. 화면은 한 해를 from~to로 보낸다 ──
  'bm460': define('bm460', period(oneCustomer), async (source, user, p) => {
    check(user, p);
    const { prior, params, cond } = await ledger(source, p);
    const rows = await source.query(
      `select substr(m.day, 5, 2) as month, sum(m.out_money) as out_money, sum(m.in_money) as in_money, sum(m.paid) as paid, sum(m.fee) as fee
       from (${movements(p.branch, cond)}) m where m.day >= :fromDate
       group by substr(m.day, 5, 2)`,
      params,
    );
    const found = new Map(rows.map((r) => [s(r.month), r]));
    let balance = prior;
    const total: Row = { month: '합계', prev: prior, out_money: 0, in_money: 0, paid: 0, fee: 0, tone: 'sub' };
    const months = Array.from({ length: 12 }, (_, i): Row => {
      const month = String(i + 1).padStart(2, '0');
      const r = found.get(month);
      const row: Row = { month, prev: balance, out_money: n(r?.out_money), in_money: n(r?.in_money), paid: n(r?.paid), fee: n(r?.fee) };
      balance += n(row.out_money) - n(row.in_money) - n(row.paid) - n(row.fee);
      for (const f of ['out_money', 'in_money', 'paid', 'fee']) total[f] = n(total[f]) + n(row[f]);
      return { ...row, balance };
    });
    return [...months, { ...total, balance }];
  }),

  // ── uBM452 매출처별 거래원장 (지점 하나). 도서명은 그날 첫 전표의 첫 도서, 수금만 있으면 "입금" ──
  'bm452': define('bm452', period(oneCustomer), async (source, user, p) => {
    requireBranch(user, p.branch);
    const { prior, params } = await ledger(source, p);
    const rows = await source.query(
      `select day, kind, sum(out_money) as out_money, sum(in_money) as in_money, sum(paid) as paid, sum(fee) as fee from (
         select complete_date as day, 1 as kind, out_totalmoney as out_money, in_totalmoney as in_money, 0 as paid, 0 as fee
         from delivery where branchcode = :branchCode and bizcode = :bizCode and state_flag in ('2', '4') and complete_date between :fromDate and :toDate
         union all
         select bill_date, 2, 0, 0, ${PAID}, fee from bill where branchcode = :branchCode and bizcode = :bizCode and bill_date between :fromDate and :toDate
       ) m group by day, kind order by day, kind`,
      params,
    );
    const lines = await source.query(
      `select h.complete_date, h.state_flag, d.goodsname from delivery h
       join deliveryde d on d.branchcode = h.branchcode and d.deli_no = h.deli_no
       where h.branchcode = :branchCode and h.bizcode = :bizCode and h.state_flag in ('2', '4') and h.complete_date between :fromDate and :toDate
       order by h.complete_date, d.deli_no, d.deli_index`,
      params,
    );
    const first = new Map<string, string>();
    for (const r of lines) {
      const key = `${s(r.complete_date)}|${s(r.state_flag)}`;
      if (!first.has(key)) first.set(key, s(r.goodsname));
    }
    let balance = prior;
    const total: Row = { day: '', description: '합  계', out_money: 0, in_money: 0, paid: 0, fee: 0, tone: 'sub' };
    const body = rows.map((r): Row => {
      const row: Row = { out_money: n(r.out_money), in_money: n(r.in_money), paid: n(r.paid), fee: n(r.fee) };
      balance += n(row.out_money) - n(row.in_money) - n(row.paid) - n(row.fee);
      for (const f of ['out_money', 'in_money', 'paid', 'fee']) total[f] = n(total[f]) + n(row[f]);
      const state = row.out_money ? '2' : row.in_money ? '4' : '';
      return { day: dashed(r.day), description: state ? (first.get(`${s(r.day)}|${state}`) ?? '') : '입금', ...row, balance };
    });
    return [{ day: '', description: '전월잔액', balance: prior }, ...body, { ...total, balance }];
  }),
};
