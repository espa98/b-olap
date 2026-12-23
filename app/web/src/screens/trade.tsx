// 1단계 4번 묶음: 특판·베스트 (uBM593~597)
import { useMemo, useState, type ReactNode } from 'react';
import {
  ALL_BRANCHES, bestColumns, customerColumns, kindParam, returnColumns, SCREENS, styleBranchColumns, styleSummary,
  withBranchSubtotals, type Column, type Me, type Row, type ScreenId,
} from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';

type Props = { me: Me; active: boolean };
type Search = { params: Record<string, string>; label: string; run: number };
type Id = ScreenId;

/** 조건 막대 + 표 + 상태줄. `below`는 아래에 붙는 요약 표, `extra`는 엑셀에만 덧붙이는 행 */
export function Layout(props: {
  screen: Id;
  active: boolean;
  search: Search | null;
  report: ReturnType<typeof useReport>;
  columns: Column[];
  rows: Row[];
  onSearch: () => void;
  fields: ReactNode;
  noSort?: boolean;
  noTotals?: boolean;
  below?: ReactNode;
  extra?: Row[];
  selected?: Row;
  onSelect?: (row: Row) => void;
  onOpen?: (row: Row) => void;
  /** 상태줄의 엑셀 앞에 두는 버튼(상세보기, 인쇄) */
  actions?: ReactNode;
}) {
  const title = SCREENS[props.screen].title;
  const exported = [...props.rows, ...(props.extra ?? [])];
  return (
    <>
      <ConditionBar active={props.active} onSearch={props.onSearch}>{props.fields}</ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid
          columns={props.columns} rows={props.rows} loading={props.report.isFetching} noSort={props.noSort} noTotals={props.noTotals}
          selected={props.selected} onSelect={props.onSelect} onOpen={props.onOpen}
        />
      </GridBox>
      {props.below}
      <StatusLine result={props.report.data} error={props.report.error} count={props.report.data?.rows.length ?? 0}>
        {props.actions}
        <ExcelButton screen={props.screen} rows={props.rows.length} condition={props.search?.label ?? ''} name={title} build={(x) => x.gridWorkbook(title, props.search!.label, props.columns, exported)} />
      </StatusLine>
    </>
  );
}

export function useSearch(screen: Id) {
  const [search, setSearch] = useState<Search | null>(null);
  const report = useReport(screen, search?.params ?? null, search?.run);
  const start = (params: Record<string, string>, label: string) => setSearch((s) => ({ params, label, run: (s?.run ?? 0) + 1 }));
  return { search, report, start };
}

export function useGroups(screen: ScreenId) {
  const [group, setGroup] = useState('0');
  const rows: Row[] = useReport(`${screen}/groups`, {}).data?.rows ?? [];
  const field = rows.length > 0 && (
    <Field label="지점 분류">
      <select className="field" value={group} onChange={(e) => setGroup(e.target.value)}>
        {rows.map((g) => <option key={String(g.kind)} value={String(g.kind)}>{g.kindname}</option>)}
      </select>
    </Field>
  );
  const params: Record<string, string> = rows.length ? { group } : {};
  return { params, field };
}

const branchName = (me: Me, code: string) => me.branches.find((b) => b.code === code)?.name;

export function Bm593({ active }: Props) {
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const groups = useGroups('bm593');
  const { search, report, start } = useSearch('bm593');
  const data = report.data?.rows;
  const rows = useMemo(() => withBranchSubtotals(data ?? []), [data]);
  const summary = useMemo(() => styleSummary(data ?? []), [data]);
  return (
    <Layout
      screen="bm593" {...{ active, search, report, rows }} columns={styleBranchColumns} noSort
      onSearch={() => start({ from: toYmd(from), to: toYmd(to), ...groups.params }, `${from} ~ ${to}`)}
      fields={<>{groups.field}<Period from={from} to={to} onFrom={setFrom} onTo={setTo} /></>}
      extra={summary.map((r) => ({ ...r, branchname: '구분별', nosum: 1 }))}
      below={
        <GridBox title="구분별 합계" className="h-56">
          <DataGrid columns={styleBranchColumns} rows={summary} loading={report.isFetching} />
        </GridBox>
      }
    />
  );
}

export function Bm594({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [kind, setKind] = useState(me.kinds[0]?.kind ?? '0');
  const [bizName, setBizName] = useState('');
  const groups = useGroups('bm594');
  const { search, report, start } = useSearch('bm594');
  const showGroup = branch === ALL_BRANCHES;
  return (
    <Layout
      screen="bm594" {...{ active, search, report }} columns={customerColumns} rows={report.data?.rows ?? []}
      onSearch={() => start(
        {
          branch, from: toYmd(from), to: toYmd(to), bizName,
          kind: kindParam(me.kinds.find((k) => k.kind === kind) ?? { kind, name: '' }),
          ...(showGroup ? groups.params : {}),
        },
        `지점: ${branchName(me, branch)} / 매출처: ${bizName || '전체'} / ${from} ~ ${to}`,
      )}
      fields={
        <>
          <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
          {showGroup && groups.field}
          <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
          <Field label="지점 구분">
            <select className="field" value={kind} onChange={(e) => setKind(e.target.value)}>
              {me.kinds.map((k) => <option key={k.kind} value={k.kind}>{k.name}</option>)}
            </select>
          </Field>
          <Field label="매출처명">
            <input className="field" value={bizName} maxLength={50} onChange={(e) => setBizName(e.target.value)} />
          </Field>
        </>
      }
    />
  );
}

const SOURCES = ['전체', '일반', '특판'];
const SORTS = ['매출금액순', '실매출금액순', '이름순'];

function BestScreen({ me, active, screen, name }: Props & { screen: 'bm595' | 'bm596'; name: string }) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [from2, setFrom2] = useState(todayIso);
  const [to2, setTo2] = useState(todayIso);
  const [kind2, setKind2] = useState('1'); // 원본 기본값은 '일반'
  const [sort, setSort] = useState('0');
  const { search, report, start } = useSearch(screen);
  const columns = useMemo(() => bestColumns(name), [name]);
  const select = (label: string, value: string, onChange: (v: string) => void, options: string[]) => (
    <Field label={label}>
      <select className="field" value={value} onChange={(e) => onChange(e.target.value)}>
        {options.map((o, i) => <option key={o} value={String(i)}>{o}</option>)}
      </select>
    </Field>
  );
  const range = (label: string, a: string, b: string, setA: (v: string) => void, setB: (v: string) => void) => (
    <Field label={label}>
      <input className="field" type="date" required value={a} onChange={(e) => setA(e.target.value)} />
      ~
      <input className="field" type="date" required value={b} onChange={(e) => setB(e.target.value)} />
    </Field>
  );
  return (
    <Layout
      screen={screen} {...{ active, search, report, columns }} rows={report.data?.rows ?? []}
      onSearch={() => start(
        { branch, kind2, sort, from: toYmd(from), to: toYmd(to), from2: toYmd(from2), to2: toYmd(to2) },
        `지점: ${branchName(me, branch)} / ${SOURCES[Number(kind2)]} / 조회 ${from} ~ ${to} / 대비 ${from2} ~ ${to2}`,
      )}
      fields={
        <>
          <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
          {range('조회기간', from, to, setFrom, setTo)}
          {range('대비기간', from2, to2, setFrom2, setTo2)}
          {select('매출 구분', kind2, setKind2, SOURCES)}
          {select('정렬', sort, setSort, SORTS)}
        </>
      }
    />
  );
}
export const Bm595 = (p: Props) => <BestScreen {...p} screen="bm595" name="매입처명" />;
export const Bm596 = (p: Props) => <BestScreen {...p} screen="bm596" name="출판사명" />;

export function Bm597({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const { search, report, start } = useSearch('bm597');
  return (
    <Layout
      screen="bm597" {...{ active, search, report }} columns={returnColumns} rows={report.data?.rows ?? []}
      onSearch={() => start({ branch, from: toYmd(from), to: toYmd(to) }, `지점: ${branchName(me, branch)} / ${from} ~ ${to}`)}
      fields={<><BranchSelect me={me} value={branch} onChange={setBranch} allowAll /><Period from={from} to={to} onFrom={setFrom} onTo={setTo} /></>}
    />
  );
}
