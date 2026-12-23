unit uBM774_5;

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
  TBM774_5 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    grdMain: TAdvStringGrid;
    lblBranchName: TLabel;
    btnFind: TLMDButton;
    Label6: TLabel;
    StatusBar1: TStatusBar;
    Label11: TLabel;
    Label52: TLabel;
    dtpFromDate: TDateTimePicker;
    Label17: TLabel;
    dtpToDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    Label3: TLabel;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report706: TfrxReport;
    StringDS706: TfrxUserDataSet;
    cmbbxKind: TComboBox;
    cmbbxKind3: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnFindClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Report706GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure cmbbxBranchChange(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    xOwnerName : string;
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    TotalArray : array of array of Currency;
    smoney1, smoney2, smoney3, smoney4 : Currency;
    tmoney1, tmoney2, tmoney3, tmoney4 : Currency;
    aPage : integer;
    procedure GridPrint(xKind : integer);
  public
    { Public declarations }
    PublicBranchCode : string;
    PublicBranchCodeIndex, PublicKindIndex, PublicBranchBranchIndex : integer;
  end;

var
  BM774_5: TBM774_5;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM774_5.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [6..11] then Format.Format := '#,##0';
end;

procedure TBM774_5.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..5] then ExportCellAsString := True;
  if GridCol in [6..11] then ExportCellAsString := False;
end;

procedure TBM774_5.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM774_5.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM774_5.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);
  Screen.Cursor := crSQLWait;

  GridClear(grdMain);

  SQLText := 'select a.branchcode, a.bizcode, z.name as bizname, '
           + '  a.compare_date, a.account_date, a.dd_name, a.biz_name, '
           + '  a.dd_account_money, a.biz_account_money, a.dd_settle_money, a.biz_settle_money, '
           + '  a.memo '
           + 'from account_compare a, biz z '
           + 'where a.bizcode = z.bizcode ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '  and a.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '  and a.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '  and a.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '  and z.biz_kind = ''' + IntToStr(cmbbxKind.ItemIndex) + ''' ';
  end;
  SQLText := SQLText
           + '  and a.account_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  SQLText := SQLText
           + 'order by account_date, compare_date, bizname';
  with dm1.OraQuery2, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 4;
      Application.MessageBox('조회된 내용이 없습니다.', '확인', MB_OK);
      Exit;
    end;
    RowCount := RecordCount+3;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i+1] := inttostr(i);
      Cells[1, i+1] := FieldByName('bizname').AsString;
      Cells[2, i+1] := Copy(FieldByName('compare_date').AsString,1,4) + '-' +
                       Copy(FieldByName('compare_date').asString,5,2) + '-' +
                       Copy(FieldByName('compare_date').asString,7,2);
      Cells[3, i+1] := Copy(FieldByName('account_date').asString,1,4) + '-' +
                       Copy(FieldByName('account_date').asString,5,2) + '-' +
                       Copy(FieldByName('account_date').asString,7,2);
      Cells[4, i+1] := FieldByName('dd_name').AsString;
      Cells[5, i+1] := FieldByName('biz_name').AsString;
      Floats[6,i+1] := FieldByName('dd_account_money').AsCurrency;
      Floats[7,i+1] := FieldByName('biz_account_money').AsCurrency;
      Floats[8,i+1] := FieldByName('dd_settle_money').AsCurrency;
      Floats[9,i+1] := FieldByName('biz_settle_money').AsCurrency;
      Cells[10,i+1] := FieldByName('memo').AsString;
      Cells[11,i+1] := FieldByName('bizcode').AsString;
      Cells[12,i+1] := FieldByName('branchcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1, RowCount-1] := '합  계';
    Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
    Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 2;
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM774_5.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM774_5.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM774_5.cmbbxBranchChange(Sender: TObject);
begin
  xOwnerName := cmbbxBranch.Text;
  with grdMain do begin
    Cells[4,1] := xOwnerName;
    Cells[6,1] := xOwnerName;
    Cells[8,1] := xOwnerName;
  end;
end;

procedure TBM774_5.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM774_5.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM774_5.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(11, 13);

  with grdMain do begin
    for i := 0 to 3 do MergeCells(i,0,1,2);
    MergeCells(4,0,2,1);
    Cells[4,1] := xOwnerName;
    Cells[5,1] := '매입처';
    MergeCells(6,0,2,1);
    Cells[6,1] := xOwnerName;
    Cells[7,1] := '매입처';
    MergeCells(8,0,2,1);
    Cells[8,1] := xOwnerName;
    Cells[9,1] := '매입처';
    MergeCells(10,0,1,2);
  end;
end;

procedure TBM774_5.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM774_5.FormShow(Sender: TObject);
var
  i : integer;
begin
  cmbbxBranch.ItemIndex := 0;
  if MainForm.UserLevel3 = 'N' then begin
    SQLText := 'select * from branch order by branchcode ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxBranch.Clear;
      cmbbxBranch.Items.AddObject('전지점', TObject(200));
      for i := 1 to RecordCount do begin
        cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
        Next;
      end;
      cmbbxBranch.ItemIndex := PublicBranchCodeIndex;
    end;
  end else begin
    SQLText := 'select * from branch where branchcode = ''' + PublicBranchCode + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxBranch.Clear;
      cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      cmbbxBranch.ItemIndex := PublicBranchCodeIndex;
    end;
  end;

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
    cmbbxKind.ItemIndex := PublicKindIndex;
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
    cmbbxKind3.ItemIndex := PublicBranchBranchIndex;
  end;
  if (MainForm.UserLevel3 <> 'N') then begin
    cmbbxKind3.Visible := False;
    cmbbxKind3.Enabled := False;
  end else begin
    cmbbxKind3.Visible := True;
    cmbbxKind3.Enabled := True;
  end;

  btnFind.OnClick(Self);
end;

procedure TBM774_5.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2, 3]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [6..9]) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM774_5.GridPrint(xKind: integer);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  smoney1 := 0;
  smoney2 := 0;
  smoney3 := 0;
  smoney4 := 0;

  tmoney1 := 0;
  tmoney2 := 0;
  tmoney3 := 0;
  tmoney4 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 11, iRow);
    SetLength(SummaryArray, 4, iSumRow);
    SetLength(TotalArray, 4, iSumRow);
    aSummary := 0;
    for i := 1 to iRow do begin
      xSummaryCheck := 'N';
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i+1];
      StringArray[1, aIndex] := Cells[1, i+1];
      StringArray[2, aIndex] := Cells[2, i+1];
      StringArray[3, aIndex] := Cells[3, i+1];
      StringArray[4, aIndex] := Cells[4, i+1];
      StringArray[5, aIndex] := Cells[5, i+1];
      StringArray[6, aIndex] := Cells[6, i+1];
      StringArray[7, aIndex] := Cells[7, i+1];
      StringArray[8, aIndex] := Cells[8, i+1];
      StringArray[9, aIndex] := Cells[9, i+1];
      StringArray[10,aIndex] := Cells[10,i+1];

      if Cells[1, i+1] <> '' then smoney1 := smoney1 + Floats[6, i+1];
      if Cells[2, i+1] <> '' then smoney2 := smoney2 + Floats[7, i+1];
      if Cells[3, i+1] <> '' then smoney3 := smoney3 + Floats[8, i+1];
      if Cells[4, i+1] <> '' then smoney4 := smoney4 + Floats[9, i+1];

      if Cells[1, i+1] <> '' then tmoney1 := tmoney1 + Floats[6, i+1];
      if Cells[2, i+1] <> '' then tmoney2 := tmoney2 + Floats[7, i+1];
      if Cells[3, i+1] <> '' then tmoney3 := tmoney3 + Floats[8, i+1];
      if Cells[4, i+1] <> '' then tmoney4 := tmoney4 + Floats[9, i+1];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        SummaryArray[1, aSummary] := smoney2;
        SummaryArray[2, aSummary] := smoney3;
        SummaryArray[3, aSummary] := smoney4;

        TotalArray[0, aSummary] := tmoney1;
        TotalArray[1, aSummary] := tmoney2;
        TotalArray[2, aSummary] := tmoney3;
        TotalArray[3, aSummary] := tmoney4;
        Inc(aSummary);
        smoney1 := 0;
        smoney2 := 0;
        smoney3 := 0;
        smoney4 := 0;
        xSummaryCheck := 'Y';
      end;
    end;

    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := smoney1;
      SummaryArray[1, aSummary] := smoney2;
      SummaryArray[2, aSummary] := smoney3;
      SummaryArray[3, aSummary] := smoney4;

      TotalArray[0, aSummary] := tmoney1;
      TotalArray[1, aSummary] := tmoney2;
      TotalArray[2, aSummary] := tmoney3;
      TotalArray[3, aSummary] := tmoney4;
    end;

    StringDS706.RangeEnd := reCount;
    StringDS706.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report706.ShowReport;
    end else if xKind = 2 then begin
      Report706.PrepareReport();
      Report706.Print;
    end;
    StringArray := Nil;
    SummaryArray := Nil;
    TotalArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM774_5.Report706GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then Value := '매입처명 : ';
  if CompareText(VarName, 'kind2') = 0 then Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branchname') = 0 then Value := cmbbxBranch.Text;
  if CompareText(VarName, 'printdate') = 0 then Value := '출력일자 : ' + HFormatDate(Now());
  if CompareText(VarName, 'name1') = 0 then Value := xOwnerName;
  if CompareText(VarName, 'name2') = 0 then Value := xOwnerName;
  if CompareText(VarName, 'name3') = 0 then Value := xOwnerName;

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS706.RecNo];
  if CompareText(VarName, 'name') = 0 then Value := StringArray[1][StringDS706.RecNo];
  if CompareText(VarName, 'date1') = 0 then Value := StringArray[2][StringDS706.RecNo];
  if CompareText(VarName, 'date2') = 0 then Value := StringArray[3][StringDS706.RecNo];
  if CompareText(VarName, 'emp1') = 0 then Value := StringArray[4][StringDS706.RecNo];
  if CompareText(VarName, 'emp2') = 0 then Value := StringArray[5][StringDS706.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[6][StringDS706.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[7][StringDS706.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[8][StringDS706.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[9][StringDS706.RecNo];
  if CompareText(VarName, 'mark') = 0 then Value := StringArray[10][StringDS706.RecNo];

  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'smoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'smoney3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'smoney4') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));

  if CompareText(VarName, 'tmoney1') = 0 then Value := Add_Comma(CurrToStr(TotalArray[0][aPage]));
  if CompareText(VarName, 'tmoney2') = 0 then Value := Add_Comma(CurrToStr(TotalArray[1][aPage]));
  if CompareText(VarName, 'tmoney3') = 0 then Value := Add_Comma(CurrToStr(TotalArray[2][aPage]));
  if CompareText(VarName, 'tmoney4') = 0 then begin
    Value := Add_Comma(CurrToStr(TotalArray[3][aPage]));
    Inc(aPage);
  end;
end;

end.
