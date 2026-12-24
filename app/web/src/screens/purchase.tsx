// 매입 화면 (2단계 1번 묶음: uBM251, 252, 254~257)
import { useState } from 'react';
import { BUY_COLUMNS, kindParam, SCREENS, type Me, type QueryResult, type Row, type ScreenId } from '../../../shared/screens.ts';
import { api, useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { bizParams, BranchSelect, ConditionBar, dashed, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';

interface Props { me: Me; active: boolean }
type Params = Record<string, string>;
interface Search { params: Params; label: string; branchName: string; run: number }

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

export function useBranchPeriod(me: Me) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const name = me.branches.find((b) => b.code === branch)?.name ?? branch;
  return {
    branch, setBranch, name,
    params: { branch, from: toYmd(from), to: toYmd(to) },
    label: `지점: ${name} / 매입일자: ${from} ~ ${to}`,
    select: <BranchSelect me={me} value={branch} onChange={setBranch} />,
    period: <Period label="매입일자" from={from} to={to} onFrom={setFrom} onTo={setTo} />,
  };
}

/** 저장할 때 상세를 한 번에 읽어 펼친 시트를 만든다 */
const nested = (screen: ScreenId, search: Search | null, main: Row[], columns: Parameters<typeof import('../excel.ts')['nestedWorkbook']>[2], key: string) =>
  async () => {
    const detail = await api<QueryResult>(`reports/${screen}/export`, { params: search!.params });
    return (x: typeof import('../excel.ts')) => x.nestedWorkbook(SCREENS[screen].title, search!.label, columns, main, detail.rows, key);
  };

export function Bm251({ me, active }: Props) {
  const at = useBranchPeriod(me);
  const kind = useKind(me);
  const [biz, setBiz] = useState<CodeValue>({ name: '' });
  const [search, start] = useSearch();
  const main = useReport('bm251', search?.params ?? null, search?.run);
  const mainRows = main.data?.rows ?? [];
  const [row, pick] = usePicked(mainRows);
  const period = (r: Row) => ({ branch: search!.params.branch, from: search!.params.from, to: search!.params.to, bizCode: String(r.bizcode) });
  const slips = useDetail('bm251/slips', search, row, period);
  const [slip, pickSlip] = usePicked(slips.rows);
  const lines = useDetail('bm251/lines', search, slip, (r) => ({ ...search!.params, buyNo: String(r.buy_no) }));

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value, ...bizParams(biz) },
    label: `${at.label} / 매입처: ${biz.name || '전체'} / 상품 구분: ${kind.name}`, branchName: at.name,
  });

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {at.select}
        {kind.select}
        <CodeField target="biz" value={biz} onChange={setBiz} />
        {at.period}
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-1/3">
          <DataGrid columns={BUY_COLUMNS.bm251Main} rows={mainRows} loading={main.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <div className="flex min-w-0 w-2/3 flex-col">
          <GridBox title="전표목록" note={row && `매입처명 : ${row.bizname}`} className="flex-1">
            <DataGrid columns={BUY_COLUMNS.bm251Slips} rows={slips.rows} loading={slips.isFetching} selected={slip} onSelect={pickSlip} />
          </GridBox>
          <GridBox title="상세목록" note={slip && `전표번호 : ${slip.buy_no}`} className="flex-1">
            <DataGrid columns={BUY_COLUMNS.bm251Lines} rows={lines.rows} loading={lines.isFetching} />
          </GridBox>
        </div>
      </div>
      <StatusLine result={main.data} error={main.error ?? slips.error ?? lines.error} count={mainRows.length}>
        <ExcelButton screen="bm251" rows={mainRows.length} condition={search?.label ?? ''} name={SCREENS.bm251.title}
          prepare={nested('bm251', search, mainRows, { main: BUY_COLUMNS.bm251Main, detail: BUY_COLUMNS.bm251Slips }, 'bizcode')} />
      </StatusLine>
    </>
  );
}

export function Bm252({ me, active }: Props) {
  const at = useBranchPeriod(me);
  const kind = useKind(me);
  const [pubName, setPubName] = useState('');
  const [search, start] = useSearch();
  const main = useReport('bm252', search?.params ?? null, search?.run);
  const mainRows = main.data?.rows ?? [];
  const [row, pick] = usePicked(mainRows);
  const detailParams = (r: Row) => {
    const { pubName: _, ...rest } = search!.params;
    return { ...rest, pubCode: String(r.pubcode) };
  };
  const slips = useDetail('bm252/slips', search, row, detailParams);
  const [slip, pickSlip] = usePicked(slips.rows);
  const lines = useDetail('bm252/lines', search, slip, (r) => ({ ...detailParams(r), buyNo: String(r.buy_no) }));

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
          <DataGrid columns={BUY_COLUMNS.bm252Main} rows={mainRows} loading={main.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <div className="flex min-w-0 w-2/3 flex-col">
          <GridBox title="전표목록" note={row && `출판사명 : ${row.pubname}`} className="flex-1">
            <DataGrid columns={BUY_COLUMNS.bm252Slips} rows={slips.rows} loading={slips.isFetching} selected={slip} onSelect={pickSlip} />
          </GridBox>
          <GridBox title="상세목록" note={slip && `전표번호 : ${slip.buy_no}`} className="flex-1">
            <DataGrid columns={BUY_COLUMNS.bm252Lines} rows={lines.rows} loading={lines.isFetching} />
          </GridBox>
        </div>
      </div>
      <StatusLine result={main.data} error={main.error ?? slips.error ?? lines.error} count={mainRows.length}>
        <ExcelButton screen="bm252" rows={mainRows.length} condition={search?.label ?? ''} name={SCREENS.bm252.title}
          prepare={nested('bm252', search, mainRows, { main: BUY_COLUMNS.bm252Main, detail: BUY_COLUMNS.bm252Slips }, 'pubcode')} />
      </StatusLine>
    </>
  );
}

export function Bm254({ me, active }: Props) {
  const at = useBranchPeriod(me);
  const kind = useKind(me, 1);
  const [goods, setGoods] = useState('');
  const [search, start] = useSearch();
  const main = useReport('bm254', search?.params ?? null, search?.run);
  const mainRows = main.data?.rows ?? [];
  const [row, pick] = usePicked(mainRows);
  const lines = useDetail('bm254/lines', search, row, (r) => ({
    branch: search!.params.branch, from: search!.params.from, to: search!.params.to, goodscode: String(r.goodscode),
  }));

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value, goods },
    label: `${at.label} / 도서: ${goods || '전체'} / 상품 구분: ${kind.name}`, branchName: at.name,
  });

  const info = row && `${row.goodsname} · ${row.pubname} · 정가 ${Number(row.price ?? 0).toLocaleString('ko-KR')}`;
  const doc: PrintDoc | null = search && row && lines.rows.length ? {
    screen: 'bm254', title: SCREENS.bm254.title, condition: search.label, summary: 'grand',
    left: [`상품명 : ${row.goodsname}`, `조회기간 : ${dashed(search.params.from)} ~ ${dashed(search.params.to)}`],
    right: [search.branchName], columns: BUY_COLUMNS.bm254Lines, rows: lines.rows,
  } : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {at.select}
        {kind.select}
        <Field label="도서명(코드)">
          <input className="field" value={goods} maxLength={50} onChange={(e) => setGoods(e.target.value)} />
        </Field>
        {at.period}
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-1/3">
          <DataGrid columns={BUY_COLUMNS.bm254Main} rows={mainRows} loading={main.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <GridBox title="전표목록" note={info} className="w-2/3">
          <DataGrid columns={BUY_COLUMNS.bm254Lines} rows={lines.rows} loading={lines.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={main.data} error={main.error ?? lines.error} count={mainRows.length}>
        <PrintButtons doc={doc} />
        <ExcelButton screen="bm254" rows={mainRows.length} condition={search?.label ?? ''} name={SCREENS.bm254.title}
          prepare={nested('bm254', search, mainRows, { main: BUY_COLUMNS.bm254Main, detail: BUY_COLUMNS.bm254Lines }, 'goodscode')} />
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

export function Bm256({ me, active }: Props) {
  const at = useBranchPeriod(me);
  const kind = useKind(me);
  const [search, start] = useSearch();
  const main = useReport('bm256', search?.params ?? null, search?.run);
  const mainRows = main.data?.rows ?? [];
  const [row, pick] = usePicked(mainRows);
  const slips = useDetail('bm256/slips', search, row, (r) => ({ ...search!.params, from: String(r.key), to: String(r.key) }));
  const [slip, pickSlip] = usePicked(slips.rows);
  const lines = useDetail('bm256/lines', search, slip, (r) => ({
    ...search!.params, from: String(row!.key), to: String(row!.key), buyNo: String(r.buy_no),
  }));

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value }, label: `${at.label} / 상품 구분: ${kind.name}`, branchName: at.name,
  });

  const doc: PrintDoc | null = search && mainRows.length ? {
    screen: 'bm256', title: SCREENS.bm256.title, condition: search.label, summary: 'grand',
    left: [`조회기간 : ${dashed(search.params.from)} ~ ${dashed(search.params.to)}`], right: [search.branchName],
    columns: BUY_COLUMNS.bm256Main, rows: mainRows,
  } : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {at.select}
        {kind.select}
        {at.period}
      </ConditionBar>
      <GridBox title="검색목록" className="h-2/5">
        <DataGrid columns={BUY_COLUMNS.bm256Main} rows={mainRows} loading={main.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <div className="flex min-h-0 flex-1">
        <GridBox title="전표목록" note={row && `일자 : ${row.reg_date}`} className="w-1/2">
          <DataGrid columns={BUY_COLUMNS.bm256Slips} rows={slips.rows} loading={slips.isFetching} selected={slip} onSelect={pickSlip} />
        </GridBox>
        <GridBox title="상세목록" note={slip && `전표번호 : ${slip.buy_no}`} className="w-1/2">
          <DataGrid columns={BUY_COLUMNS.bm255Lines} rows={lines.rows} loading={lines.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={main.data} error={main.error ?? slips.error ?? lines.error} count={mainRows.length}>
        <PrintButtons doc={doc} />
        <ExcelButton screen="bm256" rows={mainRows.length} condition={search?.label ?? ''} name={SCREENS.bm256.title}
          build={(x) => x.gridWorkbook(SCREENS.bm256.title, search!.label, BUY_COLUMNS.bm256Main, mainRows)} />
      </StatusLine>
    </>
  );
}

export function Bm257({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [year, setYear] = useState(() => todayIso().slice(0, 4));
  const kind = useKind(me);
  const [search, start] = useSearch();
  const main = useReport('bm257', search?.params ?? null, search?.run);
  const mainRows = main.data?.rows ?? [];
  const [row, pick] = usePicked(mainRows);
  const days = useDetail('bm257/days', search, row, (r) => {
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
    screen: 'bm257', title: SCREENS.bm257.title, condition: search.label, summary: 'grand',
    left: [`조회년도 : ${search.params.from.slice(0, 4)}년`], right: [search.branchName],
    columns: BUY_COLUMNS.bm257Main, rows: mainRows,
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
      <GridBox title="매입월보" className="h-2/5">
        <DataGrid columns={BUY_COLUMNS.bm257Main} rows={mainRows} loading={main.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <GridBox title="매입일보" note={row && `${row.reg_date}`} className="flex-1">
        <DataGrid columns={BUY_COLUMNS.bm257Days} rows={days.rows} loading={days.isFetching} />
      </GridBox>
      <StatusLine result={main.data} error={main.error ?? days.error} count={mainRows.length}>
        <PrintButtons doc={doc} />
        <ExcelButton screen="bm257" rows={mainRows.length} condition={search?.label ?? ''} name={SCREENS.bm257.title}
          build={(x) => x.gridWorkbook(SCREENS.bm257.title, search!.label, BUY_COLUMNS.bm257Main, mainRows)} />
      </StatusLine>
    </>
  );
}
