import { useCallback, useState } from 'react';
import { branchColumns, COLUMNS, kindParam, SCREENS, type Me, type Row } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { bizParams, BranchSelect, ConditionBar, dashed, defaultBranch, Field, GridBox, Modal, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';
import { BranchDetail, PubDetail, type PopupTarget } from './popups.tsx';
import { PrintJob, PrintPages, type PrintDoc } from '../components/PrintView.tsx';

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
  const [preview, setPreview] = useState<PrintDoc | null>(null);
  const [job, setJob] = useState<PrintDoc | null>(null);
  const [printError, setPrintError] = useState('');
  const report = useReport('bm651', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const selected = picked && rows.includes(picked) ? picked : rows[0];
  const columns = branchColumns(COLUMNS.bm651, search?.params.branch ?? branch);

  const onSearch = () =>
    setSearch((s) => ({
      params: { branch, from: toYmd(from), to: toYmd(to), ...bizParams(biz), kind: kindIndex === 0 ? '0' : kindParam(me.kinds[kindIndex]) },
      label: `지점: ${me.branches.find((b) => b.code === branch)?.name} / 판매일자: ${from} ~ ${to} / 매입처: ${biz.name || '전체'}`,
      run: (s?.run ?? 0) + 1,
    }));
  const open = (kind: 'pub' | 'branch', row = selected) => {
    if (row && search) setPopup({ kind, target: { row, from: search.params.from, to: search.params.to } });
  };
  const close = useCallback(() => setPopup(null), []);
  const jobDone = useCallback((error?: Error) => {
    setJob(null);
    setPrintError(error?.message ?? '');
  }, []);
  // 원본 출력물의 머리글: 매입처명, 조회기간, 지점명, 출력일자
  const printDoc = (): PrintDoc | null =>
    search && rows.length
      ? {
          screen: 'bm651',
          title,
          left: [`매입처명 : ${search.params.bizName || '전체'}`, `조회기간 : ${dashed(search.params.from)} ~ ${dashed(search.params.to)}`],
          right: [`지점명 : ${me.branches.find((b) => b.code === search.params.branch)?.name ?? ''}`],
          columns,
          rows,
          condition: search.label,
        }
      : null;
  const startPrint = (doc: PrintDoc | null) => {
    if (!doc) return;
    setPrintError('');
    setPreview(null);
    setJob(doc);
  };

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
        <Field label="상품 구분">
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
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={selected} onSelect={setPicked} onOpen={(row) => open('pub', row)} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <button type="button" className="btn" disabled={!selected} onClick={() => open('branch')}>도서상세현황</button>
        <button type="button" className="btn" disabled={!selected} onClick={() => open('pub')}>전표상세현황</button>
        {printError && <span role="alert" className="self-center text-red-700">{printError}</span>}
        <button type="button" className="btn" disabled={!rows.length || !!job} onClick={() => startPrint(printDoc())}>인쇄</button>
        <button type="button" className="btn" disabled={!rows.length} onClick={() => setPreview(printDoc())}>미리보기</button>
        <ExcelButton screen="bm651" rows={rows.length} condition={search?.label ?? ''} name={title} build={(x) => x.gridWorkbook(title, search!.label, columns, rows)} />
      </StatusLine>
      {preview && (
        <Modal title={`${title} 미리보기`} onClose={() => setPreview(null)}>
          <div className="preview-pages min-h-0 flex-1">
            <PrintPages doc={preview} />
          </div>
          <div className="flex justify-end gap-2 border-t border-gray-300 px-3 py-2">
            <button type="button" className="btn btn-primary" onClick={() => startPrint(preview)}>인쇄</button>
          </div>
        </Modal>
      )}
      {job && <PrintJob doc={job} onDone={jobDone} />}
      {popup?.kind === 'pub' && <PubDetail target={popup.target} onClose={close} />}
      {popup?.kind === 'branch' && <BranchDetail me={me} target={popup.target} onClose={close} />}
    </>
  );
}
