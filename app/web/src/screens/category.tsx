// 1단계 6번 묶음: 분류·위치·재고 (uBM153, 154, 155, 562, 584, 585)
import { useMemo, useState, type ReactNode } from 'react';
import {
  ALL_BRANCHES, categorySalesColumns, classColumns, classGoodsColumns, detailColumns, goodsDayColumns, goodsFlowColumns, goodsSalesMain,
  kindParam, locationColumns, SCREENS, type Column, type Me, type Row, type ScreenId,
} from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { GoodsDetail } from '../components/GoodsDetail.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { BranchSelect, defaultBranch, Field, GridBox, Modal, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { CHECKS, SalesChecks } from './analysis.tsx';
import { Layout, useGroups, useSearch } from './trade.tsx';

type Props = { me: Me; active: boolean };
const branchName = (me: Me, code: string) => me.branches.find((b) => b.code === code)?.name ?? '';
const dashed = (ymd: string) => `${ymd.slice(0, 4)}-${ymd.slice(4, 6)}-${ymd.slice(6, 8)}`;

/** 상품 구분(상품 구분) 선택. `value`는 서버로 보내는 값('0'이면 전체) */
function useKind(me: Me) {
  const [kind, setKind] = useState(me.kinds[0]?.kind ?? '0');
  return {
    value: kindParam(me.kinds.find((k) => k.kind === kind) ?? { kind, name: '' }),
    field: (
      <Field label="상품 구분">
        <select className="field" value={kind} onChange={(e) => setKind(e.target.value)}>
          {me.kinds.map((k) => <option key={k.kind} value={k.kind}>{k.name}</option>)}
        </select>
      </Field>
    ),
  };
}

function useDates() {
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  return { from, to, setFrom, setTo };
}
type Dates = ReturnType<typeof useDates>;
const Range = ({ label, value }: { label: string; value: Dates }) => (
  <Field label={label}>
    <input className="field" type="date" required value={value.from} onChange={(e) => value.setFrom(e.target.value)} />
    ~
    <input className="field" type="date" required value={value.to} onChange={(e) => value.setTo(e.target.value)} />
  </Field>
);

const printDoc = (screen: ScreenId, title: string, left: string[], right: string[], columns: Column[], rows: Row[]): PrintDoc | null =>
  rows.length ? { screen, title, left, right, columns, rows, condition: [...right, ...left].join(' / '), summary: 'grand', perPage: 25 } : null;

/** 상세 팝업: 표 하나와 엑셀·인쇄 */
function Popup(props: {
  screen: ScreenId;
  path: string;
  params: Record<string, string>;
  title: string;
  condition: string;
  columns: Column[];
  onClose: () => void;
  print?: PrintDoc['title'];
  left?: string[];
  right?: string[];
  onOpen?: (row: Row) => void;
  actions?: (selected: Row | undefined) => ReactNode;
  children?: ReactNode;
}) {
  const report = useReport(props.path, props.params);
  const rows = report.data?.rows ?? [];
  const [selected, setSelected] = useState<Row>();
  return (
    <Modal title={props.title} onClose={props.onClose}>
      <div className="min-h-0 flex-1 p-1">
        <DataGrid columns={props.columns} rows={rows} loading={report.isFetching} selected={selected} onSelect={setSelected} onOpen={props.onOpen} focusFirst />
      </div>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        {props.actions?.(selected)}
        {props.print && <PrintButtons doc={printDoc(props.screen, props.print, props.left ?? [], props.right ?? [], props.columns, rows)} />}
        <ExcelButton screen={props.screen} rows={rows.length} condition={props.condition} name={props.title} build={(x) => x.gridWorkbook(props.title.slice(0, 31), props.condition, props.columns, rows)} />
      </StatusLine>
      {props.children}
    </Modal>
  );
}

// ── uBM153, 562 ──
function ClassScreen({ me, active, screen }: Props & { screen: 'bm153' | 'bm562' }) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const now = useDates();
  const before = useDates();
  const kind = useKind(me);
  const { search, report, start } = useSearch(screen);
  const columns = useMemo(() => classColumns(screen === 'bm153' ? '금액' : '판매금액', screen === 'bm562'), [screen]);
  const rows = report.data?.rows ?? [];
  const [selected, setSelected] = useState<Row>();
  const [detail, setDetail] = useState<Row | null>(null);
  const p = search?.params;
  const right = p ? [`지점명 : ${branchName(me, p.branch)}`] : [];
  const left = p ? [`조회기간 : ${dashed(p.from)} ~ ${dashed(p.to)}`, `대비기간 : ${dashed(p.from2)} ~ ${dashed(p.to2)}`] : [];
  return (
    <>
      <Layout
        screen={screen} {...{ active, search, report, columns, rows, selected }} onSelect={setSelected} onOpen={setDetail}
        onSearch={() => {
          setSelected(undefined);
          start(
            { branch, kind: kind.value, from: toYmd(now.from), to: toYmd(now.to), from2: toYmd(before.from), to2: toYmd(before.to) },
            `지점: ${branchName(me, branch)} / 조회 ${now.from} ~ ${now.to} / 대비 ${before.from} ~ ${before.to}`,
          );
        }}
        actions={
          <>
            <button type="button" className="btn" disabled={!selected} onClick={() => selected && setDetail(selected)}>상세보기</button>
            {screen === 'bm153' && <PrintButtons doc={printDoc(screen, SCREENS[screen].title, left, right, columns, rows)} />}
          </>
        }
        fields={
          <>
            <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
            {kind.field}
            <Range label="조회기간" value={now} />
            <Range label="대비기간" value={before} />
          </>
        }
      />
      {detail && p && (
        <Popup
          screen={screen} path={`${screen}/goods`} title={`분류별 판매상세현황 - ${detail.catename}`}
          params={{ branch: p.branch, from: p.from, to: p.to, bookKind: String(detail.bookKind), cate1: String(detail.cate1) }}
          condition={`${search!.label} / 분류: ${detail.catename}`} columns={classGoodsColumns} onClose={() => setDetail(null)}
          print="분류별 판매상세현황" left={[`분류명 : ${detail.catename}`, `판매기간 : ${dashed(p.from)} ~ ${dashed(p.to)}`]} right={right}
        />
      )}
    </>
  );
}
export const Bm153 = (p: Props) => <ClassScreen {...p} screen="bm153" />;
export const Bm562 = (p: Props) => <ClassScreen {...p} screen="bm562" />;

// ── uBM154 ──
export function Bm154({ me, active }: Props) {
  const kinds = me.kinds.filter((k) => kindParam(k) !== '0');
  const [branch, setBranch] = useState(defaultBranch(me));
  const [bookKind, setBookKind] = useState(kinds[0]?.kind ?? '1');
  const [cate1, setCate1] = useState<string>();
  const [cate2, setCate2] = useState('0');
  const dates = useDates();
  const { search, report, start } = useSearch('bm154');
  const list = (useReport('bm154/categories', { bookKind }).data?.rows ?? []) as Row[];
  const one = list.filter((r) => r.level === 1);
  const picked = cate1 ?? String(one[0]?.cate1 ?? '');
  const two = list.filter((r) => r.level === 2 && r.cate1 === picked);
  const name = (items: Row[], key: string, value: string) => String(items.find((r) => r[key] === value)?.name ?? '전체');
  const [selected, setSelected] = useState<Row>();
  const [goods, setGoods] = useState<Row | null>(null);
  return (
    <>
    <Layout
      screen="bm154" {...{ active, search, report, selected }} columns={detailColumns} rows={report.data?.rows ?? []}
      onSelect={setSelected} onOpen={setGoods}
      actions={<button type="button" className="btn" disabled={!selected} onClick={() => selected && setGoods(selected)}>상세정보</button>}
      onSearch={() => {
        if (!picked) return;
        setSelected(undefined);
        start(
          { branch, bookKind, cate1: picked, cate2, from: toYmd(dates.from), to: toYmd(dates.to) },
          `지점: ${branchName(me, branch)} / ${name(one, 'cate1', picked)} > ${name(two, 'cate2', cate2)} / ${dates.from} ~ ${dates.to}`,
        );
      }}
      fields={
        <>
          <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
          <Field label="상품 구분">
            <select className="field" value={bookKind} onChange={(e) => { setBookKind(e.target.value); setCate1(undefined); setCate2('0'); }}>
              {kinds.map((k) => <option key={k.kind} value={k.kind}>{k.name}</option>)}
            </select>
          </Field>
          <Field label="대분류">
            <select className="field" value={picked} onChange={(e) => { setCate1(e.target.value); setCate2('0'); }}>
              {one.map((r) => <option key={String(r.cate1)} value={String(r.cate1)}>{r.name}</option>)}
            </select>
          </Field>
          <Field label="중분류">
            <select className="field" value={cate2} onChange={(e) => setCate2(e.target.value)}>
              <option value="0">전체</option>
              {two.map((r) => <option key={String(r.cate2)} value={String(r.cate2)}>{r.name}</option>)}
            </select>
          </Field>
          <Period from={dates.from} to={dates.to} onFrom={dates.setFrom} onTo={dates.setTo} />
        </>
      }
    />
    {goods && <GoodsDetail screen="bm154" goodscode={String(goods.goodscode)} onClose={() => setGoods(null)} />}
    </>
  );
}

// ── uBM155: 위는 도서 목록, 아래는 고른 도서의 수량 흐름과 일자별 판매 ──
export function Bm155({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [goods, setGoods] = useState('');
  const dates = useDates();
  const { search, report, start } = useSearch('bm155');
  const rows = report.data?.rows ?? [];
  const [picked, setPicked] = useState<Row>();
  const selected = picked && rows.includes(picked) ? picked : rows[0];
  const p = search?.params;
  const detailParams = p && selected ? { branch: p.branch, from: p.from, to: p.to, goodscode: String(selected.goodscode) } : null;
  const flow = useReport('bm155/summary', detailParams, search?.run);
  const days = useReport('bm155/detail', detailParams, search?.run);
  const flowRows = flow.data?.rows ?? [];
  const dayRows = days.data?.rows ?? [];
  const title = SCREENS.bm155.title;
  const goodsTitle = selected ? `${selected.goodsname} (${selected.pubname ?? ''})` : '';
  const condition = `${search?.label ?? ''} / ${goodsTitle} / ${goodsFlowColumns.map((c) => `${c.header} ${flowRows[0]?.[c.field] ?? 0}`).join(', ')}`;
  return (
    <Layout
      screen="bm155" {...{ active, search, report, rows, selected }} columns={goodsSalesMain} onSelect={setPicked}
      onSearch={() => start(
        { branch, goods, from: toYmd(dates.from), to: toYmd(dates.to) },
        `지점: ${branchName(me, branch)} / 도서: ${goods || '전체'} / ${dates.from} ~ ${dates.to}`,
      )}
      actions={p && selected && (
        <>
          <PrintButtons doc={printDoc('bm155', title, [`도서명 : ${goodsTitle}`, `판매일자 : ${dashed(p.from)} ~ ${dashed(p.to)}`], [`지점명 : ${branchName(me, p.branch)}`], goodsDayColumns, dayRows)} />
          <ExcelButton screen="bm155" rows={dayRows.length} condition={condition} name={`${title}_상세`} build={(x) => x.gridWorkbook('상세목록', condition, goodsDayColumns, dayRows)} />
        </>
      )}
      below={
        <div className="flex h-1/2 min-h-0 flex-col">
          <GridBox title="상세목록" note={goodsTitle} className="h-24">
            <DataGrid columns={goodsFlowColumns} rows={flowRows} loading={flow.isFetching} noTotals noSort />
          </GridBox>
          <GridBox title="일자별 판매" className="flex-1">
            <DataGrid columns={goodsDayColumns} rows={dayRows} loading={days.isFetching} />
          </GridBox>
        </div>
      }
      fields={
        <>
          <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
          <Field label="도서명(코드)">
            <input className="field" value={goods} maxLength={50} onChange={(e) => setGoods(e.target.value)} />
          </Field>
          <Period from={dates.from} to={dates.to} onFrom={dates.setFrom} onTo={dates.setTo} />
        </>
      }
    />
  );
}

// ── uBM584 → 584_1(중분류) → 584_2(도서) ──
export function Bm584({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [checks, setChecks] = useState<string[]>(['all']);
  const groups = useGroups('bm584');
  const kind = useKind(me);
  const dates = useDates();
  const { search, report, start } = useSearch('bm584');
  const [selected, setSelected] = useState<Row>();
  const [sub, setSub] = useState<Row | null>(null);
  const [books, setBooks] = useState<Row | null>(null);
  const [goods, setGoods] = useState<Row | null>(null);
  const showGroup = branch === ALL_BRANCHES;
  const columns = useMemo(() => categorySalesColumns('대분류명'), []);
  const subColumns = useMemo(() => categorySalesColumns('중분류명'), []);
  const p = search?.params;
  const sales = checks.length ? checks : ['all'];
  return (
    <>
      <Layout
        screen="bm584" {...{ active, search, report, columns, selected }} rows={report.data?.rows ?? []} onSelect={setSelected} onOpen={setSub}
        onSearch={() => {
          setSelected(undefined);
          start(
            { branch, sales: sales.join(','), kind: kind.value, from: toYmd(dates.from), to: toYmd(dates.to), ...(showGroup ? groups.params : {}) },
            `지점: ${branchName(me, branch)} / ${sales.map((v) => CHECKS.find(([k]) => k === v)![1]).join(', ')} / ${dates.from} ~ ${dates.to}`,
          );
        }}
        actions={<button type="button" className="btn" disabled={!selected} onClick={() => selected && setSub(selected)}>상세현황</button>}
        fields={
          <>
            <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
            {showGroup && groups.field}
            <Period from={dates.from} to={dates.to} onFrom={dates.setFrom} onTo={dates.setTo} />
            {kind.field}
            <SalesChecks value={checks} onChange={setChecks} />
          </>
        }
      />
      {sub && p && (
        <Popup
          screen="bm584" path="bm584/sub" title={`중분류현황 - ${sub.catename}`}
          params={{ ...p, bookKind: String(sub.bookKind), cate1: String(sub.cate1) }}
          condition={`${search!.label} / 대분류: ${sub.catename}`} columns={subColumns} onClose={() => setSub(null)} onOpen={setBooks}
          actions={(row) => <button type="button" className="btn" disabled={!row} onClick={() => row && setBooks(row)}>상세현황</button>}
        >
          {books && (
            <Popup
              screen="bm584" path="bm584/goods" title={`중분류별 상세현황 - ${books.catename}`}
              params={{ branch: p.branch, from: p.from, to: p.to, bookKind: String(books.bookKind), cate1: String(books.cate1), cate2: String(books.cate2 || '0') }}
              condition={`${search!.label} / ${sub.catename} > ${books.catename}`} columns={detailColumns} onClose={() => setBooks(null)}
              onOpen={setGoods} actions={(row) => <button type="button" className="btn" disabled={!row} onClick={() => row && setGoods(row)}>상세정보</button>}
            >
              {goods && <GoodsDetail screen="bm584" goodscode={String(goods.goodscode)} onClose={() => setGoods(null)} />}
            </Popup>
          )}
        </Popup>
      )}
    </>
  );
}

// ── uBM585 ──
const SOURCES = ['전체', '일반', '특판'];
export function Bm585({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [kind2, setKind2] = useState('0');
  const now = useDates();
  const before = useDates();
  const { search, report, start } = useSearch('bm585');
  const rows = report.data?.rows ?? [];
  return (
    <Layout
      screen="bm585" {...{ active, search, report, rows }} columns={locationColumns}
      onSearch={() => start(
        { branch, kind2, from: toYmd(now.from), to: toYmd(now.to), from2: toYmd(before.from), to2: toYmd(before.to) },
        `지점: ${branchName(me, branch)} / ${SOURCES[Number(kind2)]} / 조회 ${now.from} ~ ${now.to} / 비교 ${before.from} ~ ${before.to}`,
      )}
      fields={
        <>
          <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
          <Field label="매출 구분">
            <select className="field" value={kind2} onChange={(e) => setKind2(e.target.value)}>
              {SOURCES.map((o, i) => <option key={o} value={String(i)}>{o}</option>)}
            </select>
          </Field>
          <Range label="조회기간" value={now} />
          <Range label="비교기간" value={before} />
        </>
      }
    />
  );
}
