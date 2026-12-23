unit uBM653;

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
  TBM653 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    DetailPanel: TLMDSimplePanel;
    Label44: TLabel;
    Label34: TLabel;
    edtFindBizName: TEdit;
    Label2: TLabel;
    grdDetail2: TAdvStringGrid;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    edtFindBizCode: TEdit;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    edtFromDate: TEdit;
    edtToDate: TEdit;
    Report653: TfrxReport;
    StringDS653: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report653GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    sum_ea, sum_money, tot_ea, tot_money : Currency;
    aPage : integer;
  public
    PublicBizCode, PublicBizName, PublicFromDate, PublicToDate : string;
    { Public declarations }
  end;

var
  BM653: TBM653;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM653.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 7..19] then Format.Format := '#,##0';
end;

procedure TBM653.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 5, 6, 20] then ExportCellAsString := True;
  if GridCol in [4, 7..19] then ExportCellAsString := False;
end;

procedure TBM653.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM653.btnExcelClick(Sender: TObject);
begin
  ExcelExport1(grdDetail2, AdvGridExcelIO1);
  grdDetail2.SetFocus;
end;

procedure TBM653.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := StringReplace(edtFromDate.Text,'-','',[rfReplaceAll]);
  xToDate := StringReplace(edtToDate.Text,'-','',[rfReplaceAll]);

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail2);
  try
    SQLText := 'select g.barcode, g.name as goodsname, p.name as pubname, g.writer, g.price, s.goodscode, s.buydiv_flag, '
             + '  decode(s.buydiv_flag, ''1'', ''위탁'', ''현매'') as buydiv_text, s.buy_rate, s.dc_price, '
             + '  s.sale_ea201, s.sale_ea202, s.sale_ea203, s.sale_ea204, s.sale_ea206, s.sale_ea207, '
             + '  s.sale_ea208, s.sale_ea209, s.sale_ea210, s.sale_ea211, s.sale_ea404, s.sale_ea405 '
             + 'from goods g, pub p, '
             + '  (select goodscode, buydiv_flag, buy_rate, dc_price, '
             + '     nvl(sum(decode(branchcode,''201'', ea)),0) as sale_ea201, '
             + '     nvl(sum(decode(branchcode,''202'', ea)),0) as sale_ea202, '
             + '     nvl(sum(decode(branchcode,''203'', ea)),0) as sale_ea203, '
             + '     nvl(sum(decode(branchcode,''204'', ea)),0) as sale_ea204, '
             + '     nvl(sum(decode(branchcode,''206'', ea)),0) as sale_ea206, '
             + '     nvl(sum(decode(branchcode,''207'', ea)),0) as sale_ea207, '
             + '     nvl(sum(decode(branchcode,''208'', ea)),0) as sale_ea208, '
             + '     nvl(sum(decode(branchcode,''209'', ea)),0) as sale_ea209, '
             + '     nvl(sum(decode(branchcode,''210'', ea)),0) as sale_ea210, '
             + '     nvl(sum(decode(branchcode,''211'', ea)),0) as sale_ea211, '
             + '     nvl(sum(decode(branchcode,''404'', ea)),0) as sale_ea404, '
             + '     nvl(sum(decode(branchcode,''405'', ea)),0) as sale_ea405 '
             + '   from (select * from salede union all select * from tsalede) '
             + '   where sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     and salediv_flag in (''1'', ''2'') '
             + '     and bizcode = ''' + edtFindBizCode.Text + ''' '
             + '   group by branchcode, goodscode, buydiv_flag, buy_rate, dc_price) s '
             + 'where g.goodscode = s.goodscode '
             + '  and g.pubcode = p.pubcode '
             + 'order by goodsname, pubname, g.writer, g.price, s.buydiv_flag, s.buy_rate ';
    with dm1.OraQuery8, grdDetail2 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount+3;
        BeginUpdate;
        for i := 2 to RecordCount+1 do begin
          Cells[0,  i] := IntToStr(i-1);
          Cells[1,  i] := FieldByName('goodsname').AsString;
          Cells[2,  i] := FieldByName('pubname').AsString;
          Cells[3,  i] := FieldByName('writer').AsString;
          Floats[4, i] := FieldByName('price').AsCurrency;
          Cells[5,  i] := FieldByName('buydiv_text').AsString;
          Floats[6, i] := FieldByName('buy_rate').AsCurrency;
          Floats[7, i] := FieldByName('dc_price').AsCurrency;
          Floats[8, i] := FieldByName('sale_ea201').AsCurrency;
          Floats[9, i] := FieldByName('sale_ea202').AsCurrency;
          Floats[10,i] := FieldByName('sale_ea203').AsCurrency;
          Floats[11,i] := FieldByName('sale_ea204').AsCurrency;
          Floats[12,i] := FieldByName('sale_ea206').AsCurrency;
          Floats[13,i] := FieldByName('sale_ea207').AsCurrency;
          Floats[14,i] := FieldByName('sale_ea208').AsCurrency;
          Floats[15,i] := FieldByName('sale_ea209').AsCurrency;
          Floats[16,i] := FieldByName('sale_ea210').AsCurrency;
          Floats[17,i] := FieldByName('sale_ea211').AsCurrency;
          Floats[18,i] := FieldByName('sale_ea404').AsCurrency;
          Floats[19,i] := FieldByName('sale_ea405').AsCurrency;
          Cells[20, i] := FieldByName('barcode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[0,  RowCount-1] := '';
        Cells[1,  RowCount-1] := '합     계';
        Floats[8, RowCount-1] := ColumnSum(8, 2, RowCount-2);
        Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
        Floats[10,RowCount-1] := ColumnSum(10,2, RowCount-2);
        Floats[11,RowCount-1] := ColumnSum(11,2, RowCount-2);
        Floats[12,RowCount-1] := ColumnSum(12,2, RowCount-2);
        Floats[13,RowCount-1] := ColumnSum(13,2, RowCount-2);
        Floats[14,RowCount-1] := ColumnSum(14,2, RowCount-2);
        Floats[15,RowCount-1] := ColumnSum(15,2, RowCount-2);
        Floats[16,RowCount-1] := ColumnSum(16,2, RowCount-2);
        Floats[17,RowCount-1] := ColumnSum(17,2, RowCount-2);
        Floats[18,RowCount-1] := ColumnSum(18,2, RowCount-2);
        Floats[19,RowCount-1] := ColumnSum(19,2, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdDetail2.Row := 2;
    grdDetail2.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM653.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail2.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  sum_ea := 0;   sum_money := 0;
  tot_ea := 0;   tot_money := 0;

  with grdDetail2 do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 10, iRow);
    SetLength(SummaryArray, 4, iSumRow);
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
      StringArray[8, aIndex] := Cells[8, i];
      StringArray[9, aIndex] := Cells[9, i];

      sum_ea := sum_ea + Floats[8, i];
      tot_ea := tot_ea + Floats[8, i];
      sum_money := sum_money + Floats[9, i];
      tot_money := tot_money + Floats[9, i];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := sum_ea;
        SummaryArray[1, aSummary] := sum_money;
        SummaryArray[2, aSummary] := tot_ea;
        SummaryArray[3, aSummary] := tot_money;
        sum_ea := 0;
        sum_money := 0;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sum_ea;
      SummaryArray[1, aSummary] := sum_money;
      SummaryArray[2, aSummary] := tot_ea;
      SummaryArray[3, aSummary] := tot_money;
    end;

    StringDS653.RangeEnd := reCount;
    StringDS653.RangeEndCount := iRow;
    Report653.ShowReport;
    //--Report653.PrepareReport();
    //--Report653.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail2.SetFocus;
end;

procedure TBM653.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail2.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  sum_ea := 0;   sum_money := 0;
  tot_ea := 0;   tot_money := 0;

  with grdDetail2 do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 10, iRow);
    SetLength(SummaryArray, 4, iSumRow);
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
      StringArray[8, aIndex] := Cells[8, i];
      StringArray[9, aIndex] := Cells[9, i];

      sum_ea := sum_ea + Floats[8, i];
      tot_ea := tot_ea + Floats[8, i];
      sum_money := sum_money + Floats[9, i];
      tot_money := tot_money + Floats[9, i];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := sum_ea;
        SummaryArray[1, aSummary] := sum_money;
        SummaryArray[2, aSummary] := tot_ea;
        SummaryArray[3, aSummary] := tot_money;
        sum_ea := 0;
        sum_money := 0;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sum_ea;
      SummaryArray[1, aSummary] := sum_money;
      SummaryArray[2, aSummary] := tot_ea;
      SummaryArray[3, aSummary] := tot_money;
    end;

    StringDS653.RangeEnd := reCount;
    StringDS653.RangeEndCount := iRow;
    //--Report653.ShowReport;
    Report653.PrepareReport();
    Report653.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail2.SetFocus;
end;

procedure TBM653.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM653.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM653.FormCreate(Sender: TObject);
var
  i : integer;
begin
  with grdDetail2 do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0..7]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(8, 0, 12, 1);
    Cells[8,  1] := '종로점';
    Cells[9,  1] := '울산점';
    Cells[10, 1] := '청라점';
    Cells[11, 1] := '용인점';
    Cells[12, 1] := '미사점';
    Cells[13, 1] := '다산점';
    Cells[14, 1] := '달성점';
    Cells[15, 1] := '강남점';
    Cells[16, 1] := '구로점';
    Cells[17, 1] := '일산점';
    Cells[18, 1] := '라온점';
    Cells[19, 1] := '나주점';
    MergeCells(20, 0, 1, 2);
  end;
end;

procedure TBM653.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM653.FormShow(Sender: TObject);
begin
  if Length(Trim(PublicBizCode)) <> 0 then begin
    edtFindBizName.Text := PublicBizName;
    edtFindBizCode.Text := PublicBizCode;
    edtFromDate.Text := PublicFromDate;
    edtToDate.Text := PublicToDate;
    btnFind.OnClick(Self);
  end else begin
    edtFindBizName.Clear;
    edtFindBizCode.Clear;
    edtFromDate.Clear;
    edtToDate.Clear;
    edtFindBizName.SetFocus;
  end;
end;

procedure TBM653.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 5, 6]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4, 7..19]) then HAlign := taRightJustify;
end;

procedure TBM653.Report653GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then  Value := '매입처명 : ' + edtFindBizName.Text;
  if CompareText(VarName, 'kind2') = 0 then  Value := '매입일자 : ' + edtFromDate.Text + ' -> ' + edtToDate.Text;
  if CompareText(VarName, 'branch') = 0 then  Value := '';
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS653.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[1][StringDS653.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[2][StringDS653.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS653.RecNo];
  if CompareText(VarName, 'div') = 0 then Value := StringArray[4][StringDS653.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[5][StringDS653.RecNo];
  if CompareText(VarName, 'rate') = 0 then Value := StringArray[6][StringDS653.RecNo];
  if CompareText(VarName, 'cost') = 0 then Value := StringArray[7][StringDS653.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[8][StringDS653.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[9][StringDS653.RecNo];

  if CompareText(VarName, 'sumea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'summoney') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'totea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'totmoney') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
    Inc(aPage);
  end;
end;

end.
