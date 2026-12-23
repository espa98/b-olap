import { useState } from 'react';
import { COLUMNS, SCREENS, type Me, type QueryResult, type Row } from '../../../shared/screens.ts';
import { api, useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { bizParams, BranchSelect, ConditionBar, defaultBranch, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';

const title = SCREENS.bm151.title;

export function Bm151({ me, active }: { me: Me; active: boolean }) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [biz, setBiz] = useState<CodeValue>({ name: '' });
  const [search, setSearch] = useState<{ base: Record<string, string>; filter: Record<string, string>; label: string; run: number } | null>(null);
  const [pickedBiz, setPickedBiz] = useState<Row>();
  const [pickedPub, setPickedPub] = useState<Row>();

  const main = useReport('bm151', search ? { ...search.base, ...search.filter } : null, search?.run);
  const mainRows = main.data?.rows ?? [];
  const row = pickedBiz && mainRows.includes(pickedBiz) ? pickedBiz : mainRows[0];

  const pubs = useReport('bm151/pubs', search && row ? { ...search.base, bizCode: String(row.bizcode) } : null, search?.run);
  const pubRows = row ? (pubs.data?.rows ?? []) : [];
  const pub = pickedPub && pubRows.includes(pickedPub) ? pickedPub : pubRows[0];

  const goods = useReport(
    'bm151/goods',
    search && row && pub ? { ...search.base, bizCode: String(row.bizcode), pubCode: String(pub.pubcode) } : null,
    search?.run,
  );

  const onSearch = () => {
    setSearch((s) => ({
      base: { branch, from: toYmd(from), to: toYmd(to) },
      filter: bizParams(biz),
      label: `지점: ${me.branches.find((b) => b.code === branch)?.name} / 판매일자: ${from} ~ ${to} / 매입처: ${biz.name || '전체'}`,
      run: (s?.run ?? 0) + 1,
    }));
  };

  /** 엑셀에는 모든 매입처의 상세가 필요해 저장할 때 한 번에 읽는다 */
  const prepare = async () => {
    const detail = await api<QueryResult>('reports/bm151/export', { params: search!.base });
    return (x: typeof import('../excel.ts')) =>
      x.bm151Workbook(search!.label, { main: COLUMNS.bm151Main, pub: COLUMNS.bm151Pub, goods: COLUMNS.bm151Goods }, mainRows, detail.rows);
  };

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
        <CodeField target="biz" value={biz} onChange={setBiz} />
        <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-2/5">
          <DataGrid columns={COLUMNS.bm151Main} rows={mainRows} loading={main.isFetching} selected={row} onSelect={setPickedBiz} />
        </GridBox>
        <div className="flex w-3/5 min-w-0 flex-col">
          <GridBox title="상세목록" note={row && `매입처명 : ${row.bizname}`} className="h-2/5">
            <DataGrid columns={COLUMNS.bm151Pub} rows={pubRows} loading={pubs.isFetching} selected={pub} onSelect={setPickedPub} />
          </GridBox>
          <GridBox title="상세목록" note={pub && `출판사명 : ${pub.pubname}`} className="h-3/5">
            <DataGrid columns={COLUMNS.bm151Goods} rows={pub ? (goods.data?.rows ?? []) : []} loading={goods.isFetching} />
          </GridBox>
        </div>
      </div>
      <StatusLine result={main.data} error={main.error ?? pubs.error ?? goods.error} count={mainRows.length}>
        <ExcelButton screen="bm151" rows={mainRows.length} condition={search?.label ?? ''} name={title} prepare={prepare} />
      </StatusLine>
    </>
  );
}
