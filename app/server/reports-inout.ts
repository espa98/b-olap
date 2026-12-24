// 매입처별 수불현황 (원본에 없는 새 화면, 2026-12-24 요청).
// 매입처별 매입현황(II)(uBM291)와 반품현황(II)(uBM391)의 조회를 그대로 쓰고, 지점·매입처가 같으면 한 줄에 둔다
import { z } from 'zod';
import type { Row } from '../shared/screens.ts';
import { code, define, period, text, type Report } from './report-kit.ts';
import { PURCHASE2_REPORTS } from './reports-purchase2.ts';
import { RETURN2_REPORTS } from './reports-return2.ts';
import { basis } from './reports-return.ts';

const FIELDS = ['commit', 'sellout', 'cashbuy', 'total'].flatMap((k) => [`${k}_ea`, `${k}_money`]);
const compare = (a: unknown, b: unknown) => (String(a) < String(b) ? -1 : String(a) > String(b) ? 1 : 0);

const params = period({ branch: code, kind: code, bizName: text, bizCode: code.optional(), basis });

const bm299 = define('bm299', params, async (source, user, p: z.infer<typeof params>) => {
  // 지점 권한 확인은 두 조회가 한다
  const bought = await PURCHASE2_REPORTS.bm291.run(source, user, p);
  const returned = await RETURN2_REPORTS.bm391.run(source, user, p);
  const rows = new Map<string, Row>();
  const put = (list: Row[], prefix: 'buy' | 'ret') => {
    for (const r of list) {
      const key = `${r.branchcode}|${r.bizcode}`;
      const row = rows.get(key) ?? {
        branchcode: r.branchcode, branchname: r.branchname, bizcode: r.bizcode, bizname: r.bizname,
        ...Object.fromEntries(FIELDS.flatMap((f) => [[`buy_${f}`, 0], [`ret_${f}`, 0]])),
      };
      for (const f of FIELDS) row[`${prefix}_${f}`] = Number(r[f] ?? 0);
      rows.set(key, row);
    }
  };
  put(bought, 'buy');
  put(returned, 'ret');
  return [...rows.values()].sort((a, b) => compare(a.bizname, b.bizname) || compare(a.bizcode, b.bizcode) || compare(a.branchcode, b.branchcode));
});

/** 상세 창은 두 (II) 화면의 것을 쓰고, 조회 권한은 이 화면을 따른다 */
const popups = (side: 'buy' | 'return', from: Record<string, Report>, screen: 'bm291' | 'bm391') => Object.fromEntries(
  ['slips', 'lines', 'by-branch'].map((part) => [`bm299/${side}/${part}`, { ...from[`${screen}/${part}`], screen: 'bm299' } as Report]),
);

export const INOUT_REPORTS: Record<string, Report> = {
  bm299,
  ...popups('buy', PURCHASE2_REPORTS, 'bm291'),
  ...popups('return', RETURN2_REPORTS, 'bm391'),
};
