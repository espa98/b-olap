import { useState } from 'react';
import { COLUMNS, SCREENS, type Me, type QueryResult, type Row } from '../../../shared/screens.ts';
import { api, useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';

const title = SCREENS.bm152.title;

export function Bm152({ me, active }: { me: Me; active: boolean }) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [pubName, setPubName] = useState('');
  const [search, setSearch] = useState<{ base: Record<string, string>; pubName: string; label: string; run: number } | null>(null);
  const [picked, setPicked] = useState<Row>();

  const main = useReport('bm152', search ? { ...search.base, pubName: search.pubName } : null, search?.run);
  const mainRows = main.data?.rows ?? [];
  const row = picked && mainRows.includes(picked) ? picked : mainRows[0];
  const goods = useReport('bm152/goods', search && row ? { ...search.base, pubCode: String(row.pubcode) } : null, search?.run);

  const onSearch = () =>
    setSearch((s) => ({
      base: { branch, from: toYmd(from), to: toYmd(to) },
      pubName,
      label: `지점: ${me.branches.find((b) => b.code === branch)?.name} / 판매일자: ${from} ~ ${to} / 출판사: ${pubName || '전체'}`,
      run: (s?.run ?? 0) + 1,
    }));

  /** 엑셀에는 모든 출판사의 도서가 필요해 저장할 때 한 번에 읽는다 */
  const prepare = async () => {
    const detail = await api<QueryResult>('reports/bm152/export', { params: search!.base });
    return (x: typeof import('../excel.ts')) =>
      x.bm152Workbook(search!.label, { main: COLUMNS.bm152Main, goods: COLUMNS.bm151Goods }, mainRows, detail.rows);
  };

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
        <Field label="출판사명">
          <input className="field" value={pubName} maxLength={50} onChange={(e) => setPubName(e.target.value)} />
        </Field>
        <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-2/5">
          <DataGrid columns={COLUMNS.bm152Main} rows={mainRows} loading={main.isFetching} selected={row} onSelect={setPicked} />
        </GridBox>
        <GridBox title="상세목록" note={row && `출판사명 : ${row.pubname}`} className="w-3/5">
          <DataGrid columns={COLUMNS.bm151Goods} rows={row ? (goods.data?.rows ?? []) : []} loading={goods.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={main.data} error={main.error ?? goods.error} count={mainRows.length}>
        <ExcelButton screen="bm152" rows={mainRows.length} condition={search?.label ?? ''} name={title} prepare={prepare} />
      </StatusLine>
    </>
  );
}
