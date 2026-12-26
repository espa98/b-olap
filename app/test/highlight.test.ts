import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { test } from 'node:test';

test('수불현황 매입금액 열의 강조색은 연한 라임(#fdffec)이다', () => {
  const css = readFileSync(new URL('../web/src/styles.css', import.meta.url), 'utf-8');
  assert.match(css, /\.ag-cell\.hl, \.ag-header-cell\.hl \{ background-color: #fdffec; \}/);
});
