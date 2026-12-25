// 베스트셀러 (uBM531 전체, 532 분류별, 533 독자대상별). 4단계 2번 묶음. 원본의 단품주문(오른쪽 메뉴)은 만들지 않는다
import { useState, type ReactNode } from 'react';
import { BEST_COLUMNS, SCREENS, type Me, type Row } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { Excel } from './pay.tsx';
import { useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }

/** 원본 상품 구분 콤보(순번 + 1이 코드) */
const BOOK_KINDS = ['서적', '음반', '문구', '잡화', '기타'];

/** `extra`는 화면마다 다른 조건. 값이 아직 없으면 null */
function Best({ me, active, screen, children, extra }: Props & {
  screen: 'bm531' | 'bm532' | 'bm533'; children?: ReactNode; extra: { params: Record<string, string>; label: string } | null;
}) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [rank, setRank] = useState('20');
  const [message, setMessage] = useState('');
  const [search, start] = useSearch();
  const report = useReport(screen, search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const columns = BEST_COLUMNS[screen];
  const branchName = me.branches.find((b) => b.code === branch)?.name ?? branch;
  const onSearch = () => {
    if (!extra) return setMessage('분류를 고를 수 없어 조회할 수 없습니다');
    setMessage('');
    start({
      params: { branch, from: toYmd(from), to: toYmd(to), rank, ...extra.params }, branchName,
      label: `지점명: ${branchName} / 조회기간: ${from} ~ ${to} / ${extra.label}순위: ${rank}위`,
    });
  };
  const doc: PrintDoc | null = search && rows.length
    ? { screen, title: SCREENS[screen].title, condition: search.label, summary: 'none', left: [search.label], right: [], columns, rows }
    : null;
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} allowAll />
        <Period label="조회기간" from={from} to={to} onFrom={setFrom} onTo={setTo} />
        {children}
        <Field label="순위">
          <input className="field w-20" type="number" required min={1} max={999} value={rank} onChange={(e) => setRank(e.target.value)} />
        </Field>
        {message && <span role="alert" className="text-red-700">{message}</span>}
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} noTotals />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <PrintButtons doc={doc} />
        <Excel screen={screen} label={search?.label ?? ''} columns={columns} rows={rows} />
      </StatusLine>
    </>
  );
}

export const Bm531 = (props: Props) => <Best {...props} screen="bm531" extra={{ params: {}, label: '' }} />;

export function Bm532(props: Props) {
  const [bookKind, setBookKind] = useState('1');
  const [cate1, setCate1] = useState('');
  const [cate2, setCate2] = useState('0');
  const list = (useReport('bm532/categories', { bookKind }).data?.rows ?? []) as Row[];
  const top = list.filter((r) => r.level === 1);
  // 원본처럼 대분류는 첫 항목, 중분류는 전체가 기본
  const one = top.find((r) => r.cate1 === cate1) ?? top[0];
  const subs = list.filter((r) => r.level === 2 && r.cate1 === one?.cate1);
  const two = subs.find((r) => r.cate2 === cate2);
  const extra = one
    ? {
      params: { bookKind, cate1: String(one.cate1), cate2: two ? String(two.cate2) : '0' },
      label: `분류: ${BOOK_KINDS[Number(bookKind) - 1]} > ${one.name} > ${two?.name ?? '전체'} / `,
    }
    : null;
  return (
    <Best {...props} screen="bm532" extra={extra}>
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
    </Best>
  );
}

export function Bm533(props: Props) {
  const [object, setObject] = useState('');
  const list = (useReport('bm533/objects', {}).data?.rows ?? []) as Row[];
  const picked = list.find((r) => r.code === object) ?? list[0];
  return (
    <Best {...props} screen="bm533" extra={picked ? { params: { object: String(picked.code) }, label: `독자대상: ${picked.name} / ` } : null}>
      <Field label="독자대상">
        <select className="field" value={String(picked?.code ?? '')} onChange={(e) => setObject(e.target.value)}>
          {list.map((r) => <option key={String(r.code)} value={String(r.code)}>{r.name}</option>)}
        </select>
      </Field>
    </Best>
  );
}
