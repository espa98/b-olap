// 1단계 3번 묶음: 지점이 열이 되는 화면(uBM551, 571, 573, 560, 561)과 일자가 열인 화면(uBM660)
import { z } from 'zod';
import { ALL_BRANCHES, type Row, type ScreenId } from '../shared/screens.ts';
import { requireBranch, type User } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';
import { base, branchCond, code, define, period, text, type Report } from './report-kit.ts';
import { exchange, f, HEAD, ITEMS_572, mileage, settlementSql, type Item } from './reports-pos.ts';

const SALE = '(select * from sale union all select * from tsale)';
const SALEDE = '(select * from salede union all select * from tsalede)';
const n = (v: unknown) => Number(v ?? 0);

const span = period({ group: code.optional() });

/**
 * 이 사용자가 볼 수 있고, 고른 지점 분류(branch_branch)에 속하며, 기간에 전표가 있는 지점.
 * 분류 값 k는 지점코드가 k+1로 시작하는 지점(원본), 0이면 전체. 전 지점 권한이 아니면 분류를 보지 않는다.
 */
async function soldBranches(source: DataSource, user: User, p: { from: string; to: string; group?: string }) {
  const everything = user.branches.some((b) => b.code === ALL_BRANCHES);
  const rows = await source.query(
    `select b.branchcode, b.nickname, b.name from branch b
     where exists (select 1 from ${SALE} s where s.branchcode = b.branchcode and s.cancel_flag = '0'
                   and s.sale_date between :fromDate and :toDate)
     order by b.branchcode`,
    base(p),
  );
  const prefix = everything && p.group && p.group !== '0' ? String(Number(p.group) + 1) : '';
  return rows
    .map((r) => ({ code: String(r.branchcode), name: String(r.nickname || r.name) }))
    .filter((b) => (everything || user.branches.some((x) => x.code === b.code)) && b.code.startsWith(prefix));
}

/** 지점 목록을 바인드 변수로 거르는 조건 */
function inBranches(codes: string[], column = 'branchcode') {
  const params: Params = Object.fromEntries(codes.map((c, i) => [`br${i}`, c]));
  return { cond: `${column} in (${codes.map((_, i) => `:br${i}`).join(', ')})`, params };
}

const branchList = (screen: ScreenId): Report =>
  define(screen, span, async (source, user, p) => (await soldBranches(source, user, p)) as unknown as Row[]);

export const groupList = (screen: ScreenId): Report =>
  define(screen, z.object({}), async (source, user) =>
    user.branches.some((b) => b.code === ALL_BRANCHES) ? source.query('select kind, kindname from branch_branch order by kind') : []);

// ── 매장별 정산 (uBM551, 571, 573): 행이 항목, 열이 지점 ──
const ITEMS_551: Item[] = [
  ...HEAD, ...exchange(''), ...mileage,
  ['기프트', 'coupon1_count', f('coupon1_net')],
  // 원본은 '간편결제' 행에 모바일상품권을 넣었다. 간편결제 금액을 넣고 모바일은 따로 둔다(담당자 답변 2차 11번)
  ['모바일', 'coupon2_count', f('coupon2_net')],
  ['간편결제', 'easypay_count', f('easypay_net')],
  ['외상금액', 'credit_count', f('credit_money')],
];
const ITEMS_571: Item[] = ITEMS_572.map(([label, count, amount]) =>
  [label === '매출금액' ? '정가금액' : label === '실매출액' ? '매출금액' : label, count, amount]);

export function pivotByColumn(rows: Row[], keys: string[], items: Item[]): Row[] {
  return items.map(([label, countField, amount]) => {
    const out: Row = { item: label, ct: amount ? 0 : null, mt: amount ? 0 : null };
    for (const k of keys) {
      const mine = rows.filter((r) => String(r.branchcode) === k);
      const count = amount && countField ? mine.reduce((a, r) => a + n(r[countField]), 0) : amount ? 0 : null;
      const money = amount ? mine.reduce((a, r) => a + amount(r), 0) : null;
      out[`c${k}`] = count;
      out[`m${k}`] = money;
      if (amount) {
        out.ct = n(out.ct) + n(count);
        out.mt = n(out.mt) + n(money);
      }
    }
    return out;
  });
}

async function settlement(source: DataSource, branches: { code: string }[], p: { from: string; to: string }) {
  const { cond, params } = inBranches(branches.map((b) => b.code));
  return source.query(settlementSql('branchcode', `${cond} and `, true), { ...base(p), ...params });
}

/** 상품 명세의 부가세: 과세(vat_flag 'D') 줄마다 판매금액 - round(판매금액 / 1.1) */
const VAT = 's.sale_money - round(s.sale_money * 10 / 11)';

// ── 매장별 정산 2 (uBM573): 지점마다 도서 / 도서외 ──
export function pivotBooks(goods: Row[], payments: Row[], codes: string[]): Row[] {
  const amounts: [string, (r: Row) => number][] = [
    ['정가금액', (r) => n(r.list)],
    ['할인금액', (r) => n(r.list) - n(r.paid)],
    ['매출금액', (r) => n(r.paid)],
  ];
  const blank = (label: string): Row => ({ item: label, tb: 0, tn: 0 });
  const split = (label: string, value: (r: Row) => number): Row => {
    const out = blank(label);
    for (const k of codes) {
      for (const [suffix, total, book] of [['b', 'tb', true], ['n', 'tn', false]] as const) {
        const v = goods.filter((r) => String(r.branchcode) === k && (String(r.book_or_not).trim() === '1') === book)
          .reduce((a, r) => a + value(r), 0);
        out[`${suffix}${k}`] = v;
        out[total] = n(out[total]) + v;
      }
    }
    return out;
  };
  // 결제수단은 상품 구분이 없어 지점의 '도서' 칸에 한 값으로 둔다(원본은 두 칸을 합쳐 보인다)
  const paid = pivotByColumn(payments, codes, ITEMS_571.slice(3)).map((row) => {
    const out: Row = { item: row.item, tb: row.mt, tn: null };
    for (const k of codes) {
      out[`b${k}`] = row[`m${k}`];
      out[`n${k}`] = null;
    }
    return out;
  });
  return [...amounts.map(([label, value]) => split(label, value)), ...paid, split('부가세액', (r) => n(r.vat))];
}

// ── 지점별/시간대별 (uBM560) ──
const HOURS = ['10:00 이전', '10:00 ~ 11:00', '11:00 ~ 12:00', '12:00 ~ 13:00', '13:00 ~ 14:00', '14:00 ~ 15:00', '15:00 ~ 16:00',
  '16:00 ~ 17:00', '17:00 ~ 18:00', '18:00 ~ 19:00', '19:00 ~ 20:00', '20:00 ~ 21:00', '21:00 ~ 22:00', '22:00 이후'];
const hourSlot = (hour: number) => (hour <= 9 ? 0 : hour >= 22 ? 13 : hour - 9);
/** 1=일요일 … 7=토요일 (Oracle to_char 'D', 원본 요일 목록 순서) */
const weekday = (ymd: string) => new Date(Date.UTC(+ymd.slice(0, 4), +ymd.slice(4, 6) - 1, +ymd.slice(6, 8))).getUTCDay() + 1;
const MEASURES = ['cnt', 'ea', 'list', 'paid'] as const;
const share = (v: number, total: number) => (v === 0 || total === 0 ? 0 : (v / total) * 100);

export function pivotByHour(rows: Row[], codes: string[]): Row[] {
  const sumOf = (list: Row[], m: string) => list.reduce((a, r) => a + n(r[m]), 0);
  return HOURS.map((hour, slot) => {
    const out: Row = { hour };
    for (const k of codes) {
      const branch = rows.filter((r) => String(r.branchcode) === k);
      const mine = branch.filter((r) => hourSlot(Number(r.hh)) === slot);
      for (const m of MEASURES) {
        out[`${m}${k}`] = sumOf(mine, m);
        out[`${m}p${k}`] = share(sumOf(mine, m), sumOf(branch, m));
      }
      const count = sumOf(mine, 'cnt');
      out[`per${k}`] = count && sumOf(mine, 'paid') ? Math.round(sumOf(mine, 'paid') / count) : 0;
    }
    return out;
  });
}

// ── 분류별/지점별 (uBM561) ──
const KIND_TEXT: Record<string, string> = { '1': '도서', '2': '음반', '3': '문구', '4': '잡화' };

export function pivotByCategory(rows: Row[], codes: string[]): Row[] {
  const out = new Map<string, Row>();
  for (const r of rows) {
    const k = String(r.branchcode);
    if (!codes.includes(k)) continue;
    const key = `${r.book_or_not ?? ''}|${r.oncate1_code ?? ''}`;
    let row = out.get(key);
    if (!row) {
      row = {
        kindtext: KIND_TEXT[String(r.book_or_not).trim()] ?? '기타',
        catename: String(r.oncate1_name ?? '').trim() || '분류미지정',
        total: 0,
        ...Object.fromEntries(codes.map((c) => [`m${c}`, 0])),
      };
      out.set(key, row);
    }
    row[`m${k}`] = n(row[`m${k}`]) + n(r.sale_money);
    row.total = n(row.total) + n(r.sale_money);
  }
  const list = [...out.entries()].sort(([a], [b]) => (a < b ? -1 : 1)).map(([, v]) => v);
  const totals = Object.fromEntries(['total', ...codes.map((c) => `m${c}`)].map((col) => [col, list.reduce((a, r) => a + n(r[col]), 0)]));
  return list.map((r) => ({
    ...r,
    totalp: share(n(r.total), totals.total),
    ...Object.fromEntries(codes.map((c) => [`p${c}`, share(n(r[`m${c}`]), totals[`m${c}`])])),
  }));
}

// ── 상품별/일자별 (uBM660) ──
const DAYS = Array.from({ length: 31 }, (_, i) => String(i + 1).padStart(2, '0'));

export const BRANCH_REPORTS: Record<string, Report> = {
  bm551: define('bm551', period({}), async (source, user, p) => {
    const branches = await soldBranches(source, user, p);
    if (!branches.length) return [];
    return pivotByColumn(await settlement(source, branches, p), branches.map((b) => b.code), ITEMS_551);
  }),
  'bm551/branches': branchList('bm551'),

  bm571: define('bm571', span, async (source, user, p) => {
    const branches = await soldBranches(source, user, p);
    if (!branches.length) return [];
    const codes = branches.map((b) => b.code);
    const { cond, params } = inBranches(codes, 's.branchcode');
    const vat = await source.query(
      `select s.branchcode, sum(${VAT}) as vat
       from ${SALEDE} s join goods g on g.goodscode = s.goodscode
       where ${cond} and s.salediv_flag in ('1', '2') and s.vat_flag = 'D' and s.sale_date between :fromDate and :toDate
       group by s.branchcode`,
      { ...base(p), ...params },
    );
    const rows = pivotByColumn(await settlement(source, branches, p), codes, ITEMS_571);
    const tax = pivotByColumn(vat, codes, [['부가세액', null, f('vat')]])[0];
    for (const k of ['ct', ...codes.map((c) => `c${c}`)]) tax[k] = null;
    return [...rows, tax];
  }),
  'bm571/branches': branchList('bm571'),
  'bm571/groups': groupList('bm571'),

  bm573: define('bm573', span, async (source, user, p) => {
    const branches = await soldBranches(source, user, p);
    if (!branches.length) return [];
    const codes = branches.map((b) => b.code);
    const { cond, params } = inBranches(codes, 's.branchcode');
    const goods = await source.query(
      `select s.branchcode, g.book_or_not, sum(s.price * s.ea) as list, sum(s.dc_price * s.ea) as paid,
              sum(case when s.vat_flag = 'D' then ${VAT} else 0 end) as vat
       from ${SALEDE} s join goods g on g.goodscode = s.goodscode
       where ${cond} and s.salediv_flag in ('1', '2') and g.book_or_not in ('1', '2', '3', '4', '5')
         and s.sale_date between :fromDate and :toDate
       group by s.branchcode, g.book_or_not`,
      { ...base(p), ...params },
    );
    return pivotBooks(goods, await settlement(source, branches, p), codes);
  }),
  'bm573/branches': branchList('bm573'),
  'bm573/groups': groupList('bm573'),

  bm560: define('bm560', period({ group: code.optional(), kind: code, weekday: z.enum(['0', '1', '2', '3', '4', '5', '6', '7']) }), async (source, user, p) => {
    const branches = await soldBranches(source, user, p);
    if (!branches.length) return [];
    const codes = branches.map((b) => b.code);
    const { cond, params } = inBranches(codes, 's.branchcode');
    // 원본은 (전표마다 1)을 더해 고객수를 센다. 일자별로 묶어 받은 뒤 요일을 거른다
    const lines = ['', 't']
      .map((t) => `select s.branchcode, s.sale_date, s.sale_time, s.pos_no, s.salecode, sd.ea, sd.price, sd.dc_price, sd.goodscode
                   from ${t}sale s join ${t}salede sd on s.branchcode = sd.branchcode and s.pos_no = sd.pos_no and s.salecode = sd.salecode
                   where ${cond} and s.cancel_flag = '0' and sd.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate`)
      .join(' union all ');
    const rows = await source.query(
      `select branchcode, sale_date, substr(sale_time, 1, 2) as hh, count(*) as cnt, sum(ea) as ea, sum(list) as list, sum(paid) as paid
       from (select l.branchcode, l.sale_date, l.sale_time, l.pos_no, l.salecode, sum(l.ea) as ea,
                    sum(l.ea * l.price) as list, sum(l.ea * l.dc_price) as paid
             from (${lines}) l left join goods g on g.goodscode = l.goodscode
             ${p.kind === '0' ? '' : 'where g.book_or_not = :kind'}
             group by l.branchcode, l.sale_date, l.sale_time, l.pos_no, l.salecode) t
       group by branchcode, sale_date, substr(sale_time, 1, 2)`,
      { ...base(p), ...params, kind: p.kind },
    );
    const chosen = p.weekday === '0' ? rows : rows.filter((r) => weekday(String(r.sale_date)) === Number(p.weekday));
    return chosen.length ? pivotByHour(chosen, codes) : [];
  }),
  'bm560/branches': branchList('bm560'),
  'bm560/groups': groupList('bm560'),

  bm561: define('bm561', period({ group: code.optional(), kind: code }), async (source, user, p) => {
    const branches = await soldBranches(source, user, p);
    if (!branches.length) return [];
    const codes = branches.map((b) => b.code);
    const { cond, params } = inBranches(codes, 's.branchcode');
    const rows = await source.query(
      `select t.branchcode, t.book_or_not, t.oncate1_code, c.oncate1_name, t.sale_money
       from (select s.branchcode, g.book_or_not, g.oncate1_code, sum(s.sale_money) as sale_money
             from ${SALEDE} s join goods g on g.goodscode = s.goodscode
             where ${cond} and s.salediv_flag in ('1', '2') and s.sale_date between :fromDate and :toDate
               ${p.kind === '0' ? '' : 'and g.book_or_not = :kind'}
             group by s.branchcode, g.book_or_not, g.oncate1_code) t
       left join onlinecategory1 c on c.oncate_kind = t.book_or_not and c.oncate1_code = t.oncate1_code`,
      { ...base(p), ...params, kind: p.kind },
    );
    return pivotByCategory(rows, codes);
  }),
  'bm561/branches': branchList('bm561'),
  'bm561/groups': groupList('bm561'),

  bm660: define('bm660', period({ branch: code, kind: code, bizName: text }), async (source, user, p) => {
    requireBranch(user, p.branch, { allowAll: true });
    const days = DAYS.map((d) => `sum(case when substr(s.sale_date, 7, 2) = '${d}' then s.ea else 0 end) as d${d}`).join(', ');
    return source.query(
      `select b.name as bizname, p.name as pubname, g.barcode, g.name as goodsname, s.dc_price, s.buy_rate, sum(s.ea) as total, ${days}
       from ${SALEDE} s
       join goods g on g.goodscode = s.goodscode join pub p on p.pubcode = g.pubcode join biz b on b.bizcode = s.bizcode
       where s.salediv_flag in ('1', '2') and ${branchCond(p.branch, 's.branchcode')}s.sale_date between :fromDate and :toDate
         and b.name like '%' || :bizName || '%' ${p.kind === '0' ? '' : 'and g.book_or_not = :kind'} and g.book_or_not <> '1'
       group by b.name, p.name, g.barcode, g.name, s.dc_price, s.buy_rate
       order by bizname, pubname, goodsname, s.dc_price, s.buy_rate`,
      { ...base(p), branchCode: p.branch, kind: p.kind, bizName: p.bizName },
    );
  }),
  /** 그 달에 판매가 있는 마지막 날(열 개수) */
  'bm660/days': define('bm660', period({}), async (source, _user, p) =>
    source.query(`select max(substr(sale_date, 7, 2)) as last_day from ${SALEDE} t where sale_date between :fromDate and :toDate`, base(p))),
};
