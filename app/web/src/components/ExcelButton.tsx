import { useState } from 'react';
import type { Workbook } from 'exceljs';
import type { ScreenId } from '../../../shared/screens.ts';
import { saveExcel } from '../excelLazy.ts';

export function ExcelButton(props: {
  screen: ScreenId;
  rows: number;
  condition: string;
  name: string;
  /** 단추가 둘 이상일 때의 이름 */
  label?: string;
  build?: (x: typeof import('../excel.ts')) => Workbook;
  /** 저장 전에 더 읽어야 하는 자료가 있으면 */
  prepare?: () => Promise<(x: typeof import('../excel.ts')) => Workbook>;
}) {
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState('');
  const save = async () => {
    setBusy(true);
    setError('');
    try {
      const build = props.prepare ? await props.prepare() : props.build!;
      await saveExcel({ screen: props.screen, rows: props.rows, condition: props.condition }, props.name, build);
    } catch (e) {
      setError((e as Error).message);
    } finally {
      setBusy(false);
    }
  };
  return (
    <>
      {error && <span role="alert" className="self-center text-red-700">{error}</span>}
      <button type="button" className="btn" disabled={!props.rows || busy} onClick={save}>
        {busy ? '만드는 중…' : (props.label ?? '엑셀저장')}
      </button>
    </>
  );
}
