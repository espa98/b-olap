unit uBM131_1;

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
  TBM131_1 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    Label26: TLabel;
    DetailPanel: TPanel;
    Label1: TLabel;
    Label6: TLabel;
    edtPubCode: TEdit;
    edtPubName: TEdit;
    grdDetail1: TAdvStringGrid;
    Panel4: TPanel;
    btnClose: TLMDButton;
    btnExcel: TLMDButton;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    StatusBar1: TStatusBar;
    Label3: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnDetail: TLMDButton;
    Report131_1: TfrxReport;
    StringDS131_1: TfrxUserDataSet;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure grdDetail1GetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnExcelClick(Sender: TObject);
    procedure grdDetail1DblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnDetailClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report131_1GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
    StringArray : array of array of string;
  public
    { Public declarations }
    procedure InitDataFetch(PubCode: string);
  end;

var
  BM131_1: TBM131_1;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, uBM130, uDataUnit, uGoodsDetail;

procedure TBM131_1.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  //--if GridCol in [1..16] then Format.Format := '#,##0';
end;

procedure TBM131_1.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  //--if GridCol = 0 then ExportCellAsString := True;
  //--if GridCol in [1..12] then ExportCellAsString := False;
end;

procedure TBM131_1.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM131_1.btnDetailClick(Sender: TObject);
begin
  grdDetail1.OnDblClickCell(Sender, grdDetail1.Row, grdDetail1.Col);
end;

procedure TBM131_1.btnExcelClick(Sender: TObject);
begin
  if grdDetail1.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail1, AdvGridExcelIO1);
  grdDetail1.SetFocus;
end;

procedure TBM131_1.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdDetail1.Cells[0, 2]) = 0 then Exit;

  with grdDetail1 do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    for i := 2 to iRow+1 do begin
      aIndex := i-2;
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
    end;
    StringDS131_1.RangeEnd := reCount;
    StringDS131_1.RangeEndCount := iRow;
    Report131_1.ShowReport;
    //--Report131_1.PrepareReport();
    //--Report131_1.Print;
    StringArray := Nil;
  end;
  grdDetail1.SetFocus;
end;

procedure TBM131_1.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdDetail1.Cells[0, 2]) = 0 then Exit;

  with grdDetail1 do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    for i := 2 to iRow+1 do begin
      aIndex := i-2;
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
    end;
    StringDS131_1.RangeEnd := reCount;
    StringDS131_1.RangeEndCount := iRow;
    //--Report131_1.ShowReport;
    Report131_1.PrepareReport();
    Report131_1.Print;
    StringArray := Nil;
  end;
  grdDetail1.SetFocus;
end;

procedure TBM131_1.FormActivate(Sender: TObject);
begin
  InitDataFetch(edtPubCode.Text);
  grdDetail1.SetFocus;
end;

procedure TBM131_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM131_1.FormCreate(Sender: TObject);
var
  i : integer;
begin
  with grdDetail1 do begin
    for i := 0 to 3 do MergeCells(i, 0, 1, 2);
    MergeCells(4, 0, 2, 1);
    Cells[4, 1] := '타지점';
    Cells[5, 1] := '조회지점';
    MergeCells(6, 0, 2, 1);
    Cells[6, 1] := '대분류';
    Cells[7, 1] := '중분류';
    for i := 8 to 9 do MergeCells(i, 0, 1, 2);
    HideColumns(10, 12);
  end;
end;

procedure TBM131_1.grdDetail1DblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdDetail1.Row := ARow;
  GoodsDetail := TGoodsDetail.Create(self);
  try
    GoodsDetail.xPublicModifyCheck := 'N';
    GoodsDetail.xPublicDetailGoodsCode := grdDetail1.Cells[11, ARow];
    GoodsDetail.ShowModal;
  finally
    GoodsDetail.Free;
  end;
end;

procedure TBM131_1.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow in [0, 1] then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 8]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..5]) then HAlign := taRightJustify;
  if (ARow = grdDetail1.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM131_1.grdDetail1GetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  with Sender as TAdvStringGrid do begin
    if (ARow > 1) and (Length(Cells[12, ARow]) > 0) then begin
      if (Ints[13, ARow] > 0) then begin
        AFont.Color := clRed;
      end else begin
        AFont.Color := clBlack;
      end;
    end;
    if (ARow > 1) and (ARow < grdDetail1.RowCount-1) and (ACol = 5) then ABrush.Color := $00F0D9BB;
  end;
end;

procedure TBM131_1.InitDataFetch(PubCode: string);
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;
  try
    GridClear(grdDetail1);
    SQLText := 'select g.goodscode, g.name as goodsname, g.writer, p.name as pubname, '
             + '  p.pubcode, g.price, g.soldout_flag, o1.oncate1_name, o2.oncate2_name, '
             + '  nvl(s1.stock_ea,0) as stock_ea, nvl(s2.branch_ea,0) as branch_ea, '
             + '  nvl(l.locate_name,'''') as locate_name '
             + 'from pub p, goods g, onlinecategory1 o1, onlinecategory2 o2, '
             + ' (select s.goodscode, '
             + '    sum(s.commit_ea+s.sellout_ea+s.cashbuy_ea+s.return_ea+s.deli_ea) as stock_ea '
             + '  from stock s, goods g '
             + '  where s.goodscode = g.goodscode '
             + '    and s.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    and g.pubcode = ''' + PubCode + ''' '
             + '  group by s.goodscode) s1, '
             + ' (select s.goodscode, '
             + '    sum(s.commit_ea+s.sellout_ea+s.cashbuy_ea+s.return_ea+s.deli_ea) as branch_ea '
             + '  from stock s, goods g '
             + '  where s.goodscode = g.goodscode '
             + '    and s.branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '    and g.pubcode = ''' + PubCode + ''' '
             + '  group by s.goodscode) s2, '
             + ' (select lg.goodscode, lb.locate_name '
             + '  from locate_goods lg, locate_base lb '
             + '  where lg.branchcode = lb.branchcode '
             + '    and lg.locate_code = lb.locate_code '
             + '    and lg.branchcode = ''' + MainForm.UserBranchCode + ''') l '
             + 'where p.pubcode = g.pubcode '
             + '  and g.book_or_not = o1.book_or_not(+) '
             + '  and g.oncate1_code = o1.oncate1_code(+) '
             + '  and g.book_or_not = o2.book_or_not(+) '
             + '  and g.oncate1_code = o2.oncate1_code(+) '
             + '  and g.oncate2_code = o2.oncate2_code(+) '
             + '  and g.goodscode = s1.goodscode(+) '
             + '  and g.goodscode = s2.goodscode(+) '
             + '  and g.goodscode = l.goodscode(+) '
             + '  and p.pubcode = ''' + PubCode + ''' '
             + 'order by goodsname, g.writer, pubname ';
    with dm1.OraQuery6, grdDetail1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 3;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := IntToStr(i);
          Cells[1, i+1] := FieldByName('goodsname').AsString;
          Cells[2, i+1] := FieldByName('writer').AsString;
          Floats[3,i+1] := FieldByName('price').AsFloat;
          Floats[4,i+1] := FieldByName('branch_ea').AsFloat;
          Floats[5,i+1] := FieldByName('stock_ea').AsFloat;
          Cells[6, i+1] := FieldByName('oncate1_name').AsString;
          Cells[7, i+1] := FieldByName('oncate2_name').AsString;
          Cells[8, i+1] := '';
          case (FieldByName('soldout_flag').AsInteger) of
            0 : Cells[8, i+1] := '';
            1 : Cells[8, i+1] := '절판';
            2 : Cells[8, i+1] := '품절';
          end;
          Cells[9, i+1] := FieldByName('locate_name').AsString;

          Cells[11, i+1] := FieldByName('goodscode').AsString;
          Cells[12, i+1] := FieldByName('pubcode').AsString;
          Cells[13, i+1] := FieldByName('soldout_flag').AsString;
          Next;
        end;
        EndUpdate;
        for i := 0 to 3 do Cells[i, RowCount-1] := '';
        Cells[0, RowCount-1] := '합계';
        Cells[1, RowCount-1] := '도서종수 = ' + IntToStr(RowCount - FixedRows - FixedFooters) + ' 종';
        for i := 4 to 5 do Floats[i, RowCount-1] := ColumnSum(i, 2, RowCount-2);
        for i := 6 to 11 do Cells[i, RowCount-1] := '';
        FloatingFooter.Invalidate;
        Row := 2;
      end else begin
        RowCount := 4;
      end;
    end;
  finally

  end;
  Screen.Cursor := crDefault;
end;

procedure TBM131_1.Report131_1GetValue(const VarName: string;
  var Value: Variant);
begin
  if CompareText(VarName, 'branch') = 0 then  Value := MainForm.UserBranchName;
  if CompareText(VarName, 'kind') = 0 then  Value := '출판사명 : ' + edtPubName.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS131_1.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[1][StringDS131_1.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[2][StringDS131_1.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[3][StringDS131_1.RecNo];
  if CompareText(VarName, 'etc_stock') = 0 then Value := StringArray[4][StringDS131_1.RecNo];
  if CompareText(VarName, 'branch_stock') = 0 then Value := StringArray[5][StringDS131_1.RecNo];
  if CompareText(VarName, 'oncate1_name') = 0 then Value := StringArray[6][StringDS131_1.RecNo];
  if CompareText(VarName, 'oncate2_name') = 0 then Value := StringArray[7][StringDS131_1.RecNo];
  if CompareText(VarName, 'remark') = 0 then Value := StringArray[8][StringDS131_1.RecNo];
  if CompareText(VarName, 'locate_name') = 0 then Value := StringArray[9][StringDS131_1.RecNo];
end;

end.
