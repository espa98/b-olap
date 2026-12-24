// 특판 매출 (3단계 2번 묶음: uBM451, 453~458). 원본에는 인쇄가 없다
import { useState } from 'react';
import { SCREENS, SPECIAL_COLUMNS, type Column, type Me, type Row, type ScreenId } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { usePicked, useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }
type Params = Record<string, string>;

function useBranchRange(me: Me) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const name = me.branches.find((b) => b.code === branch)?.name ?? branch;
  return {
    params: { branch, from: toYmd(from), to: toYmd(to) },
    label: `지점: ${name} / 조회일자: ${from} ~ ${to}`,
    select: <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />,
    period: <Period label="조회일자" from={from} to={to} onFrom={setFrom} onTo={setTo} />,
  };
}

function Excel({ screen, label, columns, rows }: { screen: ScreenId; label: string; columns: Column[]; rows: Row[] }) {
  const title = SCREENS[screen].title;
  return <ExcelButton screen={screen} rows={rows.length} condition={label} name={title} build={(x) => x.gridWorkbook(title, label, columns, rows)} />;
}

/** uBM451, 455~457: 표 하나 */
function Single({ me, active, screen }: Props & { screen: 'bm451' | 'bm455' | 'bm456' | 'bm457' }) {
  const at = useBranchRange(me);
  const [search, start] = useSearch();
  const report = useReport(screen, search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const columns = SPECIAL_COLUMNS[screen];
  return (
    <>
      <ConditionBar active={active} onSearch={() => start({ params: at.params, label: at.label, branchName: '' })}>
        {at.select}
        {at.period}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <Excel screen={screen} label={search?.label ?? ''} columns={columns} rows={rows} />
      </StatusLine>
    </>
  );
}
export const Bm451 = (props: Props) => <Single {...props} screen="bm451" />;
export const Bm455 = (props: Props) => <Single {...props} screen="bm455" />;
export const Bm456 = (props: Props) => <Single {...props} screen="bm456" />;
export const Bm457 = (props: Props) => <Single {...props} screen="bm457" />;

/** 목록과 상세 두 표 */
function Master(props: {
  screen: 'bm453' | 'bm454' | 'bm458'; active: boolean; onSearch: () => void; conditions: React.ReactNode;
  search: { params: Params; label: string; run: number } | null;
  columns: Column[]; detail: Column[]; detailPath: string; detailParams: (row: Row) => Params; note: (row: Row) => string; stacked?: boolean;
}) {
  const { screen, active, onSearch, conditions, search, columns, detail, detailPath, detailParams, note, stacked } = props;
  const main = useReport(screen, search?.params ?? null, search?.run);
  const rows = main.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const lines = useReport(detailPath, search && row ? detailParams(row) : null, search?.run);
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>{conditions}</ConditionBar>
      <div className={`flex min-h-0 flex-1 ${stacked ? 'flex-col' : ''}`}>
        <GridBox title="검색목록" className={stacked ? 'h-2/5' : 'w-1/2'}>
          <DataGrid columns={columns} rows={rows} loading={main.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <GridBox title="상세목록" note={row && note(row)} className={stacked ? 'flex-1' : 'w-1/2'}>
          <DataGrid columns={detail} rows={row ? (lines.data?.rows ?? []) : []} loading={lines.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={main.data} error={main.error ?? lines.error} count={rows.length}>
        <Excel screen={screen} label={search?.label ?? ''} columns={columns} rows={rows} />
      </StatusLine>
    </>
  );
}

export function Bm453({ me, active }: Props) {
  const at = useBranchRange(me);
  const [search, start] = useSearch();
  return (
    <Master screen="bm453" active={active} search={search} onSearch={() => start({ params: at.params, label: at.label, branchName: '' })}
      conditions={<>{at.select}{at.period}</>} columns={SPECIAL_COLUMNS.bm453} detail={SPECIAL_COLUMNS.bm453Lines} stacked
      detailPath="bm453/lines" note={(r) => `일자 : ${r.day}`}
      detailParams={(r) => ({ branch: search!.params.branch, from: String(r.key), to: String(r.key) })} />
  );
}

export function Bm454({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [year, setYear] = useState(() => todayIso().slice(0, 4));
  const [search, start] = useSearch();
  const name = me.branches.find((b) => b.code === branch)?.name ?? branch;
  return (
    <Master screen="bm454" active={active} search={search} stacked
      onSearch={() => start({ params: { branch, from: `${year}0101`, to: `${year}1231` }, label: `지점: ${name} / 조회년도: ${year}년`, branchName: name })}
      conditions={(
        <>
          <Field label="조회년도">
            <input className="field w-24" type="number" required min={2000} max={2099} value={year} onChange={(e) => setYear(e.target.value)} />
          </Field>
          <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
        </>
      )}
      columns={SPECIAL_COLUMNS.bm454} detail={SPECIAL_COLUMNS.bm454Days} detailPath="bm454/days" note={(r) => String(r.day)}
      detailParams={(r) => {
        const month = String(r.key);
        const last = new Date(Date.UTC(+month.slice(0, 4), +month.slice(4, 6), 0)).getUTCDate();
        return { branch: search!.params.branch, from: `${month}01`, to: `${month}${last}` };
      }} />
  );
}

export function Bm458({ me, active }: Props) {
  const at = useBranchRange(me);
  const [goods, setGoods] = useState('');
  const [search, start] = useSearch();
  return (
    <Master screen="bm458" active={active} search={search}
      onSearch={() => start({ params: { ...at.params, goods }, label: `${at.label} / 상품명: ${goods || '전체'}`, branchName: '' })}
      conditions={(
        <>
          {at.select}
          {at.period}
          <Field label="상품명">
            <input className="field" value={goods} maxLength={50} onChange={(e) => setGoods(e.target.value)} />
          </Field>
        </>
      )}
      columns={SPECIAL_COLUMNS.bm458} detail={SPECIAL_COLUMNS.bm458Lines} detailPath="bm458/lines" note={(r) => `도서명 : ${r.goodsname}`}
      detailParams={(r) => ({ branch: search!.params.branch, from: search!.params.from, to: search!.params.to, goodscode: String(r.goodscode) })} />
  );
}
