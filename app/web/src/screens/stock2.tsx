// 재고 시제·조사·조정·로스 (2단계 7번 묶음: uBM954, 955, 956, 923, 931, 977, 978)
import { useMemo, useState } from 'react';
import { SCREENS, stockPivot, SURVEY_COLUMNS, type Column, type Me, type Row, type ScreenId } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { BranchSelect, ConditionBar, dashed, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { usePicked, useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }

const useBranch = (me: Me) => {
  const [branch, setBranch] = useState(defaultBranch(me));
  return { branch, setBranch, name: me.branches.find((b) => b.code === branch)?.name ?? branch };
};

/** 고른 줄의 상세. 줄이 없으면 조회하지 않고 빈 표 */
function useDetail(path: string, params: Record<string, string> | null, run: number | undefined) {
  const report = useReport(path, params, run);
  return { ...report, rows: params ? (report.data?.rows ?? []) : [] };
}

function Excel({ screen, label, columns, rows }: { screen: ScreenId; label: string; columns: Column[]; rows: Row[] }) {
  const title = SCREENS[screen].title;
  return <ExcelButton screen={screen} rows={rows.length} condition={label} name={title} build={(x) => x.gridWorkbook(title, label, columns, rows)} />;
}

const printDoc = (screen: ScreenId, label: string, branchName: string, columns: Column[], rows: Row[]): PrintDoc | null =>
  (rows.length ? { screen, title: SCREENS[screen].title, condition: label, summary: 'grand', left: [label], right: [branchName], columns, rows } : null);

/** uBM954, 955: 지점이 열인 시제현황 */
function ByBranch({ me, active, screen, word }: Props & { screen: 'bm954' | 'bm955'; word: string }) {
  const [name, setName] = useState('');
  const [search, start] = useSearch();
  const report = useReport(screen, search?.params ?? null, search?.run);
  const data = report.data;
  const { columns, rows } = useMemo(() => stockPivot(data?.rows ?? [], word), [data, word]);
  const onSearch = () => start({ params: { name }, label: `${word}: ${name || '전체'} / 상품 구분: 도서`, branchName: me.name });

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <Field label={`${word}명`}>
          <input className="field" value={name} maxLength={50} onChange={(e) => setName(e.target.value)} />
        </Field>
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <PrintButtons doc={search ? printDoc(screen, search.label, '', columns, rows) : null} />
        <Excel screen={screen} label={search?.label ?? ''} columns={columns} rows={rows} />
      </StatusLine>
    </>
  );
}
export const Bm954 = (props: Props) => <ByBranch {...props} screen="bm954" word="매입처" />;
export const Bm955 = (props: Props) => <ByBranch {...props} screen="bm955" word="출판사" />;

export function Bm956({ me, active }: Props) {
  const at = useBranch(me);
  const [biz, setBiz] = useState<CodeValue>({ name: '' });
  const [message, setMessage] = useState('');
  const [search, start] = useSearch();
  const pubs = useReport('bm956', search?.params ?? null, search?.run);
  const pubRows = pubs.data?.rows ?? [];
  const [pub, pickPub] = usePicked(pubRows);
  const books = useDetail('bm956/books', search && pub ? { branch: search.params.branch, pubCode: String(pub.pubcode) } : null, search?.run);
  const [book, pickBook] = usePicked(books.rows);
  const stock = useDetail('bm956/stock', search && book ? { branch: search.params.branch, goodscode: String(book.goodscode) } : null, search?.run);

  // 원본처럼 주매입처는 검색 창에서 골라야 한다
  const onSearch = () => {
    setMessage(biz.code ? '' : '주매입처를 검색 창에서 골라 주세요');
    if (biz.code) start({ params: { branch: at.branch, bizCode: biz.code }, label: `지점: ${at.name} / 주매입처: ${biz.name}`, branchName: at.name });
  };

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={at.branch} onChange={at.setBranch} />
        <CodeField target="biz" value={biz} onChange={setBiz} />
        {message && <span role="alert" className="text-red-700">{message}</span>}
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="출판사목록" className="w-1/4">
          <DataGrid columns={SURVEY_COLUMNS.bm956Pubs} rows={pubRows} loading={pubs.isFetching} selected={pub} onSelect={pickPub} />
        </GridBox>
        <div className="flex w-3/4 min-w-0 flex-col">
          <GridBox title="도서목록" note={pub && `출판사명 : ${pub.pubname}`} className="flex-1">
            <DataGrid columns={SURVEY_COLUMNS.bm956Books} rows={books.rows} loading={books.isFetching} selected={book} onSelect={pickBook} />
          </GridBox>
          <GridBox title="상세목록" note={book && `도서명 : ${book.goodsname}`} className="h-2/5">
            <DataGrid columns={SURVEY_COLUMNS.bm956Stock} rows={stock.rows} loading={stock.isFetching} />
          </GridBox>
        </div>
      </div>
      <StatusLine result={pubs.data} error={pubs.error ?? books.error ?? stock.error} count={pubRows.length}>
        <Excel screen="bm956" label={`${search?.label ?? ''}${pub ? ` / 출판사: ${pub.pubname}` : ''}`} columns={SURVEY_COLUMNS.bm956Books} rows={books.rows} />
      </StatusLine>
    </>
  );
}

export function Bm923({ me, active }: Props) {
  const at = useBranch(me);
  const [checkDiv, setCheckDiv] = useState('2'); // 원본 기본값: 출판사별조사
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [search, start] = useSearch();
  const main = useReport('bm923', search?.params ?? null, search?.run);
  const rows = main.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const lines = useDetail('bm923/lines', search && row ? {
    branch: search.params.branch, checkDiv: search.params.checkDiv, deciKey: String(row.deci_key), regKey: String(row.reg_key),
    regIndex: String(row.reg_index), pubbizCode: String(row.pubbiz_code),
  } : null, search?.run);
  const divName = checkDiv === '1' ? '매입처별조사' : '출판사별조사';

  const onSearch = () => start({
    params: { branch: at.branch, from: toYmd(from), to: toYmd(to), checkDiv },
    label: `지점: ${at.name} / ${divName} / 조회일자: ${from} ~ ${to}`, branchName: at.name,
  });
  const doc: PrintDoc | null = search && row && lines.rows.length
    ? printDoc('bm923', `${search.label} / ${row.name} / 확정일자: ${row.deci_date}`, search.branchName, SURVEY_COLUMNS.bm923Lines, lines.rows)
    : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <select className="field" aria-label="조사 구분" value={checkDiv} onChange={(e) => setCheckDiv(e.target.value)}>
          <option value="1">매입처별조사</option>
          <option value="2">출판사별조사</option>
        </select>
        <BranchSelect me={me} value={at.branch} onChange={at.setBranch} />
        <Period label="조회일자" from={from} to={to} onFrom={setFrom} onTo={setTo} />
      </ConditionBar>
      <GridBox title="검색목록" className="h-2/5">
        <DataGrid columns={SURVEY_COLUMNS.bm923} rows={rows} loading={main.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <GridBox title="상세목록" note={row && `${row.name} · 확정일자 ${row.deci_date}`} className="flex-1">
        <DataGrid columns={SURVEY_COLUMNS.bm923Lines} rows={lines.rows} loading={lines.isFetching} />
      </GridBox>
      <StatusLine result={main.data} error={main.error ?? lines.error} count={rows.length}>
        <PrintButtons doc={doc} />
        <Excel screen="bm923" label={search?.label ?? ''} columns={SURVEY_COLUMNS.bm923} rows={rows} />
      </StatusLine>
    </>
  );
}

export function Bm931({ me, active }: Props) {
  const at = useBranch(me);
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [search, start] = useSearch();
  const report = useReport('bm931', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const onSearch = () => start({
    params: { branch: at.branch, from: toYmd(from), to: toYmd(to) },
    label: `지점: ${at.name} / 조회일자: ${from} ~ ${to}`, branchName: at.name,
  });
  const doc: PrintDoc | null = search && rows.length ? {
    ...printDoc('bm931', search.label, search.branchName, SURVEY_COLUMNS.bm931, rows)!,
    left: [`조회일자 : ${dashed(search.params.from)} ~ ${dashed(search.params.to)}`],
  } : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={at.branch} onChange={at.setBranch} />
        <Period label="조회일자" from={from} to={to} onFrom={setFrom} onTo={setTo} />
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={SURVEY_COLUMNS.bm931} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <PrintButtons doc={doc} />
        <Excel screen="bm931" label={search?.label ?? ''} columns={SURVEY_COLUMNS.bm931} rows={rows} />
      </StatusLine>
    </>
  );
}

export function Bm977({ me, active }: Props) {
  const at = useBranch(me);
  const [goodsName, setGoodsName] = useState('');
  const [search, start] = useSearch();
  const report = useReport('bm977', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const onSearch = () => start({
    params: { branch: at.branch, goodsName }, label: `지점: ${at.name} / 도서명: ${goodsName || '전체'}`, branchName: at.name,
  });

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={at.branch} onChange={at.setBranch} />
        <Field label="도서명">
          <input className="field" value={goodsName} maxLength={50} onChange={(e) => setGoodsName(e.target.value)} />
        </Field>
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={SURVEY_COLUMNS.bm977} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <PrintButtons doc={search ? printDoc('bm977', search.label, search.branchName, SURVEY_COLUMNS.bm977, rows) : null} />
        <Excel screen="bm977" label={search?.label ?? ''} columns={SURVEY_COLUMNS.bm977} rows={rows} />
      </StatusLine>
    </>
  );
}

/** 원본에는 엑셀·인쇄가 없다 */
export function Bm978({ me, active }: Props) {
  const at = useBranch(me);
  const [search, start] = useSearch();
  const main = useReport('bm978', search?.params ?? null, search?.run);
  const rows = main.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const books = useDetail('bm978/books', search && row ? { branch: search.params.branch, bizCode: String(row.bizcode) } : null, search?.run);
  const onSearch = () => start({ params: { branch: at.branch }, label: `지점: ${at.name}`, branchName: at.name });

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={at.branch} onChange={at.setBranch} />
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-1/3">
          <DataGrid columns={SURVEY_COLUMNS.bm978} rows={rows} loading={main.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <GridBox title="전표목록" note={row && `매입처명 : ${row.bizname}`} className="w-2/3">
          <DataGrid columns={SURVEY_COLUMNS.bm978Books} rows={books.rows} loading={books.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={main.data} error={main.error ?? books.error} count={rows.length} />
    </>
  );
}
