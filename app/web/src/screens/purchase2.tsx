// 매입 화면 (2단계 2번 묶음: uBM291~298, 253, 253_1, 258)
import { useCallback, useMemo, useState } from 'react';
import {
  ALL_BRANCHES, averagePivot, BUY_COLUMNS, buyByBranchColumns, SCREENS, type Column, type Me, type Row, type ScreenId,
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
function ListPopup({ screen, title, label, path, params, columns, onClose, print, next }: PopupProps) {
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
const useBranchColumns = (me: Me) =>
  useMemo(() => buyByBranchColumns(me.operatingBranches.filter((b) => b.code !== ALL_BRANCHES)), [me]);

/** 전표 목록 → 전표의 도서. uBM292→293, uBM296→297 */
function SlipPopups(props: {
  screen: 'bm291' | 'bm295'; row: Row; params: Params; name: string; onClose: () => void;
}) {
  const { screen, row, params, name, onClose } = props;
  const [slip, setSlip] = useState<Row>();
  const close = useCallback(() => setSlip(undefined), []);
  const biz = screen === 'bm291';
  const label = `지점: ${row.branchname} / ${name} / 매입일자: ${span(params)}`;
  return (
    <>
      <ListPopup screen={screen} title={biz ? '매입처별/전표별 현황' : '출판사별 상세현황'} label={label} onClose={onClose}
        path={`${screen}/slips`} params={params} columns={biz ? BUY_COLUMNS.bm251Slips : BUY_COLUMNS.bm252Slips}
        print={{ left: [name, `조회기간 : ${span(params)}`], right: [String(row.branchname)] }}
        next={{ label: '상세현황', open: setSlip }} />
      {slip && (
        <ListPopup screen={screen} title={biz ? '매입처별 도서현황' : '출판사별 도서현황'} onClose={close}
          label={`${label} / 전표번호: ${slip.buy_no}`}
          path={`${screen}/lines`} params={{ ...params, buyNo: String(slip.buy_no) }}
          columns={biz ? BUY_COLUMNS.bm293 : BUY_COLUMNS.bm297}
          print={{ left: [name, `매입일자 : ${slip.reg_date} / 전표일자 : ${slip.chit_date}`], right: [String(row.branchname)] }} />
      )}
    </>
  );
}

/** uBM291, 295: 지점별 목록과 두 개의 상세 창 */
function BranchList(props: {
  me: Me; active: boolean; screen: 'bm291' | 'bm295';
  at: ReturnType<typeof useBranchPeriod>; kind: ReturnType<typeof useKind>;
  input: React.ReactNode; filter: Params; filterLabel: string;
}) {
  const { me, active, screen, at, kind, input, filter, filterLabel } = props;
  const biz = screen === 'bm291';
  const columns = biz ? BUY_COLUMNS.bm291 : BUY_COLUMNS.bm295;
  const [search, start] = useSearch();
  const report = useReport(screen, search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const [popup, setPopup] = useState<{ type: 'slips' | 'books'; row: Row; params: Params }>();
  const close = useCallback(() => setPopup(undefined), []);
  const branchColumns = useBranchColumns(me);
  const title = SCREENS[screen].title;

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value, ...filter },
    label: `${at.label} / ${filterLabel} / 상품 구분: ${kind.name}`, branchName: at.name,
  });
  const open = (type: 'slips' | 'books', r = row) => {
    if (r && search) setPopup({ type, row: r, params: search.params });
  };

  const rowKey: Params | undefined = popup && (biz ? { bizCode: String(popup.row.bizcode) } : { pubCode: String(popup.row.pubcode) });
  const dates = popup && { from: popup.params.from, to: popup.params.to };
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
        <SlipPopups screen={screen} row={popup.row} name={name} onClose={close}
          params={{ branch: String(popup.row.branchcode), ...dates!, ...rowKey!, ...(biz ? {} : { kind: popup.params.kind }) }} />
      )}
      {popup?.type === 'books' && (
        <ListPopup screen={screen} title={biz ? '매입처별 도서현황(II)' : '출판사별 도서현황(II)'} onClose={close}
          label={`${name} / 매입일자: ${span(popup.params)}`}
          path={`${screen}/by-branch`} params={{ ...dates!, ...rowKey! }} columns={branchColumns} />
      )}
    </>
  );
}

export function Bm291({ me, active }: Props) {
  const at = useBranchPeriod(me);
  const kind = useKind(me);
  const [biz, setBiz] = useState<CodeValue>({ name: '' });
  return (
    <BranchList me={me} active={active} screen="bm291" at={at} kind={kind}
      input={<CodeField target="biz" value={biz} onChange={setBiz} />}
      filter={bizParams(biz)} filterLabel={`매입처: ${biz.name || '전체'}`} />
  );
}

export function Bm295({ me, active }: Props) {
  const at = useBranchPeriod(me);
  const kind = useKind(me);
  const [pubName, setPubName] = useState('');
  return (
    <BranchList me={me} active={active} screen="bm295" at={at} kind={kind}
      input={(
        <Field label="출판사명">
          <input className="field" value={pubName} maxLength={50} onChange={(e) => setPubName(e.target.value)} />
        </Field>
      )}
      filter={{ pubName }} filterLabel={`출판사: ${pubName || '전체'}`} />
  );
}

export function Bm253({ me, active }: Props) {
  const at = useBranchPeriod(me);
  const kind = useKind(me, 1);
  const [search, start] = useSearch();
  const report = useReport('bm253', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const [popup, setPopup] = useState<{ row: Row; params: Params; branchName: string }>();
  const close = useCallback(() => setPopup(undefined), []);
  const title = SCREENS.bm253.title;

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value }, label: `${at.label} / 상품 구분: ${kind.name}`, branchName: at.name,
  });
  const open = (r = row) => {
    if (r && search) setPopup({ row: r, params: search.params, branchName: search.branchName });
  };
  const doc: PrintDoc | null = search && rows.length ? {
    screen: 'bm253', title, condition: search.label, summary: 'grand',
    left: [`조회기간 : ${span(search.params)}`], right: [search.branchName], columns: BUY_COLUMNS.bm253, rows,
  } : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {at.select}
        {kind.select}
        {at.period}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={BUY_COLUMNS.bm253} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} onOpen={open} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <button type="button" className="btn" disabled={!row} onClick={() => open()}>상세현황</button>
        <PrintButtons doc={doc} />
        <ExcelButton screen="bm253" rows={rows.length} condition={search?.label ?? ''} name={title}
          build={(x) => x.gridWorkbook(title, search!.label, BUY_COLUMNS.bm253, rows)} />
      </StatusLine>
      {popup && (
        <ListPopup screen="bm253" title="중분류별 매입현황" onClose={close}
          label={`지점: ${popup.branchName} / 대분류: ${popup.row.name} / 매입일자: ${span(popup.params)}`}
          path="bm253/sub"
          params={{
            branch: popup.params.branch, from: popup.params.from, to: popup.params.to,
            bookKind: String(popup.row.book_kind), cate1: String(popup.row.cate1),
          }}
          columns={BUY_COLUMNS.bm253_1}
          print={{ left: [`대분류 : ${popup.row.name}`, `조회기간 : ${span(popup.params)}`], right: [popup.branchName] }} />
      )}
    </>
  );
}

export function Bm258({ me, active }: Props) {
  const at = useBranchPeriod(me);
  const kind = useKind(me);
  const [group, setGroup] = useState('0');
  const groups = useReport('bm258/groups', {}).data?.rows ?? [];
  const [search, start] = useSearch();
  const report = useReport('bm258', search?.params ?? null, search?.run);
  const data = report.data;
  const { columns, rows } = useMemo(() => averagePivot(data?.rows ?? []), [data]);
  const title = SCREENS.bm258.title;

  const onSearch = () => {
    const { from, to } = at.params;
    const groupName = groups.find((g) => String(g.kind) === group)?.kindname;
    start({
      params: { from, to, group, kind: kind.value },
      label: `매입일자: ${span(at.params)} / 지점 구분: ${groupName ?? '허용 지점'} / 상품 구분: ${kind.name}`, branchName: '',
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
        <ExcelButton screen="bm258" rows={rows.length} condition={search?.label ?? ''} name={title}
          build={(x) => x.gridWorkbook(title, search!.label, columns, rows)} />
      </StatusLine>
    </>
  );
}
