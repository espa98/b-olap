// 물류관리(I) 의뢰·반품 예정(uBM985~987)과 물류관리(II) 내부업무(uBM811, 851~854). 원본의 수정·삭제·확정은 만들지 않는다
import { useState, type ReactNode } from 'react';
import { LOGIS_COLUMNS, ORDER_COLUMNS, SCREENS, totals, type Column, type Me, type QueryResult, type Row, type ScreenId } from '../../../shared/screens.ts';
import { hangulNumber } from '../../../shared/print.ts';
import { api, useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { Excel } from './pay.tsx';
import { usePicked, useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }

const nameOf = (me: Me, code: string) => me.branches.find((b) => b.code === code)?.name ?? code;
/** 소속 지점이 아닌 첫 지점 */
const otherThan = (me: Me, code: string) => me.branches.find((b) => b.code !== '200' && b.code !== code)?.code ?? code;

function Branch({ me, label, value, onChange }: { me: Me; label: string; value: string; onChange: (v: string) => void }) {
  return (
    <Field label={label}>
      <select className="field" value={value} onChange={(e) => onChange(e.target.value)}>
        {me.branches.filter((b) => b.code !== '200').map((b) => <option key={b.code} value={b.code}>{b.name}</option>)}
      </select>
    </Field>
  );
}

function usePeriod() {
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  return {
    params: { from: toYmd(from), to: toYmd(to) }, label: `${from} ~ ${to}`,
    field: (label: string) => <Period label={label} from={from} to={to} onFrom={setFrom} onTo={setTo} />,
  };
}

const FIND_BY = { biz: '매입처명', pub: '출판사명', name: '도서명' };

export function Bm985({ me, active }: Props) {
  const [orderBranch, setOrderBranch] = useState(defaultBranch(me));
  const [branch, setBranch] = useState(() => otherThan(me, defaultBranch(me)));
  const [by, setBy] = useState<keyof typeof FIND_BY>('biz');
  const [text, setText] = useState('');
  const [search, start] = useSearch();
  const report = useReport('bm985', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const columns = ORDER_COLUMNS.bm166;
  const onSearch = () => start({
    params: { orderBranch, branch, by, text: text.trim() }, branchName: nameOf(me, branch),
    label: [`주문지점: ${nameOf(me, orderBranch)}`, `의뢰지점: ${nameOf(me, branch)}`, text.trim() && `${FIND_BY[by]}: ${text.trim()}`].filter(Boolean).join(' / '),
  });
  const doc: PrintDoc | null = search && rows.length
    ? { screen: 'bm985', title: SCREENS.bm985.title, condition: search.label, summary: 'none', left: [search.label], right: [], columns, rows }
    : null;
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <Branch me={me} label="주문지점" value={orderBranch} onChange={setOrderBranch} />
        <Branch me={me} label="의뢰지점" value={branch} onChange={setBranch} />
        <select className="field" aria-label="검색 기준" value={by} onChange={(e) => setBy(e.target.value as keyof typeof FIND_BY)}>
          {Object.entries(FIND_BY).map(([value, name]) => <option key={value} value={value}>{name}</option>)}
        </select>
        <input className="field w-40" aria-label="검색어" maxLength={50} value={text} onChange={(e) => setText(e.target.value)} />
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} noTotals />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <PrintButtons doc={doc} />
        <Excel screen="bm985" label={search?.label ?? ''} columns={columns} rows={rows} />
      </StatusLine>
    </>
  );
}

export function Bm986({ me, active }: Props) {
  const [orderBranch, setOrderBranch] = useState(defaultBranch(me));
  const period = usePeriod();
  const [search, start] = useSearch();
  const report = useReport('bm986', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const lines = useReport('bm986/lines', search && row ? { ...search.params, bizCode: String(row.bizcode) } : null, search?.run);
  return (
    <>
      <ConditionBar active={active} onSearch={() => start({ params: { orderBranch, ...period.params }, label: '', branchName: '' })}>
        <Branch me={me} label="주문지점" value={orderBranch} onChange={setOrderBranch} />
        {period.field('주문일자')}
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-1/4">
          <DataGrid columns={LOGIS_COLUMNS.bm986} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} noTotals />
        </GridBox>
        <GridBox title="상세목록" note={row && String(row.bizname)} className="w-3/4">
          <DataGrid columns={LOGIS_COLUMNS.asked} rows={row ? (lines.data?.rows ?? []) : []} loading={lines.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={report.data} error={report.error ?? lines.error} count={rows.length} />
    </>
  );
}

const number = new Intl.NumberFormat('ko-KR');

export function Bm987({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const period = usePeriod();
  const [bizName, setBizName] = useState('');
  const [search, start] = useSearch();
  const report = useReport('bm987', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const at = search && row ? { branch: search.params.branch, returnNo: String(row.return_no) } : null;
  const lines = useReport('bm987/lines', at, search?.run);
  const lineRows = row ? (lines.data?.rows ?? []) : [];
  const head = useReport('bm987/slip', at, search?.run).data?.rows[0];
  const columns = LOGIS_COLUMNS.returnLines;
  const sum = totals(columns, lineRows);
  // 반품서(쪽당 15줄)
  const slip: PrintDoc | null = row && head && head.slip === row.slip && lineRows.length ? {
    screen: 'bm987', title: '반  품  서', condition: `${search!.label} / 전표번호: ${row.slip}`, summary: 'grand', perPage: 15,
    left: [], right: [], columns, rows: lineRows,
    info: [
      [`거래처 : ${head.bizname}`, `전화번호 : ${head.biz_tel}`, `팩스번호 : ${head.biz_fax}`, `운송사 : ${head.transname}`],
      [`지점 : ${head.branch_name}`, `대표자 : ${head.ceo}`, `사업자번호 : ${head.biz_no}`, `주소 : ${head.addr}`, `TEL : ${head.tel} / FAX : ${head.fax}`],
      [
        `등록일자 : ${head.reg_date}`, `전표번호 : ${head.slip}`,
        `합계 : ${hangulNumber(Number(sum.amount))} 원 (￦${number.format(Number(sum.amount))}) 부수 : ${number.format(Number(sum.return_ea))} 부`,
        `출력담당 : ${me.name}`, `출력일자 : ${new Date().toLocaleDateString('ko-KR')}`,
      ],
    ],
  } : null;
  return (
    <>
      <ConditionBar
        active={active}
        onSearch={() => start({ params: { branch, ...period.params, bizName: bizName.trim() }, label: `지점: ${nameOf(me, branch)} / 반품일자: ${period.label}`, branchName: nameOf(me, branch) })}
      >
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        {period.field('반품일자')}
        <Field label="매입처명"><input className="field w-40" maxLength={50} value={bizName} onChange={(e) => setBizName(e.target.value)} /></Field>
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-2/5">
          <DataGrid columns={LOGIS_COLUMNS.bm987} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <GridBox title="반품목록" note={row && `전표번호 : ${row.slip}${row.memo ? ` · ${row.memo}` : ''}`} className="w-3/5">
          <DataGrid columns={columns} rows={lineRows} loading={lines.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={report.data} error={report.error ?? lines.error} count={rows.length}>
        <PrintButtons doc={slip} name="반품서 " />
      </StatusLine>
    </>
  );
}

export function Bm811({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [other, setOther] = useState(() => otherThan(me, defaultBranch(me)));
  const period = usePeriod();
  const [search, start] = useSearch();
  const report = useReport('bm811', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  return (
    <>
      <ConditionBar active={active} onSearch={() => start({ params: { branch, other, ...period.params }, label: '', branchName: '' })}>
        <Branch me={me} label="지점" value={branch} onChange={setBranch} />
        <Branch me={me} label="의뢰받는 지점" value={other} onChange={setOther} />
        {period.field('의뢰일자')}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={LOGIS_COLUMNS.bm811} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length} />
    </>
  );
}

/** 내부업무 화면의 공통 조건: 입고·출고, 지점, 상대 지점, 일자 */
function useIntra(me: Me) {
  const [way, setWay] = useState('1');
  const [branch, setBranch] = useState(defaultBranch(me));
  const [other, setOther] = useState(() => otherThan(me, defaultBranch(me)));
  const period = usePeriod();
  const [search, start] = useSearch();
  const name = way === '1' ? '입고' : '출고';
  const searchNow = (more: Record<string, string> = {}) => start({
    params: { way, branch, other, ...period.params, ...more }, branchName: nameOf(me, branch),
    label: `${name}: ${nameOf(me, branch)} ${way === '1' ? '←' : '→'} ${nameOf(me, other)} / ${name}일자: ${period.label}`,
  });
  const fields: ReactNode = (
    <>
      <select className="field" aria-label="입고·출고" value={way} onChange={(e) => setWay(e.target.value)}>
        <option value="1">입고</option>
        <option value="2">출고</option>
      </select>
      <Branch me={me} label="지점" value={branch} onChange={setBranch} />
      <span aria-hidden>{way === '1' ? '←' : '→'}</span>
      <Branch me={me} label="상대 지점" value={other} onChange={setOther} />
      {period.field(`${name}일자`)}
    </>
  );
  // 표의 일자 이름은 조회한 쪽을 따른다
  return { search, searchNow, fields, searched: search?.params.way === '2' ? '2' : '1' as '1' | '2' };
}

/** uBM851(매입처별), 852(출판사별): 목록 → 전표 → 품목 */
function IntraByKey({ me, active, screen }: Props & { screen: 'bm851' | 'bm852' }) {
  const at = useIntra(me);
  const { search } = at;
  const columns = LOGIS_COLUMNS[screen];
  const slipColumns = LOGIS_COLUMNS.slips[at.searched];
  const report = useReport(screen, search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const slipParams = search && row ? { ...search.params, key: String(row.key) } : null;
  const slips = useReport(`${screen}/slips`, slipParams, search?.run);
  const slipList = row ? (slips.data?.rows ?? []) : [];
  const [slip, pickSlip] = usePicked(slipList);
  const lines = useReport(`${screen}/lines`, slipParams && slip ? { ...slipParams, intraNo: String(slip.intra_no), kind: String(slip.kind) } : null, search?.run);
  const prepare = async () => {
    const detail = await api<QueryResult>(`reports/${screen}/export`, { params: search!.params });
    return (x: typeof import('../excel.ts')) =>
      x.threeLevelWorkbook(SCREENS[screen].title, search!.label, { main: columns, slips: slipColumns, lines: LOGIS_COLUMNS.intraLines }, rows, detail.rows);
  };
  return (
    <>
      <ConditionBar active={active} onSearch={() => at.searchNow()}>{at.fields}</ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-1/4">
          <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <div className="flex min-h-0 w-3/4 flex-col">
          <GridBox title="전표목록" note={row && String(row.name)} className="flex-1">
            <DataGrid columns={slipColumns} rows={slipList} loading={slips.isFetching} selected={slip} onSelect={pickSlip} />
          </GridBox>
          <GridBox title="상세목록" note={slip && `일자 : ${slip.put_date} / 전표번호 : ${slip.intra_no}`} className="flex-1">
            <DataGrid columns={LOGIS_COLUMNS.intraLines} rows={slip ? (lines.data?.rows ?? []) : []} loading={lines.isFetching} />
          </GridBox>
        </div>
      </div>
      <StatusLine result={report.data} error={report.error ?? slips.error ?? lines.error} count={rows.length}>
        <ExcelButton screen={screen} rows={rows.length} condition={search?.label ?? ''} name={SCREENS[screen].title} prepare={prepare} />
      </StatusLine>
    </>
  );
}
export const Bm851 = (props: Props) => <IntraByKey {...props} screen="bm851" />;
export const Bm852 = (props: Props) => <IntraByKey {...props} screen="bm852" />;

export function Bm853({ me, active }: Props) {
  const at = useIntra(me);
  const { search } = at;
  const columns = LOGIS_COLUMNS.bm853[at.searched];
  const report = useReport('bm853', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const lines = useReport('bm853/lines', search && row ? { ...search.params, intraNo: String(row.intra_no), kind: String(row.kind) } : null, search?.run);
  return (
    <>
      <ConditionBar active={active} onSearch={() => at.searchNow()}>{at.fields}</ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-2/5">
          <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <GridBox title="상세목록" note={row && `전표번호 : ${row.intra_no}`} className="w-3/5">
          <DataGrid columns={LOGIS_COLUMNS.slipItems} rows={row ? (lines.data?.rows ?? []) : []} loading={lines.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={report.data} error={report.error ?? lines.error} count={rows.length}>
        <Excel screen="bm853" label={search?.label ?? ''} columns={columns} rows={rows} />
      </StatusLine>
    </>
  );
}

export function Bm854({ me, active }: Props) {
  const at = useIntra(me);
  const { search } = at;
  const [goodsName, setGoodsName] = useState('');
  const columns = LOGIS_COLUMNS.bm854;
  const lineColumns: Column[] = LOGIS_COLUMNS.goodsLines[at.searched];
  const report = useReport('bm854', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const lines = useReport('bm854/lines', search && row ? { ...search.params, key: String(row.key) } : null, search?.run);
  const lineRows: Row[] = row ? (lines.data?.rows ?? []) : [];
  const prepare = async () => {
    const detail = await api<QueryResult>('reports/bm854/export', { params: search!.params });
    const keyed = detail.rows.map((r) => ({ ...r, key: r.goodscode }));
    return (x: typeof import('../excel.ts')) =>
      x.nestedWorkbook(SCREENS.bm854.title, search!.label, { main: columns, detail: lineColumns }, rows, keyed, 'key');
  };
  return (
    <>
      <ConditionBar active={active} onSearch={() => at.searchNow({ goodsName: goodsName.trim() })}>
        {at.fields}
        <Field label="도서명"><input className="field w-40" maxLength={50} value={goodsName} onChange={(e) => setGoodsName(e.target.value)} /></Field>
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-2/5">
          <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <GridBox title="상세목록" note={row && `${row.name}${lineRows[0]?.pubname ? ` · ${lineRows[0].pubname}` : ''}`} className="w-3/5">
          <DataGrid columns={lineColumns} rows={lineRows} loading={lines.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={report.data} error={report.error ?? lines.error} count={rows.length}>
        <ExcelButton screen="bm854" rows={rows.length} condition={search?.label ?? ''} name={SCREENS.bm854.title} prepare={prepare} />
      </StatusLine>
    </>
  );
}
