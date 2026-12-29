// Home 요약 화면의 기간과 열
import type { Row } from './screens.ts';

/** 화면의 열 묶음: [항목, 머리글] */
export const HOME_GROUPS = [
  { title: '수불현황', columns: [['buy', '매입금액'], ['ret', '반품확정금액'], ['paid', '지불금액']] },
  { title: '판매현황', columns: [['list', '정가판매금액'], ['sale', '실제판매금액'], ['discount', '할인금액']] },
  { title: '회원현황', columns: [['joined', '신규가입자'], ['users', '사용자수'], ['saved', '적립금액'], ['used', '사용적립금']] },
] as const;
export const HOME_FIELDS = HOME_GROUPS.flatMap((g) => g.columns.map(([field]) => field));
export interface HomeResult {
  from: string;
  to: string;
  rows: Row[];
  total: Row;
}
export type HomeUnit = 'day' | 'week' | 'month' | 'quarter';

/** 기준일(yyyymmdd)이 속한 기간의 첫날부터 기준일까지. 주는 월요일부터 */
export function homeRange(unit: HomeUnit, date: string): { from: string; to: string } {
  const [y, m, d] = [+date.slice(0, 4), +date.slice(4, 6) - 1, +date.slice(6, 8)];
  const weekday = new Date(Date.UTC(y, m, d)).getUTCDay();
  const start = {
    day: Date.UTC(y, m, d),
    week: Date.UTC(y, m, d - ((weekday + 6) % 7)),
    month: Date.UTC(y, m, 1),
    quarter: Date.UTC(y, m - (m % 3), 1),
  }[unit];
  return { from: new Date(start).toISOString().slice(0, 10).replaceAll('-', ''), to: date };
}
