import { useCallback, useState } from 'react';
import { branchColumns, COLUMNS, SCREENS, type Me, type Row } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { PubBooks, PubByBranch, type PopupTarget } from './popups.tsx';

const title = SCREENS.bm654.title;

export function Bm654({ me, active }: { me: Me; active: boolean }) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [pubName, setPubName] = useState('');
  const [search, setSearch] = useState<{ params: Record<string, string>; label: string; run: number } | null>(null);
  const [picked, setPicked] = useState<Row>();
  const [popup, setPopup] = useState<{ kind: 'books' | 'branch'; target: PopupTarget } | null>(null);
  const report = useReport('bm654', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const selected = picked && rows.includes(picked) ? picked : rows[0];
  const columns = branchColumns(COLUMNS.bm654, search?.params.branch ?? branch);

  const onSearch = () =>
    setSearch((s) => ({
      params: { branch, from: toYmd(from), to: toYmd(to), pubName },
      label: `지점: ${me.branches.find((b) => b.code === branch)?.name} / 판매일자: ${from} ~ ${to} / 출판사: ${pubName || '전체'}`,
      run: (s?.run ?? 0) + 1,
    }));
  const open = (kind: 'books' | 'branch', row = selected) => {
    if (row && search) setPopup({ kind, target: { row, from: search.params.from, to: search.params.to } });
  };
  const close = useCallback(() => setPopup(null), []);

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
        <Field label="출판사명">
          <input className="field" value={pubName} maxLength={50} onChange={(e) => setPubName(e.target.value)} />
        </Field>
        <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={selected} onSelect={setPicked} onOpen={(row) => open('books', row)} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <button type="button" className="btn" disabled={!selected} onClick={() => open('branch')}>도서상세현황</button>
        <button type="button" className="btn" disabled={!selected} onClick={() => open('books')}>전표상세현황</button>
        <ExcelButton screen="bm654" rows={rows.length} condition={search?.label ?? ''} name={title} build={(x) => x.gridWorkbook(title, search!.label, columns, rows)} />
      </StatusLine>
      {popup?.kind === 'books' && <PubBooks target={popup.target} onClose={close} />}
      {popup?.kind === 'branch' && <PubByBranch me={me} target={popup.target} onClose={close} />}
    </>
  );
}
