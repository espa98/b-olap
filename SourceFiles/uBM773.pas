unit uBM773;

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
  TBM773 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    grdMain: TAdvStringGrid;
    btnFind: TLMDButton;
    Label4: TLabel;
    Label6: TLabel;
    cmbbxBranch: TComboBox;
    Label52: TLabel;
    dtpFromDate: TDateTimePicker;
    Label7: TLabel;
    dtpToDate: TDateTimePicker;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report973: TfrxReport;
    StringDS973: TfrxUserDataSet;
    cmbbxKind: TComboBox;
    cmbbxKind3: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure Report973GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
    PrevLeftMoney : Extended;
    StringArray : array of array of string;
    procedure PrevLeftDataFetch;
    procedure GridPrint(xKind : integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM773: TBM773;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM161, uBizFind1;

procedure TBM773.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..7] then Format.Format := '#,##0';
end;

procedure TBM773.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..1] then ExportCellAsString := True;
  if GridCol in [2..7] then ExportCellAsString := False;
end;

procedure TBM773.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM773.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '일자별 잔액추이현황');
  grdMain.SetFocus;
end;

procedure TBM773.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
  PrevSearchMonth, PrevFromDate, PrevToDate: string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  if xFromDate < '20180101' then xFromDate := '20180101';
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  PrevSearchMonth := '201801';
  PrevFromDate := '20180101';
  PrevToDate := FormatDateTime('YYYYMMDD',dtpFromDate.Date-1);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  GridClear(grdMain);

  Screen.Cursor := crSQLWait;

  PrevLeftDataFetch();

  try
    SQLText := 'select p.reg_date, '
             + '  sum(decode(gubun,11,s_money,0)) as buy_money, sum(decode(gubun,21,s_money,0)) as return_money, '
             + '  sum(decode(gubun,31,s_money,0)) as pay_money, sum(decode(gubun,41,s_money,0)) as settle_money, '
             + '  sum(decode(gubun,51,s_money,0)) as compare_money '
             + 'from branch b, biz z, '
             + ' (select 11 as gubun, branchcode, reg_date, bizcode, sum(commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
             + '  from buy '
             + '  where reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  group by branchcode, reg_date, bizcode '
             + ' union all '
             + '  select 21 as gubun, branchcode, decision_date as reg_date, bizcode, sum(commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
             + '  from return '
             + '  where decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '    and decision_flag = ''1'' '
             + '  group by branchcode, decision_date, bizcode '
             + ' union all '
             + '  select 31 as gubun, branchcode, pay_date as reg_date, bizcode, '
             + '    sum(co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney+ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as s_money '
             + '  from pay '
             + '  where pay_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  group by branchcode, pay_date, bizcode '
             + ' union all '
             + '  select 41 as gubun, branchcode, settle_date as reg_date, bizcode, sum(money) as s_money '
             + '  from settle '
             + '  where settle_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  group by branchcode, settle_date, bizcode '
             + ' union all '
             + '  select 51 as gubun, branchcode, compare_date as reg_date, bizcode, sum(dd_settle_money) as s_money'
             + '  from account_compare '
             + '  where compare_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  group by branchcode, compare_date, bizcode ) p '
             + 'where p.branchcode = b.branchcode '
             + '  and p.bizcode = z.bizcode ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText := SQLText
             + '  and b.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText := SQLText
             + '  and b.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText := SQLText
             + '  and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '  and z.biz_kind = ''' + IntToStr(cmbbxKind.ItemIndex) + ''' ';
    end;
    SQLText := SQLText
             + 'group by p.reg_date '
             + 'order by p.reg_date ';
    with dm1.OraQuery1, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        Rowcount := RecordCount + 3;
        BeginUpdate;
        Cells[0, 1] := '1';
        Cells[1, 1] := '전월잔액';
        Floats[7, 1] := PrevLeftMoney;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := IntToStr(i+1);
          Cells[1, i+1] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                         + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                         + Copy(FieldByName('reg_date').AsString,7,2);
          Floats[2,i+1] := FieldByName('buy_money').AsCurrency;
          Floats[3,i+1] := FieldByName('return_money').AsCurrency;
          Floats[4,i+1] := FieldByName('pay_money').AsCurrency;
          Floats[5,i+1] := FieldByName('settle_money').AsCurrency;
          Floats[6,i+1] := FieldByName('compare_money').AsCurrency;
          Floats[7,i+1] := Floats[7,i]+Floats[2,i+1]-Floats[3,i+1]-Floats[4,i+1]+Floats[5,i+1]+Floats[6,i+1];

          Cells[20,i+1] := FieldByName('reg_date').AsString;
          Next;
        end;
        EndUpdate;

        Cells[1, RowCount-1] := '     합   계';
        Floats[2,RowCount-1] := ColumnSum(2,1,RowCount-2);
        Floats[3,RowCount-1] := ColumnSum(3,1,RowCount-2);
        Floats[4,RowCount-1] := ColumnSum(4,1,RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5,1,RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6,1,RowCount-2);
        Floats[7,RowCount-1] := Floats[7, RowCount-2];
        FloatingFooter.Invalidate;

        Row := 1;
        SetFocus;
      end else begin
        Rowcount := 3;
        Screen.Cursor := crDefault;
        Application.MessageBox('조회하신 일자의 자료가 존재하지 않습니다.', '확인', MB_OK);
        dtpFromDate.SetFocus;
        Exit;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM773.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM773.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM773.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM773.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM773.FormCreate(Sender: TObject);
var
  nCnt : Extended;
  i, nIndex, k : integer;
begin
  grdMain.HideColumns(8, 25);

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
    cmbbxKind.ItemIndex := 1;
  end;

  SQLText := 'select * from branch_branch order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind3.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind3.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind3.ItemIndex := 0;
  end;
  if (MainForm.UserLevel3 <> 'N') then begin
    cmbbxKind3.Visible := False;
    cmbbxKind3.Enabled := False;
  end else begin
    cmbbxKind3.Visible := True;
    cmbbxKind3.Enabled := True;
  end;
end;

procedure TBM773.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM773.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  dtpFromDate.SetFocus;
end;

procedure TBM773.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..7]) then HAlign := taRightJustify;
end;

procedure TBM773.GridPrint(xKind: integer);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;
  {
  with grdMain do begin
    iRow := (RowCount-Integer(FloatingFooter.Visible)-FixedRows) div 2 ;
    SetLength(StringArray, 18, iRow);
    aIndex := 0;
    for i := 1 to iRow do begin
      StringArray[0, aIndex] := Cells[0, i*2];
      StringArray[1, aIndex] := Cells[1, i*2];

      StringArray[2, aIndex] := Cells[3, i*2];
      StringArray[3, aIndex] := Cells[4, i*2];
      StringArray[4, aIndex] := Cells[5, i*2];
      StringArray[5, aIndex] := Cells[6, i*2];
      StringArray[6, aIndex] := Cells[7, i*2];
      StringArray[7, aIndex] := Cells[8, i*2];
      StringArray[8, aIndex] := Cells[9, i*2];
      StringArray[9, aIndex] := Cells[10,i*2];

      StringArray[10,aIndex] := Cells[3, i*2+1];
      StringArray[11,aIndex] := Cells[4, i*2+1];
      StringArray[12,aIndex] := Cells[5, i*2+1];
      StringArray[13,aIndex] := Cells[6, i*2+1];
      StringArray[14,aIndex] := Cells[7, i*2+1];
      StringArray[15,aIndex] := Cells[8, i*2+1];
      StringArray[16,aIndex] := Cells[9, i*2+1];
      StringArray[17,aIndex] := Cells[10,i*2+1];
      Inc(aIndex);
    end;

    StringDS973.RangeEnd := reCount;
    StringDS973.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report973.ShowReport;
    end else if xKind = 2 then begin
      Report973.PrepareReport();
      Report973.Print;
    end;
    StringArray := Nil;
  end;
  }
  grdMain.SetFocus;
end;

procedure TBM773.PrevLeftDataFetch;
var
  i : Extended;
  xPrevFromDate, xPrevToDate : string;
begin
  xPrevFromDate := '20180101';
  xPrevToDate := FormatDateTime('yyyymmdd', dtpFromDate.Date-1);

  PrevLeftMoney := 0;

  if FormatDateTime('yyyymmdd', dtpFromDate.Date) < '20180101' then Exit;

  try
    SQLText := 'select '
             + '  sum(decode(gubun,0,s_money,0)) as prev_left_money, sum(decode(gubun,1,s_money,0)) as prev_buy_money, '
             + '  sum(decode(gubun,2,s_money,0)) as prev_return_money, sum(decode(gubun,3,s_money,0)) as prev_pay_money, '
             + '  sum(decode(gubun,4,s_money,0)) as prev_settle_money, sum(decode(gubun,5,s_money,0)) as prev_compare_money, '
             + '  sum(decode(gubun,0,s_money,1,s_money,2,-s_money,3,-s_money,4,s_money,5,s_money,0)) as left_money '
             + 'from branch b, biz z, '
             + ' (select 0 as gubun, branchcode, summary_date||''00'' as reg_date, bizcode, sum(prev_left_money) as s_money '
             + '  from month_summary '
             + '  where summary_date = ''' + Copy(xPrevFromDate,1,6) + ''' '
             + '  group by branchcode, summary_date, bizcode '
             + ' union all '
             + '  select 1 as gubun, branchcode, reg_date, bizcode, sum(commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
             + '  from buy '
             + '  where reg_date between ''' + xPrevFromDate + ''' and ''' + xPrevToDate + ''' '
             + '  group by branchcode, reg_date, bizcode '
             + ' union all '
             + '  select 2 as gubun, branchcode, decision_date as reg_date, bizcode, sum(commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
             + '  from return '
             + '  where decision_date between ''' + xPrevFromDate + ''' and ''' + xPrevToDate + ''' '
             + '    and decision_flag = ''1'' '
             + '  group by branchcode, decision_date, bizcode '
             + ' union all '
             + '  select 3 as gubun, branchcode, pay_date as reg_date, bizcode, '
             + '    sum(co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney+ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as s_money '
             + '  from pay '
             + '  where pay_date between ''' + xPrevFromDate + ''' and ''' + xPrevToDate + ''' '
             + '  group by branchcode, pay_date, bizcode '
             + ' union all '
             + '  select 4 as gubun, branchcode, settle_date as reg_date, bizcode, sum(money) as s_money '
             + '  from settle '
             + '  where settle_date between ''' + xPrevFromDate + ''' and ''' + xPrevToDate + ''' '
             + '  group by branchcode, settle_date, bizcode '
             + ' union all '
             + '  select 5 as gubun, branchcode, compare_date as reg_date, bizcode, sum(dd_settle_money) as s_money '
             + '  from account_compare '
             + '  where compare_date between ''' + xPrevFromDate + ''' and ''' + xPrevToDate + ''' '
             + '  group by branchcode, compare_date, bizcode ) p '
             + 'where p.branchcode = b.branchcode '
             + '  and p.bizcode = z.bizcode ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText := SQLText
             + '  and b.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText := SQLText
             + '  and b.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText := SQLText
             + '  and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '  and z.biz_kind = ''' + IntToStr(cmbbxKind.ItemIndex) + ''' ';
    end;
    Screen.Cursor := crSQLWait;
    with dm1.OraQuery1, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        PrevLeftMoney := FieldByName('left_money').AsCurrency;
      end;
    end;
  finally
    //--
  end;
end;

procedure TBM773.Report973GetValue(const VarName: string; var Value: Variant);
begin
  {
  if CompareText(VarName, 'title1') = 0 then Value := '일자별 잔액추이현황';
  if CompareText(VarName, 'kind1') = 0 then Value := '';
  if CompareText(VarName, 'kind2') = 0 then Value := '조회일자 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branchname') = 0 then Value := cmbbxBranch.Text;
  if CompareText(VarName, 'printdate') = 0 then Value := HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS973.RecNo];
  if CompareText(VarName, 'date1') = 0 then Value := StringArray[1][StringDS973.RecNo];

  if CompareText(VarName, 'stock1') = 0 then Value := StringArray[2][StringDS973.RecNo];
  if CompareText(VarName, 'stock2') = 0 then Value := StringArray[3][StringDS973.RecNo];
  if CompareText(VarName, 'stock3') = 0 then Value := StringArray[4][StringDS973.RecNo];
  if CompareText(VarName, 'stock4') = 0 then Value := StringArray[5][StringDS973.RecNo];
  if CompareText(VarName, 'stock5') = 0 then Value := StringArray[6][StringDS973.RecNo];
  if CompareText(VarName, 'stock6') = 0 then Value := StringArray[7][StringDS973.RecNo];
  if CompareText(VarName, 'stock7') = 0 then Value := StringArray[8][StringDS973.RecNo];
  if CompareText(VarName, 'stock8') = 0 then Value := StringArray[9][StringDS973.RecNo];

  if CompareText(VarName, 'money1') = 0 then Value := StringArray[10][StringDS973.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[11][StringDS973.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[12][StringDS973.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[13][StringDS973.RecNo];
  if CompareText(VarName, 'money5') = 0 then Value := StringArray[14][StringDS973.RecNo];
  if CompareText(VarName, 'money6') = 0 then Value := StringArray[15][StringDS973.RecNo];
  if CompareText(VarName, 'money7') = 0 then Value := StringArray[16][StringDS973.RecNo];
  if CompareText(VarName, 'money8') = 0 then Value := StringArray[17][StringDS973.RecNo];
  }
end;

procedure TBM773.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
