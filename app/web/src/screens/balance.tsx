// 잔액 추이 (3단계 8번 묶음: uBM772, 773, 774와 팝업 774_1~5). 원본처럼 본 화면에는 인쇄가 없다
import { useCallback, useState } from 'react';
import {
  ALL_BRANCHES, BALANCE_COLUMNS, BUY_COLUMNS, PAY_COLUMNS, RETURN_COLUMNS, type Column, type Me, type Row,
} from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { ConditionBar, dashed, Field, GridBox, Modal, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { DetailButtons, Popups, type Detail, type Kind } from './biz-ledger.tsx';
import { Excel, useBranch } from './pay.tsx';
import { useKind, usePicked, useSearch } from './purchase.tsx';
import { ListPopup } from './purchase2.tsx';

interface Props { me: Me; active: boolean }
type Params = Record<string, string>;
const NO_ROWS: Row[] = [];

/** 지점·지점 구분·상품 구분과 조회일자(오늘) */
function useConditions(me: Me, screen: 'bm772' | 'bm773') {
  const at = useBranch(me, screen);
  const kind = useKind(me, 1);
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  return {
    fields: <>{at.select}{kind.select}<Period label="조회일자" from={from} to={to} onFrom={setFrom} onTo={setTo} /></>,
    params: { ...at.params, kind: kind.value, from: toYmd(from), to: toYmd(to) } as Params,
    label: `지점: ${at.name} / 조회일자: ${from} ~ ${to} / 상품구분: ${kind.name}`, branchName: at.name,
  };
}

/** uBM772: 매입처별. 상세 창은 지점 하나를 골라 조회했을 때만 연다 */
export function Bm772({ me, active }: Props) {
  const at = useConditions(me, 'bm772');
  const [bizName, setBizName] = useState('');
  const [search, start] = useSearch();
  const report = useReport('bm772', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const [detail, setDetail] = useState<Detail>();
  const close = useCallback(() => setDetail(undefined), []);
  const one = !!search && search.params.branch !== ALL_BRANCHES;
  const open = (kind: Kind) => {
    if (!row || !search) return;
    setDetail({
      kind, branch: search.params.branch, branchName: search.branchName, bizCode: String(row.bizcode), bizName: String(row.bizname),
      from: search.params.from, to: search.params.to,
    });
  };
  return (
    <>
      <ConditionBar active={active} onSearch={() => start({
        params: { ...at.params, bizName }, label: `${at.label} / 매입처: ${bizName || '전체'}`, branchName: at.branchName,
      })}>
        {at.fields}
        <Field label="매입처명">
          <input className="field" value={bizName} maxLength={50} onChange={(e) => setBizName(e.target.value)} />
        </Field>
      </ConditionBar>
      <GridBox title="검색목록" note={search && !one ? '상세 창은 지점 하나를 고르면 열립니다' : undefined} className="flex-1">
        <DataGrid columns={BALANCE_COLUMNS.bm772} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <DetailButtons open={open} on={{
          buy: one && !!row && Number(row.buy) !== 0, return: one && !!row && Number(row.ret) !== 0, pay: one && !!row && Number(row.paid) !== 0,
          settle: one && !!row && Number(row.settle) !== 0, compare: one && !!row && Number(row.account) !== 0,
        }} />
        <Excel screen="bm772" label={search?.label ?? ''} columns={BALANCE_COLUMNS.bm772} rows={rows} />
      </StatusLine>
      {detail && <Popups screen="bm772" detail={detail} onClose={close} />}
    </>
  );
}

/** uBM773: 일자별 */
export function Bm773({ me, active }: Props) {
  const at = useConditions(me, 'bm773');
  const [search, start] = useSearch();
  const report = useReport('bm773', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  return (
    <>
      <ConditionBar active={active} onSearch={() => start({ params: at.params, label: at.label, branchName: at.branchName })}>
        {at.fields}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={BALANCE_COLUMNS.bm773} rows={rows} loading={report.isFetching} noTotals noSort />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <Excel screen="bm773" label={search?.label ?? ''} columns={BALANCE_COLUMNS.bm773} rows={rows} />
      </StatusLine>
    </>
  );
}

// ── uBM774의 팝업 ──
type Popup = 'buy' | 'return' | 'pay' | 'settle' | 'compare';
const WORD: Record<Popup, string> = { buy: '매입', return: '반품', pay: '지불', settle: '장부조정', compare: '장부대조' };
interface Open { type: Popup; from: string; to: string; params: Params; branchName: string }

/** 774_1·774_2: 매입처 → 전표 → 도서 */
function TradePopup({ type, params, label, onClose }: { type: 'buy' | 'return'; params: Params; label: string; onClose: () => void }) {
  const [biz, setBiz] = useState<Row>();
  const [slip, setSlip] = useState<Row>();
  const closeBiz = useCallback(() => setBiz(undefined), []);
  const closeSlip = useCallback(() => setSlip(undefined), []);
  const word = WORD[type];
  return (
    <>
      <ListPopup screen="bm774" title={`${word}현황`} label={label} onClose={onClose} path={`bm774/${type}-biz`} params={params}
        columns={type === 'buy' ? BALANCE_COLUMNS.buyBiz : BALANCE_COLUMNS.returnBiz} next={{ label: '전표목록', open: setBiz }} />
      {biz && (
        <ListPopup screen="bm774" title={`${word} 전표현황`} label={`${label} / 매입처: ${biz.bizname}`} onClose={closeBiz}
          path={`bm774/${type}-slips`} params={{ ...params, bizCode: String(biz.bizcode) }}
          columns={type === 'buy' ? BUY_COLUMNS.bm251Slips : RETURN_COLUMNS.bm351Slips} next={{ label: '상세현황', open: setSlip }} />
      )}
      {slip && (
        <ListPopup screen="bm774" title={`${word} 도서현황`} label={`${label} / 매입처: ${biz?.bizname} / 전표번호: ${slip.buy_no}`} onClose={closeSlip}
          path={`bm774/${type}-lines`} params={{ branch: String(slip.branchcode), from: params.from, to: params.to, buyNo: String(slip.buy_no) }}
          columns={type === 'buy' ? BUY_COLUMNS.bm251Lines : RETURN_COLUMNS.bm351Lines} />
      )}
    </>
  );
}

/** 774_3: 지점 × 매입처의 지불과, 고른 줄의 일자별(uBM753과 같음) */
function PayPopup({ params, label, branchName, onClose }: { params: Params; label: string; branchName: string; onClose: () => void }) {
  const main = useReport('bm774/pays', { ...params, bizName: '' });
  const rows = main.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const lines = useReport('bm774/pay-lines', row
    ? { branch: String(row.branchcode), bizCode: String(row.bizcode), from: params.from, to: params.to } : null);
  const columns = PAY_COLUMNS.bm753;
  const title = '지불현황';
  const doc: PrintDoc | null = rows.length
    ? { screen: 'bm774', title, condition: label, summary: 'grand', left: [label], right: [branchName], columns, rows } : null;
  return (
    <Modal title={`${title} — ${label}`} onClose={onClose}>
      <GridBox title="검색목록" className="h-3/5">
        <DataGrid columns={columns} rows={rows} loading={main.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <GridBox title="지불상세목록" note={row && `${row.branchname} · ${row.bizname}`} className="flex-1">
        <DataGrid columns={PAY_COLUMNS.bm753Lines} rows={row ? (lines.data?.rows ?? NO_ROWS) : NO_ROWS} loading={lines.isFetching} />
      </GridBox>
      <StatusLine result={main.data} error={main.error ?? lines.error} count={rows.length}>
        <PrintButtons doc={doc} />
        <ExcelButton screen="bm774" rows={rows.length} condition={label} name={title} build={(x) => x.gridWorkbook(title, label, columns, rows)} />
      </StatusLine>
    </Modal>
  );
}

function Drill({ open, onClose }: { open: Open; onClose: () => void }) {
  const { type, from, to, branchName } = open;
  const params = { ...open.params, from, to };
  const when = from === to ? dashed(from) : `${dashed(from)} ~ ${dashed(to)}`;
  const label = `지점: ${branchName} / ${WORD[type]}일자: ${when}`;
  if (type === 'buy' || type === 'return') return <TradePopup type={type} params={params} label={label} onClose={onClose} />;
  if (type === 'pay') return <PayPopup params={params} label={label} branchName={branchName} onClose={onClose} />;
  return <ListPopup screen="bm774" title={`${WORD[type]}현황`} label={label} onClose={onClose} path={`bm774/${type}s`} params={params}
    columns={type === 'settle' ? BALANCE_COLUMNS.settles : BALANCE_COLUMNS.compares} print={{ left: [label], right: [branchName] }} />;
}

const DRILLS: [Popup, keyof Row, string][] = [['buy', 'buy', '매입'], ['return', 'ret', '반품'], ['pay', 'paid', '지불'], ['settle', 'settle', '조정'], ['compare', 'account', '대조']];

/** 고른 줄(월 또는 일)의 상세 버튼. 값이 없으면 누를 수 없다(원본) */
function Drills({ title, row, open }: { title: string; row: Row | undefined; open: (type: Popup, key: string) => void }) {
  return (
    <span className="flex items-center gap-1 whitespace-nowrap">
      <span className="text-gray-600">{title}</span>
      {DRILLS.map(([type, field, label]) => (
        <button key={type} type="button" className="btn" disabled={!row?.key || Number(row[field]) === 0}
          onClick={() => open(type, String(row!.key))}>{label}</button>
      ))}
    </span>
  );
}

/** uBM774: 월별. 아래는 고른 달의 일별 */
export function Bm774({ me, active }: Props) {
  const at = useBranch(me, 'bm774');
  const kind = useKind(me, 1);
  const [year, setYear] = useState(() => todayIso().slice(0, 4));
  const [search, start] = useSearch();
  const main = useReport('bm774', search?.params ?? null, search?.run);
  const rows = main.data?.rows ?? [];
  // 원본은 마지막 달을 고른다
  const [picked, pick] = useState<Row>();
  const row = picked && rows.includes(picked) ? picked : (rows.at(-2) ?? rows[0]);
  const { year: _, ...rest } = search?.params ?? {};
  const days = useReport('bm774/days', search && row?.key ? { ...rest, month: String(row.key) } : null, search?.run);
  const dayRows = row?.key ? (days.data?.rows ?? NO_ROWS) : NO_ROWS;
  const [day, pickDay] = usePicked(dayRows);
  const [popup, setPopup] = useState<Open>();
  const close = useCallback(() => setPopup(undefined), []);
  const open = (type: Popup, from: string, to: string) => search && setPopup({ type, from, to, params: rest, branchName: search.branchName });
  const openMonth = (type: Popup, month: string) =>
    open(type, `${month}01`, `${month}${new Date(Date.UTC(+month.slice(0, 4), +month.slice(4, 6), 0)).getUTCDate()}`);
  const excel = (columns: Column[], data: Row[], name: string, label: string, button: string) => (
    <Excel screen="bm774" label={label} columns={columns} rows={data} name={name} button={button} />
  );
  return (
    <>
      <ConditionBar active={active} onSearch={() => start({
        params: { ...at.params, kind: kind.value, year }, label: `지점: ${at.name} / 조회년도: ${year}년 / 상품구분: ${kind.name}`, branchName: at.name,
      })}>
        {at.select}
        {kind.select}
        <Field label="조회년도">
          <input className="field w-24" type="number" required min={2000} max={2099} value={year} onChange={(e) => setYear(e.target.value)} />
        </Field>
      </ConditionBar>
      <GridBox title="월별추이현황" className="h-2/5">
        <DataGrid columns={BALANCE_COLUMNS.bm774} rows={rows} loading={main.isFetching} selected={row} onSelect={pick} noTotals noSort />
      </GridBox>
      <GridBox title="일별추이현황" note={row?.key ? String(row.day) : undefined} className="flex-1">
        <DataGrid columns={BALANCE_COLUMNS.bm774Days} rows={dayRows} loading={days.isFetching} selected={day} onSelect={pickDay} noTotals noSort />
      </GridBox>
      <div className="flex flex-wrap gap-4 px-2 py-1">
        <Drills title="월 상세" row={row} open={openMonth} />
        <Drills title="일 상세" row={day} open={(type, key) => open(type, key, key)} />
      </div>
      <StatusLine result={main.data} error={main.error ?? days.error} count={rows.length}>
        {excel(BALANCE_COLUMNS.bm774, rows, '월별 잔액추이현황', search?.label ?? '', '월별 엑셀')}
        {excel(BALANCE_COLUMNS.bm774Days, dayRows, '일별 잔액추이현황', `${search?.label ?? ''} / ${row?.day ?? ''}`, '일별 엑셀')}
      </StatusLine>
      {popup && <Drill open={popup} onClose={close} />}
    </>
  );
}
