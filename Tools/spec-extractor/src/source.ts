import { readFileSync } from 'node:fs';
import { join } from 'node:path';

/** 접속 정보가 들어 있는 유닛은 읽지 않는다. */
const BLOCKED = /^udataunit$/i;

/** Delphi 소스는 CP949. UTF-8 BOM이 있으면 UTF-8로 읽는다. */
export function readSource(dir: string, unit: string, ext: 'pas' | 'dfm'): string {
  if (!/^\w+$/.test(unit) || BLOCKED.test(unit)) throw new Error(`읽지 않는 유닛: ${unit}`);
  const bytes = readFileSync(join(dir, `${unit}.${ext}`));
  const utf8 = bytes[0] === 0xef && bytes[1] === 0xbb && bytes[2] === 0xbf;
  return new TextDecoder(utf8 ? 'utf-8' : 'euc-kr').decode(bytes);
}
