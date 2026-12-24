import { useEffect, useRef, type FormEvent, type KeyboardEvent, type ReactNode } from 'react';
import { ALL_BRANCHES, type Me, type QueryResult } from '../../../shared/screens.ts';

/** 팝업에서 고른 코드가 있으면 코드로, 아니면 입력한 이름으로 거른다 */
export const bizParams = (v: { name: string; code?: string }): Record<string, string> =>
  v.code ? { bizName: v.name, bizCode: v.code } : { bizName: v.name };
export const toYmd = (iso: string) => iso.replaceAll('-', '');
export const dashed = (ymd: string) => `${ymd.slice(0, 4)}-${ymd.slice(4, 6)}-${ymd.slice(6, 8)}`;
export const todayIso = () => {
  const d = new Date();
  return new Date(d.getTime() - d.getTimezoneOffset() * 60_000).toISOString().slice(0, 10);
};

export function Field({ label, children }: { label: string; children: ReactNode }) {
  return (
    <label className="flex items-center gap-1.5 whitespace-nowrap">
      <span className="text-gray-600">{label}</span>
      {children}
    </label>
  );
}

export function BranchSelect(props: { me: Me; value: string; onChange: (v: string) => void; allowAll?: boolean }) {
  const list = props.me.branches.filter((b) => props.allowAll || b.code !== ALL_BRANCHES);
  return (
    <Field label="지점">
      <select className="field" value={props.value} disabled={list.length === 1} onChange={(e) => props.onChange(e.target.value)}>
        {list.map((b) => (
          <option key={b.code} value={b.code}>{b.name}</option>
        ))}
      </select>
    </Field>
  );
}

export const defaultBranch = (me: Me) =>
  me.branches.find((b) => b.code === me.branchCode)?.code ?? me.branches.find((b) => b.code !== ALL_BRANCHES)?.code ?? '';

export function Period(props: { from: string; to: string; onFrom: (v: string) => void; onTo: (v: string) => void; label?: string }) {
  return (
    <Field label={props.label ?? '판매일자'}>
      <input className="field" type="date" required value={props.from} onChange={(e) => props.onFrom(e.target.value)} />
      ~
      <input className="field" type="date" required value={props.to} onChange={(e) => props.onTo(e.target.value)} />
    </Field>
  );
}

/** Enter는 다음 칸으로, 마지막 칸 다음은 조회 버튼. F5는 지금 보이는 화면을 조회 */
export function ConditionBar({ active, onSearch, children }: { active: boolean; onSearch: () => void; children: ReactNode }) {
  const form = useRef<HTMLFormElement>(null);
  useEffect(() => {
    if (!active) return;
    const onKey = (e: globalThis.KeyboardEvent) => {
      if (e.key !== 'F5') return;
      e.preventDefault();
      if (!document.querySelector('[role="dialog"]')) form.current?.requestSubmit();
    };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  }, [active]);

  const submit = (e: FormEvent) => {
    e.preventDefault();
    onSearch();
  };
  const next = (e: KeyboardEvent<HTMLFormElement>) => {
    if (e.key !== 'Enter' || !(e.target instanceof HTMLInputElement || e.target instanceof HTMLSelectElement)) return;
    e.preventDefault();
    const items = [...e.currentTarget.querySelectorAll<HTMLElement>('input, select, button[type="submit"]')];
    items[items.indexOf(e.target) + 1]?.focus();
  };

  return (
    <form ref={form} className="panel flex flex-wrap items-center gap-3 px-4 py-1.5" onSubmit={submit} onKeyDown={next}>
      {children}
      <button type="submit" className="btn btn-primary ml-auto">조회 (F5)</button>
    </form>
  );
}

export function StatusLine({ result, error, count, children }: { result?: QueryResult; error: Error | null; count: number; children?: ReactNode }) {
  return (
    <div className="panel flex min-h-10 items-center gap-3 px-4 py-1">
      {error ? (
        <span role="alert" className="text-red-700">{error.message}</span>
      ) : result ? (
        <>
          <span>{count.toLocaleString('ko-KR')}건</span>
          <span className="text-gray-600">
            ● {result.meta.source === 'duckdb' ? `저장소 ${dashed(result.meta.asOf!)} 24:00 기준`
              : result.meta.source === 'split' ? `혼합(${dashed(result.meta.asOf!)}까지 저장소 + 이후 실시간)` : '실시간'} ·{' '}
            {new Date(result.meta.queriedAt).toLocaleString('ko-KR')} 조회
          </span>
          {result.meta.sample && <span className="text-orange-700">샘플 데이터(실제 자료 아님)</span>}
        </>
      ) : (
        <span className="text-gray-500">조건을 입력하고 조회(F5)를 누르세요</span>
      )}
      <div className="ml-auto flex gap-2">{children}</div>
    </div>
  );
}

export function GridBox({ title, note, children, className = '' }: { title: string; note?: string; children: ReactNode; className?: string }) {
  // 기본 표의 '검색목록' 제목은 화면에 쓰지 않는다
  const caption = title === '검색목록' ? '' : title;
  return (
    <section aria-label={title} className={`flex min-h-0 min-w-0 flex-col p-1 ${className}`}>
      {(caption || note) && (
        <div className="flex justify-between px-3 py-0.5">
          <span className="font-bold">{caption}</span>
          <span className="text-gray-600">{note}</span>
        </div>
      )}
      <div className="min-h-0 flex-1">{children}</div>
    </section>
  );
}

export function Modal({ title, onClose, children }: { title: string; onClose: () => void; children: ReactNode }) {
  const dialog = useRef<HTMLDivElement>(null);
  useEffect(() => {
    // 창이 겹치면 Esc는 맨 위 창만 닫는다
    const onKey = (e: globalThis.KeyboardEvent) =>
      e.key === 'Escape' && [...document.querySelectorAll('[role="dialog"]')].at(-1) === dialog.current && onClose();
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  }, [onClose]);
  return (
    <div className="fixed inset-0 z-10 flex items-center justify-center bg-black/30">
      <div ref={dialog} role="dialog" aria-modal="true" aria-label={title} className="flex h-[90vh] w-[92vw] flex-col overflow-hidden rounded-2xl bg-white shadow-xl">
        <div className="flex items-center justify-between border-b border-gray-200 px-4 py-2">
          <h2 className="font-bold">{title}</h2>
          <button type="button" className="btn" autoFocus onClick={onClose}>닫기</button>
        </div>
        {children}
      </div>
    </div>
  );
}
