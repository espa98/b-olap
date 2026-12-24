import { useCallback, useEffect, useState } from 'react';
import { createPortal } from 'react-dom';
import { paginate } from '../../../shared/print.ts';
import { formatPercent, totals, type Column, type Row } from '../../../shared/screens.ts';
import { api } from '../api.ts';
import type { ScreenId } from '../../../shared/screens.ts';
import { Modal } from './ui.tsx';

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
  /** 한 쪽의 행 수(기본 23) */
  perPage?: number;
  /** 쪽 아래 합계: page=소계+누계(uBM651), running=누계(uBM558·559), grand=전체 합계(uBM554), none */
  summary?: 'page' | 'running' | 'grand' | 'none';
  /** 머리글의 항목 묶음(uBM554 전표 정보). 있으면 left·right 대신 쓴다 */
  info?: string[][];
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
  const pages = paginate(doc.columns, doc.rows, doc.perPage);
  const groups = headerGroups(doc.columns);
  const summary = doc.summary ?? 'page';
  const firstTotal = doc.columns.findIndex((c) => c.total);
  const labelSpan = firstTotal > 0 ? firstTotal : doc.columns.findIndex(isAmount);
  const grand = totals(doc.columns, doc.rows);
  const sums = (p: (typeof pages)[number]): [string, Row][] =>
    summary === 'page' ? [['소계', p.subtotal], ['누계', p.cumulative]]
    : summary === 'running' ? [['합계', p.cumulative]]
    : summary === 'grand' ? [['합계', grand]]
    : [];
  const printed = new Date().toLocaleDateString('ko-KR');
  return (
    <>
      {pages.map((p) => (
        <section key={p.page} className="print-sheet">
          <h1 className="print-title">{doc.title}</h1>
          {doc.info ? (
            <div className="print-info">
              {doc.info.map((column, i) => (
                <div key={i}>{column.map((t) => <div key={t}>{t}</div>)}</div>
              ))}
            </div>
          ) : (
            <div className="print-info">
              <div>{doc.left.map((t) => <div key={t}>{t}</div>)}</div>
              <div className="text-right">
                {doc.right.map((t) => <div key={t}>{t}</div>)}
                <div>출력일자 : {printed}</div>
              </div>
            </div>
          )}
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
              {sums(p).map(([label, t]) => (
                <tr key={label} className="print-sum">
                  <td colSpan={labelSpan} className="mid">{label}</td>
                  {doc.columns.slice(labelSpan).map((c) => (
                    <td key={c.field} className={c.type === 'percent' ? 'mid' : 'num'}>{c.total ? cell(c, t[c.field], 0) : ''}</td>
                  ))}
                </tr>
              ))}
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

/** 인쇄·미리보기 버튼과 그 창. `doc`이 null이면 누를 수 없다 */
export function PrintButtons({ doc, name = '' }: { doc: PrintDoc | null; name?: string }) {
  const [preview, setPreview] = useState<PrintDoc | null>(null);
  const [job, setJob] = useState<PrintDoc | null>(null);
  const [error, setError] = useState('');
  const done = useCallback((e?: Error) => {
    setJob(null);
    setError(e?.message ?? '');
  }, []);
  const close = useCallback(() => setPreview(null), []);
  const start = (d: PrintDoc | null) => {
    if (!d) return;
    setError('');
    setPreview(null);
    setJob(d);
  };
  return (
    <>
      {error && <span role="alert" className="self-center text-red-700">{error}</span>}
      <button type="button" className="btn" disabled={!doc || !!job} onClick={() => start(doc)}>{name}인쇄</button>
      <button type="button" className="btn" disabled={!doc} onClick={() => setPreview(doc)}>{name}미리보기</button>
      {preview && (
        <Modal title={`${preview.title} 미리보기`} onClose={close}>
          <div className="preview-pages min-h-0 flex-1">
            <PrintPages doc={preview} />
          </div>
          <div className="flex justify-end gap-2 border-t border-gray-300 px-3 py-2">
            <button type="button" className="btn btn-primary" onClick={() => start(preview)}>인쇄</button>
          </div>
        </Modal>
      )}
      {job && <PrintJob doc={job} onDone={done} />}
    </>
  );
}
