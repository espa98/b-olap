// 데이터 원천. SQL은 `:이름` 바인드 변수를 쓰는 표준 SQL 하나를 양쪽에 쓴다.
import type { DuckDBConnection } from '@duckdb/node-api';
import type { Row } from '../../shared/screens.ts';

export type Params = Record<string, string | number>;

export interface DataSource {
  kind: 'sample' | 'oracle';
  /** `right`는 DuckDB에서 예약어, Oracle에서는 따옴표 없이 써야 한다 */
  rightTable: string;
  query(sql: string, params?: Params): Promise<Row[]>;
  /** 분할 조회에만 있음: 저장소와 당일의 결과를 따로 돌려준다(한쪽만 읽으면 하나) */
  parts?(sql: string, params?: Params): Promise<Row[][]>;
  /** 분할 조회에만 있음: 저장소 기준일. toDate를 이 날로 주면 저장소만 읽는다 */
  storedUntil?: string;
  /** 적재용: 결과를 나눠 읽는다 */
  stream(sql: string, params: Params, onRows: (rows: Row[]) => Promise<void>): Promise<void>;
  /** 샘플 원천에만 있음(시험에서 원천 자료를 바꿀 때) */
  exec?(sql: string): Promise<void>;
  close(): Promise<void>;
}

const used = (sql: string, params: Params): Params =>
  Object.fromEntries(Object.entries(params).filter(([k]) => new RegExp(`:${k}\\b`).test(sql)));

const plain = (rows: Record<string, unknown>[]): Row[] =>
  rows.map((r) =>
    Object.fromEntries(
      Object.entries(r).map(([k, v]) => [k.toLowerCase(), typeof v === 'bigint' ? Number(v) : (v as string | number | null)]),
    ),
  );

export const BATCH = 5000;

/** DuckDB 연결 위의 조회(샘플 원천과 저장소가 함께 씀) */
export function duckQuery(connection: DuckDBConnection) {
  return async (sql: string, params: Params = {}): Promise<Row[]> => {
    const bound = used(sql, params);
    const text = sql.replace(/(?<![:\w]):([A-Za-z]\w*)/g, '$$$1');
    const reader = await connection.runAndReadAll(text, Object.keys(bound).length ? bound : undefined);
    return plain(reader.getRowObjectsJS() as Record<string, unknown>[]);
  };
}

export async function duckDbSource(setup: (run: (sql: string) => Promise<void>) => Promise<void>): Promise<DataSource> {
  const { DuckDBInstance } = await import('@duckdb/node-api');
  const connection = await (await DuckDBInstance.create(':memory:')).connect();
  const exec = async (sql: string) => void (await connection.run(sql));
  // DuckDB 2.0.1: 정수 집계를 좁은 타입으로 줄이다가 변환 오류가 나는 조회가 있다(uBM253_1)
  await exec("set disabled_optimizers = 'compressed_materialization'");
  await setup(exec);
  const query = duckQuery(connection);
  return {
    kind: 'sample',
    rightTable: '"right"',
    query,
    async stream(sql, params, onRows) {
      const rows = await query(sql, params);
      for (let i = 0; i < rows.length; i += BATCH) await onRows(rows.slice(i, i + BATCH));
    },
    exec,
    async close() {
      connection.closeSync();
    },
  };
}

/** Oracle 11g는 Thin 모드로 접속할 수 없어 `BOLAP_ORACLE_CLIENT`(Instant Client 폴더)가 필요하다. */
export async function oracleSource(env: NodeJS.ProcessEnv): Promise<DataSource> {
  const { default: oracledb } = await import('oracledb');
  const { BOLAP_ORACLE_USER: user, BOLAP_ORACLE_PASSWORD: password, BOLAP_ORACLE_CONNECT: connectString } = env;
  if (!user || !password || !connectString) throw new Error('BOLAP_ORACLE_USER / PASSWORD / CONNECT 가 필요합니다');
  if (env.BOLAP_ORACLE_CLIENT) oracledb.initOracleClient({ libDir: env.BOLAP_ORACLE_CLIENT });
  const pool = await oracledb.createPool({ user, password, connectString, poolMin: 1, poolMax: 10 });
  return {
    kind: 'oracle',
    rightTable: 'right',
    async query(sql, params = {}) {
      const connection = await pool.getConnection();
      try {
        connection.callTimeout = 30_000;
        const result = await connection.execute<Record<string, unknown>>(sql, used(sql, params), {
          outFormat: oracledb.OUT_FORMAT_OBJECT,
        });
        return plain(result.rows ?? []);
      } finally {
        await connection.close();
      }
    },
    async stream(sql, params, onRows) {
      const connection = await pool.getConnection();
      try {
        connection.callTimeout = 0; // 적재는 오래 걸릴 수 있다
        const result = await connection.execute<Record<string, unknown>>(sql, used(sql, params), {
          outFormat: oracledb.OUT_FORMAT_OBJECT,
          resultSet: true,
          fetchArraySize: BATCH,
        });
        const set = result.resultSet!;
        try {
          for (let rows = await set.getRows(BATCH); rows.length; rows = await set.getRows(BATCH)) await onRows(plain(rows));
        } finally {
          await set.close();
        }
      } finally {
        await connection.close();
      }
    },
    close: () => pool.close(5),
  };
}
