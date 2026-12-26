// 지불 목록·일보·월보 (3단계 5번 묶음: uBM713, 7113, 755, 756, 753)
import { useState, type ReactNode } from 'react';
import { ALL_BRANCHES, branchColumns, PAY_COLUMNS, SCREENS, type Column, type Me, type Row, type ScreenId } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { useKind, usePicked, useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }
type Params = Record<string, string>;

/** 지점 선택. "전 지점"이면 지점 분류도 고른다 */
export function useBranch(me: Me, screen?: 'bm755' | 'bm756' | 'bm753' | 'bm759' | 'bm772' | 'bm773' | 'bm774') {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [group, setGroup] = useState('0');
  const groups = useReport(`${screen}/groups`, screen ? {} : null).data?.rows ?? [];
  const name = me.branches.find((b) => b.code === branch)?.name ?? branch;
  const select = (
    <>
      <BranchSelect me={me} value={branch} onChange={setBranch} allowAll={!!screen} />
      {screen && branch === ALL_BRANCHES && groups.length > 0 && (
        <Field label="지점 구분">
          <select className="field" value={group} onChange={(e) => setGroup(e.target.value)}>
            {groups.map((g) => (
              <option key={String(g.kind)} value={String(g.kind)}>{g.kindname}</option>
            ))}
          </select>
        </Field>
      )}
    </>
  );
  return { branch, name, select, params: { branch, ...(branch === ALL_BRANCHES ? { group } : {}) } as Params };
}

const monthsAgo = (months: number) => {
  const d = new Date(`${todayIso()}T00:00:00Z`);
  d.setUTCMonth(d.getUTCMonth() - months, months ? 1 : d.getUTCDate());
  return d.toISOString().slice(0, 10);
};

export function Excel({ screen, label, columns, rows, name, button }: { screen: ScreenId; label: string; columns: Column[]; rows: Row[]; name?: string; button?: string }) {
  const title = name ?? SCREENS[screen].title;
  return <ExcelButton screen={screen} rows={rows.length} condition={label} name={title} label={button} build={(x) => x.gridWorkbook(title, label, columns, rows)} />;
}
export const printDoc = (screen: ScreenId, label: string, branchName: string, columns: Column[], rows: Row[]): PrintDoc | null =>
  (rows.length ? { screen, title: SCREENS[screen].title, condition: label, summary: 'grand', left: [label], right: [branchName], columns, rows } : null);

export function Bm713({ me, active }: Props) {
  const at = useBranch(me);
  // 원본 기본값: 지난달
  const [month, setMonth] = useState(() => monthsAgo(1).slice(0, 7));
  const [search, start] = useSearch();
  const report = useReport('bm713', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const onSearch = () => start({
    params: { branch: at.branch, month: month.replace('-', '') }, label: `지점: ${at.name} / 지불월: ${month}`, branchName: at.name,
  });
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {at.select}
        <Field label="지불월">
          <input className="field" type="month" required value={month} onChange={(e) => setMonth(e.target.value)} />
        </Field>
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={PAY_COLUMNS.bm713} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <PrintButtons doc={search ? printDoc('bm713', search.label, search.branchName, PAY_COLUMNS.bm713, rows) : null} />
        <Excel screen="bm713" label={search?.label ?? ''} columns={PAY_COLUMNS.bm713} rows={rows} />
      </StatusLine>
    </>
  );
}

const PAY_KINDS = ['전체', '공간', '판매금액', '한도금액', '한도(%)', '월말지불', '잔고(%)', '현매'];

export function Bm7113({ me, active }: Props) {
  const at = useBranch(me);
  const kind = useKind(me, 1);
  const [payKind, setPayKind] = useState('0');
  const [payBill, setPayBill] = useState('');
  const [from, setFrom] = useState(() => `${todayIso().slice(0, 8)}01`);
  const [to, setTo] = useState(todayIso);
  const [search, start] = useSearch();
  const report = useReport('bm7113', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const onSearch = () => start({
    params: { branch: at.branch, from: toYmd(from), to: toYmd(to), kind: kind.value, payKind, payBill },
    label: `지점: ${at.name} / 조회일자: ${from} ~ ${to} / 지불형태: ${PAY_KINDS[Number(payKind)]} / 지불일자: ${payBill || '전체'} / 상품구분: ${kind.name}`,
    branchName: at.name,
  });
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <Field label="지불형태">
          <select className="field" value={payKind} onChange={(e) => setPayKind(e.target.value)}>
            {PAY_KINDS.map((name, i) => <option key={name} value={String(i)}>{name}</option>)}
          </select>
        </Field>
        {at.select}
        <Period label="조회일자" from={from} to={to} onFrom={setFrom} onTo={setTo} />
        <Field label="지불일자">
          <select className="field" value={payBill} onChange={(e) => setPayBill(e.target.value)}>
            <option value="">전체</option>
            <option value="말일">말일</option>
            <option value="25일">25일</option>
          </select>
        </Field>
        {kind.select}
      </ConditionBar>
      <GridBox title="검색목록" note="금액은 매입원가 기준입니다" className="flex-1">
        <DataGrid columns={PAY_COLUMNS.bm7113} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <Excel screen="bm7113" label={search?.label ?? ''} columns={PAY_COLUMNS.bm7113} rows={rows} />
      </StatusLine>
    </>
  );
}

/** 일보·월보: 위에 요약, 아래에 고른 줄의 상세 */
function Summary(props: {
  screen: 'bm755' | 'bm756'; active: boolean; conditions: ReactNode; onSearch: () => void;
  search: { params: Params; label: string; branchName: string; run: number } | null;
  detail: Column[]; detailPath: string; detailParams: (row: Row) => Params; detailName: string;
}) {
  const { screen, active, conditions, onSearch, search, detail, detailPath, detailParams, detailName } = props;
  const main = useReport(screen, search?.params ?? null, search?.run);
  const rows = main.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const lines = useReport(detailPath, search && row ? detailParams(row) : null, search?.run);
  const lineRows = row ? (lines.data?.rows ?? []) : [];
  const columns = PAY_COLUMNS[screen];
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>{conditions}</ConditionBar>
      <GridBox title="검색목록" className="h-2/5">
        <DataGrid columns={columns} rows={rows} loading={main.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <GridBox title="상세목록" note={row && String(row.day)} className="flex-1">
        <DataGrid columns={detail} rows={lineRows} loading={lines.isFetching} />
      </GridBox>
      <StatusLine result={main.data} error={main.error ?? lines.error} count={rows.length}>
        <PrintButtons doc={search ? printDoc(screen, search.label, search.branchName, columns, rows) : null} />
        <Excel screen={screen} label={search?.label ?? ''} columns={columns} rows={rows} button="요약 엑셀" />
        <Excel screen={screen} label={`${search?.label ?? ''} / ${row?.day ?? ''}`} columns={detail} rows={lineRows} name={detailName} button="상세 엑셀" />
      </StatusLine>
    </>
  );
}

export function Bm755({ me, active }: Props) {
  const at = useBranch(me, 'bm755');
  const kind = useKind(me, 1);
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [search, start] = useSearch();
  const onSearch = () => start({
    params: { ...at.params, kind: kind.value, from: toYmd(from), to: toYmd(to) },
    label: `지점: ${at.name} / 조회일자: ${from} ~ ${to} / 상품구분: ${kind.name}`, branchName: at.name,
  });
  return (
    <Summary screen="bm755" active={active} search={search} onSearch={onSearch}
      conditions={<>{at.select}{kind.select}<Period label="조회일자" from={from} to={to} onFrom={setFrom} onTo={setTo} /></>}
      detail={PAY_COLUMNS.bm755Lines} detailPath="bm755/lines" detailName="지불일보 상세"
      detailParams={(r) => ({ ...search!.params, from: String(r.key), to: String(r.key) })} />
  );
}

export function Bm756({ me, active }: Props) {
  const at = useBranch(me, 'bm756');
  const kind = useKind(me, 1);
  const [year, setYear] = useState(() => todayIso().slice(0, 4));
  const [search, start] = useSearch();
  const onSearch = () => start({
    params: { ...at.params, kind: kind.value, from: `${year}0101`, to: `${year}1231` },
    label: `지점: ${at.name} / 지불년도: ${year}년 / 상품구분: ${kind.name}`, branchName: at.name,
  });
  return (
    <Summary screen="bm756" active={active} search={search} onSearch={onSearch}
      conditions={(
        <>
          {at.select}
          {kind.select}
          <Field label="지불년도">
            <input className="field w-24" type="number" required min={2000} max={2099} value={year} onChange={(e) => setYear(e.target.value)} />
          </Field>
        </>
      )}
      detail={PAY_COLUMNS.bm755} detailPath="bm756/days" detailName="지불월보 일별"
      detailParams={(r) => {
        const month = String(r.key);
        const last = new Date(Date.UTC(+month.slice(0, 4), +month.slice(4, 6), 0)).getUTCDate();
        return { ...search!.params, from: `${month}01`, to: `${month}${last}` };
      }} />
  );
}

export function Bm753({ me, active }: Props) {
  const at = useBranch(me, 'bm753');
  const kind = useKind(me, 1);
  const [from, setFrom] = useState(() => monthsAgo(1));
  const [to, setTo] = useState(todayIso);
  const [bizName, setBizName] = useState('');
  const [search, start] = useSearch();
  const main = useReport('bm753', search?.params ?? null, search?.run);
  const rows = main.data?.rows ?? [];
  const columns = branchColumns(PAY_COLUMNS.bm753, search?.params.branch ?? at.branch);
  const [row, pick] = usePicked(rows);
  const lines = useReport('bm753/lines', search && row
    ? { branch: String(row.branchcode), bizCode: String(row.bizcode), from: search.params.from, to: search.params.to } : null, search?.run);
  const lineRows = row ? (lines.data?.rows ?? []) : [];
  const onSearch = () => start({
    params: { ...at.params, kind: kind.value, bizName, from: toYmd(from), to: toYmd(to) },
    label: `지점: ${at.name} / 지불일자: ${from} ~ ${to} / 매입처: ${bizName || '전체'} / 상품구분: ${kind.name}`, branchName: at.name,
  });
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {at.select}
        {kind.select}
        <Period label="지불일자" from={from} to={to} onFrom={setFrom} onTo={setTo} />
        <Field label="매입처명">
          <input className="field" value={bizName} maxLength={50} onChange={(e) => setBizName(e.target.value)} />
        </Field>
      </ConditionBar>
      <GridBox title="검색목록" className="h-3/5">
        <DataGrid columns={columns} rows={rows} loading={main.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <GridBox title="지불상세목록" note={row && `${row.branchname} · ${row.bizname}`} className="flex-1">
        <DataGrid columns={PAY_COLUMNS.bm753Lines} rows={lineRows} loading={lines.isFetching} />
      </GridBox>
      <StatusLine result={main.data} error={main.error ?? lines.error} count={rows.length}>
        <PrintButtons doc={search ? printDoc('bm753', search.label, search.branchName, columns, rows) : null} />
        <Excel screen="bm753" label={search?.label ?? ''} columns={columns} rows={rows} />
      </StatusLine>
    </>
  );
}
