unit Gunit_2;

interface

uses
  forms, sysutils, winsock, windows, Dialogs, Grids, AdvGrid,
  Graphics, Controls, ExtCtrls, StdCtrls,
  messages ,Classes;

const
  WM_SCANCODE = WM_USER + 1004;
  CALC_OUT_COLOR  = $00A89688;
  CALC_IN_COLOR   = $00D5CCC6;
  ddconfirm     = '확인';
  dderror       = '오류';
  ddcaution     = '경고';
  ddinformation = '안내';

var
  host                : string;
  connect_flag        : integer;     //connection T :
  search_flag         : integer = 0;
  CardTrans_Flag      : integer = 0; //카드 전송시 판매/환불구분 플래그
  ipaddress           : string;

  text1               : string = '***DAEDONG BOOKS***';
  text2               : string = 'Have a nice day!';
  scan_flag           : integer; // 0 : 상품검색 1 : 영수증 검색 2 : 회원검색
  sbuffer             : string;
  milage_percentage   : extended = 5;

  mem_no              : string;  //회원 판매인 경우 회원 번호
  mem_name            : string;  //회원 판매인 경우 회원 성명
  mem_flag            : integer; //유료/무료회원 플래그
  mem_point           : extended;//회원의 포인트
  mem_milage          : extended;//회원의 마일리지
  mem_totalbuy        : extended;//회원의 총구입액
  mem_monbuy          : extended;//회원의 해당월의 구입액
  mem_lastdate        : string;  //회원최근 구입일자

  salecode            : string;
  salediscount        : extended;//판매할인율
  defaultsalecount    : extended;//기본 판매수량

  saledivflag         : integer; //판매구분플래그

  branch_name         : string = '';
  branch_ceo          : string = '';  //영수증 출력에 필요
  branch_bizno        : string = '';
  branch_shortaddr    : string = '';
  branch_tel          : string = '';  //
  branch_hd1          : string = '';
  branch_hd2          : string = '';
  branch_ft1          : string = '';
  branch_ft2          : string = '';
  branch_ft3          : string = '';

  posip_pos_no        : string;    //포스번호
  posip_name          : string;    //포스명
  posip_ready_money   : currency;  //포스 준비금
  posip_print_flag    : integer;   //프스프린터 사용여부 플래그
  posip_logoname      : string;    //logo image name
  posip_uni_no        : string;

  emp_name            : string;    //직원명
  emp_id              : string;    //직원 아이디
  branchcode          : string;    //지점코드
  departcode          : string;    //부서코드

  card_no             : string;    //은행별 신용카드 고유구분번호
  parsingArray        : Array of string;

  exchange_pubmoney   : extended;//exchange_pubmoney

  dc_salemoney        : extended;//dc_salemoney

  credit_salemoney    : extended;  //외상금액
  credit_name         : string;    //외상고객명
  credit_tel          : string;    //연락처
  credit_memo         : string;    //외상 비고
  credit_expecteddate : string;    //수금예정일자
  //SnapshotThread      : TsnapshotThread;

  xCashInFlag, xSerialPort1, xSerialPort2,xDeviceModel : string;
  xLineType, xLinePort, xKiccIP, xKiccPort, xSignKind : string;

  xKeyInFlag, xSaleDate, xSaleNo, AcceptBuffer, ReceiveBuffer, SeedBuffer : string;
  xReasonType, xWorkFlag, xWorkCode, xJungIndex, xTerminalFlag, xTerminal, xDGFlag : string;
  xWcc, xCardNo, xCardNoCash, xCardTerm, xPayTerm, xMoney, xCashReceipt, xPreAcceptNo, xPreAcceptDate : string;
  xPassword, xBonusMoney, xVatMoney, xDscFlag, xBonusWcc, xBonusNo, xBonusPayTerm : string;
  xBonusAcceptNo, xDGLogOn, xFiller, xKookminFlag : string;

  xAcceptNo, xAcceptNoCash, xAcceptDate, xStoreNo, xCardName, xPubCode, xPubName, xInputCode, xInputName : string;
  xMessage, xNotice, xSaleCode, xDSCKind, xDivFlag, xPrintNo : string;

  function SearchIPaddress : string;

  function Align_GoodsName(goodsname : string; glength : integer) : string;
  function Parsing_GoodsName(goodsname : string) : string;
  function Encode_BuyRate(buyrate : integer) : string;

  function Code_Divergence(anycode : string) : string;
  function FromIsbn_ToEan(isbn : String) : string;
  function FromIssn_ToEan(issn : String) : string;
  function FromUcc_ToEan(ucc : String) : string;

  function BarCodeSearch(presentcode : string) : string;
  function MakingISSN(goodscode : string) : string;
  function MakingISBN(goodscode : string) : string;

  function MakingCode(Targetcode : String; targetdate : string) : String;
  function TrimMASK(const S: string): string;
  function check_figure(fig_str : string) : boolean;

  procedure Insert_Sale(branchcode, pos_no, salecode, sale_date, sale_time : string;
    sale_money, dc_money, receive_money, cash_money, coupon_money, exchange_money,
    card_money, cash_repay, exchange_repay, card_repay, credit_money : extended; emp_no : string;
    return_money : extended; mem_no, cancel_flag, card_no : string;
    dc_cash, coupon_repay, mileage_money, mileage_repay : extended);

  procedure Insert_SaleDe(branchcode, pos_no, salecode, sale_date : string;
    salede_index : integer; goodscode, salediv_flag, goodsname : string;
    ea, price, dc_price, goods_price, sale_money : extended; event_flag : string);

  procedure Insert_TempSale(branchcode, pos_no, salecode, sale_date, sale_time : string;
    sale_money, dc_money, receive_money, cash_money, coupon_money, exchange_money,
    card_money, cash_repay, exchange_repay, card_repay, credit_money : extended; emp_no : string;
    return_money : extended; mem_no, cancel_flag, card_no : string;
    dc_cash, coupon_repay, mileage_money, mileage_repay : extended);

  procedure Insert_TempSaleDe(branchcode, pos_no, salecode, sale_date : string;
    salede_index : integer; goodscode, salediv_flag, goodsname : string;
    ea, price, dc_price, goods_price, sale_money : extended; event_flag : string);

  procedure Insert_Credit(branchcode, creditcode, name, tel : string; credit_money : extended;
    expected_date, memo, credit_flag, emp_no, pos_no, salecode, mod_empno, mod_date : string;
    rest_money, cash_money, coupon_money, exchange_money, card_money, carryin_money, return_money : extended);
  procedure Insert_CreditDe(creditcode, branchcode : string;
    goods_index : integer; goodscode, name : string; ea, price, dc_price,
    sale_money : extended; salediv_flag : integer);

  procedure Update_Settlement(branchcode, pos_no, settle_date : string;
    cash_salemoney, cash_repay, card_salemoney, card_repay, coupon_salemoney, coupon_repay,
    exchange_salemoney, exchange_pubmoney, mileage_salemoney, mileage_repay, credit_salemoney,
    credit_carryinmoney, credit_inbankmoney, total_salemoney, dc_salemoney, return_money,
    discount_money, cancel_salemoney : extended; emp_no : string);

  procedure Insert_TempCredit(creditcode, name, tel : string; credit_money : extended;
    expected_date, memo, credit_flag, emp_no, salecode, mod_empno, mod_date : string;
    rest_money, cash_money, coupon_money, exchange_money, card_money, carryin_money, return_money : extended);
  procedure Insert_TempCreditDe(creditcode : string;
    goods_index : integer; goodscode, name : string; ea, price, DC_price,
    Sale_Money : extended; salediv_flag : integer);

  function Add_Comma(money:string): string;
  function Remove_Comma(money:string): string;
  function MemberRelation(RelationFlag : integer) : string;
  procedure GridClear(Sender: TObject);

  procedure LocalWrite(ssql : string);
  procedure LocalSelect(ssql : string);
  procedure LocalSelect2(ssql : string);
  procedure LocalSelect3(ssql : string);

  function server_jeongsan : boolean;
  procedure sync_settlement;

implementation

uses uDataUnit, uPM110;

//-- Local IP Address Search Function
function SearchIPaddress : string;
var
  wVersionRequested : WORD;
  wsaData : TWSAData;
  s : array[0..128] of char;
  HostName : PHostEnt;
  IPaddress : PChar;
begin
  {
  try
    wVersionRequested := makeword(1, 1);
    WSAStartup(wVersionRequested, wsaData);
    GetHostName(@s, 128);
    HostName := GetHostByName(@s);
    IPaddress := iNet_ntoa(PInAddr(HostName^.h_addr_list^)^);
    Result := IPaddress;
    WSACleanup;
  except
    Result := 'False';
  end;
  }
end;

function Get_KoreanCharPos(letter: string; WishCnt: Integer): Integer;
var
 i, msb: integer;
begin
 if System.Length(letter) < WishCnt then begin
   Get_KoreanCharPos := -1;
   System.Exit;
 end;

 msb := 0;
 for i := 1 to WishCnt do
   if (Integer(letter[i]) and Integer($80)) = Integer($80) then Inc(msb);

 if (msb mod 2) = 0 then {'$80'인것이 짝수개이면 완성된 한글문장}
   Get_KoreanCharPos := WishCnt
 else
   Get_KoreanCharPos := WishCnt - 1;
end;

function Align_GoodsName(goodsname : string; glength : integer) : string;
var
  i : integer;
begin
  if length(goodsname) > glength then begin
    i := Get_KoreanCharPos(goodsname, glength);
    goodsname := copy(goodsname, 1, i) + #13 + copy(goodsname, i + 1, length(goodsname));
  end;
  Result := goodsname;
end;

function Parsing_GoodsName(goodsname : string) : string;
begin
  goodsname := stringreplace(goodsname, #13, '', [rfReplaceAll]);
  goodsname := stringreplace(goodsname, '''', '''''', [rfReplaceAll]);
  Result := goodsname;
end;

function Encode_BuyRate(buyrate : integer) : string;
var
  p1 : string;
begin
  case (buyrate div 10) of
    9 : P1 := 'A';
    8 : P1 := 'B';
    7 : P1 := 'C';
    6 : P1 := 'D';
    5 : P1 := 'E';
    4 : P1 := 'F';
    3 : P1 := 'G';
    2 : P1 := 'H';
    1 : P1 := 'I';
    0 : P1 := 'J';
  end;
  case (buyrate mod 10) of
    9 : P1 := P1 + '9';
    8 : P1 := P1 + '8';
    7 : P1 := P1 + '7';
    6 : P1 := P1 + '6';
    5 : P1 := P1 + '5';
    4 : P1 := P1 + '4';
    3 : P1 := P1 + '3';
    2 : P1 := P1 + '2';
    1 : P1 := P1 + '1';
    0 : P1 := P1 + '0';
  end;
  Result := P1;
end;

function Code_Divergence(anycode : string) : string;
var
  i : integer;
  ssql, org_anycode, anycode1, anycode2 : string;
begin
  org_anycode := anycode;
  if (Length(anycode) = 14) then anycode := Copy(anycode,2,12);
  if (Length(anycode) > 13) then anycode := Copy(anycode,1,13);

  //--goodscode check
  ssql := 'select * from goods where goodscode = ''' + anycode + ''' ';
  with dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := ssql;
    Open;
    if dm1.OraQuery3.RecordCount = 1 then begin
      Result := 'B' + anycode;
      Exit;
    end;
  end;

  //--barcode check
  ssql := 'select * from goods where barcode = ''' + anycode + ''' ';
  with dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := ssql;
    Open;
    if dm1.OraQuery3.RecordCount = 1 then begin
      Result := 'Y' + anycode;
      Exit;
    end else if dm1.OraQuery3.RecordCount > 1 then begin
      Result := 'N' + anycode;
      Exit;
    end else begin
      anycode1 := '0' + anycode;
      ssql := 'select * from goods where barcode = ''' + anycode1 + ''' ';
      with dm1.OraQuery3 do begin
        Close;
        SQL.Clear;
        SQL.Text := ssql;
        Open;
      end;
      if dm1.OraQuery3.RecordCount <> 0 then begin
        Result := 'Y' + anycode1;
        Exit;
      end else begin
        anycode2 := '00' + anycode;
        ssql := 'select * from goods where barcode = ''' + anycode2 + ''' ';
        with dm1.OraQuery3 do begin
          Close;
          SQL.Clear;
          SQL.Text := ssql;
          Open;
        end;
        if dm1.OraQuery3.RecordCount <> 0 then begin
          Result := 'Y' + anycode2;
          Exit;
        end;
      end;
    end;
  end;
  
  case Length(anycode) of
   12 : begin
          if Copy(anycode,1,1) = '9' then anycode1 := 'B' + Copy(anycode,2,11);
          if Copy(anycode,1,1) = '8' then anycode1 := 'G' + Copy(anycode,2,11);

          ssql := 'select * from goods where goodscode = ''' + anycode1 + ''' ';
          with dm1.OraQuery3 do begin
            Close;
            SQL.Clear;
            SQL.Text := ssql;
            Open;
            if RecordCount = 1 then begin
              Result := 'B' + anycode1;
            end else begin
              if (branchcode = '201') or (branchcode = '202') or (branchcode = '204') or
                 (branchcode = '206') or (branchcode = '208') then begin
                 ssql := 'select g.goodscode '
                       + 'from goods_m gm, goods g '
                       + 'where gm.newgoodscode = g.goodscode '
                       + '  and gm.goodscode1 = ''' + anycode1 + ''' ';
                 with dm1.OraQuery3 do begin
                   Close;
                   SQL.Clear;
                   SQL.Text := ssql;
                   Open;
                   if RecordCount = 1 then begin
                     Result := 'B' + FieldByName('goodscode').AsString;
                   end else begin
                      Result := 'E' + anycode;
                   end;
                 end;
              end else begin
                ssql := 'select g.goodscode '
                       + 'from goods_m gm, goods g '
                       + 'where gm.newgoodscode = g.goodscode '
                       + '  and gm.goodscode2 = ''' + anycode1 + ''' ';
                 with dm1.OraQuery3 do begin
                   Close;
                   SQL.Clear;
                   SQL.Text := ssql;
                   Open;
                   if RecordCount = 1 then begin
                     Result := 'B' + FieldByName('goodscode').AsString;
                   end else begin
                      Result := 'E' + anycode;
                   end;
                 end;
              end;
            end;
          end;
          {
          if (Copy(anycode1,1,1) = 'B') then begin
            Result := 'B' + anycode1;
          end else if (Copy(anycode1,1,1) = 'G') then begin
            Result := 'G' + anycode1;
          end else begin
            anycode2 := FromUcc_ToEAN(anycode);
            ssql := 'select asddcode, asddseq, goodscode from goodsasdd '
                  + 'where branchcode = ''' + branchcode + ''''
                  + '  and asddcode = ''' + anycode2 + ''' '
                  + 'order by asddseq desc ';
            with dm1.OraQuery3 do begin
              Close;
              SQL.Clear;
              SQL.Text := ssql;
              Open;
              if RecordCount = 0 then begin
                ssql := 'select asddcode, asddseq, goodscode from goodsasdd '
                      + 'where branchcode = ''' + branchcode + ''''
                      + '  and asddcode = ''' + anycode + ''' '
                      + 'order by asddseq desc ';
                with dm1.OraQuery3 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := ssql;
                  Open;
                  if RecordCount = 0 then begin
                    anycode2 := '';
                    for i := 1 to 13-length(anycode) do anycode2 := anycode2 + '0';
                    anycode2 := anycode2 + anycode;
                    ssql := 'select asddcode, asddseq, goodscode from goodsasdd '
                          + ' where branchcode = ''' + branchcode + ''''
                          + '   and asddcode = ''' + anycode2 + ''' '
                          + ' order by asddseq desc ';
                    with dm1.OraQuery3 do begin
                      Close;
                      SQL.CLear;
                      SQL.Text := ssql;
                      Open;
                      if RecordCount = 0 then begin
                        Result := 'E' + anycode;
                      end else if RecordCount = 1 then begin
                        Result := 'B' + fieldbyname('goodscode').asstring;
                      end else begin
                        anycode2 := '(';
                        for i := 1 to RecordCount do begin
                          if i <> 1 then anycode2 := anycode2 + ',';
                          anycode2 := anycode2 + '''' + fieldbyname('goodscode').asstring + '''';
                          next;
                        end;
                        anycode2 := anycode2 + ')';
                        Result := 'M' + anycode2;
                      end;
                    end;
                  end else if RecordCount = 1 then begin
                    Result := 'B' + fieldbyname('goodscode').asstring;
                  end else begin
                    anycode2 := '(';
                    for i := 1 to RecordCount do begin
                      if i <> 1 then anycode2 := anycode2 + ',';
                      anycode2 := anycode2 + '''' + fieldbyname('goodscode').asstring + '''';
                      next;
                    end;
                    anycode2 := anycode2 + ')';
                    Result := 'M' + anycode2;
                  end;
                end;
              end else if RecordCount = 1 then begin
                Result := 'B' + fieldbyname('goodscode').asstring;
              end else begin
                anycode2 := '(';
                for i := 1 to RecordCount do begin
                  if i <> 1 then anycode2 := anycode2 + ',';
                  anycode2 := anycode2 + '''' + fieldbyname('goodscode').asstring + '''';
                  next;
                end;
                anycode2 := anycode2 + ')';
                Result := 'M' + anycode2;
              end;
            end;
          end;
          }
        end;
   13 : begin
          if (Copy(anycode,1,3) = '978') or (Copy(anycode,1,3) = '977') or (Copy(anycode,1,3) = '979')
            or (Copy(anycode,1,3) = '880') then begin
            Result := 'Y' + anycode;
          end else begin
            if Copy(anycode,1,1) = '9' then anycode1 := 'B' + Copy(anycode,2,11);
            if Copy(anycode,1,1) = '8' then anycode1 := 'G' + Copy(anycode,2,11);

            ssql := 'select * from goods where goodscode = ''' + anycode1 + ''' ';
            with dm1.OraQuery3 do begin
              Close;
              SQL.Clear;
              SQL.Text := ssql;
              Open;
            end;
            if dm1.OraQuery3.RecordCount = 1 then begin
              Result := 'B' + anycode1;
            end else begin
              ssql := 'select * from goods where barcode = ''' + anycode + ''' ';
              with dm1.OraQuery3 do begin
                Close;
                SQL.Clear;
                SQL.Text := ssql;
                Open;
              end;
              if dm1.OraQuery3.RecordCount <> 0 then begin
                Result := 'Y' + anycode;
              end else begin
                ssql := 'select asddcode, asddseq, goodscode from goodsasdd '
                      + 'where branchcode = ''' + branchcode + ''''
                      + '  and asddcode = ''' + anycode + ''' '
                      + 'order by asddseq desc ';
                with dm1.OraQuery3 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := ssql;
                  Open;
                  if RecordCount = 0 then begin
                    Result := 'E' + anycode;
                  end else if RecordCount = 1 then begin
                    Result := 'B' + fieldbyname('goodscode').asstring;
                  end else begin
                    anycode2 := '(';
                    for i := 1 to RecordCount do begin
                      if i <> 1 then anycode2 := anycode2 + ',';
                      anycode2 := anycode2 + '''' + fieldbyname('goodscode').asstring + '''';
                      next;
                    end;
                    anycode2 := anycode2 + ')';
                    Result := 'M' + anycode2;
                  end;
                end;
              end;
            end;
          end;
        end;
   else begin
          if (Length(anycode) = 10) and (Copy(anycode,1,2) = '89') then begin
            Result := 'Y' + FromIsbn_ToEAN(anycode);
          end else if Length(anycode) = 11 then begin
            anycode1 := '0' + anycode;
            anycode2 := FromUcc_ToEAN(anycode1);
            ssql := 'select asddcode, asddseq, goodscode from goodsasdd '
                  + 'where branchcode = ''' + branchcode + ''''
                  + '  and asddcode = ''' + anycode2 + ''' '
                  + 'order by asddseq desc ';
            with dm1.OraQuery3 do begin
              Close;
              SQL.Clear;
              SQL.Text := ssql;
              Open;
              if RecordCount = 0 then begin
                ssql := 'select asddcode, asddseq, goodscode from goodsasdd '
                      + 'where branchcode = ''' + branchcode + ''''
                      + '  and asddcode = ''' + anycode + ''' '
                      + 'order by asddseq desc ';
                with dm1.OraQuery3 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := ssql;
                  Open;
                  if RecordCount = 0 then begin
                    anycode2 := '';
                    for i := 1 to 13-length(anycode) do anycode2 := anycode2 + '0';
                    anycode2 := anycode2 + anycode;
                    ssql := 'select asddcode, asddseq, goodscode from goodsasdd '
                          + ' where branchcode = ''' + branchcode + ''''
                          + '   and asddcode = ''' + anycode2 + ''' '
                          + ' order by asddseq desc ';
                    with dm1.OraQuery3 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := ssql;
                      Open;
                      if RecordCount = 0 then begin
                        Result := 'E' + anycode;
                      end else if RecordCount = 1 then begin
                        Result := 'B' + fieldbyname('goodscode').asstring;
                      end else begin
                        anycode2 := '(';
                        for i := 1 to RecordCount do begin
                          if i <> 1 then anycode2 := anycode2 + ',';
                          anycode2 := anycode2 + '''' + fieldbyname('goodscode').asstring + '''';
                          next;
                        end;
                        anycode2 := anycode2 + ')';
                        Result := 'M' + anycode2;
                      end;
                    end;
                  end else if RecordCount = 1 then begin
                    Result := 'B' + fieldbyname('goodscode').asstring;
                  end else begin
                    anycode2 := '(';
                    for i := 1 to RecordCount do begin
                      if i <> 1 then anycode2 := anycode2 + ',';
                      anycode2 := anycode2 + '''' + fieldbyname('goodscode').asstring + '''';
                      next;
                    end;
                    anycode2 := anycode2 + ')';
                    Result := 'M' + anycode2;
                  end;
                end;
              end else if RecordCount = 1 then begin
                Result := 'B' + fieldbyname('goodscode').asstring;
              end else begin
                anycode2 := '(';
                for i := 1 to RecordCount do begin
                  if i <> 1 then anycode2 := anycode2 + ',';
                  anycode2 := anycode2 + '''' + fieldbyname('goodscode').asstring + '''';
                  next;
                end;
                anycode2 := anycode2 + ')';
                Result := 'M' + anycode2;
              end;
            end;
          end else begin
            ssql := 'select asddcode, asddseq, goodscode from goodsasdd '
                  + 'where branchcode = ''' + branchcode + ''''
                  + '  and asddcode = ''' + anycode + ''' '
                  + 'order by asddseq desc ';
            with dm1.OraQuery3 do begin
              Close;
              SQL.Clear;
              SQL.Text := ssql;
              Open;
              if RecordCount = 0 then begin
                anycode2 := '';
                for i := 1 to 13-length(anycode) do anycode2 := anycode2 + '0';
                anycode2 := anycode2 + anycode;
                ssql := 'select asddcode, asddseq, goodscode from goodsasdd '
                      + ' where branchcode = ''' + branchcode + ''''
                      + '   and asddcode = ''' + anycode2 + ''' '
                      + ' order by asddseq desc ';
                with dm1.OraQuery3 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := ssql;
                  Open;
                  if RecordCount = 0 then begin
                    Result := 'E' + anycode;
                  end else if RecordCount = 1 then begin
                    Result := 'B' + fieldbyname('goodscode').asstring;
                  end else begin
                    anycode2 := '(';
                    for i := 1 to RecordCount do begin
                      if i <> 1 then anycode2 := anycode2 + ',';
                      anycode2 := anycode2 + '''' + fieldbyname('goodscode').asstring + '''';
                      next;
                    end;
                    anycode2 := anycode2 + ')';
                    Result := 'M' + anycode2;
                  end;
                end;
              end else if RecordCount = 1 then begin
                Result := 'B' + fieldbyname('goodscode').asstring;
              end else begin
                anycode2 := '(';
                for i := 1 to RecordCount do begin
                  if i <> 1 then anycode2 := anycode2 + ',';
                  anycode2 := anycode2 + '''' + fieldbyname('goodscode').asstring + '''';
                  next;
                end;
                anycode2 := anycode2 + ')';
                Result := 'M' + anycode2;
              end;
            end;
          end;
        end;
  end;
end;

function FromIsbn_ToEan(isbn : String) : string;
var
  toean : array[0..11] of integer;
  i, sum : integer;
begin
  for i := 0 to 11 do toean[i] := strtoint(copy('978' + copy(isbn, 1, 9), i+1, 1));

  sum := toean[0]*1 + toean[1]*3 + toean[2]*1 + toean[3]*3 + toean[4]*1 + toean[5]*3
       + toean[6]*1 + toean[7]*3 + toean[8]*1 + toean[9]*3 + toean[10]*1 + toean[11]*3;
  case (sum mod 10) of
    0 : result := '978' + copy(isbn, 1, 9) + '0';
    1 : result := '978' + copy(isbn, 1, 9) + '9';
    2 : result := '978' + copy(isbn, 1, 9) + '8';
    3 : result := '978' + copy(isbn, 1, 9) + '7';
    4 : result := '978' + copy(isbn, 1, 9) + '6';
    5 : result := '978' + copy(isbn, 1, 9) + '5';
    6 : result := '978' + copy(isbn, 1, 9) + '4';
    7 : result := '978' + copy(isbn, 1, 9) + '3';
    8 : result := '978' + copy(isbn, 1, 9) + '2';
    9 : result := '978' + copy(isbn, 1, 9) + '1';
  end;
end;

function FromIssn_ToEan(issn: string) : string;
var
  toean : array[0..11] of integer;
  i, sum : integer;
begin
  for i := 0 to 11 do toean[i] := strtoint(copy('977' + copy(issn, 1, 7) + '00', i+1, 1));

  sum := toean[0]*1 + toean[1]*3 + toean[2]*1 + toean[3]*3 + toean[4]*1 + toean[5]*3
       + toean[6]*1 + toean[7]*3 + toean[8]*1 + toean[9]*3 + toean[10]*1 + toean[11]*3;
  case (sum mod 10) of
    0 : result := '977' + copy(issn, 1, 7) + '00' +'0';
    1 : result := '977' + copy(issn, 1, 7) + '00' +'9';
    2 : result := '977' + copy(issn, 1, 7) + '00' +'8';
    3 : result := '977' + copy(issn, 1, 7) + '00' +'7';
    4 : result := '977' + copy(issn, 1, 7) + '00' +'6';
    5 : result := '977' + copy(issn, 1, 7) + '00' +'5';
    6 : result := '977' + copy(issn, 1, 7) + '00' +'4';
    7 : result := '977' + copy(issn, 1, 7) + '00' +'3';
    8 : result := '977' + copy(issn, 1, 7) + '00' +'2';
    9 : result := '977' + copy(issn, 1, 7) + '00' +'1';
  end;
end;

function FromUcc_ToEan(ucc : String) : string;
var
  toean : array[1..12] of integer;
  i, sum : integer;
begin
  for i := 1 to 12 do toean[i] := strtoint(copy(ucc, i, 1));

  sum := ((toean[2] + toean[4] + toean[6] + toean[8] + toean[10] + toean[12]) * 3)
       + (toean[1] + toean[3] + toean[5] + toean[7] + toean[9] + toean[11]);

  case (sum mod 10) of
    0 : result := ucc + '0';
    1 : result := ucc + '9';
    2 : result := ucc + '8';
    3 : result := ucc + '7';
    4 : result := ucc + '6';
    5 : result := ucc + '5';
    6 : result := ucc + '4';
    7 : result := ucc + '3';
    8 : result := ucc + '2';
    9 : result := ucc + '1';
  end;
end;

function BarCodeSearch(presentcode : string) : string;
begin
  if (copy(presentcode, 1, 1) = 'B') or (copy(presentcode, 1, 1) = 'G')
    or (presentcode = '') then
    Result := presentcode
  else begin
    case strtoint(copy(presentcode, 1, 3)) of
      978 : begin
             Result := MakingISBN(presentcode);
            end;
      977 : begin
             Result := MakingISSN(presentcode);
            end;
      else  begin
             Result := presentcode;
            end;
    end;
  end;
end;

function MakingISSN(goodscode : string) : string;
var
  issn : array[1..7] of integer;
  i, sum : integer;
begin
  for i := 1 to 7 do issn[i] := strtoint(copy(goodscode, i + 3, 1));

  sum := issn[1]*8 + issn[2]*7 + issn[3]*6 + issn[4]*5
       + issn[5]*4 + issn[6]*3 + issn[7]*2;
  case (sum mod 11) of
    0 : result := copy(goodscode, 4, 7) +'0';
    1 : result := copy(goodscode, 4, 7) +'X';
    2 : result := copy(goodscode, 4, 7) +'9';
    3 : result := copy(goodscode, 4, 7) +'8';
    4 : result := copy(goodscode, 4, 7) +'7';
    5 : result := copy(goodscode, 4, 7) +'6';
    6 : result := copy(goodscode, 4, 7) +'5';
    7 : result := copy(goodscode, 4, 7) +'4';
    8 : result := copy(goodscode, 4, 7) +'3';
    9 : result := copy(goodscode, 4, 7) +'2';
   10 : result := copy(goodscode, 4, 7) +'1';
  end;
end;

function MakingISBN(goodscode : String) : string;
var
  isbn : array[1..9] of integer;
  i, sum : integer;
begin
  for i := 1 to 9 do isbn[i] := strtoint(copy(goodscode, i + 3, 1));

  sum := isbn[1]*10 + isbn[2]*9 + isbn[3]*8 + isbn[4]*7 + isbn[5]*6
       + isbn[6]*5 + isbn[7]*4 + isbn[8]*3 + isbn[9]*2;
  case (sum mod 11) of
    0 : result := copy(goodscode, 4, 9) + '0';
    1 : result := copy(goodscode, 4, 9) + 'X';
    2 : result := copy(goodscode, 4, 9) + '9';
    3 : result := copy(goodscode, 4, 9) + '8';
    4 : result := copy(goodscode, 4, 9) + '7';
    5 : result := copy(goodscode, 4, 9) + '6';
    6 : result := copy(goodscode, 4, 9) + '5';
    7 : result := copy(goodscode, 4, 9) + '4';
    8 : result := copy(goodscode, 4, 9) + '3';
    9 : result := copy(goodscode, 4, 9) + '2';
   10 : result := copy(goodscode, 4, 9) + '1';
  end;
end;

function MakingCode(targetcode : String; targetdate : string) : String;
var
  BeforeDate, PresentDate, SerialNo, MadeSerial : String;
begin
  BeforeDate := Copy(TargetCode, 1, 8);
  PresentDate := FormatDateTime('yyyymmdd', Now());

  if CompareStr(BeforeDate, PresentDate) = 0 then begin
    SerialNo := IntToStr(StrToInt(Copy(TargetCode, 9, 12)) + 1);
    case Length(SerialNo) of
      1 : MadeSerial := '000' + SerialNo;
      2 : MadeSerial := '00' + SerialNo;
      3 : MadeSerial := '0' + SerialNo;
      4 : MadeSerial := SerialNo;
    end;
  end else begin
    MadeSerial := '0001';
  end;
  if Length(TargetDate) <> 0 then
    MadeSerial := TargetDate + MadeSerial
  else begin
    MadeSerial := PresentDate + Madeserial;
  end;
  Result := MadeSerial;
end;

procedure Sync_Settlement;
var
  ssql : string;
begin
  {
  sysutils.ShortDateFormat := 'yyyymmddhhnnss';

  ssql := 'select * from settlement '
        + 'where branchcode = ''' + branchcode + ''' '
        + '  and pos_no = ''' + posip_pos_no + ''' '
        + '  and settle_date = ''' + copy(datetostr(now), 1, 8) + '''';
  localselect(ssql);

  ssql := 'select settle_date from settlement '
        + ' where settle_date = ''' + copy(datetostr(now), 1, 8) + '''';
  with dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := ssql;
    Open;
  end;
  dm1.OraSession1.StartTransaction;
  try
    with dm1.lselect1 do begin
      if dm1.OraQuery3.RecordCount <> 0 then begin
        ssql := 'update settlement set '
              + '  starttime = ''' + fieldbyname('starttime').asstring + ''', '
              + '  endtime = ''' + fieldbyname('endtime').asstring + ''', '
              + '  pre_money = ' + fieldbyname('pre_money').asstring + ', '
              + '  cash_salecount = ' + fieldbyname('cash_salecount').asstring + ', '
              + '  cash_salemoney = ' + fieldbyname('cash_salemoney').asstring + ', '
              + '  cash_repay = ' + fieldbyname('cash_repay').asstring + ', '
              + '  card_salecount = ' + fieldbyname('card_salecount').asstring + ', '
              + '  card_salemoney = ' + inttostr(fieldbyname('card_salemoney').asinteger
                                               - fieldbyname('card_repay').asinteger) + ', '
              + '  coupon_salecount = ' + fieldbyname('coupon_salecount').asstring + ', '
              + '  coupon_salemoney = ' + fieldbyname('coupon_salemoney').asstring + ', '
              + '  other_repay = ' + fieldbyname('coupon_repay').asstring + ', '
              + '  exchange_salecount = ' + fieldbyname('exchange_salecount').asstring + ', '
              + '  exchange_salemoney = ' + fieldbyname('exchange_salemoney').asstring + ', '
              + '  exchange_pubcount = ' + fieldbyname('exchange_pubcount').asstring + ', '
              + '  exchange_pubmoney = ' + fieldbyname('exchange_pubmoney').asstring + ', '
              + '  mileage_salecount = ' + fieldbyname('mileage_salecount').asstring + ', '
              + '  mileage_salemoney = ' + fieldbyname('mileage_salemoney').asstring + ', '
              + '  mileage_repay = ' + fieldbyname('mileage_repay').asstring + ', '
              + '  credit_salecount = ' + fieldbyname('credit_salecount').asstring + ', '
              + '  credit_salemoney = ' + fieldbyname('credit_salemoney').asstring + ', '
              + '  credit_inbankmoney = ' + fieldbyname('credit_inbankmoney').asstring + ', '
              + '  credit_carryinmoney = ' + fieldbyname('credit_carryinmoney').asstring + ', '
              + '  minbank_money = ' + fieldbyname('minbank_money').asstring + ', '
              + '  insufficient_money = ' + fieldbyname('insufficient_money').asstring + ', '
              + '  total_salemoney = ' + fieldbyname('total_salemoney').asstring + ', '
              + '  dc_salemoney = ' + fieldbyname('dc_salemoney').asstring + ', '
              + '  return_money = ' + fieldbyname('return_money').asstring + ', '
              + '  discount_money = ' + fieldbyname('discount_money').asstring + ', '
              + '  cancel_salemoney = ' + fieldbyname('cancel_salemoney').asstring + ', '
              + '  emp_no = ''' + fieldbyname('emp_no').asstring + ''' '
              + 'where branchcode = ''' + branchcode + ''' '
              + '  and pos_no = ''' + posip_pos_no + ''' '
              + '  and settle_date = ''' + copy(datetostr(now), 1, 8) + '''';
      end else begin
        ssql := 'Insert into settlement(branchcode, pos_no, settle_date, starttime, '
              + '  endtime, pre_money, cash_salecount, cash_salemoney, cash_repay, '
              + '  card_salecount, card_salemoney, coupon_salecount, coupon_salemoney, '
              + '  other_repay, exchange_salecount, exchange_salemoney, exchange_pubcount, '
              + '  exchange_pubmoney, credit_salecount, credit_salemoney, credit_inbankmoney, '
              + '  credit_carryinmoney, minbank_money, insufficient_money, total_salemoney, '
              + '  dc_salemoney, return_money, discount_money, cancel_salemoney, emp_no) '
              + ' values('
              + ' ''' + fieldbyname('branchcode').asstring + ''''
              + ',''' + fieldbyname('pos_no').asstring + ''''
              + ',''' + fieldbyname('settle_date').asstring + ''''
              + ',''' + fieldbyname('starttime').asstring + ''''
              + ',''' + fieldbyname('endtime').asstring + ''''
              + ','   + fieldbyname('pre_money').asstring
              + ','   + fieldbyname('cash_salecount').asstring
              + ','   + fieldbyname('cash_salemoney').asstring
              + ','   + fieldbyname('cash_repay').asstring
              + ','   + fieldbyname('card_salecount').asstring
              + ','   + inttostr(fieldbyname('card_salemoney').asinteger
                               - fieldbyname('card_repay').asinteger)
              + ','   + fieldbyname('coupon_salecount').asstring
              + ','   + fieldbyname('coupon_salemoney').asstring
              + ','   + fieldbyname('coupon_repay').asstring
              + ','   + fieldbyname('exchange_salecount').asstring
              + ','   + fieldbyname('exchange_salemoney').asstring
              + ','   + fieldbyname('exchange_pubcount').asstring
              + ','   + fieldbyname('exchange_pubmoney').asstring
              + ','   + fieldbyname('credit_salecount').asstring
              + ','   + fieldbyname('credit_salemoney').asstring
              + ','   + fieldbyname('credit_inbankmoney').asstring
              + ','   + fieldbyname('credit_carryinmoney').asstring
              + ','   + fieldbyname('minbank_money').asstring
              + ','   + fieldbyname('insufficient_money').asstring
              + ','   + fieldbyname('total_salemoney').asstring
              + ','   + fieldbyname('dc_salemoney').asstring
              + ','   + fieldbyname('return_money').asstring
              + ','   + fieldbyname('discount_money').asstring + ' '
              + ','   + fieldbyname('cancel_salemoney').asstring
              + ',''' + fieldbyname('emp_no').asstring + ''')';
      end;
    end;
    with dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := ssql;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
  except
    dm1.OraSession1.RollBack;
  end;
  }
end;

function Server_Jeongsan;
var
  ssql : string;
begin
  ssql := 'select settle_date from settlement '
        + ' where settle_date = ''' + copy(datetostr(now), 1, 8) + '''';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := ssql;
    Open;
  end;
  if dm1.OraQuery1.RecordCount <> 0 then
    result := true
  else
    result := false;
end;

procedure Insert_TempCredit(creditcode, name, tel : string; credit_money : extended;
  expected_date, memo, credit_flag, emp_no, salecode, mod_empno, mod_date : string;
 rest_money, cash_money, coupon_money, exchange_money, card_money, carryin_money, return_money : extended);
var
  ssql : string;
begin
  ssql := 'Insert into tempcredit(creditcode, name, tel, credit_money, '
        + '  expected_date, memo, credit_flag, emp_no, salecode, '
        + '  mod_empno, mod_date, rest_money, cash_money, coupon_money, '
        + '  exchange_money, card_money, carryin_money, return_money) '
        + 'values('
        + ''''  + creditcode    + ''''
        + ',''' + name          + ''''
        + ',''' + tel           + ''''
        + ','   + floattostr(credit_money)
        + ',''' + expected_date + ''''
        + ',''' + memo          + ''''
        + ',''' + credit_flag   + ''''
        + ',''' + emp_no        + ''''
        + ',''' + salecode      + ''''
        + ',''' + emp_no        + ''''
        + ',''' + mod_date      + ''''
        + ','   + floattostr(rest_money)
        + ','   + floattostr(cash_money)
        + ','   + floattostr(coupon_money)
        + ','   + floattostr(exchange_money)
        + ','   + floattostr(card_money)
        + ','   + floattostr(carryin_money)
        + ','   + floattostr(return_money) + ')';   //외상수금에서 거스름돈 check
  localwrite(ssql);
end;

procedure Insert_TempCreditDe(creditcode : string;
  goods_index : integer; goodscode, name : string; ea, price, DC_price,
  Sale_Money : extended; salediv_flag : integer);
var
  ssql : string;
begin
  ssql := 'Insert into tempcreditde (creditcode, goods_index, goodscode, '
        + '  name, ea, price, DC_price, sale_money, salediv_flag) '
        + 'values ('
        + ''''  + creditcode             + ''''
        + ','   + inttostr(goods_Index)
        + ',''' + goodscode              + ''''
        + ',''' + name                   + ''''
        + ','   + floattostr(ea)
        + ','   + floattostr(price)
        + ','   + floattostr(DC_price)
        + ','   + floattostr(Sale_Money)
        + ',''' + inttostr(salediv_flag) + ''''
        + ')';
  Localwrite(ssql);
end;

procedure Update_Settlement(branchcode, pos_no, settle_date : string;
    cash_salemoney, cash_repay, card_salemoney, card_repay, coupon_salemoney, coupon_repay,
    exchange_salemoney, exchange_pubmoney, mileage_salemoney, mileage_repay, credit_salemoney,
    credit_carryinmoney, credit_inbankmoney, total_salemoney, dc_salemoney, return_money,
    discount_money, cancel_salemoney : extended; emp_no : string);
var
  cash_salecount, card_salecount, coupon_salecount : extended;
  exchange_salecount, exchange_pubcount, mileage_salecount, credit_salecount : extended;
begin
  {
  cash_salecount := 0;       card_salecount := 0;
  coupon_salecount := 0;     exchange_salecount := 0;
  exchange_Pubcount := 0;    mileage_salecount := 0;
  credit_salecount := 0;

  if cash_salemoney <> 0 then cash_salecount := 1;
  if card_salemoney <> 0 then card_salecount := 1;
  if coupon_salemoney <> 0 then coupon_salecount := 1;
  if exchange_salemoney <> 0 then exchange_salecount := 1;
  if exchange_pubmoney <> 0 then exchange_Pubcount := 1;
  if mileage_salemoney <> 0 then mileage_salecount := 1;
  if credit_salemoney <> 0 then credit_salecount := 1;

  with dm1.LWrite1 do begin
    Close;
    SQL.Clear;
    SQL.Add('Update Settlement Set');
    SQL.Add('  cash_salecount = cash_salecount + :cash_salecount,');
    SQL.Add('  cash_salemoney = cash_salemoney + :cash_salemoney,');
    SQL.Add('  cash_repay = cash_repay + :cash_repay,');
    SQL.Add('  card_salecount = card_salecount + :card_salecount,');
    SQL.Add('  card_salemoney = card_salemoney + :card_salemoney,');
    SQL.Add('  card_repay = card_repay + :card_repay,');
    SQL.Add('  coupon_salecount = coupon_salecount + :coupon_salecount,');
    SQL.Add('  coupon_salemoney = coupon_salemoney + :coupon_salemoney,');
    SQL.Add('  coupon_repay = coupon_repay + :coupon_repay,');
    SQL.Add('  exchange_salecount = exchange_salecount + :exchange_salecount,');
    SQL.Add('  exchange_salemoney = exchange_salemoney + :exchange_salemoney,');
    SQL.Add('  exchange_pubcount = exchange_pubcount + :exchange_pubcount,');
    SQL.Add('  exchange_pubmoney = exchange_pubmoney + :exchange_pubmoney,');
    SQL.Add('  mileage_salecount = mileage_salecount + :mileage_salecount,');
    SQL.Add('  mileage_salemoney = mileage_salemoney + :mileage_salemoney,');
    SQL.Add('  mileage_repay = mileage_repay + :mileage_repay,');
    SQL.Add('  credit_salecount = credit_salecount + :credit_salecount,');
    SQL.Add('  credit_salemoney = credit_salemoney + :credit_salemoney,');
    SQL.Add('  credit_carryinmoney = credit_carryinmoney + :credit_carryinmoney,');
    SQL.Add('  credit_inbankmoney = credit_inbankmoney + :credit_inbankmoney,');
    SQL.Add('  total_salemoney = total_salemoney + :total_salemoney,');
    SQL.Add('  dc_salemoney = dc_salemoney + :dc_salemoney,');
    SQL.Add('  return_money = return_money + :return_money,');
    SQL.Add('  discount_money = discount_money + :discount_money,');
    SQL.Add('  cancel_salemoney = cancel_salemoney + :cancel_salemoney,');
    SQL.Add('  emp_no = :emp_no');
    SQL.Add('Where branchcode = :branchcode');
    SQL.Add('  and pos_no = :pos_no');
    SQL.Add('  and settle_date = :settle_date');
    ParamByName('branchcode').AsString := branchcode;
    ParamByName('pos_no').AsString := pos_no;
    ParamByName('settle_date').AsString := settle_date;
    ParamByName('cash_salecount').AsFloat := cash_salecount;
    ParamByName('cash_salemoney').AsFloat := cash_salemoney;
    ParamByName('cash_repay').AsFloat := cash_repay;
    ParamByName('card_salecount').AsFloat := card_salecount;
    ParamByName('card_salemoney').AsFloat := card_salemoney;
    ParamByName('card_repay').AsFloat := card_repay;
    ParamByName('coupon_salecount').AsFloat := coupon_salecount;
    ParamByName('coupon_salemoney').AsFloat := coupon_salemoney;
    ParamByName('coupon_repay').AsFloat := coupon_repay;
    ParamByName('exchange_salecount').AsFloat := exchange_salecount;
    ParamByName('exchange_salemoney').AsFloat := exchange_salemoney;
    ParamByName('exchange_pubcount').AsFloat := exchange_pubcount;
    ParamByName('exchange_pubmoney').AsFloat := exchange_pubmoney;
    ParamByName('mileage_salecount').AsFloat := mileage_salecount;
    ParamByName('mileage_salemoney').AsFloat := mileage_salemoney;
    ParamByName('mileage_repay').AsFloat := mileage_repay;
    ParamByName('credit_salecount').AsFloat := credit_salecount;
    ParamByName('credit_salemoney').AsFloat := credit_salemoney;
    ParamByName('credit_carryinmoney').AsFloat := credit_carryinmoney;
    ParamByName('credit_inbankmoney').AsFloat := credit_inbankmoney;
    ParamByName('total_salemoney').AsFloat := total_salemoney;
    ParamByName('dc_salemoney').AsFloat := dc_salemoney;
    ParamByName('return_money').AsFloat := return_money;
    ParamByName('discount_money').AsFloat := discount_money;
    ParamByName('cancel_salemoney').AsFloat := cancel_salemoney;
    ParamByName('emp_no').AsString := emp_no;
    ExecSQL;
  end;
  }
end;

procedure Insert_Sale(branchcode, pos_no, salecode, sale_date, sale_time : string;
  sale_money, dc_money, receive_money, cash_money, coupon_money, exchange_money,
  card_money, cash_repay, exchange_repay, card_repay, credit_money : extended; emp_no : string;
  return_money : extended; mem_no, cancel_flag, card_no : string;
  dc_cash, coupon_repay, mileage_money, mileage_repay : extended);
var
  ssql : string;
begin
  ssql := 'Insert Into Sale (branchcode, pos_no, salecode, sale_date, '
        + '  sale_time, sale_money, dc_money, receive_money, cash_money, '
        + '  coupon_money, exchange_money, card_money, cash_repay, '
        + '  exchange_repay, card_repay, credit_money, emp_no, return_money, '
        + '  mem_no, cancel_flag, card_no, dc_cash, coupon_repay, mileage_money, '
        + '  mileage_repay) '
        + 'values '
        + ' (''' + branchcode + ''' '
        + ', ''' + pos_no + ''' '
        + ', ''' + salecode + ''' '
        + ', ''' + sale_date + ''' '
        + ', ''' + sale_time + ''' '
        + ', '   + floattostr(sale_money)
        + ', '   + floattostr(dc_money)
        + ', '   + floattostr(receive_money)
        + ', '   + floattostr(cash_money)
        + ', '   + floattostr(coupon_money)
        + ', '   + floattostr(exchange_money)
        + ', '   + floattostr(card_money)
        + ', '   + floattostr(cash_repay)
        + ', '   + floattostr(exchange_repay)
        + ', '   + floattostr(card_repay)
        + ', '   + floattostr(credit_money)
        + ', ''' + emp_no + ''' '
        + ', '   + floattostr(return_money)
        + ', ''' + mem_no + ''' '
        + ', ''' + cancel_flag + ''' '
        + ', ''' + card_no + ''' '
        + ', '   + floattostr(dc_cash)
        + ', '   + floattostr(coupon_repay)
        + ', '   + floattostr(mileage_money)
        + ', '   + floattostr(mileage_repay) + ')';
  with dm1.OraQuery4 do begin
    Close;
    SQL.Clear;
    SQL.Text := ssql;
    ExecSQL;
  end;
end;

procedure Insert_SaleDe(branchcode, pos_no, salecode, sale_date : string;
  salede_index : integer; goodscode, salediv_flag, goodsname : string;
  ea, price, dc_price, goods_price, sale_money : extended; event_flag : string);
var
  ssql : string;
begin
  ssql := 'Insert Into SaleDe (branchcode, pos_no, salecode, sale_date, '
        + '  salede_index, goodscode, salediv_flag, goodsname, ea, '
        + '  price, dc_price, goods_price, sale_money, event_flag) '
        + 'Values '
        + ' (''' + branchcode          + ''''
        + ', ''' + posip_pos_no        + ''''
        + ', ''' + salecode            + ''''
        + ', ''' + sale_date           + ''''
        + ',   ' + inttostr(salede_index)
        + ', ''' + goodscode           + ''''
        + ', ''' + salediv_flag        + ''''
        + ', ''' + goodsname           + ''''
        + ',   ' + floattostr(ea)
        + ',   ' + floattostr(price)
        + ',   ' + floattostr(dc_price)
        + ',   ' + floattostr(goods_price)
        + ',   ' + floattostr(sale_money)
        + ', ''' + event_flag          + ''')';
  with dm1.OraQuery4 do begin
    Close;
    SQL.Clear;
    SQL.Text := ssql;
    ExecSQL;
  end;
end;

procedure Insert_TempSale(branchcode, pos_no, salecode, sale_date, sale_time : string;
  sale_money, dc_money, receive_money, cash_money, coupon_money, exchange_money,
  card_money, cash_repay, exchange_repay, card_repay, credit_money : extended; emp_no : string;
  return_money : extended; mem_no, cancel_flag, card_no : string;
  dc_cash, coupon_repay, mileage_money, mileage_repay : extended);
var
  ssql : string;
begin
  ssql := 'Insert Into TempSale (branchcode, pos_no, salecode, sale_date, '
        + '  sale_time, sale_money, dc_money, receive_money, cash_money, '
        + '  coupon_money, exchange_money, card_money, cash_repay, '
        + '  exchange_repay, card_repay, credit_money, emp_no, return_money, '
        + '  mem_no, cancel_flag, card_no, dc_cash, coupon_repay, mileage_money, '
        + '  mileage_repay) '
        + 'values '
        + ' (''' + branchcode               + ''''
        + ', ''' + pos_no                   + ''''
        + ', ''' + salecode                 + ''''
        + ', ''' + sale_date                + ''''
        + ', ''' + sale_time                + ''''
        + ', '   + floattostr(sale_money)
        + ', '   + floattostr(dc_money)
        + ', '   + floattostr(receive_money)
        + ', '   + floattostr(cash_money)
        + ', '   + floattostr(coupon_money)
        + ', '   + floattostr(exchange_money)
        + ', '   + floattostr(card_money)
        + ', '   + floattostr(cash_repay)
        + ', '   + floattostr(exchange_repay)
        + ', '   + floattostr(card_repay)
        + ', '   + floattostr(credit_money)
        + ', ''' + emp_no                   + ''''
        + ', '   + floattostr(return_money)
        + ', ''' + mem_no                   + ''''
        + ', ''' + cancel_flag              + ''''
        + ', ''' + card_no                  + ''''
        + ', '   + floattostr(dc_cash)
        + ', '   + floattostr(coupon_repay)
        + ', '   + floattostr(mileage_money)
        + ', '   + floattostr(mileage_repay) + ')';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := ssql;
    ExecSQL;
  end;
end;

procedure Insert_TempSaleDe(branchcode, pos_no, salecode, sale_date : string;
  salede_index : integer; goodscode, salediv_flag, goodsname : string;
  ea, price, dc_price, goods_price, sale_money : extended; event_flag : string);
var
  ssql : string;
begin
  ssql := 'Insert Into TempSaleDe (branchcode, pos_no, salecode, sale_date, '
        + '  salede_index, goodscode, salediv_flag, goodsname, ea, '
        + '  price, dc_price, goods_price, sale_money, event_flag) '
        + 'Values '
        + ' (''' + branchcode          + ''''
        + ', ''' + posip_pos_no        + ''''
        + ', ''' + salecode            + ''''
        + ', ''' + sale_date           + ''''
        + ',   ' + inttostr(salede_index)
        + ', ''' + goodscode           + ''''
        + ', ''' + salediv_flag        + ''''
        + ', ''' + goodsname           + ''''
        + ',   ' + floattostr(ea)
        + ',   ' + floattostr(price)
        + ',   ' + floattostr(dc_price)
        + ',   ' + floattostr(goods_price)
        + ',   ' + floattostr(sale_money)
        + ', ''' + event_flag          + ''')';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := ssql;
    ExecSQL;
  end;
end;

procedure Insert_Credit(branchcode, creditcode, name, tel : string; credit_money : extended;
  expected_date, memo, credit_flag, emp_no, pos_no, salecode, mod_empno, mod_date : string;
  rest_money, cash_money, coupon_money, exchange_money, card_money, carryin_money, return_money : extended);
var
  ssql : string;
begin
  ssql := 'Insert into Credit(branchcode, creditcode, name, tel, credit_money, '
        + '  expected_date, memo, credit_flag, emp_no, pos_no, salecode, mod_empno, '
        + '  mod_date, rest_money, cash_money, coupon_money, exchange_money, '
        + '  card_money, carryin_money, return_money) '
        + 'values('
        + ''''  + branchcode    + ''''
        + ',''' + creditcode    + ''''
        + ',''' + name          + ''''
        + ',''' + tel           + ''''
        + ','   + floattostr(credit_money)
        + ',''' + expected_date + ''''
        + ',''' + memo          + ''''
        + ',''' + credit_flag   + ''''
        + ',''' + emp_no        + ''''
        + ',''' + pos_no        + ''''
        + ',''' + salecode      + ''''
        + ',''' + emp_no        + ''''
        + ',''' + mod_date      + ''''
        + ','   + floattostr(rest_money)
        + ','   + floattostr(cash_money)
        + ','   + floattostr(coupon_money)
        + ','   + floattostr(exchange_money)
        + ','   + floattostr(card_money)
        + ','   + floattostr(carryin_money)
        + ','   + floattostr(return_money) + ')';
  with dm1.OraQuery4 do begin
    Close;
    SQL.Clear;
    SQL.Text := ssql;
    ExecSQL;
  end;
end;

procedure Insert_CreditDe(creditcode, branchcode : string;
  goods_index : integer; goodscode, name : string; ea, price, dc_price,
  sale_money : extended; salediv_flag : integer);
var
  ssql : string;
begin
  ssql := 'Insert into creditde (creditcode, branchcode, goods_index, '
        + '  goodscode, name, ea, price, dc_price, sale_money, salediv_flag) '
        + 'values ('
        + ''''  + creditcode             + ''''
        + ',''' + branchcode             + ''''
        + ','   + inttostr(goods_Index)
        + ',''' + goodscode              + ''''
        + ',''' + name                   + ''''
        + ','   + floattostr(ea)
        + ','   + floattostr(price)
        + ','   + floattostr(DC_price)
        + ','   + floattostr(Sale_Money)
        + ',''' + inttostr(salediv_flag) + ''''
        + ')';
  with dm1.OraQuery4 do begin
    Close;
    SQL.Clear;
    SQL.Text := ssql;
    ExecSQL;
  end;
end;

procedure LocalSelect(ssql : string);
begin
end;

procedure LocalSelect2(ssql : string);
begin
end;

procedure LocalSelect3(ssql : string);
begin
end;

procedure LocalWrite(ssql : string);
begin
end;

function MemberRelation(RelationFlag : integer) : string;
begin
  case RelationFlag of
    1 : result := '조부';
    2 : result := '조모';
    3 : result := '부';
    4 : result := '모';
    5 : result := '배우자';
    6 : result := '형제';
    7 : result := '기타관계';
  end;
end;

function TrimMASK(const S: string): string;
var
  I: Integer;
begin
  for i:=1 to length(s) do begin
    if not(ord(s[i])=32) then Result:=result+s[i];
  end;
end;

procedure GridClear(sender:tobject);
var
  tmpBool : Boolean;
  TmpInteger : Integer;
begin
  with (Sender as TAdvStringGrid) do begin
    ClearRect(0, FixedRows, 40, RowCount-1);
    TmpInteger := FixedRows;
    RowCount := FixedRows + Integer(FloatingFooter.Visible) + 1;
    FixedRows := TmpInteger;
    tmpBool := MouseActions.DisjunctRowSelect;
    MouseActions.DisjunctRowSelect := False;
    MouseActions.DisjunctRowSelect := tmpBool;
    Refresh;
  end;
end;

//--돈의 자릿수에 '콤마' 넣는 함수
//--함수명 : add_comma(money:string)
function Add_Comma(money : string): string;
var
  count, minus_flag:integer;
  comma_money:string;
begin
  if money = '' then begin
    result := '';
    exit;
  end;
  minus_flag := 0;
  if strtoint(money) < 0 then begin
    minus_flag := 1;
    money := inttostr(abs(strtoint(money)));
  end else begin
    money := inttostr(strtoint(money));
  end;
  count := length(money) mod 3;
  if count=0 then
    comma_money := ''
  else
    comma_money := copy(money, 1, count);

  while count < Length(money) do begin
    if count = length(money) then break;
    if count = 0 then
      comma_money := copy(money, count+1, 3)
    else
      comma_money := comma_money + ',' + copy(money, count+1, 3);
    count := count + 3;
  end;
  if minus_flag = 1 then comma_money := '-' + comma_money;
  result := comma_money;
end;

//--돈의 자릿수에 '콤마' 빼는 함수
//--함수명 : remove_comma(money:string)
function Remove_Comma(money:string): string;
var
  no_comma_money:string;
  i:integer;
begin
  if money = '' then begin
    result := '';
    exit;
  end;
  no_comma_money := '';
  for i:=1 to length(money) do begin
    if money[i] <> ',' then no_comma_money := no_comma_money + money[i];
  end;
  result := no_comma_money;
end;

function check_figure(fig_str: string): boolean;
var
  str_num, i, j, k : integer;
  one_str : PChar;
  figure  : array[0..9] of pchar;
begin
  //문자열의 갯수 가져오기(한글은 2자리)
  str_num := strlen(PChar(fig_str));
  for j := 0 to (str_num - 1) do begin
    k := 0;
    one_str := PChar(copy(fig_str, j+1, 1));
    for i := 0 to 9 do begin
      figure[i] := pchar(inttostr(i));
      if (strcomp(one_str, figure[i]) = 0) then begin
        break;
      end else begin
        k := k + 1;
        if (k = 10) then begin
          result := false;
          exit;
        end;
      end;
    end;
  end;
  Result := true;
end;

//--도서 검색 코드 종류
function kindofcode(goodscode : string) : integer;
begin
  case strtoint(copy(goodscode, 1, 4)) of
    0000 : result := 1;
    0001 : result := 2;
  else begin
        case strtoint(copy(goodscode, 1, 3)) of
          978 : result := 3;
          977 : result := 4;
        else
            begin
              result := 5;
            end;
        end;
       end;
  end;
end;

end.
