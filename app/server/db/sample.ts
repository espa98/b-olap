// 가짜 샘플 데이터. 개발DB(2027-01-16)를 받기 전까지 화면과 SQL을 확인하는 용도.
// 컬럼은 추출한 SQL이 참조하는 것만 두었고, 타입은 추정이다.

export const SAMPLE_PASSWORD = 'sample1234';

const BRANCHES: [string, string][] = [
  ['201', '종로점'], ['202', '울산점'], ['203', '청라점'], ['204', '용인점'], ['206', '미사점'], ['207', '다산점'],
  ['208', '달성점'], ['209', '강남점'], ['210', '구로점'], ['211', '일산점'], ['404', '라온점'], ['405', '나주점'],
];
const SALE_MONEY = ['sale_money', 'dc_money', 'receive_money', 'return_money', 'credit_money', 'dc_cash',
  ...['cash', 'card', 'easypay', 'coupon', 'exchange', 'exchange2', 'mileage', 'coupon1', 'coupon2', 'coupon3', 'coupon4', 'coupon5']
    .flatMap((c) => [`${c}_money`, `${c}_repay`])];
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

    await run(`create table branch (branchcode varchar, name varchar, nickname varchar, display_flag varchar, biz_kind varchar, stock_flag varchar)`);
    await insert('branch', BRANCHES.map(([code, name]) => [code, name, name, '0', code === '405' ? '1' : '0', '0']) /* 405는 온라인 지점 */);

    await run(`create table branch_kind (kind integer, kindname varchar)`);
    await insert('branch_kind', KINDS.map((n, i) => [i, n]));

    await run(`create table biz (bizcode varchar, name varchar, biz_div varchar, biz_kind varchar, tel1_no varchar, tel2_no varchar, fax_no varchar, biz_style varchar)`);
    const tel = (i: number, last: number) => `02-${String(1000 + i).slice(-4)}-${String(last + i).padStart(4, '0')}`;
    const bizzes = Array.from({ length: 12 }, (_, i) => [`1${String(i + 1).padStart(4, '0')}`, `샘플매입처${i + 1}`]);
    const customers = Array.from({ length: 5 }, (_, i) => [`2${String(i + 1).padStart(4, '0')}`, `샘플매출처${i + 1}`]);
    await insert('biz', [
      ...bizzes.map(([code, name], i) => [code, name, i === 11 ? '3' : '1', i % 4 === 0 ? '1' : '2', tel(i, 1000), '', tel(i, 2000), '0']),
      ...customers.map(([code, name], i) => [code, name, '2', '2', tel(i, 3000), '', tel(i, 4000), String(i % 3)]),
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

    await run(`create table onlinecategory1 (oncate_kind varchar, oncate1_code varchar, oncate1_name varchar)`);
    await run(`create table onlinecategory2 (oncate_kind varchar, oncate1_code varchar, oncate2_code varchar, oncate2_name varchar)`);
    await insert('onlinecategory1', [['1', '01', '샘플문학'], ['1', '02', '샘플경제'], ['2', '01', '샘플클래식']]);
    await insert('onlinecategory2', [['1', '01', '01', '샘플소설'], ['1', '01', '02', '샘플시'], ['1', '02', '01', '샘플투자']]);

    await run(`create table locate_base (branchcode varchar, locate_code varchar, stand_info varchar, section_code varchar, stand_code varchar, layer_no varchar, layer_sort varchar, layer_name varchar)`);
    await insert('locate_base', [['201', 'A01', '샘플서가 A-1', 'A', '01', '1', '1', '문학'], ['201', 'A02', '샘플서가 A-2', 'A', '02', '1', '2', '경제'], ['201', 'B01', '샘플평대 B-1', 'B', '01', '2', '1', '평대'], ['202', 'B01', '샘플평대 C-1', 'B', '01', '1', '1', '평대']]);

    await run(`create table membermanage (mem_no varchar, name varchar, tel varchar, hp varchar, birth varchar, div varchar, point integer, reg_date varchar, branchcode varchar)`);
    await insert(
      'membermanage',
      Array.from({ length: 30 }, (_, i) => [`M${String(i + 1).padStart(5, '0')}`, `가상회원${i + 1}`, tel(i, 9000), `010-0000-${String(i + 1).padStart(4, '0')}`, `19${String(60 + i)}0101`, String(i % 3), 1000 * i, i < 4 ? ymd(today) : '20200101', i % 2 ? '202' : '201']),
    );

    await run(`create table goods (goodscode varchar, barcode varchar, name varchar, pubcode varchar, writer varchar, price integer, book_or_not varchar, oncate1_code varchar, oncate2_code varchar, translator varchar, pub_date varchar, soldout_flag varchar, reg_date varchar, mod_date varchar)`);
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
    await insert('goods', goods.map((g, i) => [...g.row, i % 5 === 0 ? '' : i % 2 ? '01' : '02', '', '', '20260101', String(i % 3), '20260102', '']));

    const saleColumns = `branchcode varchar, sale_date varchar, goodscode varchar, bizcode varchar, ea integer,
      price integer, dc_price integer, buy_rate integer, sale_money integer, salediv_flag varchar, buydiv_flag varchar,
      pos_no varchar, salecode varchar, goods_price integer, goodsname varchar, salede_index integer, vat_flag varchar`;
    await run(`create table salede (${saleColumns})`);
    await run(`create table tsalede (${saleColumns})`);
    const recent: (string | number)[][] = [];
    const sales: (string | number)[][] = [];
    const oldSales: (string | number)[][] = [];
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
          const flag: string = rand(30) === 0 ? '4' : rand(20) === 0 ? '3' : rand(8) === 0 ? '2' : '1';
          const pos = `${branch}${i % 2 ? '21' : '11'}`;
          const salecode = `${ymd(day)}${String(i).padStart(4, '0')}`;
          // 반품·취소 줄은 수량과 금액이 음수
          const count2 = flag === '2' ? -ea : ea;
          const goodsPrice = i % 9 === 0 ? price + 1000 : price;
          const row = [branch, ymd(day), goods[n].code, bizzes[n % bizzes.length][0], count2, price, dc, 55 + (n % 5) * 5, dc * count2, flag,
            String(1 + (n % 3)), pos, salecode, goodsPrice, String(goods[n].row[2]), 1, n % 4 === 0 ? 'D' : 'F'];
          (back < 60 ? recent : archived).push(row);
          const money: Record<string, string | number> = Object.fromEntries(SALE_MONEY.map((c) => [c, 0]));
          money.sale_money = price * count2;
          money.dc_money = dc * count2;
          money.receive_money = dc * count2;
          money[i % 3 === 0 ? 'cash_money' : i % 3 === 1 ? 'card_money' : 'easypay_money'] = dc * count2;
          (back < 60 ? sales : oldSales).push([branch, pos, salecode, ymd(day), `${String(9 + (i % 14)).padStart(2, '0')}${String(i).padStart(2, '0')}00`,
            flag === '4' ? '1' : '0', i % 7 === 0 ? 'M00001' : i % 11 === 3 ? 'M00002' : i % 13 === 5 ? 'M00003' : '', 'S0001', ...SALE_MONEY.map((c) => money[c])]);
        }
      }
    }
    await insert('salede', recent);
    await insert('tsalede', archived);

    const saleTable = `branchcode varchar, pos_no varchar, salecode varchar, sale_date varchar, sale_time varchar,
      cancel_flag varchar, mem_no varchar, emp_no varchar, ${SALE_MONEY.map((c) => `${c} integer`).join(', ')}`;
    await run(`create table sale (${saleTable})`);
    await run(`create table tsale (${saleTable})`);
    await insert('sale', sales);
    await insert('tsale', oldSales);

    // 특판: 매출처별 납품(state 2)과 반품(state 4). 난수를 쓰지 않아 다른 샘플 값은 그대로다
    await run(`create table delivery (branchcode varchar, deli_no varchar, bizcode varchar, state_flag varchar, complete_date varchar)`);
    await run(`create table deliveryde (branchcode varchar, deli_no varchar, deli_index integer, goodscode varchar, price integer,
      offercost integer, deli_ea integer, bizcode varchar, buyrate integer, buydiv_flag varchar, vat_flag varchar, offerrate integer, pubcode varchar)`);
    const deliveries: (string | number)[][] = [];
    const deliveryLines: (string | number)[][] = [];
    for (let back = 0; back < 120; back += 3) {
      const day = new Date(today);
      day.setDate(day.getDate() - back);
      for (const [b, branch] of ['201', '202', '405'].entries()) {
        const no = `${ymd(day)}${b}`;
        const n = back + b;
        deliveries.push([branch, no, customers[n % customers.length][0], n % 7 === 0 ? '4' : n % 11 === 0 ? '1' : '2', ymd(day)]);
        for (let line = 0; line < 2; line++) {
          const g = (n * 2 + line) % goods.length;
          const price = goods[g].row[5] as number;
          deliveryLines.push([branch, no, line + 1, goods[g].code, price, Math.round(price * 0.8), 1 + (g % 4), bizzes[g % bizzes.length][0], 60, '1', g % 4 === 0 ? 'D' : 'F', 80, goods[g].row[3]]);
        }
      }
    }
    await insert('delivery', deliveries);
    await insert('deliveryde', deliveryLines);

    // 매입률별 일자 집계(베스트 거래): 상품 명세의 판매·반품 줄에서 만든다
    for (const [table, from] of [['salebuyrate', 'salede'], ['tsalebuyrate', 'tsalede']]) {
      await run(`create table ${table} as select branchcode, sale_date, goodscode, bizcode, ea, price, dc_price as sale_cost,
                 buy_rate as salebuy_rate, buydiv_flag from ${from} where salediv_flag in ('1', '2')`);
    }

    // 진열위치·현재고·매입·반품·점간이동. 난수를 쓰지 않는다
    await run(`create table locate_goods (branchcode varchar, goodscode varchar, locate1_code varchar, locate2_code varchar, locate3_code varchar)`);
    await insert('locate_goods', goods.flatMap((g, i) => (i % 10 === 9 ? [] : [['201', g.code, ['A01', 'A02', 'B01'][i % 3], i % 7 === 0 ? 'B01' : '', ''], ['202', g.code, 'B01', '', '']])));
    await run(`create table stock (branchcode varchar, goodscode varchar, commit_ea integer, sellout_ea integer, cashbuy_ea integer, bizcode varchar, buydiv_flag varchar, buy_rate integer)`);
    await insert('stock', goods.flatMap((g, i) => [['201', g.code, i % 5, i % 2, i % 3, '10001', '1', 60], ['202', g.code, 1, 0, 0, '10002', '2', 55]]));
    await run(`create table buy (branchcode varchar, buy_no varchar, reg_date varchar, chit_date varchar, bizcode varchar, commit_tea integer, commit_tmoney integer,
      sellout_tea integer, sellout_tmoney integer, cashbuy_tea integer, cashbuy_tmoney integer)`);
    await run(`create table buyde (branchcode varchar, buy_no varchar, goodscode varchar, buy_ea integer, goods_index integer, goods_price integer,
      buy_rate integer, buy_cost integer, buy_money integer, buydiv_flag varchar, buy_tax integer)`);
    await run(`create table return (branchcode varchar, return_no varchar, reg_date varchar, decision_date varchar, decision_flag varchar, bizcode varchar,
      commit_ea integer, commit_tmoney integer, sellout_ea integer, sellout_tmoney integer, cashbuy_ea integer, cashbuy_tmoney integer)`);
    await run(`create table returnde (branchcode varchar, return_no varchar, goodscode varchar, return_ea integer, goods_index integer, buydiv_flag varchar,
      buy_rate integer, price integer, return_cost integer, return_price integer)`);
    await run(`create table intrade (intra_no varchar, f_branchcode varchar, t_branchcode varchar, putout_date varchar, putin_date varchar, flow_flag varchar)`);
    await run(`create table intradede (intra_no varchar, goodscode varchar, intra_ea integer)`);
    // 매입 전표: 오늘의 B1(모든 상품 10부)과, 지난 40일의 전표 몇 건. 전표 합계는 상세 줄에서 만든다
    const slips: (string | number)[][] = [];
    const slipLines: (string | number)[][] = [];
    const addSlip = (branch: string, no: string, back: number, biz: string, lines: { g: number; ea: number }[]) => {
      const day = new Date(today);
      day.setDate(day.getDate() - back);
      const byKind = [0, 0, 0, 0, 0, 0]; // 위탁·매절·현매의 수량, 금액
      lines.forEach(({ g, ea }, i) => {
        const price = goods[g].row[5] as number;
        const kind = g % 3;
        const cost = Math.round(price * 0.6);
        byKind[kind * 2] += ea;
        byKind[kind * 2 + 1] += cost * ea;
        slipLines.push([branch, no, goods[g].code, ea, i + 1, price, 60, cost, cost * ea, String(kind + 1), g % 4 === 0 ? Math.round((cost * ea) / 11) : 0]);
      });
      slips.push([branch, no, ymd(day), ymd(day), biz, ...byKind]);
    };
    addSlip('201', 'B1', 0, '10001', goods.map((_, g) => ({ g, ea: 10 })));
    for (let back = 1; back <= 40; back += 2) {
      for (const [b, branch] of ['203', '404'].entries()) {
        addSlip(branch, `B${back}-${b}`, back, bizzes[(back + b) % bizzes.length][0], [0, 1, 2].map((i) => ({ g: (back * 3 + i) % goods.length, ea: 1 + i })));
      }
    }
    await insert('buy', slips);
    await insert('buyde', slipLines);
    // 반품 전표: 오늘의 R1(모든 상품 2부)과 지난 40일의 전표. 등록 다음 날 확정(R1은 당일), 마지막 것은 미확정
    const returns: (string | number)[][] = [];
    const returnLines: (string | number)[][] = [];
    const addReturn = (branch: string, no: string, back: number, biz: string, lines: { g: number; ea: number }[], confirmed = true) => {
      const day = (ago: number) => {
        const d = new Date(today);
        d.setDate(d.getDate() - ago);
        return ymd(d);
      };
      const byKind = [0, 0, 0, 0, 0, 0];
      lines.forEach(({ g, ea }, i) => {
        const price = goods[g].row[5] as number;
        const kind = g % 3;
        const cost = Math.round(price * 0.6);
        byKind[kind * 2] += ea;
        byKind[kind * 2 + 1] += cost * ea;
        returnLines.push([branch, no, goods[g].code, ea, i + 1, String(kind + 1), 60, price, cost, cost * ea]);
      });
      returns.push([branch, no, day(back ? back + 1 : 0), confirmed ? day(back) : '', confirmed ? '1' : '0', biz, ...byKind]);
    };
    addReturn('201', 'R1', 0, '10001', goods.map((_, g) => ({ g, ea: 2 })));
    for (let back = 1; back <= 40; back += 2) {
      for (const [b, branch] of ['203', '404'].entries()) {
        addReturn(branch, `R${back}-${b}`, back, bizzes[(back + b) % bizzes.length][0], [0, 1].map((i) => ({ g: (back * 5 + i) % goods.length, ea: 1 + i })), back !== 39);
      }
    }
    await insert('return', returns);
    await insert('returnde', returnLines);
    await insert('intrade', [['I1', '201', '202', ymd(today), ymd(today), '4']]);
    await run(`create table stockmanage (branchcode varchar, goodscode varchar, first_instockdate varchar, last_instockdate varchar, first_saledate varchar,
      last_saledate varchar, first_returndate varchar, last_returndate varchar, last_bizcode varchar, last_buyrate integer)`);
    await insert('stockmanage', goods.map((g) => ['201', g.code, '20260103', '20261201', '20260104', '20261210', '', '', '10001', 60]));
    await run(`create table goodsrate (goodscode varchar, branchcode varchar, wcost_or_rprice integer)`);
    // 재고현황: 반품예정·납품예정, 구역 이름
    await run('alter table locate_base add column section_name varchar');
    await run('alter table stock add column return_ea integer');
    await run('alter table stock add column deli_ea integer');
    await run("update stock set return_ea = case when goodscode < 'G00040' then 1 else 0 end, deli_ea = 0");
    // 전표별 반품(반품서)과 장기미판매가 읽는 추가 컬럼·테이블
    await run('alter table stockmanage add column last_orderdate varchar');
    await run(`create table stock_summary (branchcode varchar, goodscode varchar, sum1_ea integer, sum2_ea integer)`);
    await insert('stock_summary', goods.map((g, i) => ['201', g.code, i % 3, 0]));
    for (const column of ['ceo', 'biz_no', 'addr', 'tel', 'fax']) await run(`alter table branch add column ${column} varchar`);
    await run("update branch set ceo = '샘플대표', biz_no = '1234567890', addr = '샘플주소', tel = '02-000-0000', fax = '02-000-0001'");
    await run('alter table bizde add column transback varchar');
    await run('alter table bizde add column order_branch varchar');
    await run("update bizde set transback = 'T1'");
    await run(`create table trans (transcode varchar, name varchar)`);
    await insert('trans', [['T1', '샘플운송']]);
    await insert('goodsrate', goods.map((g) => [g.code, '201', 9000]));
    await run(`create table stock_decision (branchcode varchar, deci_date varchar, goodscode varchar, differ_ea integer)`);
    await insert('stock_decision', goods.map((g) => ['201', ymd(today), g.code, -1]));
    await insert('intradede', goods.map((g) => ['I1', g.code, 3]));

    // 재고추이: 점간이동의 매입처·금액과 증정
    await run('alter table intradede add column bizcode varchar');
    await run('alter table intradede add column buy_money integer');
    await run("update intradede set bizcode = '10001', buy_money = 1000");
    await run(`create table gift (branchcode varchar, gift_no varchar, goodscode varchar, bizcode varchar, ea integer, gift_money integer)`);
    await insert('gift', [['201', `${ymd(today)}0001`, goods[0].code, '10001', 1, 500]]);

    // 재고조사·조정(오늘의 조정 줄에 값을 채운다)과 재고로스
    for (const [column, type] of [['reg_date', 'varchar'], ['reg_index', 'integer'], ['check_div', 'varchar'], ['pubbiz_code', 'varchar'],
      ['bizcode', 'varchar'], ['buydiv_flag', 'varchar'], ['buy_rate', 'integer'], ['stock_ea', 'integer'], ['real_ea', 'integer'], ['price', 'integer']]) {
      await run(`alter table stock_decision add column ${column} ${type}`);
    }
    await run(`update stock_decision set reg_date = deci_date, reg_index = 1, check_div = '1', pubbiz_code = '10001', bizcode = '10001',
               buydiv_flag = '1', buy_rate = 60, stock_ea = 3, real_ea = 2, price = 10000`);
    await run(`create table stock_loss (branchcode varchar, loss_date varchar, barcode varchar, goodscode varchar, goodsname varchar, bizcode varchar,
      bizname varchar, pubcode varchar, pubname varchar, price integer, buy_rate integer, buydiv_flag varchar, silsa_quty integer,
      stock_quty integer, sale_quty integer, loss_quty integer)`);
    await insert('stock_loss', goods.slice(0, 30).map((g, i) => ['201', ymd(today), String(g.row[1]), g.code, String(g.row[2]), bizzes[i % 3][0], bizzes[i % 3][1],
      String(g.row[3]), '샘플출판사', Number(g.row[5]), 60, '1', 5 - (i % 3), 4, 1, i % 3]));

    // 특판 매출: 전표 금액, 명세의 반입 구분·이름, 수금, 이월 잔액
    await run('alter table delivery add column out_totalmoney integer');
    await run('alter table delivery add column in_totalmoney integer');
    const lineMoney = (flag: string) => `coalesce((select sum(d.offercost * d.deli_ea) from deliveryde d
      where d.branchcode = delivery.branchcode and d.deli_no = delivery.deli_no and delivery.state_flag = '${flag}'), 0)`;
    await run(`update delivery set out_totalmoney = ${lineMoney('2')}, in_totalmoney = ${lineMoney('4')}`);
    for (const column of ['goodsname', 'pubname', 'carryin_flag']) await run(`alter table deliveryde add column ${column} varchar`);
    await run(`update deliveryde set goodsname = g.name, pubname = p.name from goods g, pub p where g.goodscode = deliveryde.goodscode and p.pubcode = g.pubcode`);
    await run(`update deliveryde set carryin_flag = case when h.state_flag = '4' then '1' else '0' end from delivery h
      where h.branchcode = deliveryde.branchcode and h.deli_no = deliveryde.deli_no`);
    await run(`create table bill (branchcode varchar, bizcode varchar, bill_date varchar, cash_money integer, online_money integer, card_money integer,
      coupon_money integer, dc_money integer, fee integer)`);
    const bills: (string | number)[][] = [];
    for (let back = 1; back < 120; back += 10) {
      const day = new Date(today);
      day.setDate(day.getDate() - back);
      bills.push(['201', customers[back % customers.length][0], ymd(day), 1000, 2000, 0, 0, 0, 100]);
    }
    await insert('bill', bills);
    await run('create table delivery_jank (branchcode varchar, bizcode varchar, money integer)');
    await insert('delivery_jank', [['201', customers[0][0], 5000]]);

    // 특판 진행현황: 작성일·비고·율, 명세의 저자·집책수량·순번, 견적, 수금 비고
    for (const [column, type] of [['reg_date', 'varchar'], ['memo', 'varchar'], ['biz_offerrate', 'integer']]) await run(`alter table delivery add column ${column} ${type}`);
    await run("update delivery set reg_date = complete_date, memo = '', biz_offerrate = 80");
    for (const [column, type] of [['writer', 'varchar'], ['summary_ea', 'integer'], ['force_flag', 'varchar'], ['org_index', 'integer']]) {
      await run(`alter table deliveryde add column ${column} ${type}`);
    }
    await run("update deliveryde set writer = '저자', summary_ea = 0, force_flag = '0', org_index = deli_index");
    await run('alter table bill add column memo varchar');
    await run(`create table estimate (branchcode varchar, esti_no varchar, first_date varchar, bizcode varchar, totalmoney integer, biz_offerrate integer,
      state_flag varchar, memo varchar)`);
    await run(`create table estimatede (branchcode varchar, esti_no varchar, esti_index integer, goodscode varchar, goodsname varchar, writer varchar,
      ea integer, price integer, offercost integer, offerrate integer, pubname varchar)`);
    await insert('estimate', [['201', `${ymd(today)}01`, ymd(today), customers[0][0], 24000, 80, '0', '']]);
    await insert('estimatede', [1, 2].map((i) => ['201', `${ymd(today)}01`, i, goods[i].code, String(goods[i].row[2]), '저자', 3, 5000, 4000, 80, '샘플출판사']));

    // 지불: 지불·장부조정·장부대조·지불예정·월 요약과 매입처의 지불 조건
    for (const [column, type] of [['pay_div', 'varchar'], ['paybill_date', 'varchar'], ['left_money', 'integer'], ['biz_no', 'varchar']]) {
      await run(`alter table biz add column ${column} ${type}`);
    }
    await run("update biz set pay_div = '2', paybill_date = '말일', left_money = 1000, biz_no = '1234567890'");
    await run('alter table bizde add column guaranty_money integer');
    await run('alter table bizde add column limit_money integer');
    await run(`create table pay (branchcode varchar, pay_no varchar, pay_date varchar, bizcode varchar, memo varchar, co_ca_decisionmoney integer,
      co_dr_decisionmoney integer, co_on_decisionmoney integer, ca_ca_decisionmoney integer, ca_dr_decisionmoney integer, ca_on_decisionmoney integer)`);
    // 거래처현황(uBM135)
    for (const column of ['ceo', 'addr', 'post']) await run(`alter table biz add column ${column} varchar`);
    await run("update biz set ceo = '샘플대표', addr = '샘플시 샘플구 1', post = '123456'");
    await run('alter table bizde add column buy_rate integer');
    for (const column of ['bizstop_flag', 'direct_flag', 'purchase_flag']) await run(`alter table bizde add column ${column} varchar`);
    await run("update bizde set buy_rate = 70, limit_money = 1000, direct_flag = '1', purchase_flag = '0', bizstop_flag = '0'");
    await run("update bizde set bizstop_flag = '1' where bizcode = '10002'");
    // 베스트셀러(uBM531~533): 중분류와 독자대상
    await run("update goods set oncate2_code = '01' where book_or_not = '1' and oncate1_code in ('01', '02')");
    await run('alter table goods add column obj_code integer');
    await run("update goods set obj_code = case when right(goodscode, 1) in ('1', '3', '5') then 2 else 1 end");
    await run('create table objectcategory (obj_code integer, obj_name varchar)');
    await insert('objectcategory', [[1, '샘플일반'], [2, '샘플어린이']]);
    // 주문(uBM166~168): 1 예정, 3 확정 전, 4 확정. 202는 201이 대신 주문하는 지점
    await run(`create table orders (branchcode varchar, order_branchcode varchar, orderstate_flag varchar, bizcode varchar, goodscode varchar,
      goods_ea integer, instock_ea integer, order_flag varchar, special_flag varchar, buydiv_flag varchar, order_date varchar, fax_date varchar, emp_no varchar)`);
    const order = (branch: string, state: string, biz: string, goodsNo: number, ea: number, date: string) =>
      [branch, '201', state, biz, `G${String(goodsNo).padStart(5, '0')}`, ea, state === '4' ? ea - 1 : 0, '3', '0', '1', date, state === '4' ? date : '', 'S0002'];
    await insert('orders', [
      order('202', '1', '10001', 2, 4, ymd(today)),
      order('201', '1', '10001', 2, 3, ymd(today)), order('201', '1', '10003', 3, 1, ymd(today)),
      order('201', '3', '10001', 4, 2, ymd(today)), order('202', '3', '10001', 6, 5, ymd(today)), order('201', '3', '10003', 8, 1, ymd(today)),
      order('201', '4', '10001', 2, 4, ymd(today)), order('201', '4', '10004', 10, 2, ymd(today)), order('201', '4', '10001', 8, 7, '20260105'),
    ]);
    await run(`create table orders2 (branchcode varchar, order_branchcode varchar, orderstate_flag varchar, bizcode varchar, goodsname varchar,
      pubname varchar, special_flag varchar, buydiv_flag varchar, goods_ea integer, order_index integer, emp_no varchar)`);
    await insert('orders2', [['201', '201', '3', '10001', '샘플총판도서', '샘플총판출판', '0', '3', 9, 1, 'S0002']]);
    // 의뢰 주문(uBM985·986): 202가 의뢰하고 201이 대신 주문
    await insert('orders', [['202', '201', '4', '10001', 'G00002', 6, 0, '3', '0', '1', ymd(today), ymd(today), 'S0002']]);
    // 반품 예정(uBM987)
    await run('alter table return add column memo varchar');
    // 출고의뢰(uBM811)
    await run('create table request (req_date varchar, goodscode varchar, special_flag varchar, f_branchcode varchar, t_branchcode varchar, req_ea integer, req_yn varchar)');
    await insert('request', [[ymd(today), 'G00002', '0', '201', '202', 2, '1'], [ymd(today), 'G00003', '0', '201', '202', 1, '2']]);
    // 내부업무(uBM851~854): 201 → 202. I1은 일반, I2는 물류 전표(매절)
    await run('alter table intrade add column did_print varchar');
    await run("update intrade set did_print = '1'");
    for (const column of ['buydiv_flag', 'buy_cost', 'buy_rate', 'goods_price', 'goods_index']) await run(`alter table intradede add column ${column} ${column === 'buydiv_flag' ? 'varchar' : 'integer'}`);
    await run("update intradede set buydiv_flag = case when right(goodscode, 1) in ('1', '2', '3') then '1' else '3' end, buy_cost = 6000, buy_rate = 60, goods_price = 10000, goods_index = 1");
    await run('create table intrade2 as select * from intrade limit 0');
    await run('create table intradede2 as select * from intradede limit 0');
    await insert('intrade2', [['I2', '201', '202', ymd(today), ymd(today), '4', '1']]);
    await run("insert into intradede2 (intra_no, goodscode, intra_ea, bizcode, buy_money, buydiv_flag, buy_cost, buy_rate, goods_price, goods_index) values ('I2', 'G00002', 5, '10001', 30000, '2', 6000, 60, 10000, 1)");
    // 공지사항(uBM123)
    await run('create table notices (noti_code varchar, noti_caption varchar, noti_contents varchar, from_date varchar, to_date varchar, reg_date varchar, emp_no varchar, finish_flag varchar)');
    await insert('notices', [
      ['00000001', '샘플 지난 공지', '지난 공지 내용', '20260101', '20260131', '20260101', 'S0001', '1'],
      ['00000002', '샘플 재고조사 안내', '첫째 줄\n둘째 줄', ymd(today), ymd(today), ymd(today), 'S0001', '0'],
    ]);
    await run('create table notices_reply (noti_code varchar, noti_serial varchar, noti_reply varchar, emp_no varchar, reg_date varchar)');
    await insert('notices_reply', [['00000002', '02', '두 번째 댓글', 'S0003', ymd(today)], ['00000002', '01', '첫 번째 댓글', 'S0002', ymd(today)]]);

    await run('create table settle (branchcode varchar, settle_date varchar, bizcode varchar, money integer, memo varchar)');
    await run('create table account_compare (branchcode varchar, bizcode varchar, compare_date varchar, dd_settle_money integer, memo varchar)');
    const pays: (string | number)[][] = [];
    for (let back = 0; back < 70; back += 5) {
      const day = new Date(today);
      day.setDate(day.getDate() - back);
      for (const [i, branch] of ['201', '203'].entries()) {
        pays.push([branch, `${ymd(day)}${i}`, ymd(day), bizzes[(back / 5 + i) % 3][0], '', 1000, 200, 300, 40, 0, 5]);
      }
    }
    await insert('pay', pays);
    await insert('settle', [['201', ymd(today), '10001', 700, '조정'], ['203', ymd(today), '10002', 0, '']]);
    await insert('account_compare', [['201', '10001', ymd(today), 90, '대조']]);
    await run(`create table payplan (branchcode varchar, pay_month varchar, bizcode varchar, co_ca_fixedmoney integer, co_dr_fixedmoney integer,
      ca_ca_fixedmoney integer, ca_dr_fixedmoney integer)`);
    await insert('payplan', [['201', ymd(today).slice(0, 6), '10001', 100, 20, 3, 0], ['201', ymd(today).slice(0, 6), '10002', 0, 0, 0, 0]]);
    await run(`create table month_summary (branchcode varchar, summary_date varchar, bizcode varchar, prev_co_money integer, prev_se_money integer,
      prev_ca_money integer, stock_co_money integer, stock_se_money integer, stock_ca_money integer)`);
    await insert('month_summary', [['201', ymd(today).slice(0, 6), '10001', 10, 20, 30, 40, 50, 60]]);
    // 잔액: 2018-01 이월 잔액과, 장부대조의 장부 일자
    await run('alter table month_summary add column prev_left_money integer');
    await run("insert into month_summary (branchcode, summary_date, bizcode, prev_left_money) values ('201', '201801', '10001', 500)");
    await run('alter table account_compare add column account_date varchar');
    await run('update account_compare set account_date = compare_date');
    for (const [column, type] of [['dd_name', 'varchar'], ['biz_name', 'varchar'], ['dd_account_money', 'integer'], ['biz_account_money', 'integer'], ['biz_settle_money', 'integer']]) {
      await run(`alter table account_compare add column ${column} ${type}`);
    }
    await run("update account_compare set dd_name = '담당', biz_name = '상대', dd_account_money = 1000, biz_account_money = 910, biz_settle_money = 0");
    await run('alter table settle add column reg_date varchar');
    await run('update settle set reg_date = settle_date');
    // 원장: 장부조정 전표번호(장부조정의 일자 + 0001)
    await run('alter table settle add column settle_no varchar');
    await run("update settle set settle_no = settle_date || '0001'");
    await run('alter table return add column return_flag varchar');
    await run("update return set return_flag = '1'");

    // 예금 입금: 지점 201·202의 계좌 셋, 최근 30일
    await run('create table deposit_bank (bank_code varchar, bank_account varchar, branchcode varchar, bank_name varchar)');
    await insert('deposit_bank', [['K1', '샘플계좌-1', '201', '샘플은행'], ['K2', '샘플계좌-2', '201', '샘플은행'], ['K3', '샘플계좌-3', '202', '샘플은행']]);
    await run('create table deposit_remark (remark_code varchar, deposit_remark varchar)');
    await insert('deposit_remark', [['R1', '샘플카드'], ['R2', '샘플현금']]);
    await run('create table deposit_book (bank_code varchar, deposit_date varchar, deposit_time varchar, remark_code varchar, deposit_money integer, deposit_kind varchar)');
    const deposits: (string | number)[][] = [];
    for (let back = 0; back < 30; back++) {
      const day = new Date(today);
      day.setDate(day.getDate() - back);
      for (const [i, bank] of ['K1', 'K2', 'K3'].entries()) {
        deposits.push([bank, ymd(day), `1${i}3000`, back % 2 ? 'R1' : 'R2', 1000 * (i + 1) + back, back % 7 === 0 ? '' : back % 2 ? '카드사매출' : '현금매출']);
      }
    }
    await insert('deposit_book', deposits);

    // 적립금: 0 적립, 1 사용, 2 추가, 4 조정, 9 기타 추가. 오늘부터 열흘
    const points: (string | number)[][] = [];
    for (let back = 0; back < 10; back++) {
      const day = new Date(today);
      day.setDate(day.getDate() - back);
      for (const [j, use] of ['0', '1', '2', '4', '9'].entries()) {
        points.push([`M0000${1 + ((back + j) % 3)}`, ymd(day), `12${String(j).padStart(2, '0')}00`, '201', '20111', `${ymd(day)}P${j}`, 'S0001', use, 100 * (j + 1)]);
      }
    }
    for (const table of ['accumulation', 'taccumulation']) {
      await run(`create table ${table} (mem_no varchar, write_date varchar, write_time varchar, branchcode varchar, pos_no varchar, salecode varchar,
                 emp_no varchar, save_or_use varchar, lay integer)`);
    }
    await insert('accumulation', points);

    await run(`create table offer_plan (branchcode varchar, special_flag varchar, kind_flag varchar, year varchar, month varchar, plan_money integer)`);
    await insert('offer_plan', ['201', '202'].flatMap((branch) => ['1', '2'].flatMap((special) => ['1', '2', '3', '4'].flatMap((kind) =>
      Array.from({ length: 12 }, (_, m) => [branch, special, kind, String(today.getFullYear()), String(m + 1).padStart(2, '0'), 100000 * Number(kind)])))));

    await run(`create table branch_branch (kind integer, kindname varchar)`);
    await insert('branch_branch', [[0, '전체'], [1, '샘플직영']]);
    await run(`create table posip (pos_no varchar, name varchar, uni_no varchar)`);
    await insert('posip', BRANCHES.flatMap(([b]) => [[`${b}11`, '1번포스', `U${b}1`], [`${b}21`, '2번포스', `U${b}2`]]));

    await run(`create table sale_cards (branchcode varchar, pos_no varchar, salecode varchar, acceptdate varchar, workflag varchar,
      inputcode varchar, inputname varchar, cardname varchar, salemoney1 integer, salemoney2 integer, salemoney3 integer)`);
    const stamp = `${ymd(today).slice(2)}120000`;
    await insert('sale_cards', [
      ['201', '20111', 'C1', stamp, 'D1', '11', '샘플카드 ', '샘플카드', 0, 11000, 0],
      ['201', '20111', 'C2', stamp, 'D1', '11', '샘플카드 ', '샘플카드', 500, 10000, 1000],
      ['201', '20111', 'C3', stamp, 'D4', '11', '샘플카드 ', '샘플카드', 0, 2200, 0],
      ['201', '20111', 'C4', stamp, 'B1', '99', '현금영수증', '샘플영수', 0, 5500, 0],
    ]);

    await run(`create table employeemanage (emp_no varchar, id varchar, password varchar, name varchar, branchcode varchar, right_ck2 varchar, work_flag varchar, email varchar)`);
    await insert('employeemanage', [
      ['S0001', 'hq', SAMPLE_PASSWORD, '샘플본사', '201', '1', '1', ''],
      ['S0002', 'branch', SAMPLE_PASSWORD, '샘플지점장', '201', '1', '1', ''],
      ['S0003', 'staff', SAMPLE_PASSWORD, '샘플직원', '202', '1', '1', ''],
      ['S0004', 'retired', SAMPLE_PASSWORD, '샘플퇴직', '201', '1', '3', ''],
      ['S0005', 'noweb', SAMPLE_PASSWORD, '샘플미허용', '201', '0', '1', ''],
    ]);

    await run(`create table programlist (prog_id varchar, name varchar)`);
    await insert('programlist', [['6201', 'BM410'], ['6206', 'BM415'], ['6250', 'BM450'], ['6210', 'BM419'], ['6213', 'BM423'], ['7113', 'BM713'], ['7153', 'BM7113'], ['7505', 'BM755'], ['7506', 'BM756'], ['7503', 'BM753'], ['7507', 'BM757'], ['7508', 'BM758'], ['7509', 'BM759'], ['7511', 'BM761'], ['7501', 'BM751'], ['7510', 'BM760'], ['7502', 'BM752'], ['7702', 'BM772'], ['7703', 'BM773'], ['7704', 'BM774'], ['7106', 'BM706'], ['7109', 'BM709'], ['6251', 'BM451'], ['6252', 'BM452'], ['6259', 'BM459'], ['6260', 'BM460'], ['6261', 'BM461'], ['6253', 'BM453'], ['6254', 'BM454'], ['6255', 'BM455'], ['6256', 'BM456'], ['6257', 'BM457'], ['6258', 'BM458'], ['6286', 'BM486'], ['6287', 'BM487'], ['6288', 'BM488'], ['9501', 'BM951'], ['9504', 'BM954'], ['9505', 'BM955'], ['9506', 'BM956'], ['9023', 'BM923'], ['9031', 'BM931'], ['9711', 'BM977'], ['9701', 'BM971'], ['9702', 'BM972'], ['9703', 'BM973'], ['9704', 'BM974'], ['9712', 'BM978'], ['9502', 'BM952'], ['9503', 'BM953'], ['9507', 'BM957'], ['6111', 'BM351'], ['6115', 'BM355'], ['6119', 'BM359'], ['6191', 'BM391'], ['6195', 'BM395'], ['6113', 'BM353'], ['6118', 'BM358'], ['6112', 'BM352'], ['6114', 'BM354'], ['6116', 'BM356'], ['6117', 'BM357'], ['6011', 'BM251'], ['6091', 'BM291'], ['6095', 'BM295'], ['6013', 'BM253'], ['6018', 'BM258'], ['6012', 'BM252'], ['6014', 'BM254'], ['6015', 'BM255'], ['6016', 'BM256'], ['6017', 'BM257'], ['4101', 'BM151'], ['4102', 'BM152'], ['4112', 'BM654'], ['4117', 'BM661'], ['4111', 'BM651'], ['4115', 'BM659'], ['1091', 'BM191'], ['4116', 'BM660'], ['4201', 'BM551'], ['4401', 'BM571'], ['4403', 'BM573'], ['4520', 'BM560'], ['4521', 'BM561'], ['4202', 'BM552'], ['4203', 'BM553'], ['4204', 'BM554'], ['4205', 'BM555'], ['4206', 'BM556'], ['4207', 'BM557'], ['4208', 'BM558'], ['4209', 'BM559'], ['4402', 'BM572'], ['4404', 'BM574'], ['4405', 'BM575'], ['6601', 'BM1011'], ['6602', 'BM1012'], ['6603', 'BM1013'], ['6604', 'BM1014'], ['6605', 'BM1015'], ['6606', 'BM1016'], ['6613', 'BM1023'], ['4501', 'BM581'], ['4518', 'BM598'], ['4509', 'BM589'], ['4513', 'BM593'], ['4514', 'BM594'], ['4515', 'BM595'], ['4516', 'BM596'], ['4517', 'BM597'], ['1092', 'BM192'], ['1093', 'BM193'], ['1094', 'BM194'], ['1095', 'BM195'], ['1096', 'BM196'], ['1097', 'BM197'], ['4103', 'BM153'], ['4104', 'BM154'], ['4105', 'BM155'], ['4504', 'BM584'], ['4505', 'BM585'], ['4522', 'BM562'], ['4502', 'BM582'], ['4503', 'BM583'], ['4512', 'BM592'], ['4536', 'BM563'], ['4511', 'BM591'], ['4506', 'BM586'], ['4507', 'BM587'], ['4508', 'BM588'], ['9908', 'BM998'], ['9906', 'BM996'], ['9907', 'BM997'], ['9902', 'BM992'], ['9904', 'BM994'], ['9905', 'BM995'], ['1009', 'BM135'], ['1023', 'BM123'], ['4531', 'BM531'], ['4532', 'BM532'], ['4533', 'BM533'], ['1267', 'BM166'], ['1268', 'BM167'], ['1269', 'BM168'], ['9801', 'BM981'], ['9802', 'BM982'], ['9803', 'BM983'], ['9805', 'BM985'], ['9806', 'BM986'], ['9807', 'BM987'], ['8111', 'BM811'], ['8501', 'BM851'], ['8502', 'BM852'], ['8503', 'BM853'], ['8504', 'BM854']]);

    // staff는 4111(매입처별 판매현황 II) 차단
    await run(`create table "right" (emp_no varchar, prog_id varchar, access_flag varchar)`);
    const rights: string[][] = [];
    for (const emp of ['S0001', 'S0002', 'S0003']) {
      for (const prog of ['4101', '4102', '4111', '4112', '4115', '4117']) rights.push([emp, prog, emp === 'S0003' && prog === '4111' ? '1' : '0']);
    }
    rights.push(['S0001', '1091', '0']); // 회원 조회 권한은 본사 계정에만
    // 전표·정산 화면은 본사 계정에만
    for (const prog of ['7113', '7153', '7505', '7506', '7503', '7507', '7508', '7509', '7511', '7501', '7510', '7502', '7702', '7703', '7704', '7106', '7109', '6201', '6206', '6250', '6210', '6213', '6252', '6259', '6260', '6261', '6251', '6253', '6254', '6255', '6256', '6257', '6258', '6286', '6287', '6288', '9701', '9702', '9703', '9704', '9504', '9505', '9506', '9023', '9031', '9711', '9712', '9501', '9502', '9503', '9507', '6115', '6119', '6191', '6195', '6113', '6118', '6111', '6112', '6114', '6116', '6117', '6091', '6095', '6013', '6018', '6011', '6012', '6014', '6015', '6016', '6017', '4116', '4201', '4401', '4403', '4520', '4521', '4202', '4203', '4204', '4205', '4206', '4207', '4208', '4209', '4402', '4404', '4405', '6601', '6602', '6603', '6604', '6605', '6606', '6613', '4501', '4518', '4509', '4513', '4514', '4515', '4516', '4517', '1092', '1093', '1094', '1095', '1096', '1097', '4103', '4104', '4105', '4504', '4505', '4522', '4502', '4503', '4512', '4536', '4511', '4506', '4507', '4508', '9908', '9906', '9907', '9902', '9904', '9905', '1009', '1023', '4531', '4532', '4533', '1267', '1268', '1269', '9801', '9802', '9803', '9805', '9806', '9807', '8111', '8501', '8502', '8503', '8504']) rights.push(['S0001', prog, '0']);
    await insert('"right"', rights);
  };
}
