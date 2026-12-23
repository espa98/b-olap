import { useCallback, useState } from 'react';
import { COLUMNS, kindParam, SCREENS, type Me, type Row } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { BizPubGoods } from './popups.tsx';

const title = SCREENS.bm661.title;

export function Bm661({ me, active }: { me: Me; active: boolean }) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [kind, setKind] = useState(me.kinds[4]?.kind ?? me.kinds[0]?.kind ?? ''); // 원본은 5번째 항목이 기본값
  const [search, setSearch] = useState<{ params: Record<string, string>; label: string; run: number } | null>(null);
  const [picked, setPicked] = useState<Row>();
  const [popup, setPopup] = useState<{ row: Row; params: Record<string, string> } | null>(null);
  const report = useReport('bm661', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const selected = picked && rows.includes(picked) ? picked : rows[0];

  const onSearch = () =>
    setSearch((s) => ({
      params: { branch, from: toYmd(from), to: toYmd(to), kind: kindParam(me.kinds.find((k) => k.kind === kind) ?? { kind, name: '' }) },
      label: `지점: ${me.branches.find((b) => b.code === branch)?.name} / 판매일자: ${from} ~ ${to} / 지점 구분: ${me.kinds.find((k) => k.kind === kind)?.name ?? ''}`,
      run: (s?.run ?? 0) + 1,
    }));
  const open = (row = selected) => {
    if (row && search) setPopup({ row, params: search.params });
  };
  const close = useCallback(() => setPopup(null), []);

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <Field label="지점 구분">
          <select className="field" value={kind} onChange={(e) => setKind(e.target.value)}>
            {me.kinds.map((k) => (
              <option key={k.kind} value={k.kind}>{k.name}</option>
            ))}
          </select>
        </Field>
        <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
        <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={COLUMNS.bm661} rows={rows} loading={report.isFetching} selected={selected} onSelect={setPicked} onOpen={open} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <button type="button" className="btn" disabled={!selected} onClick={() => open()}>상세보기</button>
        <ExcelButton screen="bm661" rows={rows.length} condition={search?.label ?? ''} name={title} build={(x) => x.gridWorkbook(title, search!.label, COLUMNS.bm661, rows)} />
      </StatusLine>
      {popup && <BizPubGoods row={popup.row} params={popup.params} onClose={close} />}
    </>
  );
}
