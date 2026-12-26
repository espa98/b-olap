// 1단계 4번 묶음: 영업분석 (uBM1011~1016, 1023), 지점별/매입처별 (uBM581, 589, 598)
import { useMemo, useState } from 'react';
import {
  ALL_BRANCHES, branchColumns, branchSalesColumns, branchSummary, goodsSalesColumns, kindParam, supplierBranchColumns, supplierColumns, withSupplierSubtotals, majorCategoryColumns, paymentColumns, SCREENS,
  type Column, type Me, type Row, type ScreenId,
} from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';

type Props = { me: Me; active: boolean };
type Search = { params: Record<string, string>; label: string; run: number };

const KINDS = ['전체', '일반', '특판'];

export const CHECKS = [['all', '전체사업부'], ['pos', '일반 매출'], ['dv1', '특판 매출'], ['dv2', '지점간이동'], ['dv3', '온라인매출']];

function AnalysisScreen({ me, active, screen, columns, mode, monthly }: Props & {
  screen: 'bm1011' | 'bm1012' | 'bm1013' | 'bm1014' | 'bm1015' | 'bm1016' | 'bm1023';
  columns: Column[];
  /** kind: 전체/일반/특판 목록, checks: 지점 분류와 매출 구분 체크 */
  mode: 'kind' | 'checks';
  monthly?: boolean;
}) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(() => (monthly ? todayIso().slice(0, 7) : todayIso()));
  const [to, setTo] = useState(() => (monthly ? todayIso().slice(0, 7) : todayIso()));
  const [kind2, setKind2] = useState('0');
  const [group, setGroup] = useState('0');
  const [checks, setChecks] = useState<string[]>(['all']);
  const [search, setSearch] = useState<Search | null>(null);
  const report = useReport(screen, search?.params ?? null, search?.run);
  const groups = useReport(`${screen}/groups`, mode === 'checks' ? {} : null);
  const groupRows: Row[] = groups.data?.rows ?? [];

  const onSearch = () => {
    let range = { from: toYmd(from), to: toYmd(to) };
    if (monthly) {
      const [y, m] = to.split('-').map(Number);
      range = { from: `${toYmd(from)}01`, to: `${toYmd(to)}${new Date(Date.UTC(y, m, 0)).getUTCDate()}` };
    }
    const sales = checks.length ? checks : ['all']; // 아무것도 고르지 않으면 전체
    if (!checks.length) setChecks(sales);
    const useGroup = branch === ALL_BRANCHES && groupRows.length > 0;
    const what = mode === 'kind' ? KINDS[Number(kind2)] : sales.map((v) => CHECKS.find(([k]) => k === v)![1]).join(', ');
    setSearch((s) => ({
      params: { ...range, branch, ...(mode === 'kind' ? { kind2 } : { sales: sales.join(','), ...(useGroup ? { group } : {}) }) },
      label: `지점: ${me.branches.find((b) => b.code === branch)?.name} / ${from} ~ ${to} / ${what}`,
      run: (s?.run ?? 0) + 1,
    }));
  };

  const title = SCREENS[screen as ScreenId].title;
  const rows = report.data?.rows ?? [];
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
        {groupRows.length > 0 && branch === ALL_BRANCHES && (
          <Field label="지점 분류">
            <select className="field" value={group} onChange={(e) => setGroup(e.target.value)}>
              {groupRows.map((g) => <option key={String(g.kind)} value={String(g.kind)}>{g.kindname}</option>)}
            </select>
          </Field>
        )}
        {monthly ? (
          <Field label="판매월">
            <input className="field" type="month" required value={from} onChange={(e) => setFrom(e.target.value)} />
            ~
            <input className="field" type="month" required value={to} onChange={(e) => setTo(e.target.value)} />
          </Field>
        ) : (
          <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
        )}
        {mode === 'kind' ? (
          <Field label="매출 구분">
            <select className="field" value={kind2} onChange={(e) => setKind2(e.target.value)}>
              {KINDS.map((k, i) => <option key={k} value={String(i)}>{k}</option>)}
            </select>
          </Field>
        ) : (
          <SalesChecks value={checks} onChange={setChecks} />
        )}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <ExcelButton screen={screen} rows={rows.length} condition={search?.label ?? ''} name={title} build={(x) => x.gridWorkbook(title, search!.label, columns, rows)} />
      </StatusLine>
    </>
  );
}

/** 매출 구분 체크: "전체"를 고르면 나머지를 풀고, 다른 것을 고르면 "전체"를 푼다 */
export function SalesChecks({ value, onChange }: { value: string[]; onChange: (v: string[]) => void }) {
  const toggle = (key: string) =>
    onChange(value.includes(key) ? value.filter((k) => k !== key) : key === 'all' ? ['all'] : [...value.filter((k) => k !== 'all'), key]);
  return (
    <fieldset className="flex items-center gap-2 whitespace-nowrap" aria-label="매출 구분">
      {CHECKS.map(([key, name]) => (
        <label key={key} className="flex items-center gap-1">
          <input type="checkbox" checked={value.includes(key)} onChange={() => toggle(key)} />
          {name}
        </label>
      ))}
    </fieldset>
  );
}

/** 지점별/매입처별 (uBM581, 598, 589) */
function TradeScreen({ me, active, screen }: Props & { screen: 'bm581' | 'bm598' | 'bm589' }) {
  const perBranch = screen === 'bm589';
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [group, setGroup] = useState('0');
  const [kind, setKind] = useState(me.kinds[0]?.kind ?? '0');
  const [bizName, setBizName] = useState('');
  const [checks, setChecks] = useState<string[]>(['all']);
  const [search, setSearch] = useState<Search | null>(null);
  const report = useReport(screen, search?.params ?? null, search?.run);
  const groups = useReport(`${screen}/groups`, {});
  const groupRows: Row[] = groups.data?.rows ?? [];
  const showGroup = groupRows.length > 0 && (perBranch || branch === ALL_BRANCHES);

  const onSearch = () => {
    const sales = checks.length ? checks : ['all'];
    if (!checks.length) setChecks(sales);
    const what = sales.map((v) => CHECKS.find(([k]) => k === v)![1]).join(', ');
    setSearch((s) => ({
      params: {
        from: toYmd(from), to: toYmd(to), sales: sales.join(','),
        kind: kindParam(me.kinds.find((k) => k.kind === kind) ?? { kind, name: '' }),
        ...(showGroup ? { group } : {}),
        ...(perBranch ? {} : { branch, bizName }),
      },
      label: `${perBranch ? '' : `지점: ${me.branches.find((b) => b.code === branch)?.name} / 매입처: ${bizName || '전체'} / `}${from} ~ ${to} / ${what}`,
      run: (s?.run ?? 0) + 1,
    }));
  };

  const data = report.data?.rows;
  // 지점별 화면(uBM589)은 지점을 고르지 않는다
  const shownBranch = perBranch ? ALL_BRANCHES : (report.data && search?.params.branch) || branch;
  const rows = useMemo(() => (screen === 'bm598' ? withSupplierSubtotals(data ?? [], shownBranch) : (data ?? [])), [screen, data, shownBranch]);
  const summary = useMemo(() => (screen === 'bm598' ? branchSummary(data ?? []) : []), [screen, data]);
  const columns = screen === 'bm581' ? supplierColumns : screen === 'bm598' ? branchColumns(supplierBranchColumns, shownBranch) : branchSalesColumns;
  const title = SCREENS[screen].title;
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {!perBranch && <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />}
        {showGroup && (
          <Field label="지점 분류">
            <select className="field" value={group} onChange={(e) => setGroup(e.target.value)}>
              {groupRows.map((g) => <option key={String(g.kind)} value={String(g.kind)}>{g.kindname}</option>)}
            </select>
          </Field>
        )}
        <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
        <Field label="상품 구분">
          <select className="field" value={kind} onChange={(e) => setKind(e.target.value)}>
            {me.kinds.map((k) => <option key={k.kind} value={k.kind}>{k.name}</option>)}
          </select>
        </Field>
        {!perBranch && (
          <Field label="매입처명">
            <input className="field" value={bizName} maxLength={50} onChange={(e) => setBizName(e.target.value)} />
          </Field>
        )}
        <SalesChecks value={checks} onChange={setChecks} />
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} noSort={screen === 'bm598'} />
      </GridBox>
      {screen === 'bm598' && (
        <GridBox title="지점별 합계" className="h-56">
          <DataGrid columns={branchColumns(supplierBranchColumns, shownBranch)} rows={summary} loading={report.isFetching} noTotals />
        </GridBox>
      )}
      <StatusLine result={report.data} error={report.error} count={data?.length ?? 0}>
        <ExcelButton screen={screen} rows={rows.length} condition={search?.label ?? ''} name={title} build={(x) => x.gridWorkbook(title, search!.label, columns, [...rows, ...summary.map((r) => ({ ...r, bizname: '지점별', nosum: 1 }))])} />
      </StatusLine>
    </>
  );
}

export const Bm581 = (p: Props) => <TradeScreen {...p} screen="bm581" />;
export const Bm589 = (p: Props) => <TradeScreen {...p} screen="bm589" />;
export const Bm598 = (p: Props) => <TradeScreen {...p} screen="bm598" />;

const PAY_DAY = paymentColumns('매출일자');
const PAY_MONTH = paymentColumns('매출월');
const GOODS_DAY = goodsSalesColumns('매출일자');
const GOODS_MONTH = goodsSalesColumns('매출월');

export const Bm1011 = (p: Props) => <AnalysisScreen {...p} screen="bm1011" columns={PAY_DAY} mode="kind" />;
export const Bm1012 = (p: Props) => <AnalysisScreen {...p} screen="bm1012" columns={GOODS_DAY} mode="kind" />;
export const Bm1013 = (p: Props) => <AnalysisScreen {...p} screen="bm1013" columns={PAY_DAY} mode="checks" />;
export const Bm1014 = (p: Props) => <AnalysisScreen {...p} screen="bm1014" columns={GOODS_DAY} mode="checks" />;
export const Bm1015 = (p: Props) => <AnalysisScreen {...p} screen="bm1015" columns={PAY_MONTH} mode="checks" monthly />;
export const Bm1016 = (p: Props) => <AnalysisScreen {...p} screen="bm1016" columns={GOODS_MONTH} mode="checks" monthly />;
export const Bm1023 = (p: Props) => <AnalysisScreen {...p} screen="bm1023" columns={majorCategoryColumns} mode="checks" />;
