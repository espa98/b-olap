// 반품 화면 (2단계 5번 묶음: uBM355 전표별 반품, uBM359 장기미판매)
import { useCallback, useState } from 'react';
import { hangulNumber } from '../../../shared/print.ts';
import { RETURN_COLUMNS, SCREENS, totals, type Me, type QueryResult, type Row } from '../../../shared/screens.ts';
import { api, useReport } from '../api.ts';
import { DataGrid } from '../components/DataGrid.tsx';
import { ExcelButton } from '../components/ExcelButton.tsx';
import { CodeField, type CodeValue } from '../components/Find.tsx';
import { GoodsDetail } from '../components/GoodsDetail.tsx';
import { PrintButtons, type PrintDoc } from '../components/PrintView.tsx';
import { BranchSelect, ConditionBar, dashed, defaultBranch, Field, GridBox, StatusLine, todayIso, toYmd } from '../components/ui.tsx';
import { usePicked, useSearch } from './purchase.tsx';

interface Props { me: Me; active: boolean }

const number = (v: unknown) => Number(v ?? 0).toLocaleString('ko-KR');

export function Bm355({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [day, setDay] = useState(todayIso);
  const [basis, setBasis] = useState('0');
  const [returnNo, setReturnNo] = useState('');
  const [search, start] = useSearch();
  const main = useReport('bm355', search?.params ?? null, search?.run);
  const mainRows = main.data?.rows ?? [];
  const [row, pick] = usePicked(mainRows);
  const slipParams = search && row
    ? { branch: search.params.branch, from: search.params.from, to: search.params.to, buyNo: String(row.buy_no) }
    : null;
  const lines = useReport('bm355/lines', slipParams, search?.run);
  const lineRows = row ? (lines.data?.rows ?? []) : [];
  const head = useReport('bm355/slip', slipParams, search?.run).data?.rows[0];
  const columns = RETURN_COLUMNS.bm351Lines;
  const title = SCREENS.bm355.title;
  const branchName = me.branches.find((b) => b.code === branch)?.name ?? branch;
  const basisName = basis === '1' ? '반품일자' : '확정일자';

  const onSearch = () => start({
    params: { branch, from: toYmd(day), to: toYmd(day), basis, returnNo },
    label: returnNo ? `지점: ${branchName} / 전표번호: ${returnNo}` : `지점: ${branchName} / ${basisName}: ${day}`,
    branchName,
  });

  const list: PrintDoc | null = search && row && lineRows.length ? {
    screen: 'bm355', title, condition: search.label, summary: 'grand',
    left: [`반품일자 : ${row.reg_date} / 전표번호 : ${row.slip}`, `매입처명 : ${row.bizname}`],
    right: [search.branchName], columns, rows: lineRows,
  } : null;
  // 반품서: 매입처에 보내는 양식. 합계 금액은 한글로도 적는다
  const sum = totals(columns, lineRows);
  const slip: PrintDoc | null = list && head && head.slip === row!.slip ? {
    ...list, title: '반  품  서',
    info: [
      [`거래처 : ${head.bizname}`, `전화번호 : ${head.biz_tel}`, `팩스번호 : ${head.biz_fax}`, `운송사 : ${head.transname}`],
      [`지점 : ${head.branch_name}`, `대표자 : ${head.ceo}`, `사업자번호 : ${head.biz_no}`, `주소 : ${head.addr}`, `TEL : ${head.tel} / FAX : ${head.fax}`],
      [
        `등록일자 : ${head.reg_date}`, `전표번호 : ${head.slip}`,
        `합계 : ${hangulNumber(Number(sum.buy_money))} 원 (￦${number(sum.buy_money)}) 부수 : ${number(sum.buy_ea)} 부`,
        `출력담당 : ${me.name}`, `출력일자 : ${new Date().toLocaleDateString('ko-KR')}`,
      ],
    ],
  } : null;

  const prepare = async () => {
    const detail = await api<QueryResult>('reports/bm355/export', { params: search!.params });
    return (x: typeof import('../excel.ts')) =>
      x.nestedWorkbook(title, search!.label, { main: RETURN_COLUMNS.bm355Main, detail: columns }, mainRows, detail.rows, 'buy_no');
  };

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        <Field label="전표번호">
          <input className="field" value={returnNo} maxLength={20} onChange={(e) => setReturnNo(e.target.value)} />
        </Field>
        <select className="field" aria-label="일자 기준" value={basis} onChange={(e) => setBasis(e.target.value)}>
          <option value="0">확정일자</option>
          <option value="1">반품일자</option>
        </select>
        <input className="field" type="date" aria-label={basisName} required value={day} onChange={(e) => setDay(e.target.value)} />
      </ConditionBar>
      <div className="flex min-h-0 flex-1">
        <GridBox title="검색목록" className="w-1/2">
          <DataGrid columns={RETURN_COLUMNS.bm355Main} rows={mainRows} loading={main.isFetching} selected={row} onSelect={pick} />
        </GridBox>
        <GridBox title="전표목록" note={row && `전표번호 : ${row.slip}`} className="w-1/2">
          <DataGrid columns={columns} rows={lineRows} loading={lines.isFetching} />
        </GridBox>
      </div>
      <StatusLine result={main.data} error={main.error ?? lines.error} count={mainRows.length}>
        <PrintButtons doc={slip} name="반품서 " />
        <PrintButtons doc={list} />
        <ExcelButton screen="bm355" rows={mainRows.length} condition={search?.label ?? ''} name={title} prepare={prepare} />
      </StatusLine>
    </>
  );
}

/** 원본의 기준일 초기값은 2014년 고정이다. 1년 전으로 둔다 */
const yearAgo = () => {
  const d = new Date(`${todayIso()}T00:00:00Z`);
  d.setUTCFullYear(d.getUTCFullYear() - 1);
  return d.toISOString().slice(0, 10);
};

export function Bm359({ me, active }: Props) {
  const [branch, setBranch] = useState(defaultBranch(me));
  const [gubun, setGubun] = useState('0');
  const [lastDate, setLastDate] = useState(yearAgo);
  const [excludeZero, setExcludeZero] = useState(true);
  const [pub, setPub] = useState<CodeValue>({ name: '' });
  const [useLocate, setUseLocate] = useState(false);
  const [locate, setLocate] = useState('');
  const [useCategory, setUseCategory] = useState(false);
  const kinds = me.kinds.filter((k) => k.kind !== '0' && k.name.trim() !== '전체' && k.name.trim() !== '상품전체');
  const [bookKind, setBookKind] = useState(kinds[0]?.kind ?? '');
  const [cate1, setCate1] = useState('');
  const [cate2, setCate2] = useState('');
  const locations = useReport('bm359/locations', useLocate ? {} : null).data?.rows ?? [];
  const categories = (useReport('bm359/categories', useCategory && bookKind ? { bookKind } : null).data?.rows ?? []) as Row[];
  const [search, start] = useSearch();
  const report = useReport('bm359', search?.params ?? null, search?.run);
  const rows = report.data?.rows ?? [];
  const [row, pick] = usePicked(rows);
  const [detail, setDetail] = useState<string>();
  const close = useCallback(() => setDetail(undefined), []);
  const title = SCREENS.bm359.title;
  const branchName = me.branches.find((b) => b.code === branch)?.name ?? branch;
  const gubunName = gubun === '1' ? '최종매입일자' : '최종판매일자';

  const onSearch = () => {
    const today = toYmd(todayIso());
    start({
      params: {
        branch, from: today, to: today, gubun, lastDate: toYmd(lastDate), excludeZero: excludeZero ? '1' : '0',
        ...(pub.code ? { pubCode: pub.code } : { pubName: pub.name }),
        ...(useLocate && locate ? { locate } : {}),
        ...(useCategory && cate1 ? { bookKind, cate1, ...(cate2 ? { cate2 } : {}) } : useCategory ? { bookKind } : {}),
      },
      label: `지점: ${branchName} / ${gubunName}: ${lastDate} 전 / 출판사: ${pub.name || '전체'}${excludeZero ? ' / 재고 0 제외' : ''}`,
      branchName,
    });
  };
  const open = (r = row) => r && setDetail(String(r.goodscode));

  const doc: PrintDoc | null = search && rows.length ? {
    screen: 'bm359', title, condition: search.label, summary: 'none',
    left: [`${gubunName} : ${dashed(search.params.lastDate)} 전`], right: [search.branchName], columns: RETURN_COLUMNS.bm359, rows,
  } : null;

  return (
    <>
      <ConditionBar active={active} onSearch={onSearch}>
        <BranchSelect me={me} value={branch} onChange={setBranch} />
        <select className="field" aria-label="일자 구분" value={gubun} onChange={(e) => setGubun(e.target.value)}>
          <option value="0">최종판매일자</option>
          <option value="1">최종매입일자</option>
        </select>
        <input className="field" type="date" aria-label="기준일" required value={lastDate} onChange={(e) => setLastDate(e.target.value)} />
        <CodeField target="pub" value={pub} onChange={setPub} />
        <label className="flex items-center gap-1 whitespace-nowrap">
          <input type="checkbox" checked={useLocate} onChange={(e) => setUseLocate(e.target.checked)} />위치분류
        </label>
        {useLocate && (
          <select className="field" aria-label="위치분류" value={locate} onChange={(e) => setLocate(e.target.value)}>
            <option value="">선택</option>
            {locations.map((l) => (
              <option key={String(l.code)} value={String(l.code)}>{l.name}</option>
            ))}
          </select>
        )}
        <label className="flex items-center gap-1 whitespace-nowrap">
          <input type="checkbox" checked={useCategory} onChange={(e) => setUseCategory(e.target.checked)} />내용분류
        </label>
        {useCategory && (
          <>
            <select className="field" aria-label="상품 구분" value={bookKind} onChange={(e) => { setBookKind(e.target.value); setCate1(''); setCate2(''); }}>
              {kinds.map((k) => (
                <option key={k.kind} value={k.kind}>{k.name}</option>
              ))}
            </select>
            <select className="field" aria-label="대분류" value={cate1} onChange={(e) => { setCate1(e.target.value); setCate2(''); }}>
              <option value="">전체</option>
              {categories.filter((x) => x.level === 1).map((x) => (
                <option key={String(x.cate1)} value={String(x.cate1)}>{x.name}</option>
              ))}
            </select>
            <select className="field" aria-label="중분류" value={cate2} onChange={(e) => setCate2(e.target.value)}>
              <option value="">전체</option>
              {categories.filter((x) => x.level === 2 && x.cate1 === cate1).map((x) => (
                <option key={String(x.cate2)} value={String(x.cate2)}>{x.name}</option>
              ))}
            </select>
          </>
        )}
        <label className="flex items-center gap-1 whitespace-nowrap">
          <input type="checkbox" checked={excludeZero} onChange={(e) => setExcludeZero(e.target.checked)} />재고 0 제외
        </label>
      </ConditionBar>
      <GridBox title="검색목록" note={rows.length >= 5000 ? '5,000건까지만 보입니다. 조건을 좁혀 주세요' : undefined} className="flex-1">
        <DataGrid columns={RETURN_COLUMNS.bm359} rows={rows} loading={report.isFetching} selected={row} onSelect={pick} onOpen={open} noTotals />
      </GridBox>
      <StatusLine result={report.data} error={report.error} count={rows.length}>
        <button type="button" className="btn" disabled={!row} onClick={() => open()}>상세정보</button>
        <PrintButtons doc={doc} />
        <ExcelButton screen="bm359" rows={rows.length} condition={search?.label ?? ''} name={title}
          build={(x) => x.gridWorkbook(title, search!.label, RETURN_COLUMNS.bm359, rows)} />
      </StatusLine>
      {detail && <GoodsDetail screen="bm359" goodscode={detail} onClose={close} />}
    </>
  );
}
