// 사용법: node src/cli.ts [유닛 ...]   (유닛을 안 주면 시범 화면 3개와 상세 팝업)
import { mkdirSync, writeFileSync } from 'node:fs';
import { join, resolve } from 'node:path';
import { toMarkdown } from './report.ts';
import { extractSpec } from './spec.ts';

const PILOT = ['uBM659', 'uBM151', 'uBM651'];

const root = resolve(import.meta.dirname, '../../..');
const srcDir = join(root, 'SourceFiles');
const outDir = join(root, 'Specs');

const queue = process.argv.length > 2 ? process.argv.slice(2) : [...PILOT];
mkdirSync(outDir, { recursive: true });

// 팝업은 발견하는 대로 큐에 더한다
for (let i = 0; i < queue.length; i++) {
  const spec = extractSpec(srcDir, queue[i]);
  for (const x of spec.interactions) {
    if (x.action === 'popup' && x.target && !queue.includes(x.target)) queue.push(x.target);
  }
  writeFileSync(join(outDir, `${spec.unit}.json`), JSON.stringify(spec, null, 2) + '\n');
  writeFileSync(join(outDir, `${spec.unit}.md`), toMarkdown(spec));
  console.log(
    `${spec.unit}  ${spec.title}  조건 ${spec.conditions.length} · 그리드 ${spec.grids.length} · 쿼리 ${spec.queries.length} · 점검 ${spec.warnings.length}`,
  );
}
