import assert from 'node:assert/strict';
import { test } from 'node:test';
import { isAllKind, kindParam } from '../shared/screens.ts';

test('구분 "전체": 이름이 전체이거나 값이 0이면 구분 조건 없음(0)으로 보낸다', () => {
  assert.equal(kindParam({ kind: '5', name: '전체' }), '0');
  assert.equal(kindParam({ kind: '0', name: '기타' }), '0');
  assert.equal(kindParam({ kind: '2', name: '음반' }), '2');
  assert.equal(isAllKind({ kind: '3', name: ' 전체 ' }), true);
});
