import { useQuery } from '@tanstack/react-query';
import type { QueryResult } from '../../shared/screens.ts';

export class ApiError extends Error {
  status: number;
  constructor(status: number, message: string) {
    super(message);
    this.status = status;
  }
}

export async function api<T>(path: string, init?: { params?: Record<string, string>; body?: unknown; signal?: AbortSignal }): Promise<T> {
  const query = init?.params ? `?${new URLSearchParams(init.params)}` : '';
  const response = await fetch(`/api/${path}${query}`, {
    signal: init?.signal,
    ...(init?.body === undefined
      ? {}
      : { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify(init.body) }),
  });
  const data = await response.json().catch(() => ({}));
  if (!response.ok) {
    if (response.status === 401 && path !== 'login' && path !== 'me') window.dispatchEvent(new Event('bolap:logout'));
    throw new ApiError(response.status, data.message ?? '서버에 연결할 수 없습니다');
  }
  return data as T;
}

/** `params`가 있을 때만 조회. `run`이 바뀌면 같은 조건도 다시 조회한다 */
export function useReport(path: string, params: Record<string, string> | null, run = 0) {
  return useQuery({
    queryKey: ['report', path, params, run],
    queryFn: ({ signal }) => api<QueryResult>(`reports/${path}`, { params: params!, signal }),
    enabled: params !== null,
    gcTime: 0,
  });
}
