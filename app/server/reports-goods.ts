// 도서 상세 창(uGoodsDetail). 분류별 상세(uBM154)와 uBM584_2에서 연다. 조회만 한다(원본의 "수정"은 만들지 않음)
import { z } from 'zod';
import type { Row, ScreenId } from '../shared/screens.ts';
import type { User } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';
import { code, define, period, type Report } from './report-kit.ts';

const n = (v: unknown) => Number(v ?? 0);
const s = (v: unknown) => String(v ?? '').trimEnd();
const dashed = (v: unknown) => (s(v).length === 8 ? `${s(v).slice(0, 4)}-${s(v).slice(4, 6)}-${s(v).slice(6, 8)}` : '');
const SOLDOUT: Record<string, string> = { '0': '정상', '1': '절판', '2': '품절' };
const KINDS: Record<string, string> = { '1': '도서', '2': '음반', '3': '문구', '4': '잡화' };
const BUYDIV: Record<string, string> = { '1': '위탁', '2': '매절', '3': '현매' };
const oneGoods = z.object({ goodscode: code });

/**
 * 재고를 보일 지점(원본): 로그인한 사람의 지점이 2·4로 시작하면 3으로 시작하지 않는 지점, 아니면 앞자리가 같은 지점.
 * 재고 관리 지점(stock_flag 0)만
 */
async function stockBranches(source: DataSource, user: User) {
  const rows = await source.query("select branchcode, name, nickname from branch where stock_flag = '0' order by branchcode");
  const first = user.branchCode.slice(0, 1);
  return rows.map((r) => ({ code: s(r.branchcode), name: s(r.nickname) || s(r.name) }))
    .filter((b) => (first === '2' || first === '4' ? !b.code.startsWith('3') : b.code.startsWith(first)));
}

/** 상품 기본정보. 위치·주매입처·실판매가·매입/판매 일자는 로그인한 사람의 지점 기준(원본) */
async function info(source: DataSource, user: User, goodscode: string): Promise<Row[]> {
  const at = { goodscode, branchCode: user.branchCode };
  const [g] = await source.query(
    `select g.goodscode, g.barcode, g.name, g.pubcode, g.writer, g.translator, g.price, g.book_or_not, g.pub_date, g.reg_date, g.mod_date,
            g.soldout_flag, p.name as pubname, o1.oncate1_name, o2.oncate2_name
     from goods g left join pub p on p.pubcode = g.pubcode
     left join onlinecategory1 o1 on o1.oncate_kind = g.book_or_not and o1.oncate1_code = g.oncate1_code
     left join onlinecategory2 o2 on o2.oncate_kind = g.book_or_not and o2.oncate1_code = g.oncate1_code and o2.oncate2_code = g.oncate2_code
     where g.goodscode = :goodscode`, { goodscode });
  if (!g) return [];
  const [location] = await source.query(
    `select lb.section_code, lb.stand_code, lb.layer_no, lb.layer_sort, lb.layer_name
     from locate_goods lg join locate_base lb on lb.branchcode = lg.branchcode and lb.locate_code = lg.locate1_code
     where lg.goodscode = :goodscode and lg.branchcode = :branchCode`, at);
  const [main] = await source.query(
    `select b.name from main_biz mb join biz b on b.bizcode = mb.bizcode where mb.pubcode = :pubcode and mb.branchcode = :branchCode`,
    { pubcode: s(g.pubcode), branchCode: user.branchCode });
  const [stock] = await source.query(
    `select sm.first_instockdate, sm.last_instockdate, sm.first_returndate, sm.last_returndate, sm.first_saledate, sm.last_saledate,
            sm.last_bizcode, sm.last_buyrate, b.name as orderbizname
     from stockmanage sm left join biz b on b.bizcode = sm.last_bizcode where sm.goodscode = :goodscode and sm.branchcode = :branchCode`, at);
  const [rate] = await source.query('select wcost_or_rprice from goodsrate where goodscode = :goodscode and branchcode = :branchCode', at);
  return [{
    goodscode: s(g.goodscode), barcode: s(g.barcode), goodsname: s(g.name), pubname: s(g.pubname), pubcode: s(g.pubcode),
    writer: s(g.writer), translator: s(g.translator), price: n(g.price), real_price: n(rate?.wcost_or_rprice),
    kind: KINDS[s(g.book_or_not)] ?? '기타', category1: s(g.oncate1_name), category2: s(g.oncate2_name),
    location: location ? `[${s(location.section_code)} ${s(location.stand_code)}-${s(location.layer_no)}-${s(location.layer_sort)}]  ${s(location.layer_name)}` : '',
    soldout: SOLDOUT[s(g.soldout_flag)] ?? '', pub_date: dashed(g.pub_date), reg_date: dashed(g.reg_date), mod_date: dashed(g.mod_date),
    main_biz: s(main?.name), last_biz: s(stock?.orderbizname), buy_rate: n(stock?.last_buyrate),
    first_buy: dashed(stock?.first_instockdate), last_buy: dashed(stock?.last_instockdate),
    first_return: dashed(stock?.first_returndate), last_return: dashed(stock?.last_returndate),
    first_sale: dashed(stock?.first_saledate), last_sale: dashed(stock?.last_saledate),
  }];
}

/** 매입처×구분×매입률 행, 지점 열. `hideZero`: 재고가 0인 매입 줄을 뺀다 */
async function stockTable(source: DataSource, user: User, goodscode: string, hideZero: boolean): Promise<Row[]> {
  const branches = new Set((await stockBranches(source, user)).map((b) => b.code));
  const rows = await source.query(
    `select t.branchcode, t.bizcode, b.name as bizname, t.buydiv_flag, t.buy_rate, t.commit_ea + t.sellout_ea + t.cashbuy_ea as ea
     from stock t left join biz b on b.bizcode = t.bizcode where t.goodscode = :goodscode`, { goodscode });
  const out = new Map<string, Row>();
  for (const r of rows) {
    const branch = s(r.branchcode);
    if (!branches.has(branch) || (hideZero && n(r.ea) === 0)) continue;
    const key = `${s(r.bizcode)}|${s(r.buydiv_flag)}|${n(r.buy_rate)}`;
    const row = out.get(key) ?? { bizname: s(r.bizname) || s(r.bizcode), buydiv_text: BUYDIV[s(r.buydiv_flag)] ?? '', buy_rate: n(r.buy_rate), total: 0 };
    row[`b${branch}`] = n(row[`b${branch}`]) + n(r.ea);
    row.total = n(row.total) + n(r.ea);
    out.set(key, row);
  }
  return [...out.values()].sort((a, b) => String(a.bizname).localeCompare(String(b.bizname), 'ko') || n(a.buy_rate) - n(b.buy_rate));
}

/**
 * 일자별 이력(로그인한 사람의 지점): 매입·반품(확정)·판매·납품·점간이동(완료)·재고조정.
 * 날짜 이름을 `:dayFrom`으로 둬 분할 조회 대상에서 뺀다(매입 등은 저장소에 없다)
 */
async function history(source: DataSource, user: User, p: { goodscode: string; from: string; to: string }): Promise<Row[]> {
  const params: Params = { goodscode: p.goodscode, branchCode: user.branchCode, dayFrom: p.from, dayTo: p.to };
  const within = (column: string) => `${column} between :dayFrom and :dayTo`;
  const days = new Map<string, Row>();
  const add = async (field: string, sql: string) => {
    for (const r of await source.query(sql, params)) {
      const day = s(r.day);
      const row = days.get(day) ?? { key: day };
      row[field] = n(row[field]) + n(r.q);
      days.set(day, row);
    }
  };
  await add('buy_ea', `select b.reg_date as day, sum(d.buy_ea) as q from buy b join buyde d on d.branchcode = b.branchcode and d.buy_no = b.buy_no
    where b.branchcode = :branchCode and ${within('b.reg_date')} and d.goodscode = :goodscode group by b.reg_date`);
  await add('return_ea', `select r.decision_date as day, sum(d.return_ea) as q from return r join returnde d on d.branchcode = r.branchcode and d.return_no = r.return_no
    where r.branchcode = :branchCode and r.decision_flag = '1' and ${within('r.decision_date')} and d.goodscode = :goodscode group by r.decision_date`);
  for (const table of ['salede', 'tsalede']) {
    await add('sale_ea', `select t.sale_date as day, sum(t.ea) as q from ${table} t
      where t.branchcode = :branchCode and t.salediv_flag in ('1', '2') and ${within('t.sale_date')} and t.goodscode = :goodscode group by t.sale_date`);
  }
  // 원본은 납품 반품(4)도 그대로 더한다
  await add('deli_ea', `select h.complete_date as day, sum(d.deli_ea) as q from delivery h join deliveryde d on d.branchcode = h.branchcode and d.deli_no = h.deli_no
    where h.branchcode = :branchCode and h.state_flag in ('2', '4') and ${within('h.complete_date')} and d.goodscode = :goodscode group by h.complete_date`);
  for (const [field, branch, day] of [['out_ea', 'f_branchcode', 'putout_date'], ['in_ea', 't_branchcode', 'putin_date']]) {
    await add(field, `select i.${day} as day, sum(d.intra_ea) as q from intrade i join intradede d on d.intra_no = i.intra_no
      where i.${branch} = :branchCode and i.flow_flag = '4' and ${within(`i.${day}`)} and d.goodscode = :goodscode group by i.${day}`);
  }
  await add('differ_ea', `select t.deci_date as day, sum(t.differ_ea) as q from stock_decision t
    where t.branchcode = :branchCode and ${within('t.deci_date')} and t.goodscode = :goodscode group by t.deci_date`);
  return [...days.entries()].sort(([a], [b]) => (a < b ? 1 : -1)).map(([day, v]) => ({
    day: dashed(day), ...Object.fromEntries(['buy_ea', 'return_ea', 'sale_ea', 'deli_ea', 'out_ea', 'in_ea', 'differ_ea'].map((f) => [f, n(v[f])])),
  }));
}

export function goodsDetailReports(screen: ScreenId): Record<string, Report> {
  return {
    [`${screen}/info`]: define(screen, oneGoods, async (source, user, p) => info(source, user, p.goodscode)),
    [`${screen}/stockBranches`]: define(screen, z.object({}), async (source, user) => (await stockBranches(source, user)) as unknown as Row[]),
    [`${screen}/stock`]: define(screen, z.object({ goodscode: code, hideZero: z.enum(['0', '1']) }),
      async (source, user, p) => stockTable(source, user, p.goodscode, p.hideZero === '1')),
    [`${screen}/history`]: define(screen, period({ goodscode: code }), async (source, user, p) => history(source, user, p)),
  };
}
