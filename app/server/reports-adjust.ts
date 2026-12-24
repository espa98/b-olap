// 장부대조·장부조정 현황 (3단계 9번 묶음: uBM706, 709). 업무 DB에서 읽는다. 조회·인쇄만 한다(B형)
import { requireBranch } from './auth.ts';
import { base, code, define, period, text, type Report } from './report-kit.ts';
import { s } from './reports-purchase.ts';

const n = (v: unknown) => Number(v ?? 0);
const dashed = (v: unknown) => {
  const d = s(v);
  return d ? `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}` : '';
};
const params = period({ branch: code, bizName: text, bizCode: code.optional() });
/** 검색 창에서 고르면 코드, 아니면 이름 일부 */
const bizCond = (p: { bizName: string; bizCode?: string }) =>
  p.bizCode ? 'and z.bizcode = :bizCode' : p.bizName.trim() ? "and z.name like '%' || :bizName || '%'" : '';

const MONEY = ['dd_account_money', 'biz_account_money', 'dd_settle_money', 'biz_settle_money'];

export const ADJUST_REPORTS: Record<string, Report> = {
  // ── uBM706 장부대조현황: 장부일자 기준 ──
  bm706: define('bm706', params, async (source, user, p) => {
    requireBranch(user, p.branch);
    const rows = await source.query(
      `select z.name as bizname, a.compare_date, a.account_date, a.dd_name, a.biz_name, ${MONEY.map((f) => `a.${f}`).join(', ')}, a.memo
       from account_compare a join biz z on z.bizcode = a.bizcode
       where a.branchcode = :branchCode and a.account_date between :fromDate and :toDate ${bizCond(p)}
       order by a.account_date, a.compare_date, z.name`,
      { ...base(p), branchCode: p.branch, bizCode: p.bizCode ?? '', bizName: p.bizName },
    );
    return rows.map((r) => ({
      bizname: s(r.bizname), compare_date: dashed(r.compare_date), account_date: dashed(r.account_date), dd_name: s(r.dd_name),
      biz_name: s(r.biz_name), ...Object.fromEntries(MONEY.map((f) => [f, n(r[f])])), memo: s(r.memo),
    }));
  }),
  // ── uBM709 장부조정현황 ──
  bm709: define('bm709', params, async (source, user, p) => {
    requireBranch(user, p.branch);
    const rows = await source.query(
      `select z.name as bizname, t.settle_date, t.reg_date, t.money, t.memo
       from settle t join biz z on z.bizcode = t.bizcode
       where t.branchcode = :branchCode and t.settle_date between :fromDate and :toDate ${bizCond(p)}
       order by t.settle_date, z.name`,
      { ...base(p), branchCode: p.branch, bizCode: p.bizCode ?? '', bizName: p.bizName },
    );
    return rows.map((r) => ({
      bizname: s(r.bizname), settle_date: dashed(r.settle_date), reg_date: dashed(r.reg_date), money: n(r.money), memo: s(r.memo),
    }));
  }),
};
