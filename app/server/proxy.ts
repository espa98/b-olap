// 리버스 프록시 뒤에서 실제 접속 IP를 알기 위한 설정.
// 믿는 프록시의 주소를 정확히 적는다. 모두 믿으면 X-Forwarded-For를 꾸며 잠금과 감사 로그를 속일 수 있다.
import { isIP } from 'node:net';

export function parseTrustProxy(value: string | undefined): string[] | false {
  const list = (value ?? '').split(',').map((s) => s.trim()).filter(Boolean);
  for (const item of list) {
    const [address, prefix, ...rest] = item.split('/');
    const version = isIP(address);
    const bits = version === 4 ? 32 : 128;
    const badPrefix = prefix !== undefined && !(/^\d{1,3}$/.test(prefix) && +prefix > 0 && +prefix <= bits);
    if (!version || badPrefix || rest.length) {
      throw new Error(`BOLAP_TRUST_PROXY는 프록시의 IP 또는 대역(예: 127.0.0.1,10.0.0.0/24)을 적습니다: ${item}`);
    }
  }
  return list.length ? list : false;
}
