import { existsSync } from 'node:fs';
import { resolve } from 'node:path';
import cookie from '@fastify/cookie';
import fastifyStatic from '@fastify/static';
import Fastify, { type FastifyRequest } from 'fastify';
import { z } from 'zod';
import type { FindResult } from '../shared/find.ts';
import { SCREENS, type Me, type QueryResult, type ScreenId } from '../shared/screens.ts';
import { checkLogin, HttpError, loadUser, requireScreen, type User } from './auth.ts';
import type { DataSource } from './db/source.ts';
import { findBody, find, maskName } from './find.ts';
import { home, homeParams } from './home.ts';
import { REPORTS } from './reports.ts';
import { route } from './router.ts';
import type { Warehouse } from './etl/warehouse.ts';
import type { WebDb } from './webdb.ts';

const COOKIE = 'bolap_sid';
const loginBody = z.object({ id: z.string().min(1).max(30), password: z.string().min(1).max(100) });
/** 화면에서 일어나는 일(FR-AUD-01). 조회·로그인은 서버가 직접 남긴다 */
const auditBody = z.object({
  event: z.enum(['screen_open', 'excel', 'print']),
  screen: z.enum(Object.keys(SCREENS) as [ScreenId, ...ScreenId[]]),
  rows: z.number().int().min(0).optional(),
  condition: z.string().max(300).optional(),
});

export async function buildApp(
  source: DataSource,
  webdb: WebDb,
  { secureCookie = false, logger = false, warehouse = undefined as Warehouse | undefined, trustProxy = false as string[] | false } = {},
) {
  // 믿는 프록시가 보낸 X-Forwarded-For만 접속 IP로 쓴다
  const app = Fastify({ logger, bodyLimit: 16 * 1024, trustProxy });
  await app.register(cookie);

  app.setErrorHandler((error, request, reply) => {
    if (error instanceof HttpError) return reply.code(error.status).send({ message: error.message });
    if (error instanceof z.ZodError) return reply.code(400).send({ message: error.issues[0].message });
    const status = (error as { statusCode?: number }).statusCode ?? 500;
    if (status >= 500) request.log.error(error);
    return reply.code(status).send({ message: status >= 500 ? '일시적인 오류가 발생했습니다. 잠시 후 다시 시도하세요' : '잘못된 요청입니다' });
  });

  const currentUser = async (request: FastifyRequest): Promise<User> => {
    const sid = request.cookies[COOKIE];
    const empNo = sid ? webdb.touchSession(sid) : undefined;
    if (!empNo) throw new HttpError(401, '다시 로그인하세요');
    return loadUser(source, empNo); // 권한은 요청마다 다시 읽는다
  };

  let warnedProxy = false;
  app.addHook('onRequest', async (request) => {
    if (!trustProxy && !warnedProxy && request.headers['x-forwarded-for']) {
      warnedProxy = true;
      request.log.warn('X-Forwarded-For를 받았지만 BOLAP_TRUST_PROXY가 없어 무시합니다. 프록시 뒤라면 모든 접속이 같은 IP로 잠깁니다');
    }
  });

  // JSON 본문만 받는다(다른 사이트의 폼 전송 차단)
  app.addHook('onRequest', async (request) => {
    if (request.method === 'POST' && !request.headers['content-type']?.startsWith('application/json')) {
      throw new HttpError(415, '잘못된 요청입니다');
    }
  });

  app.post('/api/login', async (request, reply) => {
    const { id, password } = loginBody.parse(request.body);
    if (webdb.locked(id, request.ip)) {
      webdb.audit('login_locked', null, request.ip, { id });
      throw new HttpError(429, '로그인 실패가 많아 잠시 잠겼습니다. 15분 뒤에 다시 시도하세요');
    }
    let empNo: string;
    try {
      empNo = await checkLogin(source, id, password);
    } catch (error) {
      webdb.addFail(id, request.ip);
      webdb.audit('login_fail', null, request.ip, { id });
      throw error;
    }
    webdb.clearFails(id);
    webdb.audit('login', empNo, request.ip);
    reply.setCookie(COOKIE, webdb.createSession(empNo), { httpOnly: true, sameSite: 'strict', secure: secureCookie, path: '/' });
    return { ok: true };
  });

  app.post('/api/logout', async (request, reply) => {
    const sid = request.cookies[COOKIE];
    if (sid) {
      const empNo = webdb.touchSession(sid);
      if (empNo) webdb.audit('logout', empNo, request.ip);
      webdb.endSession(sid);
    }
    reply.clearCookie(COOKIE, { path: '/' });
    return { ok: true };
  });

  app.get('/api/me', async (request): Promise<Me> => {
    const user = await currentUser(request);
    const kinds = await source.query('select kind, kindname from branch_kind order by kind');
    return {
      name: user.name,
      branchCode: user.branchCode,
      branches: user.branches,
      operatingBranches: user.operating,
      menu: user.menu,
      kinds: kinds.map((k) => ({ kind: String(k.kind), name: String(k.kindname) })),
      source: source.kind,
    };
  });

  app.post('/api/audit', async (request) => {
    const user = await currentUser(request);
    const { event, screen, ...detail } = auditBody.parse(request.body);
    if (!user.menu.includes(screen)) {
      webdb.audit('denied', user.empNo, request.ip, { event, screen });
      requireScreen(user, screen);
    }
    webdb.audit(event, user.empNo, request.ip, { screen, ...detail });
    return { ok: true };
  });

  // POST로 받는다: 검색어(회원 이름 등)가 URL과 접속 로그에 남지 않게
  app.post('/api/find', async (request): Promise<FindResult> => {
    const user = await currentUser(request);
    const body = findBody.parse(request.body);
    const result = await find(source, user, body);
    if (body.target === 'member') {
      webdb.audit('find', user.empNo, request.ip, { target: body.target, q: maskName(body.q), rows: result.rows.length });
    }
    return result;
  });

  app.get('/api/home', async (request) => {
    const user = await currentUser(request);
    const started = Date.now();
    const params = homeParams.parse(request.query);
    const result = await home(source, user, params);
    webdb.audit('query', user.empNo, request.ip, { path: 'home', params, rows: result.rows.length, ms: Date.now() - started });
    return result;
  });

  for (const [path, report] of Object.entries(REPORTS)) {
    app.get(`/api/reports/${path}`, async (request): Promise<QueryResult> => {
      const user = await currentUser(request);
      const started = Date.now();
      try {
        requireScreen(user, report.screen);
        const params = report.params.parse(request.query) as { to?: string };
        // 권한은 위에서 업무 DB로 확인했고(DR-ORA-05), 자료 조회만 저장소로 보낼 수 있다
        const target = await route(report.screen, params, source, warehouse, request.log);
        const rows = await report.run(target.source, user, params);
        const from = target.origin();
        const origin = from === 'live' ? { source: from } : { source: from, asOf: target.asOf! };
        webdb.audit('query', user.empNo, request.ip, { path, params, ...origin, rows: rows.length, ms: Date.now() - started });
        return { rows, meta: { ...origin, sample: source.kind === 'sample', queriedAt: new Date().toISOString() } };
      } catch (error) {
        if (error instanceof HttpError && error.status === 403) {
          webdb.audit('denied', user.empNo, request.ip, { path, query: request.query });
        }
        throw error;
      }
    });
  }

  const dist = resolve(import.meta.dirname, '../web/dist');
  if (existsSync(dist)) await app.register(fastifyStatic, { root: dist });

  return app;
}
