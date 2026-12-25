// 주문 (uBM166 주문예정, 167 전송실패, 168 주문현황). 4단계 4번 묶음. 원본의 수정·삭제·확정은 만들지 않는다
import { useState } from 'react';
import { ORDER_COLUMNS, SCREENS, type Column, type Me, type Row, type ScreenId } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { Excel } from './pay.tsx';
import { usePicked, useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }

const branchName = (me: Me, code: string) => me.branches.find((b) => b.code === code)?.name ?? code;
const yesterdayIso = () => {
  const d = new Date(`${todayIso()}T00:00:00Z`);
  d.setUTCDate(d.getUTCDate() - 1);
  return d.toISOString().slice(0, 10);
};
const printDoc = (screen: ScreenId, label: string, columns: Column[], rows: Row[]): PrintDoc | null =>
  (rows.length ? { screen, title: SCREENS[screen].title, condition: label, summary: 'none', left: [label], right: [], columns, rows } : null);

export function Bm166({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [search, start] = useSearch();
  const report = useReport('bm166', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  // 조회한 지점의 이름(고르는 중인 값이 아니라)
  const label = search?.label ?? '';
  return (
    <>
      <ConditionBar active={active} onSearch={() => start({ params: { branch }, label: `지점: ${branchName(me, branch)}`, branchName: branchName(me, branch) })}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={ORDER_COLUMNS.bm166} rows={rows} loading={report.isFetching} noTotals />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <PrintButtons doc={printDoc('bm166', label, ORDER_COLUMNS.bm166, rows)} />
        <Excel screen="bm166" label={label} columns={ORDER_COLUMNS.bm166Excel} rows={rows} />
      </StatusLine>
    </>
  );
}

export function Bm167({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [search, start] = useSearch();
  const report = useReport('bm167', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const lines = useReport('bm167/lines', search && row ? { ...search.params, bizCode: String(row.bizcode) } : null, search?.run);
  return (
    <>
      <ConditionBar active={active} onSearch={() => start({ params: { branch }, label: '', branchName: '' })}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        <span className="text-gray-600">확정하지 않은 주문을 매입처별로 조회합니다.</span>
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-1/3">
          <DataGrid columns={ORDER_COLUMNS.bm167} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} noTotals />
        </GridBox>
        <GridBox title="주문목록" note={row && String(row.bizname)} className="w-2/3">
          <DataGrid columns={ORDER_COLUMNS.lines} rows={row ? (lines.data?.rows ?? []) : []} loading={lines.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={report.data} error={report.error ?? lines.error} count={rows.length} />
    </>
  );
}

const FIND_BY = { pub: '출판사명', biz: '매입처명', name: '도서명', code: '바코드' };
const BOOK_KINDS = ['도서', '음반', '문구', '잡화'];

export function Bm168({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [by, setBy] = useState<keyof typeof FIND_BY>('pub');
  const [text, setText] = useState('');
  const [usePeriod, setUsePeriod] = useState(true);
  const [from, setFrom] = useState(yesterdayIso);
  const [to, setTo] = useState(todayIso);
  const [useCate, setUseCate] = useState(false);
  const [bookKind, setBookKind] = useState('1');
  const [cate1, setCate1] = useState('');
  const [cate2, setCate2] = useState('0');
  const list = (useReport('bm168/categories', useCate ? { bookKind } : null).data?.rows ?? []) as Row[];
  const top = list.filter((r) => r.level === 1);
  const one = top.find((r) => r.cate1 === cate1) ?? top[0];
  const subs = list.filter((r) => r.level === 2 && r.cate1 === one?.cate1);
  const two = subs.find((r) => r.cate2 === cate2);
  const [message, setMessage] = useState('');
  const [search, start] = useSearch();
  const report = useReport('bm168', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const onSearch = () => {
    if (useCate && !one) return setMessage('내용분류를 고를 수 없어 조회할 수 없습니다');
    setMessage('');
    start({
      params: {
        branch, by, text: text.trim(),
        ...(usePeriod ? { from: toYmd(from), to: toYmd(to) } : {}),
        ...(useCate ? { bookKind, cate1: String(one!.cate1), cate2: two ? String(two.cate2) : '0' } : {}),
      },
      label: [
        `주문지점: ${branchName(me, branch)}`, usePeriod && `주문기간: ${from} ~ ${to}`, text.trim() && `${FIND_BY[by]}: ${text.trim()}`,
        useCate && `내용분류: ${one!.name} > ${two?.name ?? '전체'}`,
      ].filter(Boolean).join(' / '),
      branchName: branchName(me, branch),
    });
  };
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        <select className="field" aria-label="검색 기준" value={by} onChange={(e) => setBy(e.target.value as keyof typeof FIND_BY)}>
          {Object.entries(FIND_BY).map(([value, name]) => <option key={value} value={value}>{name}</option>)}
        </select>
        <input className="field w-40" aria-label="검색어" maxLength={50} value={text} onChange={(e) => setText(e.target.value)} />
        <label className="flex items-center gap-1">
          <input type="checkbox" checked={usePeriod} onChange={(e) => setUsePeriod(e.target.checked)} />기간
        </label>
        {usePeriod && <Period label="주문일자" from={from} to={to} onFrom={setFrom} onTo={setTo} />}
        <label className="flex items-center gap-1">
          <input type="checkbox" checked={useCate} onChange={(e) => setUseCate(e.target.checked)} />내용분류
        </label>
        {useCate && (
          <Field label="분류">
            <select className="field" value={bookKind} onChange={(e) => { setBookKind(e.target.value); setCate1(''); setCate2('0'); }}>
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
        )}
        {message && <span role="alert" className="text-red-700">{message}</span>}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={ORDER_COLUMNS.bm168} rows={rows} loading={report.isFetching} noTotals />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <PrintButtons doc={search ? printDoc('bm168', search.label, ORDER_COLUMNS.bm168, rows) : null} />
        <Excel screen="bm168" label={search?.label ?? ''} columns={ORDER_COLUMNS.bm168} rows={rows} />
      </StatusLine>
    </>
  );
}
