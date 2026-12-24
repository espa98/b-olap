// 로그인 확인, 사용자 정보, 지점·화면 권한 (uMainForm.AddRights 규칙)
import { createHash, timingSafeEqual } from 'node:crypto';
import { ALL_BRANCHES, SCREENS, type ScreenId } from '../shared/screens.ts';
import type { DataSource } from './db/source.ts';
import type { WebDb } from './webdb.ts';

export interface User {
  empNo: string;
  name: string;
  branchCode: string;
  level: string; // right_ck3
  branches: { code: string; name: string }[];
  /** 운영 중인 지점 전체(display_flag 0). 지점이 열이 되는 화면의 열 */
  operating: { code: string; name: string }[];
  menu: ScreenId[];
}

export class HttpError extends Error {
  status: number;
  constructor(status: number, message: string) {
    super(message);
    this.status = status;
  }
}

const same = (a: string, b: string) =>
  timingSafeEqual(createHash('sha256').update(a).digest(), createHash('sha256').update(b).digest());

/** 비밀번호는 비교에만 쓰고 어디에도 남기지 않는다 */
export async function checkLogin(source: DataSource, id: string, password: string): Promise<string> {
  const [row] = await source.query('select emp_no, password, work_flag from employeemanage where id = :id', { id });
  if (!row || !same(String(row.password ?? ''), password)) throw new HttpError(401, '아이디 또는 비밀번호가 맞지 않습니다');
  if (String(row.work_flag) === '2') throw new HttpError(403, '휴직 계정입니다');
  if (String(row.work_flag) === '3') throw new HttpError(403, '퇴직 계정입니다');
  return String(row.emp_no);
}

export async function loadUser(source: DataSource, webdb: WebDb, empNo: string): Promise<User> {
  const [e] = await source.query(
    'select name, branchcode, right_ck3, work_flag from employeemanage where emp_no = :empNo',
    { empNo },
  );
  if (!e || ['2', '3'].includes(String(e.work_flag))) throw new HttpError(401, '사용할 수 없는 계정입니다');
  const branchCode = String(e.branchcode);
  const level = String(e.right_ck3 ?? '').trim();

  const all = await source.query('select branchcode, name, nickname, display_flag from branch order by branchcode');
  const option = (r: (typeof all)[number]) => ({ code: String(r.branchcode), name: String(r.nickname || r.name) });
  let branches: User['branches'];
  if (level === 'N') {
    branches = [{ code: ALL_BRANCHES, name: '전 지점' }, ...all.filter((r) => String(r.display_flag) === '0').map(option)];
  } else {
    const extra = level === 'B' ? webdb.branchExceptions(empNo) : [];
    const codes = extra.length ? extra : [branchCode];
    branches = all.filter((r) => codes.includes(String(r.branchcode))).map(option);
  }

  const rights = await source.query(`select prog_id, access_flag from ${source.rightTable} where emp_no = :empNo`, { empNo });
  // 원본에 없는 새 화면(프로그램 번호 없음)은 로그인하는 모든 직원에게 연다(2026-12-24 결정)
  const menu = (Object.keys(SCREENS) as ScreenId[]).filter((id) =>
    SCREENS[id].progId === '' || rights.some((r) => String(r.prog_id) === SCREENS[id].progId && !['1', '2'].includes(String(r.access_flag))),
  );
  const operating = all.filter((r) => String(r.display_flag) === '0').map(option);
  return { empNo, name: String(e.name), branchCode, level, branches, operating, menu };
}

export function requireScreen(user: User, screen: ScreenId) {
  if (!user.menu.includes(screen)) throw new HttpError(403, '접근 권한이 없습니다');
}

export function requireBranch(user: User, code: string, { allowAll = false } = {}) {
  if (code === ALL_BRANCHES && !allowAll) throw new HttpError(400, '이 화면은 전 지점 조회를 지원하지 않습니다');
  if (!user.branches.some((b) => b.code === code)) throw new HttpError(403, '허용되지 않은 지점입니다');
}
