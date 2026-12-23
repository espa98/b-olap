// 1단계 7번 묶음: 회원 (uBM191~197). 회원 테이블은 업무 DB에서만 읽는다
import { z } from 'zod';
import { AGE_BANDS, ratio, type Row, type ScreenId } from '../shared/screens.ts';
import { requireBranch, type User } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';
import { maskPhone } from './find.ts';
import { base, branchCond, code, date, define, period, type Report } from './report-kit.ts';

const SALE = '(select * from sale union all select * from tsale)';
const SALEDE = '(select * from salede union all select * from tsalede)';
const POINTS = '(select * from accumulation union all select * from taccumulation)';
const n = (v: unknown) => Number(v ?? 0);
const s = (v: unknown) => String(v ?? '').trimEnd();
const dashed = (d: unknown) => `${s(d).slice(0, 4)}-${s(d).slice(4, 6)}${s(d).length > 6 ? `-${s(d).slice(6, 8)}` : ''}`;
const check = (user: User, p: { branch: string }) => requireBranch(user, p.branch, { allowAll: true });
/** 회원 등급(membermanage.div) */
const LEVELS: Record<string, string> = { '2': '플래티넘', '1': '프라임' };
const levelName = (div: unknown) => LEVELS[s(div)] ?? '패밀리';
/** 화면의 전화번호는 회원 검색 팝업처럼 일부를 가린다(담당자 확인 전) */
const phones = (r: Row) => ({ tel: maskPhone(s(r.tel)), hp: maskPhone(s(r.hp)) });
const bound = (p: { from: string; to: string; branch: string }): Params => ({ ...base(p), branchCode: p.branch });

// ── 회원의 전표 (uBM191, 192·193의 아래 표) ──
/** 판매 전표와 적립·사용·조정 내역을 전표 단위로 합친다. `branch`가 전 지점(200)이면 거르지 않는다 */
async function slips(source: DataSource, p: { memNo: string; from: string; to: string; branch: string }): Promise<Row[]> {
  const where = branchCond(p.branch);
  const points = (uses: string, pos: string, columns: string) => `
    select branchcode, write_date as sale_date, ${pos} as pos_no, salecode, write_time as sale_time, emp_no, 0 as dc_money, ${columns}
    from ${POINTS} t where ${where}mem_no = :memNo and write_date between :fromDate and :toDate and save_or_use in (${uses})`;
  const lay = (use: string) => `case when save_or_use = '${use}' then lay else 0 end`;
  const rows = await source.query(
    `select x.branchcode, x.sale_date, x.pos_no, x.salecode, max(x.sale_time) as sale_time, max(b.nickname) as branchname,
            max(e.name) as empname, sum(x.dc_money) as dc_money, sum(x.p0) as p0, sum(x.p1) as p1, sum(x.p2) as p2, sum(x.p4) as p4, sum(x.p9) as p9
     from (
       select branchcode, sale_date, pos_no, salecode, sale_time, emp_no, coalesce(dc_money, 0) as dc_money, 0 as p0, 0 as p1, 0 as p2, 0 as p4, 0 as p9
       from ${SALE} t where ${where}cancel_flag = '0' and mem_no = :memNo and sale_date between :fromDate and :toDate
       union all ${points("'0', '1'", 'pos_no', `${lay('0')} as p0, ${lay('1')} as p1, 0 as p2, 0 as p4, 0 as p9`)}
       union all ${points("'2', '4', '9'", "case save_or_use when '2' then branchcode || '92' when '9' then branchcode || '93' else branchcode || '94' end",
         `0 as p0, 0 as p1, ${lay('2')} as p2, ${lay('4')} as p4, ${lay('9')} as p9`)}
     ) x
     join branch b on b.branchcode = x.branchcode
     left join employeemanage e on e.emp_no = x.emp_no
     group by x.branchcode, x.sale_date, x.pos_no, x.salecode
     order by sale_date, sale_time, salecode, pos_no`,
    { ...bound(p), memNo: p.memNo });
  return rows.map((r) => ({
    sale_date: dashed(r.sale_date), dc_money: n(r.dc_money),
    kind: n(r.p2) + n(r.p9) !== 0 ? '추가' : n(r.p4) !== 0 ? '조정' : '판매',
    saved: n(r.p0) + n(r.p2) + n(r.p4) + n(r.p9), used: n(r.p1),
    branchname: s(r.branchname), pos_no: s(r.pos_no), salecode: s(r.salecode),
    sale_time: s(r.sale_time).replace(/^(\d\d)(\d\d)(\d\d)$/, '$1:$2:$3'), empname: s(r.empname),
    branchcode: s(r.branchcode), day: s(r.sale_date),
  }));
}

const DIVS: Record<string, string> = { '1': '판매', '2': '반품', '3': '임시', '4': '취소' };
const lineParams = z.object({ branch: code, day: date, posNo: code, salecode: code });
/** 전표의 상품 줄. 취소 줄은 합계에서 뺀다 */
async function lines(source: DataSource, p: z.infer<typeof lineParams>): Promise<Row[]> {
  const rows = await source.query(
    `select t.goodsname, t.ea, t.price, t.dc_price, t.sale_money, t.salediv_flag, g.writer, p.name as pubname
     from ${SALEDE} t left join goods g on g.goodscode = t.goodscode left join pub p on p.pubcode = g.pubcode
     where t.branchcode = :branchCode and t.sale_date = :day and t.pos_no = :posNo and t.salecode = :salecode
     order by t.salede_index`,
    { branchCode: p.branch, day: p.day, posNo: p.posNo, salecode: p.salecode });
  return rows.map((r) => {
    const flag = s(r.salediv_flag);
    return {
      pubname: s(r.pubname), goodsname: s(r.goodsname), writer: s(r.writer), price: n(r.price), dc_price: n(r.dc_price), ea: n(r.ea),
      sale_money: n(r.sale_money), discount: n(r.price) * n(r.ea) - n(r.dc_price) * n(r.ea),
      note: flag === '1' ? '' : (DIVS[flag] ?? ''), ...(flag === '4' ? { nosum: 1 } : {}),
    };
  });
}

/** 회원 한 사람의 현재 적립금과 가입일자 */
const member = (screen: ScreenId): Report =>
  define(screen, z.object({ memNo: code }), async (source, _user, p) => {
    const rows = await source.query('select name, point, reg_date from membermanage where mem_no = :memNo', p);
    return rows.map((r) => ({ name: s(r.name), point: n(r.point), reg_date: r.reg_date ? dashed(r.reg_date) : '' }));
  });
/** uBM191 화면과 uBM195의 상세 팝업. 원본처럼 지점으로 거르지 않는다 */
const purchases = (screen: ScreenId): Record<string, Report> => ({
  [`${screen}/member`]: member(screen),
  [`${screen}/slips`]: define(screen, period({ memNo: code }), async (source, _user, p) => slips(source, { ...p, branch: '200' })),
  [`${screen}/lines`]: define(screen, lineParams, async (source, _user, p) => lines(source, p)),
});

// ── 기간 중 거래가 있는 회원 (uBM192, uBM193_1) ──
/** 구분: 0 전체, 1 플래티넘, 2 프라임, 3 일반(div 0) */
const KIND_DIV: Record<string, string> = { '1': '2', '2': '1', '3': '0' };
async function memberList(source: DataSource, p: { branch: string; from: string; to: string }, kind: string, adjust: 1 | -1): Promise<Row[]> {
  const where = branchCond(p.branch);
  const lay = (use: string) => `case when save_or_use = '${use}' then lay else 0 end`;
  const rows = await source.query(
    `select m.name, m.mem_no, m.tel, m.hp, m.point, m.div, x.dc_money, x.p0, x.p1, x.p2, x.p4, x.p9
     from (
       select mem_no, sum(dc_money) as dc_money, sum(p0) as p0, sum(p1) as p1, sum(p2) as p2, sum(p4) as p4, sum(p9) as p9
       from (
         select mem_no, coalesce(dc_money, 0) as dc_money, 0 as p0, 0 as p1, 0 as p2, 0 as p4, 0 as p9
         from ${SALE} t where ${where}sale_date between :fromDate and :toDate and cancel_flag = '0' and mem_no is not null
         union all
         select mem_no, 0 as dc_money, ${lay('0')} as p0, ${lay('1')} as p1, ${lay('2')} as p2, ${lay('4')} as p4, ${lay('9')} as p9
         from ${POINTS} a where ${where}write_date between :fromDate and :toDate
       ) u group by mem_no
     ) x join membermanage m on m.mem_no = x.mem_no
     ${kind === '0' ? '' : 'where m.div = :div'}
     order by m.name, m.mem_no`,
    { ...bound(p), div: KIND_DIV[kind] ?? '' });
  return rows.map((r) => ({
    name: s(r.name), mem_no: s(r.mem_no), level: levelName(r.div), dc_money: n(r.dc_money),
    saved: n(r.p0) + n(r.p2) + adjust * n(r.p4) + n(r.p9), used: n(r.p1), point: n(r.point), ...phones(r),
  }));
}
const slipReport = (screen: ScreenId): Report =>
  define(screen, period({ memNo: code, branch: code }), async (source, user, p) => {
    check(user, p);
    return slips(source, p);
  });

// ── 등급별 고객수·판매금액 (uBM193, 194, 196, 197) ──
interface Range {
  branch: string;
  from: string;
  to: string;
}
/** `key`(일자, 생년)별 전체 전표, 등급별 전표, 적립·사용. `pointsOfMembers`: 적립금을 회원 테이블과 연결 */
async function levelRows(source: DataSource, p: Range, key: 'date' | 'birth', pointsOfMembers: boolean): Promise<Row[]> {
  const out = new Map<string, Row>();
  const add = (k: unknown, field: string, value: number) => {
    const id = s(k);
    const row = out.get(id) ?? { key: id };
    row[field] = n(row[field]) + value;
    out.set(id, row);
  };
  const where = (alias: string) => branchCond(p.branch, `${alias}.branchcode`);
  const byKey = (dayColumn: string) => (key === 'date' ? dayColumn : 'substr(m.birth, 1, 4)');
  if (key === 'date') {
    for (const r of await source.query(
      `select t.sale_date as k, count(t.salecode) as cnt, sum(t.dc_money) as money from ${SALE} t
       where ${where('t')}t.sale_date between :fromDate and :toDate and t.cancel_flag = '0' group by t.sale_date`, bound(p))) {
      add(r.k, 'sale_count', n(r.cnt));
      add(r.k, 'money', n(r.money));
    }
  }
  for (const r of await source.query(
    `select ${byKey('t.sale_date')} as k, m.div, count(t.salecode) as cnt, sum(t.dc_money) as money
     from ${SALE} t join membermanage m on m.mem_no = t.mem_no
     where ${where('t')}t.sale_date between :fromDate and :toDate and t.cancel_flag = '0'
     group by ${byKey('t.sale_date')}, m.div`, bound(p))) {
    const level = { '2': 'plat', '1': 'prime', '0': 'general' }[s(r.div)];
    if (!level) continue;
    add(r.k, `${level}_count`, n(r.cnt));
    add(r.k, `${level}_money`, n(r.money));
  }
  const join = pointsOfMembers || key === 'birth' ? 'join membermanage m on m.mem_no = a.mem_no' : '';
  for (const r of await source.query(
    `select ${byKey('a.write_date')} as k,
            sum(case when a.save_or_use in ('0', '2', '4', '9') then a.lay else 0 end) as saved,
            sum(case when a.save_or_use = '1' then a.lay else 0 end) as used
     from ${POINTS} a ${join}
     where ${where('a')}a.write_date between :fromDate and :toDate
     group by ${byKey('a.write_date')}`, bound(p))) {
    add(r.k, 'saved', n(r.saved));
    add(r.k, 'used', n(r.used));
  }
  const fields = ['sale_count', 'money', 'plat_count', 'prime_count', 'general_count', 'plat_money', 'prime_money', 'general_money', 'saved', 'used'];
  return [...out.values()].sort((a, b) => (s(a.key) < s(b.key) ? -1 : 1)).map((r) => {
    const row: Row = { key: r.key, ...Object.fromEntries(fields.map((f) => [f, n(r[f])])) };
    row.member_count = n(row.plat_count) + n(row.prime_count) + n(row.general_count);
    row.member_money = n(row.plat_money) + n(row.prime_money) + n(row.general_money);
    return row;
  });
}
/** 일자/월 행: 회원 비율을 붙인다 */
const withShares = (rows: Row[]): Row[] =>
  rows.map((r) => ({ ...r, sale_date: dashed(r.key), count_share: ratio(n(r.member_count), n(r.sale_count)), money_share: ratio(n(r.member_money), n(r.money)) }));
/** 일자 행을 월로 더한다 */
function byMonth(rows: Row[]): Row[] {
  const out = new Map<string, Row>();
  for (const r of rows) {
    const month = s(r.key).slice(0, 6);
    const acc = out.get(month) ?? { key: month };
    for (const [k, v] of Object.entries(r)) if (typeof v === 'number') acc[k] = n(acc[k]) + v;
    out.set(month, acc);
  }
  return [...out.values()];
}

const year = z.string().regex(/^(19|20)\d{2}$/, '조회년도를 확인하세요');
const month = z.string().regex(/^(19|20)\d{2}(0[1-9]|1[0-2])$/, '조회월을 확인하세요');
const monthRange = (m: string) => ({ from: `${m}01`, to: `${m}${new Date(Date.UTC(+m.slice(0, 4), +m.slice(4), 0)).getUTCDate()}` });

const byDay = define('bm193', period({ branch: code }), async (source, user, p) => {
  check(user, p);
  return withShares(await levelRows(source, p, 'date', false));
});
const byMonthReport = define('bm194', z.object({ branch: code, year }), async (source, user, p) => {
  check(user, p);
  return withShares(byMonth(await levelRows(source, { branch: p.branch, from: `${p.year}0101`, to: `${p.year}1231` }, 'date', false)));
});
const daysOfMonth = define('bm194', z.object({ branch: code, month }), async (source, user, p) => {
  check(user, p);
  return withShares(await levelRows(source, { branch: p.branch, ...monthRange(p.month) }, 'date', false));
});

/** 연령 = 기준연도 - 출생연도 + 1. 생년을 모르거나 100세 이상은 기타 */
export function ageBand(birthYear: string, baseYear: number): number {
  const age = /^\d{4}$/.test(birthYear) ? baseYear - Number(birthYear) + 1 : 100;
  if (age < 20) return 0;
  if (age < 70) return Math.floor(age / 10) - 1;
  return age < 100 ? 6 : 7;
}
const LEVEL_FIELDS = ['plat', 'prime', 'general', 'member'].flatMap((l) => [`${l}_count`, `${l}_money`]);

const byAge = define('bm196', period({ branch: code, year }), async (source, user, p) => {
  check(user, p);
  const rows = await levelRows(source, p, 'birth', true);
  // 비율의 분모는 비회원을 포함한 기간의 전체 전표
  const [all] = await source.query(
    `select count(salecode) as cnt, sum(dc_money) as money from ${SALE} t
     where ${branchCond(p.branch)}sale_date between :fromDate and :toDate and cancel_flag = '0'`, bound(p));
  const [allCount, allMoney] = [n(all?.cnt), n(all?.money)];
  if (!rows.length && !allCount) return [];
  return AGE_BANDS.map((band, i) => {
    const mine = rows.filter((r) => ageBand(s(r.key), Number(p.year)) === i);
    const sum = (f: string) => mine.reduce((a, r) => a + n(r[f]), 0);
    return {
      band, ...Object.fromEntries([...LEVEL_FIELDS, 'saved', 'used'].map((f) => [f, sum(f)])),
      ...Object.fromEntries(LEVEL_FIELDS.map((f) => [`${f}_share`, ratio(sum(f), f.endsWith('count') ? allCount : allMoney)])),
      all_count: allCount, all_money: allMoney,
    };
  });
});

const WEEKDAYS = ['일요일', '월요일', '화요일', '수요일', '목요일', '금요일', '토요일'];
const byWeekday = define('bm197', period({ branch: code }), async (source, user, p) => {
  check(user, p);
  const rows = await levelRows(source, p, 'date', true);
  if (!rows.length) return [];
  const weekday = (d: string) => new Date(Date.UTC(+d.slice(0, 4), +d.slice(4, 6) - 1, +d.slice(6, 8))).getUTCDay();
  return WEEKDAYS.map((name, day) => {
    const mine = rows.filter((r) => weekday(s(r.key)) === day);
    const sum = (f: string) => mine.reduce((a, r) => a + n(r[f]), 0);
    return {
      weekday: name, ...Object.fromEntries(['sale_count', 'money', ...LEVEL_FIELDS, 'saved', 'used'].map((f) => [f, sum(f)])),
      ...Object.fromEntries(LEVEL_FIELDS.map((f) => [`${f}_share`, ratio(sum(f), sum(f.endsWith('count') ? 'sale_count' : 'money'))])),
    };
  });
});

// ── 회원 적립현황 (uBM195) ──
export const MEMBER_LIMIT = 5000;
/** 금액 조건: 0 현재적립금, 1 누적적립금(원본은 사용적립금으로 거른다), 2 누적판매금액, 3 기간판매금액 */
const MONEY_COLUMNS = ['point', 'used', 'total_money', 'period_money'];

const savings = define('bm195', period({ kind: z.enum(['0', '1', '2', '3']), money: z.enum(['0', '1', '2', '3']), price: z.string().regex(/^\d{1,12}$/, '금액은 숫자로 입력하세요') }),
  async (source, _user, p) => {
    const column = MONEY_COLUMNS[Number(p.money)];
    const lay = (use: string) => `case when save_or_use = '${use}' then lay else 0 end`;
    // 누적 금액은 전 기간. 원본의 금액 조건·정렬 일부는 없는 열 이름이라 뜻에 맞는 열로 바로잡았다
    const rows = await source.query(
      `select * from (
         select m.name, m.mem_no, m.div, m.tel, m.hp, m.point, t.total_money, t.period_money, t.saved, t.used
         from (
           select mem_no, sum(total_money) as total_money, sum(period_money) as period_money, sum(saved) as saved, sum(used) as used
           from (
             select mem_no, 0 as total_money, 0 as period_money, ${lay('0')} + ${lay('2')} + ${lay('4')} + ${lay('9')} as saved, ${lay('1')} as used
             from ${POINTS} a
             union all
             select mem_no, dc_money as total_money,
                    case when sale_date between :fromDate and :toDate then dc_money else 0 end as period_money, 0 as saved, 0 as used
             from ${SALE} s where cancel_flag = '0' and mem_no is not null
           ) u group by mem_no
         ) t join membermanage m on m.mem_no = t.mem_no
       ) x
       where ${column} >= :price ${p.kind === '0' ? '' : 'and div = :div'}
       order by ${column} desc, name, mem_no`,
      { ...base(p), price: Number(p.price), div: KIND_DIV[p.kind] ?? '' });
    return rows.slice(0, MEMBER_LIMIT).map((r) => ({
      name: s(r.name), mem_no: s(r.mem_no), level: levelName(r.div), point: n(r.point), period_money: n(r.period_money),
      total_money: n(r.total_money), saved: n(r.saved), used: n(r.used), ...phones(r),
    }));
  });

export const MEMBER_REPORTS: Record<string, Report> = {
  ...purchases('bm191'),
  bm192: define('bm192', period({ branch: code, kind: z.enum(['0', '1', '2', '3']) }), async (source, user, p) => {
    check(user, p);
    // 원본은 이 화면의 적립금액에서만 조정(4)분을 뺀다
    return memberList(source, p, p.kind, -1);
  }),
  'bm192/slips': slipReport('bm192'),
  bm193: byDay,
  'bm193/members': define('bm193', period({ branch: code }), async (source, user, p) => {
    check(user, p);
    return memberList(source, p, '0', 1);
  }),
  'bm193/slips': slipReport('bm193'),
  bm194: byMonthReport,
  'bm194/days': daysOfMonth,
  bm195: savings,
  ...purchases('bm195'),
  bm196: byAge,
  bm197: byWeekday,
};
