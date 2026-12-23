// 텍스트 DFM 파서

export type DfmValue = string | number | boolean | DfmValue[] | { [k: string]: DfmValue };
export interface DfmObject {
  name: string;
  cls: string;
  props: Record<string, DfmValue>;
  children: DfmObject[];
}

type Tok = { s: boolean; v: string };

function tokenize(text: string): Tok[] {
  const out: Tok[] = [];
  const re = /(\s+)|((?:'(?:[^'\r\n]|'')*'|#\d+)+)|(\{[^}]*\})|([()\[\]<>=:,+])|([^\s()\[\]<>{}=:,+'#]+)/g;
  for (const m of text.matchAll(re)) {
    if (m[1]) continue;
    if (m[2]) out.push({ s: true, v: decodeString(m[2]) });
    else if (m[3]) out.push({ s: false, v: '{binary}' });
    else out.push({ s: false, v: m[4] ?? m[5] });
  }
  return out;
}

export function decodeString(raw: string): string {
  let out = '';
  for (const m of raw.matchAll(/'((?:[^']|'')*)'|#(\d+)/g)) {
    out += m[2] !== undefined ? String.fromCharCode(Number(m[2])) : m[1].replaceAll("''", "'");
  }
  return out;
}

export function parseDfm(text: string): DfmObject {
  const t = tokenize(text);
  let i = 0;
  const is = (v: string) => t[i] !== undefined && !t[i].s && t[i].v.toLowerCase() === v;
  const next = () => {
    if (i >= t.length) throw new Error('DFM: 예상보다 일찍 끝남');
    return t[i++];
  };

  function value(): DfmValue {
    const tk = next();
    if (tk.s) {
      let s = tk.v;
      while (is('+')) {
        i++;
        s += next().v;
      }
      return s;
    }
    if (tk.v === '(' || tk.v === '[') {
      const close = tk.v === '(' ? ')' : ']';
      const list: DfmValue[] = [];
      while (!is(close)) {
        if (is(',')) i++;
        else list.push(value());
      }
      i++;
      return list;
    }
    if (tk.v === '<') {
      const items: DfmValue[] = [];
      while (!is('>')) {
        next(); // item
        const item: Record<string, DfmValue> = {};
        while (!is('end')) {
          const key = next().v;
          next(); // =
          item[key] = value();
        }
        i++;
        items.push(item);
      }
      i++;
      return items;
    }
    if (/^-?\d+(\.\d+)?$/.test(tk.v)) return Number(tk.v);
    if (tk.v === 'True' || tk.v === 'False') return tk.v === 'True';
    return tk.v;
  }

  function object(): DfmObject {
    next(); // object | inherited | inline
    const name = next().v;
    let cls = '';
    if (is(':')) {
      i++;
      cls = next().v;
    }
    if (is('[')) value();
    const obj: DfmObject = { name, cls, props: {}, children: [] };
    while (!is('end')) {
      if (is('object') || is('inherited') || is('inline')) obj.children.push(object());
      else {
        const key = next().v;
        next(); // =
        obj.props[key] = value();
      }
    }
    i++;
    return obj;
  }

  return object();
}

export function* walkDfm(o: DfmObject, parent?: DfmObject): Generator<[DfmObject, DfmObject | undefined]> {
  yield [o, parent];
  for (const c of o.children) yield* walkDfm(c, o);
}
