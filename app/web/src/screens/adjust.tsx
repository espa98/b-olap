// 장부대조·조정 현황 (3단계 9번 묶음: uBM706, 709). 원본의 등록·수정·삭제는 만들지 않는다(B형)
import { useState } from 'react';
import { ADJUST_COLUMNS, compareColumns, SCREENS, type Me } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { bizParams, BranchSelect, ConditionBar, defaultBranch, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { Excel } from './pay.tsx';
import { useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }

/** 원본 기본값: 한 달 전부터 오늘 */
const monthAgo = () => {
  const d = new Date(`${todayIso()}T00:00:00Z`);
  d.setUTCMonth(d.getUTCMonth() - 1);
  return d.toISOString().slice(0, 10);
};

function Adjust({ me, active, screen, dateLabel }: Props & { screen: 'bm706' | 'bm709'; dateLabel: string }) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(monthAgo);
  const [to, setTo] = useState(todayIso);
  const [biz, setBiz] = useState<CodeValue>({ name: '' });
  const [search, start] = useSearch();
  const report = useReport(screen, search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const nameOf = (code: string) => me.branches.find((b) => b.code === code)?.name ?? code;
  const columns = screen === 'bm709' ? ADJUST_COLUMNS.bm709 : compareColumns(search?.branchName ?? nameOf(branch));
  const doc: PrintDoc | null = search && rows.length ? {
    screen, title: SCREENS[screen].title, condition: search.label, left: [search.label], right: [search.branchName], columns, rows,
  } : null;
  return (
    <>
      <ConditionBar active={active} onSearch={() => start({
        params: { branch, from: toYmd(from), to: toYmd(to), ...bizParams(biz) },
        label: `지점: ${nameOf(branch)} / ${dateLabel}: ${from} ~ ${to} / 매입처: ${biz.name || '전체'}`, branchName: nameOf(branch),
      })}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        <Period label={dateLabel} from={from} to={to} onFrom={setFrom} onTo={setTo} />
        <CodeField target="biz" value={biz} onChange={setBiz} />
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <PrintButtons doc={doc} />
        <Excel screen={screen} label={search?.label ?? ''} columns={columns} rows={rows} />
      </StatusLine>
    </>
  );
}

// 대조일자 조건은 원본처럼 장부일자(account_date)를 거른다
export const Bm706 = (props: Props) => <Adjust {...props} screen="bm706" dateLabel="대조일자" />;
export const Bm709 = (props: Props) => <Adjust {...props} screen="bm709" dateLabel="조정일자" />;
