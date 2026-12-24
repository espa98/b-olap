// 예금 입금현황 (3단계 1번 묶음: uBM486 계좌별, 487 적요별, 488 분류별). 업무 DB에서 읽는다.
// 원본은 지점 콤보의 첫 항목이면 지점으로 거르지 않아, 지점 하나만 허용된 사용자에게도 전 지점이 보였다.
// 웹은 "전 지점" 권한이 있을 때만 전 지점을 보고, 그 밖에는 고른 허용 지점만 본다
import { z } from 'zod';
import { type Row, type ScreenId } from '../shared/screens.ts';
import { requireBranch } from './auth.ts';
import { base, branchCond, code, define, period, type Report } from './report-kit.ts';
import { s } from './reports-purchase.ts';

const FROM = `deposit_book db
  join deposit_bank bk on bk.bank_code = db.bank_code
  join deposit_remark dr on dr.remark_code = db.remark_code`;
const DATES = 'db.deposit_date between :fromDate and :toDate';
/** 분류가 비어 있는 입금 */
const KIND = "coalesce(nullif(trim(db.deposit_kind), ''), '-')";

const stamp = (date: unknown, time: unknown) => {
  const d = s(date);
  const t = s(time);
  const day = `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}`;
  return t.length >= 6 ? `${day} ${t.slice(0, 2)}:${t.slice(2, 4)}:${t.slice(4, 6)}` : day;
};

/** 목록(지점 × 키)과 그 상세. `key`는 목록의 열, `filter`는 상세 조건 */
function deposit(screen: ScreenId, key: { select: string; group: string; order: string; filter: string }): Record<string, Report> {
  return {
    [screen]: define(screen, period({ branch: code }), async (source, user, p) => {
      requireBranch(user, p.branch, { allowAll: true });
      const rows = await source.query(
        `select bk.branchcode, bh.nickname, ${key.select}, sum(db.deposit_money) as deposit_money
         from ${FROM} join branch bh on bh.branchcode = bk.branchcode
         where ${branchCond(p.branch, 'bk.branchcode')}${DATES}
         group by bk.branchcode, bh.nickname, ${key.group}
         order by bk.branchcode, ${key.order}`,
        { ...base(p), branchCode: p.branch },
      );
      return rows.map((r): Row => ({ ...r, branchcode: s(r.branchcode), key: s(r.key), label: s(r.label) }));
    }),
    // `branch`는 고른 줄의 지점
    [`${screen}/lines`]: define(screen, period({ branch: code, key: z.string().min(1).max(50) }), async (source, user, p) => {
      requireBranch(user, p.branch);
      const rows = await source.query(
        `select db.deposit_date, db.deposit_time, dr.deposit_remark, db.deposit_money, db.deposit_kind
         from ${FROM}
         where bk.branchcode = :branchCode and ${key.filter} and ${DATES}
         order by db.deposit_date, db.deposit_time`,
        { ...base(p), branchCode: p.branch, key: p.key },
      );
      return rows.map((r) => ({
        deposit_at: stamp(r.deposit_date, r.deposit_time), deposit_remark: s(r.deposit_remark),
        deposit_money: Number(r.deposit_money), deposit_kind: s(r.deposit_kind),
      }));
    }),
  };
}

export const DEPOSIT_REPORTS: Record<string, Report> = {
  ...deposit('bm486', {
    select: 'bk.bank_code as key, bk.bank_account as label', group: 'bk.bank_code, bk.bank_account', order: 'bk.bank_account', filter: 'bk.bank_code = :key',
  }),
  ...deposit('bm487', {
    select: 'db.remark_code as key, dr.deposit_remark as label', group: 'db.remark_code, dr.deposit_remark', order: 'dr.deposit_remark', filter: 'db.remark_code = :key',
  }),
  ...deposit('bm488', {
    select: `${KIND} as key, ${KIND} as label`, group: KIND, order: KIND, filter: `${KIND} = :key`,
  }),
};
