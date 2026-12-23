import { useState } from 'react';
import { COLUMNS, kindParam, SCREENS, type Me } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { bizParams, BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';

const title = SCREENS.bm659.title;

export function Bm659({ me, active }: { me: Me; active: boolean }) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [biz, setBiz] = useState<CodeValue>({ name: '' });
  const [kind, setKind] = useState(me.kinds[4]?.kind ?? me.kinds[0]?.kind ?? ''); // 원본은 5번째 항목이 기본값
  const [search, setSearch] = useState<{ params: Record<string, string>; label: string; run: number } | null>(null);
  const report = useReport('bm659', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];

  const onSearch = () =>
    setSearch((s) => ({
      params: { branch, from: toYmd(from), to: toYmd(to), ...bizParams(biz), kind: kindParam(me.kinds.find((k) => k.kind === kind) ?? { kind, name: '' }) },
      label: `지점: ${me.branches.find((b) => b.code === branch)?.name} / 판매일자: ${from} ~ ${to} / 매입처: ${biz.name || '전체'}`,
      run: (s?.run ?? 0) + 1,
    }));

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
        <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
        <CodeField target="biz" value={biz} onChange={setBiz} />
        <Field label="지점 구분">
          <select className="field" value={kind} onChange={(e) => setKind(e.target.value)}>
            {me.kinds.map((k) => (
              <option key={k.kind} value={k.kind}>{k.name}</option>
            ))}
          </select>
        </Field>
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={COLUMNS.bm659} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <ExcelButton screen="bm659" rows={rows.length} condition={search?.label ?? ''} name={title} build={(x) => x.gridWorkbook(title, search!.label, COLUMNS.bm659, rows)} />
      </StatusLine>
    </>
  );
}
