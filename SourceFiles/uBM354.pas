unit uBM354;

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
  TBM354 = class(TForm)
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
    dtpToDate: TDateTimePicker;
    Label34: TLabel;
    edtFindGoodsName: TEdit;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    Label6: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    grdExcel: TAdvStringGrid;
    Report354: TfrxReport;
    StringDS354: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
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
    procedure edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report354GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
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
  BM354: TBM354;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM354.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [2..3] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [6..11] then Format.Format := '#,##0';
  end;
end;

procedure TBM354.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [0, 1] then ExportCellAsString := True;
    if GridCol in [2, 3] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [1..6] then ExportCellAsString := True;
    if GridCol in [6..11] then ExportCellAsString := False;
  end;
end;

procedure TBM354.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM354.btnExcelClick(Sender: TObject);
var
  i, n : integer;
begin
  GridClear(grdExcel);
  grdExcel.BeginUpdate;
  for i := 1 to grdMain.RowCount-2 do begin
    if i > 1 then grdExcel.AddRow;
    grdMain.Row := i;
    grdExcel.Cells[0, grdExcel.RowCount-1] := grdMain.Cells[0, i];
    grdExcel.Cells[1, grdExcel.RowCount-1] := grdMain.Cells[1, i];
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdMain.Cells[2, i];
    grdExcel.Cells[3, grdExcel.RowCount-1] := grdMain.Cells[3, i];
    grdExcel.Cells[4, grdExcel.RowCount-1] := lblMessage1.Caption;
    grdExcel.Cells[12,grdExcel.RowCount-1] := '0';

    grdExcel.AddRow;
    grdExcel.Cells[1, grdExcel.RowCount-1] := 'NO';
    grdExcel.Cells[2, grdExcel.RowCount-1] := '반품일자';
    grdExcel.Cells[3, grdExcel.RowCount-1] := '전표번호';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '매입처명';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '구분';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '정가';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '(%)';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '다가';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '수량';
    grdExcel.Cells[10,grdExcel.RowCount-1] := '반품금액';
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

procedure TBM354.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
  CodeFlag : TCodeFlag;
  GoodsNameText, TrimMaskString1, TrimMaskString2 : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);
  {
  if Length(Trim(edtFindGoodsName.Text)) = 0 then begin
    Application.MessageBox('상품명을 등록하셔야 합니다.', '확인', MB_OK);
    edtFindGoodsName.SetFocus;
    Exit;
  end;
  }
  if xFromDate > xToDate then begin
    Application.MessageBox('반품일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select g.goodscode, g.name as goodsname, '
             + '  sum(rd.return_ea) as return_ea, sum(rd.return_price) as return_money '
             + 'from return r, returnde rd, goods g '
             + 'where r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and r.decision_flag = ''1'' ';
    if Length(Trim(edtFindGoodsName.Text)) <> 0 then begin
      edtFindGoodsName.Text := TrimMASK(edtFindGoodsName.Text);
      TrimMaskString1 := StringReplace(TrimMask(edtFindGoodsName.Text),'''','''''',[rfReplaceAll]);
      TrimMaskString2 := StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]);

      GoodsNameText := Code_Divergence(edtFindGoodsName.Text, CodeFlag);
      if CodeFlag = cd_ERROR then begin
        Application.MessageBox('도서명(코드)를 정확히 입력하세요!', '확인', MB_OK);
        Exit;
      end;
      case CodeFlag of
        cd_OLD, cd_INBOOK, cd_INGOODS :
          SQLText := SQLText
                   + '  and g.goodscode = ''' + GoodsNameText + ''' ';
        cd_Name :
          SQLText := SQLText
                   + '  and (replace(g.name,'' '','''') like ''%' + TrimMaskString1 + '%'' or g.name like ''%' + TrimMaskString2 + '%'') ';
        cd_EAN8, cd_UPCA, cd_EAN13G, cd_EAN13B, cd_ISBN :
          SQLText := SQLText
                   + '  and g.barcode = ''' + GoodsNameText + ''' ';
        cd_MBOOKS :
          SQLText := SQLText
                   + '  and g.barcode = ''' + GoodsNameText + ''' ';
      end;
      //--SQLText := SQLText + '  and g.name like ''%' + edtFindGoodsName.Text + '%'' ';
    end;
    SQLText := SQLText
             + '  and r.branchcode = rd.branchcode '
             + '  and r.return_no = rd.return_no '
             + '  and rd.goodscode = g.goodscode '
             + 'group by g.goodscode, g.name '
             + 'order by goodsname, g.goodscode ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('반품자료가 없습니다.', '확인', MB_OK);
        edtFindGoodsName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('goodsname').AsString;
          Floats[2,i] := FieldByName('return_ea').AsCurrency;
          Floats[3,i] := FieldByName('return_money').AsCurrency;

          Cells[4, i] := FieldByName('goodscode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[2,RowCount-1] := ColumnSum(2, 1, RowCount-2);
        Floats[3,RowCount-1] := ColumnSum(3, 1, RowCount-2);
        FloatingFooter.Invalidate;
        Application.ProcessMessages;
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

procedure TBM354.btnPreviewClick(Sender: TObject);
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
    SetLength(StringArray, 11, iRow);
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
      StringArray[10,aIndex] := Cells[10,i];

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

    StringDS354.RangeEnd := reCount;
    StringDS354.RangeEndCount := iRow;
    Report354.ShowReport;
    //--Report354.PrepareReport();
    //--Report354.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM354.btnPrintClick(Sender: TObject);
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
    SetLength(StringArray, 11, iRow);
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
      StringArray[10,aIndex] := Cells[10,i];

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

    StringDS354.RangeEnd := reCount;
    StringDS354.RangeEndCount := iRow;
    //--Report354.ShowReport;
    Report354.PrepareReport();
    Report354.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM354.edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM354.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM354.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(4, 10);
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

procedure TBM354.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM354.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindGoodsName.SetFocus;
end;

procedure TBM354.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0..2, 4, 6]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 7..10]) then HAlign := taRightJustify;
end;

procedure TBM354.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[12, ARow] = '0' then begin
    if (ARow > 0) and (ACol in [2, 3]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '1' then begin
    if (ARow > 0) and (ACol in [1..3, 5, 7]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [6, 8..11]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;
end;

procedure TBM354.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3]) then HAlign := taRightJustify;
end;

procedure TBM354.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM354.Report354GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then  Value := '상품명 : ' + lblMessage1.Caption;
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS354.RecNo];
  if CompareText(VarName, 'regdate') = 0 then Value := StringArray[1][StringDS354.RecNo];
  if CompareText(VarName, 'chitdate') = 0 then Value := StringArray[2][StringDS354.RecNo];
  if CompareText(VarName, 'bizname') = 0 then Value := StringArray[3][StringDS354.RecNo];
  if CompareText(VarName, 'div') = 0 then Value := StringArray[4][StringDS354.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[5][StringDS354.RecNo];
  if CompareText(VarName, 'rate') = 0 then Value := StringArray[6][StringDS354.RecNo];
  if CompareText(VarName, 'cost') = 0 then Value := StringArray[7][StringDS354.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[8][StringDS354.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[9][StringDS354.RecNo];

  if CompareText(VarName, 'sumea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'summoney') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'totea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'totmoney') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
    Inc(aPage);
  end;
end;

procedure TBM354.DetailDataFetch(iRow: Integer);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  SQLText := 'select g.goodscode, g.name as goodsname, p.name as pubname, g.price '
             + 'from goods g, pub p '
             + 'where g.pubcode = p.pubcode '
             + '  and g.goodscode = ''' + grdMain.Cells[4, iRow] + ''' ';
  with dm1.OraQuery5, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      lblMessage1.Caption := FieldByName('goodsname').AsString + ' / '
                           + FieldByName('pubname').AsString + ' / '
                           + Add_Comma(FieldByName('price').AsString);
    end else begin
      lblMessage1.Caption := '';
    end;
  end;

  GridClear(grdDetail);
  SQLText := 'select r.decision_date, r.return_no, z.name as bizname, '
           + '  rd.buydiv_flag, rd.price, rd.buy_rate, rd.return_cost, rd.return_ea, '
           + '  rd.return_price '
           + 'from return r, returnde rd, biz z '
           + 'where r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and r.decision_flag = ''1'' '
           + '  and rd.goodscode = ''' + grdMain.Cells[4, iRow] + ''' '
           + '  and r.branchcode = rd.branchcode '
           + '  and r.return_no = rd.return_no '
           + '  and r.bizcode = z.bizcode '
           + 'order by r.decision_date, r.return_no ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := Copy(FieldByName('decision_date').AsString,1,4) + '-'
                   + Copy(FieldByName('decision_date').AsString,5,2) + '-'
                   + Copy(FieldByName('decision_date').AsString,7,2);
      Cells[2, i] := FieldByName('return_no').AsString;
      Cells[3, i] := FieldByName('bizname').AsString;
      case FieldByName('buydiv_flag').Asinteger of
        1 : Cells[4, i] := '위탁';
        2 : Cells[4, i] := '매절';
        3 : Cells[4, i] := '현매';
      end;
      Floats[5, i] := FieldByName('price').AsCurrency;
      Floats[6, i] := FieldByName('buy_rate').AsCurrency;
      Floats[7, i] := FieldByName('return_cost').AsCurrency;
      Floats[8, i] := FieldByName('return_ea').AsCurrency;
      Floats[9, i] := FieldByName('return_price').AsCurrency;
      Next;
    end;
    EndUpdate;
    Cells[0,  RowCount-1] := '';
    Cells[1,  RowCount-1] := '합  계';
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Application.ProcessMessages;
    Row := 1;
  end;
end;

end.
