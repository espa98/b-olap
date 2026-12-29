// Home 요약 화면: 기간 계산과 지점별 집계
import assert from 'node:assert/strict';
import { after, before, test } from 'node:test';
import { buildApp } from '../server/app.ts';
import { sampleSetup, SAMPLE_PASSWORD, ymd } from '../server/db/sample.ts';
import { duckDbSource, type DataSource } from '../server/db/source.ts';
import { openWebDb } from '../server/webdb.ts';
import { HOME_GROUPS, homeRange } from '../shared/home.ts';
import type { Row } from '../shared/screens.ts';

const today = new Date(2026, 11, 13);
const unit = 'quarter';
const { from, to } = homeRange(unit, ymd(today));

let source: DataSource;
let app: Awaited<ReturnType<typeof buildApp>>;
let cookie = '';
const webdb = openWebDb(':memory:');

before(async () => {
  source = await duckDbSource(sampleSetup(today));
  app = await buildApp(source, webdb);
  const res = await app.inject({ method: 'POST', url: '/api/login', payload: { id: 'hq', password: SAMPLE_PASSWORD } });
  cookie = `${res.cookies[0].name}=${res.cookies[0].value}`;
});
after(async () => {
  await app.close();
  await source.close();
  webdb.close();
});

const home = async (query: Record<string, string> = { unit, date: ymd(today) }, as = cookie) => {
  const res = await app.inject({ method: 'GET', url: `/api/home?${new URLSearchParams(query)}`, headers: { cookie: as } });
  return { status: res.statusCode, body: res.json() as { from: string; to: string; rows: Row[]; total: Row } };
};
/** 원천에서 직접 센 지점 하나의 값 */
const one = async (sql: string, branchCode: string) => Number((await source.query(sql, { branchCode, from, to }))[0]?.v ?? 0);
const sum = (list: Row[], field: string) => list.reduce((a, r) => a + Number(r[field]), 0);

test('기준일이 속한 일·주(월요일부터)·월·분기의 첫날부터 기준일까지', () => {
  // 2026-12-29는 화요일
  assert.deepEqual(homeRange('day', '20261229'), { from: '20261229', to: '20261229' });
  assert.deepEqual(homeRange('week', '20261229'), { from: '20261228', to: '20261229' });
  assert.deepEqual(homeRange('week', '20261227'), { from: '20261221', to: '20261227' });
  assert.deepEqual(homeRange('month', '20261229'), { from: '20261201', to: '20261229' });
  assert.deepEqual(homeRange('quarter', '20261229'), { from: '20261001', to: '20261229' });
  assert.deepEqual(homeRange('quarter', '20260331'), { from: '20260101', to: '20260331' });
});

test('지점별 매입금액·반품확정금액·지불금액과 합계', async () => {
  const { status, body } = await home();
  assert.equal(status, 200, JSON.stringify(body));
  assert.deepEqual([body.from, body.to], [from, to]);
  assert.equal(body.rows.length, 12);
  const amount = 'commit_tmoney + sellout_tmoney + cashbuy_tmoney';
  for (const r of body.rows) {
    const code = String(r.branchcode);
    assert.equal(r.buy, await one(`select sum(${amount}) as v from buy where branchcode = :branchCode and reg_date between :from and :to`, code));
    assert.equal(r.ret, await one(`select sum(${amount}) as v from return where branchcode = :branchCode and decision_flag = '1' and decision_date between :from and :to`, code));
    assert.equal(r.paid, await one(`select sum(co_ca_decisionmoney + co_dr_decisionmoney + co_on_decisionmoney + ca_ca_decisionmoney + ca_dr_decisionmoney + ca_on_decisionmoney) as v
      from pay where branchcode = :branchCode and pay_date between :from and :to`, code));
  }
  for (const f of ['buy', 'ret', 'paid']) {
    assert.ok(Number(body.total[f]) > 0, f);
    assert.equal(body.total[f], sum(body.rows, f));
  }
});

test('지점별 정가판매금액·실제판매금액·할인금액: 판매·반품 줄만, 보관 자료 포함', async () => {
  const { body } = await home();
  const lines = `(select * from salede union all select * from tsalede) t
    where branchcode = :branchCode and sale_date between :from and :to and salediv_flag in ('1', '2')`;
  for (const r of body.rows) {
    const code = String(r.branchcode);
    assert.equal(r.list, await one(`select sum(ea * price) as v from ${lines}`, code));
    assert.equal(r.sale, await one(`select sum(ea * dc_price) as v from ${lines}`, code));
    assert.equal(r.discount, Number(r.list) - Number(r.sale));
  }
  for (const f of ['list', 'sale', 'discount']) {
    assert.ok(Number(body.total[f]) > 0, f);
    assert.equal(body.total[f], sum(body.rows, f));
  }
});

test('지점별 신규가입자·사용자수·적립금액·사용적립금. 사용자수 합계는 여러 지점을 쓴 회원을 한 번만 센다', async () => {
  const { body } = await home();
  const sales = `(select * from sale union all select * from tsale) t
    where sale_date between :from and :to and cancel_flag = '0' and mem_no <> ''`;
  const points = `(select * from accumulation union all select * from taccumulation) t
    where branchcode = :branchCode and write_date between :from and :to and save_or_use in`;
  for (const r of body.rows) {
    const code = String(r.branchcode);
    assert.equal(r.joined, await one('select count(*) as v from membermanage where branchcode = :branchCode and reg_date between :from and :to', code));
    assert.equal(r.users, await one(`select count(distinct mem_no) as v from ${sales} and branchcode = :branchCode`, code));
    assert.equal(r.saved, await one(`select sum(lay) as v from ${points} ('0', '2', '4', '9')`, code));
    assert.equal(r.used, await one(`select sum(lay) as v from ${points} ('1')`, code));
  }
  const [all] = await source.query(`select count(distinct mem_no) as v from ${sales}`, { from, to });
  assert.equal(body.total.users, Number(all.v));
  assert.ok(Number(body.total.users) < sum(body.rows, 'users'));
  for (const f of ['joined', 'saved', 'used']) {
    assert.ok(Number(body.total[f]) > 0, f);
    assert.equal(body.total[f], sum(body.rows, f));
  }
});

test('Home 표의 열 묶음 머리글', () => {
  assert.deepEqual(HOME_GROUPS.map((g) => g.title), ['수불현황', '판매현황', '회원현황']);
});
