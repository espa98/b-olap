// 1단계 3번 묶음: 지점·일자가 열이 되는 화면. 열은 조회 결과의 지점 목록(또는 그 달의 마지막 날)으로 만든다
import { useMemo, useState, type ReactNode } from 'react';
import {
  bookColumns, categoryColumns, dayColumns, hourColumns, kindParam, SCREENS, settlementColumns,
  type Column, type Me, type Row, type ScreenId,
} from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';

type Props = { me: Me; active: boolean };
type Search = { params: Record<string, string>; label: string; run: number };
const WEEKDAYS = ['전체', '일요일', '월요일', '화요일', '수요일', '목요일', '금요일', '토요일'];

function Result(props: {
  screen: ScreenId;
  active: boolean;
  search: Search | null;
  onSearch: () => void;
  fields: ReactNode;
  columns: Column[];
  report: ReturnType<typeof useReport>;
  noTotals?: boolean;
  noExcel?: boolean;
}) {
  const title = SCREENS[props.screen].title;
  const rows = props.report.data?.rows ?? [];
  return (
    <>
      <ConditionBar active={props.active} onSearch={props.onSearch}>{props.fields}</ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={props.columns} rows={rows} loading={props.report.isFetching} noTotals={props.noTotals} />
      </GridBox>
      <StatusLine result={props.report.data} error={props.report.error} count={rows.length}>
        {!props.noExcel && (
          <ExcelButton screen={props.screen} rows={rows.length} condition={props.search?.label ?? ''} name={title} build={(x) => x.gridWorkbook(title, props.search!.label, props.columns, rows)} />
        )}
      </StatusLine>
    </>
  );
}

/** 지점이 열인 화면. 분류(직영 등)·구분·요일 조건은 화면마다 골라 쓴다 */
function BranchScreen({ me, active, screen, columns, day, group, kind, weekday, noTotals, noExcel }: Props & {
  screen: 'bm551' | 'bm571' | 'bm573' | 'bm560' | 'bm561';
  columns: (branches: { code: string; name: string }[]) => Column[];
  day?: boolean;
  group?: boolean;
  kind?: boolean;
  weekday?: boolean;
  noTotals?: boolean;
  noExcel?: boolean;
}) {
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [groupValue, setGroup] = useState('0');
  const [kindValue, setKind] = useState(me.kinds[0]?.kind ?? '0');
  const [dayValue, setDay] = useState('0');
  const [search, setSearch] = useState<Search | null>(null);
  const groups = useReport(`${screen}/groups`, group ? {} : null);
  const groupRows: Row[] = groups.data?.rows ?? [];
  const report = useReport(screen, search?.params ?? null, search?.run);
  const branchParams = search && { from: search.params.from, to: search.params.to, ...(search.params.group ? { group: search.params.group } : {}) };
  const branches = useReport(`${screen}/branches`, branchParams, search?.run);
  const list = (branches.data?.rows ?? []) as unknown as { code: string; name: string }[];
  const cols = useMemo(() => columns(list), [columns, list]);

  const onSearch = () =>
    setSearch((s) => ({
      params: {
        from: toYmd(from), to: toYmd(day ? from : to),
        ...(group && groupRows.length ? { group: groupValue } : {}),
        ...(kind ? { kind: kindParam(me.kinds.find((k) => k.kind === kindValue) ?? { kind: kindValue, name: '' }) } : {}),
        ...(weekday ? { weekday: dayValue } : {}),
      },
      label: `판매일자: ${day ? from : `${from} ~ ${to}`}${weekday && dayValue !== '0' ? ` / ${WEEKDAYS[Number(dayValue)]}` : ''}`,
      run: (s?.run ?? 0) + 1,
    }));

  const fields = (
    <>
      {groupRows.length > 0 && (
        <Field label="지점 분류">
          <select className="field" value={groupValue} onChange={(e) => setGroup(e.target.value)}>
            {groupRows.map((g) => <option key={String(g.kind)} value={String(g.kind)}>{g.kindname}</option>)}
          </select>
        </Field>
      )}
      {day ? (
        <Field label="판매일자">
          <input className="field" type="date" required value={from} onChange={(e) => setFrom(e.target.value)} />
        </Field>
      ) : (
        <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
      )}
      {weekday && (
        <Field label="요일">
          <select className="field" value={dayValue} onChange={(e) => setDay(e.target.value)}>
            {WEEKDAYS.map((w, i) => <option key={w} value={String(i)}>{w}</option>)}
          </select>
        </Field>
      )}
      {kind && (
        <Field label="지점 구분">
          <select className="field" value={kindValue} onChange={(e) => setKind(e.target.value)}>
            {me.kinds.map((k) => <option key={k.kind} value={k.kind}>{k.name}</option>)}
          </select>
        </Field>
      )}
    </>
  );
  return <Result {...{ screen, active, search, onSearch, fields, report, noTotals, noExcel }} columns={cols} />;
}

const atEnd = (b: { code: string; name: string }[]) => settlementColumns(b, false);
const atStart = (b: { code: string; name: string }[]) => settlementColumns(b, true);

export const Bm551 = (p: Props) => <BranchScreen {...p} screen="bm551" columns={atEnd} day noTotals noExcel />;
export const Bm571 = (p: Props) => <BranchScreen {...p} screen="bm571" columns={atStart} group noTotals />;
export const Bm573 = (p: Props) => <BranchScreen {...p} screen="bm573" columns={bookColumns} group noTotals />;
export const Bm560 = (p: Props) => <BranchScreen {...p} screen="bm560" columns={hourColumns} group kind weekday />;
export const Bm561 = (p: Props) => <BranchScreen {...p} screen="bm561" columns={categoryColumns} group kind />;

export function Bm660({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [month, setMonth] = useState(() => todayIso().slice(0, 7));
  const [bizName, setBizName] = useState('');
  const [kind, setKind] = useState(me.kinds[4]?.kind ?? me.kinds[0]?.kind ?? ''); // 원본은 5번째 항목이 기본값
  const [search, setSearch] = useState<Search | null>(null);
  const report = useReport('bm660', search?.params ?? null, search?.run);
  const days = useReport('bm660/days', search && { from: search.params.from, to: search.params.to }, search?.run);
  const lastDay = Number(days.data?.rows[0]?.last_day ?? 0);
  const columns = useMemo(() => dayColumns(lastDay), [lastDay]);

  const onSearch = () => {
    const [y, m] = month.split('-').map(Number);
    const end = new Date(Date.UTC(y, m, 0)).getUTCDate();
    setSearch((s) => ({
      params: {
        branch, bizName, from: `${toYmd(month)}01`, to: `${toYmd(month)}${end}`,
        kind: kindParam(me.kinds.find((k) => k.kind === kind) ?? { kind, name: '' }),
      },
      label: `지점: ${me.branches.find((b) => b.code === branch)?.name} / ${month} / 매입처: ${bizName || '전체'}`,
      run: (s?.run ?? 0) + 1,
    }));
  };
  const fields = (
    <>
      <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
      <Field label="판매월">
        <input className="field" type="month" required value={month} onChange={(e) => setMonth(e.target.value)} />
      </Field>
      <Field label="매입처명">
        <input className="field" value={bizName} maxLength={50} onChange={(e) => setBizName(e.target.value)} />
      </Field>
      <Field label="지점 구분">
        <select className="field" value={kind} onChange={(e) => setKind(e.target.value)}>
          {me.kinds.map((k) => <option key={k.kind} value={k.kind}>{k.name}</option>)}
        </select>
      </Field>
    </>
  );
  return <Result {...{ screen: 'bm660' as const, active, search, onSearch, fields, columns, report }} />;
}
