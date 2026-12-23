// 조회 정의의 공통 부분: 조건 검증, 지점 조건, 정의 함수
import { z } from 'zod';
import { ALL_BRANCHES, type Row, type ScreenId } from '../shared/screens.ts';
import type { User } from './auth.ts';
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
