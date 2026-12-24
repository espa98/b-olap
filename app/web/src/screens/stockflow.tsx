// 재고추이 (2단계 8번 묶음: uBM971~974)
import { useCallback, useMemo, useState } from 'react';
import { FLOW_COLUMNS, flowPairs, flowTotal, SCREENS, type Me, type Row } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';
import { GoodsDetail } from '../components/GoodsDetail.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { bizParams, BranchSelect, ConditionBar, dashed, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { useKind, useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }
type Screen = keyof typeof FLOW_COLUMNS;

/** 조회 결과를 수량·금액 두 줄씩으로 바꾼다 */
function toPairs(screen: Screen, rows: Row[]): Row[] {
  if (!rows.length) return [];
  if (screen === 'bm971') return flowPairs(rows, (r) => String(r.goodsname));
  if (screen === 'bm972') return flowPairs(rows, (r) => String(r.bizname), flowTotal(rows));
  // 첫 줄은 전재고, 합계 줄의 전재고·현재고는 처음과 마지막 값
  const [first, ...rest] = rows;
  const last = rows.at(-1)!;
  const name = (r: Row) => {
    const k = String(r.k);
    if (k === '0') return screen === 'bm973' ? '전일재고' : '전월재고';
    return k.length === 6 ? `${k.slice(0, 4)}-${k.slice(4)}` : dashed(k);
  };
  return flowPairs(rows, name, flowTotal(rest, {
    prior_ea: first.stock_ea, prior_money: first.stock_money, stock_ea: last.stock_ea, stock_money: last.stock_money,
  }));
}

function Flow({ me, active, screen }: Props & { screen: Screen }) {
  const byGoods = screen === 'bm971';
  const byYear = screen === 'bm974';
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [year, setYear] = useState(() => todayIso().slice(0, 4));
  const [goods, setGoods] = useState('');
  const [biz, setBiz] = useState<CodeValue>({ name: '' });
  const kind = useKind(me, 1);
  const [search, start] = useSearch();
  const report = useReport(screen, search?.params ?? null, search?.run);
  const data = report.data;
  const rows = useMemo(() => toPairs(screen, data?.rows ?? []), [screen, data]);
  const [detail, setDetail] = useState<string>();
  const close = useCallback(() => setDetail(undefined), []);
  const title = SCREENS[screen].title;
  const columns = FLOW_COLUMNS[screen];
  const branchName = me.branches.find((b) => b.code === branch)?.name ?? branch;
  const all = Number(data?.rows[0]?.all_rows ?? 0);
  const note = byGoods && data && all > data.rows.length
    ? `${all.toLocaleString('ko-KR')}종 중 ${data.rows.length.toLocaleString('ko-KR')}종까지만 보입니다` : undefined;

  const onSearch = () => {
    const range = byYear ? { from: `${year}0101`, to: `${year}1231` } : { from: toYmd(from), to: toYmd(to) };
    const when = byYear ? `조회년도: ${year}년` : `조회일자: ${from} ~ ${to}`;
    start({
      params: { branch, kind: kind.value, ...range, ...(byGoods ? { goods } : bizParams(biz)) },
      label: `지점: ${branchName} / ${when} / ${byGoods ? `상품명: ${goods || '전체'}` : `매입처: ${biz.name || '전체'}`} / 상품 구분: ${kind.name}`,
      branchName,
    });
  };

  const doc: PrintDoc | null = search && rows.length
    ? { screen, title, condition: search.label, summary: 'none', left: [search.label], right: [search.branchName], columns, rows }
    : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        {kind.select}
        {byGoods ? (
          <Field label="상품명">
            <input className="field" value={goods} maxLength={50} onChange={(e) => setGoods(e.target.value)} />
          </Field>
        ) : <CodeField target="biz" value={biz} onChange={setBiz} />}
        {byYear ? (
          <Field label="조회년도">
            <input className="field w-24" type="number" required min={2018} max={2099} value={year} onChange={(e) => setYear(e.target.value)} />
          </Field>
        ) : <Period label="조회일자" from={from} to={to} onFrom={setFrom} onTo={setTo} />}
      </ConditionBar>
      <GridBox title="검색목록" note={note} className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} noTotals noSort
          onOpen={byGoods ? (r) => r.goodscode && setDetail(String(r.goodscode)) : undefined} />
      </GridBox>
      <StatusLine result={data} error={report.error} count={data?.rows.length ?? 0}>
        <PrintButtons doc={doc} />
        <ExcelButton screen={screen} rows={rows.length} condition={search?.label ?? ''} name={title}
          build={(x) => x.gridWorkbook(title, search!.label, columns.filter((col) => col.type !== 'rowno'), rows)} />
      </StatusLine>
      {detail && <GoodsDetail screen="bm971" goodscode={detail} onClose={close} />}
    </>
  );
}

export const Bm971 = (props: Props) => <Flow {...props} screen="bm971" />;
export const Bm972 = (props: Props) => <Flow {...props} screen="bm972" />;
export const Bm973 = (props: Props) => <Flow {...props} screen="bm973" />;
export const Bm974 = (props: Props) => <Flow {...props} screen="bm974" />;
