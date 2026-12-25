// 물류관리(I) 의뢰·반품 예정(uBM985~987, 4단계 6번 묶음)과 물류관리(II) 내부업무(uBM811, 851~854, 7번 묶음).
// 업무 DB에서 읽고 조회만 한다
import { z } from 'zod';
import { type Row, type ScreenId } from '../shared/screens.ts';
import { requireBranch, type User } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';
import { code, define, period, text, type Report } from './report-kit.ts';
import { slipHead } from './reports-return3.ts';
import { s } from './reports-purchase.ts';

const METHODS: Record<string, string> = { '1': 'FaxServer', '2': 'E-Mail', '3': 'Fax', '4': 'Tel' };
const BUYDIV: Record<string, string> = { '1': '위탁', '2': '매절', '3': '현매' };
const RETURN_KINDS: Record<string, string> = { '1': '반품', '2': '회송', '3': '반품/회송' };
const n = (v: unknown) => Number(v ?? 0);
const day = (value: unknown) => {
  const d = s(value);
  return d.length === 8 ? `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6, 8)}` : '';
};
const slipKey = z.string().regex(/^[\w-]{1,20}$/);

// ── 내부업무(851~854) ──
/** 일반(intrade)과 물류(intrade2) 전표의 품목. 원본처럼 인쇄한(did_print) 전표만 */
const ITEMS = `(${[['intrade', 'intradede', '1'], ['intrade2', 'intradede2', '2']].map(([head, lines, kind]) => `
  select i.intra_no, i.f_branchcode, i.t_branchcode, i.putin_date, i.putout_date, i.flow_flag, d.goodscode, d.bizcode, d.buydiv_flag,
         d.intra_ea, d.buy_money, d.buy_cost, d.buy_rate, d.goods_price, d.goods_index, '${kind}' as kind
  from ${head} i join ${lines} d on d.intra_no = i.intra_no
  where i.did_print = '1'`).join(' union all ')}) t`;

/** `way` 1: 입고(상대 지점 → 지점, 입고일자), 2: 출고(지점 → 상대 지점, 출고일자) */
const intra = { branch: code, other: code, way: z.enum(['1', '2']) };
type Intra = { from: string; to: string; branch: string; other: string; way: '1' | '2' };
type Master = 'biz' | 'pub' | 'goods';
const KEY: Record<Master, { col: string; join: string }> = {
  biz: { col: 't.bizcode', join: 'b.bizcode is not null' },
  pub: { col: 'g.pubcode', join: 'p.pubcode is not null' },
  goods: { col: 't.goodscode', join: 'g.goodscode is not null' },
};

async function items(source: DataSource, user: User, p: Intra, filter = '', extra: Params = {}) {
  requireBranch(user, p.branch);
  requireBranch(user, p.other);
  const dateCol = p.way === '1' ? 't.putin_date' : 't.putout_date';
  const rows = await source.query(
    `select t.intra_no, t.kind, t.flow_flag, t.goodscode, t.bizcode, t.buydiv_flag, t.intra_ea, t.buy_money, t.buy_cost, t.buy_rate,
            t.goods_price, t.goods_index, ${dateCol} as put_date, g.name as goodsname, g.pubcode, p.name as pubname, b.name as bizname
     from ${ITEMS}
     left join goods g on g.goodscode = t.goodscode
     left join pub p on p.pubcode = g.pubcode
     left join biz b on b.bizcode = t.bizcode
     where ${dateCol} between :fromDate and :toDate and t.f_branchcode = :fromBranch and t.t_branchcode = :toBranch ${filter}
     order by put_date, t.kind, t.intra_no, t.goods_index`,
    {
      fromDate: p.from, toDate: p.to,
      fromBranch: p.way === '1' ? p.other : p.branch, toBranch: p.way === '1' ? p.branch : p.other, ...extra,
    },
  );
  return rows.map((r): Row => ({
    intra_no: s(r.intra_no), kind: s(r.kind), kind_name: s(r.kind) === '1' ? '일반' : '물류', flow_flag: s(r.flow_flag),
    goodscode: s(r.goodscode), bizcode: s(r.bizcode), pubcode: s(r.pubcode), goodsname: s(r.goodsname), pubname: s(r.pubname),
    bizname: s(r.bizname), buydiv_flag: s(r.buydiv_flag), buydiv: BUYDIV[s(r.buydiv_flag)] ?? '', price: n(r.goods_price),
    buy_rate: n(r.buy_rate), buy_cost: n(r.buy_cost), ea: n(r.intra_ea), money: n(r.buy_money), put_date: day(r.put_date),
  }));
}

/** 순서를 지키며 키가 같은 줄의 수량·금액을 더한다 */
function sumBy(rows: Row[], key: (r: Row) => string, head: (r: Row) => Row): Row[] {
  const out = new Map<string, Row>();
  for (const r of rows) {
    const k = key(r);
    const row = out.get(k) ?? { ...head(r), ea: 0, money: 0 };
    row.ea = n(row.ea) + n(r.ea);
    row.money = n(row.money) + n(r.money);
    out.set(k, row);
  }
  return [...out.values()];
}

const NAME: Record<Master, string> = { biz: 'bizname', pub: 'pubname', goods: 'goodsname' };
const CODE: Record<Master, string> = { biz: 'bizcode', pub: 'pubcode', goods: 'goodscode' };
const masterRows = (rows: Row[], by: Master) =>
  sumBy(rows, (r) => `${r[CODE[by]]}`, (r) => ({ key: r[CODE[by]], name: r[NAME[by]] }))
    .sort((a, b) => String(a.name).localeCompare(String(b.name), 'ko') || String(a.key).localeCompare(String(b.key)));

/** 전표 목록: 위탁·매절·현매를 열로. 원본(851·852)은 매절 열이 없어 합계에서 빠지고 첫 목록과 어긋나, 매절 열을 넣었다 */
function slipRows(rows: Row[]): Row[] {
  const out = new Map<string, Row>();
  for (const r of rows) {
    const k = `${r.kind}|${r.intra_no}`;
    const row = out.get(k) ?? {
      put_date: r.put_date, intra_no: r.intra_no, kind: r.kind, kind_name: r.kind_name,
      co_ea: 0, co_money: 0, se_ea: 0, se_money: 0, ca_ea: 0, ca_money: 0, ea: 0, money: 0,
    };
    const div = ({ '1': 'co', '2': 'se', '3': 'ca' } as Record<string, string>)[String(r.buydiv_flag)];
    if (div) {
      row[`${div}_ea`] = n(row[`${div}_ea`]) + n(r.ea);
      row[`${div}_money`] = n(row[`${div}_money`]) + n(r.money);
    }
    row.ea = n(row.ea) + n(r.ea);
    row.money = n(row.money) + n(r.money);
    out.set(k, row);
  }
  return [...out.values()];
}

/** uBM851(매입처별), 852(출판사별): 목록 → 전표 → 품목 */
function intraByKey(screen: ScreenId, by: 'biz' | 'pub'): Record<string, Report> {
  const flow = `and t.flow_flag = '4' and ${KEY[by].join}`;
  const one = `${flow} and ${KEY[by].col} = :key`;
  return {
    [screen]: define(screen, period(intra), async (source, user, p) => masterRows(await items(source, user, p, flow), by)),
    [`${screen}/slips`]: define(screen, period({ ...intra, key: code }), async (source, user, p) =>
      slipRows(await items(source, user, p, one, { key: p.key }))),
    [`${screen}/lines`]: define(screen, period({ ...intra, key: code, intraNo: slipKey, kind: z.enum(['1', '2']) }), async (source, user, p) =>
      items(source, user, p, `${one} and t.intra_no = :intraNo and t.kind = :kind`, { key: p.key, intraNo: p.intraNo, kind: p.kind })),
    // 엑셀: 목록 줄마다 전표, 전표마다 품목
    [`${screen}/export`]: define(screen, period(intra), async (source, user, p) => {
      const all = await items(source, user, p, flow);
      const groups = Map.groupBy(all, (r) => String(r[CODE[by]]));
      return [...groups].flatMap(([key, rows]) => [
        ...slipRows(rows).map((r): Row => ({ ...r, level: 'slip', parent: key })),
        ...rows.map((r): Row => ({ ...r, level: 'line', parent: `${key}|${r.kind}|${r.intra_no}` })),
      ]);
    }),
  };
}

const goodsSearch = z.object({ ...intra, goodsName: text });
const byGoodsName = (name: string): { cond: string; params: Params } => (name.trim() ? { cond: `and g.name like '%' || :goodsName || '%'`, params: { goodsName: name.trim() } } : { cond: '', params: {} });

// ── 의뢰 주문(985, 986) ── `orderBranch`는 주문을 대신 넣는 지점. 원본은 로그인 지점 고정
const ORDERED = `orders o
  join goods g on g.goodscode = o.goodscode
  join pub p on p.pubcode = g.pubcode
  join biz b on b.bizcode = o.bizcode`;
const asked = period({ orderBranch: code });
const ASKED = `o.orderstate_flag = '4' and o.branchcode <> :orderBranch and o.order_branchcode = :orderBranch and o.order_date between :fromDate and :toDate`;

export const LOGIS2_REPORTS: Record<string, Report> = {
  // ── uBM985 (물류)주문의뢰현황(1) ── 원본처럼 조회 기간이 없다
  bm985: define('bm985', z.object({ orderBranch: code, branch: code, by: z.enum(['biz', 'pub', 'name']), text }), async (source, user, p) => {
    requireBranch(user, p.branch);
    requireBranch(user, p.orderBranch);
    const q = p.text.trim();
    const col = { biz: 'b.name', pub: 'p.name', name: 'g.name' }[p.by];
    const rows = await source.query(
      `select g.name as goodsname, p.name as pubname, g.writer, g.price, b.name as bizname, o.goods_ea, o.order_flag
       from ${ORDERED}
       where o.orderstate_flag = '4' and o.branchcode = :branchCode and o.order_branchcode = :orderBranch ${q ? `and ${col} like '%' || :q || '%'` : ''}
       order by goodsname, pubname`,
      { branchCode: p.branch, orderBranch: p.orderBranch, ...(q ? { q } : {}) },
    );
    return rows.map((r): Row => ({
      goodsname: s(r.goodsname), pubname: s(r.pubname), writer: s(r.writer), price: n(r.price), bizname: s(r.bizname),
      goods_ea: n(r.goods_ea), method: METHODS[s(r.order_flag)] ?? '',
    }));
  }),

  // ── uBM986 주문의뢰현황(2) ── 다른 지점이 의뢰한 확정 주문을 매입처별로
  bm986: define('bm986', asked, async (source, user, p) => {
    requireBranch(user, p.orderBranch);
    const rows = await source.query(
      `select b.bizcode, b.name as bizname from orders o join biz b on b.bizcode = o.bizcode
       where ${ASKED} group by b.bizcode, b.name order by bizname`,
      { orderBranch: p.orderBranch, fromDate: p.from, toDate: p.to },
    );
    return rows.map((r): Row => ({ bizcode: s(r.bizcode), bizname: s(r.bizname) }));
  }),
  // 지점명은 지점 테이블에서 읽는다(원본은 옛 이름이 고정)
  'bm986/lines': define('bm986', period({ orderBranch: code, bizCode: code }), async (source, user, p) => {
    requireBranch(user, p.orderBranch);
    const rows = await source.query(
      `select bh.nickname, g.name as goodsname, o.goodscode, p.name as pubname, g.writer, g.price, o.goods_ea
       from orders o
       left join goods g on g.goodscode = o.goodscode
       left join pub p on p.pubcode = g.pubcode
       left join branch bh on bh.branchcode = o.branchcode
       where ${ASKED} and o.bizcode = :bizCode
       order by o.branchcode, goodsname, pubname`,
      { orderBranch: p.orderBranch, fromDate: p.from, toDate: p.to, bizCode: p.bizCode },
    );
    return rows.map((r): Row => ({
      branchname: s(r.nickname), goodsname: s(r.goodsname) || s(r.goodscode), pubname: s(r.pubname), writer: s(r.writer),
      price: n(r.price), goods_ea: n(r.goods_ea),
    }));
  }),

  // ── uBM987 물류-반품예정현황 ── 확정 전(decision_flag 0) 반품 전표
  bm987: define('bm987', period({ branch: code, bizName: text }), async (source, user, p) => {
    requireBranch(user, p.branch);
    const q = p.bizName.trim();
    const rows = await source.query(
      `select b.name as bizname, r.commit_tmoney + r.sellout_tmoney + r.cashbuy_tmoney as money, r.return_flag, r.reg_date, r.return_no, r.memo
       from return r
       join biz b on b.bizcode = r.bizcode
       where r.branchcode = :branchCode and r.reg_date between :fromDate and :toDate and r.decision_flag = '0'
         ${q ? `and b.name like '%' || :q || '%'` : ''}
       order by bizname, r.return_no`,
      { branchCode: p.branch, fromDate: p.from, toDate: p.to, ...(q ? { q } : {}) },
    );
    return rows.map((r): Row => {
      const no = s(r.return_no);
      return {
        bizname: s(r.bizname), reg_date: day(r.reg_date), money: n(r.money), kind: RETURN_KINDS[s(r.return_flag)] ?? '',
        return_no: no, slip: `${no.slice(0, 8)}-${no.slice(8)}`, memo: s(r.memo),
      };
    });
  }),
  'bm987/lines': define('bm987', z.object({ branch: code, returnNo: slipKey }), async (source, user, p) => {
    requireBranch(user, p.branch);
    const rows = await source.query(
      `select g.name as goodsname, rd.goodscode, p.name as pubname, g.writer, rd.price, rd.buy_rate, rd.return_cost, rd.return_ea
       from returnde rd
       left join goods g on g.goodscode = rd.goodscode
       left join pub p on p.pubcode = g.pubcode
       where rd.branchcode = :branchCode and rd.return_no = :returnNo
       order by goodsname, pubname, rd.buydiv_flag, rd.buy_rate`,
      { branchCode: p.branch, returnNo: p.returnNo },
    );
    return rows.map((r): Row => ({
      goodsname: s(r.goodsname) || s(r.goodscode), pubname: s(r.pubname), writer: s(r.writer), price: n(r.price), buy_rate: n(r.buy_rate),
      return_cost: n(r.return_cost), return_ea: n(r.return_ea), amount: n(r.return_ea) * n(r.return_cost),
    }));
  }),
  'bm987/slip': define('bm987', z.object({ branch: code, returnNo: slipKey }), async (source, user, p) => {
    requireBranch(user, p.branch);
    return slipHead(source, user, { branch: p.branch, buyNo: p.returnNo }, '0');
  }),

  // ── uBM811 출고의뢰현황 ── 보내는 지점(원본은 로그인 지점 고정)이 다른 지점에 넣은 의뢰
  bm811: define('bm811', period({ branch: code, other: code }), async (source, user, p) => {
    requireBranch(user, p.branch);
    requireBranch(user, p.other);
    const rows = await source.query(
      `select r.req_date, g.barcode, g.name as goodsname, p.name as pubname, g.writer, g.price, r.req_ea, r.req_yn
       from request r
       join goods g on g.goodscode = r.goodscode
       join pub p on p.pubcode = g.pubcode
       where r.f_branchcode = :branchCode and r.t_branchcode = :other and r.req_yn in ('1', '2') and r.req_date between :fromDate and :toDate
       order by r.req_date, goodsname`,
      { branchCode: p.branch, other: p.other, fromDate: p.from, toDate: p.to },
    );
    return rows.map((r): Row => ({
      req_date: day(r.req_date), barcode: s(r.barcode), goodsname: s(r.goodsname), pubname: s(r.pubname), writer: s(r.writer),
      price: n(r.price), req_ea: n(r.req_ea), state: s(r.req_yn) === '1' ? '대기' : '등록',
    }));
  }),

  ...intraByKey('bm851', 'biz'),
  ...intraByKey('bm852', 'pub'),

  // ── uBM853 전표별 ── 확정 전 전표도 보인다
  bm853: define('bm853', period(intra), async (source, user, p) =>
    sumBy(await items(source, user, p), (r) => `${r.kind}|${r.intra_no}`,
      (r) => ({ put_date: r.put_date, intra_no: r.intra_no, kind: r.kind, kind_name: r.kind_name, decided: r.flow_flag === '2' ? 'X' : 'O' }))),
  'bm853/lines': define('bm853', period({ ...intra, intraNo: slipKey, kind: z.enum(['1', '2']) }), async (source, user, p) =>
    items(source, user, p, 'and t.intra_no = :intraNo and t.kind = :kind', { intraNo: p.intraNo, kind: p.kind })),

  // ── uBM854 도서별 ──
  bm854: define('bm854', period(goodsSearch.shape), async (source, user, p) => {
    const f = byGoodsName(p.goodsName);
    return masterRows(await items(source, user, p, `and t.flow_flag = '4' and ${KEY.goods.join} ${f.cond}`, f.params), 'goods');
  }),
  'bm854/lines': define('bm854', period({ ...intra, key: code }), async (source, user, p) =>
    items(source, user, p, `and t.flow_flag = '4' and t.goodscode = :key`, { key: p.key })),
  'bm854/export': define('bm854', period(goodsSearch.shape), async (source, user, p) => {
    const f = byGoodsName(p.goodsName);
    return items(source, user, p, `and t.flow_flag = '4' and ${KEY.goods.join} ${f.cond}`, f.params);
  }),
};
