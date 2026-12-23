// 엑셀 저장: 감사 로그를 남긴 뒤(권한이 없으면 서버가 거부) 만든다. 라이브러리는 커서 이때 불러온다
import type { Workbook } from 'exceljs';
import type { ScreenId } from '../../shared/screens.ts';
import { api } from './api.ts';

export async function saveExcel(
  log: { screen: ScreenId; rows: number; condition: string },
  name: string,
  build: (x: typeof import('./excel.ts')) => Workbook,
) {
  await api('audit', { body: { event: 'excel', ...log, condition: log.condition.slice(0, 300) } });
  const x = await import('./excel.ts');
  await x.download(build(x), name);
}
