// 사람이 원본 화면과 대조할 때 보는 요약
import type { Spec } from './spec.ts';

const cell = (s: string | undefined) => (s ?? '').replace(/\|/g, '\\|').replace(/\r?\n/g, ' ');
const sqlText = (parts: { when?: string; sql: string }[]) =>
  parts.map((p) => (p.when ? `\n-- 조건: ${p.when}\n` : '') + p.sql.replace(/\s+(from|where|group by|order by|and) /gi, '\n$1 ')).join('');

export function toMarkdown(s: Spec): string {
  const out: string[] = [`# ${s.title} (\`${s.unit}\`${s.progId ? `, ${s.progId}` : ''})`, ''];
  out.push('> 자동 생성 파일입니다. 고치지 말고 `Tools/spec-extractor`를 다시 실행하세요.', '');

  out.push('## 검색 조건', '', '| 라벨 | 종류 | 컨트롤 | 초기값 | 목록 |', '| --- | --- | --- | --- | --- |');
  for (const c of s.conditions) out.push(`| ${cell(c.label)} | ${c.type} | \`${c.control}\` | ${cell(c.default)} | ${cell(c.optionsFrom)} |`);

  for (const g of s.grids) {
    out.push('', `## 그리드 \`${g.name}\` ${g.heading}`, '', `합계 행: ${g.hasFooter ? '있음' : '없음'}`, '');
    out.push('| 열 | 제목 | 정렬 | 값 | 합계 행 |', '| --- | --- | --- | --- | --- |');
    for (const c of [...g.columns, ...g.hiddenColumns]) {
      const value = c.field ?? c.computed?.map((x) => (x.when ? `${x.expr} (${x.when})` : x.expr)).join('; ') ?? (c.index === 0 ? '행 번호' : '');
      const footer = c.footer?.map((x) => (x.when ? `${x.expr} (${x.when})` : x.expr)).join('; ');
      const hidden = g.hiddenColumns.includes(c) ? ' (숨김)' : '';
      out.push(`| ${c.index}${hidden} | ${cell(c.title)} | ${c.align} | ${cell(value)} | ${cell(footer)} |`);
    }
  }

  out.push('', '## 쿼리');
  for (const q of s.queries) {
    out.push('', `### ${q.id} — ${q.lookupFor ? `\`${q.lookupFor}\` 목록` : `\`${q.grid ?? '?'}\``} (\`${q.procedure}\`)`, '');
    out.push(`- 테이블: ${q.tables.join(', ')}`);
    for (const p of q.params) out.push(`- \`:${p.name}\` ← \`${p.source}\``);
    for (const m of q.manual) out.push(`- 주의: ${m}`);
    out.push('', '```sql', sqlText(q.standardSql).trim(), '```');
  }

  out.push('', '## 동작', '');
  for (const i of s.interactions) {
    const args = i.args ? ' — ' + Object.entries(i.args).map(([k, v]) => `${k} = \`${v}\``).join(', ') : '';
    out.push(`- \`${i.trigger}\` → ${i.action === 'popup' ? '팝업' : '재조회'} \`${i.target}\`${args}`);
  }
  out.push(`- 버튼: ${s.buttons.map((b) => b.caption).join(', ')}`);
  out.push(`- 엑셀: ${s.output.excel.join(', ') || '없음'}`);
  out.push(`- 인쇄: ${s.output.print ? `있음 (DFM ${s.output.reportComponents.join(', ')}${s.output.reportFile ? `, ${s.output.reportFile}` : ''})` : '없음'}`);

  out.push('', '## 자동 점검', '');
  out.push(...(s.warnings.length ? s.warnings.map((w) => `- ${w}`) : ['- 없음']), '');
  return out.join('\n');
}
