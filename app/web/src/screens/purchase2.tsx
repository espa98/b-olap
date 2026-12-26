// 매입 화면(uBM291~298, 253, 253_1, 258)과 같은 틀의 반품 화면(uBM391~398, 353, 353_1, 358)
import { useCallback, useMemo, useState } from 'react';
import {
  ALL_BRANCHES, averagePivot, BUY_COLUMNS, INOUT_COLUMNS, buyByBranchColumns, branchColumns, RETURN_COLUMNS, SCREENS, type Column, type Me, type Row, type ScreenId,
} from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { bizParams, BranchSelect, ConditionBar, dashed, Field, GridBox, Modal, StatusLine } from '../components/ui.tsx';
import { useBranchPeriod, useKind, usePicked, useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }
type Params = Record<string, string>;

const span = (p: Params) => `${dashed(p.from)} ~ ${dashed(p.to)}`;

interface PopupProps {
  screen: ScreenId;
  title: string;
  label: string;
  path: string;
  params: Params;
  columns: Column[];
  onClose: () => void;
  /** 인쇄 머리글. 없으면 인쇄 버튼을 두지 않는다(원본에 인쇄 버튼이 없는 창) */
  print?: { left: string[]; right: string[] };
  /** 줄을 더블클릭하거나 버튼을 누르면 여는 다음 창 */
  next?: { label: string; open: (row: Row) => void };
}

/** 표 하나짜리 팝업 */
export function ListPopup({ screen, title, label, path, params, columns, onClose, print, next }: PopupProps) {
  const report = useReport(path, params);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const doc: PrintDoc | null = print && rows.length
    ? { screen, title, condition: label, summary: 'grand', ...print, columns, rows }
    : null;
  return (
    <Modal title={`${title} — ${label}`} onClose={onClose}>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={next && row} onSelect={pick}
          onOpen={next?.open} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        {next && <button type="button" className="btn" disabled={!row} onClick={() => row && next.open(row)}>{next.label}</button>}
        {print && <PrintButtons doc={doc} />}
        <ExcelButton screen={screen} rows={rows.length} condition={label} name={title}
          build={(x) => x.gridWorkbook(title, label, columns, rows)} />
      </StatusLine>
    </Modal>
  );
}

/** 지점이 열인 창의 열. 권한 없는 지점의 값은 서버가 비워서 보낸다 */
export const useBranchColumns = (me: Me, group: string) =>
  useMemo(() => buyByBranchColumns(me.operatingBranches.filter((b) => b.code !== ALL_BRANCHES), group), [me, group]);

/** 매입 화면과 반품 화면의 다른 점 */
interface Trade { word: '매입' | '반품'; slips: Column[]; lines: Column[] }

/** 전표 목록 → 전표의 도서. uBM292→293, uBM296→297 */
export function SlipPopups(props: {
  screen: Screen | 'bm299' | 'bm2991'; trade?: Trade; side?: 'buy' | 'return'; row: Row; params: Params; name: string; onClose: () => void;
  /** 조회 경로의 앞부분. 없으면 화면 번호 */
  path?: string;
}) {
  const { screen, row, params, name, onClose, path = props.screen } = props;
  // 수불현황은 매입·반품 중 어느 쪽인지만 알려 준다
  const trade = props.trade ?? (props.side === 'return' ? RETURN_PUB : BUY_PUB);
  const [slip, setSlip] = useState<Row>();
  const close = useCallback(() => setSlip(undefined), []);
  const biz = screen === 'bm299' || (screen !== 'bm2991' && isBiz(screen));
  const { word } = trade;
  const label = `지점: ${row.branchname} / ${name} / ${word}일자: ${span(params)}`;
  return (
    <>
      <ListPopup screen={screen} title={biz ? '매입처별/전표별 현황' : '출판사별 상세현황'} label={label} onClose={onClose}
        path={`${path}/slips`} params={params} columns={trade.slips}
        print={{ left: [name, `조회기간 : ${span(params)}`], right: [String(row.branchname)] }}
        next={{ label: '상세현황', open: setSlip }} />
      {slip && (
        <ListPopup screen={screen} title={biz ? '매입처별 도서현황' : '출판사별 도서현황'} onClose={close}
          label={`${label} / 전표번호: ${slip.slip ?? slip.buy_no}`}
          path={`${path}/lines`} params={{ ...params, buyNo: String(slip.buy_no) }}
          columns={trade.lines}
          print={{ left: [name, `${word}일자 : ${slip.reg_date} / ${slip.slip ? `전표번호 : ${slip.slip}` : `전표일자 : ${slip.chit_date}`}`], right: [String(row.branchname)] }} />
      )}
    </>
  );
}

/** uBM291, 295: 지점별 목록과 두 개의 상세 창 */
type Screen = 'bm291' | 'bm295' | 'bm391' | 'bm395';
const isBiz = (screen: Screen) => screen === 'bm291' || screen === 'bm391';

function BranchList(props: {
  me: Me; active: boolean; screen: Screen; trade: Trade; columns: Column[];
  at: ReturnType<typeof useBranchPeriod>; kind: ReturnType<typeof useKind>;
  input: React.ReactNode; filter: Params; filterLabel: string;
}) {
  const { me, active, screen, trade, at, kind, input, filter, filterLabel } = props;
  const biz = isBiz(screen);
  const [search, start] = useSearch();
  const report = useReport(screen, search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const [popup, setPopup] = useState<{ type: 'slips' | 'books'; row: Row; params: Params }>();
  const close = useCallback(() => setPopup(undefined), []);
  const byBranchColumns = useBranchColumns(me, `${trade.word}현황`);
  const columns = branchColumns(props.columns, search?.params.branch ?? at.branch);
  const title = SCREENS[screen].title;

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value, ...filter },
    label: `${at.label} / ${filterLabel} / 상품 구분: ${kind.name}`, branchName: at.name,
  });
  const open = (type: 'slips' | 'books', r = row) => {
    if (r && search) setPopup({ type, row: r, params: search.params });
  };

  const rowKey: Params | undefined = popup && (biz ? { bizCode: String(popup.row.bizcode) } : { pubCode: String(popup.row.pubcode) });
  // 일자 기준(uBM391)도 팝업에 넘긴다
  const dates: Params | undefined = popup && { from: popup.params.from, to: popup.params.to, ...(popup.params.basis ? { basis: popup.params.basis } : {}) };
  const name = popup ? (biz ? `매입처명 : ${popup.row.bizname}` : `출판사명 : ${popup.row.pubname}`) : '';
  const doc: PrintDoc | null = search && rows.length ? {
    screen, title, condition: search.label, summary: 'grand',
    left: [`조회기간 : ${span(search.params)}`], right: [search.branchName], columns, rows,
  } : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={at.branch} onChange={at.setBranch} allowAll />
        {kind.select}
        {input}
        {at.period}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={row} onSelect={pick}
          onOpen={(r) => open('slips', r)} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <button type="button" className="btn" disabled={!row} onClick={() => open('slips')}>전표상세현황</button>
        <button type="button" className="btn" disabled={!row} onClick={() => open('books')}>도서상세현황</button>
        <PrintButtons doc={doc} />
        <ExcelButton screen={screen} rows={rows.length} condition={search?.label ?? ''} name={title}
          build={(x) => x.gridWorkbook(title, search!.label, columns, rows)} />
      </StatusLine>
      {popup?.type === 'slips' && (
        <SlipPopups screen={screen} trade={trade} row={popup.row} name={name} onClose={close}
          params={{ branch: String(popup.row.branchcode), ...dates!, ...rowKey!, ...(biz ? {} : { kind: popup.params.kind }) }} />
      )}
      {popup?.type === 'books' && (
        <ListPopup screen={screen} title={biz ? '매입처별 도서현황(II)' : '출판사별 도서현황(II)'} onClose={close}
          label={`${name} / ${trade.word}일자: ${span(popup.params)}`}
          path={`${screen}/by-branch`} params={{ ...dates!, ...rowKey! }} columns={byBranchColumns} />
      )}
    </>
  );
}

const BUY_BIZ: Trade = { word: '매입', slips: BUY_COLUMNS.bm251Slips, lines: BUY_COLUMNS.bm293 };
const BUY_PUB: Trade = { word: '매입', slips: BUY_COLUMNS.bm252Slips, lines: BUY_COLUMNS.bm297 };
const RETURN_BIZ: Trade = { word: '반품', slips: RETURN_COLUMNS.bm351Slips, lines: RETURN_COLUMNS.bm393 };
const RETURN_PUB: Trade = { word: '반품', slips: RETURN_COLUMNS.bm352Slips, lines: RETURN_COLUMNS.bm397 };

/** `basis`는 uBM391의 확정일자·등록일자 선택 */
function ByBizBranch({ me, active, screen, trade, columns, basis }: Props & { screen: Screen; trade: Trade; columns: Column[]; basis?: boolean }) {
  const [by, setBy] = useState('0');
  const at = useBranchPeriod(me, basis ? (by === '1' ? '등록일자' : '확정일자') : `${trade.word}일자`);
  const kind = useKind(me);
  const [biz, setBiz] = useState<CodeValue>({ name: '' });
  return (
    <BranchList me={me} active={active} screen={screen} trade={trade} columns={columns} at={at} kind={kind}
      input={(
        <>
          <CodeField target="biz" value={biz} onChange={setBiz} />
          {basis && (
            <select className="field" aria-label="일자 기준" value={by} onChange={(e) => setBy(e.target.value)}>
              <option value="0">확정일자</option>
              <option value="1">등록일자</option>
            </select>
          )}
        </>
      )}
      filter={{ ...bizParams(biz), ...(basis ? { basis: by } : {}) }} filterLabel={`매입처: ${biz.name || '전체'}`} />
  );
}

function ByPubBranch({ me, active, screen, trade, columns }: Props & { screen: Screen; trade: Trade; columns: Column[] }) {
  const at = useBranchPeriod(me, `${trade.word}일자`);
  const kind = useKind(me);
  const [pubName, setPubName] = useState('');
  return (
    <BranchList me={me} active={active} screen={screen} trade={trade} columns={columns} at={at} kind={kind}
      input={(
        <Field label="출판사명">
          <input className="field" value={pubName} maxLength={50} onChange={(e) => setPubName(e.target.value)} />
        </Field>
      )}
      filter={{ pubName }} filterLabel={`출판사: ${pubName || '전체'}`} />
  );
}

function Category({ me, active, screen, word, columns, sub, initialKind }: Props & {
  screen: 'bm253' | 'bm353'; word: '매입' | '반품'; columns: Column[]; sub: Column[]; initialKind: number;
}) {
  const at = useBranchPeriod(me, `${word}일자`);
  const kind = useKind(me, initialKind);
  const [search, start] = useSearch();
  const report = useReport(screen, search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const [popup, setPopup] = useState<{ row: Row; params: Params; branchName: string }>();
  const close = useCallback(() => setPopup(undefined), []);
  const title = SCREENS[screen].title;

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value }, label: `${at.label} / 상품 구분: ${kind.name}`, branchName: at.name,
  });
  const open = (r = row) => {
    if (r && search) setPopup({ row: r, params: search.params, branchName: search.branchName });
  };
  const doc: PrintDoc | null = search && rows.length ? {
    screen, title, condition: search.label, summary: 'grand',
    left: [`조회기간 : ${span(search.params)}`], right: [search.branchName], columns, rows,
  } : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {at.select}
        {kind.select}
        {at.period}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} onOpen={open} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <button type="button" className="btn" disabled={!row} onClick={() => open()}>상세현황</button>
        <PrintButtons doc={doc} />
        <ExcelButton screen={screen} rows={rows.length} condition={search?.label ?? ''} name={title}
          build={(x) => x.gridWorkbook(title, search!.label, columns, rows)} />
      </StatusLine>
      {popup && (
        <ListPopup screen={screen} title={`중분류별 ${word}현황`} onClose={close}
          label={`지점: ${popup.branchName} / 대분류: ${popup.row.name} / ${word}일자: ${span(popup.params)}`}
          path={`${screen}/sub`}
          params={{
            branch: popup.params.branch, from: popup.params.from, to: popup.params.to,
            bookKind: String(popup.row.book_kind), cate1: String(popup.row.cate1),
          }}
          columns={sub}
          print={{ left: [`대분류 : ${popup.row.name}`, `조회기간 : ${span(popup.params)}`], right: [popup.branchName] }} />
      )}
    </>
  );
}

function Average({ me, active, screen, word }: Props & { screen: 'bm258' | 'bm358'; word: '매입' | '반품' }) {
  const at = useBranchPeriod(me, `${word}일자`);
  const kind = useKind(me);
  const [group, setGroup] = useState('0');
  const groups = useReport(`${screen}/groups`, {}).data?.rows ?? [];
  const [search, start] = useSearch();
  const report = useReport(screen, search?.params ?? null, search?.run);
  const data = report.data;
  const { columns, rows } = useMemo(() => averagePivot(data?.rows ?? []), [data]);
  const title = SCREENS[screen].title;

  const onSearch = () => {
    const { from, to } = at.params;
    const groupName = groups.find((g) => String(g.kind) === group)?.kindname;
    start({
      params: { from, to, group, kind: kind.value },
      label: `${word}일자: ${span(at.params)} / 지점 구분: ${groupName ?? '허용 지점'} / 상품 구분: ${kind.name}`, branchName: '',
    });
  };

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {groups.length > 0 && (
          <Field label="지점 구분">
            <select className="field" value={group} onChange={(e) => setGroup(e.target.value)}>
              {groups.map((g) => (
                <option key={String(g.kind)} value={String(g.kind)}>{g.kindname}</option>
              ))}
            </select>
          </Field>
        )}
        {kind.select}
        {at.period}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <ExcelButton screen={screen} rows={rows.length} condition={search?.label ?? ''} name={title}
          build={(x) => x.gridWorkbook(title, search!.label, columns, rows)} />
      </StatusLine>
    </>
  );
}

const B = BUY_COLUMNS;
const R = RETURN_COLUMNS;
export const Bm291 = (props: Props) => <ByBizBranch {...props} screen="bm291" trade={BUY_BIZ} columns={B.bm291} />;
export const Bm391 = (props: Props) => <ByBizBranch {...props} screen="bm391" trade={RETURN_BIZ} columns={R.bm391} basis />;
export const Bm295 = (props: Props) => <ByPubBranch {...props} screen="bm295" trade={BUY_PUB} columns={B.bm295} />;
export const Bm395 = (props: Props) => <ByPubBranch {...props} screen="bm395" trade={RETURN_PUB} columns={R.bm395} />;
export const Bm253 = (props: Props) => <Category {...props} screen="bm253" word="매입" columns={B.bm253} sub={B.bm253_1} initialKind={1} />;
export const Bm353 = (props: Props) => <Category {...props} screen="bm353" word="반품" columns={R.bm353} sub={R.bm353_1} initialKind={0} />;
export const Bm258 = (props: Props) => <Average {...props} screen="bm258" word="매입" />;
export const Bm358 = (props: Props) => <Average {...props} screen="bm358" word="반품" />;

/** 매입처별 수불현황: 매입현황(II)와 반품현황(II)를 지점·매입처별 한 줄로. 상세 창은 두 화면의 것 */
export function Bm299({ me, active }: Props) {
  const at = useBranchPeriod(me, '조회일자');
  const kind = useKind(me);
  const [biz, setBiz] = useState<CodeValue>({ name: '' });
  const [by, setBy] = useState('0');
  const [search, start] = useSearch();
  const report = useReport('bm299', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const [popup, setPopup] = useState<{ side: 'buy' | 'return'; type: 'slips' | 'books'; row: Row; params: Params }>();
  const close = useCallback(() => setPopup(undefined), []);
  const buyColumns = useBranchColumns(me, '매입현황');
  const returnColumns = useBranchColumns(me, '반품현황');
  const title = SCREENS.bm299.title;
  // 조회한 지점을 따른다(조회 전에는 고른 지점). 엑셀도 같은 열
  const columns = branchColumns(INOUT_COLUMNS, search?.params.branch ?? at.branch);

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value, basis: by, ...bizParams(biz) },
    label: `${at.label} / 반품 기준: ${by === '1' ? '등록일자' : '확정일자'} / 매입처: ${biz.name || '전체'} / 상품 구분: ${kind.name}`,
    branchName: at.name,
  });
  const has = (prefix: 'buy' | 'ret') => !!row && (Number(row[`${prefix}_total_ea`]) !== 0 || Number(row[`${prefix}_total_money`]) !== 0);
  const open = (side: 'buy' | 'return', type: 'slips' | 'books') => {
    if (row && search) setPopup({ side, type, row, params: search.params });
  };

  const word = popup?.side === 'return' ? '반품' : '매입';
  const dates: Params | undefined = popup && {
    from: popup.params.from, to: popup.params.to, ...(popup.side === 'return' ? { basis: popup.params.basis } : {}),
  };
  const name = popup ? `매입처명 : ${popup.row.bizname}` : '';
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={at.branch} onChange={at.setBranch} allowAll />
        {kind.select}
        <CodeField target="biz" value={biz} onChange={setBiz} />
        {at.period}
        <Field label="반품 기준">
          <select className="field" value={by} onChange={(e) => setBy(e.target.value)}>
            <option value="0">확정일자</option>
            <option value="1">등록일자</option>
          </select>
        </Field>
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <button type="button" className="btn" disabled={!has('buy')} onClick={() => open('buy', 'slips')}>매입 전표상세</button>
        <button type="button" className="btn" disabled={!has('buy')} onClick={() => open('buy', 'books')}>매입 도서상세</button>
        <button type="button" className="btn" disabled={!has('ret')} onClick={() => open('return', 'slips')}>반품 전표상세</button>
        <button type="button" className="btn" disabled={!has('ret')} onClick={() => open('return', 'books')}>반품 도서상세</button>
        <ExcelButton screen="bm299" rows={rows.length} condition={search?.label ?? ''} name={title}
          build={(x) => x.gridWorkbook(title, search!.label, columns, rows)} />
      </StatusLine>
      {popup?.type === 'slips' && (
        <SlipPopups screen="bm299" path={`bm299/${popup.side}`} trade={popup.side === 'buy' ? BUY_BIZ : RETURN_BIZ} row={popup.row}
          name={name} onClose={close}
          params={{ branch: String(popup.row.branchcode), ...dates!, bizCode: String(popup.row.bizcode) }} />
      )}
      {popup?.type === 'books' && (
        <ListPopup screen="bm299" title={`매입처별 ${word} 도서현황`} onClose={close} label={`${name} / ${word}일자: ${span(popup.params)}`}
          path={`bm299/${popup.side}/by-branch`} params={{ ...dates!, bizCode: String(popup.row.bizcode) }}
          columns={popup.side === 'buy' ? buyColumns : returnColumns} />
      )}
    </>
  );
}
