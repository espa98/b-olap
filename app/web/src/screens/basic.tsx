// 거래처현황(uBM135)과 공지사항(uBM123). 4단계 1번 묶음
import { useState } from 'react';
import { BASIC_COLUMNS, SCREENS, type Me } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { BranchSelect, ConditionBar, defaultBranch, Field, GridBox, StatusLine } from '../components/ui.tsx';
import { Excel } from './pay.tsx';
import { usePicked, useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }

const DIVS = ['전체거래처', '매입거래처', '매출거래처', '매입/매출거래처'];

export function Bm135({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [div, setDiv] = useState('0');
  const [by, setBy] = useState('name');
  const [text, setText] = useState('');
  const [search, start] = useSearch();
  const report = useReport('bm135', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const branchName = me.branches.find((b) => b.code === branch)?.name ?? branch;
  const onSearch = () => start({
    params: { branch, div, by, text: text.trim() }, branchName,
    label: `지점명: ${branchName} / 구분: ${DIVS[Number(div)]} / ${by === 'code' ? '거래처코드' : '거래처명'}: ${text.trim() || '전체'}`,
  });
  const doc: PrintDoc | null = search && rows.length
    ? { screen: 'bm135', title: SCREENS.bm135.title, condition: search.label, summary: 'none', left: [search.label], right: [], columns: BASIC_COLUMNS.bm135, rows }
    : null;
  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        <Field label="구분">
          <select className="field" value={div} onChange={(e) => setDiv(e.target.value)}>
            {DIVS.map((name, i) => <option key={name} value={i}>{name}</option>)}
          </select>
        </Field>
        <select className="field" aria-label="검색 기준" value={by} onChange={(e) => { setBy(e.target.value); setText(''); }}>
          <option value="name">거래처명</option>
          <option value="code">거래처코드</option>
        </select>
        <input
          className="field w-48" aria-label="검색어" autoFocus value={text} maxLength={by === 'code' ? 5 : 50}
          inputMode={by === 'code' ? 'numeric' : undefined} onChange={(e) => setText(e.target.value)}
        />
      </ConditionBar>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={BASIC_COLUMNS.bm135} rows={rows} loading={report.isFetching} noTotals />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <PrintButtons doc={doc} />
        {/* 원본처럼 엑셀에는 화면에서 숨긴 주소·우편번호도 넣는다 */}
        <Excel screen="bm135" label={search?.label ?? ''} columns={BASIC_COLUMNS.bm135Excel} rows={rows} />
      </StatusLine>
    </>
  );
}

export function Bm123({ active }: Props) {
  const [search, start] = useSearch();
  const report = useReport('bm123', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const replies = useReport('bm123/replies', row ? { code: String(row.noti_code) } : null, search?.run);
  return (
    <>
      <ConditionBar active={active} onSearch={() => start({ params: {}, label: '', branchName: '' })}>
        <span className="text-gray-600">등록된 공지 전체를 조회합니다.</span>
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-1/2">
          <DataGrid columns={BASIC_COLUMNS.bm123} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} noTotals />
        </GridBox>
        <div className="flex min-h-0 w-1/2 flex-col">
          <section aria-label="공지 내용" className="panel m-1 flex min-h-0 flex-1 flex-col gap-1 px-4 py-2">
            {row && (
              <>
                <h3 className="font-bold">{row.noti_caption}</h3>
                <p className="text-gray-600">{row.status} · 게시기간 {row.from_date} ~ {row.to_date}</p>
                <p className="min-h-0 flex-1 overflow-auto whitespace-pre-wrap">{row.contents}</p>
              </>
            )}
          </section>
          <GridBox title="댓글" className="flex-1">
            <DataGrid columns={BASIC_COLUMNS.replies} rows={row ? (replies.data?.rows ?? []) : []} loading={replies.isFetching} noTotals />
          </GridBox>
        </div>
      </div>
      <StatusLine result={report.data} error={report.error ?? replies.error} count={rows.length} />
    </>
  );
}
