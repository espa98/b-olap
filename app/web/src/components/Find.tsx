// 코드 검색 칸(화면설계서 6.1)과 공통 검색 팝업(SC-COM-05)
import { useMutation } from '@tanstack/react-query';
import { useEffect, useRef, useState, type KeyboardEvent } from 'react';
import { createPortal } from 'react-dom';
import { FIND_TARGETS, type FindId, type FindResult, type FindTarget } from '../../../shared/find.ts';
import type { Row } from '../../../shared/screens.ts';
import { api } from '../api.ts';
import { DataGrid } from './DataGrid.tsx';

export interface CodeValue {
  name: string;
  /** 팝업에서 고른 경우에만 있음. 직접 입력하면 이름 일부 일치로 조회 */
  code?: string;
}

export function CodeField({ target, value, onChange }: { target: FindId; value: CodeValue; onChange: (v: CodeValue) => void }) {
  const [open, setOpen] = useState(false);
  const input = useRef<HTMLInputElement>(null);
  const { label } = FIND_TARGETS[target];
  const close = () => {
    setOpen(false);
    input.current?.focus();
  };
  return (
    <div className="flex items-center gap-1 whitespace-nowrap">
      <label className="flex items-center gap-1.5">
        <span className="text-gray-600">{label}</span>
        <input
          ref={input}
          className={`field ${value.code ? 'bg-blue-50' : ''}`}
          value={value.name}
          maxLength={50}
          onChange={(e) => onChange({ name: e.target.value })}
          onKeyDown={(e) => {
            // 입력이 있으면 Enter로 검색 팝업, 비어 있으면 다음 칸으로
            if (e.key !== 'Enter' || !value.name.trim() || value.code) return;
            e.preventDefault();
            e.stopPropagation();
            setOpen(true);
          }}
        />
      </label>
      {value.code && <span className="text-gray-600">({value.code})</span>}
      <button type="button" className="btn px-2" aria-label={`${label} 검색`} onClick={() => setOpen(true)}>🔍</button>
      {value.name && (
        <button type="button" className="btn px-2" aria-label={`${label} 지우기`} onClick={() => onChange({ name: '' })}>✕</button>
      )}
      {open && (
        <FindModal
          target={target}
          initial={value.name}
          onClose={close}
          onSelect={(row) => {
            const t = FIND_TARGETS[target];
            onChange({ code: String(row[t.code]), name: String(row[t.name]) });
            close();
          }}
        />
      )}
    </div>
  );
}

export function FindModal(props: { target: FindId; initial?: string; extra?: Record<string, string>; onSelect: (row: Row) => void; onClose: () => void }) {
  const target: FindTarget = FIND_TARGETS[props.target];
  const [q, setQ] = useState(props.initial ?? '');
  const [picked, setPicked] = useState<Row>();
  const search = useMutation({ mutationFn: (text: string) => api<FindResult>('find', { body: { target: props.target, q: text, ...props.extra } }) });
  const run = () => {
    setPicked(undefined);
    search.mutate(q.trim());
  };
  // 호출한 화면의 입력값으로 바로 검색한다. 한 번만
  const started = useRef(false);
  useEffect(() => {
    if (!started.current && q.trim().length >= target.minLength) run();
    started.current = true;
  }, []);
  const rows = search.data?.rows ?? [];
  const selected = picked && rows.includes(picked) ? picked : rows[0];

  // 팝업의 키 입력은 조건 바(부모 form)로 올라가지 않게 여기서 끝낸다
  const keys = (e: KeyboardEvent) => {
    e.stopPropagation();
    if (e.key === 'Escape') props.onClose();
    if (e.key === 'F5') e.preventDefault();
  };

  return createPortal(
    <div className="fixed inset-0 z-20 flex items-center justify-center bg-black/30" onKeyDown={keys}>
      <div role="dialog" aria-modal="true" aria-label={target.title} className="flex h-[70vh] w-[min(820px,92vw)] flex-col overflow-hidden rounded-2xl bg-white shadow-xl">
        <div className="flex items-center justify-between border-b border-gray-300 px-3 py-2">
          <h2 className="font-bold">{target.title}</h2>
          <button type="button" className="btn" onClick={props.onClose}>취소</button>
        </div>
        <div className="flex items-center gap-2 px-3 py-2">
          <span className="text-gray-600">{target.label}</span>
          <input
            className="field flex-1"
            autoFocus
            aria-label={`${target.label} 검색어`}
            value={q}
            maxLength={50}
            onChange={(e) => setQ(e.target.value)}
            onKeyDown={(e) => {
              if (e.key !== 'Enter') return;
              e.preventDefault();
              run();
            }}
          />
          <button type="button" className="btn btn-primary" onClick={run}>검색</button>
        </div>
        <div className="min-h-0 flex-1 px-2">
          <DataGrid columns={target.columns} rows={rows} loading={search.isPending} selected={selected} onSelect={setPicked} onOpen={props.onSelect} noTotals focusFirst />
        </div>
        <div className="flex items-center gap-3 border-t border-gray-300 px-3 py-2">
          {search.error ? (
            <span role="alert" className="text-red-700">{search.error.message}</span>
          ) : search.data ? (
            <span>
              {rows.length.toLocaleString('ko-KR')}건{search.data.truncated && ' — 앞부분만 보입니다. 검색어를 더 입력하세요'}
            </span>
          ) : (
            <span className="text-gray-500">{target.minLength}글자 이상 입력하고 Enter를 누르세요</span>
          )}
          <button type="button" className="btn ml-auto" disabled={!selected} onClick={() => selected && props.onSelect(selected)}>선택</button>
        </div>
      </div>
    </div>,
    document.body,
  );
}
