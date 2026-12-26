// 1단계 5번 묶음: 기간 비교·추이 (uBM582, 583, 591, 592, 563, 586~588, 992, 994~998)
import { useMemo, useState } from 'react';
import {
  ALL_BRANCHES, branchColumns, dailyDerive, dailyReportColumns, dailyTradeColumns, hourSalesColumns, kindParam, monthlyDerive, monthlyReportColumns,
  planColumns, publisherColumns, spanColumns, spanCount, spanDerive, taxDateColumns, taxSupplierColumns, trendTables, weekdayColumns,
  yearColumns, yearDerive, type Column, type Derive, type Me, type Row, type ScreenId,
} from '../../../shared/screens.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { BranchSelect, defaultBranch, Field, GridBox, Period, todayIso, toYmd } from '../components/ui.tsx';
import { CHECKS, SalesChecks } from './analysis.tsx';
import { Layout, useGroups, useSearch } from './trade.tsx';

type Props = { me: Me; active: boolean };
const branchName = (me: Me, code: string) => me.branches.find((b) => b.code === code)?.name;
const thisMonth = () => todayIso().slice(0, 7);
const thisYear = () => todayIso().slice(0, 4);
const lastDay = (month: string) => new Date(Date.UTC(+month.slice(0, 4), +month.slice(5, 7), 0)).getUTCDate();

/** 지점, 지점 분류(전 지점일 때), 매출 구분 체크 */
function useSales(me: Me, screen: ScreenId) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [checks, setChecks] = useState<string[]>(['all']);
  const groups = useGroups(screen);
  const showGroup = branch === ALL_BRANCHES;
  const sales = checks.length ? checks : ['all']; // 아무것도 고르지 않으면 전체
  return {
    params: { branch, sales: sales.join(','), ...(showGroup ? groups.params : {}) },
    label: `지점: ${branchName(me, branch)} / ${sales.map((v) => CHECKS.find(([k]) => k === v)![1]).join(', ')}`,
    branchFields: <><BranchSelect me={me} value={branch} onChange={setBranch} allowAll />{showGroup && groups.field}</>,
    checkFields: <SalesChecks value={checks} onChange={setChecks} />,
  };
}

function useKind(me: Me) {
  const [kind, setKind] = useState(me.kinds[0]?.kind ?? '0');
  return {
    value: kindParam(me.kinds.find((k) => k.kind === kind) ?? { kind, name: '' }),
    field: (
      <Field label="상품 구분">
        <select className="field" value={kind} onChange={(e) => setKind(e.target.value)}>
          {me.kinds.map((k) => <option key={k.kind} value={k.kind}>{k.name}</option>)}
        </select>
      </Field>
    ),
  };
}

// ── 위탁/현매 매출분석, 과세/면세 ──
function SalesScreen({ me, active, screen, columns, nameParam, monthly }: Props & {
  screen: 'bm582' | 'bm583' | 'bm591' | 'bm592' | 'bm563';
  columns: Column[];
  nameParam?: { key: 'pubName' | 'bizName'; label: string };
  monthly?: boolean;
}) {
  const sales = useSales(me, screen);
  const kind = useKind(me);
  const [from, setFrom] = useState(() => (monthly ? thisMonth() : todayIso()));
  const [to, setTo] = useState(() => (monthly ? thisMonth() : todayIso()));
  const [name, setName] = useState('');
  const { search, report, start } = useSearch(screen);
  const onSearch = () => start(
    {
      ...sales.params, kind: kind.value,
      from: monthly ? `${toYmd(from)}01` : toYmd(from), to: monthly ? `${toYmd(to)}${lastDay(to)}` : toYmd(to),
      ...(nameParam ? { [nameParam.key]: name } : {}),
    },
    `${sales.label} / ${from} ~ ${to}${nameParam ? ` / ${nameParam.label}: ${name || '전체'}` : ''}`,
  );
  return (
    <Layout
      screen={screen} {...{ active, search, report, columns, onSearch }} rows={report.data?.rows ?? []}
      fields={
        <>
          {sales.branchFields}
          {monthly ? (
            <Field label="매출월">
              <input className="field" type="month" required value={from} onChange={(e) => setFrom(e.target.value)} />
              ~
              <input className="field" type="month" required value={to} onChange={(e) => setTo(e.target.value)} />
            </Field>
          ) : (
            <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
          )}
          {kind.field}
          {nameParam && (
            <Field label={nameParam.label}>
              <input className="field" value={name} maxLength={50} onChange={(e) => setName(e.target.value)} />
            </Field>
          )}
          {sales.checkFields}
        </>
      }
    />
  );
}
export const Bm582 = (p: Props) => <SalesScreen {...p} screen="bm582" columns={publisherColumns} nameParam={{ key: 'pubName', label: '출판사명' }} />;
export const Bm583 = (p: Props) => <SalesScreen {...p} screen="bm583" columns={dailyTradeColumns} />;
export const Bm591 = (p: Props) => <SalesScreen {...p} screen="bm591" columns={taxSupplierColumns} nameParam={{ key: 'bizName', label: '매입처명' }} />;
export const Bm592 = (p: Props) => <SalesScreen {...p} screen="bm592" columns={taxDateColumns} />;
export const Bm563 = (p: Props) => <SalesScreen {...p} screen="bm563" columns={taxDateColumns} monthly />;

// ── 요일×구간, 시간대별 ──
const WEEKDAYS = ['전체', '일요일', '월요일', '화요일', '수요일', '목요일', '금요일', '토요일'];

function BandScreen({ me, active, screen, bandHeader }: Props & { screen: 'bm586' | 'bm588'; bandHeader: string }) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const { search, report, start } = useSearch(screen);
  const columns = useMemo(() => weekdayColumns(bandHeader), [bandHeader]);
  return (
    <Layout
      screen={screen} {...{ active, search, report, columns }} rows={report.data?.rows ?? []} noSort noTotals
      onSearch={() => start({ branch, from: toYmd(from), to: toYmd(to) }, `지점: ${branchName(me, branch)} / ${from} ~ ${to}`)}
      fields={<><BranchSelect me={me} value={branch} onChange={setBranch} allowAll /><Period from={from} to={to} onFrom={setFrom} onTo={setTo} /></>}
    />
  );
}
export const Bm586 = (p: Props) => <BandScreen {...p} screen="bm586" bandHeader="시간대별" />;
export const Bm588 = (p: Props) => <BandScreen {...p} screen="bm588" bandHeader="금액구분" />;

export function Bm587({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [weekday, setWeekday] = useState('0');
  const kind = useKind(me);
  const { search, report, start } = useSearch('bm587');
  return (
    <Layout
      screen="bm587" {...{ active, search, report }} columns={hourSalesColumns} rows={report.data?.rows ?? []} noSort
      onSearch={() => start(
        { branch, from: toYmd(from), to: toYmd(to), kind: kind.value, weekday },
        `지점: ${branchName(me, branch)} / ${from} ~ ${to} / ${WEEKDAYS[Number(weekday)]}`,
      )}
      fields={
        <>
          <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
          <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
          {kind.field}
          <Field label="요일">
            <select className="field" value={weekday} onChange={(e) => setWeekday(e.target.value)}>
              {WEEKDAYS.map((w, i) => <option key={w} value={String(i)}>{w}</option>)}
            </select>
          </Field>
        </>
      }
    />
  );
}

// ── 추이·실적: 지점×구분 표와 구분별 합계 ──
function TrendLayout(props: {
  screen: ScreenId;
  active: boolean;
  search: ReturnType<typeof useSearch>['search'];
  report: ReturnType<typeof useSearch>['report'];
  columns: Column[];
  derive: Derive;
  /** 고른 지점. 조회한 뒤에는 조회한 지점을 따른다 */
  branch: string;
  onSearch: () => void;
  fields: React.ReactNode;
}) {
  const data = props.report.data?.rows;
  const { rows, summary } = useMemo(() => trendTables(data ?? [], props.derive), [data, props.derive]);
  const shown = props.search?.params.branch ?? props.branch;
  const columns = branchColumns(props.columns, shown);
  // 지점명 열이 없으면 엑셀에서 구분별 합계 줄이 섞이지 않게 구분 칸에 표시한다
  const exported = shown === ALL_BRANCHES ? summary : summary.map((r) => ({ ...r, kindname: `구분별 ${r.kindname}` }));
  return (
    <Layout
      {...props} columns={columns} rows={rows} noSort noTotals extra={exported}
      below={
        <GridBox title="구분별 합계" className="h-56">
          <DataGrid columns={columns} rows={summary} loading={props.report.isFetching} noTotals noSort />
        </GridBox>
      }
    />
  );
}

/** 조회년도/조회월은 검색한 값으로 열 머리글을 만든다 */
export function Bm998({ me, active }: Props) {
  const sales = useSales(me, 'bm998');
  const [year, setYear] = useState(thisYear);
  const { search, report, start } = useSearch('bm998');
  const shown = Number(search?.params.year ?? year);
  const columns = useMemo(() => yearColumns(shown), [shown]);
  return (
    <TrendLayout
      screen="bm998" {...{ active, search, report, columns }} derive={yearDerive} branch={sales.params.branch}
      onSearch={() => start({ ...sales.params, year }, `${sales.label} / ${year}년`)}
      fields={
        <>
          {sales.branchFields}
          <Field label="조회년도">
            <input className="field w-24" type="number" min="2000" max="2099" required value={year} onChange={(e) => setYear(e.target.value)} />
          </Field>
          {sales.checkFields}
        </>
      }
    />
  );
}

export function Bm996({ me, active }: Props) {
  const sales = useSales(me, 'bm996');
  const [year, setYear] = useState(thisYear);
  const { search, report, start } = useSearch('bm996');
  const count = spanCount(report.data?.rows ?? []);
  const columns = useMemo(() => spanColumns(count, '월'), [count]);
  return (
    <TrendLayout
      screen="bm996" {...{ active, search, report, columns }} derive={spanDerive} branch={sales.params.branch}
      onSearch={() => start({ ...sales.params, year }, `${sales.label} / ${year}년`)}
      fields={
        <>
          {sales.branchFields}
          <Field label="조회년도">
            <input className="field w-24" type="number" min="2000" max="2099" required value={year} onChange={(e) => setYear(e.target.value)} />
          </Field>
          {sales.checkFields}
        </>
      }
    />
  );
}

export function Bm997({ me, active }: Props) {
  const sales = useSales(me, 'bm997');
  const [month, setMonth] = useState(thisMonth);
  const { search, report, start } = useSearch('bm997');
  const count = spanCount(report.data?.rows ?? []);
  const columns = useMemo(() => spanColumns(count, '일'), [count]);
  return (
    <TrendLayout
      screen="bm997" {...{ active, search, report, columns }} derive={spanDerive} branch={sales.params.branch}
      onSearch={() => start({ ...sales.params, month: toYmd(month) }, `${sales.label} / ${month}`)}
      fields={
        <>
          {sales.branchFields}
          <Field label="조회월">
            <input className="field" type="month" required value={month} onChange={(e) => setMonth(e.target.value)} />
          </Field>
          {sales.checkFields}
        </>
      }
    />
  );
}

const weekdayName = (ymd: string) => '일월화수목금토'[new Date(Date.UTC(+ymd.slice(0, 4), +ymd.slice(4, 6) - 1, +ymd.slice(6, 8))).getUTCDay()];
/** uBM994의 열 머리글: 조회일과 1년 전 */
function dailyLabels(date: string) {
  const year = Number(date.slice(0, 4));
  const before = `${year - 1}${date.slice(4) === '0229' ? '0228' : date.slice(4)}`;
  const day = (d: string) => `${d.slice(0, 4)}-${d.slice(4, 6)}-${d.slice(6)} (${weekdayName(d)})`;
  const mtd = (d: string) => `${d.slice(0, 4)}년 ${d.slice(4, 6)}월 1~${Number(d.slice(6))}일`;
  const month = (d: string) => `${d.slice(0, 4)}년 ${d.slice(4, 6)}월`;
  return { day: day(date), lastDay: day(before), mtd: mtd(date), lastMtd: mtd(before), month: month(date), lastMonth: month(before) };
}

export function Bm994({ me, active }: Props) {
  const sales = useSales(me, 'bm994');
  const [date, setDate] = useState(todayIso);
  const { search, report, start } = useSearch('bm994');
  const shown = search?.params.date ?? toYmd(date);
  const columns = useMemo(() => dailyReportColumns(dailyLabels(shown)), [shown]);
  return (
    <TrendLayout
      screen="bm994" {...{ active, search, report, columns }} derive={dailyDerive} branch={sales.params.branch}
      onSearch={() => start({ ...sales.params, date: toYmd(date) }, `${sales.label} / ${date}`)}
      fields={
        <>
          {sales.branchFields}
          <Field label="조회일자">
            <input className="field" type="date" required value={date} onChange={(e) => setDate(e.target.value)} />
          </Field>
          {sales.checkFields}
        </>
      }
    />
  );
}

const shortRange = (a: string, b: string) => `${a.slice(2, 4)}.${a.slice(4, 6)}.${a.slice(6)}~${b.slice(2, 4)}.${b.slice(4, 6)}.${b.slice(6)}`;
const yearAgo = (iso: string) => `${Number(iso.slice(0, 4)) - 1}${iso.slice(4) === '-02-29' ? '-02-28' : iso.slice(4)}`;

export function Bm995({ me, active }: Props) {
  const sales = useSales(me, 'bm995');
  const [from, setFrom] = useState(() => `${thisMonth()}-01`);
  const [to, setTo] = useState(todayIso);
  const [from2, setFrom2] = useState(() => yearAgo(`${thisMonth()}-01`));
  const [to2, setTo2] = useState(() => yearAgo(todayIso()));
  const { search, report, start } = useSearch('bm995');
  const p = search?.params ?? { from: toYmd(from), to: toYmd(to), from2: toYmd(from2), to2: toYmd(to2) };
  const columns = useMemo(
    () => monthlyReportColumns({
      now: shortRange(p.from, p.to), before: shortRange(p.from2, p.to2), year: `${p.from.slice(0, 4)}년`, lastYear: `${p.from2.slice(0, 4)}년`,
    }),
    [p.from, p.to, p.from2, p.to2],
  );
  return (
    <TrendLayout
      screen="bm995" {...{ active, search, report, columns }} derive={monthlyDerive} branch={sales.params.branch}
      onSearch={() => start(
        { ...sales.params, from: toYmd(from), to: toYmd(to), from2: toYmd(from2), to2: toYmd(to2) },
        `${sales.label} / 조회 ${from} ~ ${to} / 대비 ${from2} ~ ${to2}`,
      )}
      fields={
        <>
          {sales.branchFields}
          <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
          <Field label="대비기간">
            <input className="field" type="date" required value={from2} onChange={(e) => setFrom2(e.target.value)} />
            ~
            <input className="field" type="date" required value={to2} onChange={(e) => setTo2(e.target.value)} />
          </Field>
          {sales.checkFields}
        </>
      }
    />
  );
}

export function Bm992({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [year, setYear] = useState(thisYear);
  const kind = useKind(me);
  const { search, report, start } = useSearch('bm992');
  const rows: Row[] = report.data?.rows ?? [];
  return (
    <Layout
      screen="bm992" {...{ active, search, report, rows }} columns={planColumns}
      onSearch={() => start({ branch, year, kind: kind.value }, `지점: ${branchName(me, branch)} / ${year}년`)}
      fields={
        <>
          <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
          {kind.field}
          <Field label="년도">
            <input className="field w-24" type="number" min="2000" max="2099" required value={year} onChange={(e) => setYear(e.target.value)} />
          </Field>
        </>
      }
    />
  );
}
