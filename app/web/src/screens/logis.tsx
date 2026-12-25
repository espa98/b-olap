// 물류관리(I) (uBM981~983). 4단계 5번 묶음. 원본의 수정·삭제는 만들지 않는다
import { useMemo, useState } from 'react';
import { ORDER_COLUMNS, planByBranchColumns, SCREENS, type Column, type Me, type Row, type ScreenId } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { Excel } from './pay.tsx';
import { useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }

const branchName = (me: Me, code: string) => me.branches.find((b) => b.code === code)?.name ?? code;
const daysAgo = (days: number) => {
  const d = new Date(`${todayIso()}T00:00:00Z`);
  d.setUTCDate(d.getUTCDate() - days);
  return d.toISOString().slice(0, 10);
};
const printDoc = (screen: ScreenId, label: string, columns: Column[], rows: Row[]): PrintDoc | null =>
  (rows.length ? { screen, title: SCREENS[screen].title, condition: label, summary: 'none', left: [label], right: [], columns, rows } : null);

const FIND_BY = { biz: '매입처명', pub: '출판사명', name: '도서명' };

export function Bm981({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [by, setBy] = useState<keyof typeof FIND_BY>('biz');
  const [text, setText] = useState('');
  const [search, start] = useSearch();
  const report = useReport('bm981', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const columns = ORDER_COLUMNS.bm166;
  const onSearch = () => start({
    params: { branch, by, text: text.trim() }, branchName: branchName(me, branch),
    label: [`주문지점: ${branchName(me, branch)}`, text.trim() && `${FIND_BY[by]}: ${text.trim()}`].filter(Boolean).join(' / '),
  });
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        <select className="field" aria-label="검색 기준" value={by} onChange={(e) => setBy(e.target.value as keyof typeof FIND_BY)}>
          {Object.entries(FIND_BY).map(([value, name]) => <option key={value} value={value}>{name}</option>)}
        </select>
        <input className="field w-48" aria-label="검색어" maxLength={50} value={text} onChange={(e) => setText(e.target.value)} />
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} noTotals />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <PrintButtons doc={search ? printDoc('bm981', search.label, columns, rows) : null} />
        <Excel screen="bm981" label={search?.label ?? ''} columns={columns} rows={rows} />
      </StatusLine>
    </>
  );
}

export function Bm982({ me, active }: Props) {
  const [from, setFrom] = useState(() => daysAgo(7));
  const [to, setTo] = useState(todayIso);
  const [search, start] = useSearch();
  const report = useReport('bm982', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const columns = useMemo(() => planByBranchColumns(me.operatingBranches), [me.operatingBranches]);
  return (
    <>
      <ConditionBar active={active} onSearch={() => start({ params: { from: toYmd(from), to: toYmd(to) }, label: `주문일자: ${from} ~ ${to}`, branchName: '' })}>
        <Period label="주문일자" from={from} to={to} onFrom={setFrom} onTo={setTo} />
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <Excel screen="bm982" label={search?.label ?? ''} columns={columns} rows={rows} />
      </StatusLine>
    </>
  );
}

const BOOK_KINDS = ['도서', '음반', '문구', '잡화'];

export function Bm983({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [bookKind, setBookKind] = useState('1');
  const [cate1, setCate1] = useState('');
  const [cate2, setCate2] = useState('0');
  const list = (useReport('bm983/categories', { bookKind }).data?.rows ?? []) as Row[];
  const top = list.filter((r) => r.level === 1);
  const one = top.find((r) => r.cate1 === cate1) ?? top[0];
  const subs = list.filter((r) => r.level === 2 && r.cate1 === one?.cate1);
  const two = subs.find((r) => r.cate2 === cate2);
  const [message, setMessage] = useState('');
  const [search, start] = useSearch();
  const report = useReport('bm983', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const columns = ORDER_COLUMNS.bm168;
  const onSearch = () => {
    if (!one) return setMessage('내용분류를 고를 수 없어 조회할 수 없습니다');
    setMessage('');
    start({
      params: { branch, from: toYmd(from), to: toYmd(to), bookKind, cate1: String(one.cate1), cate2: two ? String(two.cate2) : '0' },
      label: `주문지점: ${branchName(me, branch)} / 주문일자: ${from} ~ ${to} / 분류: ${one.name} > ${two?.name ?? '전체'}`,
      branchName: branchName(me, branch),
    });
  };
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        <Period label="주문기간" from={from} to={to} onFrom={setFrom} onTo={setTo} />
        <Field label="내용분류">
          <select className="field" aria-label="상품 구분" value={bookKind} onChange={(e) => { setBookKind(e.target.value); setCate1(''); setCate2('0'); }}>
            {BOOK_KINDS.map((name, i) => <option key={name} value={i + 1}>{name}</option>)}
          </select>
          <select className="field" aria-label="대분류" value={String(one?.cate1 ?? '')} onChange={(e) => { setCate1(e.target.value); setCate2('0'); }}>
            {top.map((r) => <option key={String(r.cate1)} value={String(r.cate1)}>{r.name}</option>)}
          </select>
          <select className="field" aria-label="중분류" value={String(two?.cate2 ?? '0')} onChange={(e) => setCate2(e.target.value)}>
            <option value="0">전체</option>
            {subs.map((r) => <option key={String(r.cate2)} value={String(r.cate2)}>{r.name}</option>)}
          </select>
        </Field>
        {message && <span role="alert" className="text-red-700">{message}</span>}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} noTotals />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <PrintButtons doc={search ? printDoc('bm983', search.label, columns, rows) : null} />
        <Excel screen="bm983" label={search?.label ?? ''} columns={columns} rows={rows} />
      </StatusLine>
    </>
  );
}
