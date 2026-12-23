// 가짜 샘플 데이터. 개발DB(2027-01-16)를 받기 전까지 화면과 SQL을 확인하는 용도.
// 컬럼은 추출한 SQL이 참조하는 것만 두었고, 타입은 추정이다.

export const SAMPLE_PASSWORD = 'sample1234';

const BRANCHES: [string, string][] = [
  ['201', '종로점'], ['202', '울산점'], ['203', '청라점'], ['204', '용인점'], ['206', '미사점'], ['207', '다산점'],
  ['208', '달성점'], ['209', '강남점'], ['210', '구로점'], ['211', '일산점'], ['404', '라온점'], ['405', '나주점'],
];
const KINDS = ['전체', '도서', '음반', '문구', '잡화'];

export const ymd = (d: Date) =>
  `${d.getFullYear()}${String(d.getMonth() + 1).padStart(2, '0')}${String(d.getDate()).padStart(2, '0')}`;

export function sampleSetup(today = new Date()) {
  return async (run: (sql: string) => Promise<void>) => {
    let seed = 7;
    const rand = (n: number) => {
      seed = (seed * 48271) % 2147483647;
      return seed % n;
    };
    const lit = (v: string | number) => (typeof v === 'number' ? String(v) : `'${v.replaceAll("'", "''")}'`);
    const insert = async (table: string, rows: (string | number)[][]) => {
      for (let i = 0; i < rows.length; i += 2000) {
        const values = rows.slice(i, i + 2000).map((r) => `(${r.map(lit).join(',')})`);
        await run(`insert into ${table} values ${values.join(',')}`);
      }
    };

    await run(`create table branch (branchcode varchar, name varchar, nickname varchar, display_flag varchar)`);
    await insert('branch', BRANCHES.map(([code, name]) => [code, name, name, '0']));

    await run(`create table branch_kind (kind integer, kindname varchar)`);
    await insert('branch_kind', KINDS.map((n, i) => [i, n]));

    await run(`create table biz (bizcode varchar, name varchar, biz_div varchar, biz_kind varchar, tel1_no varchar, tel2_no varchar, fax_no varchar)`);
    const tel = (i: number, last: number) => `02-${String(1000 + i).slice(-4)}-${String(last + i).padStart(4, '0')}`;
    const bizzes = Array.from({ length: 12 }, (_, i) => [`1${String(i + 1).padStart(4, '0')}`, `샘플매입처${i + 1}`]);
    const customers = Array.from({ length: 5 }, (_, i) => [`2${String(i + 1).padStart(4, '0')}`, `샘플매출처${i + 1}`]);
    await insert('biz', [
      ...bizzes.map(([code, name], i) => [code, name, i === 11 ? '3' : '1', i % 4 === 0 ? '1' : '2', tel(i, 1000), '', tel(i, 2000)]),
      ...customers.map(([code, name], i) => [code, name, '2', '2', tel(i, 3000), '', tel(i, 4000)]),
    ]);

    await run(`create table bizde (bizcode varchar, branchcode varchar, manager varchar, tel1 varchar, tel2 varchar, fax varchar)`);
    await insert(
      'bizde',
      [...bizzes, ...customers].map(([code], i) => [code, '201', `담당${i + 1}`, tel(i, 5000), tel(i, 6000), tel(i, 7000)]),
    );

    await run(`create table pub (pubcode varchar, name varchar, tel1 varchar)`);
    const pubs = Array.from({ length: 15 }, (_, i) => [`P${String(i + 1).padStart(3, '0')}`, `샘플출판사${i + 1}`]);
    await insert('pub', pubs.map(([code, name], i) => [code, name, tel(i, 8000)]));

    await run(`create table main_biz (pubcode varchar, branchcode varchar, bizcode varchar)`);
    await insert('main_biz', pubs.slice(0, 10).map(([code], i) => [code, '201', bizzes[i % bizzes.length][0]]));

    for (const level of [1, 2, 3]) {
      const parents = Array.from({ length: level - 1 }, (_, i) => `oncate${i + 1}_code varchar, `).join('');
      await run(`create table onlinecategory${level} (book_or_not varchar, ${parents}oncate${level}_code varchar, oncate${level}_name varchar)`);
    }
    await insert('onlinecategory1', [['1', '01', '샘플문학'], ['1', '02', '샘플경제'], ['2', '01', '샘플클래식']]);
    await insert('onlinecategory2', [['1', '01', '01', '샘플소설'], ['1', '01', '02', '샘플시'], ['1', '02', '01', '샘플투자']]);
    await insert('onlinecategory3', [['1', '01', '01', '01', '샘플장편'], ['1', '01', '01', '02', '샘플단편']]);

    await run(`create table locate_base (locate_code varchar, locate_name varchar)`);
    await insert('locate_base', [['A01', '샘플서가 A-1'], ['A02', '샘플서가 A-2'], ['B01', '샘플평대 B-1']]);

    await run(`create table membermanage (mem_no varchar, name varchar, tel varchar, hp varchar, birth varchar)`);
    await insert(
      'membermanage',
      Array.from({ length: 30 }, (_, i) => [`M${String(i + 1).padStart(5, '0')}`, `가상회원${i + 1}`, tel(i, 9000), `010-0000-${String(i + 1).padStart(4, '0')}`, `19${String(60 + i)}0101`]),
    );

    await run(`create table goods (goodscode varchar, barcode varchar, name varchar, pubcode varchar, writer varchar, price integer, book_or_not varchar)`);
    const goods = Array.from({ length: 160 }, (_, i) => {
      const kind = i % 4 === 0 ? 1 + rand(4) : 1;
      return {
        code: `G${String(i + 1).padStart(5, '0')}`,
        row: [
          `G${String(i + 1).padStart(5, '0')}`,
          `979000${String(i + 1).padStart(7, '0')}`,
          `샘플${KINDS[kind]} ${i + 1}`,
          pubs[rand(pubs.length)][0],
          `저자${rand(40) + 1}`,
          (rand(52) + 16) * 500,
          String(kind),
        ] as (string | number)[],
      };
    });
    await insert('goods', goods.map((g) => g.row));

    const saleColumns = `branchcode varchar, sale_date varchar, goodscode varchar, bizcode varchar, ea integer,
      price integer, dc_price integer, buy_rate integer, sale_money integer, salediv_flag varchar, buydiv_flag varchar`;
    await run(`create table salede (${saleColumns})`);
    await run(`create table tsalede (${saleColumns})`);
    const recent: (string | number)[][] = [];
    const archived: (string | number)[][] = [];
    for (let back = 0; back < 120; back++) {
      const day = new Date(today);
      day.setDate(day.getDate() - back);
      for (const [branch] of BRANCHES) {
        const count = branch === '201' ? 14 : 5;
        for (let i = 0; i < count; i++) {
          const n = rand(goods.length);
          const price = goods[n].row[5] as number;
          const dc = price - (rand(3) === 0 ? 0 : Math.round(price / 10));
          const ea = 1 + rand(3);
          const flag = rand(20) === 0 ? '3' : rand(8) === 0 ? '2' : '1';
          const row = [branch, ymd(day), goods[n].code, bizzes[n % bizzes.length][0], ea, price, dc, 55 + (n % 5) * 5, dc * ea, flag, String(1 + (n % 3))];
          (back < 60 ? recent : archived).push(row);
        }
      }
    }
    await insert('salede', recent);
    await insert('tsalede', archived);

    await run(`create table employeemanage (emp_no varchar, id varchar, password varchar, name varchar, branchcode varchar, right_ck3 varchar, work_flag varchar, email varchar)`);
    await insert('employeemanage', [
      ['S0001', 'hq', SAMPLE_PASSWORD, '샘플본사', '201', 'N', '1', ''],
      ['S0002', 'branch', SAMPLE_PASSWORD, '샘플지점장', '201', 'B', '1', ''],
      ['S0003', 'staff', SAMPLE_PASSWORD, '샘플직원', '202', '', '1', ''],
      ['S0004', 'retired', SAMPLE_PASSWORD, '샘플퇴직', '201', 'N', '3', ''],
    ]);

    await run(`create table programlist (prog_id varchar, name varchar)`);
    await insert('programlist', [['4101', 'BM151'], ['4111', 'BM651'], ['4115', 'BM659'], ['1091', 'BM191']]);

    // staff는 4111(매입처별 판매현황 II) 차단
    await run(`create table "right" (emp_no varchar, prog_id varchar, access_flag varchar)`);
    const rights: string[][] = [];
    for (const emp of ['S0001', 'S0002', 'S0003']) {
      for (const prog of ['4101', '4111', '4115']) rights.push([emp, prog, emp === 'S0003' && prog === '4111' ? '1' : '0']);
    }
    rights.push(['S0001', '1091', '0']); // 회원 조회 권한은 본사 계정에만
    await insert('"right"', rights);
  };
}
