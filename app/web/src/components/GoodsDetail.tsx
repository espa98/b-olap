// 도서 상세 창(uGoodsDetail): 기본정보, 매입처×지점 재고, 일자별 이력
import { useState } from 'react';
import { goodsHistoryColumns, goodsStockColumns, type Row, type ScreenId } from '../../../shared/screens.ts';
import { useReport } from '../api.ts';
import { DataGrid } from './DataGrid.tsx';
import { GridBox, Modal, todayIso, toYmd } from './ui.tsx';

const daysAgo = (days: number) => {
  const d = new Date(`${todayIso()}T00:00:00Z`);
  d.setUTCDate(d.getUTCDate() - days);
  return d.toISOString().slice(0, 10);
};
const money = (v: unknown) => Number(v ?? 0).toLocaleString('ko-KR');

export function GoodsDetail({ screen, goodscode, onClose }: { screen: ScreenId; goodscode: string; onClose: () => void }) {
  const [hideZero, setHideZero] = useState(true);
  const [from, setFrom] = useState(() => daysAgo(60)); // 원본 기본값
  const [to, setTo] = useState(todayIso);
  const [range, setRange] = useState({ from: toYmd(daysAgo(60)), to: toYmd(todayIso()), run: 0 });
  const info = useReport(`${screen}/info`, { goodscode });
  const branches = (useReport(`${screen}/stockBranches`, {}).data?.rows ?? []) as unknown as { code: string; name: string }[];
  const stock = useReport(`${screen}/stock`, { goodscode, hideZero: hideZero ? '1' : '0' });
  const history = useReport(`${screen}/history`, { goodscode, from: range.from, to: range.to }, range.run);
  const g: Row | undefined = info.data?.rows[0];
  const field = (label: string, value: unknown) => (
    <div key={label} className="flex gap-2 overflow-hidden whitespace-nowrap">
      <span className="w-20 shrink-0 text-gray-600">{label}</span>
      <span className="truncate" title={String(value ?? '')}>{String(value ?? '')}</span>
    </div>
  );
  const error = info.error ?? stock.error ?? history.error;
  return (
    <Modal title={g ? `상세정보 - ${g.goodsname}` : '상세정보'} onClose={onClose}>
      {error && <p role="alert" className="px-3 py-1 text-red-700">{error.message}</p>}
      {g && (
        <div className="grid grid-cols-4 gap-x-4 gap-y-0.5 border-b border-gray-300 px-3 py-2">
          {[
            field('도서코드', g.goodscode), field('바코드', g.barcode), field('출판사', `${g.pubname} (${g.pubcode})`), field('상품분류', `${g.kind} > ${g.category1} > ${g.category2}`),
            field('저자', g.writer), field('역자', g.translator), field('정가', money(g.price)), field('실제판매가', money(g.real_price)),
            field('절판구분', g.soldout), field('위치분류', g.location), field('발행일자', g.pub_date), field('등록일자', g.reg_date),
            field('수정일자', g.mod_date), field('주매입처', g.main_biz), field('최종주문', g.last_biz), field('매입율', g.buy_rate),
            field('최초매입', g.first_buy), field('최초반품', g.first_return), field('최초판매', g.first_sale), field('', ''),
            field('최종매입', g.last_buy), field('최종반품', g.last_return), field('최종판매', g.last_sale),
          ]}
        </div>
      )}
      <div className="flex min-h-0 flex-1 flex-col">
        <GridBox title="재고현황" className="flex-1">
          <DataGrid columns={goodsStockColumns(branches)} rows={stock.data?.rows ?? []} loading={stock.isFetching} />
        </GridBox>
        <label className="flex items-center gap-1 px-3">
          <input type="checkbox" checked={hideZero} onChange={(e) => setHideZero(e.target.checked)} />
          재고없는 매입처 제외
        </label>
        <GridBox title="이력현황" className="flex-1">
          <DataGrid columns={goodsHistoryColumns} rows={history.data?.rows ?? []} loading={history.isFetching} />
        </GridBox>
        <form
          className="flex items-center gap-2 border-t border-gray-300 px-3 py-1.5"
          onSubmit={(e) => {
            e.preventDefault();
            setRange((r) => ({ from: toYmd(from), to: toYmd(to), run: r.run + 1 }));
          }}
        >
          <span className="text-gray-600">이력 기간</span>
          <input className="field" type="date" required value={from} onChange={(e) => setFrom(e.target.value)} />
          ~
          <input className="field" type="date" required value={to} onChange={(e) => setTo(e.target.value)} />
          <button type="submit" className="btn">검색</button>
        </form>
      </div>
    </Modal>
  );
}
