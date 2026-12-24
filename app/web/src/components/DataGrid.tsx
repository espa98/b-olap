import { themeQuartz, type ColDef, type ColGroupDef } from 'ag-grid-community';
import { AgGridReact } from 'ag-grid-react';
import { useEffect, useMemo, useRef } from 'react';
import { formatPercent, totals, type Column, type Row } from '../../../shared/screens.ts';

const theme = themeQuartz.withParams({
  fontSize: 12,
  rowHeight: 30,
  headerHeight: 32,
  accentColor: '#4d5d0a',
  backgroundColor: '#fbfbfc',
  headerBackgroundColor: '#e7e7ea',
  borderColor: '#d4d4d8',
  wrapperBorderRadius: 'var(--corner)',
  columnBorder: true,
  headerColumnBorder: true,
  headerColumnBorderHeight: '100%',
  // 크기 조절 손잡이의 짧은 막대는 숨긴다(끌어서 조절하는 기능은 그대로)
  headerColumnResizeHandleColor: 'transparent',
});
const number = new Intl.NumberFormat('ko-KR', { maximumFractionDigits: 0 });

function toColDef(c: Column): ColDef<Row> {
  const def = plainColDef(c);
  if (!c.highlight) return def;
  return { ...def, headerClass: 'hl', cellClass: [def.cellClass as string, 'hl'] };
}

function plainColDef(c: Column): ColDef<Row> {
  const base: ColDef<Row> = { headerName: c.header, field: c.field, width: c.width, colId: c.field };
  if (c.type === 'rowno') {
    return { ...base, sortable: false, cellClass: 'mid', valueGetter: (p) => (p.node?.rowPinned ? '' : (p.node?.rowIndex ?? 0) + 1) };
  }
  if (c.type === 'qty' || c.type === 'money') {
    return { ...base, cellClass: 'num', valueFormatter: (p) => (p.value == null ? '' : p.data?.pct ? formatPercent(p.value) : number.format(p.value)) };
  }
  if (c.type === 'percent') return { ...base, cellClass: 'mid', valueFormatter: (p) => (p.value == null ? '' : formatPercent(p.value)) };
  return c.type === 'code' ? { ...base, cellClass: 'mid' } : base;
}

/** 같은 group이 이어지는 열을 2단 머리글로 묶는다 */
function toColumnDefs(columns: Column[]): (ColDef<Row> | ColGroupDef<Row>)[] {
  const out: (ColDef<Row> | ColGroupDef<Row>)[] = [];
  for (const c of columns) {
    const last = out.at(-1);
    if (!c.group) out.push(toColDef(c));
    else if (last && 'children' in last && last.headerName === c.group) last.children.push(toColDef(c));
    else out.push({ headerName: c.group, children: [toColDef(c)] });
  }
  return out;
}

export function DataGrid(props: {
  columns: Column[];
  rows: Row[];
  loading?: boolean;
  selected?: Row;
  onSelect?: (row: Row) => void;
  onOpen?: (row: Row) => void;
  noTotals?: boolean;
  /** 소계 행이 섞인 표는 정렬하지 않는다 */
  noSort?: boolean;
  /** 결과가 오면 첫 행에 포커스(키보드로 고르기) */
  focusFirst?: boolean;
}) {
  const grid = useRef<AgGridReact<Row>>(null);
  const selected = useRef(props.selected);
  selected.current = props.selected;
  const columnDefs = useMemo(() => toColumnDefs(props.columns), [props.columns]);
  const footer = useMemo(
    () => (props.rows.length && !props.noTotals ? [totals(props.columns, props.rows)] : []),
    [props.columns, props.rows, props.noTotals],
  );
  const rowClassRules = useMemo(
    () => ({
      'row-selected': (p: { data?: Row }) => !!p.data && p.data === selected.current,
      'row-red': (p: { data?: Row }) => p.data?.tone === 'red',
      'row-sub': (p: { data?: Row }) => p.data?.tone === 'sub',
    }),
    [],
  );
  useEffect(() => void grid.current?.api?.redrawRows(), [props.selected]);

  return (
    <AgGridReact<Row>
      ref={grid}
      theme={theme}
      columnDefs={columnDefs}
      rowData={props.rows}
      pinnedBottomRowData={footer}
      loading={props.loading}
      defaultColDef={{ sortable: !props.noSort, resizable: true, suppressMovable: true }}
      rowClassRules={rowClassRules}
      overlayNoRowsTemplate="조회 결과가 없습니다"
      onRowDataUpdated={(e) => {
        if (props.focusFirst && props.rows.length) e.api.setFocusedCell(0, props.columns[0].field);
      }}
      onRowClicked={(e) => !e.node.rowPinned && e.data && props.onSelect?.(e.data)}
      onCellFocused={(e) => {
        if (e.rowPinned || e.rowIndex == null) return;
        const data = e.api.getDisplayedRowAtIndex(e.rowIndex)?.data;
        if (data && data !== selected.current) props.onSelect?.(data);
      }}
      onRowDoubleClicked={(e) => !e.node.rowPinned && e.data && props.onOpen?.(e.data)}
      onCellKeyDown={(e) => {
        const key = (e.event as KeyboardEvent | undefined)?.key;
        if (key === 'Enter' && e.data) props.onOpen?.(e.data);
      }}
    />
  );
}
