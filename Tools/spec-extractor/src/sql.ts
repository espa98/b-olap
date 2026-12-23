// Pascal 문자열 연결식 → 바인드 변수 SQL, Oracle 전용 문법 → 표준 SQL 초안
import type { Token } from './pascal.ts';
import { textOf } from './pascal.ts';

export interface Param {
  name: string;
  source: string;
}

function paramName(expr: string): string {
  let m;
  if ((m = expr.match(/(grd\w+)\.Cells\[\s*(\d+)/i))) return `${m[1]}_c${m[2]}`;
  if ((m = expr.match(/cmbbx(\w+?)\.(?:Items|Text|ItemIndex)/i))) {
    return m[1].toLowerCase() === 'branch' ? 'branchCode' : lowerFirst(m[1]);
  }
  if ((m = expr.match(/edt(?:Find)?(\w+?)\.Text/i))) return lowerFirst(m[1]);
  if ((m = expr.match(/^x([A-Z]\w*)$/))) return lowerFirst(m[1]);
  return lowerFirst(expr.replace(/\W+/g, '_').replace(/^_|_$/g, ''));
}

const lowerFirst = (s: string) => s.charAt(0).toLowerCase() + s.slice(1);

/** `'a' + x + 'b'` 토큰을 SQL 조각과 바인드 변수 목록으로 바꾼다 */
export function concatToSql(src: string, toks: Token[]): { sql: string; params: Param[] } {
  const parts: Token[][] = [[]];
  let depth = 0;
  for (const tk of toks) {
    if (tk.v === '(' || tk.v === '[') depth++;
    if (tk.v === ')' || tk.v === ']') depth--;
    if (depth === 0 && tk.t === 'sym' && tk.v === '+') parts.push([]);
    else parts[parts.length - 1].push(tk);
  }
  const params: Param[] = [];
  let sql = '';
  for (const p of parts) {
    if (p.length === 1 && p[0].t === 'str') sql += p[0].v;
    else if (p.length) {
      const source = textOf(src, p);
      sql += `\u0001${params.length}\u0001`;
      params.push({ name: paramName(source), source });
    }
  }
  params.forEach((p, n) => {
    const ph = `\u0001${n}\u0001`;
    sql = sql
      .replace(`'%${ph}%'`, `'%' || :${p.name} || '%'`)
      .replace(`'%${ph}'`, `'%' || :${p.name}`)
      .replace(`'${ph}%'`, `:${p.name} || '%'`)
      .replace(`'${ph}'`, `:${p.name}`)
      .replace(ph, `:${p.name}`);
  });
  return { sql, params };
}

/** 여는 괄호 다음 위치부터 최상위 콤마로 인자를 나눈다 */
function splitArgs(s: string, start: number): { args: string[]; end: number } {
  const args: string[] = [];
  let depth = 0;
  let quote = false;
  let from = start;
  for (let i = start; i < s.length; i++) {
    const c = s[i];
    if (c === "'") quote = !quote;
    if (quote) continue;
    if (c === '(') depth++;
    else if (c === ')') {
      if (depth === 0) {
        args.push(s.slice(from, i).trim());
        return { args, end: i + 1 };
      }
      depth--;
    } else if (c === ',' && depth === 0) {
      args.push(s.slice(from, i).trim());
      from = i + 1;
    }
  }
  throw new Error(`괄호가 닫히지 않음: ${s.slice(start, start + 60)}`);
}

function decodeToCase(sql: string): string {
  const m = /\bdecode\s*\(/i.exec(sql);
  if (!m) return sql;
  const { args, end } = splitArgs(sql, m.index + m[0].length);
  const [expr, ...rest] = args.map(decodeToCase);
  let out = 'case';
  while (rest.length >= 2) out += ` when ${expr} = ${rest.shift()} then ${rest.shift()}`;
  if (rest.length) out += ` else ${rest[0]}`;
  return sql.slice(0, m.index) + out + ' end' + decodeToCase(sql.slice(end));
}

export function toStandardSql(sql: string): { sql: string; manual: string[] } {
  const manual: string[] = [];
  const out = decodeToCase(sql).replace(/\bnvl\s*\(/gi, 'coalesce(');
  if (out.includes('(+)')) manual.push('`(+)` 외부 조인을 LEFT JOIN으로 직접 바꿔야 함');
  if (/\brownum\b/i.test(out)) manual.push('`ROWNUM`을 LIMIT 헬퍼로 바꿔야 함');
  if (/\bto_date\b|\bto_char\b/i.test(out)) manual.push('날짜 변환 함수 확인 필요');
  if (/union\s+all\s+select\s+\*\s+from\s+tsale/i.test(out)) {
    manual.push('DuckDB에서는 `salede ∪ tsalede` 하위 쿼리를 `salede_all` 뷰로 바꿈');
  }
  return { sql: out, manual };
}

export function tablesIn(sql: string): string[] {
  const found = new Set<string>();
  // from 절: 첫 테이블과, 콤마 뒤에 이어지는 `테이블 [별칭]`
  for (const m of sql.matchAll(/\bfrom\s+((?:\w+(?:\s+(?!where|group|order|union)\w+)?\s*,\s*)*\w+)/gi)) {
    for (const item of m[1].split(',')) found.add(item.trim().split(/\s+/)[0].toLowerCase());
  }
  // 하위 쿼리 뒤에 콤마로 이어지는 테이블: `from biz b, (select …`는 위에서, `) s, goods g` 형태는 여기서
  for (const m of sql.matchAll(/\)\s*\w+\s*,\s*(\w+)\s+\w+(?:\s*,\s*(\w+)\s+\w+)?(?:\s*,\s*(\w+)\s+\w+)?\s+where\b/gi)) {
    for (const name of m.slice(1)) if (name) found.add(name.toLowerCase());
  }
  found.delete('select');
  return [...found].sort();
}
