// 회원 화면(1단계 7번 묶음: uBM191~197)
import assert from 'node:assert/strict';
import { after, before, test } from 'node:test';
import { buildApp } from '../server/app.ts';
import { sampleSetup, SAMPLE_PASSWORD, ymd } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { ageBand } from '../server/reports-member.ts';
import { openWebDb } from '../server/webdb.ts';
import { totals, weekdayMemberColumns, type Row } from '../shared/screens.ts';

const today = new Date(2026, 11, 13);
const range = { from: ymd(new Date(2026, 8, 20)), to: ymd(today) };
const all = { ...range, branch: '200' };

let source: DataSource;
let app: Awaited<ReturnType<typeof buildApp>>;
let cookie = '';
let staff = '';
const webdb = openWebDb(':memory:');

before(async () => {
  source = await duckDbSource(sampleSetup(today));
  app = await buildApp(source, webdb);
  const login = async (id: string) => {
    const res = await app.inject({ method: 'POST', url: '/api/login', payload: { id, password: SAMPLE_PASSWORD } });
    return `${res.cookies[0].name}=${res.cookies[0].value}`;
  };
  cookie = await login('hq');
  staff = await login('staff');
});
after(async () => {
  await app.close();
  await source.close();
  webdb.close();
});

async function get(path: string, query: Record<string, string>, as = cookie) {
  const res = await app.inject({ method: 'GET', url: `/api/reports/${path}?${new URLSearchParams(query)}`, headers: { cookie: as } });
  return { status: res.statusCode, rows: (res.json().rows ?? []) as Row[], body: res.json() };
}
const rows = async (path: string, query: Record<string, string>) => {
  const res = await get(path, query);
  assert.equal(res.status, 200, JSON.stringify(res.body));
  assert.ok(res.rows.length, `${path} 결과 없음`);
  return res.rows;
};
const sum = (list: Row[], field: string) => list.reduce((a, r) => a + Number(r[field] ?? 0), 0);

test('회원별 전표: 판매·적립·사용이 전표 단위로 합쳐지고, 상품 줄 합이 전표 금액과 같다', async () => {
  const q = { ...range, memNo: 'M00001' };
  const slips = await rows('bm191/slips', q);
  assert.deepEqual([...new Set(slips.map((r) => r.kind))].sort(), ['조정', '추가', '판매']);
  const sale = slips.find((r) => Number(r.dc_money) > 0)!;
  const lines = await rows('bm191/lines', { branch: String(sale.branchcode), day: String(sale.day), posNo: String(sale.pos_no), salecode: String(sale.salecode) });
  assert.equal(lines.reduce((a, r) => a + Number(r.dc_price) * Number(r.ea), 0), sale.dc_money);
  const [info] = await rows('bm191/member', { memNo: 'M00001' });
  assert.match(String(info.reg_date), /^\d{4}-\d{2}-\d{2}$/);
  assert.deepEqual(await rows('bm195/slips', q), slips);
});

test('기간별 회원현황: 전표 합이 목록 행과 같고, 전화번호는 모두 보이고, 구분으로 거른다', async () => {
  const list = await rows('bm192', { ...all, kind: '0' });
  assert.ok(list.length >= 3);
  for (const r of list) assert.match(String(r.hp), /^010-0000-\d{4}$/);
  const first = list[0];
  const slips = await rows('bm192/slips', { ...all, memNo: String(first.mem_no) });
  assert.equal(sum(slips, 'dc_money'), first.dc_money);
  assert.equal(sum(slips, 'used'), first.used);
  const gold = await rows('bm192', { ...all, kind: '1' });
  assert.ok(gold.every((r) => r.level === '플래티넘'));
  // uBM192와 uBM193 팝업 모두 조정분을 더한다
  const popup = await rows('bm193/members', all);
  assert.equal(sum(popup, 'saved'), sum(list, 'saved'));
  assert.equal(slips.reduce((a, r) => a + Number(r.saved), 0), first.saved);
  assert.equal(sum(popup, 'dc_money'), sum(list, 'dc_money'));
});

test('일별·월별·연령별·요일별 회원현황의 합이 서로 같다', async () => {
  const [days, months, ages, weekdays] = await Promise.all([
    rows('bm193', all), rows('bm194', { branch: '200', year: '2026' }), rows('bm196', { ...all, year: '2026' }), rows('bm197', all),
  ]);
  const members = await rows('bm193/members', all);
  assert.equal(sum(days, 'member_money'), sum(members, 'dc_money'));
  for (const f of ['member_count', 'member_money', 'plat_count', 'prime_money']) {
    assert.equal(sum(ages, f), sum(days, f), f);
    assert.equal(sum(weekdays, f), sum(days, f), f);
  }
  const year = await rows('bm193', { ...all, from: '20260101', to: '20261231' });
  for (const f of ['sale_count', 'money', 'member_count', 'saved', 'used']) assert.equal(sum(months, f), sum(year, f), f);
  const month = await rows('bm194/days', { branch: '200', month: '202611' });
  assert.equal(sum(month, 'money'), months.find((m) => m.sale_date === '2026-11')!.money);
  assert.equal(ages.length, 8);
  assert.ok(Math.abs(sum(ages, 'member_count_share') - (sum(ages, 'member_count') / Number(ages[0].all_count)) * 100) < 1e-6);
  const total = totals(weekdayMemberColumns, weekdays);
  assert.ok(Math.abs(Number(total.member_count_share) - (Number(total.member_count) / Number(total.sale_count)) * 100) < 1e-6);
  assert.deepEqual([ageBand('2010', 2026), ageBand('2000', 2026), ageBand('1960', 2026), ageBand('1950', 2026), ageBand('', 2026)], [0, 1, 5, 6, 7]);
});

test('적립현황: 금액 조건과 정렬, 누적과 기간 금액, 권한', async () => {
  const q = { ...range, kind: '0', price: '0' };
  for (const [money, field] of [['0', 'point'], ['1', 'saved'], ['2', 'total_money'], ['3', 'period_money']]) {
    const list = await rows('bm195', { ...q, money });
    const values = list.map((r) => Number(r[field]));
    assert.deepEqual(values, [...values].sort((a, b) => b - a), field);
  }
  const list = await rows('bm195', { ...q, money: '0' });
  assert.ok(list.every((r) => Number(r.total_money) >= Number(r.period_money)));
  const high = await rows('bm195', { ...q, money: '0', price: '1000' });
  assert.ok(high.length < list.length && high.every((r) => Number(r.point) >= 1000));
  assert.equal((await get('bm195', { ...q, money: '0', price: '1 or 1=1' })).status, 400);
  for (const path of ['bm191/slips', 'bm195/slips']) assert.equal((await get(path, { ...range, memNo: 'M00001' }, staff)).status, 403);
});
