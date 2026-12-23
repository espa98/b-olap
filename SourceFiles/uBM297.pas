unit uBM297;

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
  TBM297 = class(TForm)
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
    edtFindPubName: TEdit;
    cmbbxBranch: TComboBox;
    grdDetail2: TAdvStringGrid;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    edtFindPubCode: TEdit;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    edtBuyNo: TEdit;
    edtRegDate: TEdit;
    edtChitDate: TEdit;
    Report297: TfrxReport;
    StringDS297: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    Label2: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report297GetValue(const VarName: string; var Value: Variant);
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
    PublicBranchCode, PublicPubCode, PublicPubName, PublicRegDate, PublicChitDate, PublicBuyNo : string;
    { Public declarations }
  end;

var
  BM297: TBM297;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM297.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [5..10] then Format.Format := '#,##0';
end;

procedure TBM297.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 6] then ExportCellAsString := True;
  if GridCol in [5, 7..10] then ExportCellAsString := False;
end;

procedure TBM297.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM297.btnExcelClick(Sender: TObject);
begin
  if grdDetail2.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail2, AdvGridExcelIO1);
  grdDetail2.SetFocus;
end;

procedure TBM297.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdDetail2);
  try
    SQLText := 'select b.bizcode, b.goodscode, b.goods_index, b.goods_price, '
             + '  b.buy_rate, b.buy_cost, b.buy_ea, b.buy_money, b.buydiv_flag, b.buy_tax, '
             + '  b.goodsname, z.name as bizname, b.writer, b.book_or_not '
             + 'from biz z, '
             + '  (select b.bizcode, bd.goodscode, bd.goods_index, bd.goods_price, '
             + '     bd.buy_rate, bd.buy_cost, bd.buy_ea, bd.buy_money, bd.buydiv_flag, bd.buy_tax, '
             + '     g.name as goodsname, g.writer, g.book_or_not '
             + '   from buy b, buyde bd, goods g '
             + '   where b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '     and b.buy_no = ''' + edtBuyNo.Text + ''' '
             + '     and g.pubcode = ''' + edtFindPubCode.Text + ''' '
             + '     and b.branchcode = bd.branchcode '
             + '     and b.buy_no = bd.buy_no '
             + '     and bd.goodscode = g.goodscode) b '
             + 'where b.bizcode = z.bizcode '
             + 'order by b.goods_index ';
    with dm1.OraQuery8, grdDetail2 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('매입자료가 없습니다.', '확인', MB_OK);
        edtFindPubName.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount+2;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('goodsname').AsString;
          Cells[2, i] := FieldByName('bizname').AsString;
          Cells[3, i] := FieldByName('writer').AsString;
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
        Cells[1,  RowCount-1] := '합     계';
        Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
        Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
        Floats[10,RowCount-1] := ColumnSum(10,1, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdDetail2.Row := 1;
    grdDetail2.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM297.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow, iMod : integer;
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

    StringDS297.RangeEnd := reCount;
    StringDS297.RangeEndCount := iRow;
    Report297.ShowReport;
    //--Report297.PrepareReport();
    //--Report297.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail2.SetFocus;
end;

procedure TBM297.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow, iMod : integer;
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

    StringDS297.RangeEnd := reCount;
    StringDS297.RangeEndCount := iRow;
    //--Report297.ShowReport;
    Report297.PrepareReport();
    Report297.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail2.SetFocus;
end;

procedure TBM297.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM297.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM297.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
   nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM297.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM297.FormShow(Sender: TObject);
var
  i , nIndex : integer;
begin
  if Length(Trim(PublicPubCode)) <> 0 then begin
    for i := 0 to cmbbxBranch.Items.Count-1 do begin
      if IntToStr(Integer(cmbbxBranch.Items.Objects[i])) = PublicBranchCode then nIndex := i;
    end;
    cmbbxBranch.ItemIndex := nIndex;
    edtFindPubName.Text := PublicPubName;
    edtFindPubCode.Text := PublicPubCode;
    edtRegDate.Text := PublicRegDate;
    edtChitDate.Text := PublicChitDate;
    edtBuyNo.Text := PublicBuyNo;
    btnFind.OnClick(Self);
  end else begin
    edtFindPubName.Clear;
    edtFindPubCode.Clear;
    edtRegDate.Clear;
    edtChitDate.Clear;
    edtBuyNo.Clear;
    edtFindPubName.SetFocus;
  end;
end;

procedure TBM297.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 4, 6]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 7..10]) then HAlign := taRightJustify;
end;

procedure TBM297.Report297GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then  Value := '출판사명 : ' + edtFindPubName.Text;
  if CompareText(VarName, 'kind2') = 0 then  Value := '매입일자 : ' + edtRegDate.Text + ' -> ' + edtChitDate.Text;
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS297.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[1][StringDS297.RecNo];
  if CompareText(VarName, 'bizname') = 0 then Value := StringArray[2][StringDS297.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS297.RecNo];
  if CompareText(VarName, 'div') = 0 then Value := StringArray[4][StringDS297.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[5][StringDS297.RecNo];
  if CompareText(VarName, 'rate') = 0 then Value := StringArray[6][StringDS297.RecNo];
  if CompareText(VarName, 'cost') = 0 then Value := StringArray[7][StringDS297.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[8][StringDS297.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[9][StringDS297.RecNo];

  if CompareText(VarName, 'sumea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'summoney') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'totea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'totmoney') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
    Inc(aPage);
  end;
end;

end.
