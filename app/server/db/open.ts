// 환경 설정에 따라 업무 원천(실시간)을 연다. 서버와 적재 워커가 함께 쓴다.
import { sampleSetup } from './sample.ts';
import { duckDbSource, oracleSource, type DataSource } from './source.ts';

export async function openSource(env: NodeJS.ProcessEnv): Promise<DataSource> {
  const kind = env.BOLAP_SOURCE ?? 'sample';
  if (kind !== 'sample' && kind !== 'oracle') throw new Error(`BOLAP_SOURCE는 sample 또는 oracle: ${kind}`);
  // 샘플 계정의 비밀번호는 공개되어 있으므로 운영에서는 금지
  if (kind === 'sample' && env.NODE_ENV === 'production') {
    throw new Error('운영(NODE_ENV=production)에서는 sample 데이터를 쓸 수 없습니다');
  }
  return kind === 'oracle' ? oracleSource(env) : duckDbSource(sampleSetup());
}

export const warehouseDir = (env: NodeJS.ProcessEnv) => env.BOLAP_WAREHOUSE ?? 'data/warehouse';
