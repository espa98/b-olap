unit uBM923;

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
  TBM923 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdDetail: TAdvStringGrid;
    Label6: TLabel;
    lblMessage1: TLabel;
    cmbbxBranch: TComboBox;
    Label52: TLabel;
    dtpFromDate: TDateTimePicker;
    Label8: TLabel;
    dtpToDate: TDateTimePicker;
    cmbbxCheckDiv: TComboBox;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    grdExcel: TAdvStringGrid;
    Report923: TfrxReport;
    StringDS923: TfrxUserDataSet;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxCheckDivChange(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure Report923GetValue(const VarName: string; var Value: Variant);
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
    aPage : integer;
    sstock1, sstock2, sstock3, smoney1, smoney2, smoney3 :Currency;
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    procedure GridPrint(xKind : integer);
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM923: TBM923;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM923.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..9] then Format.Format := '#,##0';
end;

procedure TBM923.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := True;
  if GridCol in [4..9] then ExportCellAsString := False;
end;

procedure TBM923.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM923.btnExcelClick(Sender: TObject);
var
  i, n : integer;
begin
  GridClear(grdExcel);
  grdExcel.BeginUpdate;
  for i := 2 to grdMain.RowCount-2 do begin
    if i > 2 then grdExcel.AddRow;
    grdMain.Row := i;
    grdExcel.Cells[0, grdExcel.RowCount-1] := grdMain.Cells[0, i];
    grdExcel.Cells[1, grdExcel.RowCount-1] := grdMain.Cells[1, i];
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdMain.Cells[2, i];
    grdExcel.Cells[3, grdExcel.RowCount-1] := grdMain.Cells[3, i];
    grdExcel.Cells[4, grdExcel.RowCount-1] := grdMain.Cells[4, i];
    grdExcel.Cells[5, grdExcel.RowCount-1] := grdMain.Cells[5, i];
    grdExcel.Cells[6, grdExcel.RowCount-1] := grdMain.Cells[6, i];
    grdExcel.Cells[7, grdExcel.RowCount-1] := grdMain.Cells[7, i];
    grdExcel.Cells[8, grdExcel.RowCount-1] := grdMain.Cells[8, i];
    grdExcel.Cells[9, grdExcel.RowCount-1] := grdMain.Cells[9, i];
    grdExcel.Cells[15,grdExcel.RowCount-1] := '0';

    grdExcel.AddRow;
    grdExcel.Cells[1, grdExcel.RowCount-1] := 'NO';
    grdExcel.Cells[2, grdExcel.RowCount-1] := '도서명';
    grdExcel.Cells[3, grdExcel.RowCount-1] := '출판사명';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '저자명';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '정가';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '재고수량';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '재고금액';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '실사수량';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '실사금액';
    grdExcel.Cells[10,grdExcel.RowCount-1] := '차감수량';
    grdExcel.Cells[11,grdExcel.RowCount-1] := '차감금액';
    for n := 2 to grdDetail.RowCount-2 do begin
      grdExcel.AddRow;
      grdDetail.Row := n;
      grdExcel.Cells[1, grdExcel.RowCount-1] := grdDetail.Cells[0, n];
      grdExcel.Cells[2, grdExcel.RowCount-1] := grdDetail.Cells[1, n];
      grdExcel.Cells[3, grdExcel.RowCount-1] := grdDetail.Cells[2, n];
      grdExcel.Cells[4, grdExcel.RowCount-1] := grdDetail.Cells[3, n];
      grdExcel.Cells[5, grdExcel.RowCount-1] := grdDetail.Cells[4, n];
      grdExcel.Cells[6, grdExcel.RowCount-1] := grdDetail.Cells[5, n];
      grdExcel.Cells[7, grdExcel.RowCount-1] := grdDetail.Cells[6, n];
      grdExcel.Cells[8, grdExcel.RowCount-1] := grdDetail.Cells[7, n];
      grdExcel.Cells[9, grdExcel.RowCount-1] := grdDetail.Cells[8, n];
      grdExcel.Cells[10,grdExcel.RowCount-1] := grdDetail.Cells[9, n];
      grdExcel.Cells[11,grdExcel.RowCount-1] := grdDetail.Cells[10,n];
      grdExcel.Cells[15,grdExcel.RowCount-1] := '1';
    end;
  end;
  grdExcel.EndUpdate;
  grdExcel.HideColumns(12,15);
  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdExcel.UnHideColumns(12,15);
  grdMain.Row := 2;
  grdMain.SetFocus;
end;

procedure TBM923.btnFindClick(Sender: TObject);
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
  GridClear(grdMain);
  Screen.Cursor := crSQLWait;

  try
    if cmbbxCheckDiv.ItemIndex = 0 then begin
      SQLText := 'select b.name as bizname, '
    end else begin
      SQLText := 'select p.name as pubname, '
    end;
    SQLText := SQLText
             + '  to_date(sd.deci_date,''yyyy-mm-dd'') as deci_date, '
             + '  to_date(sd.reg_date,''yyyy-mm-dd'') as reg_date, '
             + '  sd.deci_date as deci_date1, sd.reg_date as reg_date1, sd.reg_index, '
             + '  sum(sd.stock_ea) as stock_ea, '
             + '  sum(sd.buy_rate * 0.01 * sd.stock_ea * g.price) as stock_money, '
             + '  sum(sd.real_ea) as real_ea, '
             + '  sum(sd.buy_rate * 0.01 * sd.real_ea * g.price) as real_money, '
             + '  sum(sd.differ_ea) as differ_ea, '
             + '  sum(sd.buy_rate*0.01 * sd.differ_ea * g.price) as differ_money, '
             + '  max(sd.check_div) as check_div, sd.PubBiz_code as pubbiz_code ';
    if cmbbxCheckDiv.ItemIndex = 0 then begin
      SQLText := SQLText
             + 'from goods g, stock_decision sd, biz b ';
    end else begin
      SQLText := SQLText
             + 'from goods g, stock_decision sd, pub p ';
    end;
    SQLText := SQLText
             + 'where g.goodscode = sd.goodscode '
             + '  and sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and sd.deci_date between '''+ xFromDate + ''' and ''' + xToDate + ''' '
             + '  and sd.check_div = ''' + IntToStr(cmbbxCheckDiv.ItemIndex+1) + ''' ';
    if cmbbxCheckDiv.ItemIndex = 0 then begin
      SQLText := SQLText
             + '   and sd.pubbiz_code = b.bizcode '
             + 'group by sd.deci_date, sd.reg_date, sd.reg_index, b.name, sd.pubbiz_code '
             + 'order by bizname, deci_date, reg_date, reg_index ';
    end else begin
      SQLText := SQLText
             + '  and sd.pubbiz_code = p.pubcode '
             + 'group by sd.deci_date, sd.reg_date, sd.reg_index, p.name, sd.pubbiz_code '
             + 'order by pubname, deci_date, reg_date, reg_index ';
    end;
    with grdMain, dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('조건에 맞는 상품이 없습니다.', '확인', MB_OK);
        RowCount := 4;
        Exit;
      end;
      RowCount := RecordCount + 3;
      BeginUpdate ;
      for i := 1 to RecordCount do begin
        Cells[0, i+1] := IntToStr(i);
        if cmbbxCheckDiv.ItemIndex = 0 then begin
          Cells[1,i+1] := FieldByName('bizname').asstring;
        end else begin
          Cells[1, i+1] := FieldByName('pubname').asstring;
        end;
        Cells[2, i+1] := FieldByName('deci_date').AsString;
        Cells[3, i+1] := FieldByName('reg_date').AsString;
        Floats[4,i+1] := FieldByName('stock_ea').AsCurrency;
        Floats[5,i+1] := FieldByName('stock_money').AsCurrency;
        Floats[6,i+1] := FieldByName('real_ea').AsCurrency;
        Floats[7,i+1] := FieldByName('real_money').AsCurrency;
        Floats[8,i+1] := FieldByName('differ_ea').AsCurrency;
        Floats[9,i+1] := FieldByName('differ_money').AsCurrency;

        Cells[14,i+1] := FieldByName('deci_date1').asstring;
        Cells[15,i+1] := FieldByName('pubbiz_code').asstring;
        Cells[16,i+1] := FieldByName('reg_index').asstring;
        Cells[17,i+1] := FieldByName('reg_date1').asstring;
        Next;
      end;
      EndUpdate;
      Cells[1, RowCount-1] := '합  계';
      Cells[2, RowCount-1] := '총 ' + CurrToStr(ColumnMax(0,1,RowCount-2)) +' 건';
      Floats[4,RowCount-1] := ColumnSum(4,2,RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5,2,RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6,2,RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7,2,RowCount-2);
      Floats[8,RowCount-1] := ColumnSum(8,2,RowCount-2);
      Floats[9,RowCount-1] := ColumnSum(9,2,RowCount-2);
      FloatingFooter.Invalidate;
    end;
    grdMain.Row := 2;
    grdMain.OnRowChanging(Sender, 0, 2, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM923.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM923.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM923.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM923.cmbbxCheckDivChange(Sender: TObject);
begin
  if cmbbxCheckDiv.ItemIndex = 0 then begin
    grdMain.Cells[1, 0] := '매입처명';
  end else begin
    grdMain.Cells[1, 0] := '출판사명';
  end;
end;

procedure TBM923.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM923.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(10, 20);
  grdDetail.HideColumns(11, 31);

  with grdMain do begin
    for i := 0 to 3 do MergeCells(i,0,1,2);
    MergeCells(4,0,2,1);
    Cells[4,1] := '수량';
    Cells[5,1] := '금액';
    MergeCells(6,0,2,1);
    Cells[6,1] := '수량';
    Cells[7,1] := '금액';
    MergeCells(8,0,2,1);
    Cells[8,1] := '수량';
    Cells[9,1] := '금액';
  end;

  with grdExcel do begin
    for i := 0 to 3 do MergeCells(i,0,1,2);
    MergeCells(4,0,2,1);
    Cells[4,1] := '수량';
    Cells[5,1] := '금액';
    MergeCells(6,0,2,1);
    Cells[6,1] := '수량';
    Cells[7,1] := '금액';
    MergeCells(8,0,2,1);
    Cells[8,1] := '수량';
    Cells[9,1] := '금액';
  end;

  with grdDetail do begin
    for i := 0 to 4 do MergeCells(i,0,1,2);
    MergeCells(5,0,2,1);
    Cells[5,1] := '수량';
    Cells[6,1] := '금액';
    MergeCells(7,0,2,1);
    Cells[7,1] := '수량';
    Cells[8,1] := '금액';
    MergeCells(9,0,2,1);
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
end;

procedure TBM923.FormShow(Sender: TObject);
begin
  cmbbxCheckDiv.ItemIndex := 1;
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  dtpFromDate.SetFocus;
end;

procedure TBM923.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2, 3]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4..10]) then HAlign := taRightJustify;
end;

procedure TBM923.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[15, ARow] = '0' then begin
    if (ARow > 0) and (ACol in [0, 2, 3]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [4..9]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[15, ARow] = '1' then begin
    if (ARow > 0) and (ACol in [1, 3, 4]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [5..11]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;
end;

procedure TBM923.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 2, 3]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..9]) then HAlign := taRightJustify;
end;

procedure TBM923.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM923.GridPrint(xKind: integer);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  sstock1 := 0;
  sstock2 := 0;
  sstock3 := 0;
  smoney1 := 0;
  smoney2 := 0;
  smoney3 := 0;

  with grdDetail do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 24) + 1;
    SetLength(StringArray, 11, iRow);
    SetLength(SummaryArray, 6, iSumRow);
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

      sstock1 := sstock1 + Floats[5, i+1];
      smoney1 := smoney1 + Floats[6, i+1];
      sstock2 := sstock2 + Floats[7, i+1];
      smoney2 := smoney2 + Floats[8, i+1];
      sstock3 := sstock3 + Floats[9, i+1];
      smoney3 := smoney3 + Floats[10,i+1];
      if (i mod 24) = 0 then begin
        SummaryArray[0, aSummary] := sstock1;
        SummaryArray[1, aSummary] := smoney1;
        SummaryArray[2, aSummary] := sstock2;
        SummaryArray[3, aSummary] := smoney2;
        SummaryArray[4, aSummary] := sstock3;
        SummaryArray[5, aSummary] := smoney3;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sstock1;
      SummaryArray[1, aSummary] := smoney1;
      SummaryArray[2, aSummary] := sstock2;
      SummaryArray[3, aSummary] := smoney2;
      SummaryArray[4, aSummary] := sstock3;
      SummaryArray[5, aSummary] := smoney3;
    end;

    StringDS923.RangeEnd := reCount;
    StringDS923.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report923.ShowReport;
    end else if xKind = 2 then begin
      Report923.PrepareReport();
      Report923.Print;
    end;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM923.Report923GetValue(const VarName: string; var Value: Variant);
begin
  if cmbbxCheckDiv.ItemIndex = 1 then begin
    if CompareText(VarName, 'title1') = 0 then Value := '출판사별 재고조사 현황';
  end else begin
    if CompareText(VarName, 'title1') = 0 then Value := '매입처별 재고조사 현황';
  end;
  if cmbbxCheckDiv.ItemIndex = 1 then begin
    if CompareText(VarName, 'kind1') = 0 then Value := '출판사명 : ' + grdMain.Cells[1, grdMain.Row];
  end else begin
    if CompareText(VarName, 'kind1') = 0 then Value := '매입처명 : ' + grdMain.Cells[1, grdMain.Row];
  end;
  if CompareText(VarName, 'kind2') = 0 then Value := '확정일자 : ' + grdMain.Cells[2, grdMain.Row] + '     '
                                                   + '생성일자 : ' + grdMain.Cells[3, grdMain.Row];
  if CompareText(VarName, 'branchname') = 0 then Value := cmbbxBranch.Text;
  if CompareText(VarName, 'printdate') = 0 then Value := HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS923.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[1][StringDS923.RecNo];
  if CompareText(VarName, 'pname') = 0 then Value := StringArray[2][StringDS923.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS923.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS923.RecNo];
  if CompareText(VarName, 'stock1') = 0 then Value := StringArray[5][StringDS923.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[6][StringDS923.RecNo];
  if CompareText(VarName, 'stock2') = 0 then Value := StringArray[7][StringDS923.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[8][StringDS923.RecNo];
  if CompareText(VarName, 'stock3') = 0 then Value := StringArray[9][StringDS923.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[10][StringDS923.RecNo];

  if CompareText(VarName, 'sstock1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'sstock2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'smoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'sstock3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[4][aPage]));
  if CompareText(VarName, 'smoney3') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[5][aPage]));
    Inc(aPage);
  end;
end;

procedure TBM923.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  if cmbbxCheckDiv.ItemIndex = 0 then begin
    lblMessage1.Caption := '매입처명 : ' + grdMain.Cells[1, iRow] + '   '
                         + '확정일자 : ' + grdMain.Cells[2, iRow];
  end else begin
    lblMessage1.Caption := '출판사명 : ' + grdMain.Cells[1, iRow] + '   '
                         + '확정일자 : ' + grdMain.Cells[2, iRow];
  end;

  GridClear(grdDetail);
  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select g.name as goodsname, p.name as pubname, g.writer, g.price, '
             + '  to_date(sd.deci_date,''yyyy-mm-dd'') as deci_date, '
             + '  sum(sd.stock_ea) as stock_ea, '
             + '  sum(sd.buy_rate * 0.01 * sd.stock_ea * g.price) as stock_money, '
             + '  sum(sd.real_ea) as real_ea, '
             + '  sum(sd.buy_rate * 0.01 * sd.real_ea * g.price) as real_money, '
             + '  sum(sd.differ_ea) as differ_ea, '
             + '  sum(sd.buy_rate * 0.01 * sd.differ_ea * g.price) as differ_money '
             + 'from goods g, pub p, stock_decision sd '
             + 'where g.goodscode = sd.goodscode '
             + '  and g.pubcode = p.pubcode '
             + '  and sd.branchcode  = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and sd.deci_date = ''' + grdMain.Cells[14, iRow] + ''' '
             + '  and sd.reg_date = ''' + grdMain.Cells[17, iRow] + ''' '
             + '  and sd.reg_index = ' + grdMain.Cells[16, iRow] + ' '
             + '  and sd.check_div = ''' + IntToStr(cmbbxCheckDiv.ItemIndex+1) + ''' '
             + '  and sd.PubBiz_code = ''' + grdMain.Cells[15, iRow] + ''' '
             + 'group by p.name, g.name, g.writer, g.price, sd.deci_date '
             + 'order by goodsname, pubname, writer ';
    with grdDetail, dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('조건에 맞는 등록내용이 없습니다.!',ddconfirm,MB_OK);
        RowCount := 4;
        Exit;
      end;
      BeginUpdate ;
      RowCount := RecordCount+3;
      for i := 1 to RecordCount do begin
        Cells[0,  i+1] := IntToStr(i);
        Cells[1,  i+1] := FieldByName('goodsname').AsString;
        Cells[2,  i+1] := FieldByName('pubname').AsString;
        Cells[3,  i+1] := FieldByName('writer').AsString;
        Floats[4, i+1] := FieldByName('price').AsCurrency;
        Floats[5, i+1] := FieldByName('stock_ea').AsCurrency;
        Floats[6, i+1] := FieldByName('stock_money').AsCurrency;
        Floats[7, i+1] := FieldByName('real_ea').AsCurrency;
        Floats[8, i+1] := FieldByName('real_money').AsCurrency;
        Floats[9, i+1] := FieldByName('differ_ea').AsCurrency;
        Floats[10,i+1] := FieldByName('differ_money').AsCurrency;
        Next;
      end;
      EndUpdate;
      Cells[1,  RowCount-1] := '합     계';
      Cells[2,  RowCount-1] := '총 ' + CurrToStr(ColumnMax(0,1,RowCount-2)) +' 건';
      Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 2, RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 2, RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
      Floats[10,RowCount-1] := ColumnSum(10,2, RowCount-2);
      FloatingFooter.Invalidate;
      Row := 2;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
