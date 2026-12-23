import { useEffect } from 'react';
import { createPortal } from 'react-dom';
import { paginate } from '../../../shared/print.ts';
import { formatPercent, type Column, type Row } from '../../../shared/screens.ts';
import { api } from '../api.ts';
import type { ScreenId } from '../../../shared/screens.ts';

export interface PrintDoc {
  screen: ScreenId;
  title: string;
  /** 머리글 왼쪽(매입처, 조회기간)과 오른쪽(지점, 출력일자) */
  left: string[];
  right: string[];
  columns: Column[];
  rows: Row[];
  /** 감사 로그에 남길 조건 */
  condition: string;
}

const number = new Intl.NumberFormat('ko-KR', { maximumFractionDigits: 0 });
const isAmount = (c: Column) => c.type === 'qty' || c.type === 'money' || c.type === 'percent';

function cell(c: Column, value: unknown, index: number): string {
  if (c.type === 'rowno') return String(index + 1);
  if (value == null || value === '') return '';
  if (c.type === 'percent') return formatPercent(value);
  return c.type === 'qty' || c.type === 'money' ? number.format(Number(value)) : String(value);
}

/** 같은 group이 이어지는 열을 2단 머리글로 묶는다 */
function headerGroups(columns: Column[]) {
  const out: { title: string; span: number; group: boolean }[] = [];
  for (const c of columns) {
    const last = out.at(-1);
    if (c.group && last?.group && last.title === c.group) last.span += 1;
    else out.push({ title: c.group ?? c.header, span: 1, group: !!c.group });
  }
  return out;
}

/** 쪽마다 소계와 누계가 붙는 인쇄 문서 */
export function PrintPages({ doc }: { doc: PrintDoc }) {
  const pages = paginate(doc.columns, doc.rows);
  const groups = headerGroups(doc.columns);
  const labelSpan = doc.columns.findIndex(isAmount);
  const printed = new Date().toLocaleDateString('ko-KR');
  return (
    <>
      {pages.map((p) => (
        <section key={p.page} className="print-sheet">
          <h1 className="print-title">{doc.title}</h1>
          <div className="print-info">
            <div>{doc.left.map((t) => <div key={t}>{t}</div>)}</div>
            <div className="text-right">
              {doc.right.map((t) => <div key={t}>{t}</div>)}
              <div>출력일자 : {printed}</div>
            </div>
          </div>
          <table className="print-table">
            <thead>
              <tr>
                {groups.map((g, i) => {
                  const plain = !g.group;
                  return (
                    <th key={i} colSpan={g.span} rowSpan={plain ? 2 : 1}>{g.title}</th>
                  );
                })}
              </tr>
              <tr>
                {doc.columns.filter((c) => c.group).map((c) => (
                  <th key={c.field}>{c.header}</th>
                ))}
              </tr>
            </thead>
            <tbody>
              {p.rows.map((r, i) => (
                <tr key={p.offset + i}>
                  {doc.columns.map((c) => (
                    <td key={c.field} className={isAmount(c) && c.type !== 'percent' ? 'num' : c.type === 'text' ? '' : 'mid'}>
                      {cell(c, r[c.field], p.offset + i)}
                    </td>
                  ))}
                </tr>
              ))}
              {(['소계', '누계'] as const).map((label) => {
                const t = label === '소계' ? p.subtotal : p.cumulative;
                return (
                  <tr key={label} className="print-sum">
                    <td colSpan={labelSpan} className="mid">{label}</td>
                    {doc.columns.slice(labelSpan).map((c) => (
                      <td key={c.field} className={c.type === 'percent' ? 'mid' : 'num'}>{cell(c, t[c.field], 0)}</td>
                    ))}
                  </tr>
                );
              })}
            </tbody>
          </table>
          <div className="print-page-no">{p.page} / {pages.length}</div>
        </section>
      ))}
    </>
  );
}

/**
 * 화면 밖(body 아래)에 문서를 그리고 브라우저 인쇄 창을 연다.
 * 인쇄 CSS가 앱 화면을 숨기고 이 문서만 보이게 한다.
 */
export function PrintJob({ doc, onDone }: { doc: PrintDoc; onDone: (error?: Error) => void }) {
  useEffect(() => {
    let cancelled = false;
    const done = () => !cancelled && onDone();
    window.addEventListener('afterprint', done, { once: true });
    // 권한이 없으면 서버가 거부하므로, 감사 로그를 남긴 뒤에 인쇄한다
    api('audit', { body: { event: 'print', screen: doc.screen, rows: doc.rows.length, condition: doc.condition.slice(0, 300) } })
      .then(() => requestAnimationFrame(() => !cancelled && window.print()))
      .catch((e: Error) => !cancelled && onDone(e));
    return () => {
      cancelled = true;
      window.removeEventListener('afterprint', done);
    };
  }, [doc, onDone]);
  return createPortal(<div className="print-root"><PrintPages doc={doc} /></div>, document.body);
}
