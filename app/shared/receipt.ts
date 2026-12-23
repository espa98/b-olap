// uBM554 '개별 정산현황' 인쇄의 머리글 항목.
// 원본은 열 번호가 갱신되지 않아 거스름돈·교환권 발행 칸에 다른 값이 찍힌다. 웹은 항목에 맞는 값을 쓴다(담당자 답변 2차 4번).
import type { Row } from './screens.ts';

const n = (v: unknown) => Number(v ?? 0);
const won = (v: number) => `${v.toLocaleString('ko-KR')} 원`;

/** 영수증 번호: 포스 고유번호-일자(yymmdd)-순번 */
export const receiptNo = (uniNo: unknown, salecode: string) => `${uniNo ?? ''}-${salecode.slice(2, 8)}-${salecode.slice(8, 12)}`;

export function receiptInfo(sale: Row, head: { branch: string; date: string; pos: string; uniNo: unknown }): string[][] {
  // 판매금액이 음수면 환불 전표
  const refund = n(sale.sale_money) < 0;
  const total = (fields: string[]) => fields.reduce((a, f) => a + n(sale[f]), 0);
  const received = total(refund
    ? ['cash_repay', 'card_repay', 'coupon_repay', 'exchange_repay', 'mileage_repay', 'coupon1_repay', 'coupon2_repay', 'easypay_repay']
    : ['cash_money', 'card_money', 'coupon_money', 'exchange_money', 'mileage_money', 'coupon1_money', 'coupon2_money', 'easypay_money']);
  const kind = refund ? '환불' : '받은';
  return [
    [
      `지 점 명 : ${head.branch}`, `판매일자 : ${head.date}`, `포스번호 : ${head.pos}`,
      `영수증 번호 : ${receiptNo(head.uniNo, String(sale.salecode))}`, `담당자명 : ${sale.emp_name ?? ''}`,
      `회원명 : ${sale.membername ? `${sale.membername} (${sale.mem_no})` : ''}`,
    ],
    [
      `판매금액 : ${won(n(sale.sale_money))}`, `할인금액 : ${won(n(sale.discount))}`,
      `${refund ? '환불할' : '받을'}금액 : ${won(n(sale.dc_money))}`, `${kind}금액 : ${won(received)}`,
      `거스름돈 : ${won(n(sale.return_money))}`,
    ],
    [
      `현금 : ${won(n(sale[refund ? 'cash_repay' : 'cash_money']))}`, `카드 : ${won(n(sale[refund ? 'card_repay' : 'card_money']))}`,
      `상품권 : ${won(n(sale[refund ? 'coupon_repay' : 'coupon_money']))}`,
      `간편결제 : ${won(n(sale[refund ? 'easypay_repay' : 'easypay_money']))}`, `교환권 : ${won(n(sale[refund ? 'exchange_repay' : 'exchange_money']))}`,
      `적립금 : ${won(refund ? -n(sale.mileage_repay) : n(sale.mileage_money))}`,
      `교환권 발행 : ${won(refund ? 0 : n(sale.exchange_repay))}`,
    ],
  ];
}
