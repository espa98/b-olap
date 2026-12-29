import { useQuery } from '@tanstack/react-query';
import { useState } from 'react';
import { HOME_GROUPS, homeRange, type HomeResult, type HomeUnit } from '../../../shared/home.ts';
import type { Row } from '../../../shared/screens.ts';
import { api } from '../api.ts';
import { dashed, Field, todayIso, toYmd } from '../components/ui.tsx';

const UNITS: [HomeUnit, string][] = [['day', '일간'], ['week', '주간'], ['month', '월간'], ['quarter', '분기']];
const columns = HOME_GROUPS.flatMap((g): (readonly [string, string])[] => [...g.columns]);
const format = (v: unknown) => Math.round(Number(v)).toLocaleString('ko-KR');

/** 지점별 수불·판매·회원 요약 */
export function Home() {
  const [unit, setUnit] = useState<HomeUnit>('day');
  const [date, setDate] = useState(todayIso);
  const ready = date !== '';
  const report = useQuery({
    queryKey: ['home', unit, date],
    queryFn: ({ signal }) => api<HomeResult>('home', { params: { unit, date: toYmd(date) }, signal }),
    enabled: ready,
  });
  const range = ready ? homeRange(unit, toYmd(date)) : null;
  const line = (row: Row, name: string, className = '') => (
    <tr key={name} className={className}>
      <th scope="row" className="border-b border-[#b4b4bc] px-3 py-1 text-left whitespace-nowrap">{name}</th>
      {columns.map(([field]) => (
        <td key={field} className="border-b border-[#b4b4bc] px-3 py-1 text-right whitespace-nowrap tabular-nums">{format(row[field])}</td>
      ))}
    </tr>
  );

  return (
    <>
      <div className="panel flex flex-wrap items-center gap-3 px-4 py-1.5">
        <div role="group" aria-label="기간" className="flex gap-1">
          {UNITS.map(([key, label]) => (
            <button key={key} type="button" className={`btn ${key === unit ? 'btn-primary' : ''}`} aria-pressed={key === unit} onClick={() => setUnit(key)}>
              {label}
            </button>
          ))}
        </div>
        <Field label="기준일"><input className="field" type="date" value={date} onChange={(e) => setDate(e.target.value)} /></Field>
        {range && <span className="font-semibold text-zinc-600">{dashed(range.from)} ~ {dashed(range.to)}</span>}
        {report.isFetching && <span role="status">조회 중…</span>}
        {report.error && <span role="alert" className="text-red-700">{report.error.message}</span>}
      </div>
      <div className="min-h-0 flex-1 overflow-auto rounded-[14px] bg-white">
        {report.data && (
          <table className="home-table w-full border-separate border-spacing-0">
            <thead className="sticky top-0 bg-zinc-100">
              <tr>
                <th rowSpan={2} className="border-b border-[#b4b4bc] px-3 py-1">지점</th>
                {HOME_GROUPS.map((g) => <th key={g.title} colSpan={g.columns.length} className="border-b border-[#b4b4bc] py-1">{g.title}</th>)}
              </tr>
              <tr>
                {columns.map(([field, label]) => <th key={field} className="border-b border-[#b4b4bc] px-3 py-1 whitespace-nowrap">{label}</th>)}
              </tr>
            </thead>
            <tbody>{report.data.rows.map((r) => line(r, String(r.branchname)))}</tbody>
            <tfoot className="sticky bottom-0 bg-zinc-100 font-bold">{line(report.data.total, '합계')}</tfoot>
          </table>
        )}
      </div>
    </>
  );
}
