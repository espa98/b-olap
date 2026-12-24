// 지불 잔액·집계·대비 (3단계 6번 묶음: uBM758, 759, 757, 761)
import { useEffect, useMemo, useState } from 'react';
import { PAY_COLUMNS, ratioPivot, SCREENS, type Me, type Row } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';
import { PrintButtons } from '../components/PrintView.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { Excel, printDoc, useBranch } from './pay.tsx';
import { useKind, useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }

/** uBM758: 매입처를 검색 창에서 골라 1년의 월별 잔액을 본다 */
export function Bm758({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [year, setYear] = useState(() => todayIso().slice(0, 4));
  const [biz, setBiz] = useState<CodeValue>({ name: '' });
  const [message, setMessage] = useState('');
  const [search, start] = useSearch();
  const report = useReport('bm758', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const columns = PAY_COLUMNS.bm758;
  const branchName = me.branches.find((b) => b.code === branch)?.name ?? branch;
  const onSearch = () => {
    if (!biz.code) return setMessage('매입처를 검색 창에서 골라 주세요');
    setMessage('');
    start({ params: { branch, year, bizCode: biz.code }, label: `지점: ${branchName} / 조회년도: ${year}년 / 매입처: ${biz.name}`, branchName });
  };
  // 합계 줄은 서버가 만든 행이라 인쇄에서는 다시 더하지 않는다
  const doc = search ? printDoc('bm758', search.label, search.branchName, columns, rows) : null;
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <Field label="조회년도">
          <input className="field w-24" type="number" required min={2000} max={2099} value={year} onChange={(e) => setYear(e.target.value)} />
        </Field>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        <CodeField target="biz" value={biz} onChange={setBiz} />
        {message && <span role="alert" className="text-red-700">{message}</span>}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} noTotals noSort />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <PrintButtons doc={doc && { ...doc, summary: 'none' }} />
        <Excel screen="bm758" label={search?.label ?? ''} columns={columns} rows={rows} />
      </StatusLine>
    </>
  );
}

export function Bm759({ me, active }: Props) {
  const at = useBranch(me, 'bm759');
  const kind = useKind(me, 1);
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [noEmpty, setNoEmpty] = useState(true);
  const [search, start] = useSearch();
  const report = useReport('bm759', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const onSearch = () => start({
    params: { ...at.params, kind: kind.value, from: toYmd(from), to: toYmd(to), noEmpty: noEmpty ? '1' : '0' },
    label: `지점: ${at.name} / 조회기간: ${from} ~ ${to} / 상품구분: ${kind.name}`, branchName: at.name,
  });
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {at.select}
        {kind.select}
        <Period label="조회기간" from={from} to={to} onFrom={setFrom} onTo={setTo} />
        <label className="flex items-center gap-1 whitespace-nowrap">
          <input type="checkbox" checked={noEmpty} onChange={(e) => setNoEmpty(e.target.checked)} />거래자료가 없는 매입처 제외
        </label>
      </ConditionBar>
      <GridBox title="검색목록" note="(년)은 올해 1월부터 종료일까지, (월)은 조회기간입니다" className="flex-1">
        <DataGrid columns={PAY_COLUMNS.bm759} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <Excel screen="bm759" label={search?.label ?? ''} columns={PAY_COLUMNS.bm759} rows={rows} />
      </StatusLine>
    </>
  );
}

const NO_ROWS: Row[] = [];

/** uBM757 매입대비, uBM761 매출대비 지불현황 */
function Ratio({ me, active, screen, word }: Props & { screen: 'bm757' | 'bm761'; word: string }) {
  const kind = useKind(me);
  const groups = useReport(`${screen}/groups`, {}).data?.rows ?? NO_ROWS;
  const [group, setGroup] = useState('0');
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [payFrom, setPayFrom] = useState(todayIso);
  const [payTo, setPayTo] = useState(todayIso);
  const [search, start] = useSearch();
  const report = useReport(screen, search?.params ?? null, search?.run);
  const { columns, rows } = useMemo(() => ratioPivot(report.data?.rows ?? NO_ROWS, word), [report.data, word]);
  useEffect(() => {
    if (groups.length && !groups.some((g) => String(g.kind) === group)) setGroup(String(groups[0].kind));
  }, [groups, group]);
  const groupName = groups.find((g) => String(g.kind) === group)?.kindname;
  const onSearch = () => start({
    params: { from: toYmd(from), to: toYmd(to), payFrom: toYmd(payFrom), payTo: toYmd(payTo), kind: kind.value, group },
    label: `${word}일자: ${from} ~ ${to} / 지불일자: ${payFrom} ~ ${payTo} / 상품구분: ${kind.name}${groupName ? ` / 지점 구분: ${groupName}` : ''}`,
    branchName: '',
  });
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <Period label={`${word}일자`} from={from} to={to} onFrom={setFrom} onTo={setTo} />
        <Period label="지불일자" from={payFrom} to={payTo} onFrom={setPayFrom} onTo={setPayTo} />
        {kind.select}
        {groups.length > 0 && (
          <Field label="지점 구분">
            <select className="field" value={group} onChange={(e) => setGroup(e.target.value)}>
              {groups.map((g) => <option key={String(g.kind)} value={String(g.kind)}>{g.kindname}</option>)}
            </select>
          </Field>
        )}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <Excel screen={screen} label={search?.label ?? ''} columns={columns} rows={rows} name={SCREENS[screen].title} />
      </StatusLine>
    </>
  );
}

export const Bm757 = (props: Props) => <Ratio {...props} screen="bm757" word="매입" />;
export const Bm761 = (props: Props) => <Ratio {...props} screen="bm761" word="매출" />;
