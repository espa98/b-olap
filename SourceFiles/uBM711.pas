unit uBM711;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass;

type
  TBM711 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    lblBranchName: TLabel;
    Label2: TLabel;
    btnFind: TLMDButton;
    edtPayDate: TEdit;
    Label6: TLabel;
    Label8: TLabel;
    StatusBar1: TStatusBar;
    Label10: TLabel;
    cmbbxBranch: TComboBox;
    grdDetail2: TAdvStringGrid;
    grdDetail1: TAdvStringGrid;
    Label4: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    lblMessageBizName: TLabel;
    AppendPanel: TLMDSimplePanel;
    Shape11: TShape;
    Shape10: TShape;
    Label15: TLabel;
    Label16: TLabel;
    Shape1: TShape;
    Shape2: TShape;
    Shape3: TShape;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    edtCoDraftMoney: TEdit;
    edtCoCashMoney: TEdit;
    edtCaCashMoney: TEdit;
    edtCaDraftMoney: TEdit;
    edtSumMoney: TEdit;
    edtStateFlag: TEdit;
    btnPaySave: TLMDButton;
    btnPaySaveCancel: TLMDButton;
    Label5: TLabel;
    Label17: TLabel;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtCoCashMoneyExit(Sender: TObject);
    procedure edtPayDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnFindClick(Sender: TObject);
    procedure edtPayDateExit(Sender: TObject);
    procedure btnPaySaveClick(Sender: TObject);
    procedure btnPaySaveCancelClick(Sender: TObject);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtCoDraftMoneyExit(Sender: TObject);
    procedure edtCaCashMoneyExit(Sender: TObject);
    procedure edtCaDraftMoneyExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM711: TBM711;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM711.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..10] then Format.Format := '#,##0';
end;

procedure TBM711.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1] then ExportCellAsString := True;
  if GridCol in [2..10] then ExportCellAsString := False;
end;

procedure TBM711.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM711.btnPaySaveClick(Sender: TObject);
begin
  if edtStateFlag.Text = '3' then begin
    Application.MessageBox('지불 결재가 되어서 수정할 수 없습니다.', '확인', MB_OK);
    grdMain.SetFocus;
    Exit;
  end;

  if btnPaySave.Tag = 0 then begin
    btnPaySave.Tag := 1;
    btnPaySave.Caption := '등록완료(F8)';
    btnPaySaveCancel.Enabled := True;
    MainPanel.Enabled := False;
    AppendPanel.Enabled := True;
    edtCoCashMoney.SetFocus;
  end else begin
    dm1.OraSession1.StartTransaction;
    try
      if edtStateFlag.Text = '0' then begin
        SQLText := 'insert into payplan (branchcode, pay_month, bizcode, '
                 + '  co_ca_planmoney, co_dr_planmoney, ca_ca_planmoney, ca_dr_planmoney, '
                 + '  co_ca_fixedmoney, co_dr_fixedmoney, ca_ca_fixedmoney, ca_dr_fixedmoney, '
                 + '  co_ca_decisionmoney, co_dr_decisionmoney, co_on_decisionmoney, '
                 + '  ca_ca_decisionmoney, ca_dr_decisionmoney, ca_on_decisionmoney, '
                 + '  plan_memo, decision_date, draft_finish_date, draft_no, state_flag) '
                 + 'values ('
                 + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                 + ' ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''', '
                 + ' ''' + grdMain.Cells[19, grdMain.Row] + ''', '
                 + ' '   + Remove_Comma(edtCoCashMoney.Text) + ', '
                 + ' '   + Remove_Comma(edtCoDraftMoney.Text) + ', '
                 + ' '   + Remove_Comma(edtCaCashMoney.Text) + ', '
                 + ' '   + Remove_Comma(edtCaDraftMoney.Text) + ', '
                 + ' 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '
                 + ' '''', '
                 + ' '''', '
                 + ' '''', '
                 + ' '''', '
                 + ' ''1'') ';
      end else begin
        SQLText := 'update payplan set '
                 + '  co_ca_planmoney = ' + Remove_Comma(edtCoCashMoney.Text) + ', '
                 + '  co_dr_planmoney = ' + Remove_Comma(edtCoDraftMoney.Text) + ', '
                 + '  ca_ca_planmoney = ' + Remove_Comma(edtCaCashMoney.Text) + ', '
                 + '  ca_dr_planmoney = ' + Remove_Comma(edtCaDraftMoney.Text) + ' '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
                 + '  and bizcode = ''' + grdMain.Cells[19, grdMain.Row] + ''' ';
      end;
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('지불예정금액을 등록 하였습니다.', '확인', MB_OK);
      btnPaySaveCancel.OnClick(Self);
    except
      dm1.oraSession1.Rollback;
      Application.MessageBox('지불예정금액 등록에 실패했습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM711.btnPaySaveCancelClick(Sender: TObject);
var
  Allow : Boolean;
begin
  btnPaySave.Tag := 0;
  btnPaySave.Caption := '등록(F8)';
  MainPanel.Enabled := True;
  AppendPanel.Enabled := False;
  btnPaySaveCancel.Enabled := False;
  grdMain.OnRowChanging(Sender, 0, grdMain.Row, Allow);
  grdMain.SetFocus;
end;

procedure TBM711.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM711.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;

  GridClear(grdMain);

  SQLText := 'select z.bizcode, z.name as bizname, ms.prev_left_money, ms.buy_money, ms.return_money, '
           + '  ms.pay_money, ms.left_money, ms.stock_money, ms.space_money, ms.buy_money3, ms.sale_money, '
           + '  ms.stockfix_money, ms.ininput_money, ms.inoutput_money, ms.gift_money, ms.settle_money, '
           + '  ms.account_money, pp.summoney, z.biz_no '
           + 'from (select bizcode, '
           + '       sum(prev_left_money) as prev_left_money, '
           + '       sum(buy_co_money+buy_se_money+buy_ca_money) as buy_money, '
           + '       sum(return_co_money+return_se_money+return_ca_money) as return_money, '
           + '       sum(pay_co_money+pay_ca_money) as pay_money, '
           + '       sum(left_money) as left_money, '
           + '       sum(stock_co_money+stock_se_money+stock_ca_money) as stock_money, '
           + '       sum(left_money-(stock_co_money+stock_se_money+stock_ca_money)) as space_money, '
           + '       sum(buy_ca_money) as buy_money3, '
           + '       sum(sale_co_money+sale_se_money+sale_ca_money) as sale_money, '
           + '       sum(stockfix_co_money+stockfix_se_money+stockfix_ca_money) as stockfix_money, '
           + '       sum(ininput_co_money+ininput_se_money+ininput_ca_money) as ininput_money, '
           + '       sum(inoutput_co_money+inoutput_se_money+inoutput_ca_money) as inoutput_money, '
           + '       sum(gift_co_money+gift_se_money+gift_ca_money) as gift_money, '
           + '       sum(settle_money) as settle_money, '
           + '       sum(account_money) as account_money '
           + '      from month_summary '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and summary_date = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '      group by bizcode) ms, '
           + '     (select bizcode, sum(co_ca_planmoney+co_dr_planmoney+ca_ca_planmoney+ca_dr_planmoney) as summoney '
           + '      from payplan '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '      group by bizcode) pp, biz z '
           + 'where z.bizcode = ms.bizcode(+) '
           + '  and z.bizcode = pp.bizcode(+) '
           + '  and z.biz_div in (''1'',''3'') '
           + '  and z.name <> '' '' '
           + '  and not (ms.left_money = 0 and ms.buy_money = 0 and ms.return_money = 0 and ms.pay_money = 0 and ms.left_money = 0 and ms.stock_money = 0) '
           + '  and z.bizcode <> ''00000'' '
           + 'order by bizname ';
  with dm1.OraQuery4, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 3;
    end else begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0,  i] := IntToStr(i);
        Cells[1,  i] := FieldByName('bizname').AsString;
        Floats[2, i] := FieldByName('prev_left_money').AsCurrency;
        Floats[3, i] := FieldByName('buy_money').AsCurrency;
        Floats[4, i] := FieldByName('return_money').AsCurrency;
        Floats[5, i] := FieldByName('pay_money').AsCurrency;
        Floats[6, i] := FieldByName('left_money').AsCurrency;
        Floats[7, i] := FieldByName('stock_money').AsCurrency;
        Floats[8, i] := FieldByName('space_money').AsCurrency;
        Floats[9, i] := FieldByName('buy_money3').AsCurrency;
        Floats[10,i] := FieldByName('sale_money').AsCurrency;

        Cells[11, i] := FieldByName('biz_no').AsString;
        Floats[12,i] := FieldByName('summoney').AsCurrency;
        Floats[13,i] := FieldByName('stockfix_money').AsCurrency;
        Floats[14,i] := FieldByName('ininput_money').AsCurrency;
        Floats[15,i] := FieldByName('inoutput_money').AsCurrency;
        Floats[16,i] := FieldByName('gift_money').AsCurrency;
        Floats[17,i] := FieldByName('settle_money').AsCurrency;
        Floats[18,i] := FieldByName('account_money').AsCurrency;
        Cells[19, i] := FieldByName('bizcode').AsString;
        Next;
      end;
      EndUpdate;

      Cells[0,  RowCount-1] := '';
      Cells[1,  RowCount-1] := '총 건수 : ' + FloatToStr(RecordCount);
      Floats[2, RowCount-1] := ColumnSum(2, 1,RowCount-2);
      Floats[3, RowCount-1] := ColumnSum(3, 1,RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 1,RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 1,RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 1,RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 1,RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 1,RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 1,RowCount-2);
      Floats[10,RowCount-1] := ColumnSum(10,1,RowCount-2);
      FloatingFooter.Invalidate;
    end;
    Application.ProcessMessages;

    Row := 1;
    OnRowChanging(Sender, 0, 1, Allow);
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM711.edtPayDateExit(Sender: TObject);
begin
  if Length(Trim(StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]))) = 0 then Exit;

  edtPayDate.Text := StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]);
  if Length(Trim(edtPayDate.Text)) = 6 then begin
    edtPayDate.Text := Copy(edtPayDate.Text,1,4) + '-' + Copy(edtPayDate.Text,5,2);
  end else begin
    edtPayDate.Text := '';
  end;
end;

procedure TBM711.edtPayDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM711.edtCaCashMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtCaCashMoney.Text)) = 0 then edtCaCashMoney.Text := '0';
  edtCaCashMoney.Text := Add_Comma(Remove_Comma(edtCaCashMoney.Text));

  edtSumMoney.Text := Add_Comma(FloatToStr(StrToInt(Remove_Comma(edtCoCashMoney.Text))
                                         + StrToInt(Remove_Comma(edtCoDraftMoney.Text))
                                         + StrToInt(Remove_Comma(edtCaCashMoney.Text))
                                         + StrToInt(Remove_Comma(edtCaDraftMoney.Text))
                                         ));
end;

procedure TBM711.edtCaDraftMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtCaCashMoney.Text)) = 0 then edtCaCashMoney.Text := '0';
  edtCaCashMoney.Text := Add_Comma(Remove_Comma(edtCaCashMoney.Text));

  edtSumMoney.Text := Add_Comma(FloatToStr(StrToInt(Remove_Comma(edtCoCashMoney.Text))
                                         + StrToInt(Remove_Comma(edtCoDraftMoney.Text))
                                         + StrToInt(Remove_Comma(edtCaCashMoney.Text))
                                         + StrToInt(Remove_Comma(edtCaDraftMoney.Text))
                                         ));
end;

procedure TBM711.edtCoCashMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtCoCashMoney.Text)) = 0 then edtCoCashMoney.Text := '0';
  edtCoCashMoney.Text := Add_Comma(Remove_Comma(edtCoCashMoney.Text));

  edtSumMoney.Text := Add_Comma(FloatToStr(StrToInt(Remove_Comma(edtCoCashMoney.Text))
                                         + StrToInt(Remove_Comma(edtCoDraftMoney.Text))
                                         + StrToInt(Remove_Comma(edtCaCashMoney.Text))
                                         + StrToInt(Remove_Comma(edtCaDraftMoney.Text))
                                         ));
end;

procedure TBM711.edtCoDraftMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtCoDraftMoney.Text)) = 0 then edtCoDraftMoney.Text := '0';
  edtCoDraftMoney.Text := Add_Comma(Remove_Comma(edtCoDraftMoney.Text));

  edtSumMoney.Text := Add_Comma(FloatToStr(StrToInt(Remove_Comma(edtCoCashMoney.Text))
                                         + StrToInt(Remove_Comma(edtCoDraftMoney.Text))
                                         + StrToInt(Remove_Comma(edtCaCashMoney.Text))
                                         + StrToInt(Remove_Comma(edtCaDraftMoney.Text))
                                         ));
end;

procedure TBM711.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM711.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(11, 20);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  AppendPanel.Enabled := False;
end;

procedure TBM711.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFind.OnClick(Self);
    VK_F7 : btnPaySaveCancel.OnClick(Self);
    VK_F8 : btnPaySave.OnClick(Self);
  end;
end;

procedure TBM711.FormShow(Sender: TObject);
begin
  edtPayDate.Text := FormatDateTime('yyyy-mm', IncMonth(Now(),-1));
  //--AppendPanel.Enabled := False;
  btnPaySaveCancel.Enabled := False;
  edtPayDate.SetFocus;
end;

procedure TBM711.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  HAlign := taCenter;
end;

procedure TBM711.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..10]) then HAlign := taRightJustify;
end;

procedure TBM711.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  lblMessageBizName.Caption := '매입처명 : ' + grdMain.Cells[1, NewRow];

  GridClear(grdDetail1);
  GridClear(grdDetail2);

  with grdDetail1 do begin
    SQLText := 'select buy_rate, limit_money, guaranty_money, direct_flag, purchase_flag, memo '
             + 'from bizde '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and bizcode = ''' + grdMain.Cells[19, NewRow] + ''' ';
    with dm1.OraQuery7 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        BeginUpdate;
        Floats[0,1] := FieldByName('buy_rate').AsCurrency;
        Floats[1,1] := FieldByName('limit_money').AsCurrency;
        Floats[2,1] := FieldByName('guaranty_money').AsCurrency;
        Cells[3, 1] := '';
        if FieldByName('direct_flag').AsString = '1' then Cells[3, 1] := '직거래';
        Cells[4, 1] := '위탁';
        if FieldByName('purchase_flag').AsString = '1' then Cells[4, 1] := '현매';
        Cells[5, 1] := StringReplace(FieldByName('memo').AsString,#10#10,#13,[rfReplaceAll]);
        EndUpdate;
      end;
    end;
  end;
  Application.ProcessMessages;

  with grdDetail2 do begin
    //BizCode := Cells[19, NewRow];
    Floats[0, 1] := grdMain.Floats[18, NewRow];
    Floats[1, 1] := grdMain.Floats[17, NewRow];
    Floats[2, 1] := grdMain.Floats[13, NewRow];
    Floats[3, 1] := grdMain.Floats[14, NewRow];
    Floats[4, 1] := grdMain.Floats[15, NewRow];
    Floats[5, 1] := grdMain.Floats[16, NewRow];

    SQLText := 'select sum((s.commit_ea+s.sellout_ea+s.cashbuy_ea+s.return_ea+s.deli_ea)*g.price*s.buy_rate*0.01) stock_money '
             + 'from stock s, goods g, '
             + '    (select pubcode from main_biz '
             + '     where bizcode = ''' + grdMain.Cells[19, NewRow] + ''' '
             + '       and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '    ) m '
             + 'where s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and s.goodscode = g.goodscode '
             + '  and g.pubcode = m.pubcode ';
    with dm1.OraQuery9 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
      Floats[6, 1] := FieldByName('stock_money').AsCurrency;
      end;
    end;
  end;

  SQLText := 'select co_ca_planmoney, co_dr_planmoney, ca_ca_planmoney, ca_dr_planmoney, state_flag '
           + 'from payplan '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '  and bizcode = ''' + grdMain.Cells[19, NewRow] + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      edtCoCashMoney.Text := '0';
      edtCoDraftMoney.Text := '0';
      edtCaCashMoney.Text := '0';
      edtCaDraftMoney.Text := '0';
      edtSumMoney.Text := '0';
      edtStateFlag.Text := '0';
    end else begin
      edtCoCashMoney.Text := Add_Comma(FloatToStr(FieldByName('co_ca_planmoney').AsCurrency));
      edtCoDraftMoney.Text := Add_Comma(FloatToStr(FieldByName('co_dr_planmoney').AsCurrency));
      edtCaCashMoney.Text := Add_Comma(FloatToStr(FieldByName('ca_ca_planmoney').AsCurrency));
      edtCaDraftMoney.Text := Add_Comma(FloatToStr(FieldByName('ca_dr_planmoney').AsCurrency));
      edtSumMoney.Text := Add_Comma(FloatToStr(FieldByName('co_ca_planmoney').AsCurrency
                                             + FieldByName('co_dr_planmoney').AsCurrency
                                             + FieldByName('ca_ca_planmoney').AsCurrency
                                             + FieldByName('ca_dr_planmoney').AsCurrency));
      edtStateFlag.Text := FieldByName('state_flag').AsString;
    end;
  end;
end;

end.
