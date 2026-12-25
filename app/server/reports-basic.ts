// 거래처현황(uBM135)과 공지사항(uBM123). 4단계 1번 묶음. 업무 DB에서 읽고 조회만 한다
import { z } from 'zod';
import { type Row } from '../shared/screens.ts';
import { HttpError, requireBranch } from './auth.ts';
import { code, define, text, type Report } from './report-kit.ts';
import { s } from './reports-purchase.ts';

/** 거래구분 콤보의 순서(전체, 매입, 매출, 매입/매출). '3'은 매입과 매출을 겸하는 거래처 */
const DIV_COND = ['', `and b.biz_div in ('1', '3')`, `and b.biz_div in ('2', '3')`, `and b.biz_div = '3'`];
const DIV_NAMES: Record<string, string> = { '1': '매입', '2': '매출', '3': '매입/매출' };

const day = (value: unknown) => {
  const d = s(value);
  return d.length === 8 ? `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}` : d;
};

/** 비고: 직거래, 한도, 현매를 이어 쓰고, 거래가 끝났으면 '거래종료'만 쓴다(원본과 같음) */
function memo(r: Record<string, unknown>) {
  if (s(r.bizstop_flag) === '1') return '거래종료';
  return [s(r.direct_flag) === '1' && '직거래', Number(r.limit_money) > 0 && '한도', s(r.purchase_flag) === '1' && '현매']
    .filter(Boolean).join(' , ');
}

export const BASIC_REPORTS: Record<string, Report> = {
  // ── uBM135 거래처현황 ── 거래처 상세(bizde)는 고른 지점 것. 원본은 로그인 지점 고정
  bm135: define('bm135', z.object({ branch: code, div: z.enum(['0', '1', '2', '3']), by: z.enum(['name', 'code']), text }), async (source, user, p) => {
    requireBranch(user, p.branch);
    const byCode = p.by === 'code';
    // 원본은 코드를 5자리로 채워 그 코드부터 보여 준다
    if (byCode && !/^\d{0,5}$/.test(p.text)) throw new HttpError(400, '거래처코드는 숫자 5자리까지 입력하세요');
    const rows = await source.query(
      `select b.bizcode, b.name, b.ceo, b.addr, b.biz_div, b.post, bd.tel1, bd.fax, bd.manager, bd.buy_rate,
              bd.limit_money, bd.bizstop_flag, bd.direct_flag, bd.purchase_flag
       from biz b
       left join bizde bd on bd.bizcode = b.bizcode and bd.branchcode = :branchCode
       where ${byCode ? 'b.bizcode >= :text' : `b.name like '%' || :text || '%'`} ${DIV_COND[Number(p.div)]}
       order by ${byCode ? 'b.bizcode' : 'b.name, b.bizcode'}`,
      { branchCode: p.branch, text: byCode ? p.text.padStart(5, '0') : p.text },
    );
    return rows.map((r): Row => {
      const post = s(r.post);
      return {
        bizcode: s(r.bizcode), name: s(r.name), ceo: s(r.ceo), tel1: s(r.tel1), fax: s(r.fax), manager: s(r.manager),
        buy_rate: r.buy_rate == null ? '' : String(r.buy_rate), biz_div: DIV_NAMES[s(r.biz_div)] ?? '', memo: memo(r),
        addr: s(r.addr), post: post ? `${post.slice(0, 3)}-${post.slice(3, 6)}` : '',
      };
    });
  }),

  // ── uBM123 공지사항 ── 원본은 날짜 조건을 조회에 쓰지 않아 전부 보인다. 등록(공지·댓글)은 만들지 않는다
  bm123: define('bm123', z.object({}), async (source) => {
    const rows = await source.query(
      `select n.noti_code, n.noti_caption, n.from_date, n.to_date, n.reg_date, n.finish_flag, n.noti_contents, e.name as emp_name
       from notices n
       join employeemanage e on e.emp_no = n.emp_no
       order by n.noti_code desc`,
    );
    return rows.map((r): Row => ({
      noti_code: s(r.noti_code), noti_caption: s(r.noti_caption), from_date: day(r.from_date), to_date: day(r.to_date),
      reg_date: day(r.reg_date), emp_name: s(r.emp_name), status: s(r.finish_flag) === '0' ? '게시중' : '게시종료',
      contents: s(r.noti_contents),
    }));
  }),
  'bm123/replies': define('bm123', z.object({ code }), async (source, _user, p) => {
    const rows = await source.query(
      `select e.name as emp_name, n.reg_date, n.noti_reply
       from notices_reply n
       join employeemanage e on e.emp_no = n.emp_no
       where n.noti_code = :code
       order by n.noti_serial`,
      { code: p.code },
    );
    return rows.map((r): Row => ({ emp_name: s(r.emp_name), reg_date: day(r.reg_date), noti_reply: s(r.noti_reply) }));
  }),
};
