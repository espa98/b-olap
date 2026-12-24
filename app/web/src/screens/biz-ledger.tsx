// 거래원장 (3단계 7번 묶음: uBM751, 760, 752). 장부조정·대조 상세 창은 uBM709, 706의 조회를 쓴다
import { useCallback, useState, type ReactNode } from 'react';
import { ADJUST_COLUMNS, ALL_BRANCHES, BUY_COLUMNS, compareColumns, LEDGER2_COLUMNS, RETURN_COLUMNS, SCREENS, type Column, type Me, type Row } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { BranchSelect, ConditionBar, dashed, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { Excel } from './pay.tsx';
import { usePicked, useSearch } from './purchase.tsx';
import { ListPopup } from './purchase2.tsx';

interface Props { me: Me; active: boolean }
type Params = Record<string, string>;
type Screen = 'bm751' | 'bm760' | 'bm752' | 'bm772';
export type Kind = 'buy' | 'return' | 'pay' | 'settle' | 'compare';

/** 원본 기본값: 한 달 전부터 오늘 */
const monthAgo = () => {
  const d = new Date(`${todayIso()}T00:00:00Z`);
  d.setUTCMonth(d.getUTCMonth() - 1);
  return d.toISOString().slice(0, 10);
};

function useConditions() {
  const [from, setFrom] = useState(monthAgo);
  const [to, setTo] = useState(todayIso);
  const [biz, setBiz] = useState<CodeValue>({ name: '' });
  const [message, setMessage] = useState('');
  const fields = (
    <>
      <Period label="조회기간" from={from} to={to} onFrom={setFrom} onTo={setTo} />
      <CodeField target="biz" value={biz} onChange={setBiz} />
      {message && <span role="alert" className="text-red-700">{message}</span>}
    </>
  );
  /** 매입처는 원본처럼 검색 창에서 골라야 한다 */
  const check = () => {
    setMessage(biz.code ? '' : '매입처를 검색 창에서 골라 주세요');
    return !!biz.code;
  };
  return { from, to, biz, fields, check, setMessage, range: { from: toYmd(from), to: toYmd(to) } };
}

/** 상세 창 하나: 매입·반품은 전표 목록 → 도서(uBM292·293, 392·393), 지불은 uBM753_1 */
export interface Detail { kind: Kind; branch: string; branchName: string; bizCode: string; bizName: string; from: string; to: string; slip?: string }

export function Popups({ screen, detail, onClose }: { screen: Screen; detail: Detail; onClose: () => void }) {
  const { kind, branch, branchName, bizCode, bizName, from, to, slip } = detail;
  const [picked, setPicked] = useState<string>();
  const close = useCallback(() => setPicked(undefined), []);
  const word = { buy: '매입', return: '반품', pay: '지불', settle: '장부조정', compare: '장부대조' }[kind];
  const when = from === to ? dashed(from) : `${dashed(from)} ~ ${dashed(to)}`;
  const label = `지점: ${branchName} / 매입처: ${bizName} / ${word}일자: ${when}`;
  const params: Params = { branch, bizCode, from, to };
  const print = { left: [`매입처명 : ${bizName}`, `${word}일자 : ${when}`], right: [branchName] };
  if (kind === 'pay') {
    return <ListPopup screen={screen} title="매입처별 지불현황" label={label} onClose={onClose} path={`${screen}/pays`} params={params}
      columns={LEDGER2_COLUMNS.pays} print={print} />;
  }
  if (kind === 'settle' || kind === 'compare') {
    return <ListPopup screen={screen} title={`${word}현황`} label={label} onClose={onClose} path={`${screen}/${kind}s`} params={params}
      columns={kind === 'settle' ? ADJUST_COLUMNS.bm709 : compareColumns(branchName)} print={print} />;
  }
  const lines = (no: string, done: () => void) => (
    <ListPopup screen={screen} title={`${word} 도서현황`} label={`${label} / 전표번호: ${no}`} onClose={done}
      path={`${screen}/${kind}-lines`} params={{ branch, from, to, buyNo: no }}
      columns={kind === 'buy' ? BUY_COLUMNS.bm293 : RETURN_COLUMNS.bm393} print={print} />
  );
  if (slip) return lines(slip, onClose);
  return (
    <>
      <ListPopup screen={screen} title={`${word} 전표현황`} label={label} onClose={onClose} path={`${screen}/${kind}s`} params={params}
        columns={kind === 'buy' ? BUY_COLUMNS.bm251Slips : RETURN_COLUMNS.bm351Slips} print={print}
        next={{ label: '상세현황', open: (r) => setPicked(String(r.buy_no)) }} />
      {picked && lines(picked, close)}
    </>
  );
}

const has = (row: Row | undefined, ...fields: string[]) => !!row?.key && fields.some((f) => Number(row[f]) !== 0);

export function DetailButtons({ on, open }: { on: Record<Kind, boolean>; open: (kind: Kind) => void }) {
  return (
    <>
      {([['buy', '매입상세'], ['return', '반품상세'], ['pay', '지불상세'], ['settle', '장부조정상세'], ['compare', '장부대조상세']] as const).map(([kind, label]) => (
        <button key={kind} type="button" className="btn" disabled={!on[kind]} onClick={() => open(kind)}>{label}</button>
      ))}
    </>
  );
}

/** 쪽마다 소계·누계(23행). 합계 줄은 서버가 만든 행이라 빼고 다시 더한다 */
const ledgerDoc = (screen: Screen, label: string, branchName: string, columns: Column[], rows: Row[]): PrintDoc | null => {
  const body = rows.slice(0, -1);
  const summed = columns.map((c): Column => (c.type === 'money' && !c.total ? { ...c, total: 'sum' } : c));
  return body.length ? { screen, title: SCREENS[screen].title, condition: label, left: [label], right: [branchName], columns: summed, rows: body } : null;
};

/** uBM751, 760: 지점 하나, 매입처 하나 */
function Single({ me, active, screen }: Props & { screen: 'bm751' | 'bm760' }) {
  const bySlip = screen === 'bm760';
  const at = useConditions();
  const [branch, setBranch] = useState(defaultBranch(me));
  const [search, start] = useSearch();
  const report = useReport(screen, search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const [detail, setDetail] = useState<Detail>();
  const close = useCallback(() => setDetail(undefined), []);
  const columns = bySlip ? LEDGER2_COLUMNS.slips : LEDGER2_COLUMNS.daily;
  const onSearch = () => {
    if (!at.check()) return;
    const branchName = me.branches.find((b) => b.code === branch)?.name ?? branch;
    start({
      params: { branch, bizCode: at.biz.code!, ...at.range }, branchName,
      label: `지점: ${branchName} / 조회기간: ${at.from} ~ ${at.to} / 매입처: ${at.biz.name}`, bizName: at.biz.name,
    });
  };
  const open = (kind: Kind) => {
    if (!row || !search) return;
    // 760의 전표 줄은 그 전표의 도서를, 지불 줄은 그날의 지불을 연다. 반품 전표의 창은 원본처럼 등록일자를 넘긴다
    const day = String(bySlip ? row.recDate : row.key);
    setDetail({
      kind, branch: search.params.branch, branchName: search.branchName, bizCode: search.params.bizCode, bizName: String(search.bizName),
      from: day, to: day, ...(bySlip && (kind === 'buy' || kind === 'return') ? { slip: String(row.slip) } : {}),
    });
  };
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        {at.fields}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} noTotals noSort />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <DetailButtons open={open} on={{
          buy: has(row, ...(bySlip ? ['buy'] : ['buy1', 'buy2'])), return: has(row, 'ret'), pay: has(row, 'paid'),
          settle: has(row, 'settle'), compare: has(row, 'account'),
        }} />
        {!bySlip && <PrintButtons doc={search ? ledgerDoc(screen, search.label, search.branchName, columns, rows) : null} />}
        <Excel screen={screen} label={search?.label ?? ''} columns={columns} rows={rows} />
      </StatusLine>
      {detail && <Popups screen={screen} detail={detail} onClose={close} />}
    </>
  );
}

export const Bm751 = (props: Props) => <Single {...props} screen="bm751" />;
export const Bm760 = (props: Props) => <Single {...props} screen="bm760" />;

/** 원본이 처음 고르는 지점 */
const FIRST = ['201', '202', '203', '204', '205'];
const NO_ROWS: Row[] = [];

/** uBM752: 고른 지점들을 합친 원장과, 고른 날의 지점별 목록 */
export function Bm752({ me, active }: Props) {
  const at = useConditions();
  const choices = me.operatingBranches.filter((b) => b.code !== ALL_BRANCHES && me.branches.some((x) => x.code === b.code));
  const [checked, setChecked] = useState(() => {
    const first = choices.filter((b) => FIRST.includes(b.code)).map((b) => b.code);
    return first.length ? first : choices.slice(0, 1).map((b) => b.code);
  });
  const [search, start] = useSearch();
  const report = useReport('bm752', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const lines = useReport('bm752/branches', search && row?.key
    ? { ...search.params, from: String(row.key), to: String(row.key) } : null, search?.run);
  const lineRows = row?.key ? (lines.data?.rows ?? NO_ROWS) : NO_ROWS;
  const [line, pickLine] = usePicked(lineRows);
  const [detail, setDetail] = useState<Detail>();
  const close = useCallback(() => setDetail(undefined), []);
  const columns = LEDGER2_COLUMNS.daily;
  const onSearch = () => {
    if (!at.check()) return;
    if (!checked.length) return at.setMessage('지점을 하나 이상 고르세요');
    const names = choices.filter((b) => checked.includes(b.code)).map((b) => b.name).join(',');
    start({
      params: { branches: checked.join(','), bizCode: at.biz.code!, ...at.range }, branchName: names,
      label: `지점: ${names} / 조회기간: ${at.from} ~ ${at.to} / 매입처: ${at.biz.name}`, bizName: at.biz.name,
    });
  };
  const open = (kind: Kind) => {
    if (!row?.key || !line || !search) return;
    const day = String(row.key);
    setDetail({
      kind, branch: String(line.branchcode), branchName: String(line.branchname), bizCode: search.params.bizCode,
      bizName: String(search.bizName), from: day, to: day,
    });
  };
  const boxes: ReactNode = (
    <Field label="지점">
      <span className="flex flex-wrap gap-x-3">
        {choices.map((b) => (
          <label key={b.code} className="flex items-center gap-1 whitespace-nowrap">
            <input type="checkbox" checked={checked.includes(b.code)}
              onChange={(e) => setChecked((c) => (e.target.checked ? [...c, b.code] : c.filter((x) => x !== b.code)))} />
            {b.name}
          </label>
        ))}
      </span>
    </Field>
  );
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {boxes}
        {at.fields}
      </ConditionBar>
      <GridBox title="검색목록" className="h-1/2">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} noTotals noSort />
      </GridBox>
      <GridBox title="지점목록" note={row?.key ? String(row.day) : undefined} className="flex-1">
        <DataGrid columns={LEDGER2_COLUMNS.branches} rows={lineRows} loading={lines.isFetching} selected={line} onSelect={pickLine} />
      </GridBox>
      <StatusLine result={report.data} error={report.error ?? lines.error} count={rows.length}>
        <DetailButtons open={open} on={{
          buy: !!line && (Number(line.buy1) !== 0 || Number(line.buy2) !== 0), return: !!line && Number(line.ret) !== 0,
          pay: !!line && Number(line.paid) !== 0, settle: !!line && Number(line.settle) !== 0, compare: !!line && Number(line.account) !== 0,
        }} />
        <PrintButtons doc={search ? ledgerDoc('bm752', search.label, search.branchName, columns, rows) : null} />
        <Excel screen="bm752" label={search?.label ?? ''} columns={columns} rows={rows} />
      </StatusLine>
      {detail && <Popups screen="bm752" detail={detail} onClose={close} />}
    </>
  );
}
