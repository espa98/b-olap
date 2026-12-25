// 반품 화면 (2단계 5번 묶음: uBM355 전표별 반품, uBM359 장기미판매). 조회만 한다(355의 "확정취소"는 만들지 않음)
import { z } from 'zod';
import type { Row } from '../shared/screens.ts';
import type { User } from './auth.ts';
import type { Params } from './db/source.ts';
import { code, date, define, period, text, type Report } from './report-kit.ts';
import { at, check, s, slipNo } from './reports-purchase.ts';
import { basis, bizJoin, bizName, lineRow, LINE_COLUMNS, LINES, slipLines } from './reports-return.ts';

const n = (v: unknown) => Number(v ?? 0);
const dashed = (v: unknown) => {
  const d = s(v);
  return d.length === 8 ? `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}` : d;
};
const oneSlip = period({ branch: code, buyNo: slipNo });
const slipSearch = period({ branch: code, returnNo: z.string().max(20).default(''), basis });

/** uBM355의 조건: 전표번호를 넣으면 일자를 보지 않는다(원본). 화면은 from = to로 보낸다 */
function slipCond(p: { returnNo: string; basis: '0' | '1' }) {
  const returnNo = p.returnNo.trim().replace(/^(\d{8})-(\d{4})$/, '$1$2'); // 보이는 모양으로 입력해도 된다
  const when = returnNo ? 'r.return_no = :returnNo' : `r.${p.basis === '1' ? 'reg_date' : 'decision_date'} between :fromDate and :toDate`;
  return { returnNo, where: `r.branchcode = :branchCode and ${when} and r.decision_flag = '1'` };
}

/** 반품서의 머리 정보: 매입처 연락처·운송사(로그인한 사람의 지점 기준)와 보내는 지점(원본: 매입처의 주문 지점) */
export async function slipHead(source: Parameters<Report['run']>[0], user: User, p: { branch: string; buyNo: string }, decided = '1'): Promise<Row[]> {
  const [slip] = await source.query(
    `select r.bizcode, ${bizName} as bizname, r.reg_date, r.return_no from return r ${bizJoin}
     where r.branchcode = :branchCode and r.return_no = :buyNo and r.decision_flag = :decided`,
    { branchCode: p.branch, buyNo: p.buyNo, decided });
  if (!slip) return [];
  const [detail] = await source.query(
    'select tel1, fax, transback, order_branch from bizde where branchcode = :branchCode and bizcode = :bizCode',
    { branchCode: user.branchCode, bizCode: s(slip.bizcode) });
  const [trans] = detail?.transback
    ? await source.query('select name from trans where transcode = :code', { code: s(detail.transback) })
    : [];
  const [branch] = await source.query(
    'select name, ceo, biz_no, addr, tel, fax from branch where branchcode = :branchCode',
    { branchCode: s(detail?.order_branch) || user.branchCode });
  const no = s(slip.return_no);
  const bizNo = s(branch?.biz_no);
  return [{
    bizname: s(slip.bizname), reg_date: dashed(slip.reg_date), slip: `${no.slice(0, 8)}-${no.slice(8)}`,
    biz_tel: s(detail?.tel1), biz_fax: s(detail?.fax), transname: s(trans?.name),
    branch_name: s(branch?.name), ceo: s(branch?.ceo), biz_no: bizNo && `${bizNo.slice(0, 3)}-${bizNo.slice(3, 5)}-${bizNo.slice(5)}`,
    addr: s(branch?.addr), tel: s(branch?.tel), fax: s(branch?.fax),
  }];
}

/** 화면에 보이는 최대 줄 수(원본에는 없음). 장기미판매는 수십만 줄이 될 수 있다 */
export const UNSOLD_LIMIT = 5000;

const unsold = period({
  branch: code, gubun: z.enum(['0', '1']), lastDate: date, excludeZero: z.enum(['0', '1']),
  pubName: text, pubCode: code.optional(), locate: code.optional(), bookKind: code.optional(), cate1: code.optional(), cate2: code.optional(),
});

export const RETURN3_REPORTS: Record<string, Report> = {
  // ── uBM355 전표별 반품현황 ──
  'bm355': define('bm355', slipSearch, async (source, user, p) => {
    check(user, p);
    const { returnNo, where } = slipCond(p);
    const rows = await source.query(
      `select r.return_no, r.reg_date, r.decision_date, ${bizName} as bizname,
              r.commit_ea + r.sellout_ea + r.cashbuy_ea as buy_ea, r.commit_tmoney + r.sellout_tmoney + r.cashbuy_tmoney as buy_money
       from return r ${bizJoin}
       where ${where}
       order by r.return_no, r.decision_date`,
      at(p, { returnNo }),
    );
    return rows.map((r) => {
      const no = s(r.return_no);
      return { ...r, buy_no: no, slip: `${no.slice(0, 8)}-${no.slice(8)}`, reg_date: dashed(r.reg_date), decision_date: dashed(r.decision_date) };
    });
  }),
  'bm355/lines': define('bm355', oneSlip, async (source, user, p) => {
    check(user, p);
    return (await source.query(slipLines(), at(p, { buyNo: p.buyNo }))).map(lineRow);
  }),
  'bm355/export': define('bm355', slipSearch, async (source, user, p) => {
    check(user, p);
    const { returnNo, where } = slipCond(p);
    const rows = await source.query(
      `select r.return_no, ${LINE_COLUMNS} from ${LINES} where ${where} order by r.return_no, d.goods_index`,
      at(p, { returnNo }),
    );
    return rows.map((r) => ({ ...lineRow(r), buy_no: s(r.return_no) }));
  }),
  'bm355/slip': define('bm355', oneSlip, async (source, user, p) => {
    check(user, p);
    return slipHead(source, user, p);
  }),

  // ── uBM359 장기미판매현황: 기준일 전 이후로 팔리지(또는 매입되지) 않은 도서 ──
  // 원본 조회는 개발DB에 없는 컬럼(locate_goods.locate_code, goods.oncate3_code)을 쓴다.
  // 위치분류는 1번 진열위치(로그인한 사람의 지점)로 거르고, 소분류 조건은 뺀다
  'bm359': define('bm359', unsold, async (source, user, p) => {
    check(user, p);
    const column = p.gubun === '1' ? 'last_instockdate' : 'last_saledate';
    const params: Params = { branchCode: p.branch, lastDate: p.lastDate };
    const cond: string[] = [];
    if (p.excludeZero === '1') cond.push('s.sum1_ea > 0');
    if (p.pubCode) {
      cond.push('g.pubcode = :pubCode');
      params.pubCode = p.pubCode;
    } else if (p.pubName.trim()) {
      cond.push("p.name like '%' || :pubName || '%'");
      params.pubName = p.pubName;
    }
    for (const [field, value] of [['book_or_not', p.bookKind], ['oncate1_code', p.bookKind && p.cate1], ['oncate2_code', p.bookKind && p.cate1 && p.cate2]] as const) {
      if (!value) continue;
      cond.push(`g.${field} = :${field}`);
      params[field] = value;
    }
    if (p.locate) {
      cond.push(`exists (select 1 from locate_goods lg where lg.branchcode = :userBranch and lg.goodscode = sm.goodscode and lg.locate1_code = :locate)`);
      Object.assign(params, { userBranch: user.branchCode, locate: p.locate });
    }
    const rows = await source.query(
      `select * from (
         select g.goodscode, g.name as goodsname, p.name as pubname, g.writer, g.price, s.sum1_ea as stock_ea,
                sm.last_saledate, sm.last_instockdate, sm.last_returndate, sm.last_orderdate,
                row_number() over (order by g.name, p.name, g.writer, g.goodscode) as seq
         from stockmanage sm
         join stock_summary s on s.branchcode = sm.branchcode and s.goodscode = sm.goodscode
         join goods g on g.goodscode = sm.goodscode
         left join pub p on p.pubcode = g.pubcode
         where sm.branchcode = :branchCode and (sm.${column} < :lastDate or sm.${column} is null)
           ${cond.map((c) => `and ${c}`).join(' ')}
       ) t where seq <= ${UNSOLD_LIMIT} order by seq`,
      params,
    );
    return rows.map((r) => ({
      ...r, goodscode: s(r.goodscode), stock_ea: n(r.stock_ea),
      last_saledate: dashed(r.last_saledate), last_instockdate: dashed(r.last_instockdate),
      last_returndate: dashed(r.last_returndate), last_orderdate: dashed(r.last_orderdate),
    }));
  }),
  /** 위치분류 목록(로그인한 사람의 지점) */
  'bm359/locations': define('bm359', z.object({}), async (source, user) => {
    const rows = await source.query(
      'select locate_code, stand_info, layer_name from locate_base where branchcode = :branchCode order by locate_code',
      { branchCode: user.branchCode });
    return rows.map((r) => ({ code: s(r.locate_code), name: [s(r.stand_info), s(r.layer_name)].filter(Boolean).join(' ') || s(r.locate_code) }));
  }),
  /** 분류 목록: 상품 구분의 대분류(level 1)와 중분류(level 2) */
  'bm359/categories': define('bm359', z.object({ bookKind: code }), async (source, _user, p) => {
    const one = await source.query('select oncate1_code as cate1, oncate1_name as name from onlinecategory1 where oncate_kind = :bookKind order by oncate1_code', p);
    const two = await source.query(
      'select oncate1_code as cate1, oncate2_code as cate2, oncate2_name as name from onlinecategory2 where oncate_kind = :bookKind order by oncate1_code, oncate2_code', p);
    return [
      ...one.map((r) => ({ level: 1, cate1: s(r.cate1), cate2: '', name: s(r.name) })),
      ...two.map((r) => ({ level: 2, cate1: s(r.cate1), cate2: s(r.cate2), name: s(r.name) })),
    ];
  }),
};
