// 특판 진행현황 (3단계 4번 묶음: uBM410, 415, 450, 419, 423). 조회와 인쇄만 한다
import { useState } from 'react';
import { hangulNumber } from '../../../shared/print.ts';
import { SCREENS, SLIP_COLUMNS, totals, type Column, type Me, type Row } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { bizParams, BranchSelect, ConditionBar, defaultBranch, Field, GridBox, Period, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { usePicked, useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }

const number = (v: unknown) => Number(v ?? 0).toLocaleString('ko-KR');

interface Config {
  screen: 'bm410' | 'bm415' | 'bm450' | 'bm419';
  /** 전표 이름(견적서·납품서·반입서) */
  slip: string;
  list: Column[];
  lines: Column[];
  /** 전표 합계에 쓰는 수량·금액 열 */
  qty: string;
}

function SlipScreen({ me, active, screen, slip, list, lines, qty }: Props & Config) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [from, setFrom] = useState(todayIso);
  const [to, setTo] = useState(todayIso);
  const [bizName, setBizName] = useState('');
  const [search, start] = useSearch();
  const main = useReport(screen, search?.params ?? null, search?.run);
  const rows = main.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const key = search && row
    ? { branch: search.params.branch, from: search.params.from, to: search.params.to, no: String(row.no) }
    : null;
  const detail = useReport(`${screen}/lines`, key, search?.run);
  const lineRows = row ? (detail.data?.rows ?? []) : [];
  const head = useReport(`${screen}/head`, key, search?.run).data?.rows[0];
  const title = SCREENS[screen].title;
  const branchName = me.branches.find((b) => b.code === branch)?.name ?? branch;

  const onSearch = () => start({
    params: { branch, from: toYmd(from), to: toYmd(to), bizName },
    label: `지점: ${branchName} / 작성일자: ${from} ~ ${to} / 매출처: ${bizName || '전체'}`, branchName,
  });

  const listDoc: PrintDoc | null = search && rows.length
    ? { screen, title, condition: search.label, summary: 'grand', left: [search.label], right: [search.branchName], columns: list, rows }
    : null;
  const sum = totals(lines, lineRows);
  const slipDoc: PrintDoc | null = search && row && head && head.no === row.no && lineRows.length ? {
    screen, title: slip.split('').join(' '), condition: search.label, summary: 'grand', left: [], right: [], columns: lines, rows: lineRows,
    info: [
      [`매출처 : ${head.name}`, `전화번호 : ${head.biz_tel}`, `팩스번호 : ${head.biz_fax}`],
      [`지점 : ${head.branch_name}`, `대표자 : ${head.ceo}`, `사업자번호 : ${head.biz_no}`, `주소 : ${head.addr}`, `TEL : ${head.tel} / FAX : ${head.fax}`],
      [
        `일자 : ${row.slip_date}`, `번호 : ${row.no}`,
        `합계 : ${hangulNumber(Number(sum.amount))} 원 (￦${number(sum.amount)}) 부수 : ${number(sum[qty])} 부`,
        `출력담당 : ${me.name}`, `출력일자 : ${new Date().toLocaleDateString('ko-KR')}`,
      ],
    ],
  } : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        <Period label="작성일자" from={from} to={to} onFrom={setFrom} onTo={setTo} />
        <Field label="매출처명">
          <input className="field" value={bizName} maxLength={50} onChange={(e) => setBizName(e.target.value)} />
        </Field>
      </ConditionBar>
      <GridBox title="검색목록" className="h-2/5">
        <DataGrid columns={list} rows={rows} loading={main.isFetching} selected={row} onSelect={pick} />
      </GridBox>
      <GridBox title="도서목록" note={row && `${row.name} · ${row.no}`} className="flex-1">
        <DataGrid columns={lines} rows={lineRows} loading={detail.isFetching} />
      </GridBox>
      <StatusLine result={main.data} error={main.error ?? detail.error} count={rows.length}>
        <PrintButtons doc={slipDoc} name={`${slip} `} />
        <PrintButtons doc={listDoc} name="현황 " />
        <ExcelButton screen={screen} rows={lineRows.length} condition={row ? `${row.name} · ${row.no}` : ''} name={`${title} 도서`} label="도서 엑셀"
          build={(x) => x.gridWorkbook(`${title} 도서`, `${search!.label} / ${row!.name} · ${row!.no}`, lines, lineRows)} />
        {/* 원본 uBM450은 목록도 엑셀로 내보낸다 */}
        <ExcelButton screen={screen} rows={rows.length} condition={search?.label ?? ''} name={title} label="목록 엑셀"
          build={(x) => x.gridWorkbook(title, search!.label, list, rows)} />
      </StatusLine>
    </>
  );
}

const S = SLIP_COLUMNS;
export const Bm410 = (props: Props) => <SlipScreen {...props} screen="bm410" slip="견적서" list={S.bm410} lines={S.bm410Lines} qty="ea" />;
export const Bm415 = (props: Props) => <SlipScreen {...props} screen="bm415" slip="납품서" list={S.bm415} lines={S.bm415Lines} qty="deli_ea" />;
export const Bm450 = (props: Props) => <SlipScreen {...props} screen="bm450" slip="납품서" list={S.bm450} lines={S.bm450Lines} qty="deli_ea" />;
export const Bm419 = (props: Props) => <SlipScreen {...props} screen="bm419" slip="반입서" list={S.bm419} lines={S.bm419Lines} qty="deli_ea" />;

export function Bm423({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  // 원본 기본값: 한 달 전부터 오늘
  const [from, setFrom] = useState(() => {
    const d = new Date(`${todayIso()}T00:00:00Z`);
    d.setUTCMonth(d.getUTCMonth() - 1);
    return d.toISOString().slice(0, 10);
  });
  const [to, setTo] = useState(todayIso);
  const [biz, setBiz] = useState<CodeValue>({ name: '' });
  const [search, start] = useSearch();
  const report = useReport('bm423', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const title = SCREENS.bm423.title;
  const branchName = me.branches.find((b) => b.code === branch)?.name ?? branch;

  const onSearch = () => start({
    params: { branch, from: toYmd(from), to: toYmd(to), ...bizParams(biz) },
    label: `지점: ${branchName} / 수금일자: ${from} ~ ${to} / 매출처: ${biz.name || '전체'}`, branchName,
  });
  const doc: PrintDoc | null = search && rows.length
    ? { screen: 'bm423', title, condition: search.label, summary: 'grand', left: [search.label], right: [search.branchName], columns: S.bm423, rows }
    : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        <Period label="수금일자" from={from} to={to} onFrom={setFrom} onTo={setTo} />
        <CodeField target="customer" value={biz} onChange={setBiz} />
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={S.bm423} rows={rows as Row[]} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <PrintButtons doc={doc} />
        <ExcelButton screen="bm423" rows={rows.length} condition={search?.label ?? ''} name={title}
          build={(x) => x.gridWorkbook(title, search!.label, S.bm423, rows)} />
      </StatusLine>
    </>
  );
}
