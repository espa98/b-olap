// 사용법: npm run etl -- daily | weekly | status | schedule
import { openSource, warehouseDir } from '../db/open.ts';
import { readManifest, runLoad, type Job } from './load.ts';
import { nextRun } from './schedule.ts';

const env = process.env;
const dir = warehouseDir(env);
const command = process.argv[2] ?? 'daily';

/** 개발 환경에서는 BOLAP_TODAY(yyyymmdd)로 기준 날짜를 바꿔 시험한다 (FR-ETL-13) */
const today = () => {
  const v = env.BOLAP_TODAY;
  if (!v) return new Date();
  if (!/^\d{8}$/.test(v)) throw new Error('BOLAP_TODAY 형식은 yyyymmdd');
  return new Date(+v.slice(0, 4), +v.slice(4, 6) - 1, +v.slice(6, 8), 2);
};

async function once(job: Job) {
  // 원천은 실행할 때마다 새로 연다(샘플 모드는 그날 기준으로 다시 만든다)
  const source = await openSource(env);
  try {
    const log = await runLoad({ source, dir, job, today: today() });
    console.log(`적재 완료(${job}) 기준일 ${log.asOf}`, log.loaded, log.reloaded.length ? `다시 받음: ${log.reloaded.join(', ')}` : '');
  } finally {
    await source.close();
  }
}

if (command === 'status') {
  console.log(readManifest(dir) ?? '아직 적재한 파일이 없습니다');
} else if (command === 'daily' || command === 'weekly') {
  await once(command);
} else if (command === 'schedule') {
  for (;;) {
    const next = nextRun(new Date());
    console.log(`다음 실행: ${next.job} ${next.at.toLocaleString('ko-KR')}`);
    await new Promise((resolve) => setTimeout(resolve, +next.at - Date.now()));
    // 실패해도 전날 파일로 조회는 계속되고 다음 시각에 다시 시도한다 (알림 메일은 아직 없음)
    await once(next.job).catch((error) => console.error(`적재 실패: ${(error as Error).message}`));
  }
} else {
  console.error('사용법: npm run etl -- daily | weekly | status | schedule');
  process.exitCode = 1;
}
