unit uBM256;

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
  TBM256 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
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
    Label44: TLabel;
    dtpFromDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
    grdDetail2: TAdvStringGrid;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    Label2: TLabel;
    dtpToDate: TDateTimePicker;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    Report256: TfrxReport;
    StringDS256: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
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
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report256GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    sum_cnt2, sum_ea1, sum_money1, sum_ea3, sum_money3, sum_ea, sum_money : Currency;
    aPage : integer;
    procedure DetailDataFetch(iRow: Integer);
    procedure DetailDataFetch2(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM256: TBM256;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM256.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..8] then Format.Format := '#,##0';
end;

procedure TBM256.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..8] then ExportCellAsString := False;
end;

procedure TBM256.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM256.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM256.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('매입일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select b.reg_date, '
             + '  count(distinct b.bizcode) as bizcnt, count(b.buy_no) as buycnt, '
             + '  sum(b.commit_tea) as buy_ea1, '
             + '  sum(b.commit_tmoney) as buy_money1, '
             + '  sum(b.sellout_tea) as buy_ea2, '
             + '  sum(b.sellout_tmoney) as buy_money2, '
             + '  sum(b.cashbuy_tea) as buy_ea3, '
             + '  sum(b.cashbuy_tmoney) as buy_money3 '
             + 'from buy b, '
             + '  (select * from biz ';
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '   where biz_kind = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + '  ) z '
             + 'where b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and b.bizcode = z.bizcode '
             + 'group by b.reg_date '
             + 'order by b.reg_date ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('매입자료가 없습니다.', '확인', MB_OK);
        dtpFromDate.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+3;
        for i := 1 to RecordCount do begin
          Cells[0,  i+1] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                          + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                          + Copy(FieldByName('reg_date').AsString,7,2);
          Floats[1, i+1] := FieldByName('bizcnt').AsCurrency;
          Floats[2, i+1] := FieldByName('buycnt').AsCurrency;
          Floats[3, i+1] := FieldByName('buy_ea1').AsCurrency;
          Floats[4, i+1] := FieldByName('buy_money1').AsCurrency;
          Floats[5, i+1] := FieldByName('buy_ea2').AsCurrency;
          Floats[6, i+1] := FieldByName('buy_money2').AsCurrency;
          Floats[7, i+1] := FieldByName('buy_ea3').AsCurrency;
          Floats[8, i+1] := FieldByName('buy_money3').AsCurrency;
          Floats[9, i+1] := Floats[3,i+1] + Floats[5,i+1] + Floats[7,i+1];
          Floats[10,i+1] := Floats[4,i+1] + Floats[6,i+1] + Floats[8,i+1];

          Cells[12,i+1] := FieldByName('reg_date').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1,  RowCount-1] := '합 계';
        Floats[2, RowCount-1] := ColumnSum(2, 2, RowCount-2);
        Floats[3, RowCount-1] := ColumnSum(3, 2, RowCount-2);
        Floats[4, RowCount-1] := ColumnSum(4, 2, RowCount-2);
        Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);
        Floats[6, RowCount-1] := ColumnSum(6, 2, RowCount-2);
        Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
        Floats[8, RowCount-1] := ColumnSum(8, 2, RowCount-2);

        Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
        Floats[10,RowCount-1] := ColumnSum(10,2, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdMain.Row := 2;
    grdMain.OnRowChanging(Sender, 0, 2, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM256.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  sum_cnt2 := 0;
  sum_ea1 := 0;  sum_money1 := 0;
  sum_ea3 := 0;  sum_money3 := 0;
  sum_ea := 0;   sum_money := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 37) + 1;
    SetLength(StringArray, 9, iRow);
    SetLength(SummaryArray, 7, iSumRow);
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

      sum_cnt2 := sum_cnt2 + Floats[2, i+1];
      sum_ea1 := sum_ea1 + Floats[3, i+1];
      sum_ea3 := sum_ea3 + Floats[5, i+1];
      sum_ea := sum_ea + Floats[7, i+1];
      sum_money1 := sum_money1 + Floats[4, i+1];
      sum_money3 := sum_money3 + Floats[6, i+1];
      sum_money := sum_money + Floats[8, i+1];
      if (i mod 37) = 0 then begin
        SummaryArray[0, aSummary] := sum_ea1;
        SummaryArray[1, aSummary] := sum_money1;
        SummaryArray[2, aSummary] := sum_ea3;
        SummaryArray[3, aSummary] := sum_money3;
        SummaryArray[4, aSummary] := sum_ea;
        SummaryArray[5, aSummary] := sum_money;
        SummaryArray[6, aSummary] := sum_cnt2;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sum_ea1;
      SummaryArray[1, aSummary] := sum_money1;
      SummaryArray[2, aSummary] := sum_ea3;
      SummaryArray[3, aSummary] := sum_money3;
      SummaryArray[4, aSummary] := sum_ea;
      SummaryArray[5, aSummary] := sum_money;
      SummaryArray[6, aSummary] := sum_cnt2;
    end;

    StringDS256.RangeEnd := reCount;
    StringDS256.RangeEndCount := iRow;
    Report256.ShowReport;
    //--Report256.PrepareReport();
    //--Report256.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM256.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  sum_cnt2 := 0;
  sum_ea1 := 0;  sum_money1 := 0;
  sum_ea3 := 0;  sum_money3 := 0;
  sum_ea := 0;   sum_money := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 37) + 1;
    SetLength(StringArray, 9, iRow);
    SetLength(SummaryArray, 7, iSumRow);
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

      sum_cnt2 := sum_cnt2 + Floats[2, i+1];
      sum_ea1 := sum_ea1 + Floats[3, i+1];
      sum_ea3 := sum_ea3 + Floats[5, i+1];
      sum_ea := sum_ea + Floats[7, i+1];
      sum_money1 := sum_money1 + Floats[4, i+1];
      sum_money3 := sum_money3 + Floats[6, i+1];
      sum_money := sum_money + Floats[8, i+1];
      if (i mod 37) = 0 then begin
        SummaryArray[0, aSummary] := sum_ea1;
        SummaryArray[1, aSummary] := sum_money1;
        SummaryArray[2, aSummary] := sum_ea3;
        SummaryArray[3, aSummary] := sum_money3;
        SummaryArray[4, aSummary] := sum_ea;
        SummaryArray[5, aSummary] := sum_money;
        SummaryArray[6, aSummary] := sum_cnt2;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sum_ea1;
      SummaryArray[1, aSummary] := sum_money1;
      SummaryArray[2, aSummary] := sum_ea3;
      SummaryArray[3, aSummary] := sum_money3;
      SummaryArray[4, aSummary] := sum_ea;
      SummaryArray[5, aSummary] := sum_money;
      SummaryArray[6, aSummary] := sum_cnt2;
    end;

    StringDS256.RangeEnd := reCount;
    StringDS256.RangeEndCount := iRow;
    //--Report256.ShowReport;
    Report256.PrepareReport();
    Report256.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM256.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM256.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM256.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(11, 15);
  grdDetail.HideColumns(11, 31);

  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if i in [0..2] then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(3, 0, 2, 1);
    Cells[3, 1] := '수량';
    Cells[4, 1] := '금액';
    MergeCells(5, 0, 2, 1);
    Cells[5, 1] := '수량';
    Cells[6, 1] := '금액';
    MergeCells(7, 0, 2, 1);
    Cells[7, 1] := '수량';
    Cells[8, 1] := '금액';
    MergeCells(9, 0, 2, 1);
    Cells[9, 1] := '수량';
    Cells[10,1] := '금액';
  end;
  with grdDetail do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0..2]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(3, 0, 2, 1);
    Cells[3, 1] := '수량';
    Cells[4, 1] := '금액';
    MergeCells(5, 0, 2, 1);
    Cells[5, 1] := '수량';
    Cells[6, 1] := '금액';
    MergeCells(7, 0, 2, 1);
    Cells[7, 1] := '수량';
    Cells[8, 1] := '금액';
    MergeCells(9, 0, 2, 1);
    Cells[9, 1] := '수량';
    Cells[10,1] := '금액';
  end;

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
    cmbbxKind.ItemIndex := 0;
  end;
end;

procedure TBM256.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM256.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM256.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 3, 5]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..9]) then HAlign := taRightJustify;
end;

procedure TBM256.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 2]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..10]) then HAlign := taRightJustify;
end;

procedure TBM256.grdDetailRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdDetail.Cells[1, 2] = '' then Exit;
  DetailDataFetch2(NewRow);
end;

procedure TBM256.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0..2]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..10]) then HAlign := taRightJustify;
end;

procedure TBM256.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 2] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM256.Report256GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'dates') = 0 then Value := StringArray[0][StringDS256.RecNo];
  if CompareText(VarName, 'cnt1') = 0 then Value := StringArray[1][StringDS256.RecNo];
  if CompareText(VarName, 'cnt2') = 0 then Value := StringArray[2][StringDS256.RecNo];
  if CompareText(VarName, 'ea1') = 0 then Value := StringArray[3][StringDS256.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[4][StringDS256.RecNo];
  if CompareText(VarName, 'ea3') = 0 then Value := StringArray[5][StringDS256.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[6][StringDS256.RecNo];
  if CompareText(VarName, 'ea') = 0 then Value := StringArray[7][StringDS256.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[8][StringDS256.RecNo];


  if CompareText(VarName, 'sumea1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'summoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'sumea3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'summoney3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'sumea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[4][aPage]));
  if CompareText(VarName, 'summoney') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[5][aPage]));
  if CompareText(VarName, 'sumcnt2') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[6][aPage]));
    Inc(aPage);
  end;
end;

procedure TBM256.DetailDataFetch(iRow: Integer);
var
  i : integer;
  Allow : Boolean;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  lblMessage1.Caption := '매입일자 : ' + grdMain.Cells[0, iRow];

  GridClear(grdDetail);
  SQLText := 'select b.buy_no, b.bizcode, z.name as bizname, b.chit_date, '
           + '  b.commit_tea, b.commit_tmoney, b.sellout_tea, b.sellout_tmoney, b.cashbuy_tea, b.cashbuy_tmoney '
           + 'from buy b, '
           + '  (select * from biz ';
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '   where biz_kind = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '  ) z '
           + 'where b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and b.reg_date = ''' + grdMain.Cells[12, iRow] + ''' '
           + '  and b.bizcode = z.bizcode '
           + 'order by bizname, b.chit_date ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+3;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0,  i+1] := IntToStr(i);
      Cells[1,  i+1] := FieldByName('bizname').AsString;
      Cells[2,  i+1] := FieldByName('chit_date').AsString;
      Floats[3, i+1] := FieldByName('commit_tea').AsCurrency;
      Floats[4, i+1] := FieldByName('commit_tmoney').AsCurrency;
      Floats[5, i+1] := FieldByName('sellout_tea').AsCurrency;
      Floats[6, i+1] := FieldByName('sellout_tmoney').AsCurrency;
      Floats[7, i+1] := FieldByName('cashbuy_tea').AsCurrency;
      Floats[8, i+1] := FieldByName('cashbuy_tmoney').AsCurrency;
      Floats[9, i+1] := Floats[3, i+1] + Floats[5, i+1] + Floats[7, i+1];
      Floats[10,i+1] := Floats[4, i+1] + Floats[6, i+1] + Floats[8, i+1];

      Cells[11,i+1] := FieldByName('buy_no').AsString;
      Next;
    end;
    EndUpdate;
    Cells[0,  RowCount-1] := '';
    Cells[1,  RowCount-1] := '합  계';
    Cells[2,  RowCount-1] := '';
    Floats[3, RowCount-1] := ColumnSum(3, 2, RowCount-2);
    Floats[4, RowCount-1] := ColumnSum(4, 2, RowCount-2);
    Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[6, RowCount-1] := ColumnSum(6, 2, RowCount-2);
    Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
    Floats[8, RowCount-1] := ColumnSum(8, 2, RowCount-2);
    Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
    Floats[8, RowCount-1] := ColumnSum(8, 2, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10,2, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 2;
    OnRowChanging(grdDetail, 0, 2, Allow);
  end;
end;

procedure TBM256.DetailDataFetch2(iRow: Integer);
var
  i : integer;
begin
  if Length(grdDetail.Cells[1, iRow]) = 0 then Exit;

  lblMessage2.Caption := '전표번호 : ' + Copy(grdDetail.Cells[11, iRow],1,8) + '-'
                       +Copy(grdDetail.Cells[11, iRow],9,4) + '     '
                       + '전표일자 : ' + grdDetail.Cells[2, iRow];

  GridClear(grdDetail2);
  SQLText := 'select b.branchcode, b.buy_no, b.goodscode, b.goods_index, b.goods_price, '
           + '  b.buy_rate, b.buy_cost, b.buy_ea, b.buy_money, b.buydiv_flag, b.buy_tax, '
           + ' g.name as goodsname, p.name as pubname, g.book_or_not '
           + 'from buyde b, goods g, pub p '
           + 'where b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and b.buy_no = ''' + grdDetail.Cells[11, iRow] + ''' '
           + '  and g.pubcode = p.pubcode '
           + '  and b.goodscode = g.goodscode '
           + 'order by b.goods_index ';
  with dm1.OraQuery5, grdDetail2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      case FieldByName('buydiv_flag').Asinteger of
        1 : Cells[3, i] := '위탁';
        2 : Cells[3, i] := '매절';
        3 : Cells[3, i] := '현매';
      end;
      Floats[4, i] := FieldByName('goods_price').AsCurrency;
      Floats[5, i] := FieldByName('buy_rate').AsCurrency;
      Floats[6, i] := FieldByName('buy_cost').AsCurrency;
      Floats[7, i] := FieldByName('buy_ea').AsCurrency;
      Floats[8, i] := FieldByName('buy_money').AsCurrency;
      Floats[9, i] := FieldByName('buy_tax').AsCurrency;
      Next;
    end;
    EndUpdate;
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합     계';
    Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9,RowCount-1] := ColumnSum(9, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 1;
  end;
end;

end.
