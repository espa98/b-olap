// 매일 02:00 적재, 토요일 04:00 주간 비교 (FR-ETL-03·04)
import type { Job } from './load.ts';

export function nextRun(now: Date): { at: Date; job: Job } {
  const candidates: { at: Date; job: Job }[] = [];
  for (let add = 0; add <= 7; add++) {
    const day = (hour: number) => new Date(now.getFullYear(), now.getMonth(), now.getDate() + add, hour);
    candidates.push({ at: day(2), job: 'daily' });
    if (day(4).getDay() === 6) candidates.push({ at: day(4), job: 'weekly' });
  }
  return candidates.filter((c) => c.at > now).sort((a, b) => +a.at - +b.at)[0];
}
