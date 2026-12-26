// 예금 입금현황 (3단계 1번 묶음: uBM486~488). 원본에는 엑셀·인쇄가 없다
import { useState } from 'react';
import { branchColumns, DEPOSIT_COLUMNS, type Me } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { BranchSelect, ConditionBar, defaultBranch, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { usePicked, useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }

function Deposit({ me, active, screen }: Props & { screen: 'bm486' | 'bm487' | 'bm488' }) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [search, start] = useSearch();
  const main = useReport(screen, search?.params ?? null, search?.run);
  const rows = main.data?.rows ?? [];
  const columns = branchColumns(DEPOSIT_COLUMNS[screen], search?.params.branch ?? branch);
  const [row, pick] = usePicked(rows);
  const lines = useReport(`${screen}/lines`, search && row ? { ...search.params, branch: String(row.branchcode), key: String(row.key) } : null, search?.run);
  const lineRows = row ? (lines.data?.rows ?? []) : [];

  const onSearch = () => start({ params: { branch, from: toYmd(from), to: toYmd(to) }, label: '', branchName: '' });

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
        <Period label="조회일자" from={from} to={to} onFrom={setFrom} onTo={setTo} />
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-1/2">
          <DataGrid columns={columns} rows={rows} loading={main.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <GridBox title="상세목록" note={row && `${row.nickname} · ${row.label}`} className="w-1/2">
          <DataGrid columns={DEPOSIT_COLUMNS.lines} rows={lineRows} loading={lines.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={main.data} error={main.error ?? lines.error} count={rows.length} />
    </>
  );
}

export const Bm486 = (props: Props) => <Deposit {...props} screen="bm486" />;
export const Bm487 = (props: Props) => <Deposit {...props} screen="bm487" />;
export const Bm488 = (props: Props) => <Deposit {...props} screen="bm488" />;
