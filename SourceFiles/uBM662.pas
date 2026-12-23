unit uBM662;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, System.DateUtils, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids,
  AdvObj, BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel, frxClass,
  LMDButtonControl, LMDCustomCheckBox, LMDCheckBox;

type
  TBM662 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    DetailPanel: TLMDSimplePanel;
    Label44: TLabel;
    grdDetail: TAdvStringGrid;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    cmbbxBranch: TComboBox;
    Label3: TLabel;
    btnFind: TLMDButton;
    Label2: TLabel;
    cmbbxKind: TComboBox;
    Label4: TLabel;
    btnMargam: TLMDButton;
    cmbbxYear: TComboBox;
    cmbbxMonth: TComboBox;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    cmbbxKind2: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnMargamClick(Sender: TObject);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
      GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnFindClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    xBranchCode : string;
  public
    { Public declarations }
  end;

var
  BM662: TBM662;
  SQLText: string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM662.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..16] then Format.Format := '#,##0';
end;

procedure TBM662.AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
  GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol = 0 then ExportCellAsString := True;
  if GridCol in [1..12] then ExportCellAsString := False;

  if GridCol in [0 .. 3, 5, 6, 17] then ExportCellAsString := True;
  if GridCol in [4, 7 .. 16] then ExportCellAsString := False;
end;

procedure TBM662.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM662.btnExcelClick(Sender: TObject);
begin
  if grdDetail.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail, AdvGridExcelIO1);
  grdDetail.SetFocus;
end;

procedure TBM662.btnFindClick(Sender: TObject);
var
  i, tempBuyNo : integer;
  xLastBuyNo : string;
  firstDate : TDateTime;
  xNowDate, xRegDate, xBook_or_not : string;
begin
  if (cmbbxKind.ItemIndex = 0) or (cmbbxKind.ItemIndex = 1) then begin
    Application.MessageBox('해당되지 않는 선택입니다.', '확인', MB_OK);
    cmbbxKind.SetFocus;
    Exit;
  end;

  xBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
  xBook_or_not := IntToStr(cmbbxKind.ItemIndex);

  xNowDate := cmbbxYear.Text + cmbbxMonth.Text;
  firstDate := StrtoDateTime(cmbbxYear.Text + '-' + cmbbxMonth.Text + '-01');
  xRegDate := FormatDateTime('yyyymmdd', EndOfAMonth(YearOf(firstDate), MonthOf(firstDate)));

  SQLText := 'select max(buy_no) as max_no '
           + 'from buy '
           + 'where branchcode = ''' + xBranchCode + ''' '
           + '  and buy_no like ''' + xRegDate + '%''';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if (RecordCount = 0) or (FieldByName('max_no').AsString = '') then begin
      tempBuyNo := 0;
    end else begin
      tempBuyNo := StrToInt(Copy(FieldByName('max_no').AsString, 9, 4));
    end;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail);
  try
    if cmbbxKind2.ItemIndex = 0 then begin
      SQLText := 'select s.branchcode, s.bizcode, z.name as bizname, '
               + '  sum(s.commit_ea) as commit_ea, sum(s.commit_money) as commit_money, '
               + '  sum(s.sellout_ea) as sellout_ea, sum(s.sellout_money) as sellout_money, '
               + '  sum(s.cashbuy_ea) as cashbuy_ea, sum(s.cashbuy_money) as cashbuy_money '
               + 'from (select * from biz where bizcode <> ''00000'') z, '
               + '  ( '
               + '  select branchcode, bizcode, '
               + '    decode(buydiv_flag,''1'',ea,0) as commit_ea, '
               + '    decode(buydiv_flag,''1'',price * buy_rate * 0.01 * ea,0) as commit_money, '
               + '    decode(buydiv_flag,''2'',ea,0) as sellout_ea, '
               + '    decode(buydiv_flag,''2'',price * buy_rate * 0.01 * ea,0) as sellout_money, '
               + '    decode(buydiv_flag,''3'',ea,0) as cashbuy_ea, '
               + '    decode(buydiv_flag,''3'',price * buy_rate * 0.01 * ea,0) as cashbuy_money '
               + '  from (select * from salede union all select * from tsalede) '
               + '  where branchcode = ''' + xBranchCode + ''' '
               + '    and sale_date like ''' + xNowDate + '%'' '
               + '    and salediv_flag in (''1'',''2'') ';
      if (xBranchCode = '202') or (xBranchCode = '205') then begin
        SQLText := SQLText
               + '    and bizcode not in (''17341'',''16428'',''16388'') ';
      end else if (xBranchCode = '203') or (xBranchCode = '204') then begin
        SQLText := SQLText
               + '    and bizcode not in (''16425'') ';
      end else if xBranchCode = '206' then begin
        SQLText := SQLText
               + '    and bizcode not in (''17052'',''16428'',''16987'') ';
      end else if xBranchCode = '209' then begin
        SQLText := SQLText
               + '    and bizcode not in (''16987'',''17052'',''17812'') ';
      end else if xBranchCode = '211' then begin
        SQLText := SQLText
               + '    and bizcode not in (''17052'') ';
      end;
      SQLText := SQLText
               + '  ) s '
               + 'where s.bizcode = z.bizcode '
               + '  and z.biz_kind = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' '
               + 'group by s.branchcode, s.bizcode, z.name '
               + 'order by bizname, s.bizcode ';
    end else if cmbbxKind2.ItemIndex = 1 then begin  //--특판
      SQLText := 'select s.branchcode, s.bizcode, z.name as bizname, '
               + '  sum(s.commit_ea) as commit_ea, sum(s.commit_money) as commit_money, '
               + '  sum(s.sellout_ea) as sellout_ea, sum(s.sellout_money) as sellout_money, '
               + '  sum(s.cashbuy_ea) as cashbuy_ea, sum(s.cashbuy_money) as cashbuy_money '
               + 'from (select * from biz where bizcode <> ''00000'') z, '
               + '  (select de.branchcode, de.bizcode, '
               + '     decode(de.buydiv_flag,''1'',de.deli_ea,0) as commit_ea, '
               + '     decode(de.buydiv_flag,''1'',de.price * de.buyrate * 0.01 * de.deli_ea,0) as commit_money, '
               + '     decode(de.buydiv_flag,''2'',de.deli_ea,0) as sellout_ea, '
               + '     decode(de.buydiv_flag,''2'',de.price * de.buyrate * 0.01 * de.deli_ea,0) as sellout_money, '
               + '     decode(de.buydiv_flag,''3'',de.deli_ea,0) as cashbuy_ea, '
               + '     decode(de.buydiv_flag,''3'',de.price * de.buyrate * 0.01 * de.deli_ea,0) as cashbuy_money '
               + '   from deliveryde de, (select * from delivery where state_flag = ''2'') d '
               + '   where d.branchcode = ''' + xBranchCode + ''' '
               + '     and d.complete_date like ''' + xNowDate + '%'' '
               + '     and d.branchcode = de.branchcode '
               + '     and d.deli_no = de.deli_no ';
      if (xBranchCode = '202') or (xBranchCode = '205') then begin
        SQLText := SQLText
               + '     and de.bizcode not in (''17341'',''16428'',''16388'') ';
      end else if (xBranchCode = '203') or (xBranchCode = '204') then begin
        SQLText := SQLText
               + '     and de.bizcode not in (''16425'') ';
      end else if xBranchCode = '206' then begin
        SQLText := SQLText
               + '     and de.bizcode not in (''17052'',''16428'',''16987'') ';
      end else if xBranchCode = '209' then begin
        SQLText := SQLText
               + '    and bizcode not in (''16987'',''17052'',''17812'') ';
      end else if xBranchCode = '211' then begin
        SQLText := SQLText
               + '    and bizcode not in (''17052'') ';
      end;
      SQLText := SQLText
               + '  union all '
               + '    select de.branchcode, de.bizcode, '
               + '     decode(de.buydiv_flag,''1'',(-1) * de.deli_ea,0) as commit_ea, '
               + '     decode(de.buydiv_flag,''1'',(-1) * (de.price * de.buyrate * 0.01 * de.deli_ea),0) as commit_money, '
               + '     decode(de.buydiv_flag,''2'',(-1) * de.deli_ea,0) as sellout_ea, '
               + '     decode(de.buydiv_flag,''2'',(-1) * (de.price * de.buyrate * 0.01 * de.deli_ea),0) as sellout_money, '
               + '     decode(de.buydiv_flag,''3'',(-1) * de.deli_ea,0) as cashbuy_ea, '
               + '     decode(de.buydiv_flag,''3'',(-1) * (de.price * de.buyrate * 0.01 * de.deli_ea),0) as cashbuy_money '
               + '   from deliveryde de, (select * from delivery where state_flag = ''4'') d '
               + '   where d.branchcode = ''' + xBranchCode + ''' '
               + '     and d.complete_date like ''' + xNowDate + '%'' '
               + '     and d.branchcode = de.branchcode '
               + '     and d.deli_no = de.deli_no ';
      if (xBranchCode = '202') or (xBranchCode = '205') then begin
        SQLText := SQLText
               + '     and de.bizcode not in (''17341'',''16428'',''16388'') ';
      end else if (xBranchCode = '203') or (xBranchCode = '204') then begin
        SQLText := SQLText
               + '     and de.bizcode not in (''16425'') ';
      end else if xBranchCode = '206' then begin
        SQLText := SQLText
               + '     and de.bizcode not in (''17052'',''16428'',''16987'') ';
      end else if xBranchCode = '209' then begin
        SQLText := SQLText
               + '    and bizcode not in (''16987'',''17052'',''17812'') ';
      end else if xBranchCode = '211' then begin
        SQLText := SQLText
               + '    and bizcode not in (''17052'') ';
      end;
      SQLText := SQLText
               + '  ) s '
               + 'where s.bizcode = z.bizcode '
               + '  and z.biz_kind = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' '
               + 'group by s.branchcode, s.bizcode, z.name '
               + 'order by bizname, s.bizcode ';
    end;
    with dm1.OraQuery5, grdDetail do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
        cmbbxYear.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Inc(tempBuyNo);
          xLastBuyNo := xRegDate + Format('%4.4d', [tempBuyNo]);

          Cells[0,  i] := FieldByName('bizcode').AsString;
          Cells[1,  i] := FieldByName('bizname').AsString;
          Cells[2,  i] := xRegDate;
          Cells[3,  i] := xLastBuyNo; //--FieldByName('bizname').AsString;
          Cells[4,  i] := Copy(xRegDate,3,6) + '-' + '001';
          Floats[5, i] := FieldByName('commit_ea').AsCurrency;
          Floats[6, i] := FieldByName('commit_money').AsCurrency;
          Floats[7, i] := FieldByName('sellout_ea').AsCurrency;
          Floats[8, i] := FieldByName('sellout_money').AsCurrency;
          Floats[9, i] := FieldByName('cashbuy_ea').AsCurrency;
          Floats[10,i] := FieldByName('cashbuy_money').AsCurrency;

          Next;
        end;
        EndUpdate;

        Cells[0, RowCount-1] := '합 계';
        Floats[5,RowCount-1] := ColumnSum(5,1,RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6,1,RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7,1,RowCount-2);
        Floats[8,RowCount-1] := ColumnSum(8,1,RowCount-2);
        Floats[9,RowCount-1] := ColumnSum(9,1,RowCount-2);
        Floats[10,RowCount-1] := ColumnSum(10,1,RowCount-2);
        FloatingFooter.Invalidate;

      end;
    end;
    Screen.Cursor := crDefault;
    grdDetail.Row := 1;
    grdDetail.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM662.btnMargamClick(Sender: TObject);
var
  i, nIndex : integer;
  xNowDate, xBook_or_not : string;
  xBranchCode, xBuyNo, xBizCode, xChitNo : string;
begin
  if grdDetail.Cells[1, 1] = '' then begin
    Application.MessageBox('등록할 매입내역이 없습니다.', '확인', MB_OK);
    cmbbxYear.SetFocus;
    Exit;
  end;

  xBranchcode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));

  SQLText := 'select * from closing '
           + 'where yearmonth = ''' + cmbbxYear.Text+cmbbxMonth.Text + ''' '
           + '  and branchcode = ''' + xBranchCode + ''' '
           + '  and m_kind = ''' + IntToStr(cmbbxKind2.ItemIndex) + ''' '
           + '  and m_flag = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      Application.MessageBox('마감된 자료입니다.', '확인', MB_OK);
      cmbbxYear.SetFocus;
      Exit;
    end;
  end;

  TopPanel.Enabled := False;

  Screen.Cursor := crSQLWait;
  dm1.OraSession1.StartTransaction;
  try
    with grdDetail do begin
      for i := 1 to RowCount-2 do begin

        Row := i;
        SetFocus;
        Application.ProcessMessages;

        xBranchcode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
        xBook_or_not := IntToStr(cmbbxKind.ItemIndex);
        xBizCode := Cells[0, i];
        xNowDate := Cells[2, i];
        xBuyNo := Cells[3, i];
        xChitNo := Cells[4, i];

        //--Buy Insert
        SQLText := 'insert into buy (branchcode, buy_no, reg_date, chit_date, '
                 + '  bizcode, commit_tea, commit_tmoney, commit_ttax, sellout_tea, '
                 + '  sellout_tmoney, sellout_ttax, cashbuy_tea, cashbuy_tmoney, '
                 + '  cashbuy_ttax, call_person, call_memo, emp_no) '
                 + ' values ('
                 + ' ''' + xBranchCode + ''', '
                 + ' ''' + xBuyNo + ''', '
                 + ' ''' + xNowDate + ''', '
                 + ' ''' + xChitNo + ''', '
                 + ' ''' + xBizCode + ''', '
                 + '   ' + FloatToStr(Floats[5, i]) + ', '
                 + '   ' + FloatToStr(Floats[6, i]) + ', '
                 + '   0, '
                 + '   ' + FloatToStr(Floats[7, i]) + ', '
                 + '   ' + FloatToStr(Floats[8, i]) + ', '
                 + '   0, '
                 + '   ' + FloatToStr(Floats[9, i]) + ', '
                 + '   ' + FloatToStr(Floats[10,i]) + ', '
                 + '   0, '
                 + ' ''' + xNowDate + ''', '
                 + ' ''음반.문구.잡화마감매입등록'', '
                 + ' ''' + MainForm.UserCode + ''')';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--BuyDe Insert
        SQLText := 'select goodscode, goods_price, buydiv_flag, buy_rate, buy_cost, '
                 + '  sum(buy_ea) as buy_ea, sum(buy_money) as buy_money, sum(buy_tax) as buy_tax '
                 + 'from '
                 + '( ';
        if cmbbxKind2.ItemIndex = 0 then begin
          SQLText := SQLText
                 + 'select s.goodscode, s.price as goods_price, s.buydiv_flag, s.buy_rate, '
                 + '  (s.price * s.buy_rate * 0.01) as buy_cost, s.ea as buy_ea, '
                 + '  ((s.price * s.buy_rate * 0.01) * ea) as buy_money, 0 as buy_tax '
                 + 'from (select * from salede union select * from tsalede) s, biz z '
                 + 'where s.bizcode = z.bizcode '
                 + '  and s.branchcode = ''' + xBranchCode + ''' '
                 + '  and s.sale_date like ''' + Copy(xNowDate,1,6) + '%'' '
                 + '  and s.bizcode = ''' + xBizCode + ''' '
                 + '  and s.salediv_flag in (''1'',''2'') '
                 + '  and z.biz_kind = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
        end else if cmbbxKind2.ItemIndex = 1 then begin  //--특판
          SQLText := SQLText
                 + 'select de.goodscode, de.price as goods_price, de.buydiv_flag, de.buyrate as buy_rate, '
                 + '  (de.price * de.buyrate * 0.01) as buy_cost, de.deli_ea as buy_ea, '
                 + '  ((de.price * de.buyrate * 0.01) * de.deli_ea) as buy_money, 0 as buy_tax '
                 + 'from deliveryde de, (select * from delivery where state_flag = ''2'') d '
                 + 'where d.branchcode = de.branchcode '
                 + '  and d.deli_no = de.deli_no '
                 + '  and d.branchcode = ''' + xBranchCode + ''' '
                 + '  and d.complete_date like ''' + Copy(xNowDate,1,6) + '%'' '
                 + '  and de.bizcode = ''' + xBizCode + ''' '
                 + 'union all '
                 + 'select de.goodscode, de.price as goods_price, de.buydiv_flag, de.buyrate as buy_rate, '
                 + '  (de.price * de.buyrate * 0.01) as buy_cost, de.deli_ea*(-1) as buy_ea, '
                 + '  ((de.price * de.buyrate * 0.01) * de.deli_ea)*(-1) as buy_money, 0 as buy_tax '
                 + 'from deliveryde de, (select * from delivery where state_flag = ''4'') d '
                 + 'where d.branchcode = de.branchcode '
                 + '  and d.deli_no = de.deli_no '
                 + '  and d.branchcode = ''' + xBranchCode + ''' '
                 + '  and d.complete_date like ''' + Copy(xNowDate,1,6) + '%'' '
                 + '  and de.bizcode = ''' + xBizCode + ''' '
        end;
        SQLText := SQLText
                 + ') '
                 + 'group by goodscode, goods_price, buydiv_flag, buy_rate, buy_cost '
                 + 'order by goodscode ';
        with dm1.OraQuery7 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          First;
          nIndex := 0;
          while not EOF do begin
            Inc(nIndex);

            SQLText := 'insert into buyde (branchcode, buy_no, goods_index, goodscode, goods_price, '
                     + '  buy_rate, buy_cost, buy_ea, buy_money, buydiv_flag, buy_tax) '
                     + ' values('
                     + ' ''' + xBranchCode + ''', '
                     + ' ''' + xBuyNo + ''', '
                     + '   ' + IntToStr(nIndex) + ', '
                     + ' ''' + FieldByName('goodscode').AsString + ''', '
                     + '   ' + FieldByName('goods_price').AsString + ', '
                     + '   ' + FieldByName('buy_rate').AsString + ', '
                     + '   ' + FieldByName('buy_cost').AsString + ', '
                     + '   ' + FieldByName('buy_ea').AsString + ', '
                     + '   ' + FieldByName('buy_money').AsString + ', '
                     + ' ''' + FieldByName('buydiv_flag').AsString + ''', '
                     + '   ' + FieldByName('buy_tax').AsString + ')';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;

            Next;
          end;
        end;
      end;
    end;

    //--Closing
    SQLText := 'insert into closing (yearmonth, branchcode, m_kind, m_flag, remark1) '
             + ' values('
             + ' ''' + cmbbxYear.Text+cmbbxMonth.Text + ''', '
             + ' ''' + xBranchCode + ''', '
             + ' ''' + IntToStr(cmbbxKind2.ItemIndex) + ''', '
             + ' ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''', '
             + ' ''OK'')';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    dm1.OraSession1.Commit;
    Application.MessageBox('매입이 정상적으로 저장되었습니다.', '확인', MB_OK);
    //--GridClear(grdDetail);
    grdDetail.Row := 1;
  except
    dm1.OraSession1.Rollback;
    //--ShowMessage(SQLText);
    Application.MessageBox('매입 등록이 실패하였습니다.', '확인', MB_OK);
  end;
  TopPanel.Enabled := True;
  Screen.Cursor := crDefault;
end;

procedure TBM662.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM662.FormCreate(Sender: TObject);
var
  i, nIndex: Integer;
begin
  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  cmbbxKind.ItemIndex := 0;
  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind.Items.AddObject(FieldByName('kindname').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind.ItemIndex := 2;
  end;
  cmbbxKind2.ItemIndex := 0;
end;

procedure TBM662.FormShow(Sender: TObject);
var
  i, nIndex : integer;
begin
  nIndex := 0;
  for i := 0 to cmbbxYear.Items.Count-1 do begin
    if cmbbxYear.Items.Strings[i] = Copy(FormatDateTime('yyyymmdd', Now()),1,4) then nIndex := i;
  end;
  cmbbxYear.ItemIndex := nIndex;
  cmbbxYear.SetFocus;
end;

procedure TBM662.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2, 3, 4]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5..10]) then HAlign := taRightJustify;
end;

end.
