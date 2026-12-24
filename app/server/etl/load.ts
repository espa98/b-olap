// 적재 워커: 현재 파일을 복사해 새 파일에 반영 → 검증 → 통과하면 교체 (계획서 6.3, 6.6)
import { appendFileSync, closeSync, copyFileSync, existsSync, mkdirSync, openSync, readdirSync, readFileSync, renameSync, rmSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';
import { DuckDBDecimalValue, DuckDBInstance, type DuckDBAppender, type DuckDBConnection } from '@duckdb/node-api';
import type { Row } from '../../shared/screens.ts';
import { duckQuery, type DataSource, type Params } from '../db/source.ts';
import { TABLES, VIEWS, type ColumnType, type TableConfig } from './tables.ts';

export const RECENT_MONTHS = 3; // (제안)
export const PARQUET_KEEP = 7; // (제안)

export interface Manifest {
  file: string;
  asOf: string;
  builtAt: string;
  /** 테이블별 컬럼. 화면이 필요한 컬럼이 없는 파일(이전 버전)은 분할 조회에 쓰지 않는다 */
  columns?: Record<string, string[]>;
}

export interface RunLog {
  job: Job;
  asOf: string;
  started: string;
  finished?: string;
  ok: boolean;
  loaded: Record<string, number>; // 테이블별로 이번에 받은 행 수
  reloaded: string[]; // 주간 비교·이관 감지로 다시 받은 구간
  error?: string;
}

export type Job = 'daily' | 'weekly';

export interface LoadOptions {
  source: DataSource;
  dir: string;
  job?: Job;
  today?: Date;
  tables?: TableConfig[];
}

const SQL_TYPE: Record<ColumnType, string> = { text: 'varchar', int: 'bigint', money: 'decimal(18,2)', rate: 'decimal(9,4)' };

const ymd = (d: Date) => `${d.getFullYear()}${String(d.getMonth() + 1).padStart(2, '0')}${String(d.getDate()).padStart(2, '0')}`;
export const asOfFor = (today: Date) => ymd(new Date(today.getFullYear(), today.getMonth(), today.getDate() - 1));
const recentMonths = (asOf: string) =>
  Array.from({ length: RECENT_MONTHS }, (_, i) => ymd(new Date(+asOf.slice(0, 4), +asOf.slice(4, 6) - 1 - i, 1)).slice(0, 6));

export const readManifest = (dir: string): Manifest | null => readJson<Manifest>(join(dir, 'current.json'));

function readJson<T>(path: string): T | null {
  try {
    return JSON.parse(readFileSync(path, 'utf-8')) as T;
  } catch (error) {
    if ((error as NodeJS.ErrnoException).code === 'ENOENT') return null;
    throw error;
  }
}
function writeJson(path: string, value: unknown) {
  writeFileSync(`${path}.tmp`, JSON.stringify(value, null, 2));
  renameSync(`${path}.tmp`, path);
}

/** 동시 적재 1개(FR-ETL-08). 죽은 프로세스의 잠금은 치운다 */
function lock(dir: string): () => void {
  const path = join(dir, 'load.lock');
  const alive = (pid: number) => {
    try {
      process.kill(pid, 0);
      return true;
    } catch {
      return false;
    }
  };
  if (existsSync(path)) {
    const pid = Number(readFileSync(path, 'utf-8'));
    if (alive(pid)) throw new Error(`다른 적재가 실행 중입니다 (pid ${pid})`);
    rmSync(path, { force: true });
  }
  const handle = openSync(path, 'wx');
  writeFileSync(handle, String(process.pid));
  closeSync(handle);
  return () => rmSync(path, { force: true });
}

interface Unit {
  key: string;
  where: string; // 원천과 저장소에 같은 조건을 쓴다
  params: Params;
}

const clause = (where: string) => (where ? ` where ${where}` : '');

function allUnit(t: TableConfig, asOf: string): Unit {
  return t.dateColumn ? { key: 'all', where: `${t.dateColumn} <= :asOf`, params: { asOf } } : { key: 'all', where: '', params: {} };
}
function monthUnit(t: TableConfig, month: string, asOf: string): Unit {
  const d = t.dateColumn!;
  return {
    key: month,
    where: `${d} >= :monthFrom and ${d} <= :monthTo and ${d} <= :asOf`,
    params: { monthFrom: `${month}01`, monthTo: `${month}31`, asOf },
  };
}

/** 원천에서 읽을 곳 */
const origin = (t: TableConfig) => t.sourceSql ?? t.name;

async function months(query: DataSource['query'], t: TableConfig, asOf: string): Promise<string[]> {
  const rows = await query(
    `select distinct substr(${t.dateColumn}, 1, 6) as m from ${origin(t)} where ${t.dateColumn} <= :asOf`,
    { asOf },
  );
  return rows.map((r) => String(r.m)).sort();
}

/** 월·지점별 행 수와 금액 합계. 일자가 없는 테이블은 행 수만. since를 주면 그 일자부터만 */
async function summary(query: DataSource['query'], t: TableConfig, asOf: string, since?: string, from = t.name): Promise<Map<string, string>> {
  const sums = (t.sums ?? []).map((c, i) => `sum(${c}) as s${i}`);
  const keys = t.dateColumn ? [`substr(${t.dateColumn}, 1, 6)`, ...(t.branchColumn ? [t.branchColumn] : [])] : [];
  const select = [...keys.map((k, i) => `${k} as k${i}`), 'count(*) as n', ...sums].join(', ');
  const unit = allUnit(t, asOf);
  const where = since ? `${unit.where} and ${t.dateColumn} >= :since` : unit.where;
  const rows = await query(`select ${select} from ${from}${clause(where)}${keys.length ? ` group by ${keys.join(', ')}` : ''}`, {
    ...unit.params,
    ...(since ? { since } : {}),
  });
  return new Map(
    rows.map((r) => [
      keys.map((_, i) => r[`k${i}`]).join('/'),
      [Number(r.n), ...sums.map((_, i) => Number(r[`s${i}`] ?? 0))].join(','),
    ]),
  );
}
const differing = (a: Map<string, string>, b: Map<string, string>) =>
  [...new Set([...a.keys(), ...b.keys()])].filter((k) => a.get(k) !== b.get(k));

function append(appender: DuckDBAppender, columns: [string, ColumnType][], rows: Row[]) {
  for (const row of rows) {
    for (const [name, type] of columns) {
      const v = row[name];
      if (v === null || v === undefined) appender.appendNull();
      else if (type === 'text') appender.appendVarchar(String(v));
      else if (type === 'int') appender.appendBigInt(BigInt(Math.trunc(Number(v))));
      else {
        const [width, scale] = type === 'money' ? [18, 2] : [9, 4];
        appender.appendDecimal(new DuckDBDecimalValue(BigInt(Math.round(Number(v) * 10 ** scale)), width, scale));
      }
    }
    appender.endRow();
  }
}

/** 한 구간을 지우고 다시 받는다. 한 트랜잭션이라 중간에 끊기면 그 구간은 처음부터 */
async function loadUnit(source: DataSource, db: DuckDBConnection, t: TableConfig, unit: Unit, job: Job): Promise<number> {
  const columns = Object.entries(t.columns);
  const names = columns.map(([n]) => n).join(', ');
  const local = duckQuery(db);
  let count = 0;
  await db.run('begin transaction');
  try {
    await local(`delete from ${t.name}${clause(unit.where)}`, unit.params);
    const appender = await db.createAppender(t.name);
    await source.stream(`select ${names} from ${origin(t)}${clause(unit.where)}`, unit.params, async (rows) => {
      append(appender, columns, rows);
      count += rows.length;
    });
    appender.closeSync();
    await local('insert into _load values (:t, :u)', { t: t.name, u: `${job}:${unit.key}` });
    await db.run('commit');
  } catch (error) {
    await db.run('rollback');
    throw error;
  }
  return count;
}

const probe = async (query: DataSource['query'], t: TableConfig, asOf: string) => {
  const [r] = await query(`select count(*) as n, max(${t.dateColumn}) as d from ${t.name} where ${t.dateColumn} <= :asOf`, { asOf });
  return { n: Number(r.n), max: String(r.d ?? '') };
};

/** 주간 비교: 월·지점 합계가 다른 월만 다시 받는다. `skip`은 이미 다시 받은 월 */
async function reloadChanged(
  source: DataSource, local: DataSource['query'], t: TableConfig, asOf: string,
  run: (unit: Unit) => Promise<void>, log: RunLog, skip = new Set<string>(),
) {
  const changed = differing(await summary(source.query, t, asOf, undefined, origin(t)), await summary(local, t, asOf));
  for (const m of new Set(changed.map((k) => k.split('/')[0]).filter((m) => !skip.has(m)))) {
    await run(monthUnit(t, m, asOf));
    log.reloaded.push(`${t.name}:${m}`);
  }
}

async function loadTable(source: DataSource, db: DuckDBConnection, t: TableConfig, asOf: string, job: Job, initial: boolean, log: RunLog) {
  const local = duckQuery(db);
  const done = new Set((await local('select unit from _load where tbl = :t', { t: t.name })).map((r) => String(r.unit)));
  const run = async (unit: Unit) => {
    if (done.has(`${job}:${unit.key}`)) return;
    log.loaded[t.name] = (log.loaded[t.name] ?? 0) + (await loadUnit(source, db, t, unit, job));
  };
  log.loaded[t.name] ??= 0;

  if (t.mode === 'full') return run(allUnit(t, asOf));

  // 새로 만드는 파일: 월 단위로 전 기간 (중단되면 끝난 월은 건너뜀)
  if (initial) {
    for (const m of await months(source.query, t, asOf)) await run(monthUnit(t, m, asOf));
    return;
  }

  if (t.mode === 'monthly') {
    for (const m of recentMonths(asOf).reverse()) await run(monthUnit(t, m, asOf));
    if (job === 'weekly') await reloadChanged(source, local, t, asOf, run, log, new Set(recentMonths(asOf)));
    return;
  }

  // archive: 매일은 행 수·최대 일자만 확인 (FR-ETL-12), 합계 비교는 주간 작업
  const theirs = await probe(source.query, t, asOf);
  const ours = await probe(local, t, asOf);
  if (theirs.n !== ours.n || theirs.max !== ours.max) {
    await run({ key: `after:${ours.max}`, where: `${t.dateColumn} > :max and ${t.dateColumn} <= :asOf`, params: { max: ours.max, asOf } });
    log.reloaded.push(`${t.name}:${ours.max} 이후`);
    if ((await probe(local, t, asOf)).n !== theirs.n) {
      await run(allUnit(t, asOf)); // 새 기간만으로 안 맞으면 전체를 다시 받는다
      log.reloaded.push(`${t.name}:전체`);
    }
  }
  if (job === 'weekly') await reloadChanged(source, local, t, asOf, run, log);
}

/** 적재 검증. 다르면 차이를 설명하는 문자열, 같으면 null. 비교 범위는 계획서 6.6 */
async function verify(
  source: DataSource, local: DataSource['query'], t: TableConfig, asOf: string, job: Job, initial: boolean,
): Promise<string | null> {
  const compare = async (since?: string) => {
    const diff = differing(await summary(source.query, t, asOf, since, origin(t)), await summary(local, t, asOf, since));
    return diff.length ? `${t.name}: ${diff.slice(0, 3).join(', ') || '행 수'}` : null;
  };
  if (initial || job === 'weekly' || t.mode === 'full') return compare();
  // 월 단위: 다시 받은 최근 월만. 오래된 월의 수정은 주간 비교가 반영한다
  if (t.mode === 'monthly') return compare(`${recentMonths(asOf).at(-1)}01`);

  // 이전 자료: 전 기간은 행 수·최대 일자만, 이번에 새로 받은 기간이 있으면 그 기간의 합계
  const theirs = await probe(source.query, t, asOf);
  const ours = await probe(local, t, asOf);
  if (theirs.n !== ours.n || theirs.max !== ours.max) return `${t.name}: 행 수 ${theirs.n}/${ours.n}, 최대 일자 ${theirs.max}/${ours.max}`;
  const units = (await local('select unit from _load where tbl = :t', { t: t.name })).map((r) => String(r.unit));
  if (units.includes(`${job}:all`)) return compare();
  const after = units.find((u) => u.startsWith(`${job}:after:`))?.split(':')[2];
  if (after === undefined) return null;
  return compare(after ? String(Number(after) + 1) : undefined);
}

function backupParquet(dir: string, asOf: string) {
  const root = join(dir, 'parquet');
  const folder = join(root, `${asOf}-${Date.now()}`);
  mkdirSync(folder, { recursive: true });
  const prune = () => {
    for (const old of readdirSync(root).sort().slice(0, -PARQUET_KEEP)) rmSync(join(root, old), { recursive: true, force: true });
  };
  return { folder, prune };
}

export async function runLoad({ source, dir, job = 'daily', today = new Date(), tables = TABLES }: LoadOptions): Promise<RunLog> {
  mkdirSync(dir, { recursive: true });
  const unlock = lock(dir);
  const asOf = asOfFor(today);
  const log: RunLog = { job, asOf, started: new Date().toISOString(), ok: false, loaded: {}, reloaded: [] };
  const buildingPath = join(dir, 'building.json');
  let instance: DuckDBInstance | undefined;
  let db: DuckDBConnection | undefined;
  const close = () => {
    db?.closeSync();
    instance?.closeSync();
    db = instance = undefined;
  };

  try {
    const current = readManifest(dir);
    // fresh: 이 파일에서 처음 만드는 테이블. 이어받을 때도 전 기간 적재를 유지한다
    let building = readJson<{ file: string; asOf: string; job: Job; initial: boolean; fresh: string[] }>(buildingPath);
    if (building && (building.asOf !== asOf || building.job !== job || !existsSync(join(dir, building.file)))) {
      rmSync(join(dir, building.file), { force: true });
      building = null;
    }
    if (!building) {
      building = { file: `bolap-${asOf}-${Date.now()}.duckdb`, asOf, job, initial: !current, fresh: [] };
      if (current) copyFileSync(join(dir, current.file), join(dir, building.file));
      writeJson(buildingPath, building);
    }
    instance = await DuckDBInstance.create(join(dir, building.file));
    db = await instance.connect();
    await db.run('create table if not exists _load (tbl varchar, unit varchar)');
    // 이전 파일에서 복사된 진행 기록은 다른 날짜의 것이므로 처음 만들 때 비운다
    await db.run('create table if not exists _meta (file varchar)');
    const local = duckQuery(db);
    if (!(await local('select file from _meta where file = :f', { f: building.file })).length) {
      await db.run('delete from _load');
      await db.run('delete from _meta');
      await local('insert into _meta values (:f)', { f: building.file });
    }

    for (const v of VIEWS) await db.run(`drop view if exists ${v.name}`);

    for (const t of tables) {
      const columns = Object.entries(t.columns).map(([n, type]) => `${n} ${SQL_TYPE[type]}`);
      const have = (await local('select column_name as c from information_schema.columns where table_name = :t', { t: t.name })).map((r) => String(r.c));
      // 적재 컬럼이 바뀐 테이블은 버리고 처음부터 받는다
      const outdated = have.length > 0 && Object.keys(t.columns).some((c) => !have.includes(c));
      if (outdated) {
        await db.run(`drop table ${t.name}`);
        await local('delete from _load where tbl = :t', { t: t.name });
      }
      const existed = have.length > 0 && !outdated;
      await db.run(`create table if not exists ${t.name} (${columns.join(', ')})`);
      if (!existed && !building.fresh.includes(t.name)) {
        building.fresh.push(t.name);
        writeJson(buildingPath, building);
      }
      const initial = building.initial || building.fresh.includes(t.name);
      await loadTable(source, db, t, asOf, job, initial, log);
    }

    // 검증(FR-VAL-04): 허용 오차 0
    const problems: string[] = [];
    for (const t of tables) {
      const problem = await verify(source, local, t, asOf, job, building.initial || building.fresh.includes(t.name));
      if (problem) problems.push(problem);
    }
    if (problems.length) {
      close();
      rmSync(join(dir, building.file), { force: true }); // 다음 실행은 처음부터
      rmSync(buildingPath, { force: true });
      throw new Error(`검증 불일치 — ${problems.join(' / ')}`);
    }

    for (const v of VIEWS) {
      if (v.tables.every((n) => tables.some((t) => t.name === n))) {
        await db.run(`create or replace view ${v.name} as select * from ${v.tables[0]} union all select * from ${v.tables[1]}`);
      }
    }
    const parquet = backupParquet(dir, asOf);
    for (const t of tables) {
      await db.run(`copy ${t.name} to '${join(parquet.folder, `${t.name}.parquet`).replaceAll("'", "''")}' (format parquet)`);
    }
    parquet.prune();
    await db.run('checkpoint');
    close();

    const columns = Object.fromEntries(tables.map((t) => [t.name, Object.keys(t.columns)]));
    writeJson(join(dir, 'current.json'), { file: building.file, asOf, builtAt: new Date().toISOString(), columns } satisfies Manifest);
    rmSync(buildingPath, { force: true });
    // 지금 파일과 직전 파일만 남긴다. 서버가 아직 열고 있으면 다음에 지운다
    const keep = new Set([building.file, current?.file]);
    for (const name of readdirSync(dir).filter((n) => /^bolap-.*\.duckdb(\.wal)?$/.test(n))) {
      if (!keep.has(name.replace(/\.wal$/, ''))) {
        try {
          rmSync(join(dir, name), { force: true });
        } catch {
          /* 사용 중 */
        }
      }
    }
    log.ok = true;
    return log;
  } catch (error) {
    log.error = (error as Error).message;
    throw error;
  } finally {
    close();
    log.finished = new Date().toISOString();
    appendFileSync(join(dir, 'runs.jsonl'), JSON.stringify(log) + '\n');
    unlock();
  }
}
