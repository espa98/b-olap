import { buildApp } from './app.ts';
import { openSource, warehouseDir } from './db/open.ts';
import { SAMPLE_PASSWORD } from './db/sample.ts';
import { openWarehouse } from './etl/warehouse.ts';
import { parseTrustProxy } from './proxy.ts';
import { openWebDb } from './webdb.ts';

const env = process.env;
const production = env.NODE_ENV === 'production';
const source = await openSource(env);
const kind = source.kind;
const webdb = openWebDb(env.BOLAP_WEBDB ?? 'data/web.sqlite');
const warehouse = openWarehouse(warehouseDir(env));
const trustProxy = parseTrustProxy(env.BOLAP_TRUST_PROXY);
const app = await buildApp(source, webdb, { secureCookie: production, logger: true, warehouse, trustProxy });
if (production && !trustProxy) app.log.warn('리버스 프록시 뒤에서 운영한다면 BOLAP_TRUST_PROXY에 프록시 IP를 적으세요');

const host = env.HOST ?? '127.0.0.1';
if (kind === 'sample' && host !== '127.0.0.1') throw new Error('sample 데이터는 127.0.0.1에서만 엽니다');
await app.listen({ port: Number(env.PORT ?? 3000), host });
if (kind === 'sample') console.log(`샘플 데이터 모드. 계정 hq / branch / staff, 비밀번호 ${SAMPLE_PASSWORD}`);
