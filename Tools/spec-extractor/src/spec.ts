// DFM + PAS → 화면 명세
import { existsSync } from 'node:fs';
import { join } from 'node:path';
import { parseDfm, walkDfm, type DfmObject, type DfmValue } from './dfm.ts';
import { parseProcs, textOf, tokenizePascal, type Stmt, type Token } from './pascal.ts';
import { readSource } from './source.ts';
import { concatToSql, tablesIn, toStandardSql, type Param } from './sql.ts';

export interface Column {
  index: number;
  title: string;
  width?: number;
  align: 'left' | 'center' | 'right';
  field?: string;
  computed?: { expr: string; when?: string }[];
  footer?: { expr: string; when?: string }[];
}

export interface Query {
  id: string;
  procedure: string;
  grid?: string;
  lookupFor?: string;
  /** 결과를 그리드가 아니라 변수에만 담는 조회 */
  auxiliary?: boolean;
  /** 값이 함께 들어가는 다른 그리드 */
  moreGrids?: string[];
  /** 조건 없는 조각 + 조건이 붙은 조각 (순서대로 이어 붙임) */
  fragments: { when?: string; sql: string }[];
  params: Param[];
  standardSql: { when?: string; sql: string }[];
  manual: string[];
  tables: string[];
}

export interface Spec {
  unit: string;
  title: string;
  progId?: string;
  size: { width: number; height: number };
  conditions: { control: string; type: string; label: string; default?: string; optionsFrom?: string }[];
  grids: { name: string; heading: string; fixedRows: number; hasFooter: boolean; columns: Column[]; hiddenColumns: Column[] }[];
  queries: Query[];
  interactions: { trigger: string; action: string; target?: string; args?: Record<string, string> }[];
  buttons: { caption: string; handler?: string }[];
  output: { excel: string[]; print: boolean; reportComponents: string[]; reportFile?: string };
  warnings: string[];
}

interface Ctx {
  conds: string[];
  grid?: string;
  dataset?: string; // `with 쿼리 do`의 쿼리 컴포넌트
  loop?: { name: string };
  set?: number[];
}

const str = (v: DfmValue | undefined) => (typeof v === 'string' ? v : '');
const num = (v: DfmValue | undefined, d = 0) => (typeof v === 'number' ? v : d);

/** `[0, 2..5]` 형태의 집합을 숫자 목록으로 */
function parseSet(body: string): number[] {
  return body.split(',').flatMap((part) => {
    const [a, b] = part.split('..').map((x) => Number(x.trim()));
    return b === undefined ? [a] : Array.from({ length: b - a + 1 }, (_, i) => a + i);
  });
}

export function extractSpec(dir: string, unit: string): Spec {
  const form = parseDfm(readSource(dir, unit, 'dfm'));
  const pas = readSource(dir, unit, 'pas');
  const procs = parseProcs(pas);
  const warnings: string[] = [];

  const all = [...walkDfm(form)];
  const gridObjs = all.map(([o]) => o).filter((o) => o.cls === 'TAdvStringGrid');
  const gridName = (s: string) => gridObjs.find((g) => g.name.toLowerCase() === s.toLowerCase())?.name;

  const sub = new Map<string, string>(); // grid:col → 2단 헤더
  const merges: { grid: string; col: number; row: number; w: number }[] = [];
  const hidden = new Map<string, Set<number>>();
  const fields = new Map<string, string>(); // grid:col → 필드
  const computed = new Map<string, { expr: string; when?: string }[]>();
  const footers = new Map<string, { expr: string; when?: string }[]>();
  const defaults = new Map<string, string>();
  const lookups = new Map<string, string>(); // 콤보 → 조회 id
  const queries: Query[] = [];
  const popups: { handler: string; unit: string; args: Record<string, string> }[] = [];
  const calls = new Map<string, Set<string>>();
  const excel = new Set<string>();

  const push = (map: Map<string, { expr: string; when?: string }[]>, key: string, v: { expr: string; when?: string }) => {
    const list = map.get(key) ?? [];
    if (!list.some((x) => x.expr === v.expr && x.when === v.when)) list.push(v);
    map.set(key, list);
  };

  const comboNames = new Set(all.filter(([o]) => /Combo|ListBox/i.test(o.cls)).map(([o]) => o.name.toLowerCase()));
  const writeSql = /^\s*(insert\s+into|update\s|delete\s)/i;

  // 조회와 그리드 채우기가 다른 처리기에 있는 경우를 위해
  const datasetOf = new Map<Query, string>();
  const remoteFills: { proc: string; dataset: string; grid: string }[] = [];
  // 조회가 없는 처리기의 셀 대입: 조회 처리기가 부르는 것만 나중에 반영한다
  const helperWrites: { proc: string; key: string; footer: boolean; expr: string; when?: string }[] = [];
  const queryProcs = new Set<string>();

  const widgetColumn = /^(?:(grd\w+)\.)?Add(?:Button|CheckBox)\s*\(\s*(\d+)\s*,/i;

  for (const proc of procs) {
    // SQL 문자열을 담는 변수(SQLText, SQLText1, ssql …)별 조립 상태
    interface Build {
      fragments: { when?: string; sql: string }[];
      params: Param[];
      conds: string[];
      query?: Query; // 실행했으면 그 쿼리
      inlined?: boolean;
      varied?: boolean; // 여러 벌로 갈린 뒤
    }
    const builds = new Map<string, Build>();
    let last: Query | undefined; // 마지막으로 실행한 쿼리
    const withGrid = new Map<Query, string>(); // `with 쿼리, 그리드 do`
    const usesValue = new Set<Query>();
    const mine: Query[] = [];
    const called = new Set<string>();
    calls.set(proc.name, called);

    const and = (...c: (string | undefined)[]) => {
      const list = c.filter((x): x is string => !!x);
      return list.length ? list.map((x) => (/\bor\b/i.test(x) && list.length > 1 ? `(${x})` : x)).join(' and ') : undefined;
    };
    const addParams = (to: Param[], from: Param[]) => {
      for (const p of from) if (!to.some((x) => x.name === p.name)) to.push(p);
    };

    /** 식을 최상위 `+`로 나눠, 다른 SQL 변수는 펼치고 나머지는 바인드 변수 SQL로 */
    const compose = (toks: Token[]) => {
      const segments: (Token[] | Build)[] = [[]];
      let depth = 0;
      let part: Token[] = [];
      const flush = () => {
        const ref = part.length === 1 && part[0].t === 'id' ? builds.get(part[0].v.toLowerCase()) : undefined;
        const tail = segments[segments.length - 1];
        if (ref) segments.push(ref, []);
        else if (part.length && Array.isArray(tail)) {
          if (tail.length) tail.push({ t: 'sym', v: '+', pos: part[0].pos, end: part[0].pos });
          tail.push(...part);
        }
        part = [];
      };
      for (const tk of toks) {
        if (tk.v === '(' || tk.v === '[') depth++;
        if (tk.v === ')' || tk.v === ']') depth--;
        if (depth === 0 && tk.t === 'sym' && tk.v === '+') flush();
        else part.push(tk);
      }
      flush();
      const fragments: { when?: string; sql: string }[] = [];
      const params: Param[] = [];
      for (const seg of segments) {
        if (!Array.isArray(seg)) {
          seg.inlined = true;
          fragments.push(...seg.fragments.map((f) => ({ ...f })));
          addParams(params, seg.params);
        } else if (seg.length) {
          const r = concatToSql(pas, seg);
          fragments.push({ sql: r.sql });
          addParams(params, r.params);
        }
      }
      return { fragments, params };
    };

    const assign = (name: string, rhsToks: Token[], conds: string[]) => {
      const key = name.toLowerCase();
      const prev = builds.get(key);
      const append = !!prev && rhsToks[0]?.v.toLowerCase() === key && rhsToks[1]?.v === '+';
      const { fragments, params } = compose(append ? rhsToks.slice(2) : rhsToks);
      if (append) {
        const when = and(...conds.filter((c) => !prev.conds.includes(c)));
        prev.fragments.push(...fragments.map((f) => ({ when: and(when, f.when), sql: f.sql })));
        addParams(prev.params, params);
        return;
      }
      const extra = prev ? conds.filter((c) => !prev.conds.includes(c)) : [];
      if (prev && !prev.query && !prev.inlined && extra.length) {
        // 실행 전에 조건부로 다시 대입: 같은 쿼리의 다른 벌
        const when = and(...extra);
        // 첫 벌의 조각에는 하위 조건이 있어도 벌 조건을 함께 붙인다
        if (!prev.varied) {
          const first = and(...prev.conds) ?? `not (${when})`;
          for (const f of prev.fragments) f.when = and(first, f.when);
          prev.varied = true;
        }
        prev.fragments.push(...fragments.map((f) => ({ when: and(when, f.when), sql: f.sql })));
        prev.conds = prev.conds.filter((c) => conds.includes(c));
        addParams(prev.params, params);
        return;
      }
      builds.set(key, { fragments, params, conds });
    };

    const emit = (b: Build): Query | undefined => {
      const head = b.fragments.map((f) => f.sql).join('');
      if (writeSql.test(head)) return undefined; // 쓰기 SQL은 범위 밖
      const q: Query = { id: `q${queries.length + 1}`, procedure: proc.name, fragments: b.fragments, params: b.params, standardSql: [], manual: [], tables: [] };
      queries.push(q);
      mine.push(q);
      return q;
    };

    const execute = (rhsToks: Token[], conds: string[], dataset?: string) => {
      const only = rhsToks.length === 1 && rhsToks[0].t === 'id' ? rhsToks[0].v.toLowerCase() : undefined;
      let build = only ? builds.get(only) : undefined;
      if (!build) {
        if (!rhsToks.some((t) => t.t === 'str')) return;
        build = { ...compose(rhsToks), conds };
      }
      if (!build.query) build.query = emit(build);
      last = build.query;
      if (last && dataset) datasetOf.set(last, dataset);
    };

    const simple = (toks: Token[], ctx: Ctx) => {
      if (!toks.length) return;
      const text = textOf(pas, toks);
      const at = toks.findIndex((t) => t.v === ':=');
      const lhs = at >= 0 ? textOf(pas, toks.slice(0, at)) : '';
      const rhsToks = at >= 0 ? toks.slice(at + 1) : [];
      const rhs = textOf(pas, rhsToks);
      const conds = ctx.conds.filter((c) => !/\bRecordCount\b/i.test(c));
      const when = and(...conds);
      const readsValue = /\bFieldByName\b|\bFields\[/i.test(rhs);
      let m: RegExpMatchArray | null;

      // SQL 실행
      const target = lhs.match(/(\w*query\w*)\.SQL\./i)?.[1] ?? text.match(/(\w*query\w*)\.SQL\./i)?.[1] ?? ctx.dataset;
      if (/(^|\.)SQL\.Text$/i.test(lhs)) return execute(rhsToks, conds, target?.toLowerCase());
      if (/(^|\.)SQL\.Add\s*\(/i.test(text)) {
        return execute(toks.slice(toks.findIndex((t) => t.v === '(') + 1, -1), conds, target?.toLowerCase());
      }

      // SQL 조립
      if (/^\w+$/.test(lhs) && !readsValue) {
        const literal = rhsToks.filter((t) => t.t === 'str').map((t) => t.v).join(' ');
        if (/sql|^query/i.test(lhs) || builds.has(lhs.toLowerCase()) || /^\s*\(?\s*select\b[\s\S]*\bfrom\b/i.test(literal)) {
          return assign(lhs, rhsToks, conds);
        }
      }

      // 콤보 목록
      if ((m = text.match(/^(\w+)\.Items\.Add/i)) && comboNames.has(m[1].toLowerCase()) && last) {
        last.lookupFor = m[1];
        lookups.set(m[1], last.id);
        return;
      }

      // 그리드 셀
      if (at >= 0 && (m = lhs.match(/^(?:(grd\w+)\.)?(?:Cells|Floats|Ints|Dates)\[\s*([^,]+?)\s*,\s*(.+)\]$/i))) {
        const grid = gridName(m[1] ?? ctx.grid ?? '');
        if (!grid) return;
        // 조회 결과가 실제로 들어가는 그리드에 연결한다(열 번호가 변수여도)
        if (readsValue && last && proc.name !== 'FormCreate') {
          if (!last.grid) last.grid = grid;
          else if (last.grid !== grid && !last.moreGrids?.includes(grid)) (last.moreGrids ??= []).push(grid);
        }
        if (!/^\d+$/.test(m[2])) return;
        const key = `${grid}:${m[2]}`;
        const row = m[3].replace(/\s/g, '');
        if (proc.name === 'FormCreate') {
          if (rhsToks.length === 1 && rhsToks[0].t === 'str') sub.set(key, rhsToks[0].v);
          return;
        }
        if (!mine.length) {
          if (ctx.dataset && readsValue) remoteFills.push({ proc: proc.name, dataset: ctx.dataset, grid });
          else {
            helperWrites.push({ proc: proc.name, key, footer: /RowCount-1/i.test(row), expr: rhs, when });
            return;
          }
        }
        if (/RowCount-1/i.test(row)) push(footers, key, { expr: rhs, when });
        else if ((m = rhs.match(/^FieldByName\('(\w+)'\)\.As\w+$/i))) fields.set(key, m[1].toLowerCase());
        else push(computed, key, { expr: rhs, when });
        return;
      }

      // 그리드 안의 버튼·체크 칸
      if ((m = text.match(widgetColumn))) {
        const grid = gridName(m[1] ?? ctx.grid ?? '');
        if (grid) push(computed, `${grid}:${m[2]}`, { expr: '(버튼·체크 칸)' });
        return;
      }

      // 값을 변수로만 받음
      if (last && readsValue) usesValue.add(last);
      if (last && /\bRecordCount\b/i.test(text)) withGrid.has(last) || usesValue.add(last);

      if ((m = text.match(/^(?:(grd\w+)\.)?HideColumns\s*\(\s*(\d+)\s*,\s*(\d+)\s*\)/i))) {
        const grid = gridName(m[1] ?? ctx.grid ?? '');
        if (grid) hidden.set(grid, new Set(parseSet(`${m[2]}..${m[3]}`)));
        return;
      }

      if ((m = text.match(/^(?:(grd\w+)\.)?MergeCells\s*\(\s*(\w+)\s*,\s*(\d+)\s*,\s*(\d+)/i))) {
        const grid = gridName(m[1] ?? ctx.grid ?? '');
        if (!grid) return;
        const cols = /^\d+$/.test(m[2]) ? [Number(m[2])] : (ctx.set ?? []);
        for (const col of cols) merges.push({ grid, col, row: Number(m[3]), w: Number(m[4]) });
        return;
      }

      // 초기값
      if (/^Form(Create|Show)$/.test(proc.name) && (m = lhs.match(/^(\w+)\.(Date|ItemIndex|Text|Checked)$/i))) {
        defaults.set(m[1], /^Now\b/i.test(rhs) ? 'today' : `${m[2]}=${rhs}`);
      }

      // 팝업
      if ((m = text.match(/^(BM\w+)\s*:=\s*T\1\.Create/i))) popups.push({ handler: proc.name, unit: `u${m[1]}`, args: {} });
      if ((m = lhs.match(/^BM\w+\.(Public\w+)$/i))) {
        const p = popups.findLast((x) => x.handler === proc.name);
        if (p) p.args[m[1]] = rhs;
      }

      if ((m = text.match(/^ExcelExport\d\s*\(\s*(grd\w+)/i))) excel.add(m[1]);

      // 다른 처리기 호출
      for (const p of procs) {
        if (p.name !== proc.name && new RegExp(`(^|\\.)${p.name}\\b`).test(text)) called.add(p.name);
      }
      if ((m = text.match(/^(\w+)\.(On\w+)\(/))) called.add(`${m[1]}.${m[2]}`);
    };

    const visit = (s: Stmt, ctx: Ctx): void => {
      if (s.k === 'simple') return simple(s.toks, ctx);
      if (s.k === 'block') return s.body.forEach((c) => visit(c, ctx));
      if (s.k === 'if') {
        const cond = s.of ? `${textOf(pas, s.of)} = ${textOf(pas, s.cond)}` : textOf(pas, s.cond);
        const inSet = ctx.loop && cond.match(new RegExp(`\\b${ctx.loop.name}\\s+in\\s+\\[([^\\]]+)\\]`));
        if (inSet) return visit(s.then, { ...ctx, set: parseSet(inSet[1]) });
        visit(s.then, { ...ctx, conds: [...ctx.conds, cond] });
        if (s.else) visit(s.else, { ...ctx, conds: [...ctx.conds, `not (${cond})`] });
        return;
      }
      if (s.k === 'with') {
        const grid = s.head.map((t) => gridName(t.v)).find(Boolean) ?? ctx.grid;
        const dataset = s.head.find((t) => /query/i.test(t.v) && t.t === 'id')?.v.toLowerCase() ?? ctx.dataset;
        visit(s.body, { ...ctx, grid, dataset });
        if (last && grid && /query/i.test(textOf(pas, s.head)) && !withGrid.has(last)) withGrid.set(last, grid);
        return;
      }
      const loopVar = s.k === 'for' ? s.head[0]?.v : undefined;
      visit(s.body, loopVar ? { ...ctx, loop: { name: loopVar } } : ctx);
    };

    visit(proc.body, { conds: [] });
    if (mine.length) queryProcs.add(proc.name);

    // 만들기만 하고 이 처리기에서 실행하지 않은 SQL도 남긴다
    for (const b of builds.values()) {
      if (!b.query && !b.inlined && /\bselect\b/i.test(b.fragments.map((f) => f.sql).join(''))) emit(b);
    }
    for (const q of mine) {
      if (q.grid || q.lookupFor) continue;
      if (usesValue.has(q)) q.auxiliary = true;
      else q.grid = withGrid.get(q);
    }
  }

  for (const fill of remoteFills) queryProcs.add(fill.proc);
  const reached = new Set<string>();
  const follow = (name: string) => {
    if (reached.has(name)) return;
    reached.add(name);
    for (const c of calls.get(name) ?? []) follow(c);
  };
  queryProcs.forEach(follow);
  for (const w of helperWrites) {
    if (reached.has(w.proc)) push(w.footer ? footers : computed, w.key, { expr: w.expr, when: w.when });
  }

  for (const fill of remoteFills) {
    const same = queries.filter((q) => !q.grid && !q.lookupFor && datasetOf.get(q) === fill.dataset);
    const callers = same.filter((q) => calls.get(q.procedure)?.has(fill.proc));
    for (const q of callers.length ? callers : same.length === 1 ? same : []) {
      q.grid = fill.grid;
      delete q.auxiliary;
    }
  }

  for (const q of queries) {
    const manual = new Set<string>();
    q.standardSql = q.fragments.map((f) => {
      const r = toStandardSql(f.sql);
      r.manual.forEach((x) => manual.add(x));
      return { when: f.when, sql: r.sql };
    });
    q.manual = [...manual];
    q.tables = tablesIn(q.fragments.map((f) => f.sql).join(' '));
  }

  const fieldOf = (grid: string, col: string, seen = 0): string | undefined => {
    const key = `${gridName(grid)}:${col}`;
    const direct = fields.get(key);
    if (direct || seen > 3) return direct;
    const ref = computed.get(key)?.[0]?.expr.match(/^(grd\w+)\.Cells\[\s*(\d+)/i);
    return ref ? fieldOf(ref[1], ref[2], seen + 1) : undefined;
  };
  for (const q of queries) {
    for (const p of q.params) {
      const m = p.name.match(/^(grd\w+)_c(\d+)$/);
      const field = m && fieldOf(m[1], m[2]);
      if (!field) continue;
      const re = new RegExp(`:${p.name}\\b`, 'g');
      for (const list of [q.fragments, q.standardSql]) for (const f of list) f.sql = f.sql.replace(re, `:${field}`);
      p.name = field;
    }
  }

  // 정렬 방향: OnGetAlignment 처리기의 `ACol in [..]` / `ACol = n` 조건
  const alignments = new Map<string, Map<number, Column['align']>>();
  for (const g of gridObjs) {
    const proc = procs.find((p) => p.name === str(g.props.OnGetAlignment));
    const map = new Map<number, Column['align']>();
    alignments.set(g.name, map);
    const visit = (s: Stmt, cols: number[] | undefined): void => {
      if (s.k === 'block') return s.body.forEach((c) => visit(c, cols));
      if (s.k === 'if') {
        const cond = textOf(pas, s.cond);
        if (/ARow\s*(in\s*\[0|=\s*0)/i.test(cond) && !/ACol/i.test(cond)) return;
        const set = cond.match(/ACol\s+in\s+\[([^\]]+)\]/i)?.[1] ?? cond.match(/ACol\s*=\s*(\d+)/i)?.[1];
        return visit(s.then, set ? parseSet(set) : cols);
      }
      if (s.k === 'simple' && cols) {
        const m = textOf(pas, s.toks).match(/^HAlign\s*:=\s*ta(Center|RightJustify|LeftJustify)/i);
        if (m) for (const c of cols) map.set(c, m[1] === 'Center' ? 'center' : m[1] === 'RightJustify' ? 'right' : 'left');
      }
    };
    if (proc) visit(proc.body, undefined);
  }

  const labels = all.map(([o]) => o).filter((o) => o.cls === 'TLabel' && str(o.props.Caption).includes('▷'));

  const grids: Spec['grids'] = gridObjs
    .filter((g) => g.props.Visible !== false)
    .map((g) => {
      const headers = (g.props['ColumnHeaders.Strings'] as string[] | undefined) ?? [];
      const widths = (g.props.ColWidths as number[] | undefined) ?? [];
      const fixedRows = num(g.props.FixedRows, 1);
      const columns: Column[] = [];
      for (let c = 0; c < num(g.props.ColCount, 5); c++) {
        const key = `${g.name}:${c}`;
        const group = merges.find((m) => m.grid === g.name && m.row === 0 && m.w > 1 && c >= m.col && c < m.col + m.w);
        const top = headers[group?.col ?? c] ?? '';
        columns.push({
          index: c,
          title: group && sub.has(key) ? `${top}>${sub.get(key)}` : top || sub.get(key) || '',
          width: widths[c],
          align: alignments.get(g.name)?.get(c) ?? 'left',
          field: fields.get(key),
          computed: computed.get(key),
          footer: footers.get(key)?.some((f) => f.expr.startsWith('Format('))
            ? footers.get(key)!.filter((f) => !f.expr.startsWith('ColumnSum('))
            : footers.get(key),
        });
      }
      const isHidden = (c: Column) => hidden.get(g.name)?.has(c.index) ?? false;
      const [, parent] = all.find(([o]) => o === g)!;
      const heading = labels
        .filter((l) => all.find(([o]) => o === l)![1] === parent && num(l.props.Top) < num(g.props.Top))
        .sort((a, b) => num(b.props.Top) - num(a.props.Top))[0];
      return {
        name: g.name,
        heading: str(heading?.props.Caption).replace('▷', '').trim(),
        fixedRows,
        hasFooter: g.props['FloatingFooter.Visible'] === true,
        columns: columns.filter((c) => !isHidden(c) && (c.title || c.field || c.computed)),
        // 숨긴 열 중 값을 담는 열만 남긴다(팝업·하위 조회의 키)
        hiddenColumns: columns.filter((c) => isHidden(c) && (c.field || c.computed)),
      };
    });

  // 검색 조건
  const inputTypes: Record<string, string> = {
    TDateTimePicker: 'date', TComboBox: 'select', TEdit: 'text', TCheckBox: 'check', TLMDCheckBox: 'check',
    TRadioButton: 'radio', TRadioGroup: 'radio', TSpinEdit: 'number', TMaskEdit: 'text',
  };
  const visible = (o: DfmObject) => o.props.Visible !== false;
  const between = (l: DfmObject, o: DfmObject, parent?: DfmObject) =>
    (parent?.children ?? []).some(
      (x) =>
        x !== o && inputTypes[x.cls] && visible(x) && !(x.cls === 'TDateTimePicker' && o.cls === 'TDateTimePicker') &&
        Math.abs(num(x.props.Top) - num(o.props.Top)) <= 8 && num(x.props.Left) > num(l.props.Left) && num(x.props.Left) < num(o.props.Left),
    );
  const conditions = all
    .filter(([o]) => inputTypes[o.cls] && visible(o))
    .sort(([a], [b]) => num(a.props.Top) - num(b.props.Top) || num(a.props.Left) - num(b.props.Left))
    .map(([o, parent]) => {
      const label = (parent?.children ?? [])
        .filter((l) => l.cls === 'TLabel' && visible(l) && !/^(~|)$/.test(str(l.props.Caption).trim()) && !/[▷⊙]/.test(str(l.props.Caption)))
        .filter((l) => Math.abs(num(l.props.Top) - num(o.props.Top)) <= 8 && num(l.props.Left) < num(o.props.Left))
        .filter((l) => !between(l, o, parent))
        .sort((a, b) => num(b.props.Left) - num(a.props.Left))[0];
      return {
        control: o.name,
        type: inputTypes[o.cls],
        label: str(label?.props.Caption).trim(),
        default: defaults.get(o.name),
        optionsFrom: /branch/i.test(o.name) && o.cls === 'TComboBox' ? '허용 지점(MainForm.AccessBranch)' : lookups.get(o.name),
      };
    });

  // 상호작용: 이벤트 → 하위 그리드 재조회 / 팝업 / 다른 처리기
  const handlerOf = (ref: string): string => {
    const [comp, event] = ref.split('.');
    return event ? str(all.find(([o]) => o.name === comp)?.[0].props[event]) : ref;
  };
  const reach = (name: string, seen = new Set<string>()): Set<string> => {
    if (!name || seen.has(name)) return seen;
    seen.add(name);
    for (const c of calls.get(name) ?? []) reach(handlerOf(c), seen);
    return seen;
  };
  const interactions: Spec['interactions'] = [];
  for (const [o] of all) {
    for (const [prop, v] of Object.entries(o.props)) {
      if (!/^On(Click|DblClickCell|DblClick|RowChanging)$/.test(prop)) continue;
      const handlers = reach(str(v));
      const caption = str(o.props.Caption);
      const trigger = `${o.name}.${prop}${caption && /Button$/.test(o.cls) ? ` "${caption}"` : ''}`;
      for (const p of popups.filter((x) => handlers.has(x.handler))) {
        interactions.push({ trigger, action: 'popup', target: p.unit, args: p.args });
      }
      if (prop === 'OnRowChanging') {
        for (const q of queries.filter((x) => handlers.has(x.procedure) && x.grid)) {
          interactions.push({ trigger, action: 'query', target: `${q.id} → ${q.grid}` });
        }
      }
    }
  }

  const captionMatch = str(form.props.Caption).match(/^(.*?)\s*\(\w+\.\w+\.(\d+)\)\s*$/);
  const reports = all.map(([o]) => o).filter((o) => o.cls === 'TfrxReport').map((o) => o.name);
  const reportFile = `Report/${unit.slice(1).toLowerCase()}.fr3`;

  // 자동 점검
  for (const q of queries) {
    if (q.lookupFor) continue;
    const base = q.fragments.filter((f) => !f.when).map((f) => f.sql).join('');
    if (/branchcode\s*=\s*:branchCode/i.test(base)) {
      warnings.push(`${q.id}: 지점 조건이 항상 붙음. "전 지점"(200)을 고르면 어떻게 되는지 확인 필요`);
    }
    if (/decode\s*\(\s*branchcode\s*,\s*'\d+'/i.test(base)) warnings.push(`${q.id}: 지점 코드가 SQL에 고정되어 있음`);
    for (const m of q.manual) if (m.includes('(+)')) warnings.push(`${q.id}: ${m}`);
  }
  for (const g of grids) {
    const q = queries.find((x) => x.grid === g.name);
    const missing = g.columns.filter((c) => c.index > 0 && q && !c.field && !c.computed);
    if (missing.length) warnings.push(`${g.name}: 값을 찾지 못한 열 ${missing.map((c) => `${c.index}(${c.title})`).join(', ')}`);
  }
  if (tokenizePascal(pas).some((t) => t.t === 'str' && /trunc\s*\(\s*(s\.)?ea/i.test(t.v))) {
    warnings.push('매입가액에 행 단위 trunc를 쓰는 쿼리가 있음. 합계가 다른 화면과 원 단위로 다를 수 있음');
  }

  for (const name of excel) {
    if (gridObjs.find((g) => g.name === name)?.props.Visible === false) {
      warnings.push(`엑셀이 화면의 그리드가 아니라 숨은 그리드(${name})를 내보냄. 시트 배치를 원본 코드대로 따로 만들어야 함`);
    }
  }

  return {
    unit,
    title: captionMatch?.[1] ?? str(form.props.Caption),
    progId: captionMatch?.[2],
    size: { width: num(form.props.ClientWidth), height: num(form.props.ClientHeight) },
    conditions,
    grids,
    queries,
    interactions,
    buttons: all
      .filter(([o]) => /Button$|BitBtn$/.test(o.cls) && visible(o))
      .map(([o]) => ({ caption: str(o.props.Caption), handler: str(o.props.OnClick) || undefined })),
    output: {
      excel: [...excel],
      print: reports.length > 0,
      reportComponents: reports,
      reportFile: existsSync(join(dir, reportFile)) ? reportFile : undefined,
    },
    warnings,
  };
}
