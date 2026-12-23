unit uBM255;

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
  TBM255 = class(TForm)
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
    dtpFromDate: TDateTimePicker;
    Label34: TLabel;
    edtFindBuyNo: TEdit;
    cmbbxBranch: TComboBox;
    Label6: TLabel;
    lblMessage1: TLabel;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    grdExcel: TAdvStringGrid;
    Report255: TfrxReport;
    StringDS255: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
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
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report255GetValue(const VarName: string; var Value: Variant);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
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
    sum_ea, sum_money, tot_ea, tot_money : Currency;
    aPage : integer;
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM255: TBM255;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM255.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [4, 5] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [5..10] then Format.Format := '#,##0';
  end;
end;

procedure TBM255.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [0..3] then ExportCellAsString := True;
    if GridCol in [4, 5] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [1..4] then ExportCellAsString := True;
    if GridCol in [5..10] then ExportCellAsString := False;
  end;
end;

procedure TBM255.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM255.btnExcelClick(Sender: TObject);
var
  i, n : integer;
begin
  GridClear(grdExcel);
  grdExcel.BeginUpdate;
  for i := 1 to grdMain.RowCount-2 do begin
    if i > 1 then grdExcel.AddRow;
    grdMain.Row := i;
    grdExcel.Cells[0, grdExcel.RowCount-1] := grdMain.Cells[0, i];
    grdExcel.Cells[1, grdExcel.RowCount-1] := FormatDateTime('yyyy-mm-dd',dtpFromDate.Date);
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdMain.Cells[1, i];
    grdExcel.Cells[3, grdExcel.RowCount-1] := grdMain.Cells[2, i];
    grdExcel.Cells[4, grdExcel.RowCount-1] := grdMain.Cells[3, i];
    grdExcel.Cells[5, grdExcel.RowCount-1] := grdMain.Cells[4, i];
    grdExcel.Cells[6, grdExcel.RowCount-1] := grdMain.Cells[5, i];
    grdExcel.Cells[12,grdExcel.RowCount-1] := '0';

    grdExcel.AddRow;
    grdExcel.Cells[1, grdExcel.RowCount-1] := 'NO';
    grdExcel.Cells[2, grdExcel.RowCount-1] := '상품명';
    grdExcel.Cells[3, grdExcel.RowCount-1] := '출판사명';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '구분';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '정가';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '(%)';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '단가';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '수량';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '매입금액';
    grdExcel.Cells[10,grdExcel.RowCount-1] := '부가액';
    for n := 1 to grdDetail.RowCount-2 do begin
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
      grdExcel.Cells[12,grdExcel.RowCount-1] := '1';
    end;
  end;
  grdExcel.EndUpdate;
  grdExcel.HideColumn(12);
  ExcelExport1(grdExcel, AdvGridExcelIO1);
  grdExcel.UnHideColumn(12);
  grdMain.Row := 1;
  grdMain.SetFocus;
end;

procedure TBM255.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  //--xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select b.buy_no, b.chit_date, b.bizcode, z.name as bizname, '
             + '  (commit_tea+sellout_tea+cashbuy_tea) as buy_ea, '
             + '  (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as buy_money '
             + 'from buy b, biz z '
             + 'where b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and b.reg_date = ''' + xFromDate + ''' ';
    if Length(Trim(edtFindBuyNo.Text)) <> 0 then begin
      SQLText := SQLText
             + '  and b.buy_no = ''' + edtFindBuyNo.Text + ''' ';
    end;
    SQLText := SQLText
             + '  and b.bizcode = z.bizcode '
             + 'order by b.buy_no, b.chit_date ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('매입자료가 없습니다.', '확인', MB_OK);
        edtFindBuyNo.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := Copy(FieldByName('buy_no').AsString,1,8) + '-'
                       + Copy(FieldByName('buy_no').AsString,9,4);
          Cells[2, i] := FieldByName('chit_date').AsString;
          Cells[3, i] := FieldByName('bizname').AsString;
          Floats[4,i] := FieldByName('buy_ea').AsCurrency;
          Floats[5,i] := FieldByName('buy_money').AsCurrency;

          Cells[6, i] := FieldByName('buy_no').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[4,RowCount-1] := ColumnSum(4, 1, RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5, 1, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdMain.Row := 1;
    grdMain.OnRowChanging(Sender, 0, 1, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM255.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  sum_ea := 0;   sum_money := 0;
  tot_ea := 0;   tot_money := 0;

  with grdDetail do begin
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

      sum_ea := sum_ea + Floats[7, i];
      tot_ea := tot_ea + Floats[7, i];
      sum_money := sum_money + Floats[8, i];
      tot_money := tot_money + Floats[8, i];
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

    StringDS255.RangeEnd := reCount;
    StringDS255.RangeEndCount := iRow;
    Report255.ShowReport;
    //--Report255.PrepareReport();
    //--Report255.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM255.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM255.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM255.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(6, 10);
  grdDetail.HideColumns(10, 31);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM255.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM255.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  //--dtpToDate.Date := Now();
  edtFindBuyNo.SetFocus;
end;

procedure TBM255.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 3, 5]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..9]) then HAlign := taRightJustify;
end;

procedure TBM255.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[12, ARow] = '0' then begin
    if (ARow > 0) and (ACol in [4, 5]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '1' then begin
    if (ARow > 0) and (ACol in [1, 4, 6]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [5, 7..10]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;




end;

procedure TBM255.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol in [0..2]) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 5]) then HAlign := taRightJustify;
end;

procedure TBM255.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM255.Report255GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then  Value := '매입일자 : ' + HFormatDate(dtpFromDate.Date) + ' -> '
                                                                    + grdMain.Cells[1, grdMain.Row] + ' -> '
                                                                    + grdMain.Cells[2, grdMain.Row];
  if CompareText(VarName, 'kind2') = 0 then  Value := '매입처명 : ' + grdMain.Cells[3, grdMain.Row];
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS255.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[1][StringDS255.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[2][StringDS255.RecNo];
  if CompareText(VarName, 'div') = 0 then Value := StringArray[3][StringDS255.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS255.RecNo];
  if CompareText(VarName, 'rate') = 0 then Value := StringArray[5][StringDS255.RecNo];
  if CompareText(VarName, 'cost') = 0 then Value := StringArray[6][StringDS255.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[7][StringDS255.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[8][StringDS255.RecNo];

  if CompareText(VarName, 'sumea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'summoney') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'totea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'totmoney') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
    Inc(aPage);
  end;
end;

procedure TBM255.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  GridClear(grdDetail);
  SQLText := 'select bd.goods_index, g.name as goodsname, p.name as pubname, '
           + '  bd.buydiv_flag, bd.goods_price, bd.buy_rate, bd.buy_cost, bd.buy_ea, '
           + '  bd.buy_money, bd.buy_tax '
           + 'from buy b, buyde bd, goods g, pub p '
           + 'where b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and b.buy_no = ''' + grdMain.Cells[6, iRow] + ''' '
           + '  and b.branchcode = bd.branchcode '
           + '  and b.buy_no = bd.buy_no '
           + '  and bd.goodscode = g.goodscode '
           + '  and g.pubcode = p.pubcode '
           + 'order by goods_index ';
  with dm1.OraQuery9, grdDetail do begin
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
    Cells[0,  RowCount-1] := '';
    Cells[1,  RowCount-1] := '합  계';
    Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 1;
  end;
end;

end.
