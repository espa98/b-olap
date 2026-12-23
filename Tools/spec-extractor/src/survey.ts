// 176개 화면 전체에 추출 도구를 돌려 안 되는 유형을 센다.  node src/survey.ts
import { mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { join, resolve } from 'node:path';
import { parseProcs, textOf, tokenizePascal, type Stmt } from './pascal.ts';
import { readSource } from './source.ts';
import { extractSpec, type Spec } from './spec.ts';

const root = resolve(import.meta.dirname, '../../..');
const srcDir = join(root, 'SourceFiles');
const outDir = join(root, 'Specs');

export const ISSUES = {
  // 막힘: 명세의 핵심(쿼리·그리드)이 없음
  crash: ['막힘', '도구가 오류로 중단'],
  noQuery: ['막힘', '조회 SQL을 하나도 못 찾음'],
  noGrid: ['막힘', '화면에 TAdvStringGrid가 없음'],
  noValues: ['막힘', '쿼리는 찾았지만 어느 그리드에도 값이 연결되지 않음'],
  // 수작업: 결과가 있지만 틀리거나 빠짐
  lostSql: ['수작업', '원본의 select 문이 명세에 빠짐'],
  loopSql: ['수작업', '반복문 안에서 SQL을 조립'],
  dynamicSql: ['수작업', '값이 아닌 SQL 구조를 변수로 끼워 넣음'],
  unlinked: ['수작업', '일부 쿼리가 어느 그리드에 쓰이는지 모름'],
  missingCols: ['수작업', '값을 못 찾은 열이 있음'],
  dynamicCols: ['수작업', '실행 중에 열이 늘어남(지점·일·월이 열)'],
  // 보완: 규칙을 더하면 자동화할 수 있거나 손이 조금 가는 것
  runtimeTitle: ['보완', '열은 고정이고 제목만 실행 중에 바뀜'],
  emptyTitles: ['보완', '제목 없는 열이 있음(요약 그리드 등)'],
  outerJoin: ['보완', '`(+)` 외부 조인'],
  dateFunc: ['보완', '`TO_DATE`·`TO_CHAR`·`ROWNUM`'],
  longParam: ['보완', '바인드 변수 원본이 복잡한 식'],
  noLabel: ['보완', '라벨 없는 검색 조건'],
  noConditions: ['보완', '검색 조건을 못 찾음'],
} as const;
type Key = keyof typeof ISSUES;

interface Screen {
  group: string;
  progId: string;
  menu: string;
  unit: string;
  level: string;
  popups: string[];
}

function screenList(): Screen[] {
  const plan = readFileSync(join(root, 'Docs/B-OLAP 조회화면 웹 전환 계획서.md'), 'utf-8');
  const out: Screen[] = [];
  for (const line of plan.slice(plan.indexOf('## 부록 A')).split('\n')) {
    const c = line.split('|').map((x) => x.trim());
    const unit = c[4]?.match(/^`(\w+)`$/)?.[1];
    if (!unit) continue;
    out.push({ group: c[1], progId: c[2], menu: c[3], unit, level: c[7], popups: c[8].match(/uBM\w+/g) ?? [] });
  }
  return out;
}

/** 도구의 결과와 별개로 원본 코드를 검사한다 */
function sourceFacts(pas: string) {
  let loopSql = false;
  let dynamicCols = false;
  let runtimeTitle = false;
  const visit = (s: Stmt, inLoop: boolean): void => {
    if (s.k === 'block') return s.body.forEach((c) => visit(c, inLoop));
    if (s.k === 'if') {
      visit(s.then, inLoop);
      if (s.else) visit(s.else, inLoop);
      return;
    }
    if (s.k === 'simple') {
      const text = textOf(pas, s.toks);
      if (inLoop && /^(SQLText\d*|ssql)\s*:=|\bSQL\.Add\b/i.test(text)) loopSql = true;
      if (/ColCount\s*:=.*(RecordCount|RecordCnt)|\bAddColumn\b/i.test(text)) dynamicCols = true;
      // 머리글 행에 입력값·계산값을 넣는 경우
      const h = text.match(/^(?:grd\w+\.)?Cells\[\s*\d+\s*,\s*[01]\s*\]\s*:=\s*(.*)/i);
      if (h && !/^'[^']*'$/.test(h[1]) && !/FieldByName|IntToStr\(i/i.test(h[1]) && /\.Text|\.Value|Copy\(|OwnerName|FormatFloat/i.test(h[1])) runtimeTitle = true;
      return;
    }
    visit(s.body, inLoop || s.k === 'for' || s.k === 'while');
  };
  // FormCreate의 고정 머리글과 엑셀용 처리기는 제외
  for (const p of parseProcs(pas)) if (!/^(FormCreate|AdvGridExcel)/i.test(p.name)) visit(p.body, false);
  return { loopSql, dynamicCols, runtimeTitle };
}

/** 원본의 select 리터럴 가운데 어느 쿼리에도 들어가지 않은 것의 수 */
function lostSelects(pas: string, spec: Spec): number {
  const norm = (x: string) => x.replace(/'|\s+/g, '').toLowerCase();
  const captured = norm(spec.queries.map((q) => q.fragments.map((f) => f.sql).join('')).join('|'));
  return tokenizePascal(pas).filter((t) => t.t === 'str' && /\bselect\s/i.test(t.v) && !captured.includes(norm(t.v).slice(0, 20))).length;
}

function classify(unit: string): { issues: Map<Key, string>; spec?: Spec } {
  const issues = new Map<Key, string>();
  let spec: Spec;
  let pas: string;
  try {
    pas = readSource(srcDir, unit, 'pas');
    spec = extractSpec(srcDir, unit);
  } catch (e) {
    issues.set('crash', e instanceof Error ? e.message.slice(0, 120) : String(e));
    return { issues };
  }
  const data = spec.queries.filter((q) => !q.lookupFor && !q.auxiliary);
  const facts = sourceFacts(pas);

  if (!spec.queries.some((q) => !q.lookupFor)) issues.set('noQuery', '');
  if (!spec.grids.length) issues.set('noGrid', '');
  const filled = spec.grids.filter((g) => g.columns.some((c) => c.field || c.computed));
  if (data.length && spec.grids.length && !filled.length) issues.set('noValues', '');

  const lost = lostSelects(pas, spec);
  if (lost) issues.set('lostSql', `${lost}곳`);
  if (facts.loopSql) issues.set('loopSql', '');
  // 문자열 리터럴 안에 바인드 변수가 남았거나, 테이블·열 자리에 변수가 온 경우
  const sqls = data.map((q) => q.standardSql.map((f) => f.sql).join(' '));
  const structural = sqls.find((sql) => {
    const literals = sql.replace(/'%' \|\| :\w+( \|\| '%')?/g, ':p').match(/'[^']*'/g) ?? [];
    return literals.some((l) => /:[A-Za-z_]\w*/.test(l)) || /\b(from|join|select|by)\s+:\w+/i.test(sql) || /\w:[A-Za-z]|:\w+_\w*\s*\(/.test(sql);
  });
  if (structural) issues.set('dynamicSql', '');

  const unlinked = data.filter((q) => !q.grid);
  if (unlinked.length && !issues.has('noValues')) issues.set('unlinked', `${unlinked.length}/${data.length}`);

  // 쿼리가 연결된 그리드와, 값이 일부라도 있는 그리드만 본다
  const live = spec.grids.filter((g) => filled.includes(g) || data.some((q) => q.grid === g.name || q.moreGrids?.includes(g.name)));
  const missing = live.flatMap((g) => g.columns.filter((c) => c.index > 0 && !c.field && !c.computed));
  if (missing.length) issues.set('missingCols', `${missing.length}열`);
  const untitled = live.flatMap((g) => g.columns.filter((c) => c.index > 0 && !c.title));
  if (untitled.length) issues.set('emptyTitles', `${untitled.length}열`);
  if (facts.dynamicCols) issues.set('dynamicCols', '');
  if (facts.runtimeTitle) issues.set('runtimeTitle', '');

  if (data.some((q) => q.manual.some((m) => m.includes('(+)')))) issues.set('outerJoin', '');
  if (data.some((q) => q.manual.some((m) => m.includes('날짜') || m.includes('ROWNUM')))) issues.set('dateFunc', '');
  if (data.some((q) => q.params.some((p) => p.name.length > 24 || p.name.includes('_')))) issues.set('longParam', '');
  if (!spec.conditions.length) issues.set('noConditions', '');
  // 지점·구분 목록은 원본에도 라벨이 없고 컨트롤 이름으로 알 수 있어 세지 않는다
  else if (spec.conditions.some((c) => !c.label && !/^cmbbx(Branch|Kind)\d*$/.test(c.control) && c.type !== 'check' && c.type !== 'radio')) issues.set('noLabel', '');

  return { issues, spec };
}

const severity = (issues: Map<Key, string>) => {
  const kinds = [...issues.keys()].map((k) => ISSUES[k][0]);
  return kinds.includes('막힘') ? '막힘' : kinds.includes('수작업') ? '수작업' : kinds.includes('보완') ? '보완' : '점검 없음';
};

const screens = screenList();
if (screens.length !== 176) throw new Error(`부록 A에서 176개가 아니라 ${screens.length}개를 읽음`);
const results = screens.map((s) => {
  const r = classify(s.unit);
  return { ...s, severity: severity(r.issues), issues: Object.fromEntries(r.issues), progIdMatch: r.spec?.progId === s.progId, found: r.spec?.progId };
});
const popupUnits = [...new Set(screens.flatMap((s) => s.popups))].filter((u) => !screens.some((s) => s.unit === u)).sort();
const popups = popupUnits.map((unit) => {
  const r = classify(unit);
  return { unit, severity: severity(r.issues), issues: Object.fromEntries(r.issues) };
});

const LEVELS = ['점검 없음', '보완', '수작업', '막힘'];
const count = <T>(list: T[], f: (x: T) => boolean) => list.filter(f).length;
const md: string[] = [
  '# 추출 도구 전수 조사',
  '',
  '> 자동 생성(`node src/survey.ts`). "점검 없음"은 정한 검사에 걸리지 않았다는 뜻이며, 결과가 맞다고 확인한 것은 아닙니다.',
  '',
  '## 등급별 화면 수',
  '',
  '| 등급 | 화면 176개 | 상세 팝업 ' + popups.length + '개 |',
  '| --- | --- | --- |',
  ...LEVELS.map((l) => `| ${l} | ${count(results, (r) => r.severity === l)} | ${count(popups, (r) => r.severity === l)} |`),
  '',
  '## 유형별 화면 수 (한 화면이 여러 유형에 걸림)',
  '',
  '| 등급 | 유형 | 화면 | 팝업 | 이 등급에서 이 유형 하나만인 화면 | 예 |',
  '| --- | --- | --- | --- | --- | --- |',
  ...(Object.keys(ISSUES) as Key[]).map((k) => {
    const hit = results.filter((r) => k in r.issues);
    const only = count(hit, (r) => r.severity === ISSUES[k][0] && Object.keys(r.issues).filter((x) => ISSUES[x as Key][0] === ISSUES[k][0]).length === 1);
    return `| ${ISSUES[k][0]} | ${ISSUES[k][1]} (\`${k}\`) | ${hit.length} | ${count(popups, (r) => k in r.issues)} | ${only} | ${hit.slice(0, 4).map((r) => r.unit).join(', ')} |`;
  }),
  '',
  '## 메뉴 그룹별',
  '',
  `| 그룹 | ${LEVELS.join(' | ')} | 합계 |`,
  '| --- | --- | --- | --- | --- | --- |',
  ...[...new Set(screens.map((s) => s.group))].map((g) => {
    const list = results.filter((r) => r.group === g);
    return `| ${g} | ${LEVELS.map((l) => count(list, (r) => r.severity === l)).join(' | ')} | ${list.length} |`;
  }),
  '',
  '## 화면별',
  '',
  '| 화면 | 메뉴 | 난이도 | 등급 | 유형 |',
  '| --- | --- | --- | --- | --- |',
  ...results.map((r) => `| \`${r.unit}\` | ${r.menu} | ${r.level} | ${r.severity} | ${Object.entries(r.issues).map(([k, v]) => (v ? `${k}(${v.replace(/\|/g, '/')})` : k)).join(', ')} |`),
  '',
];
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, '전수조사.md'), md.join('\n'));
writeFileSync(join(outDir, '전수조사.json'), JSON.stringify({ screens: results, popups }, null, 2) + '\n');

console.log(md.slice(0, md.indexOf('## 화면별')).join('\n'));
const mismatch = results.filter((r) => !r.progIdMatch);
console.log(`프로그램 ID가 부록 A와 다른 화면: ${mismatch.map((r) => `${r.unit}(${r.progId}≠${r.found})`).join(', ') || '없음'}`);
