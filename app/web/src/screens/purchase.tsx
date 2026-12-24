// 매입 화면 (uBM251, 252, 254~257)과 같은 틀의 반품 화면 (uBM351, 352, 354, 356, 357)
import { useState } from 'react';
import { BUY_COLUMNS, kindParam, RETURN_COLUMNS, SCREENS, type Column, type Me, type QueryResult, type Row, type ScreenId } from '../../../shared/screens.ts';
import { api, useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { bizParams, BranchSelect, ConditionBar, dashed, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';

interface Props { me: Me; active: boolean }
type Params = Record<string, string>;
interface Search { params: Params; label: string; branchName: string; run: number; bizName?: string }

/** 조회 버튼을 누른 때의 조건 */
export function useSearch() {
  const [search, setSearch] = useState<Search | null>(null);
  const start = (next: Omit<Search, 'run'>) => setSearch((s) => ({ ...next, run: (s?.run ?? 0) + 1 }));
  return [search, start] as const;
}

/** 목록에서 고른 줄. 고르지 않았거나 다시 조회했으면 첫 줄 */
export function usePicked(rows: Row[]) {
  const [picked, setPicked] = useState<Row>();
  return [picked && rows.includes(picked) ? picked : rows[0], setPicked] as const;
}

/** 고른 줄의 상세. 줄이 없으면 조회하지 않고 빈 표 */
function useDetail(path: string, search: Search | null, row: Row | undefined, params: (row: Row) => Params) {
  const report = useReport(path, search && row ? params(row) : null, search?.run);
  return { ...report, rows: row ? (report.data?.rows ?? []) : [] };
}

/** 상품 구분. `initial`은 원본이 처음 고르는 순번 */
export function useKind(me: Me, initial = 0) {
  const [kind, setKind] = useState(me.kinds[initial]?.kind ?? me.kinds[0]?.kind ?? '');
  const picked = me.kinds.find((k) => k.kind === kind) ?? { kind, name: '' };
  const select = (
    <Field label="상품 구분">
      <select className="field" value={kind} onChange={(e) => setKind(e.target.value)}>
        {me.kinds.map((k) => (
          <option key={k.kind} value={k.kind}>{k.name}</option>
        ))}
      </select>
    </Field>
  );
  return { value: kindParam(picked), name: picked.name, select };
}

export function useBranchPeriod(me: Me, dateLabel = '매입일자') {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const name = me.branches.find((b) => b.code === branch)?.name ?? branch;
  return {
    branch, setBranch, name,
    params: { branch, from: toYmd(from), to: toYmd(to) },
    label: `지점: ${name} / ${dateLabel}: ${from} ~ ${to}`,
    select: <BranchSelect me={me} value={branch} onChange={setBranch} />,
    period: <Period label={dateLabel} from={from} to={to} onFrom={setFrom} onTo={setTo} />,
  };
}

/** 저장할 때 상세를 한 번에 읽어 펼친 시트를 만든다 */
const nested = (screen: ScreenId, search: Search | null, main: Row[], columns: Parameters<typeof import('../excel.ts')['nestedWorkbook']>[2], key: string) =>
  async () => {
    const detail = await api<QueryResult>(`reports/${screen}/export`, { params: search!.params });
    return (x: typeof import('../excel.ts')) => x.nestedWorkbook(SCREENS[screen].title, search!.label, columns, main, detail.rows, key);
  };

interface Columns3 { main: Column[]; slips: Column[]; lines: Column[] }

/** 매입처 → 전표 → 도서. `basis`는 uBM351의 확정일자·등록일자 선택 */
function ByBiz({ me, active, screen, columns, dateLabel, basis }: Props & {
  screen: 'bm251' | 'bm351'; columns: Columns3; dateLabel: string; basis?: boolean;
}) {
  const [by, setBy] = useState('0');
  const at = useBranchPeriod(me, basis && by === '1' ? '등록일자' : dateLabel);
  const kind = useKind(me);
  const [biz, setBiz] = useState<CodeValue>({ name: '' });
  const [search, start] = useSearch();
  const main = useReport(screen, search?.params ?? null, search?.run);
  const mainRows = main.data?.rows ?? [];
  const [row, pick] = usePicked(mainRows);
  const period = (r: Row) => {
    const { branch, from, to, basis } = search!.params;
    return { branch, from, to, bizCode: String(r.bizcode), ...(basis ? { basis } : {}) };
  };
  const slips = useDetail(`${screen}/slips`, search, row, period);
  const [slip, pickSlip] = usePicked(slips.rows);
  const lines = useDetail(`${screen}/lines`, search, slip, (r) => ({
    branch: search!.params.branch, from: search!.params.from, to: search!.params.to, buyNo: String(r.buy_no),
  }));

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value, ...bizParams(biz), ...(basis ? { basis: by } : {}) },
    label: `${at.label} / 매입처: ${biz.name || '전체'} / 상품 구분: ${kind.name}`, branchName: at.name,
  });

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {at.select}
        {kind.select}
        <CodeField target="biz" value={biz} onChange={setBiz} />
        {basis && (
          <select className="field" aria-label="일자 기준" value={by} onChange={(e) => setBy(e.target.value)}>
            <option value="0">확정일자</option>
            <option value="1">등록일자</option>
          </select>
        )}
        {at.period}
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-1/3">
          <DataGrid columns={columns.main} rows={mainRows} loading={main.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <div className="flex min-w-0 w-2/3 flex-col">
          <GridBox title="전표목록" note={row && `매입처명 : ${row.bizname}`} className="flex-1">
            <DataGrid columns={columns.slips} rows={slips.rows} loading={slips.isFetching} selected={slip} onSelect={pickSlip} />
          </GridBox>
          <GridBox title="상세목록" note={slip && `전표번호 : ${slip.buy_no}`} className="flex-1">
            <DataGrid columns={columns.lines} rows={lines.rows} loading={lines.isFetching} />
          </GridBox>
        </div>
      </div>
      <StatusLine result={main.data} error={main.error ?? slips.error ?? lines.error} count={mainRows.length}>
        <ExcelButton screen={screen} rows={mainRows.length} condition={search?.label ?? ''} name={SCREENS[screen].title}
          prepare={nested(screen, search, mainRows, { main: columns.main, detail: columns.slips }, 'bizcode')} />
      </StatusLine>
    </>
  );
}

function ByPub({ me, active, screen, columns, dateLabel }: Props & { screen: 'bm252' | 'bm352'; columns: Columns3; dateLabel: string }) {
  const at = useBranchPeriod(me, dateLabel);
  const kind = useKind(me);
  const [pubName, setPubName] = useState('');
  const [search, start] = useSearch();
  const main = useReport(screen, search?.params ?? null, search?.run);
  const mainRows = main.data?.rows ?? [];
  const [row, pick] = usePicked(mainRows);
  const detailParams = (r: Row) => {
    const { pubName: _, ...rest } = search!.params;
    return { ...rest, pubCode: String(r.pubcode) };
  };
  const slips = useDetail(`${screen}/slips`, search, row, detailParams);
  const [slip, pickSlip] = usePicked(slips.rows);
  const lines = useDetail(`${screen}/lines`, search, slip, (r) => ({ ...detailParams(r), buyNo: String(r.buy_no) }));

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value, pubName },
    label: `${at.label} / 출판사: ${pubName || '전체'} / 상품 구분: ${kind.name}`, branchName: at.name,
  });

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {at.select}
        {kind.select}
        <Field label="출판사명">
          <input className="field" value={pubName} maxLength={50} onChange={(e) => setPubName(e.target.value)} />
        </Field>
        {at.period}
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-1/3">
          <DataGrid columns={columns.main} rows={mainRows} loading={main.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <div className="flex min-w-0 w-2/3 flex-col">
          <GridBox title="전표목록" note={row && `출판사명 : ${row.pubname}`} className="flex-1">
            <DataGrid columns={columns.slips} rows={slips.rows} loading={slips.isFetching} selected={slip} onSelect={pickSlip} />
          </GridBox>
          <GridBox title="상세목록" note={slip && `전표번호 : ${slip.buy_no}`} className="flex-1">
            <DataGrid columns={columns.lines} rows={lines.rows} loading={lines.isFetching} />
          </GridBox>
        </div>
      </div>
      <StatusLine result={main.data} error={main.error ?? slips.error ?? lines.error} count={mainRows.length}>
        <ExcelButton screen={screen} rows={mainRows.length} condition={search?.label ?? ''} name={SCREENS[screen].title}
          prepare={nested(screen, search, mainRows, { main: columns.main, detail: columns.slips }, 'pubcode')} />
      </StatusLine>
    </>
  );
}

/** `withKind`: 원본 uBM354에는 상품 구분이 없다 */
function ByGoods({ me, active, screen, columns, dateLabel, withKind }: Props & {
  screen: 'bm254' | 'bm354'; columns: { main: Column[]; lines: Column[] }; dateLabel: string; withKind?: boolean;
}) {
  const at = useBranchPeriod(me, dateLabel);
  const kind = useKind(me, 1);
  const [goods, setGoods] = useState('');
  const [search, start] = useSearch();
  const main = useReport(screen, search?.params ?? null, search?.run);
  const mainRows = main.data?.rows ?? [];
  const [row, pick] = usePicked(mainRows);
  const lines = useDetail(`${screen}/lines`, search, row, (r) => ({
    branch: search!.params.branch, from: search!.params.from, to: search!.params.to, goodscode: String(r.goodscode),
  }));

  const onSearch = () => start({
    params: { ...at.params, ...(withKind ? { kind: kind.value } : {}), goods },
    label: `${at.label} / 도서: ${goods || '전체'}${withKind ? ` / 상품 구분: ${kind.name}` : ''}`, branchName: at.name,
  });

  const info = row && `${row.goodsname} · ${row.pubname} · 정가 ${Number(row.price ?? 0).toLocaleString('ko-KR')}`;
  const doc: PrintDoc | null = search && row && lines.rows.length ? {
    screen, title: SCREENS[screen].title, condition: search.label, summary: 'grand',
    left: [`상품명 : ${row.goodsname}`, `조회기간 : ${dashed(search.params.from)} ~ ${dashed(search.params.to)}`],
    right: [search.branchName], columns: columns.lines, rows: lines.rows,
  } : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {at.select}
        {withKind && kind.select}
        <Field label="도서명(코드)">
          <input className="field" value={goods} maxLength={50} onChange={(e) => setGoods(e.target.value)} />
        </Field>
        {at.period}
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-1/3">
          <DataGrid columns={columns.main} rows={mainRows} loading={main.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <GridBox title="전표목록" note={info} className="w-2/3">
          <DataGrid columns={columns.lines} rows={lines.rows} loading={lines.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={main.data} error={main.error ?? lines.error} count={mainRows.length}>
        <PrintButtons doc={doc} />
        <ExcelButton screen={screen} rows={mainRows.length} condition={search?.label ?? ''} name={SCREENS[screen].title}
          prepare={nested(screen, search, mainRows, { main: columns.main, detail: columns.lines }, 'goodscode')} />
      </StatusLine>
    </>
  );
}

export function Bm255({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [day, setDay] = useState(todayIso);
  const [buyNo, setBuyNo] = useState('');
  const [search, start] = useSearch();
  const main = useReport('bm255', search?.params ?? null, search?.run);
  const mainRows = main.data?.rows ?? [];
  const [row, pick] = usePicked(mainRows);
  const lines = useDetail('bm255/lines', search, row, (r) => ({
    branch: search!.params.branch, from: search!.params.from, to: search!.params.to, buyNo: String(r.buy_no),
  }));
  const branchName = me.branches.find((b) => b.code === branch)?.name ?? branch;

  const onSearch = () => start({
    params: { branch, from: toYmd(day), to: toYmd(day), buyNo },
    label: `지점: ${branchName} / 매입일자: ${day} / 전표번호: ${buyNo || '전체'}`, branchName,
  });

  const doc: PrintDoc | null = search && row && lines.rows.length ? {
    screen: 'bm255', title: SCREENS.bm255.title, condition: search.label, summary: 'grand',
    left: [`매입일자 : ${dashed(search.params.from)} / 전표번호 : ${row.slip}`, `매입처명 : ${row.bizname}`],
    right: [search.branchName], columns: BUY_COLUMNS.bm255Lines, rows: lines.rows,
  } : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        <Field label="전표번호">
          <input className="field" value={buyNo} maxLength={20} onChange={(e) => setBuyNo(e.target.value)} />
        </Field>
        <Field label="매입일자">
          <input className="field" type="date" required value={day} onChange={(e) => setDay(e.target.value)} />
        </Field>
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-2/5">
          <DataGrid columns={BUY_COLUMNS.bm255Main} rows={mainRows} loading={main.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <GridBox title="전표목록" note={row && `전표번호 : ${row.slip}`} className="w-3/5">
          <DataGrid columns={BUY_COLUMNS.bm255Lines} rows={lines.rows} loading={lines.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={main.data} error={main.error ?? lines.error} count={mainRows.length}>
        <PrintButtons doc={doc} />
        <ExcelButton screen="bm255" rows={mainRows.length} condition={search?.label ?? ''} name={SCREENS.bm255.title}
          prepare={nested('bm255', search, mainRows, { main: BUY_COLUMNS.bm255Main, detail: BUY_COLUMNS.bm255Lines }, 'buy_no')} />
      </StatusLine>
    </>
  );
}

function Daily({ me, active, screen, columns, dateLabel }: Props & { screen: 'bm256' | 'bm356'; columns: Columns3; dateLabel: string }) {
  const at = useBranchPeriod(me, dateLabel);
  const kind = useKind(me);
  const [search, start] = useSearch();
  const main = useReport(screen, search?.params ?? null, search?.run);
  const mainRows = main.data?.rows ?? [];
  const [row, pick] = usePicked(mainRows);
  const slips = useDetail(`${screen}/slips`, search, row, (r) => ({ ...search!.params, from: String(r.key), to: String(r.key) }));
  const [slip, pickSlip] = usePicked(slips.rows);
  const lines = useDetail(`${screen}/lines`, search, slip, (r) => ({
    ...search!.params, from: String(row!.key), to: String(row!.key), buyNo: String(r.buy_no),
  }));

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value }, label: `${at.label} / 상품 구분: ${kind.name}`, branchName: at.name,
  });

  const doc: PrintDoc | null = search && mainRows.length ? {
    screen, title: SCREENS[screen].title, condition: search.label, summary: 'grand',
    left: [`조회기간 : ${dashed(search.params.from)} ~ ${dashed(search.params.to)}`], right: [search.branchName],
    columns: columns.main, rows: mainRows,
  } : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {at.select}
        {kind.select}
        {at.period}
      </ConditionBar>
      <GridBox title="검색목록" className="h-2/5">
        <DataGrid columns={columns.main} rows={mainRows} loading={main.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <div className="flex min-h-0 flex-1">
        <GridBox title="전표목록" note={row && `일자 : ${row.reg_date}`} className="w-1/2">
          <DataGrid columns={columns.slips} rows={slips.rows} loading={slips.isFetching} selected={slip} onSelect={pickSlip} />
        </GridBox>
        <GridBox title="상세목록" note={slip && `전표번호 : ${slip.buy_no}`} className="w-1/2">
          <DataGrid columns={columns.lines} rows={lines.rows} loading={lines.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={main.data} error={main.error ?? slips.error ?? lines.error} count={mainRows.length}>
        <PrintButtons doc={doc} />
        <ExcelButton screen={screen} rows={mainRows.length} condition={search?.label ?? ''} name={SCREENS[screen].title}
          build={(x) => x.gridWorkbook(SCREENS[screen].title, search!.label, columns.main, mainRows)} />
      </StatusLine>
    </>
  );
}

function Monthly({ me, active, screen, columns }: Props & { screen: 'bm257' | 'bm357'; columns: { main: Column[]; days: Column[] } }) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [year, setYear] = useState(() => todayIso().slice(0, 4));
  const kind = useKind(me);
  const [search, start] = useSearch();
  const main = useReport(screen, search?.params ?? null, search?.run);
  const mainRows = main.data?.rows ?? [];
  const [row, pick] = usePicked(mainRows);
  const days = useDetail(`${screen}/days`, search, row, (r) => {
    const month = String(r.key);
    const last = new Date(Date.UTC(+month.slice(0, 4), +month.slice(4, 6), 0)).getUTCDate();
    return { ...search!.params, from: `${month}01`, to: `${month}${last}` };
  });
  const branchName = me.branches.find((b) => b.code === branch)?.name ?? branch;

  const onSearch = () => start({
    params: { branch, from: `${year}0101`, to: `${year}1231`, kind: kind.value },
    label: `지점: ${branchName} / 조회년도: ${year}년 / 상품 구분: ${kind.name}`, branchName,
  });

  const doc: PrintDoc | null = search && mainRows.length ? {
    screen, title: SCREENS[screen].title, condition: search.label, summary: 'grand',
    left: [`조회년도 : ${search.params.from.slice(0, 4)}년`], right: [search.branchName],
    columns: columns.main, rows: mainRows,
  } : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        {kind.select}
        <Field label="조회년도">
          <input className="field w-24" type="number" required min={2000} max={2099} value={year} onChange={(e) => setYear(e.target.value)} />
        </Field>
      </ConditionBar>
      <GridBox title={screen === 'bm257' ? '매입월보' : '반품월보'} className="h-2/5">
        <DataGrid columns={columns.main} rows={mainRows} loading={main.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <GridBox title={screen === 'bm257' ? '매입일보' : '반품일보'} note={row && `${row.reg_date}`} className="flex-1">
        <DataGrid columns={columns.days} rows={days.rows} loading={days.isFetching} />
      </GridBox>
      <StatusLine result={main.data} error={main.error ?? days.error} count={mainRows.length}>
        <PrintButtons doc={doc} />
        <ExcelButton screen={screen} rows={mainRows.length} condition={search?.label ?? ''} name={SCREENS[screen].title}
          build={(x) => x.gridWorkbook(SCREENS[screen].title, search!.label, columns.main, mainRows)} />
      </StatusLine>
    </>
  );
}

const B = BUY_COLUMNS;
const R = RETURN_COLUMNS;
export const Bm251 = (props: Props) => <ByBiz {...props} screen="bm251" dateLabel="매입일자" columns={{ main: B.bm251Main, slips: B.bm251Slips, lines: B.bm251Lines }} />;
export const Bm351 = (props: Props) => <ByBiz {...props} screen="bm351" dateLabel="확정일자" basis columns={{ main: R.bm351Main, slips: R.bm351Slips, lines: R.bm351Lines }} />;
export const Bm252 = (props: Props) => <ByPub {...props} screen="bm252" dateLabel="매입일자" columns={{ main: B.bm252Main, slips: B.bm252Slips, lines: B.bm252Lines }} />;
export const Bm352 = (props: Props) => <ByPub {...props} screen="bm352" dateLabel="반품일자" columns={{ main: R.bm352Main, slips: R.bm352Slips, lines: R.bm352Lines }} />;
export const Bm254 = (props: Props) => <ByGoods {...props} screen="bm254" dateLabel="매입일자" withKind columns={{ main: B.bm254Main, lines: B.bm254Lines }} />;
export const Bm354 = (props: Props) => <ByGoods {...props} screen="bm354" dateLabel="반품일자" columns={{ main: R.bm354Main, lines: R.bm354Lines }} />;
export const Bm256 = (props: Props) => <Daily {...props} screen="bm256" dateLabel="매입일자" columns={{ main: B.bm256Main, slips: B.bm256Slips, lines: B.bm255Lines }} />;
export const Bm356 = (props: Props) => <Daily {...props} screen="bm356" dateLabel="반품일자" columns={{ main: R.bm356Main, slips: R.bm356Slips, lines: R.bm356Lines }} />;
export const Bm257 = (props: Props) => <Monthly {...props} screen="bm257" columns={{ main: B.bm257Main, days: B.bm257Days }} />;
export const Bm357 = (props: Props) => <Monthly {...props} screen="bm357" columns={{ main: R.bm357Main, days: R.bm357Days }} />;

