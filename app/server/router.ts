// 조회 라우팅(계획서 6.4): 기간이 저장소 기준일 이전에서 끝나면 DuckDB, 그 뒤가 들어가면 업무 DB
import type { ScreenId } from '../shared/screens.ts';
import type { DataSource, Params } from './db/source.ts';
import type { Warehouse } from './etl/warehouse.ts';

/**
 * 화면별 설정. 현재고·주문처럼 당일 상태가 필요한 화면은 둘 다 false.
 * duckdb: 기간이 저장소 기준일 안에서 끝나면 저장소, 아니면 업무 DB.
 * split: 조회문마다 기준일까지는 저장소, 그 뒤는 업무 DB에서 읽어 이어 붙인다(FR-QRY-05).
 *        조회 결과를 키별로 더해 합치는 화면에만 켠다
 */
export const SCREEN_ROUTING: Record<ScreenId, { duckdb: boolean; split?: boolean }> = {
  // 베스트셀러(4단계): 판매수량은 분할 조회, 도서 정보는 업무 DB
  bm531: { duckdb: false, split: true },
  bm532: { duckdb: false, split: true },
  bm533: { duckdb: false, split: true },
  // 주문(4단계): 당일 상태가 필요해 업무 DB에서만
  bm166: { duckdb: false },
  bm167: { duckdb: false },
  bm168: { duckdb: false },
  bm981: { duckdb: false },
  bm982: { duckdb: false },
  bm983: { duckdb: false },
  bm985: { duckdb: false },
  bm986: { duckdb: false },
  bm987: { duckdb: false },
  bm811: { duckdb: false },
  bm851: { duckdb: false },
  bm852: { duckdb: false },
  bm853: { duckdb: false },
  bm854: { duckdb: false },
  // 거래처·공지(4단계): 기간이 없고 자료가 작다
  bm135: { duckdb: false },
  bm123: { duckdb: false },
  // 매입(2단계)
  // 반품. 351은 등록일자로도 조회해(저장소는 확정일자로 나눔) 업무 DB에서 읽는다
  bm351: { duckdb: false },
  bm355: { duckdb: false }, // 반품일자·전표번호로도 조회한다
  bm359: { duckdb: false }, // 재고·진열 테이블은 적재하지 않는다
  bm391: { duckdb: false }, // 351과 같이 등록일자 기준이 있다
  bm395: { duckdb: true },
  bm358: { duckdb: true },
  bm353: { duckdb: false }, // 분류 테이블은 적재하지 않는다
  bm352: { duckdb: true },
  bm354: { duckdb: true },
  bm356: { duckdb: true },
  bm357: { duckdb: true },
  // 재고현황: 현재고라 업무 DB에서만 읽는다
  bm951: { duckdb: false },
  bm952: { duckdb: false },
  bm953: { duckdb: false },
  bm957: { duckdb: false },
  bm954: { duckdb: false },
  bm955: { duckdb: false },
  bm956: { duckdb: false },
  bm923: { duckdb: false },
  bm931: { duckdb: false },
  bm977: { duckdb: false },
  // 재고추이: 2018년부터 누계라 업무 DB에서는 느리다. 기간이 저장소 기준일 안이면 저장소
  bm971: { duckdb: false, split: true },
  bm972: { duckdb: false, split: true },
  bm973: { duckdb: false, split: true },
  bm974: { duckdb: false, split: true },
  bm978: { duckdb: false },
  bm486: { duckdb: false }, // 예금 테이블은 적재하지 않는다
  bm487: { duckdb: false },
  bm488: { duckdb: false },
  // 특판 매출: 업무 DB(자료가 작다)
  bm410: { duckdb: false },
  bm415: { duckdb: false },
  bm450: { duckdb: false },
  bm419: { duckdb: false },
  bm423: { duckdb: false },
  bm713: { duckdb: false },
  bm7113: { duckdb: false },
  bm755: { duckdb: false },
  bm756: { duckdb: false },
  bm753: { duckdb: false },
  bm757: { duckdb: false },
  bm758: { duckdb: false },
  bm759: { duckdb: false },
  bm761: { duckdb: false },
  bm751: { duckdb: false },
  bm760: { duckdb: false },
  bm752: { duckdb: false },
  bm772: { duckdb: false },
  bm773: { duckdb: false },
  bm774: { duckdb: false },
  bm706: { duckdb: false },
  bm709: { duckdb: false },
  bm299: { duckdb: false }, // 391과 같이 업무 DB만
  bm2991: { duckdb: true },
  bm2992: { duckdb: false }, // 분류 테이블은 적재하지 않는다
  bm2993: { duckdb: true },
  bm2994: { duckdb: true },
  bm2995: { duckdb: true },
  bm451: { duckdb: false },
  bm452: { duckdb: false },
  bm459: { duckdb: false },
  bm460: { duckdb: false },
  bm461: { duckdb: false },
  bm453: { duckdb: false },
  bm454: { duckdb: false },
  bm455: { duckdb: false },
  bm456: { duckdb: false },
  bm457: { duckdb: false },
  bm458: { duckdb: false },
  bm251: { duckdb: true },
  bm291: { duckdb: true },
  bm295: { duckdb: true },
  bm258: { duckdb: true },
  bm253: { duckdb: false }, // 분류 테이블은 적재하지 않는다
  bm252: { duckdb: true },
  bm254: { duckdb: true },
  bm255: { duckdb: true },
  bm256: { duckdb: true },
  bm257: { duckdb: true },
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
  bm1011: { duckdb: false, split: true },
  bm1012: { duckdb: false, split: true },
  bm1013: { duckdb: false, split: true },
  bm1014: { duckdb: false, split: true },
  bm1015: { duckdb: false, split: true },
  bm1016: { duckdb: false, split: true },
  bm1023: { duckdb: false, split: true },
  bm581: { duckdb: false, split: true },
  bm589: { duckdb: false, split: true },
  bm593: { duckdb: false, split: true },
  bm594: { duckdb: false, split: true },
  bm595: { duckdb: false },
  bm596: { duckdb: false },
  bm597: { duckdb: false, split: true },
  // 회원 화면: 회원 테이블은 적재하지 않는다(결정 2026-12-23)
  bm191: { duckdb: false },
  bm192: { duckdb: false },
  bm193: { duckdb: false },
  bm194: { duckdb: false },
  bm195: { duckdb: false },
  bm196: { duckdb: false },
  bm197: { duckdb: false },
  bm153: { duckdb: false, split: true },
  // 판매만 저장소를 쓴다. 현재고·진열위치·매입·반품은 날짜 조건 이름이 달라 업무 DB에서 읽는다
  bm154: { duckdb: false, split: true },
  bm155: { duckdb: false, split: true },
  bm584: { duckdb: false, split: true },
  bm585: { duckdb: false },
  bm562: { duckdb: false, split: true },
  bm582: { duckdb: false, split: true },
  bm583: { duckdb: false, split: true },
  bm592: { duckdb: false, split: true },
  bm563: { duckdb: false, split: true },
  bm591: { duckdb: false, split: true },
  bm586: { duckdb: false, split: true },
  bm587: { duckdb: false, split: true },
  bm588: { duckdb: false, split: true },
  bm998: { duckdb: false, split: true },
  bm996: { duckdb: false, split: true },
  bm997: { duckdb: false, split: true },
  bm992: { duckdb: false, split: true },
  bm994: { duckdb: false, split: true },
  bm995: { duckdb: false, split: true },
  bm598: { duckdb: false, split: true },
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

const dayAfter = (ymd: string) =>
  new Date(Date.UTC(+ymd.slice(0, 4), +ymd.slice(4, 6) - 1, +ymd.slice(6, 8) + 1)).toISOString().slice(0, 10).replaceAll('-', '');

/**
 * 당일분처럼 짧은 구간은 지점 목록 조건을 붙여 (지점, 일자) 색인을 타게 한다. 개발DB에서 전 지점 당일 조회가
 * 6초(전체 읽기)에서 0.1초 아래로 줄었다. 긴 구간에는 붙이지 않는다(색인이 전체 읽기보다 느리다).
 * `branch`를 이미 조인한 조회에도 붙이지 않는다: 조인만으로 색인을 타고, 조건을 더하면 7초로 늘었다
 */
export const useBranchIndex = (sql: string) =>
  /\bjoin branch\b/.test(sql) ? sql : sql.replace(/\b(\w+)\.sale_date between :fromDate/g, '$1.branchcode in (select branchcode from branch) and $&');
const SHORT_DAYS = 31;
/**
 * 누계 조회(재고추이)는 입출 8종을 union한 뒤 결합한다. Oracle이 결합 조건을 union 안으로 밀어 넣으면
 * 자료가 없는 하루에도 8초가 걸려(개발DB) 막는다(0.5초). 긴 기간에 붙이면 거꾸로 30초를 넘는다
 */
const noPushPredicate = (sql: string) => sql.replace('select', 'select /*+ no_push_pred */');
const daysBetween = (from: string, to: string) => {
  const time = (s: string) => Date.UTC(+s.slice(0, 4), +s.slice(4, 6) - 1, +s.slice(6, 8));
  return (time(to) - time(from)) / 86_400_000 + 1;
};

/**
 * `:fromDate`~`:toDate` 조회를 기준일에서 나눈다. 두 결과는 **이어 붙이기만** 하므로 호출한 쪽에서 같은 키를 더해야 한다.
 * 날짜 조건이 없는 조회(이름·목표 등)는 업무 DB
 */
export function splitSource(live: DataSource, stored: DataSource, asOf: string) {
  const used = { stored: false, live: false };
  const fromLive = (sql: string, params: Params) => {
    used.live = true;
    const short = daysBetween(String(params.startDate ?? params.fromDate), String(params.toDate)) <= SHORT_DAYS;
    if (!short) return live.query(sql, params);
    return live.query(/:startDate\b/.test(sql) ? noPushPredicate(sql) : useBranchIndex(sql), params);
  };
  const fromStored = (sql: string, params: Params) => {
    used.stored = true;
    return stored.query(sql, params);
  };
  const source: DataSource = {
    ...live,
    storedUntil: asOf,
    async query(sql, params) {
      return (await source.parts!(sql, params)).flat();
    },
    async parts(sql, params) {
      const { fromDate, toDate } = params ?? {};
      if (!/:(fromDate|startDate)\b/.test(sql) || !fromDate || !toDate) return [await live.query(sql, params)];
      // 누계 조회(재고추이)는 :startDate부터 읽는다. :fromDate는 전재고를 가르는 기준일 뿐이라 나누지 않는다
      const lower = /:startDate\b/.test(sql) ? 'startDate' : 'fromDate';
      if (String(toDate) <= asOf) return [await fromStored(sql, params!)];
      if (String(params![lower]) > asOf) return [await fromLive(sql, params!)];
      const [old, recent] = await Promise.all([
        fromStored(sql, { ...params, toDate: asOf }),
        fromLive(sql, { ...params, [lower]: dayAfter(asOf) }),
      ]);
      return [old, recent];
    },
  };
  /** 실제로 읽은 곳 */
  const origin = () => (used.stored ? (used.live ? 'split' : 'duckdb') : 'live') as 'split' | 'duckdb' | 'live';
  return { source, origin };
}

export async function route(
  screen: ScreenId,
  params: { to?: string },
  live: DataSource,
  warehouse: Warehouse | undefined,
  log: { warn(obj: unknown, message: string): void },
): Promise<{ source: DataSource; asOf?: string; origin: () => 'split' | 'duckdb' | 'live' }> {
  const direct = { source: live, origin: () => 'live' as const };
  const { duckdb, split } = SCREEN_ROUTING[screen];
  if ((!duckdb && !split) || !warehouse) return direct;
  try {
    const stored = await warehouse.current();
    // 적재가 실패해 기준일이 오래되면 그만큼 업무 DB로 가는 조회가 늘어난다
    if (stored && split && stored.complete) return { ...splitSource(live, stored.source, stored.asOf), asOf: stored.asOf };
    // 새 테이블·컬럼이 없는 이전 파일은 다음 적재 전까지 쓰지 않는다
    if (stored && duckdb && stored.complete && params.to! <= stored.asOf) return { source: stored.source, asOf: stored.asOf, origin: () => 'duckdb' };
  } catch (error) {
    log.warn(error, '저장소를 열 수 없어 업무 DB에서 조회합니다');
  }
  return direct;
}
