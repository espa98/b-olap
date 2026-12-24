// 특판 집계·잔액·원장 (3단계 3번 묶음: uBM459, 460, 461, 452). 원본에는 인쇄가 없다
import { useState } from 'react';
import { LEDGER_COLUMNS, SCREENS, type Me } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }
type Screen = keyof typeof LEDGER_COLUMNS;

function Ledger({ me, active, screen }: Props & { screen: Screen }) {
  const oneCustomer = screen === 'bm452' || screen === 'bm460';
  const byYear = screen === 'bm460';
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [year, setYear] = useState(() => todayIso().slice(0, 4));
  const [customer, setCustomer] = useState<CodeValue>({ name: '' });
  const [noZero, setNoZero] = useState(false);
  const [onlySales, setOnlySales] = useState(false);
  const [message, setMessage] = useState('');
  const [search, start] = useSearch();
  const report = useReport(screen, search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const title = SCREENS[screen].title;
  const columns = LEDGER_COLUMNS[screen];
  const branchName = me.branches.find((b) => b.code === branch)?.name ?? branch;

  const onSearch = () => {
    // 원장·월별 잔액은 원본처럼 매출처를 검색 창에서 골라야 한다
    if (oneCustomer && !customer.code) return setMessage('매출처를 검색 창에서 골라 주세요');
    setMessage('');
    const range = byYear ? { from: `${year}0101`, to: `${year}1231` } : { from: toYmd(from), to: toYmd(to) };
    const extra: Record<string, string> = oneCustomer ? { bizCode: customer.code! }
      : screen === 'bm461' ? { bizName: customer.name, noZero: noZero ? '1' : '0', onlySales: onlySales ? '1' : '0' } : {};
    const when = byYear ? `조회년도: ${year}년` : `조회일자: ${from} ~ ${to}`;
    start({ params: { branch, ...range, ...extra }, label: `지점: ${branchName} / ${when}${customer.name ? ` / 매출처: ${customer.name}` : ''}`, branchName });
  };

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} allowAll={screen !== 'bm452'} />
        {byYear ? (
          <Field label="조회년도">
            <input className="field w-24" type="number" required min={2000} max={2099} value={year} onChange={(e) => setYear(e.target.value)} />
          </Field>
        ) : <Period label="조회일자" from={from} to={to} onFrom={setFrom} onTo={setTo} />}
        {oneCustomer && <CodeField target="customer" value={customer} onChange={setCustomer} />}
        {screen === 'bm461' && (
          <>
            <Field label="매출처명">
              <input className="field" value={customer.name} maxLength={50} onChange={(e) => setCustomer({ name: e.target.value })} />
            </Field>
            <label className="flex items-center gap-1 whitespace-nowrap">
              <input type="checkbox" checked={noZero} onChange={(e) => setNoZero(e.target.checked)} />현잔액 0 제외
            </label>
            <label className="flex items-center gap-1 whitespace-nowrap">
              <input type="checkbox" checked={onlySales} onChange={(e) => setOnlySales(e.target.checked)} />매출자료 있는 매출처만
            </label>
          </>
        )}
        {message && <span role="alert" className="text-red-700">{message}</span>}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} noTotals={oneCustomer} noSort={oneCustomer} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <ExcelButton screen={screen} rows={rows.length} condition={search?.label ?? ''} name={title}
          build={(x) => x.gridWorkbook(title, search!.label, columns, rows, oneCustomer)} />
      </StatusLine>
    </>
  );
}

export const Bm452 = (props: Props) => <Ledger {...props} screen="bm452" />;
export const Bm459 = (props: Props) => <Ledger {...props} screen="bm459" />;
export const Bm460 = (props: Props) => <Ledger {...props} screen="bm460" />;
export const Bm461 = (props: Props) => <Ledger {...props} screen="bm461" />;
