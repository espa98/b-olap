// 재고추이 (2단계 8번 묶음: uBM971 상품별, 972 매입처별, 973 일자별, 974 월별). 업무 DB에서 읽는다.
// 현재고 = 전재고 + 매입 − 반품 − 매출 + 대체입고 − 대체출고 − 증정 + 재고조정. 전재고는 2018-01-01부터 조회 시작 전날까지(원본).
// 원본은 전재고에서만 점간이동의 입고를 빼고 출고를 더해 앞 기간의 현재고와 어긋났다. 기간 열과 같은 부호로 계산한다
import { z } from 'zod';
import type { Row } from '../shared/screens.ts';
import type { Params } from './db/source.ts';
import { base, code, define, period, text, type Report } from './report-kit.ts';
import { goodsFilter } from './reports-category.ts';
import { check, PUBNAME, s } from './reports-purchase.ts';

export const FLOW_START = '20180101';
/** 상품별 화면에 보내는 최대 상품 수(원본에는 없음) */
export const FLOW_LIMIT = 5000;

/** 입출 항목과, 재고에 더하는 부호 */
const ITEMS = { buy: 1, ret: -1, sale: -1, in: 1, out: -1, gift: -1, differ: 1 } as const;
type Item = keyof typeof ITEMS;

const range = (column: string) => `${column} between :startDate and :toDate`;
/** 합치는 줄의 금액 타입을 맞춘다. 맞추지 않으면 저장소(DuckDB)에서 소수가 잘린다 */
const money = (expression: string) => `cast(${expression} as decimal(18, 4)) as money`;

/** 지점의 입출 줄: goodscode, bizcode, day, item, ea, money. 매출의 특판 반입(상태 4)은 뺀다 */
const MOVES = [
  `select d.goodscode, b.bizcode, b.reg_date as day, 'buy' as item, d.buy_ea as ea, ${money('d.buy_money')}
   from buy b join buyde d on d.branchcode = b.branchcode and d.buy_no = b.buy_no
   where b.branchcode = :branchCode and ${range('b.reg_date')}`,
  `select d.goodscode, r.bizcode, r.decision_date as day, 'ret' as item, d.return_ea as ea, ${money('d.return_price')}
   from return r join returnde d on d.branchcode = r.branchcode and d.return_no = r.return_no
   where r.branchcode = :branchCode and r.decision_flag = '1' and ${range('r.decision_date')}`,
  ...['salede', 'tsalede'].map((table) => `
   select t.goodscode, t.bizcode, t.sale_date as day, 'sale' as item, t.ea, ${money('trunc(t.ea * t.price * t.buy_rate * 0.01)')}
   from ${table} t where t.branchcode = :branchCode and t.salediv_flag in ('1', '2') and ${range('t.sale_date')}`),
  `select d.goodscode, d.bizcode, h.complete_date as day, 'sale' as item,
          case when h.state_flag = '4' then -d.deli_ea else d.deli_ea end as ea,
          ${money("case when h.state_flag = '4' then -1 else 1 end * trunc(d.deli_ea * d.price * d.buyrate * 0.01)")}
   from delivery h join deliveryde d on d.branchcode = h.branchcode and d.deli_no = h.deli_no
   where h.branchcode = :branchCode and h.state_flag in ('2', '4') and ${range('h.complete_date')}`,
  ...[['in', 't_branchcode', 'putin_date'], ['out', 'f_branchcode', 'putout_date']].map(([item, branch, day]) => `
   select d.goodscode, d.bizcode, i.${day} as day, '${item}' as item, d.intra_ea as ea, ${money('d.buy_money')}
   from intrade i join intradede d on d.intra_no = i.intra_no
   where i.${branch} = :branchCode and i.flow_flag = '4' and ${range(`i.${day}`)}`),
  `select goodscode, bizcode, substr(gift_no, 1, 8) as day, 'gift' as item, ea, ${money('gift_money')}
   from gift where branchcode = :branchCode and ${range('substr(gift_no, 1, 8)')}`,
  `select goodscode, bizcode, deci_date as day, 'differ' as item, differ_ea as ea, ${money('differ_ea * price * buy_rate * 0.01')}
   from stock_decision where branchcode = :branchCode and ${range('deci_date')}`,
].join('\n   union all\n   ');

/** 전재고(시작일 전의 누계)와 기간 안의 항목별 합 */
const SUMS = [
  ...['ea', 'money'].map((v) => `sum(case when m.day < :fromDate then
    case when m.item in (${Object.entries(ITEMS).filter(([, sign]) => sign > 0).map(([k]) => `'${k}'`).join(', ')}) then m.${v} else -m.${v} end
    else 0 end) as prior_${v}`),
  ...Object.keys(ITEMS).flatMap((item) => ['ea', 'money'].map(
    (v) => `sum(case when m.day >= :fromDate and m.item = '${item}' then m.${v} else 0 end) as ${item}_${v}`)),
].join(', ');
const FIELDS = ['prior', ...Object.keys(ITEMS)];
const SUM_COLUMNS = FIELDS.flatMap((f) => [`x.${f}_ea`, `x.${f}_money`]).join(', ');

const n = (v: unknown) => Number(v ?? 0);

/** 분할 조회는 같은 키의 줄이 저장소와 당일에서 한 번씩 온다. 수량·금액(`_ea`, `_money`)을 더해 한 줄로 */
function mergeBy(rows: Row[], key: string): Row[] {
  const out = new Map<string, Row>();
  for (const r of rows) {
    const k = s(r[key]);
    const seen = out.get(k);
    if (!seen) out.set(k, { ...r });
    else for (const f of Object.keys(r)) if (/_(ea|money)$/.test(f)) seen[f] = n(seen[f]) + n(r[f]);
  }
  return [...out.values()];
}
/** 저장소(DuckDB)의 정렬과 같게: 글자 코드 순, 빈 값은 뒤 */
const orderBy = (...keys: string[]) => (a: Row, b: Row) => {
  for (const k of keys) {
    const [x, y] = [a[k], b[k]];
    if (x === y) continue;
    if (x === null || y === null) return x === null ? 1 : -1;
    return x < y ? -1 : 1;
  }
  return 0;
};
const change = (r: Row, v: 'ea' | 'money') => (Object.entries(ITEMS) as [Item, number][]).reduce((a, [k, sign]) => a + sign * n(r[`${k}_${v}`]), 0);
/** 현재고 = 전재고 + 기간의 입출 */
const withStock = (r: Row): Row => ({ ...r, stock_ea: n(r.prior_ea) + change(r, 'ea'), stock_money: n(r.prior_money) + change(r, 'money') });

const bizShape = { branch: code, kind: code, bizName: text, bizCode: code.optional() };
/** 매입처 조건(uBM972~974): 매입처 유형과 이름·코드. 정해지지 않은 매입처('00000')는 뺀다 */
function bizScope(p: { kind: string; bizName: string; bizCode?: string }) {
  const cond = [
    "z.bizcode <> '00000'",
    p.kind !== '0' && 'z.biz_kind = :kind',
    p.bizCode ? 'z.bizcode = :bizCode' : p.bizName.trim() && "z.name like '%' || :bizName || '%'",
  ].filter(Boolean).join(' and ');
  return { cond, params: { kind: p.kind, bizCode: p.bizCode ?? '', bizName: p.bizName } };
}
const flowParams = (p: { branch: string; from: string; to: string }): Params => ({
  ...base(p), branchCode: p.branch, startDate: p.from < FLOW_START ? p.from : FLOW_START,
});

/**
 * 일자·월별(uBM973, 974): 전재고 한 줄 뒤에 기간의 일자(월)마다 한 줄, 현재고는 앞 줄에서 이어 더한다.
 * `key`는 일자를 묶는 식
 */
function byTime(screen: 'bm973' | 'bm974', key: string) {
  return define(screen, period(bizShape), async (source, user, p) => {
    check(user, p);
    const scope = bizScope(p);
    const found = await source.query(
      `select x.k, ${SUM_COLUMNS} from (
         select case when m.day < :fromDate then '0' else ${key} end as k, ${SUMS}
         from (${MOVES}) m join biz z on z.bizcode = m.bizcode
         where ${scope.cond}
         group by case when m.day < :fromDate then '0' else ${key} end
       ) x order by x.k`,
      { ...flowParams(p), ...scope.params },
    );
    const rows = mergeBy(found, 'k').sort(orderBy('k'));
    const prior = rows.find((r) => s(r.k) === '0');
    let ea = n(prior?.prior_ea);
    let money = n(prior?.prior_money);
    const out: Row[] = [{ k: '0', stock_ea: ea, stock_money: money }];
    for (const r of rows.filter((x) => s(x.k) !== '0')) {
      ea += change(r, 'ea');
      money += change(r, 'money');
      const { prior_ea, prior_money, ...items } = r;
      out.push({ ...items, k: s(r.k), stock_ea: ea, stock_money: money });
    }
    return out;
  });
}

export const STOCKFLOW_REPORTS: Record<string, Report> = {
  // ── uBM971 상품별 재고추이 ──
  'bm971': define('bm971', period({ branch: code, kind: code, goods: text }), async (source, user, p) => {
    check(user, p);
    const filter = goodsFilter(p.goods);
    const where = `${filter.cond} 1 = 1 ${p.kind === '0' ? '' : 'and g.book_or_not = :kind'}`;
    const params = { ...flowParams(p), ...filter.params, kind: p.kind };
    const sql = `select * from (
         select x.goodscode, g.name as goodsname, ${PUBNAME} as pubname, g.writer, g.price, ${SUM_COLUMNS},
                row_number() over (order by g.name, ${PUBNAME}, g.writer, g.price, x.goodscode) as seq, count(*) over () as all_rows
         from (select m.goodscode, ${SUMS} from (${MOVES}) m group by m.goodscode) x
         join goods g on g.goodscode = x.goodscode left join pub p on p.pubcode = g.pubcode
         where ${where}
       ) t where seq <= ${FLOW_LIMIT} order by seq`;
    const [first, recent = []] = source.parts ? await source.parts(sql, params) : [await source.query(sql, params)];
    const rows = [...first, ...recent];
    const merged = mergeBy(rows, 'goodscode').sort(orderBy('goodsname', 'pubname', 'writer', 'price', 'goodscode'));
    let total = merged.length;
    // 저장소(DuckDB)는 잘라 낸 조회의 count(*) over ()가 상한(5,000)으로 나와 따로 센다
    if (source.parts && (first.length >= FLOW_LIMIT || recent.length >= FLOW_LIMIT)) {
      const moved = `select count(*) as n from (select distinct m.goodscode from (${MOVES}) m) x
        join goods g on g.goodscode = x.goodscode left join pub p on p.pubcode = g.pubcode
        where ${where}`;
      const [stored, today] = await source.parts(moved, params);
      total = n(stored.length && stored[0].n);
      if (today) {
        // 당일에만 움직인 상품을 더한다. 겹치는 상품 확인은 저장소에서만(Oracle의 in 목록 1,000개 제한을 피한다)
        const codes: Params = Object.fromEntries(recent.map((r, i) => [`c${i}`, String(r.goodscode)]));
        const [both] = recent.length
          ? await source.query(`${moved} and x.goodscode in (${Object.keys(codes).map((k) => `:${k}`).join(', ')})`,
              { ...params, ...codes, toDate: source.storedUntil! })
          : [{ n: 0 }];
        total += n(today[0].n) - n(both.n);
      }
    }
    return merged.slice(0, FLOW_LIMIT).map((r, i) => withStock({ ...r, goodscode: s(r.goodscode), seq: i + 1, all_rows: total }));
  }),
  // ── uBM972 매입처별 재고추이 ──
  'bm972': define('bm972', period(bizShape), async (source, user, p) => {
    check(user, p);
    const scope = bizScope(p);
    const rows = await source.query(
      `select x.bizcode, coalesce(nullif(z.name, ''), x.bizcode) as bizname, ${SUM_COLUMNS}
       from (select m.bizcode, ${SUMS} from (${MOVES}) m group by m.bizcode) x
       join biz z on z.bizcode = x.bizcode
       where ${scope.cond}
       order by bizname, x.bizcode`,
      { ...flowParams(p), ...scope.params },
    );
    return mergeBy(rows, 'bizcode').sort(orderBy('bizname', 'bizcode')).map((r) => withStock({ ...r, bizcode: s(r.bizcode) }));
  }),
  'bm973': byTime('bm973', 'm.day'),
  'bm974': byTime('bm974', 'substr(m.day, 1, 6)'),
};
