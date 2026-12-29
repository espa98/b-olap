import { useQuery, useQueryClient } from '@tanstack/react-query';
import { useEffect, useState, type FormEvent } from 'react';
import { menuFor, SCREENS, type Me, type ScreenId } from '../../shared/screens.ts';
import { api, ApiError } from './api.ts';
import logoText from './assets/logo.png';
import { Bm2991, Bm2992, Bm2993, Bm2994, Bm2995 } from './screens/inout.tsx';
import { Bm1011, Bm1012, Bm1013, Bm1014, Bm1015, Bm1016, Bm1023, Bm581, Bm589, Bm598 } from './screens/analysis.tsx';
import { Bm593, Bm594, Bm595, Bm596, Bm597 } from './screens/trade.tsx';
import * as trend from './screens/trend.tsx';
import { Bm153, Bm154, Bm155, Bm562, Bm584, Bm585 } from './screens/category.tsx';
import { Bm191, Bm192, Bm193, Bm194, Bm195, Bm196, Bm197 } from './screens/member.tsx';
import { Bm251, Bm252, Bm254, Bm255, Bm256, Bm257, Bm351, Bm352, Bm354, Bm356, Bm357 } from './screens/purchase.tsx';
import { Bm299, Bm253, Bm258, Bm291, Bm295, Bm353, Bm358, Bm391, Bm395 } from './screens/purchase2.tsx';
import { Bm355, Bm359 } from './screens/returns3.tsx';
import { Bm951, Bm952, Bm953, Bm957 } from './screens/stock.tsx';
import { Bm923, Bm931, Bm954, Bm955, Bm956, Bm977, Bm978 } from './screens/stock2.tsx';
import { Bm971, Bm972, Bm973, Bm974 } from './screens/stockflow.tsx';
import { Bm486, Bm487, Bm488 } from './screens/deposit.tsx';
import { Bm451, Bm453, Bm454, Bm455, Bm456, Bm457, Bm458 } from './screens/special.tsx';
import { Bm452, Bm459, Bm460, Bm461 } from './screens/ledger.tsx';
import { Bm410, Bm415, Bm419, Bm423, Bm450 } from './screens/slips.tsx';
import { Bm713, Bm7113, Bm753, Bm755, Bm756 } from './screens/pay.tsx';
import { Bm757, Bm758, Bm759, Bm761 } from './screens/pay2.tsx';
import { Bm751, Bm752, Bm760 } from './screens/biz-ledger.tsx';
import { Bm772, Bm773, Bm774 } from './screens/balance.tsx';
import { Bm706, Bm709 } from './screens/adjust.tsx';
import { Bm123, Bm135 } from './screens/basic.tsx';
import { Bm531, Bm532, Bm533 } from './screens/best.tsx';
import { Bm166, Bm167, Bm168 } from './screens/order.tsx';
import { Bm981, Bm982, Bm983 } from './screens/logis.tsx';
import { Bm811, Bm851, Bm852, Bm853, Bm854, Bm985, Bm986, Bm987 } from './screens/logis2.tsx';
import { Bm151 } from './screens/Bm151.tsx';
import { Bm152 } from './screens/Bm152.tsx';
import { Bm654 } from './screens/Bm654.tsx';
import { Bm661 } from './screens/Bm661.tsx';
import { Bm552, Bm553, Bm554, Bm555, Bm556, Bm557, Bm558, Bm559, Bm572, Bm574, Bm575 } from './screens/pos.tsx';
import { Bm551, Bm560, Bm561, Bm571, Bm573, Bm660 } from './screens/branch.tsx';
import { Bm651 } from './screens/Bm651.tsx';
import { Bm659 } from './screens/Bm659.tsx';
import { Home } from './screens/Home.tsx';

const PAGES = { bm2991: Bm2991, bm2992: Bm2992, bm2993: Bm2993, bm2994: Bm2994, bm2995: Bm2995, bm985: Bm985, bm986: Bm986, bm987: Bm987, bm811: Bm811, bm851: Bm851, bm852: Bm852, bm853: Bm853, bm854: Bm854, bm981: Bm981, bm982: Bm982, bm983: Bm983, bm166: Bm166, bm167: Bm167, bm168: Bm168, bm531: Bm531, bm532: Bm532, bm533: Bm533, bm123: Bm123, bm135: Bm135, bm713: Bm713, bm7113: Bm7113, bm755: Bm755, bm756: Bm756, bm753: Bm753, bm757: Bm757, bm758: Bm758, bm759: Bm759, bm761: Bm761, bm751: Bm751, bm760: Bm760, bm752: Bm752, bm772: Bm772, bm773: Bm773, bm774: Bm774, bm299: Bm299, bm706: Bm706, bm709: Bm709, bm410: Bm410, bm415: Bm415, bm450: Bm450, bm419: Bm419, bm423: Bm423, bm452: Bm452, bm459: Bm459, bm460: Bm460, bm461: Bm461, bm451: Bm451, bm453: Bm453, bm454: Bm454, bm455: Bm455, bm456: Bm456, bm457: Bm457, bm458: Bm458, bm486: Bm486, bm487: Bm487, bm488: Bm488, bm971: Bm971, bm972: Bm972, bm973: Bm973, bm974: Bm974, bm954: Bm954, bm955: Bm955, bm956: Bm956, bm923: Bm923, bm931: Bm931, bm977: Bm977, bm978: Bm978, bm951: Bm951, bm952: Bm952, bm953: Bm953, bm957: Bm957, bm251: Bm251, bm252: Bm252, bm254: Bm254, bm255: Bm255, bm256: Bm256, bm257: Bm257,
  bm351: Bm351, bm352: Bm352, bm354: Bm354, bm356: Bm356, bm357: Bm357,
  bm253: Bm253, bm258: Bm258, bm291: Bm291, bm295: Bm295,
  bm353: Bm353, bm355: Bm355, bm358: Bm358, bm359: Bm359, bm391: Bm391, bm395: Bm395,
  bm151: Bm151, bm152: Bm152, bm651: Bm651, bm654: Bm654, bm659: Bm659, bm661: Bm661,
  bm552: Bm552, bm553: Bm553, bm554: Bm554, bm555: Bm555, bm556: Bm556, bm557: Bm557, bm558: Bm558, bm559: Bm559,
  bm572: Bm572, bm574: Bm574, bm575: Bm575,
  bm551: Bm551, bm560: Bm560, bm561: Bm561, bm571: Bm571, bm573: Bm573, bm660: Bm660,
  bm1011: Bm1011, bm1012: Bm1012, bm1013: Bm1013, bm1014: Bm1014, bm1015: Bm1015, bm1016: Bm1016, bm1023: Bm1023,
  bm581: Bm581, bm589: Bm589, bm598: Bm598,
  bm593: Bm593, bm594: Bm594, bm595: Bm595, bm596: Bm596, bm597: Bm597,
  bm582: trend.Bm582, bm583: trend.Bm583, bm591: trend.Bm591, bm592: trend.Bm592, bm563: trend.Bm563,
  bm586: trend.Bm586, bm587: trend.Bm587, bm588: trend.Bm588, bm992: trend.Bm992,
  bm994: trend.Bm994, bm995: trend.Bm995, bm996: trend.Bm996, bm997: trend.Bm997, bm998: trend.Bm998,
  bm153: Bm153, bm154: Bm154, bm155: Bm155, bm562: Bm562, bm584: Bm584, bm585: Bm585,
  bm191: Bm191, bm192: Bm192, bm193: Bm193, bm194: Bm194, bm195: Bm195, bm196: Bm196, bm197: Bm197 };

export function App() {
  const client = useQueryClient();
  const me = useQuery({ queryKey: ['me'], queryFn: () => api<Me>('me') });

  useEffect(() => {
    const onLogout = () => client.resetQueries();
    window.addEventListener('bolap:logout', onLogout);
    return () => window.removeEventListener('bolap:logout', onLogout);
  }, [client]);

  if (me.isPending) return <p className="p-6">불러오는 중…</p>;
  if (me.error) {
    if (me.error instanceof ApiError && me.error.status === 401) return <Login onDone={() => client.resetQueries()} />;
    return <p className="p-6 text-red-700" role="alert">{me.error.message}</p>;
  }
  return <Frame key={me.data.name} me={me.data} onLogout={() => api('logout', { body: {} }).then(() => client.resetQueries())} />;
}

function Login({ onDone }: { onDone: () => void }) {
  const [id, setId] = useState('');
  const [password, setPassword] = useState('');
  const [message, setMessage] = useState('');
  const submit = async (e: FormEvent) => {
    e.preventDefault();
    try {
      await api('login', { body: { id, password } });
      onDone();
    } catch (error) {
      setMessage((error as Error).message);
    }
  };
  return (
    <main className="app-bg flex h-full items-center justify-center">
      <form onSubmit={submit} className="flex w-80 flex-col gap-3 rounded-3xl bg-white/80 p-7 shadow-lg">
        <h1 className="flex justify-center"><Logo /></h1>
        <p className="text-center font-semibold text-gray-600">종로서적 영업관리 조회 시스템</p>
        <input className="field" placeholder="아이디" aria-label="아이디" autoFocus required value={id} onChange={(e) => setId(e.target.value)} />
        <input className="field" type="password" placeholder="비밀번호" aria-label="비밀번호" required value={password} onChange={(e) => setPassword(e.target.value)} />
        <button type="submit" className="btn btn-brand">로그인</button>
        <p role="alert" className="min-h-5 text-red-700">{message}</p>
        <p className="text-center text-xs text-gray-500">비밀번호 변경은 영업관리에서 하세요.</p>
      </form>
    </main>
  );
}

function Frame({ me, onLogout }: { me: Me; onLogout: () => void }) {
  const [tabs, setTabs] = useState<ScreenId[]>([]);
  const [current, setCurrent] = useState<ScreenId>();
  /** 첫 화면은 Home. 메뉴나 탭을 고르면 벗어난다 */
  const [atHome, setAtHome] = useState(true);
  const active = atHome ? undefined : current;
  const menu = menuFor(me.menu);
  const [group, setGroup] = useState(menu[0]?.groups[0]?.title);
  const screens = menu.flatMap((m) => m.groups).find((g) => g.title === group)?.screens ?? [];
  /** 접어 둔 분류. 처음에는 모두 접는다 */
  const [closed, setClosed] = useState<string[]>(() => menu.map((m) => m.category));
  const toggle = (category: string) =>
    setClosed((c) => (c.includes(category) ? c.filter((x) => x !== category) : [...c, category]));
  /** 탭을 고르면 그 화면이 속한 소묶음을 함께 편다 */
  const show = (id: ScreenId) => {
    setAtHome(false);
    setCurrent(id);
    const category = menu.find((m) => m.groups.some((g) => g.screens.includes(id)));
    const owner = category?.groups.find((g) => g.screens.includes(id));
    if (!category || !owner) return;
    setGroup(owner.title);
    setClosed((c) => c.filter((x) => x !== category.category));
  };
  const open = (id: ScreenId) => {
    if (!tabs.includes(id)) api('audit', { body: { event: 'screen_open', screen: id } }).catch(() => {});
    setTabs((t) => (t.includes(id) ? t : [...t, id]));
    setAtHome(false);
    setCurrent(id);
  };
  const close = (id: ScreenId) => {
    const rest = tabs.filter((t) => t !== id);
    setTabs(rest);
    if (current === id) setCurrent(rest.at(-1));
  };

  const branch = me.branches.find((b) => b.code === me.branchCode)?.name ?? me.branchCode;

  return (
    <div className="app-bg flex h-full gap-3 p-3">
      <div className="side flex w-44 shrink-0 flex-col gap-3 p-2">
        <div className="flex h-12 shrink-0 items-center justify-center rounded-2xl bg-white"><Logo /></div>
        <nav aria-label="메뉴 묶음" className="flex min-h-0 flex-1 flex-col gap-3 overflow-y-auto whitespace-nowrap [scrollbar-width:none]">
          <button
            type="button" aria-current={atHome} onClick={() => setAtHome(true)}
            className="flex shrink-0 cursor-pointer items-center gap-2 rounded-full px-3 py-0.5 font-bold text-white hover:bg-white/15 aria-[current=true]:bg-[#e9fc87] aria-[current=true]:text-[#103d40]"
          >
            <Icon path={ICONS.Home} />Home
          </button>
          {menu.map((m) => {
            const opened = !closed.includes(m.category);
            return (
              <div key={m.category} className="flex shrink-0 flex-col gap-1">
                <button
                  type="button" aria-expanded={opened} onClick={() => toggle(m.category)}
                  className="flex cursor-pointer items-center gap-2 rounded-full px-3 py-0.5 font-bold text-white hover:bg-white/15"
                >
                  <Icon path={ICONS[m.category]} />{m.category}
                </button>
                {opened && m.groups.map((g) => (
                  <button key={g.title} type="button" className="pill" aria-current={!atHome && g.title === group} onClick={() => { setAtHome(false); setGroup(g.title); }}>
                    {g.title}
                  </button>
                ))}
              </div>
            );
          })}
        </nav>
      </div>
      <div className="flex min-w-0 flex-1 flex-col gap-1.5">
        <header className="flex min-h-11 items-center gap-3">
          <div className="min-w-0">
            <p className="truncate text-lg leading-6 font-bold">안녕하세요, {me.name}님</p>
            <p className="truncate pl-[5px] font-semibold text-zinc-600">{branch} · {new Date().toLocaleDateString('ko-KR')}</p>
          </div>
          <div className="panel ml-auto flex shrink-0 items-center gap-3 rounded-full! py-1.5 pr-4 pl-1.5">
            <span aria-hidden className="flex size-8 items-center justify-center rounded-full bg-zinc-800 font-bold text-white">{me.name.slice(0, 1)}</span>
            {me.source === 'sample' && <span className="whitespace-nowrap rounded-full bg-orange-500 px-2.5 py-0.5 text-white">샘플 데이터</span>}
            <button type="button" className="cursor-pointer whitespace-nowrap hover:underline" onClick={onLogout}>로그아웃</button>
          </div>
        </header>
        {!atHome && (
          <nav aria-label={`${group ?? ''} 화면`} className="panel flex max-h-28 shrink-0 flex-wrap gap-x-6 gap-y-1 overflow-auto px-5 py-1.5">
            {screens.map((id) => (
              <button key={id} type="button" className="tab" aria-current={id === current} onClick={() => open(id)}>
                {SCREENS[id].title}
              </button>
            ))}
          </nav>
        )}
        {tabs.length > 0 && (
          <div className="flex shrink-0 flex-wrap gap-1.5">
            {tabs.map((id) => (
              <div key={id} className={`flex items-center gap-2 rounded-full border py-0.5 pr-2.5 pl-3.5 ${id === active ? 'border-zinc-800 bg-white font-bold' : 'border-transparent bg-white/45 hover:bg-white/75'}`}>
                <button type="button" className="cursor-pointer" onClick={() => show(id)}>{SCREENS[id].title}</button>
                <button type="button" className="cursor-pointer text-zinc-500 hover:text-zinc-900" aria-label={`${SCREENS[id].title} 닫기`} onClick={() => close(id)}>×</button>
              </div>
            ))}
          </div>
        )}
        <main className={atHome ? 'flex min-h-0 flex-1 flex-col gap-1.5' : 'hidden'} aria-label="Home"><Home /></main>
        {!atHome && tabs.length === 0 && <p className="panel flex-1 p-6 text-zinc-600">{me.menu.length ? '메뉴에서 화면을 선택하세요.' : '접근할 수 있는 화면이 없습니다.'}</p>}
        {tabs.map((id) => {
          const Page = PAGES[id];
          return (
            <main key={id} className={id === active ? 'flex min-h-0 flex-1 flex-col' : 'hidden'} aria-label={SCREENS[id].title}>
              <Page me={me} active={id === active} />
            </main>
          );
        })}
      </div>
    </div>
  );
}

/** 왼쪽 메뉴 분류별 선 아이콘(24×24) */
const ICONS: Record<string, string> = {
  Home: 'M3 11l9-8 9 8M5 10v11h14V10',
  수불관리: 'M3 8l9-5 9 5v8l-9 5-9-5zM3 8l9 5 9-5M12 13v8',
  판매관리: 'M3 4h2l2.5 11h10L20 7H6M9 20h.01M17 20h.01',
  지불관리: 'M3 6h18v12H3zM3 10h18M7 15h4',
  재고관리: 'M4 4h7v7H4zM13 4h7v7h-7zM4 13h7v7H4zM13 13h7v7h-7z',
  정산관리: 'M6 3h12v18H6zM9 7h6M9 12h.01M12 12h.01M15 12h.01M9 16h.01M12 16h.01M15 16h.01',
  예금관리: 'M3 10l9-6 9 6zM5 10v8M10 10v8M14 10v8M19 10v8M3 20h18',
  분석관리: 'M4 20V10M10 20V4M16 20v-7M3 20h18',
  도서관리: 'M4 5c3-1 6-1 8 1 2-2 5-2 8-1v14c-3-1-6-1-8 1-2-2-5-2-8-1zM12 6v14',
  주문관리: 'M6 4h12v17H6zM9 4V3h6v1M9 10h6M9 14h6M9 18h3',
  '물류관리(I)': 'M2 6h12v10H2zM14 9h4l3 3v4h-7M6 19h.01M17 19h.01',
  '물류관리(II)': 'M3 7h11v4H3zM10 13h11v4H10zM17 5l4 4-4 4M7 19l-4-4 4-4',
  기본관리: 'M4 21V5l8-2v18M12 9h8v12M3 21h18M7 8h2M7 12h2M15 13h2M15 17h2',
  공지사항: 'M4 10v4h3l8 5V5L7 10zM18 9c1 1 1 5 0 6',
};

function Icon({ path }: { path?: string }) {
  return (
    <svg aria-hidden viewBox="0 0 24 24" className="size-4 shrink-0" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
      <path d={path} />
    </svg>
  );
}

/** 종로서적 글자 로고. multiply로 흰 바탕을 배경에 녹인다 */
function Logo() {
  return <img src={logoText} alt="종로서적" className="h-[26px] mix-blend-multiply" />;
}
