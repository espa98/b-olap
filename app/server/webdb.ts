// 웹 전용 DB: 세션, 로그인 실패, 감사 로그, 지점 예외. 업무 DB에는 쓰지 않는다.
import { randomBytes } from 'node:crypto';
import { mkdirSync } from 'node:fs';
import { dirname } from 'node:path';
import { DatabaseSync } from 'node:sqlite';

export const LIMITS = { maxFails: 5, lockMinutes: 15, ipMaxFails: 30, idleMinutes: 60 };

export type WebDb = ReturnType<typeof openWebDb>;

export function openWebDb(path: string, now: () => number = Date.now) {
  if (path !== ':memory:') mkdirSync(dirname(path), { recursive: true });
  const db = new DatabaseSync(path);
  db.exec(`
    create table if not exists session (sid text primary key, emp_no text not null, seen integer not null);
    create table if not exists fail (key text not null, at integer not null);
    create table if not exists audit (at integer not null, emp_no text, event text not null, detail text, ip text);
    create table if not exists branch_exception (emp_no text not null, branchcode text not null, primary key (emp_no, branchcode));
    -- 감사 로그는 고치거나 지울 수 없다(FR-AUD-02)
    create trigger if not exists audit_no_update before update on audit begin select raise(abort, 'audit is append-only'); end;
    create trigger if not exists audit_no_delete before delete on audit begin select raise(abort, 'audit is append-only'); end;
  `);
  const minutes = (n: number) => n * 60_000;
  const failCount = (key: string) =>
    Number(db.prepare('select count(*) n from fail where key = ? and at > ?').get(key, now() - minutes(LIMITS.lockMinutes))!.n);

  return {
    locked: (id: string, ip: string) => failCount(`id:${id}`) >= LIMITS.maxFails || failCount(`ip:${ip}`) >= LIMITS.ipMaxFails,
    addFail(id: string, ip: string) {
      for (const key of [`id:${id}`, `ip:${ip}`]) db.prepare('insert into fail values (?, ?)').run(key, now());
    },
    clearFails: (id: string) => void db.prepare('delete from fail where key = ?').run(`id:${id}`),

    createSession(empNo: string) {
      const sid = randomBytes(32).toString('base64url');
      db.prepare('insert into session values (?, ?, ?)').run(sid, empNo, now());
      return sid;
    },
    /** 유효하면 사번을 돌려주고 사용 시각을 갱신 */
    touchSession(sid: string): string | undefined {
      const row = db.prepare('select emp_no, seen from session where sid = ?').get(sid);
      if (!row) return undefined;
      if (now() - Number(row.seen) > minutes(LIMITS.idleMinutes)) {
        db.prepare('delete from session where sid = ?').run(sid);
        return undefined;
      }
      db.prepare('update session set seen = ? where sid = ?').run(now(), sid);
      return String(row.emp_no);
    },
    endSession: (sid: string) => void db.prepare('delete from session where sid = ?').run(sid),

    audit(event: string, empNo: string | null, ip: string, detail: unknown = null) {
      db.prepare('insert into audit values (?, ?, ?, ?, ?)').run(now(), empNo, event, detail === null ? null : JSON.stringify(detail), ip);
    },
    auditRows: () => db.prepare('select * from audit order by at').all(),
    /** 시험용: 임의의 SQL이 막히는지 확인 */
    run: (sql: string) => db.exec(sql),

    addBranchException: (empNo: string, code: string) =>
      void db.prepare('insert or ignore into branch_exception values (?, ?)').run(empNo, code),
    branchExceptions: (empNo: string) =>
      db.prepare('select branchcode from branch_exception where emp_no = ?').all(empNo).map((r) => String(r.branchcode)),
    close: () => db.close(),
  };
}
