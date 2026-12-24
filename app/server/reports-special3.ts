// 특판 진행현황 (3단계 4번 묶음: uBM410 견적, 415 납품대기, 450 납품완료, 419 반입, 423 수금). 업무 DB에서 읽는다.
// 조회와 인쇄만 한다. 원본의 등록·수정·삭제·전이·완료·취소 단추와 인쇄일자 기록은 만들지 않는다
import { z } from 'zod';
import type { Row, ScreenId } from '../shared/screens.ts';
import { requireBranch, type User } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';
import { base, code, define, period, text, type Report } from './report-kit.ts';
import { s } from './reports-purchase.ts';

const n = (v: unknown) => Number(v ?? 0);
const dashed = (v: unknown) => {
  const d = s(v);
  return d.length === 8 ? `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}` : '';
};
const check = (user: User, p: { branch: string }) => requireBranch(user, p.branch);
const at = (p: { branch: string; from: string; to: string }, extra: Params = {}): Params => ({ ...base(p), branchCode: p.branch, ...extra });
const BIZ = "coalesce(nullif(b.name, ''), h.bizcode)";
const slipNo = z.string().regex(/^[\w-]{1,20}$/);

const search = { branch: code, bizName: text };
const oneSlip = period({ branch: code, no: slipNo });
const slipRow = (r: Row): Row => ({
  ...r, no: s(r.no), slip_date: dashed(r.slip_date), state: s(r.state), bizcode: s(r.bizcode), name: s(r.name),
  memo: s(r.memo).replaceAll('\n\n', ' '),
});
const nameCond = (p: { bizName: string }) => (p.bizName.trim() ? "and b.name like '%' || :bizName || '%'" : '');

/** 전표(견적서·납품서·반입서)의 머리 정보: 매출처 연락처(로그인한 사람의 지점)와 지점 정보 */
async function head(source: DataSource, user: User, table: 'estimate' | 'delivery', numberColumn: string, p: { branch: string; no: string }) {
  const [slip] = await source.query(
    `select h.bizcode, ${BIZ} as name from ${table} h left join biz b on b.bizcode = h.bizcode
     where h.branchcode = :branchCode and h.${numberColumn} = :no`,
    { branchCode: p.branch, no: p.no });
  if (!slip) return [];
  const [contact] = await source.query('select tel1, fax from bizde where branchcode = :branchCode and bizcode = :bizCode',
    { branchCode: user.branchCode, bizCode: s(slip.bizcode) });
  const [branch] = await source.query('select name, ceo, biz_no, addr, tel, fax from branch where branchcode = :branchCode', { branchCode: p.branch });
  const bizNo = s(branch?.biz_no);
  return [{
    no: p.no, name: s(slip.name), biz_tel: s(contact?.tel1), biz_fax: s(contact?.fax), branch_name: s(branch?.name), ceo: s(branch?.ceo),
    biz_no: bizNo && `${bizNo.slice(0, 3)}-${bizNo.slice(3, 5)}-${bizNo.slice(5)}`, addr: s(branch?.addr), tel: s(branch?.tel), fax: s(branch?.fax),
  }];
}

/** 납품 전표의 도서. 원본처럼 같은 도서·단가 줄을 합치고 원래 순번대로 */
const DELIVERY_LINES = `
  select goodscode, goodsname, org_index, writer, price, offercost, offerrate, pubname, vat_flag,
         sum(deli_ea) as deli_ea, sum(summary_ea) as summary_ea
  from deliveryde where branchcode = :branchCode and deli_no = :no
  group by goodscode, goodsname, org_index, writer, price, offercost, offerrate, pubcode, pubname, force_flag, vat_flag
  order by org_index`;
async function deliveryLines(source: DataSource, p: { branch: string; no: string }): Promise<Row[]> {
  const rows = await source.query(DELIVERY_LINES, { branchCode: p.branch, no: p.no });
  return rows.map((r) => {
    const amount = n(r.offercost) * n(r.deli_ea);
    // 면세('F')가 아니면 공급가액은 금액/1.1을 반올림하고 나머지가 부가세(원본)
    const supply = s(r.vat_flag) === 'F' ? amount : Math.round(amount / 1.1);
    return { ...r, goodscode: s(r.goodscode), amount, supply, vat: amount - supply };
  });
}

function deliveryScreen(screen: ScreenId, states: string, stateText: Record<string, string>): Record<string, Report> {
  return {
    [screen]: define(screen, period(search), async (source, user, p) => {
      check(user, p);
      const rows = await source.query(
        `select h.deli_no as no, h.reg_date as slip_date, h.bizcode, ${BIZ} as name, h.memo, h.biz_offerrate, h.out_totalmoney, h.in_totalmoney,
                h.state_flag as state
         from delivery h left join biz b on b.bizcode = h.bizcode
         where h.branchcode = :branchCode and h.state_flag in (${states}) and h.reg_date between :fromDate and :toDate ${nameCond(p)}
         order by name, h.deli_no`,
        at(p, { bizName: p.bizName }),
      );
      return rows.map((r) => ({ ...slipRow(r), state_text: stateText[s(r.state)] ?? '' }));
    }),
    [`${screen}/lines`]: define(screen, oneSlip, async (source, user, p) => {
      check(user, p);
      return deliveryLines(source, p);
    }),
    [`${screen}/head`]: define(screen, oneSlip, async (source, user, p) => {
      check(user, p);
      return head(source, user, 'delivery', 'deli_no', p);
    }),
  };
}

export const SPECIAL3_REPORTS: Record<string, Report> = {
  // ── uBM410 견적현황 ──
  'bm410': define('bm410', period(search), async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select h.esti_no as no, h.first_date as slip_date, h.bizcode, ${BIZ} as name, h.memo, h.biz_offerrate, h.totalmoney, h.state_flag as state
       from estimate h left join biz b on b.bizcode = h.bizcode
       where h.branchcode = :branchCode and h.first_date between :fromDate and :toDate ${nameCond(p)}
       order by name, h.esti_no`,
      at(p, { bizName: p.bizName }),
    );
    return rows.map((r) => ({ ...slipRow(r), state_text: { '0': '견적', '1': '납품전이' }[s(r.state)] ?? '' }));
  }),
  'bm410/lines': define('bm410', oneSlip, async (source, user, p) => {
    check(user, p);
    const rows = await source.query(
      `select esti_index, goodscode, goodsname, writer, ea, price, offercost, offerrate, pubname, offercost * ea as amount
       from estimatede where branchcode = :branchCode and esti_no = :no order by esti_index`,
      { branchCode: p.branch, no: p.no },
    );
    return rows.map((r) => ({ ...r, goodscode: s(r.goodscode) }));
  }),
  'bm410/head': define('bm410', oneSlip, async (source, user, p) => {
    check(user, p);
    return head(source, user, 'estimate', 'esti_no', p);
  }),
  // ── uBM415 납품대기, 450 납품완료, 419 반입 ──
  ...deliveryScreen('bm415', "'1', '3'", { '1': '납품대기', '3': '납품취소' }),
  ...deliveryScreen('bm450', "'2', '4'", { '2': '납품', '4': '반입' }),
  ...deliveryScreen('bm419', "'4'", { '4': '반입확정' }),

  // ── uBM423 특판 수금현황. 매출처 이름은 원본처럼 앞부분 일치 ──
  'bm423': define('bm423', period({ branch: code, bizName: text, bizCode: code.optional() }), async (source, user, p) => {
    check(user, p);
    const cond = p.bizCode ? 'and h.bizcode = :bizCode' : p.bizName.trim() ? "and b.name like :bizName || '%'" : '';
    const rows = await source.query(
      `select h.bizcode, ${BIZ} as name, h.bill_date, h.cash_money, h.online_money, h.card_money, h.coupon_money, h.dc_money, h.fee, h.memo
       from bill h left join biz b on b.bizcode = h.bizcode
       where h.branchcode = :branchCode and h.bill_date between :fromDate and :toDate ${cond}
       order by h.bill_date, name`,
      at(p, { bizName: p.bizName, bizCode: p.bizCode ?? '' }),
    );
    return rows.map((r) => ({ ...r, bizcode: s(r.bizcode), name: s(r.name), bill_date: dashed(r.bill_date), memo: s(r.memo) }));
  }),
};
