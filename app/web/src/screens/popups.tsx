// uBM652(전표상세현황), uBM653(도서상세현황)
import { useMemo } from 'react';
import { BM653_BRANCHES, bm653Columns, COLUMNS, type Me, type Row } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { dashed, GridBox, Modal, StatusLine } from '../components/ui.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';

export interface PopupTarget {
  from: string;
  to: string;
  row: Row;
}

const period = (t: PopupTarget) => `판매일자: ${dashed(t.from)} ~ ${dashed(t.to)}`;

export function PubDetail({ target, onClose }: { target: PopupTarget; onClose: () => void }) {
  const params = { branch: String(target.row.branchcode), bizCode: String(target.row.bizcode), from: target.from, to: target.to };
  const pubs = useReport('bm651/pubs', params);
  const goods = useReport('bm651/goods', params);
  const label = `지점: ${target.row.branchname} / 매입처: ${target.row.bizname} / ${period(target)}`;
  const goodsRows = goods.data?.rows ?? [];
  return (
    <Modal title={`매입처별 상세현황 — ${label}`} onClose={onClose}>
      <GridBox title="출판사별목록" className="h-2/5">
        <DataGrid columns={COLUMNS.bm652Pub} rows={pubs.data?.rows ?? []} loading={pubs.isFetching} />
      </GridBox>
      <GridBox title="검색목록" className="h-3/5">
        <DataGrid columns={COLUMNS.bm652Goods} rows={goodsRows} loading={goods.isFetching} />
      </GridBox>
      <StatusLine result={goods.data} error={pubs.error ?? goods.error} count={goodsRows.length}>
        <ExcelButton screen="bm651" rows={goodsRows.length} condition={label} name="매입처별 상세현황" build={(x) => x.gridWorkbook('매입처별 상세현황', label, COLUMNS.bm652Goods, goodsRows)} />
      </StatusLine>
    </Modal>
  );
}

export function BranchDetail({ me, target, onClose }: { me: Me; target: PopupTarget; onClose: () => void }) {
  const report = useReport('bm651/by-branch', { bizCode: String(target.row.bizcode), from: target.from, to: target.to });
  const rows = report.data?.rows ?? [];
  const columns = useMemo(() => {
    const first = report.data?.rows[0];
    return bm653Columns(
      BM653_BRANCHES.filter((code) => (first ? `b${code}` in first : me.branches.some((b) => b.code === code))).map((code) => ({
        code,
        name: me.branches.find((b) => b.code === code)?.name ?? code,
      })),
    );
  }, [report.data, me]);
  const label = `매입처: ${target.row.bizname} / ${period(target)}`;
  return (
    <Modal title={`매입처별 도서현황 — ${label}`} onClose={onClose}>
      <GridBox title="검색목록" className="flex-1">
        <DataGrid columns={columns} rows={rows} loading={report.isFetching} />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <ExcelButton screen="bm651" rows={rows.length} condition={label} name="매입처별 도서현황" build={(x) => x.gridWorkbook('매입처별 도서현황', label, columns, rows)} />
      </StatusLine>
    </Modal>
  );
}
