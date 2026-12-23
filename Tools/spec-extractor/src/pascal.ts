// Delphi 구현부를 문장 트리로 만드는 작은 파서 (SQL 조립과 그리드 채우기를 조건과 함께 따라가기 위한 용도)
import { decodeString } from './dfm.ts';

export interface Token {
  t: 'id' | 'num' | 'str' | 'sym';
  v: string;
  pos: number;
  end: number;
}

export type Stmt =
  | { k: 'block'; body: Stmt[] }
  | { k: 'if'; cond: Token[]; of?: Token[]; then: Stmt; else?: Stmt }
  | { k: 'for' | 'with' | 'while'; head: Token[]; body: Stmt }
  | { k: 'simple'; toks: Token[] };

export interface Proc {
  name: string;
  body: Stmt;
}

export function tokenizePascal(src: string): Token[] {
  const re = /(\s+|\/\/[^\n]*|\{[^}]*\}|\(\*[\s\S]*?\*\))|((?:'(?:[^'\r\n]|'')*'|#\d+)+)|([A-Za-z_]\w*)|(\d+(?:\.\d+)?)|(:=|<>|<=|>=|\.\.|.)/g;
  const out: Token[] = [];
  for (const m of src.matchAll(re)) {
    if (m[1]) continue;
    const pos = m.index;
    const end = pos + m[0].length;
    if (m[2]) out.push({ t: 'str', v: decodeString(m[2]), pos, end });
    else if (m[3]) out.push({ t: 'id', v: m[3], pos, end });
    else if (m[4]) out.push({ t: 'num', v: m[4], pos, end });
    else out.push({ t: 'sym', v: m[5], pos, end });
  }
  return out;
}

export function textOf(src: string, toks: Token[]): string {
  if (!toks.length) return '';
  return src.slice(toks[0].pos, toks[toks.length - 1].end).replace(/\s+/g, ' ');
}

export function parseProcs(src: string): Proc[] {
  const t = tokenizePascal(src);
  let i = 0;
  const kw = (v: string, at = i) => t[at]?.t === 'id' && t[at].v.toLowerCase() === v;
  const sym = (v: string, at = i) => t[at]?.t === 'sym' && t[at].v === v;

  /** 괄호 깊이 0에서 stop 조건을 만날 때까지의 토큰 */
  function until(stop: () => boolean): Token[] {
    const out: Token[] = [];
    let depth = 0;
    while (i < t.length && !(depth === 0 && stop())) {
      if (sym('(') || sym('[')) depth++;
      if (sym(')') || sym(']')) depth--;
      out.push(t[i++]);
    }
    return out;
  }

  function list(...ends: string[]): Stmt[] {
    const body: Stmt[] = [];
    while (i < t.length && !ends.some((e) => kw(e))) {
      if (sym(';')) i++;
      else {
        const at = i;
        body.push(statement());
        if (i === at) throw new Error(`Pascal 구문을 해석하지 못함: ${t[at].v} (위치 ${t[at].pos})`);
      }
    }
    return body;
  }

  function statement(): Stmt {
    if (kw('begin')) {
      i++;
      const body = list('end');
      i++;
      return { k: 'block', body };
    }
    if (kw('if')) {
      i++;
      const cond = until(() => kw('then'));
      i++;
      const then = sym(';') || kw('else') ? ({ k: 'block', body: [] } as Stmt) : statement();
      if (kw('else')) {
        i++;
        return { k: 'if', cond, then, else: statement() };
      }
      return { k: 'if', cond, then };
    }
    for (const k of ['for', 'with', 'while'] as const) {
      if (kw(k)) {
        i++;
        const head = until(() => kw('do'));
        i++;
        return { k, head, body: statement() };
      }
    }
    if (kw('try')) {
      i++;
      const body = list('finally', 'except');
      i++;
      body.push(...list('end'));
      i++;
      return { k: 'block', body };
    }
    if (kw('repeat')) {
      i++;
      const body = list('until');
      until(() => sym(';') || kw('end'));
      return { k: 'block', body };
    }
    if (kw('case')) {
      i++;
      const selector = until(() => kw('of'));
      i++;
      const body: Stmt[] = [];
      while (i < t.length && !kw('end')) {
        if (sym(';')) i++;
        else if (kw('else')) {
          i++;
          body.push(...list('end'));
        } else {
          const label = until(() => sym(':'));
          i++;
          body.push({ k: 'if', cond: label, of: selector, then: statement() });
        }
      }
      i++;
      return { k: 'block', body };
    }
    return { k: 'simple', toks: until(() => sym(';') || ['end', 'else', 'until', 'except', 'finally'].some((w) => kw(w))) };
  }

  const procs: Proc[] = [];
  while (i < t.length && !kw('implementation')) i++;
  while (i < t.length) {
    if ((kw('procedure') || kw('function')) && sym('.', i + 2)) {
      const name = t[i + 3].v;
      i += 4;
      until(() => sym(';')); // 매개변수 목록
      until(() => kw('begin')); // var/const 구역
      procs.push({ name, body: statement() });
    } else i++;
  }
  return procs;
}
