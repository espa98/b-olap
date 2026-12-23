unit uBM254;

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
  TBM254 = class(TForm)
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
    grdExcel: TAdvStringGrid;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report254: TfrxReport;
    StringDS254: TfrxUserDataSet;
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
    procedure edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report254GetValue(const VarName: string; var Value: Variant);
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
  BM254: TBM254;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM254.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [2, 3] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [6..11] then Format.Format := '#,##0';
  end;
end;

procedure TBM254.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [0, 1] then ExportCellAsString := True;
    if GridCol in [2, 3] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [1..5] then ExportCellAsString := True;
    if GridCol in [6..11] then ExportCellAsString := False;
  end;
end;

procedure TBM254.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM254.btnExcelClick(Sender: TObject);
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
    grdExcel.Cells[2, grdExcel.RowCount-1] := '매입일자';
    grdExcel.Cells[3, grdExcel.RowCount-1] := '전표일자';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '매입처명';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '구분';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '정가';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '(%)';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '다가';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '수량';
    grdExcel.Cells[10,grdExcel.RowCount-1] := '매입금액';
    grdExcel.Cells[11,grdExcel.RowCount-1] := '부가액';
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
      grdExcel.Cells[11,grdExcel.RowCount-1] := grdDetail.Cells[10,n];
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

procedure TBM254.btnFindClick(Sender: TObject);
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
    Application.MessageBox('매입일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select g.goodscode, g.name as goodsname, '
             + '  sum(bd.buy_ea) as buy_ea, sum(bd.buy_money) as buy_money '
             + 'from buy b, buyde bd, goods g '
             + 'where b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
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
      //--SQLText := SQLText + '  and g.name like ''%' + edtFindGoodsName.Text + '%'' '
    end;
    SQLText := SQLText
             + '  and b.branchcode = bd.branchcode '
             + '  and b.buy_no = bd.buy_no '
             + '  and bd.goodscode = g.goodscode ';
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + 'group by g.goodscode, g.name '
             + 'order by goodsname, g.goodscode ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('매입자료가 없습니다.', '확인', MB_OK);
        edtFindGoodsName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('goodsname').AsString;
          Floats[2,i] := FieldByName('buy_ea').AsCurrency;
          Floats[3,i] := FieldByName('buy_money').AsCurrency;

          Cells[4, i] := FieldByName('goodscode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[2,RowCount-1] := ColumnSum(2, 1, RowCount-2);
        Floats[3,RowCount-1] := ColumnSum(3, 1, RowCount-2);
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

procedure TBM254.btnPreviewClick(Sender: TObject);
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

    StringDS254.RangeEnd := reCount;
    StringDS254.RangeEndCount := iRow;
    Report254.ShowReport;
    //--Report254.PrepareReport();
    //--Report254.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM254.edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM254.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM254.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(4, 10);
  grdDetail.HideColumns(11, 31);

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
end;

procedure TBM254.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM254.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindGoodsName.SetFocus;
end;

procedure TBM254.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0..2, 4, 6]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 7..10]) then HAlign := taRightJustify;
end;

procedure TBM254.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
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

procedure TBM254.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3]) then HAlign := taRightJustify;
end;

procedure TBM254.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM254.Report254GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then  Value := '상품명 : ' + lblMessage1.Caption;
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS254.RecNo];
  if CompareText(VarName, 'regdate') = 0 then Value := StringArray[1][StringDS254.RecNo];
  if CompareText(VarName, 'chitdate') = 0 then Value := StringArray[2][StringDS254.RecNo];
  if CompareText(VarName, 'bizname') = 0 then Value := StringArray[3][StringDS254.RecNo];
  if CompareText(VarName, 'div') = 0 then Value := StringArray[4][StringDS254.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[5][StringDS254.RecNo];
  if CompareText(VarName, 'rate') = 0 then Value := StringArray[6][StringDS254.RecNo];
  if CompareText(VarName, 'cost') = 0 then Value := StringArray[7][StringDS254.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[8][StringDS254.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[9][StringDS254.RecNo];

  if CompareText(VarName, 'sumea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'summoney') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'totea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'totmoney') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
    Inc(aPage);
  end;
end;

procedure TBM254.DetailDataFetch(iRow: Integer);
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
                           + Add_Comma(FieldByName('price').AsString) + '원';
    end else begin
      lblMessage1.Caption := '';
    end;
  end;

  GridClear(grdDetail);
  SQLText := 'select b.reg_date, b.chit_date, z.name as bizname, '
           + '  bd.buydiv_flag, bd.goods_price, bd.buy_rate, bd.buy_cost, bd.buy_ea, '
           + '  bd.buy_money, bd.buy_tax '
           + 'from buy b, buyde bd, biz z '
           + 'where b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and bd.goodscode = ''' + grdMain.Cells[4, iRow] + ''' '
           + '  and b.branchcode = bd.branchcode '
           + '  and b.buy_no = bd.buy_no '
           + '  and b.bizcode = z.bizcode '
           + 'order by reg_date, chit_date ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                   + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                   + Copy(FieldByName('reg_date').AsString,7,2);
      Cells[2, i] := FieldByName('chit_date').AsString;
      Cells[3, i] := FieldByName('bizname').AsString;
      case FieldByName('buydiv_flag').Asinteger of
        1 : Cells[4, i] := '위탁';
        2 : Cells[4, i] := '매절';
        3 : Cells[4, i] := '현매';
      end;
      Floats[5, i] := FieldByName('goods_price').AsCurrency;
      Floats[6, i] := FieldByName('buy_rate').AsCurrency;
      Floats[7, i] := FieldByName('buy_cost').AsCurrency;
      Floats[8, i] := FieldByName('buy_ea').AsCurrency;
      Floats[9, i] := FieldByName('buy_money').AsCurrency;
      Floats[10,i] := FieldByName('buy_tax').AsCurrency;
      Next;
    end;
    EndUpdate;
    Cells[0,  RowCount-1] := '';
    Cells[1,  RowCount-1] := '합  계';
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 1;
  end;
end;

end.
