// 조회 라우팅(계획서 6.4): 기간이 저장소 기준일 이전에서 끝나면 DuckDB, 그 뒤가 들어가면 업무 DB
import type { ScreenId } from '../shared/screens.ts';
import type { DataSource } from './db/source.ts';
import type { Warehouse } from './etl/warehouse.ts';

/** 화면별 설정. 현재고·주문처럼 당일 상태가 필요한 화면은 false */
export const SCREEN_ROUTING: Record<ScreenId, { duckdb: boolean }> = {
  bm151: { duckdb: true },
  bm152: { duckdb: true },
  bm651: { duckdb: true },
  bm654: { duckdb: true },
  bm659: { duckdb: true },
  bm661: { duckdb: true },
  bm660: { duckdb: true },
  bm551: { duckdb: false },
  bm571: { duckdb: false },
  bm573: { duckdb: false },
  bm560: { duckdb: false },
  bm561: { duckdb: false },
  bm1011: { duckdb: false },
  bm1012: { duckdb: false },
  bm1013: { duckdb: false },
  bm1014: { duckdb: false },
  bm1015: { duckdb: false },
  bm1016: { duckdb: false },
  bm1023: { duckdb: false },
  bm581: { duckdb: false },
  bm589: { duckdb: false },
  bm593: { duckdb: false },
  bm594: { duckdb: false },
  bm595: { duckdb: false },
  bm596: { duckdb: false },
  bm597: { duckdb: false },
  bm582: { duckdb: false },
  bm583: { duckdb: false },
  bm592: { duckdb: false },
  bm563: { duckdb: false },
  bm591: { duckdb: false },
  bm586: { duckdb: false },
  bm587: { duckdb: false },
  bm588: { duckdb: false },
  bm998: { duckdb: false },
  bm996: { duckdb: false },
  bm997: { duckdb: false },
  bm992: { duckdb: false },
  bm994: { duckdb: false },
  bm995: { duckdb: false },
  bm598: { duckdb: false },
  bm552: { duckdb: false },
  bm553: { duckdb: false },
  bm554: { duckdb: false },
  bm555: { duckdb: false },
  bm556: { duckdb: false },
  bm557: { duckdb: false },
  bm558: { duckdb: false },
  bm559: { duckdb: false },
  bm572: { duckdb: false },
  bm574: { duckdb: false },
  bm575: { duckdb: false },
};

export async function route(
  screen: ScreenId,
  params: { to: string },
  live: DataSource,
  warehouse: Warehouse | undefined,
  log: { warn(obj: unknown, message: string): void },
): Promise<{ source: DataSource; asOf?: string }> {
  if (!SCREEN_ROUTING[screen].duckdb || !warehouse) return { source: live };
  try {
    const stored = await warehouse.current();
    // 적재가 실패해 기준일이 오래되면 그만큼 업무 DB로 가는 조회가 늘어난다
    if (stored && params.to <= stored.asOf) return stored;
  } catch (error) {
    log.warn(error, '저장소를 열 수 없어 업무 DB에서 조회합니다');
  }
  return { source: live };
}
