// 조회 정의의 공통 부분: 조건 검증, 지점 조건, 정의 함수
import { z } from 'zod';
import { ALL_BRANCHES, type Row, type ScreenId } from '../shared/screens.ts';
import { HttpError, type User } from './auth.ts';
import type { DataSource, Params } from './db/source.ts';

export const MAX_DAYS = 366; // (제안) 화면별 조회 기간 상한

export const date = z.string().regex(/^\d{8}$/, '날짜 형식은 yyyymmdd').refine((s) => !Number.isNaN(toTime(s)), '없는 날짜입니다');
function toTime(s: string) {
  const d = new Date(Date.UTC(+s.slice(0, 4), +s.slice(4, 6) - 1, +s.slice(6, 8)));
  return d.getUTCMonth() === +s.slice(4, 6) - 1 ? d.getTime() : NaN;
}
export const code = z.string().regex(/^\w{1,20}$/);
export const text = z.string().max(50).default('');
/** 출판사코드. 상품·출판사 정보가 없는 판매는 '-'로 묶는다 */
export const pubCode = z.union([code, z.literal('-')]);

export function period<T extends z.ZodRawShape>(shape: T) {
  return z.object({ from: date, to: date, ...shape }).superRefine((v, ctx) => {
    const { from, to } = v as unknown as { from: string; to: string };
    if (from > to) ctx.addIssue({ code: 'custom', message: '판매일자를 확인하세요' });
    else if ((toTime(to) - toTime(from)) / 86_400_000 >= MAX_DAYS) {
      ctx.addIssue({ code: 'custom', message: `이 화면은 최대 ${MAX_DAYS}일까지 조회할 수 있습니다` });
    }
  });
}

/** 지점 조건. "전 지점"(200)이면 지점으로 거르지 않는다(담당자 확인 2026-12-23) */
export const branchCond = (branch: string, col = 'branchcode') => (branch === ALL_BRANCHES ? '' : `${col} = :branchCode and `);
export interface Report {
  screen: ScreenId;
  params: z.ZodType;
  run(source: DataSource, user: User, params: any): Promise<Row[]>;
}

export const define = <S extends z.ZodType>(screen: ScreenId, params: S, run: (source: DataSource, user: User, p: z.infer<S>) => Promise<Row[]>): Report => ({
  screen, params, run,
});

export const base = (p: { from: string; to: string }): Params => ({ fromDate: p.from, toDate: p.to });

/** 지점을 열로 펼칠 때의 허용 지점과 열(uBM653, uBM656) */
export function pivotBranches(user: User) {
  const allowed = user.branches.map((b) => b.code).filter((c) => c !== ALL_BRANCHES);
  if (!allowed.length) throw new HttpError(403, '조회할 수 있는 지점이 없습니다');
  return { allowed, columns: user.operating.map((b) => b.code).filter((c) => c !== ALL_BRANCHES) };
}
/**
 * 지점 피벗: 행 키가 같은 세로 행을 모아 `b<지점코드>` 열로 펼친다.
 * 열은 `columns`(운영 중인 지점 전체)이고, 허용되지 않은 지점의 값은 null로 가린다(담당자 확인).
 * 허용 지점의 자료가 하나도 없는 행은 뺀다(다른 지점에만 팔린 상품이 있다는 사실도 숨김).
 */
export function pivotByBranch(long: Row[], columns: string[], allowed: string[], keys: string[]): Row[] {
  const out = new Map<string, Row>();
  const branches = allowed;
  for (const { branchcode, ea, ...rest } of long) {
    if (!branches.includes(String(branchcode))) continue;
    const key = JSON.stringify(keys.map((k) => rest[k]));
    let row = out.get(key);
    if (!row) {
      row = { ...rest, ...Object.fromEntries(columns.map((b) => [`b${b}`, allowed.includes(b) ? 0 : null])) };
      out.set(key, row);
    }
    row[`b${branchcode}`] = Number(row[`b${branchcode}`]) + Number(ea);
  }
  return [...out.values()];
}
