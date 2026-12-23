// 서버 쪽에서 저장소를 읽는다. current.json이 바뀌면 새 파일을 읽기 전용으로 연다.
import { join } from 'node:path';
import { DuckDBInstance } from '@duckdb/node-api';
import { duckQuery, type DataSource } from '../db/source.ts';
import { readManifest, type Manifest } from './load.ts';
import { TABLES } from './tables.ts';

export interface Warehouse {
  /** complete: 지금 코드의 적재 컬럼을 모두 가진 파일 */
  current(): Promise<{ source: DataSource; asOf: string; complete: boolean } | null>;
  close(): void;
}

interface Open {
  manifest: Manifest;
  source: DataSource;
  close(): void;
}

async function open(dir: string, manifest: Manifest): Promise<Open> {
  const instance = await DuckDBInstance.create(join(dir, manifest.file), { access_mode: 'READ_ONLY' });
  const connection = await instance.connect();
  const query = duckQuery(connection);
  const close = () => {
    connection.closeSync();
    instance.closeSync();
  };
  const source: DataSource = {
    kind: 'sample', // 조회에는 쓰이지 않는다
    rightTable: '"right"',
    query,
    stream: async (sql, params, onRows) => onRows(await query(sql, params)),
    close: async () => close(),
  };
  return { manifest, source, close };
}

export function openWarehouse(dir: string): Warehouse {
  let now: Open | undefined;
  let previous: Open | undefined; // 진행 중인 조회를 위해 한 세대 남긴다
  let opening: Promise<void> | undefined;

  return {
    async current() {
      const manifest = readManifest(dir);
      if (!manifest) return null;
      if (now?.manifest.file !== manifest.file) {
        opening ??= open(dir, manifest)
          .then((next) => {
            previous?.close();
            previous = now;
            now = next;
          })
          .finally(() => (opening = undefined));
        await opening;
      }
      const { columns } = now!.manifest;
      const complete = TABLES.every((t) => Object.keys(t.columns).every((c) => columns?.[t.name]?.includes(c)));
      return { source: now!.source, asOf: now!.manifest.asOf, complete };
    },
    close() {
      previous?.close();
      now?.close();
      now = previous = undefined;
    },
  };
}
