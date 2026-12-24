import { useQuery, useQueryClient } from '@tanstack/react-query';
import { useEffect, useState, type FormEvent } from 'react';
import { menuFor, SCREENS, type Me, type ScreenId } from '../../shared/screens.ts';
import { api, ApiError } from './api.ts';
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
import { Bm151 } from './screens/Bm151.tsx';
import { Bm152 } from './screens/Bm152.tsx';
import { Bm654 } from './screens/Bm654.tsx';
import { Bm661 } from './screens/Bm661.tsx';
import { Bm552, Bm553, Bm554, Bm555, Bm556, Bm557, Bm558, Bm559, Bm572, Bm574, Bm575 } from './screens/pos.tsx';
import { Bm551, Bm560, Bm561, Bm571, Bm573, Bm660 } from './screens/branch.tsx';
import { Bm651 } from './screens/Bm651.tsx';
import { Bm659 } from './screens/Bm659.tsx';

const PAGES = { bm713: Bm713, bm7113: Bm7113, bm755: Bm755, bm756: Bm756, bm753: Bm753, bm757: Bm757, bm758: Bm758, bm759: Bm759, bm761: Bm761, bm751: Bm751, bm760: Bm760, bm752: Bm752, bm772: Bm772, bm773: Bm773, bm774: Bm774, bm299: Bm299, bm706: Bm706, bm709: Bm709, bm410: Bm410, bm415: Bm415, bm450: Bm450, bm419: Bm419, bm423: Bm423, bm452: Bm452, bm459: Bm459, bm460: Bm460, bm461: Bm461, bm451: Bm451, bm453: Bm453, bm454: Bm454, bm455: Bm455, bm456: Bm456, bm457: Bm457, bm458: Bm458, bm486: Bm486, bm487: Bm487, bm488: Bm488, bm971: Bm971, bm972: Bm972, bm973: Bm973, bm974: Bm974, bm954: Bm954, bm955: Bm955, bm956: Bm956, bm923: Bm923, bm931: Bm931, bm977: Bm977, bm978: Bm978, bm951: Bm951, bm952: Bm952, bm953: Bm953, bm957: Bm957, bm251: Bm251, bm252: Bm252, bm254: Bm254, bm255: Bm255, bm256: Bm256, bm257: Bm257,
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
    <main className="flex h-full items-center justify-center bg-gray-100">
      <form onSubmit={submit} className="flex w-80 flex-col gap-3 rounded border border-gray-300 bg-white p-6">
        <h1 className="text-center text-xl font-bold">B-OLAP</h1>
        <p className="text-center text-gray-600">종로서적 영업관리 조회 시스템</p>
        <input className="field" placeholder="아이디" aria-label="아이디" autoFocus required value={id} onChange={(e) => setId(e.target.value)} />
        <input className="field" type="password" placeholder="비밀번호" aria-label="비밀번호" required value={password} onChange={(e) => setPassword(e.target.value)} />
        <button type="submit" className="btn btn-primary">로그인</button>
        <p role="alert" className="min-h-5 text-red-700">{message}</p>
        <p className="text-xs text-gray-500">비밀번호 변경은 기존 프로그램(직원관리)에서 하세요.</p>
      </form>
    </main>
  );
}

function Frame({ me, onLogout }: { me: Me; onLogout: () => void }) {
  const [tabs, setTabs] = useState<ScreenId[]>([]);
  const [current, setCurrent] = useState<ScreenId>();
  const menu = menuFor(me.menu);
  const [group, setGroup] = useState(menu[0]?.groups[0]?.title);
  const screens = menu.flatMap((m) => m.groups).find((g) => g.title === group)?.screens ?? [];
  /** 탭을 고르면 그 화면이 속한 소묶음을 함께 편다 */
  const show = (id: ScreenId) => {
    setCurrent(id);
    const owner = menu.flatMap((m) => m.groups).find((g) => g.screens.includes(id));
    if (owner) setGroup(owner.title);
  };
  const open = (id: ScreenId) => {
    if (!tabs.includes(id)) api('audit', { body: { event: 'screen_open', screen: id } }).catch(() => {});
    setTabs((t) => (t.includes(id) ? t : [...t, id]));
    setCurrent(id);
  };
  const close = (id: ScreenId) => {
    const rest = tabs.filter((t) => t !== id);
    setTabs(rest);
    if (current === id) setCurrent(rest.at(-1));
  };

  return (
    <div className="flex h-full flex-col">
      <header className="flex items-center gap-3 bg-blue-900 px-3 py-2 text-white">
        <strong className="w-28">B-OLAP</strong>
        {me.source === 'sample' && <span className="whitespace-nowrap rounded bg-orange-500 px-2">샘플 데이터</span>}
        <span className="ml-auto whitespace-nowrap">{me.name}</span>
        <button type="button" className="cursor-pointer whitespace-nowrap hover:underline" onClick={onLogout}>로그아웃</button>
      </header>
      <div className="flex min-h-0 flex-1">
        <nav aria-label="메뉴 묶음" className="flex w-max shrink-0 flex-col overflow-x-hidden overflow-y-auto whitespace-nowrap text-right [scrollbar-width:none] border-r border-gray-300 bg-gray-100 py-1">
          {menu.map((m) => (
            <div key={m.category} className="flex flex-col pb-2">
              <span className="px-[22px] py-1.5 text-left font-bold text-blue-900">{m.category}</span>
              {m.groups.map((g) => (
                <button
                  key={g.title} type="button" aria-current={g.title === group}
                  className={`cursor-pointer px-[22px] py-1.5 text-right ${g.title === group ? 'bg-blue-900 font-bold text-white' : 'hover:bg-gray-200'}`}
                  onClick={() => setGroup(g.title)}
                >
                  {g.title}
                </button>
              ))}
            </div>
          ))}
        </nav>
        <div className="flex min-w-0 flex-1 flex-col">
          <nav aria-label={`${group ?? ''} 화면`} className="flex max-h-32 flex-wrap gap-1 overflow-auto border-b border-gray-300 bg-blue-50 px-3 py-2">
            {screens.map((id) => (
              <button
                key={id} type="button"
                className={`cursor-pointer rounded border px-2 py-0.5 ${id === current ? 'border-blue-900 bg-blue-900 text-white' : 'border-gray-300 bg-white hover:border-blue-900'}`}
                onClick={() => open(id)}
              >
                {SCREENS[id].title}
              </button>
            ))}
          </nav>
          <div className="flex gap-1 border-b border-gray-300 bg-gray-100 px-2 pt-1">
        {tabs.map((id) => (
          <div key={id} className={`flex items-center gap-2 rounded-t border border-b-0 border-gray-300 px-3 py-1 ${id === current ? 'bg-white font-bold' : 'bg-gray-200'}`}>
            <button type="button" className="cursor-pointer" onClick={() => show(id)}>{SCREENS[id].title}</button>
            <button type="button" className="cursor-pointer" aria-label={`${SCREENS[id].title} 닫기`} onClick={() => close(id)}>×</button>
          </div>
        ))}
      </div>
      {tabs.length === 0 && <p className="flex-1 p-6 text-gray-600">{me.menu.length ? '메뉴에서 화면을 선택하세요.' : '접근할 수 있는 화면이 없습니다.'}</p>}
      {tabs.map((id) => {
        const Page = PAGES[id];
        return (
          <main key={id} className={id === current ? 'flex min-h-0 flex-1 flex-col' : 'hidden'} aria-label={SCREENS[id].title}>
            <Page me={me} active={id === current} />
          </main>
        );
      })}
        </div>
      </div>
      <footer className="border-t border-gray-300 px-3 py-1 text-gray-600">
        지점: {me.branches.find((b) => b.code === me.branchCode)?.name ?? me.branchCode} · 사용자: {me.name} · {new Date().toLocaleDateString('ko-KR')}
      </footer>
    </div>
  );
}
