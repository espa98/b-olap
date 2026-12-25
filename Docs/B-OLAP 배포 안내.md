# B-OLAP 배포 안내

작성일 2026-12-24. 대상은 Windows 서버(또는 상시 켜 두는 PC) 1대입니다.
이 문서의 `olap.example.com`, `D:\B-OLAP` 등은 예시이므로 실제 값으로 바꿉니다.
접속 정보(계정, 비밀번호, DB 주소)는 이 문서나 저장소에 적지 않고 서버의 `app/.env`에만 둡니다.

아래 절차는 코드의 설정값을 기준으로 정리한 것이며, **실제 서버에서 실행해 검증한 것은 아닙니다.**

## 1. 구성

```
사용자 브라우저
   │ HTTPS (443)
리버스 프록시 (Caddy)
   │ http://127.0.0.1:3000
B-OLAP (Node.js 하나가 API와 화면 파일을 함께 제공)
   ├─ Oracle (조회 전용)
   ├─ data/web.sqlite   세션·로그인 잠금·감사 로그
   └─ data/warehouse/   DuckDB 저장소 (야간 적재)
```

서버가 계속 떠 있어야 하고 로컬 파일과 Oracle 접속이 필요하므로 Vercel 같은 서버리스 호스팅은 맞지 않습니다.

## 2. 먼저 정할 것

| 접속 범위 | 방법 | 비고 |
| --- | --- | --- |
| 사내에서만 | 사내 DNS 또는 `http://서버IP:3000` | 가장 간단 |
| 외부에서 일부 직원 (권장) | VPN (예: Tailscale) | 포트를 인터넷에 열지 않음 |
| 인터넷 공개 | 도메인 + Caddy | 7장의 보안 점검 필수 |

## 3. 서버 준비

- Node.js 24 이상
- Oracle 64비트 Instant Client (DB가 12.1보다 낮은 11g라서 필요)
- 디스크 여유: DuckDB 파일이 약 670MB이며, 적재 중에는 여유 공간이 더 필요합니다
- 서버에서 Oracle 접속이 되는지 확인
- 소스는 `app/` 폴더를 사용합니다. 모든 명령은 `app/`에서 실행합니다(`data/` 경로가 상대 경로)

## 4. 설정 (`app/.env`)

`app/.env.example`을 복사해 만듭니다.

```
NODE_ENV=production
BOLAP_SOURCE=oracle
BOLAP_ORACLE_USER=(조회 전용 계정)
BOLAP_ORACLE_PASSWORD=(비밀번호)
BOLAP_ORACLE_CONNECT=(접속 문자열)
BOLAP_ORACLE_CLIENT=(Instant Client 폴더)
BOLAP_WEBDB=data/web.sqlite
BOLAP_WAREHOUSE=data/warehouse
HOST=127.0.0.1
PORT=3000
BOLAP_TRUST_PROXY=127.0.0.1
```

| 항목 | 주의 |
| --- | --- |
| `NODE_ENV=production` | 세션 쿠키가 HTTPS 전용이 됩니다. http로 접속하는 사내 구성에서는 넣지 않습니다 |
| `BOLAP_SOURCE` | 운영에서 `sample`은 시작이 거부됩니다. 샘플 비밀번호는 공개되어 있어 외부에 열면 안 됩니다 |
| 계정 | SELECT 권한만 있는 계정을 씁니다. 운영DB라면 세션 수·쿼리 시간 상한을 DBA와 정합니다 |
| `BOLAP_TRUST_PROXY` | 프록시를 쓰면 반드시 적습니다. 없으면 모든 접속이 프록시 IP로 보여 로그인 실패가 쌓이면 전원이 잠깁니다 |
| `HOST` | 프록시가 같은 서버에 있으면 `127.0.0.1`. 프록시 없이 사내에서 직접 접속하면 `0.0.0.0` |
| `BOLAP_TODAY` | 개발DB 시험용입니다. 운영에서는 지웁니다 |

현재 개발 환경은 개발DB(자료 2026-11-30까지)를 보고 있습니다. 실제 업무에 쓰려면 운영DB의 조회 전용 계정이 필요합니다.

## 5. 설치와 첫 실행

```
cd D:\B-OLAP\app
npm ci
npm test
npm run build
npm run etl -- daily
npm start
```

- 첫 `etl`은 전 기간을 적재합니다(개발DB 기준 약 8분 30초).
- `npm run dev`는 개발용이므로 배포에 쓰지 않습니다.
- 서버에서 `http://127.0.0.1:3000`이 열리는지 확인합니다.

## 6. 도메인과 HTTPS

1. 도메인을 준비합니다(회사 도메인의 하위 도메인 또는 신규 구입).
2. DNS A 레코드를 서버의 공인 IP로 지정합니다. 공인 IP는 고정 IP가 좋습니다.
3. 공유기·방화벽에서 **80, 443만** 서버로 전달합니다. 3000, 5173, Oracle 포트는 열지 않습니다.
4. Caddy를 설치하고 `C:\caddy\Caddyfile`을 만듭니다.

```
olap.example.com {
    reverse_proxy 127.0.0.1:3000
}
```

```
caddy run --config C:\caddy\Caddyfile
```

인증서는 Caddy가 자동으로 발급하고 갱신합니다.

### VPN(Tailscale)을 쓰는 경우

도메인·포트 열기가 필요 없습니다. 서버와 사용자 기기에 Tailscale을 설치하고, 서버에서 실행합니다.

```
tailscale serve --bg 3000
```

표시되는 `https://….ts.net` 주소로 접속합니다. `.env`는 4장과 같습니다.

## 7. 외부 공개 전 보안 점검

- [ ] **2단계 확인 없음**: PRD(FR-AUTH-07)의 이메일 인증번호는 선택 사항이며 서버에 구현되어 있지 않습니다. 인터넷 공개 전에 추가를 검토합니다.
- [ ] **약한 비밀번호**: 기존 프로그램의 비밀번호를 그대로 씁니다. 공개 전에 변경을 안내합니다.
- [ ] **회원 개인정보**: DB에 포함되어 있습니다. 서버, DuckDB 파일, 백업본을 DB와 같은 수준으로 보호합니다.
- [ ] 노출 포트는 80·443뿐인지 외부망에서 확인합니다.
- [ ] 과거에 평문으로 쓰인 DB 비밀번호·API 키는 교체합니다.

현재 적용된 보호: 계정당 로그인 5회 실패 시 15분 잠금(IP당 30회), 60분 미사용 시 세션 만료, 감사 로그(수정·삭제 방지).

## 8. 상시 운영

### Windows 서비스 등록

NSSM을 사용하는 예입니다(관리자 권한).

```
nssm install B-OLAP "C:\Program Files\nodejs\node.exe" --env-file-if-exists=.env server/main.ts
nssm set B-OLAP AppDirectory D:\B-OLAP\app
nssm set B-OLAP AppStdout D:\B-OLAP\logs\api.log
nssm set B-OLAP AppStderr D:\B-OLAP\logs\api.log
nssm start B-OLAP

nssm install B-OLAP-ETL "C:\Program Files\nodejs\node.exe" --env-file-if-exists=.env server/etl/run.ts schedule
nssm set B-OLAP-ETL AppDirectory D:\B-OLAP\app
nssm set B-OLAP-ETL AppStdout D:\B-OLAP\logs\etl.log
nssm set B-OLAP-ETL AppStderr D:\B-OLAP\logs\etl.log
nssm start B-OLAP-ETL

sc.exe create caddy start= auto binPath= "C:\caddy\caddy.exe run --config C:\caddy\Caddyfile"
sc.exe start caddy
```

`logs` 폴더는 미리 만듭니다.

### 적재

- `schedule`은 매일 02:00 적재, 토요일 04:00 비교를 실행합니다. DB 백업·배치 시간과 겹치는지 DBA에게 확인합니다.
- 상태 확인: `npm run etl -- status`
- 적재가 실패하면 전날 파일로 계속 조회합니다. **알림 메일은 없으므로** `etl.log`를 주기적으로 확인합니다.

### 백업

- `app/data/web.sqlite`: 감사 로그가 있으므로 정기 백업합니다(서비스를 멈추고 복사하면 안전합니다).
- `app/.env`: 별도의 안전한 곳에 보관합니다.
- `app/data/warehouse/`: 다시 적재할 수 있어 필수는 아닙니다.

## 9. 업데이트

```
nssm stop B-OLAP
nssm stop B-OLAP-ETL
git pull
cd app
npm ci
npm run build
npm run etl -- daily
nssm start B-OLAP
nssm start B-OLAP-ETL
```

공개 저장소의 사본은 일부 값을 가려 둔 것이며 `.env`는 포함되지 않습니다.
문제가 있으면 이전 커밋으로 되돌린 뒤 `npm ci`, `npm run build`를 다시 실행합니다.

## 10. 배포 후 확인

- [ ] 로그인할 직원의 `employeemanage.right_ck2`가 `1`인지 확인한다(아니면 로그인할 수 없다)
- [ ] `https://도메인`에서 로그인 화면이 열린다
- [ ] 실제 계정으로 로그인되고, 권한에 없는 메뉴는 보이지 않는다
- [ ] 조회 결과 아래에 저장소 기준일 또는 "실시간"이 표시된다
- [ ] 표본 화면의 합계가 기존 프로그램과 같다
- [ ] 엑셀 저장과 인쇄가 된다
- [ ] 서버를 재부팅한 뒤 서비스가 자동으로 켜진다
- [ ] 다음 날 `etl.log`에 적재 완료가 있다

## 11. 모바일

접속 방법은 위와 같습니다. 화면은 아직 PC용이라 휴대폰에서는 왼쪽 메뉴가 화면을 많이 차지하고 표가 잘립니다.
휴대폰에서 쓰려면 화면 맞춤 작업이 별도로 필요합니다.
