// 메뉴 구성: 모든 화면이 한 번씩 들어 있고, 권한이 없는 화면은 빠진다
import assert from 'node:assert/strict';
import { test } from 'node:test';
import { MENU, menuFor, SCREENS, type ScreenId } from '../shared/screens.ts';

test('메뉴에는 모든 화면이 한 번씩 있고, 권한대로 분류가 남는다', () => {
  const listed = MENU.flatMap((m) => m.groups.flatMap((g) => g.screens));
  assert.equal(listed.length, new Set(listed).size);
  assert.deepEqual([...listed].sort(), (Object.keys(SCREENS) as ScreenId[]).sort());
  assert.deepEqual(MENU.map((m) => m.category), ['수불관리', '판매관리', '지불관리', '재고관리', '정산관리', '예금관리', '분석관리', '도서관리', '주문관리', '물류관리(I)', '물류관리(II)', '기본관리', '공지사항']);
  assert.deepEqual(menuFor(['bm151', 'bm191']).map((m) => [m.category, m.groups.map((g) => g.title)]), [['판매관리', ['판매현황']], ['분석관리', ['회원분석']]]);
});
