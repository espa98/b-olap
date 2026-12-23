import { useCallback, useState } from 'react';
import { COLUMNS, SCREENS, type Me, type Row } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { bizParams, BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';
import { BranchDetail, PubDetail, type PopupTarget } from './popups.tsx';

const title = SCREENS.bm651.title;

export function Bm651({ me, active }: { me: Me; active: boolean }) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [biz, setBiz] = useState<CodeValue>({ name: '' });
  const [kindIndex, setKindIndex] = useState(0); // 첫 항목은 구분 조건 없음(원본과 같음)
  const [search, setSearch] = useState<{ params: Record<string, string>; label: string; run: number } | null>(null);
  const [picked, setPicked] = useState<Row>();
  const [popup, setPopup] = useState<{ kind: 'pub' | 'branch'; target: PopupTarget } | null>(null);
  const report = useReport('bm651', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const selected = picked && rows.includes(picked) ? picked : rows[0];

  const onSearch = () =>
    setSearch((s) => ({
      params: { branch, from: toYmd(from), to: toYmd(to), ...bizParams(biz), kind: kindIndex === 0 ? '0' : me.kinds[kindIndex].kind },
      label: `지점: ${me.branches.find((b) => b.code === branch)?.name} / 판매일자: ${from} ~ ${to} / 매입처: ${biz.name || '전체'}`,
      run: (s?.run ?? 0) + 1,
    }));
  const open = (kind: 'pub' | 'branch', row = selected) => {
    if (row && search) setPopup({ kind, target: { row, from: search.params.from, to: search.params.to } });
  };
  const close = useCallback(() => setPopup(null), []);

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
        <Field label="구분">
          <select className="field" value={kindIndex} onChange={(e) => setKindIndex(Number(e.target.value))}>
            {me.kinds.map((k, i) => (
              <option key={k.kind} value={i}>{k.name}</option>
            ))}
          </select>
        </Field>
        <CodeField target="biz" value={biz} onChange={setBiz} />
        <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={COLUMNS.bm651} rows={rows} loading={report.isFetching} selected={selected} onSelect={setPicked} onOpen={(row) => open('pub', row)} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <button type="button" className="btn" disabled={!selected} onClick={() => open('branch')}>도서상세현황</button>
        <button type="button" className="btn" disabled={!selected} onClick={() => open('pub')}>전표상세현황</button>
        <ExcelButton screen="bm651" rows={rows.length} condition={search?.label ?? ''} name={title} build={(x) => x.gridWorkbook(title, search!.label, COLUMNS.bm651, rows)} />
      </StatusLine>
      {popup?.kind === 'pub' && <PubDetail target={popup.target} onClose={close} />}
      {popup?.kind === 'branch' && <BranchDetail me={me} target={popup.target} onClose={close} />}
    </>
  );
}
