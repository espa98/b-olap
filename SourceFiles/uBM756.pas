unit uBM756;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, Vcl.Samples.Spin,
  tmsAdvGridExcel, frxClass;

type
  TBM756 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdDetail: TAdvStringGrid;
    cmbbxBranch: TComboBox;
    Label6: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    edtSpinYear: TSpinEdit;
    Label2: TLabel;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report756: TfrxReport;
    StringDS756: TfrxUserDataSet;
    btnExcelDetail: TLMDButton;
    AdvGridExcelIO2: TAdvGridExcelIO;
    cmbbxKind3: TComboBox;
    cmbbxKind: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure Report756GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO2ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelDetailClick(Sender: TObject);
    procedure AdvGridExcelIO2CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    scnt, smoney1, smoney2, smoney3, smoney4, smoney5, smoney6 : Currency;
    aPage : integer;
    procedure GridPrint(xKind : integer);
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM756: TBM756;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM756.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..7] then Format.Format := '#,##0';
end;

procedure TBM756.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..1] then ExportCellAsString := True;
  if GridCol in [2..7] then ExportCellAsString := False;
end;

procedure TBM756.AdvGridExcelIO2CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..7] then Format.Format := '#,##0';
end;

procedure TBM756.AdvGridExcelIO2ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..1] then ExportCellAsString := True;
  if GridCol in [2..7] then ExportCellAsString := False;
end;

procedure TBM756.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM756.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '지불월보');
  grdMain.SetFocus;
end;

procedure TBM756.btnExcelDetailClick(Sender: TObject);
begin
  if grdDetail.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdDetail, AdvGridExcelIO2, lblMessage1.Caption);
  grdDetail.SetFocus;
end;

procedure TBM756.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := edtSpinYear.Text + '0101';
  xToDate := edtSpinYear.Text + '1231';

  if xFromDate > xToDate then begin
    Application.MessageBox('지불일자를 확인하세요.', '확인', MB_OK);
    edtSpinYear.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select substr(p.pay_date,1,6) as pay_date, count(distinct p.bizcode) as bizcnt, '
             + '  sum(p.cash_money) as cash_money, sum(p.draft_money) as draft_money, sum(p.online_money) as online_money, '
             + '  sum(p.settle_money) as settle_money, sum(p.account_money) as account_money '
             + 'from (select pay_date, bizcode, '
             + '         sum(co_ca_decisionmoney + ca_ca_decisionmoney) as cash_money, '
             + '         sum(co_dr_decisionmoney + ca_dr_decisionmoney) as draft_money, '
             + '         sum(co_on_decisionmoney + ca_on_decisionmoney) as online_money, '
             + '         0 as settle_money, 0 as account_money '
             + '       from pay '
             + '       where pay_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText := SQLText
             + '         and branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText := SQLText
             + '         and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText := SQLText
             + '         and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    SQLText := SQLText
             + '       group by pay_date, bizcode '
             + '      union all '
             + '       select settle_date as pay_date, bizcode, '
             + '         0 as cash_money, 0 as draft_money, 0 as online_money, '
             + '         sum(money) settle_money, 0 as account_money '
             + '       from settle '
             + '       where settle_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText := SQLText
             + '         and branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText := SQLText
             + '         and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText := SQLText
             + '         and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    SQLText := SQLText
             + '       group by settle_date, bizcode '
             + '      union all '
             + '       select compare_date as pay_date, bizcode, '
             + '         0 as cash_money, 0 as draft_money, 0 as online_money, '
             + '         0 as settle_money, sum(dd_settle_money) as account_money '
             + '       from account_compare '
             + '       where compare_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '         and dd_settle_money <> 0 ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText := SQLText
             + '         and branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText := SQLText
             + '         and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText := SQLText
             + '         and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    SQLText := SQLText
             + '       group by compare_date, bizcode '
             + '      ) p, biz z '
             + 'where p.bizcode = z.bizcode ';
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '  and z.biz_kind = ''' + IntToStr(cmbbxKind.ItemIndex) + ''' ';
    end;
    SQLText := SQLText
             + 'group by substr(p.pay_date,1,6) '
             + 'order by pay_date ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('지불자료가 없습니다.', '확인', MB_OK);
        edtSpinYear.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Cells[0, i] := Copy(FieldByName('pay_date').AsString,1,4) + '-'
                       + Copy(FieldByName('pay_date').AsString,5,2);
          Floats[1,i] := FieldByName('bizcnt').AsCurrency;
          Floats[2,i] := FieldByName('cash_money').AsCurrency;
          Floats[3,i] := FieldByName('draft_money').AsCurrency;
          Floats[4,i] := FieldByName('online_money').AsCurrency;
          Floats[5,i] := Floats[2, i] + Floats[3, i] + Floats[4, i];
          Floats[6,i] := FieldByName('settle_money').AsCurrency;
          Floats[7,i] := FieldByName('account_money').AsCurrency;

          Cells[10,i] := FieldByName('pay_date').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합 계';
        Floats[2,RowCount-1] := ColumnSum(2, 1, RowCount-2);
        Floats[3,RowCount-1] := ColumnSum(3, 1, RowCount-2);
        Floats[4,RowCount-1] := ColumnSum(4, 1, RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5, 1, RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6, 1, RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdMain.SetFocus;
    grdMain.Row := 1;
    grdMain.OnRowChanging(Sender, 0, 1, Allow);
    grdMain.SetFocus;
    grdMain.Row := 1;
  finally
    Application.ProcessMessages;
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM756.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM756.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM756.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM756.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM756.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(8, 10);
  grdDetail.HideColumns(8, 31);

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

procedure TBM756.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM756.FormShow(Sender: TObject);
begin
  edtSpinYear.Text := FormatDateTime('yyyy', Now());
  edtSpinYear.SetFocus;
end;

procedure TBM756.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 1) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..7]) then HAlign := taRightJustify;
end;

procedure TBM756.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM756.GridPrint(xKind: integer);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  scnt := 0;
  smoney1 := 0;
  smoney2 := 0;
  smoney3 := 0;
  smoney4 := 0;
  smoney5 := 0;
  smoney6 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 39) + 1;
    SetLength(StringArray, 8, iRow);
    SetLength(SummaryArray, 7, iSumRow);
    aSummary := 0;
    for i := 1 to iRow do begin
      xSummaryCheck := 'N';
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[4, i];
      StringArray[5, aIndex] := Cells[5, i];
      StringArray[6, aIndex] := Cells[6, i];
      StringArray[7, aIndex] := Cells[7, i];

      if Cells[1, i] <> '' then scnt := scnt + Floats[1, i];
      if Cells[2, i] <> '' then smoney1 := smoney1 + Floats[2, i];
      if Cells[3, i] <> '' then smoney2 := smoney2 + Floats[3, i];
      if Cells[4, i] <> '' then smoney3 := smoney3 + Floats[4, i];
      if Cells[5, i] <> '' then smoney4 := smoney4 + Floats[5, i];
      if Cells[6, i] <> '' then smoney5 := smoney5 + Floats[6, i];
      if Cells[7, i] <> '' then smoney6 := smoney6 + Floats[7, i];
      if (i mod 39) = 0 then begin
        SummaryArray[0, aSummary] := scnt;
        SummaryArray[1, aSummary] := smoney1;
        SummaryArray[2, aSummary] := smoney2;
        SummaryArray[3, aSummary] := smoney3;
        SummaryArray[4, aSummary] := smoney4;
        SummaryArray[5, aSummary] := smoney5;
        SummaryArray[6, aSummary] := smoney6;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;

    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := scnt;
      SummaryArray[1, aSummary] := smoney1;
      SummaryArray[2, aSummary] := smoney2;
      SummaryArray[3, aSummary] := smoney3;
      SummaryArray[4, aSummary] := smoney4;
      SummaryArray[5, aSummary] := smoney5;
      SummaryArray[6, aSummary] := smoney6;
    end;

    StringDS756.RangeEnd := reCount;
    StringDS756.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report756.ShowReport;
    end else if xKind = 2 then begin
      Report756.PrepareReport();
      Report756.Print;
    end;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM756.Report756GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then Value := '지점명 : ' + cmbbxBranch.Text;   //--MainForm.UserBranchName;
  if CompareText(VarName, 'kind2') = 0 then Value := '조회일자 : ' + edtSpinYear.Text + ' 년';
  if CompareText(VarName, 'branchname') = 0 then Value := '';
  if CompareText(VarName, 'printdate') = 0 then Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'date1') = 0 then Value := StringArray[0][StringDS756.RecNo];
  if CompareText(VarName, 'cnt') = 0 then Value := StringArray[1][StringDS756.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[2][StringDS756.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[3][StringDS756.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[4][StringDS756.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[5][StringDS756.RecNo];
  if CompareText(VarName, 'money5') = 0 then Value := StringArray[6][StringDS756.RecNo];
  if CompareText(VarName, 'money6') = 0 then Value := StringArray[7][StringDS756.RecNo];

  if CompareText(VarName, 'scnt') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'smoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'smoney3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'smoney4') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[4][aPage]));
  if CompareText(VarName, 'smoney5') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[5][aPage]));
  if CompareText(VarName, 'smoney6') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[6][aPage]));
    Inc(aPage);
  end;
end;

procedure TBM756.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  lblMessage1.Caption := '지불일자 : ' + grdMain.Cells[0, iRow];

  GridClear(grdDetail);
  SQLText := 'select p.pay_date, count(distinct p.bizcode) as bizcnt, '
             + '  sum(p.cash_money) as cash_money, sum(p.draft_money) as draft_money, sum(p.online_money) as online_money, '
             + '  sum(p.settle_money) as settle_money, sum(p.account_money) as account_money '
             + 'from (select pay_date, bizcode, '
             + '         sum(co_ca_decisionmoney + ca_ca_decisionmoney) as cash_money, '
             + '         sum(co_dr_decisionmoney + ca_dr_decisionmoney) as draft_money, '
             + '         sum(co_on_decisionmoney + ca_on_decisionmoney) as online_money, '
             + '         0 as settle_money, 0 as account_money '
             + '       from pay '
             + '       where pay_date like ''' + grdMain.Cells[10, iRow] + '%'' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
             + '         and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
             + '         and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
             + '         and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
             + '       group by pay_date, bizcode '
             + '      union all '
             + '       select settle_date as pay_date, bizcode, '
             + '         0 as cash_money, 0 as draft_money, 0 as online_money, '
             + '         sum(money) settle_money, 0 as account_money '
             + '       from settle '
             + '       where settle_date like ''' + grdMain.Cells[10, iRow] + '%'' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
             + '         and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
             + '         and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
             + '         and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
             + '       group by settle_date, bizcode '
             + '      union all '
             + '       select compare_date as pay_date, bizcode, '
             + '         0 as cash_money, 0 as draft_money, 0 as online_money, '
             + '         0 as settle_money, sum(dd_settle_money) as account_money '
             + '       from account_compare '
             + '       where compare_date like ''' + grdMain.Cells[10, iRow] + '%'' '
             + '         and dd_settle_money <> 0 ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
             + '         and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
             + '         and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
             + '         and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
             + '       group by compare_date, bizcode '
             + '      ) p, biz z '
             + 'where p.bizcode = z.bizcode ';
  if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '  and z.biz_kind = ''' + IntToStr(cmbbxKind.ItemIndex) + ''' ';
    end;
    SQLText := SQLText
             + 'group by p.pay_date '
             + 'order by pay_date ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := Copy(FieldByName('pay_date').AsString,1,4) + '-'
                   + Copy(FieldByName('pay_date').AsString,5,2) + '-'
                   + Copy(FieldByName('pay_date').AsString,7,2);
      Floats[1,i] := FieldByName('bizcnt').AsCurrency;
      Floats[2,i] := FieldByName('cash_money').AsCurrency;
      Floats[3,i] := FieldByName('draft_money').AsCurrency;
      Floats[4,i] := FieldByName('online_money').AsCurrency;
      Floats[5,i] := Floats[2, i] + Floats[3, i] + Floats[4, i];
      Floats[6,i] := FieldByName('settle_money').AsCurrency;
      Floats[7,i] := FieldByName('account_money').AsCurrency;
      Next;
    end;
    EndUpdate;

    Cells[0, RowCount-1] := '합  계';
    Floats[2,RowCount-1] := ColumnSum(2, 1, RowCount-2);
    Floats[3,RowCount-1] := ColumnSum(3, 1, RowCount-2);
    Floats[4,RowCount-1] := ColumnSum(4, 1, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 1, RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6, 1, RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 1;
  end;
  Application.ProcessMessages;
end;

end.
