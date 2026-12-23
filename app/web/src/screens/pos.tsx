// 1단계 2번 묶음: 전표·정산 화면. 조건(지점, 일자, 포스)과 그리드 하나인 화면은 SimpleScreen 하나로 만든다
import { useCallback, useState } from 'react';
import { ALL_BRANCHES, POS_COLUMNS, SCREENS, type Column, type Me, type Row, type ScreenId } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { BranchSelect, ConditionBar, dashed, defaultBranch, Field, GridBox, Modal, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { receiptInfo } from '../../../shared/receipt.ts';

type Props = { me: Me; active: boolean };
type Search = { params: Record<string, string>; label: string; run: number };

interface Options {
  screen: ScreenId;
  columns: Column[];
  /** true면 판매일자 하루, 아니면 기간 */
  day?: boolean;
  allowAll?: boolean;
  /** 'optional'은 전체를 고를 수 있고, 'required'는 하나를 골라야 한다 */
  pos?: 'optional' | 'required';
  noTotals?: boolean;
  noExcel?: boolean;
  /** 원본에서 인쇄되는 화면. 열은 화면과 같다 */
  print?: { title: string; summary: PrintDoc['summary']; columns?: Column[] };
  /** 행을 열면 보이는 팝업(uBM553 → 시간대별 판매현황) */
  popup?: (row: Row, search: Search, close: () => void) => React.ReactNode;
}

function useConditions(me: Me, options: Pick<Options, 'screen' | 'day' | 'allowAll' | 'pos'>) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [posNo, setPosNo] = useState('');
  const [search, setSearch] = useState<Search | null>(null);
  const posList = useReport(`${options.screen}/pos`, options.pos ? { branch } : null);
  const positions = posList.data?.rows ?? [];
  const chosen = positions.some((r) => r.pos_no === posNo) ? posNo : options.pos === 'required' ? String(positions[0]?.pos_no ?? '') : '';

  const onSearch = () => {
    if (options.pos === 'required' && !chosen) return;
    const end = options.day ? from : to;
    setSearch((s) => ({
      params: { branch, from: toYmd(from), to: toYmd(end), ...(chosen ? { posNo: chosen } : {}) },
      label: `지점: ${me.branches.find((b) => b.code === branch)?.name} / 판매일자: ${options.day ? from : `${from} ~ ${to}`}${
        chosen ? ` / 포스: ${positions.find((r) => r.pos_no === chosen)?.name}` : ''
      }`,
      run: (s?.run ?? 0) + 1,
    }));
  };

  const fields = (
    <>
      <BranchSelect me={me} value={branch} onChange={setBranch} allowAll={options.allowAll} />
      {options.pos && (
        <Field label="포스">
          <select className="field" value={chosen} onChange={(e) => setPosNo(e.target.value)}>
            {options.pos === 'optional' && <option value="">전체</option>}
            {positions.map((r) => (
              <option key={String(r.pos_no)} value={String(r.pos_no)}>{r.name}</option>
            ))}
          </select>
        </Field>
      )}
      {options.day ? (
        <Field label="판매일자">
          <input className="field" type="date" required value={from} onChange={(e) => setFrom(e.target.value)} />
        </Field>
      ) : (
        <Period from={from} to={to} onFrom={setFrom} onTo={setTo} />
      )}
    </>
  );
  return { search, onSearch, fields };
}

function SimpleScreen({ me, active, ...options }: Props & Options) {
  const title = SCREENS[options.screen].title;
  const { search, onSearch, fields } = useConditions(me, options);
  const [open, setOpen] = useState<Row>();
  const report = useReport(options.screen, search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const close = useCallback(() => setOpen(undefined), []);
  const [picked, setPicked] = useState<Row>();
  const selected = picked && rows.includes(picked) ? picked : rows[0];

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>{fields}</ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={options.columns} rows={rows} loading={report.isFetching} noTotals={options.noTotals} selected={selected} onSelect={setPicked} onOpen={options.popup && setOpen} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        {options.popup && <button type="button" className="btn" disabled={!selected} onClick={() => setOpen(selected)}>상세현황</button>}
        {options.print && (
          <PrintButtons
            doc={search && rows.length ? {
              screen: options.screen,
              title: options.print.title,
              left: [`조회기간 : ${dashed(search.params.from)} ~ ${dashed(search.params.to)}`],
              right: [me.branches.find((b) => b.code === search.params.branch)?.name ?? ''],
              columns: options.print.columns ?? options.columns,
              rows,
              condition: search.label,
              perPage: 24,
              summary: options.print.summary,
            } : null}
          />
        )}
        {!options.noExcel && (
          <ExcelButton screen={options.screen} rows={rows.length} condition={search?.label ?? ''} name={title} build={(x) => x.gridWorkbook(title, search!.label, options.columns, rows)} />
        )}
      </StatusLine>
      {open && search && options.popup?.(open, search, close)}
    </>
  );
}

/** 전표 목록(위)과 고른 전표의 상품(아래). uBM554 화면과 uBM553 팝업이 함께 쓴다 */
function SaleBrowser({ me, screen, params, condition }: { me: Me; screen: 'bm553' | 'bm554'; params: Record<string, string> | null; condition: string }) {
  const [picked, setPicked] = useState<Row>();
  const positions = useReport('bm554/pos', screen === 'bm554' && params ? { branch: params.branch } : null);
  const path = screen === 'bm553' ? 'bm553/sales' : 'bm554';
  const sales = useReport(path, params);
  const rows = sales.data?.rows ?? [];
  const row = picked && rows.includes(picked) ? picked : rows[0];
  const items = useReport(`${screen}/items`, params && row ? { ...params, salecode: String(row.salecode) } : null);
  const itemRows = row ? (items.data?.rows ?? []) : [];
  const pos = positions.data?.rows.find((r) => r.pos_no === params?.posNo);
  const receipt: PrintDoc | null = params && row && itemRows.length
    ? {
        screen,
        title: '개별 정산현황',
        left: [],
        right: [],
        info: receiptInfo(row, {
          branch: me.branches.find((b) => b.code === params.branch)?.name ?? params.branch,
          date: dashed(params.from),
          pos: String(pos?.name ?? params.posNo),
          uniNo: pos?.uni_no,
        }),
        columns: POS_COLUMNS.bm554Items,
        rows: itemRows,
        condition: `${condition} / 전표: ${row.salecode}`,
        perPage: 18,
        summary: 'grand',
      }
    : null;
  const note = row && [
    `전표: ${row.salecode}`,
    `담당: ${row.emp_name ?? ''}`,
    ...(row.membername ? [`회원: ${row.membername} (${row.mem_no})`] : []),
  ].join('    ');
  return (
    <>
      <GridBox title="검색목록" className="h-1/2">
        <DataGrid columns={POS_COLUMNS.bm554} rows={rows} loading={sales.isFetching} selected={row} onSelect={setPicked} noTotals />
      </GridBox>
      <GridBox title="상세목록" note={note} className="h-1/2">
        <DataGrid columns={POS_COLUMNS.bm554Items} rows={itemRows} loading={items.isFetching} />
      </GridBox>
      <StatusLine result={sales.data} error={sales.error ?? items.error} count={rows.length}>
        <ExcelButton screen={screen} rows={rows.length} condition={condition} name={SCREENS.bm554.title} build={(x) => x.gridWorkbook(SCREENS.bm554.title, condition, POS_COLUMNS.bm554, rows)} />
        <PrintButtons doc={receipt} />
      </StatusLine>
    </>
  );
}

export function Bm554({ me, active }: Props) {
  const { search, onSearch, fields } = useConditions(me, { screen: 'bm554', day: true, pos: 'required' });
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>{fields}</ConditionBar>
      <div key={search?.run ?? 0} className="flex min-h-0 flex-1 flex-col">
        <SaleBrowser me={me} screen="bm554" params={search?.params ?? null} condition={search?.label ?? ''} />
      </div>
    </>
  );
}

export const Bm552 = (props: Props) => <SimpleScreen {...props} screen="bm552" columns={POS_COLUMNS.bm552} day noTotals noExcel />;
export const Bm553 = (props: Props) => (
  <SimpleScreen
    {...props}
    screen="bm553"
    columns={POS_COLUMNS.bm553}
    day
    allowAll
    noExcel
    popup={(row, search, close) => {
      const pos = String(row.pos_no);
      const branch = pos.slice(0, 3);
      const params = { branch, posNo: pos, from: search.params.from, to: search.params.to };
      const label = `포스: ${pos} / 판매일자: ${dashed(search.params.from)}`;
      return (
        <Modal title={`시간대별 판매현황 — ${label}`} onClose={close}>
          <SaleBrowser me={props.me} screen="bm553" params={branch === ALL_BRANCHES ? null : params} condition={label} />
        </Modal>
      );
    }}
  />
);
export const Bm555 = (props: Props) => <SimpleScreen {...props} screen="bm555" columns={POS_COLUMNS.bm555} allowAll />;
/** 임시판매 인쇄는 수량과 판매금액만 합친다(원본) */
const print559 = POS_COLUMNS.bm559.map((c) => (c.field === 'dc_price' ? { ...c, total: undefined } : c));

export const Bm556 = (props: Props) => (
  <SimpleScreen {...props} screen="bm556" columns={POS_COLUMNS.bm556} allowAll noTotals print={{ title: '매 가 변 경 현 황', summary: 'none' }} />
);
export const Bm557 = (props: Props) => (
  <SimpleScreen {...props} screen="bm557" columns={POS_COLUMNS.bm557} allowAll pos="optional" noTotals print={{ title: '판 매 취 소 현 황', summary: 'none' }} />
);
export const Bm558 = (props: Props) => (
  <SimpleScreen {...props} screen="bm558" columns={POS_COLUMNS.bm558} allowAll pos="optional" print={{ title: '판 매 반 입 현 황', summary: 'running' }} />
);
export const Bm559 = (props: Props) => (
  <SimpleScreen {...props} screen="bm559" columns={POS_COLUMNS.bm559} allowAll pos="optional" print={{ title: '임 시 판 매 현 황', summary: 'running', columns: print559 }} />
);
export const Bm572 = (props: Props) => <SimpleScreen {...props} screen="bm572" columns={POS_COLUMNS.bm572} noTotals />;
export const Bm574 = (props: Props) => <SimpleScreen {...props} screen="bm574" columns={POS_COLUMNS.bm574} allowAll />;

export function Bm575({ me, active }: Props) {
  const title = SCREENS.bm575.title;
  const { search, onSearch, fields } = useConditions(me, { screen: 'bm575', allowAll: true });
  const cards = useReport('bm575', search?.params ?? null, search?.run);
  const cash = useReport('bm575/cash', search?.params ?? null, search?.run);
  const rows = cards.data?.rows ?? [];
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>{fields}</ConditionBar>
      <GridBox title="검색목록" note="신용카드" className="h-3/5">
        <DataGrid columns={POS_COLUMNS.bm575} rows={rows} loading={cards.isFetching} />
      </GridBox>
      <GridBox title="검색목록" note="현금" className="h-2/5">
        <DataGrid columns={POS_COLUMNS.bm575Cash} rows={cash.data?.rows ?? []} loading={cash.isFetching} noTotals />
      </GridBox>
      <StatusLine result={cards.data} error={cards.error ?? cash.error} count={rows.length}>
        <ExcelButton screen="bm575" rows={rows.length} condition={search?.label ?? ''} name={title} build={(x) => x.gridWorkbook(title, search!.label, POS_COLUMNS.bm575, rows)} />
      </StatusLine>
    </>
  );
}
