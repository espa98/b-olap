// 재고현황 (2단계 6번 묶음: uBM951, 952, 953, 957과 팝업)
import { useCallback, useState, type ReactNode } from 'react';
import { SCREENS, STOCK_COLUMNS, type Column, type Me, type Row, type ScreenId } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { GoodsDetail } from '../components/GoodsDetail.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Modal, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { useKind, usePicked, useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }
type Params = Record<string, string>;

const number = (v: unknown) => Number(v ?? 0).toLocaleString('ko-KR');
const bit = (v: boolean) => (v ? '1' : '0');

function Check({ label, value, onChange }: { label: string; value: boolean; onChange: (v: boolean) => void }) {
  return (
    <label className="flex items-center gap-1 whitespace-nowrap">
      <input type="checkbox" checked={value} onChange={(e) => onChange(e.target.checked)} />{label}
    </label>
  );
}

/** 도서 목록은 5,000줄까지만 온다. 넘으면 전체 합계를 글로 보인다 */
function truncated(rows: Row[]) {
  const first = rows[0];
  if (!first || Number(first.all_rows ?? rows.length) <= rows.length) return undefined;
  return `전체 ${number(first.all_rows)}종 중 ${number(rows.length)}종 표시 · 전체 재고 ${number(first.all_stock_ea)} / 반품예정 ${number(first.all_return_ea)} / 납품예정 ${number(first.all_deli_ea)} / 금액 ${number(first.all_money)}`;
}

interface ListProps {
  screen: ScreenId;
  title: string;
  label: string;
  columns: Column[];
  report: ReturnType<typeof useReport>;
  /** 줄을 더블클릭하거나 버튼을 누를 때 */
  actions?: { label: string; open: (row: Row) => void }[];
  print?: string[];
  branchName: string;
}

/** 표 하나와 상태 줄. 화면과 팝업이 같이 쓴다 */
function StockList({ screen, title, label, columns, report, actions = [], print, branchName }: ListProps) {
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const note = truncated(rows);
  const doc: PrintDoc | null = print && rows.length
    ? { screen, title, condition: label, summary: note ? 'none' : 'grand', left: print, right: [branchName], columns, rows }
    : null;
  return (
    <>
      <GridBox title="검색목록" note={note} className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} selected={actions.length ? row : undefined} onSelect={pick}
          onOpen={actions[0]?.open} noTotals={!!note} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        {actions.map((a) => (
          <button key={a.label} type="button" className="btn" disabled={!row} onClick={() => row && a.open(row)}>{a.label}</button>
        ))}
        {print && <PrintButtons doc={doc} />}
        <ExcelButton screen={screen} rows={rows.length} condition={label} name={title} build={(x) => x.gridWorkbook(title, label, columns, rows)} />
      </StatusLine>
    </>
  );
}

/** 도서 목록 팝업(uBM952_1, 953_1, 957_2). 더블클릭하면 상세정보 창 */
function BooksPopup(props: {
  screen: 'bm952' | 'bm953' | 'bm957'; title: string; label: string; path: string; params: Params; columns: Column[];
  branchName: string; onClose: () => void; children?: ReactNode;
}) {
  const { screen, title, label, path, params, columns, branchName, onClose, children } = props;
  const report = useReport(path, params);
  const [detail, setDetail] = useState<string>();
  const close = useCallback(() => setDetail(undefined), []);
  return (
    <Modal title={`${title} — ${label}`} onClose={onClose}>
      {children}
      <StockList screen={screen} title={title} label={label} columns={columns} report={report} branchName={branchName}
        print={[label]} actions={[{ label: '상세정보', open: (r) => setDetail(String(r.goodscode)) }]} />
      {detail && <GoodsDetail screen={screen} goodscode={detail} onClose={close} />}
    </Modal>
  );
}

const useBranch = (me: Me) => {
  const [branch, setBranch] = useState(defaultBranch(me));
  return { branch, setBranch, name: me.branches.find((b) => b.code === branch)?.name ?? branch };
};

export function Bm951({ me, active }: Props) {
  const at = useBranch(me);
  const [stockZero, setStockZero] = useState(true);
  const [noSoldout, setNoSoldout] = useState(false);
  const [pubName, setPubName] = useState('');
  const [goodsName, setGoodsName] = useState('');
  const [contains, setContains] = useState(true);
  const [usePubDate, setUsePubDate] = useState(false);
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [useCategory, setUseCategory] = useState(false);
  const [cate1, setCate1] = useState('');
  const [cate2, setCate2] = useState('');
  const categories = (useReport('bm951/categories', useCategory ? { bookKind: '1' } : null).data?.rows ?? []) as Row[];
  const [search, start] = useSearch();
  const report = useReport('bm951', search?.params ?? null, search?.run);
  const [detail, setDetail] = useState<string>();
  const close = useCallback(() => setDetail(undefined), []);

  const onSearch = () => start({
    params: {
      branch: at.branch, stockZero: bit(stockZero), noSoldout: bit(noSoldout), pubName, goodsName, contains: bit(contains),
      ...(usePubDate ? { pubFrom: toYmd(from), pubTo: toYmd(to) } : {}),
      ...(useCategory && cate1 ? { cate1, ...(cate2 ? { cate2 } : {}) } : {}),
    },
    label: `지점: ${at.name} / 도서명: ${goodsName || '전체'} / 출판사: ${pubName || '전체'}${stockZero ? ' / 재고 0 제외' : ''}`,
    branchName: at.name,
  });

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={at.branch} onChange={at.setBranch} />
        <Field label="도서명">
          <input className="field" value={goodsName} maxLength={50} onChange={(e) => setGoodsName(e.target.value)} />
        </Field>
        <Check label="부분 일치" value={contains} onChange={setContains} />
        <Field label="출판사명">
          <input className="field" value={pubName} maxLength={50} onChange={(e) => setPubName(e.target.value)} />
        </Field>
        <Check label="발행일" value={usePubDate} onChange={setUsePubDate} />
        {usePubDate && (
          <span className="flex items-center gap-1">
            <input className="field" type="date" aria-label="발행일 시작" required value={from} onChange={(e) => setFrom(e.target.value)} />~
            <input className="field" type="date" aria-label="발행일 끝" required value={to} onChange={(e) => setTo(e.target.value)} />
          </span>
        )}
        <Check label="내용분류" value={useCategory} onChange={setUseCategory} />
        {useCategory && (
          <>
            <select className="field" aria-label="대분류" value={cate1} onChange={(e) => { setCate1(e.target.value); setCate2(''); }}>
              <option value="">전체</option>
              {categories.filter((x) => x.level === 1).map((x) => (
                <option key={String(x.cate1)} value={String(x.cate1)}>{x.name}</option>
              ))}
            </select>
            <select className="field" aria-label="중분류" value={cate2} onChange={(e) => setCate2(e.target.value)}>
              <option value="">전체</option>
              {categories.filter((x) => x.level === 2 && x.cate1 === cate1).map((x) => (
                <option key={String(x.cate2)} value={String(x.cate2)}>{x.name}</option>
              ))}
            </select>
          </>
        )}
        <Check label="재고 0 제외" value={stockZero} onChange={setStockZero} />
        <Check label="절판 제외" value={noSoldout} onChange={setNoSoldout} />
      </ConditionBar>
      <StockList screen="bm951" title={SCREENS.bm951.title} label={search?.label ?? ''} columns={STOCK_COLUMNS.bm951} report={report}
        branchName={search?.branchName ?? ''} print={[search?.label ?? '']}
        actions={[{ label: '상세정보', open: (r) => setDetail(String(r.goodscode)) }]} />
      {detail && <GoodsDetail screen="bm951" goodscode={detail} onClose={close} />}
    </>
  );
}

/** uBM952, 953: 매입처·출판사별 목록과 도서 팝업 */
function ByOwner({ me, active, screen }: Props & { screen: 'bm952' | 'bm953' }) {
  const biz = screen === 'bm952';
  const word = biz ? '매입처' : '출판사';
  const at = useBranch(me);
  const kind = useKind(me, 1);
  const [name, setName] = useState('');
  const [stockZero, setStockZero] = useState(true);
  const [search, start] = useSearch();
  const report = useReport(screen, search?.params ?? null, search?.run);
  const [popup, setPopup] = useState<{ row: Row; params: Params; branchName: string }>();
  const close = useCallback(() => setPopup(undefined), []);
  const columns = biz ? STOCK_COLUMNS.bm952 : STOCK_COLUMNS.bm953;

  const onSearch = () => start({
    params: { branch: at.branch, kind: kind.value, [biz ? 'bizName' : 'pubName']: name, stockZero: bit(stockZero) },
    label: `지점: ${at.name} / ${word}: ${name || '전체'} / 상품 구분: ${kind.name}${stockZero ? ' / 재고 0 제외' : ''}`,
    branchName: at.name,
  });

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={at.branch} onChange={at.setBranch} />
        {kind.select}
        <Field label={`${word}명`}>
          <input className="field" value={name} maxLength={50} onChange={(e) => setName(e.target.value)} />
        </Field>
        <Check label="재고 0 제외" value={stockZero} onChange={setStockZero} />
      </ConditionBar>
      <StockList screen={screen} title={SCREENS[screen].title} label={search?.label ?? ''} columns={columns} report={report}
        branchName={search?.branchName ?? ''} print={[search?.label ?? '']}
        actions={[{ label: '상세보기', open: (row) => search && setPopup({ row, params: search.params, branchName: search.branchName }) }]} />
      {popup && (
        <BooksPopup screen={screen} title={`${word}별/도서별 재고현황`} onClose={close} branchName={popup.branchName}
          label={`지점: ${popup.branchName} / ${word}: ${biz ? popup.row.bizname : popup.row.pubname}`}
          path={`${screen}/books`} columns={biz ? STOCK_COLUMNS.bm952_1 : STOCK_COLUMNS.bm953_1}
          params={{
            branch: popup.params.branch, kind: popup.params.kind, stockZero: popup.params.stockZero,
            ...(biz ? { bizCode: String(popup.row.bizcode) } : { pubCode: String(popup.row.pubcode) }),
          }} />
      )}
    </>
  );
}
export const Bm952 = (props: Props) => <ByOwner {...props} screen="bm952" />;
export const Bm953 = (props: Props) => <ByOwner {...props} screen="bm953" />;

/** uBM957_1 */
function SubCategories(props: { title: string; label: string; params: Params; branchName: string; onClose: () => void }) {
  const report = useReport('bm957/sub', props.params);
  return (
    <Modal title={`분류별 재고상세현황 — ${props.label}`} onClose={props.onClose}>
      <StockList screen="bm957" title="중분류별 재고현황" label={props.label} columns={STOCK_COLUMNS.bm957_1} report={report} branchName={props.branchName} />
    </Modal>
  );
}

export function Bm957({ me, active }: Props) {
  const at = useBranch(me);
  const kind = useKind(me, 1);
  const [stockZero, setStockZero] = useState(true);
  const [search, start] = useSearch();
  const report = useReport('bm957', search?.params ?? null, search?.run);
  const [popup, setPopup] = useState<{ type: 'sub' | 'books'; row: Row; branch: string; branchName: string }>();
  const close = useCallback(() => setPopup(undefined), []);

  const onSearch = () => start({
    params: { branch: at.branch, kind: kind.value, stockZero: bit(stockZero) },
    label: `지점: ${at.name} / 상품 구분: ${kind.name}${stockZero ? ' / 재고 0 제외' : ''}`, branchName: at.name,
  });
  const open = (type: 'sub' | 'books') => (row: Row) => search && setPopup({ type, row, branch: search.params.branch, branchName: search.branchName });
  const key = popup && { branch: popup.branch, bookKind: String(popup.row.book_kind), cate1: String(popup.row.cate1) };
  const label = popup ? `지점: ${popup.branchName} / 대분류: ${popup.row.name}` : '';

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={at.branch} onChange={at.setBranch} />
        {kind.select}
        <Check label="재고 0 제외" value={stockZero} onChange={setStockZero} />
      </ConditionBar>
      <StockList screen="bm957" title={SCREENS.bm957.title} label={search?.label ?? ''} columns={STOCK_COLUMNS.bm957} report={report}
        branchName={search?.branchName ?? ''}
        actions={[{ label: '분류.상세보기', open: open('sub') }, { label: '도서.상세보기', open: open('books') }]} />
      {popup?.type === 'sub' && <SubCategories title="" label={label} params={key!} branchName={popup.branchName} onClose={close} />}
      {popup?.type === 'books' && (
        <BooksPopup screen="bm957" title="분류별 도서 재고현황" label={label} path="bm957/books" params={key!}
          columns={STOCK_COLUMNS.bm957_2} branchName={popup.branchName} onClose={close} />
      )}
    </>
  );
}
