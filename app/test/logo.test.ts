import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { test } from 'node:test';

test('로그인·메인 화면의 로고는 글자 로고만 쓰고 아이콘은 넣지 않는다', () => {
  const app = readFileSync(new URL('../web/src/App.tsx', import.meta.url), 'utf-8');
  assert.ok(app.includes("from './assets/logo.png'"), '글자 로고');
  assert.ok(!app.includes('logo.ico'), '아이콘 로고');
});

test('로그인 버튼은 로고 색(#062f6e) 바탕에 흰 글자다', () => {
  const read = (path: string) => readFileSync(new URL(path, import.meta.url), 'utf-8');
  assert.match(read('../web/src/App.tsx'), /<button type="submit" className="btn btn-brand">로그인<\/button>/);
  assert.match(read('../web/src/styles.css'), /\.btn-brand \{[^}]*background: #062f6e;[^}]*color: #fff;/);
});
