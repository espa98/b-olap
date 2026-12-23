// 1단계 7번 묶음: 회원 (uBM191~197)
import { useState } from 'react';
import {
  ageColumns, memberListColumns, memberTrendColumns, savingsColumns, SCREENS, slipColumns, slipLineColumns, weekdayMemberColumns,
  type Column, type Me, type Row,
} from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Modal, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { Layout, useSearch } from './trade.tsx';

type Props = { me: Me; active: boolean };
const branchName = (me: Me, code: string) => me.branches.find((b) => b.code === code)?.name ?? '';
const won = (v: unknown) => Number(v ?? 0).toLocaleString('ko-KR');
/** 감사 로그에 남는 조건에는 회원 이름을 가린다(FR-AUD-04) */
const masked = (name: string) => (name.length <= 1 ? '*' : name[0] + '*'.repeat(name.length - 1));
const daysAgo = (days: number) => {
  const d = new Date(`${todayIso()}T00:00:00Z`);
  d.setUTCDate(d.getUTCDate() - days);
  return d.toISOString().slice(0, 10);
};

/** 고른 전표의 상품 줄 */
function Lines({ screen, slip }: { screen: 'bm191' | 'bm195'; slip: Row | undefined }) {
  const report = useReport(`${screen}/lines`, slip ? { branch: String(slip.branchcode), day: String(slip.day), posNo: String(slip.pos_no), salecode: String(slip.salecode) } : null);
  const rows = report.data?.rows ?? [];
  return (
    <GridBox title="상세목록" note={slip ? `영수증 ${slip.salecode}` : ''} className="h-2/5">
      <DataGrid columns={slipLineColumns} rows={rows} loading={report.isFetching} />
    </GridBox>
  );
}

/** uBM191의 본문: 회원의 전표(위)와 상품 줄(아래). uBM195의 상세 팝업에서도 쓴다 */
function Purchases({ screen, report }: { screen: 'bm191' | 'bm195'; report: ReturnType<typeof useReport> }) {
  const rows = report.data?.rows ?? [];
  const [picked, setPicked] = useState<Row>();
  const slip = picked && rows.includes(picked) ? picked : rows[0];
  return (
    <>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={slipColumns} rows={rows} loading={report.isFetching} selected={slip} onSelect={setPicked} />
      </GridBox>
      <Lines screen={screen} slip={slip} />
    </>
  );
}
const memberInfo = (r: Row | undefined) => (r ? `현재 적립금 : ${won(r.point)} · 가입일자 : ${r.reg_date}` : '');

export function Bm191({ me: _me, active }: Props) {
  const [member, setMember] = useState<CodeValue>({ name: '' });
  const [from, setFrom] = useState(() => daysAgo(90)); // 원본 기본값
  const [to, setTo] = useState(todayIso);
  const [notice, setNotice] = useState('');
  const { search, report, start } = useSearch('bm191/slips');
  const info = useReport('bm191/member', search ? { memNo: search.params.memNo } : null, search?.run).data?.rows[0];
  const rows = report.data?.rows ?? [];
  const title = SCREENS.bm191.title;
  return (
    <>
      <ConditionBar
        active={active}
        onSearch={() => {
          if (!member.code) return setNotice('회원을 검색해서 선택하세요');
          setNotice('');
          start({ memNo: member.code, from: toYmd(from), to: toYmd(to) }, `회원: ${masked(member.name)} (${member.code}) / ${from} ~ ${to}`);
        }}
      >
        <CodeField target="member" value={member} onChange={setMember} />
        <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
        <span className="text-gray-700">{notice || memberInfo(info)}</span>
      </ConditionBar>
      <Purchases screen="bm191" report={report} />
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <ExcelButton screen="bm191" rows={rows.length} condition={search?.label ?? ''} name={title} build={(x) => x.gridWorkbook(title, search!.label, slipColumns, rows)} />
      </StatusLine>
    </>
  );
}

/** 기간 중 거래가 있는 회원(위)과 고른 회원의 전표(아래): uBM192와 uBM193_1 팝업 */
function Members({ screen, report, params, condition }: {
  screen: 'bm192' | 'bm193';
  report: ReturnType<typeof useReport>;
  params: { branch: string; from: string; to: string } | null;
  condition: string;
}) {
  const rows = report.data?.rows ?? [];
  const [picked, setPicked] = useState<Row>();
  const member = picked && rows.includes(picked) ? picked : rows[0];
  const slips = useReport(`${screen}/slips`, params && member ? { branch: params.branch, from: params.from, to: params.to, memNo: String(member.mem_no) } : null);
  const slipRows = slips.data?.rows ?? [];
  return (
    <>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={memberListColumns} rows={rows} loading={report.isFetching} selected={member} onSelect={setPicked} />
      </GridBox>
      <GridBox title="상세목록" note={member ? `회원명 : ${member.name}` : ''} className="h-2/5">
        <DataGrid columns={slipColumns} rows={slipRows} loading={slips.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <ExcelButton screen={screen} rows={rows.length} condition={condition} name={screen === 'bm192' ? SCREENS.bm192.title : '회원별 판매현황'} build={(x) => x.gridWorkbook('회원', condition, memberListColumns, rows)} />
      </StatusLine>
    </>
  );
}

const LEVEL_OPTIONS = ['전체회원', '플래티넘', '프라임', '일반회원'];
const Select = ({ label, value, onChange, options }: { label: string; value: string; onChange: (v: string) => void; options: string[] }) => (
  <Field label={label}>
    <select className="field" value={value} onChange={(e) => onChange(e.target.value)}>
      {options.map((o, i) => <option key={o} value={String(i)}>{o}</option>)}
    </select>
  </Field>
);
function useRange() {
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  return { from, to, setFrom, setTo, period: <Period from={from} to={to} onFrom={setFrom} onTo={setTo} /> };
}

export function Bm192({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [kind, setKind] = useState('0');
  const range = useRange();
  const { search, report, start } = useSearch('bm192');
  const p = search?.params as { branch: string; from: string; to: string } | undefined;
  return (
    <>
      <ConditionBar
        active={active}
        onSearch={() => start({ branch, kind, from: toYmd(range.from), to: toYmd(range.to) }, `지점: ${branchName(me, branch)} / ${LEVEL_OPTIONS[Number(kind)]} / ${range.from} ~ ${range.to}`)}
      >
        <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
        <Select label="회원구분" value={kind} onChange={setKind} options={LEVEL_OPTIONS} />
        {range.period}
      </ConditionBar>
      <Members screen="bm192" report={report} params={p ?? null} condition={search?.label ?? ''} />
    </>
  );
}

function MembersPopup({ title, params, condition, onClose }: { title: string; params: { branch: string; from: string; to: string }; condition: string; onClose: () => void }) {
  const report = useReport('bm193/members', params);
  return (
    <Modal title={title} onClose={onClose}>
      <Members screen="bm193" report={report} params={params} condition={condition} />
    </Modal>
  );
}

const DAY_COLUMNS = memberTrendColumns('일자', '패밀리');
export function Bm193({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const range = useRange();
  const { search, report, start } = useSearch('bm193');
  const [selected, setSelected] = useState<Row>();
  const [popup, setPopup] = useState<{ from: string; to: string } | null>(null);
  const day = (row: Row) => ({ from: toYmd(String(row.sale_date)), to: toYmd(String(row.sale_date)) });
  return (
    <>
      <Layout
        screen="bm193" {...{ active, search, report, selected }} columns={DAY_COLUMNS} rows={report.data?.rows ?? []}
        onSelect={setSelected} onOpen={(row) => setPopup(day(row))}
        onSearch={() => {
          setSelected(undefined);
          start({ branch, from: toYmd(range.from), to: toYmd(range.to) }, `지점: ${branchName(me, branch)} / ${range.from} ~ ${range.to}`);
        }}
        actions={
          <>
            <button type="button" className="btn" disabled={!search} onClick={() => search && setPopup({ from: search.params.from, to: search.params.to })}>기간/회원현황</button>
            <button type="button" className="btn" disabled={!selected} onClick={() => selected && setPopup(day(selected))}>일자/회원현황</button>
          </>
        }
        fields={<><BranchSelect me={me} value={branch} onChange={setBranch} allowAll />{range.period}</>}
      />
      {popup && search && (
        <MembersPopup
          title={`회원별 판매현황 (${popup.from} ~ ${popup.to})`} params={{ branch: search.params.branch, ...popup }}
          condition={`지점: ${branchName(me, search.params.branch)} / ${popup.from} ~ ${popup.to}`} onClose={() => setPopup(null)}
        />
      )}
    </>
  );
}

const MONTH_COLUMNS = memberTrendColumns('일자(월)', '일반');
const MONTH_DAY_COLUMNS = memberTrendColumns('일자', '일반');
export function Bm194({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [year, setYear] = useState(() => todayIso().slice(0, 4));
  const { search, report, start } = useSearch('bm194');
  const rows = report.data?.rows ?? [];
  const [picked, setPicked] = useState<Row>();
  const month = picked && rows.includes(picked) ? picked : rows[0];
  const days = useReport('bm194/days', search && month ? { branch: search.params.branch, month: toYmd(String(month.sale_date)) } : null, search?.run);
  const dayRows = days.data?.rows ?? [];
  const dayCondition = `${search?.label ?? ''} / ${month?.sale_date ?? ''}`;
  const title = SCREENS.bm194.title;
  return (
    <Layout
      screen="bm194" {...{ active, search, report, rows }} columns={MONTH_COLUMNS} selected={month} onSelect={setPicked}
      onSearch={() => start({ branch, year }, `지점: ${branchName(me, branch)} / ${year}년`)}
      actions={<ExcelButton screen="bm194" rows={dayRows.length} condition={dayCondition} name={`${title}_일별`} build={(x) => x.gridWorkbook('일별', dayCondition, MONTH_DAY_COLUMNS, dayRows)} />}
      below={
        <GridBox title="상세목록" note={month ? `조회일자 : ${month.sale_date}` : ''} className="h-1/2">
          <DataGrid columns={MONTH_DAY_COLUMNS} rows={dayRows} loading={days.isFetching} />
        </GridBox>
      }
      fields={
        <>
          <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
          <Field label="조회년도">
            <input className="field w-24" type="number" min="2000" max="2099" required value={year} onChange={(e) => setYear(e.target.value)} />
          </Field>
        </>
      }
    />
  );
}

const MONEY_OPTIONS = ['현재적립금액', '누적적립금액', '누적판매금액', '기간판매금액'];
function PurchasesPopup({ member, from, to, onClose }: { member: Row; from: string; to: string; onClose: () => void }) {
  const report = useReport('bm195/slips', { memNo: String(member.mem_no), from, to });
  const info = useReport('bm195/member', { memNo: String(member.mem_no) }).data?.rows[0];
  const rows = report.data?.rows ?? [];
  const condition = `회원: ${masked(String(member.name))} (${member.mem_no}) / ${from} ~ ${to}`;
  return (
    <Modal title={`회원별 판매현황 - ${member.name}`} onClose={onClose}>
      <p className="px-3 py-1 text-gray-700">{memberInfo(info)}</p>
      <Purchases screen="bm195" report={report} />
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <ExcelButton screen="bm195" rows={rows.length} condition={condition} name="회원별 판매현황" build={(x) => x.gridWorkbook('회원별 판매현황', condition, slipColumns, rows)} />
      </StatusLine>
    </Modal>
  );
}

export function Bm195({ me: _me, active }: Props) {
  const [kind, setKind] = useState('0');
  const [money, setMoney] = useState('0');
  const [price, setPrice] = useState('0');
  const range = useRange();
  const { search, report, start } = useSearch('bm195');
  const rows = report.data?.rows ?? [];
  const [selected, setSelected] = useState<Row>();
  const [popup, setPopup] = useState<Row | null>(null);
  return (
    <>
      <Layout
        screen="bm195" {...{ active, search, report, rows, selected }} columns={savingsColumns} onSelect={setSelected} onOpen={setPopup}
        onSearch={() => {
          setSelected(undefined);
          start(
            { kind, money, price: price.replaceAll(',', '') || '0', from: toYmd(range.from), to: toYmd(range.to) },
            `${LEVEL_OPTIONS[Number(kind)]} / ${MONEY_OPTIONS[Number(money)]} ${price} 이상 / ${range.from} ~ ${range.to}`,
          );
        }}
        actions={
          <>
            {rows.length === 5000 && <span className="self-center text-orange-700">상위 5,000명만 보입니다. 금액을 올려 조회하세요</span>}
            <button type="button" className="btn" disabled={!selected} onClick={() => selected && setPopup(selected)}>상세현황</button>
          </>
        }
        fields={
          <>
            <Select label="회원구분" value={kind} onChange={setKind} options={LEVEL_OPTIONS} />
            <Select label="금액 조건" value={money} onChange={setMoney} options={MONEY_OPTIONS} />
            <Field label="금액(이상)">
              <input className="field w-28" inputMode="numeric" value={price} maxLength={15} onChange={(e) => setPrice(e.target.value.replace(/[^\d,]/g, ''))} />
            </Field>
            {range.period}
          </>
        }
      />
      {popup && search && <PurchasesPopup member={popup} from={search.params.from} to={search.params.to} onClose={() => setPopup(null)} />}
    </>
  );
}

function BranchPeriod({ me, active, screen, columns, withYear }: Props & { screen: 'bm196' | 'bm197'; columns: Column[]; withYear?: boolean }) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [year, setYear] = useState(() => todayIso().slice(0, 4));
  const range = useRange();
  const { search, report, start } = useSearch(screen);
  const rows = report.data?.rows ?? [];
  return (
    <Layout
      screen={screen} {...{ active, search, report, columns, rows }} noSort
      onSearch={() => start(
        { branch, from: toYmd(range.from), to: toYmd(range.to), ...(withYear ? { year } : {}) },
        `지점: ${branchName(me, branch)} / ${range.from} ~ ${range.to}${withYear ? ` / 연령기준 ${year}년` : ''}`,
      )}
      actions={withYear && rows[0] && <span className="self-center">총고객 {won(rows[0].all_count)}명 · 총판매금액 {won(rows[0].all_money)}원</span>}
      fields={
        <>
          <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
          {withYear && (
            <Field label="연령기준일자">
              <input className="field w-24" type="number" min="2000" max="2099" required value={year} onChange={(e) => setYear(e.target.value)} />
            </Field>
          )}
          {range.period}
        </>
      }
    />
  );
}
export const Bm196 = (p: Props) => <BranchPeriod {...p} screen="bm196" columns={ageColumns} withYear />;
export const Bm197 = (p: Props) => <BranchPeriod {...p} screen="bm197" columns={weekdayMemberColumns} />;
