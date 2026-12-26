// 수불현황: 출판사별·분류별·도서별·일보·월보. 매입처별(uBM299, purchase2.tsx)과 같은 열이고, 상세 창은 매입·반품 화면의 것
import { useCallback, useState } from 'react';
import { branchColumns, BUY_COLUMNS, INOUT2_COLUMNS, RETURN_COLUMNS, SCREENS, type Column, type Me, type Row } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { BranchSelect, ConditionBar, dashed, defaultBranch, Field, GridBox, StatusLine, todayIso } from '../components/ui.tsx';
import { useBranchPeriod, useKind, usePicked, useSearch } from './purchase.tsx';
import { ListPopup, SlipPopups, useBranchColumns } from './purchase2.tsx';

interface Props { me: Me; active: boolean }
type Params = Record<string, string>;
type Side = 'buy' | 'return';

const WORD: Record<Side, string> = { buy: '매입', return: '반품' };
const span = (p: Params) => `${dashed(p.from)} ~ ${dashed(p.to)}`;
/** 고른 줄에 그쪽(매입·반품) 자료가 있는지 */
const has = (row: Row | undefined, side: Side) => {
  const prefix = side === 'buy' ? 'buy' : 'ret';
  return !!row && (Number(row[`${prefix}_total_ea`]) !== 0 || Number(row[`${prefix}_total_money`]) !== 0);
};

/** 매입·반품 상세를 여는 버튼 */
function SideButtons({ row, word, open }: { row?: Row; word: string; open: (side: Side) => void }) {
  return (['buy', 'return'] as const).map((side) => (
    <button key={side} type="button" className="btn" disabled={!has(row, side)} onClick={() => open(side)}>{WORD[side]} {word}</button>
  ));
}

function InoutExcel({ screen, columns, rows, label }: { screen: 'bm2991' | 'bm2992' | 'bm2993' | 'bm2994' | 'bm2995'; columns: Column[]; rows: Row[]; label?: string }) {
  const { title } = SCREENS[screen];
  return (
    <ExcelButton screen={screen} rows={rows.length} condition={label ?? ''} name={title}
      build={(x) => x.gridWorkbook(title, label!, columns, rows)} />
  );
}

export function Bm2991({ me, active }: Props) {
  const at = useBranchPeriod(me, '조회일자');
  const kind = useKind(me);
  const [pubName, setPubName] = useState('');
  const [search, start] = useSearch();
  const report = useReport('bm2991', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const [popup, setPopup] = useState<{ side: Side; type: 'slips' | 'books'; row: Row; params: Params }>();
  const close = useCallback(() => setPopup(undefined), []);
  const buyColumns = useBranchColumns(me, '매입현황');
  const returnColumns = useBranchColumns(me, '반품현황');
  const columns = branchColumns(INOUT2_COLUMNS.bm2991, search?.params.branch ?? at.branch);

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value, pubName },
    label: `${at.label} / 출판사: ${pubName || '전체'} / 상품 구분: ${kind.name}`, branchName: at.name,
  });
  const open = (side: Side, type: 'slips' | 'books') => {
    if (row && search) setPopup({ side, type, row, params: search.params });
  };
  const dates: Params | undefined = popup && { from: popup.params.from, to: popup.params.to };
  const name = popup ? `출판사명 : ${popup.row.pubname}` : '';
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={at.branch} onChange={at.setBranch} allowAll />
        {kind.select}
        <Field label="출판사명">
          <input className="field" value={pubName} maxLength={50} onChange={(e) => setPubName(e.target.value)} />
        </Field>
        {at.period}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <SideButtons row={row} word="전표상세" open={(side) => open(side, 'slips')} />
        <SideButtons row={row} word="도서상세" open={(side) => open(side, 'books')} />
        <InoutExcel screen="bm2991" columns={columns} rows={rows} label={search?.label} />
      </StatusLine>
      {popup?.type === 'slips' && (
        <SlipPopups screen="bm2991" path={`bm2991/${popup.side}`} side={popup.side} row={popup.row} name={name} onClose={close}
          params={{ branch: String(popup.row.branchcode), ...dates!, kind: popup.params.kind, pubCode: String(popup.row.pubcode) }} />
      )}
      {popup?.type === 'books' && (
        <ListPopup screen="bm2991" title={`출판사별 ${WORD[popup.side]} 도서현황`} onClose={close}
          label={`${name} / ${WORD[popup.side]}일자: ${span(popup.params)}`}
          path={`bm2991/${popup.side}/by-branch`} params={{ ...dates!, pubCode: String(popup.row.pubcode) }}
          columns={popup.side === 'buy' ? buyColumns : returnColumns} />
      )}
    </>
  );
}

export function Bm2992({ me, active }: Props) {
  const at = useBranchPeriod(me, '조회일자');
  const kind = useKind(me, 1);
  const [search, start] = useSearch();
  const report = useReport('bm2992', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const [popup, setPopup] = useState<{ row: Row; params: Params; branchName: string }>();
  const close = useCallback(() => setPopup(undefined), []);
  const columns = INOUT2_COLUMNS.bm2992;

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value }, label: `${at.label} / 상품 구분: ${kind.name}`, branchName: at.name,
  });
  const open = (r = row) => {
    if (r && search) setPopup({ row: r, params: search.params, branchName: search.branchName });
  };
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
        <InoutExcel screen="bm2992" columns={columns} rows={rows} label={search?.label} />
      </StatusLine>
      {popup && (
        <ListPopup screen="bm2992" title="중분류별 수불현황" onClose={close}
          label={`지점: ${popup.branchName} / 대분류: ${popup.row.name} / 조회일자: ${span(popup.params)}`}
          path="bm2992/sub" columns={INOUT2_COLUMNS.bm2992Sub}
          params={{
            branch: popup.params.branch, from: popup.params.from, to: popup.params.to,
            bookKind: String(popup.row.book_kind), cate1: String(popup.row.cate1),
          }} />
      )}
    </>
  );
}

export function Bm2993({ me, active }: Props) {
  const at = useBranchPeriod(me, '조회일자');
  const kind = useKind(me, 1);
  const [goods, setGoods] = useState('');
  const [search, start] = useSearch();
  const report = useReport('bm2993', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const [popup, setPopup] = useState<{ side: Side; row: Row; params: Params }>();
  const close = useCallback(() => setPopup(undefined), []);
  const columns = INOUT2_COLUMNS.bm2993;

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value, goods },
    label: `${at.label} / 도서: ${goods || '전체'} / 상품 구분: ${kind.name}`, branchName: at.name,
  });
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {at.select}
        {kind.select}
        <Field label="도서명(코드)">
          <input className="field" value={goods} maxLength={50} onChange={(e) => setGoods(e.target.value)} />
        </Field>
        {at.period}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <SideButtons row={row} word="내역" open={(side) => row && search && setPopup({ side, row, params: search.params })} />
        <InoutExcel screen="bm2993" columns={columns} rows={rows} label={search?.label} />
      </StatusLine>
      {popup && (
        <ListPopup screen="bm2993" title={`도서별 ${WORD[popup.side]} 내역`} onClose={close}
          label={`도서: ${popup.row.goodsname} / ${WORD[popup.side]}일자: ${span(popup.params)}`}
          path={`bm2993/${popup.side}/lines`}
          params={{ branch: popup.params.branch, from: popup.params.from, to: popup.params.to, goodscode: String(popup.row.goodscode) }}
          columns={popup.side === 'buy' ? BUY_COLUMNS.bm254Lines : RETURN_COLUMNS.bm354Lines} />
      )}
    </>
  );
}

/** 하루의 전표 → 도서(uBM256·356의 아래 두 표) */
function DaySlips({ side, row, params, onClose }: { side: Side; row: Row; params: Params; onClose: () => void }) {
  const [slip, setSlip] = useState<Row>();
  const close = useCallback(() => setSlip(undefined), []);
  const day = { ...params, from: String(row.key), to: String(row.key) };
  const label = `${WORD[side]}일자: ${row.reg_date}`;
  return (
    <>
      <ListPopup screen="bm2994" title={`${WORD[side]} 전표현황`} label={label} onClose={onClose}
        path={`bm2994/${side}/slips`} params={day}
        columns={side === 'buy' ? BUY_COLUMNS.bm256Slips : RETURN_COLUMNS.bm356Slips}
        next={{ label: '상세현황', open: setSlip }} />
      {slip && (
        <ListPopup screen="bm2994" title={`${WORD[side]} 도서현황`} label={`${label} / 전표번호: ${slip.slip ?? slip.buy_no}`} onClose={close}
          path={`bm2994/${side}/lines`} params={{ ...day, buyNo: String(slip.buy_no) }}
          columns={side === 'buy' ? BUY_COLUMNS.bm255Lines : RETURN_COLUMNS.bm356Lines} />
      )}
    </>
  );
}

export function Bm2994({ me, active }: Props) {
  const at = useBranchPeriod(me, '조회일자');
  const kind = useKind(me);
  const [search, start] = useSearch();
  const report = useReport('bm2994', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const [popup, setPopup] = useState<{ side: Side; row: Row; params: Params }>();
  const close = useCallback(() => setPopup(undefined), []);
  const columns = INOUT2_COLUMNS.bm2994;

  const onSearch = () => start({
    params: { ...at.params, kind: kind.value }, label: `${at.label} / 상품 구분: ${kind.name}`, branchName: at.name,
  });
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        {at.select}
        {kind.select}
        {at.period}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <SideButtons row={row} word="전표상세" open={(side) => row && search && setPopup({ side, row, params: search.params })} />
        <InoutExcel screen="bm2994" columns={columns} rows={rows} label={search?.label} />
      </StatusLine>
      {popup && <DaySlips {...popup} onClose={close} />}
    </>
  );
}

export function Bm2995({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [year, setYear] = useState(() => todayIso().slice(0, 4));
  const kind = useKind(me);
  const [search, start] = useSearch();
  const report = useReport('bm2995', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  let month: Params | null = null;
  if (row && search) {
    const key = String(row.key);
    const last = new Date(Date.UTC(+key.slice(0, 4), +key.slice(4, 6), 0)).getUTCDate();
    month = { ...search.params, from: `${key}01`, to: `${key}${last}` };
  }
  const days = useReport('bm2995/days', month, search?.run);
  const branchName = me.branches.find((b) => b.code === branch)?.name ?? branch;
  const columns = INOUT2_COLUMNS.bm2995;

  const onSearch = () => start({
    params: { branch, from: `${year}0101`, to: `${year}1231`, kind: kind.value },
    label: `지점: ${branchName} / 조회년도: ${year}년 / 상품 구분: ${kind.name}`, branchName,
  });
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        {kind.select}
        <Field label="조회년도">
          <input className="field w-24" type="number" required min={2000} max={2099} value={year} onChange={(e) => setYear(e.target.value)} />
        </Field>
      </ConditionBar>
      <GridBox title="수불월보" className="h-2/5">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <GridBox title="수불일보" note={row && `${row.reg_date}`} className="flex-1">
        <DataGrid columns={INOUT2_COLUMNS.bm2994} rows={row ? (days.data?.rows ?? []) : []} loading={days.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error ?? days.error} count={rows.length}>
        <InoutExcel screen="bm2995" columns={columns} rows={rows} label={search?.label} />
      </StatusLine>
    </>
  );
}
