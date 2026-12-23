unit uBM153_1;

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
  TBM153_1 = class(TForm)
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
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    cmbbx_cate1: TComboBox;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report153_1: TfrxReport;
    StringDS153_1: TfrxUserDataSet;
    cmbbxKind: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report153_1GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
  public
    { Public declarations }
    xBranchIndex : integer;
    xState_Flag, xBook_Or_Not, xCate1_Code, xCate2_Code, xCate3_Code, xFromDate, xToDate : string;
  end;

var
  BM153_1: TBM153_1;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM153_1.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..8] then Format.Format := '#,##0';
end;

procedure TBM153_1.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := True;
  if GridCol in [4..8] then ExportCellAsString := False;
end;

procedure TBM153_1.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM153_1.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM153_1.btnFindClick(Sender: TObject);
var
  i, cnt : integer;
  xFromDate, xToDate : string;
  tmpCate2_Code, tmpCate3_Code : string;
  k, n, f_row, t_row, f_row1, t_row1 : integer;
  Allow : Boolean;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('판매일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select g.goodscode, g.name as goodsname, p.name as pubname, g.writer, g.price, g.oncate2_code, o2.oncate2_name, '
             + '  s.sale_ea, s.sale_price, s.sale_cost, nvl(ss.stock_ea,0) as stock_ea '
             + 'from (select goodscode, sum(sale_ea) as sale_ea, sum(sale_price) as sale_price, sum(sale_cost) as sale_cost '
             + '      from (select goodscode, ea as sale_ea, (ea * price) as sale_price, (ea * dc_price) as sale_cost '
             + '            from (select * from salede union all select * from tsalede) '
             + '            where salediv_flag in (''1'', ''2'') '
             + '              and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
    SQLText := SQLText
             + '              and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
             + '           ) '
             + '      group by goodscode) s, goods g, pub p, onlinecategory2 o2, '

             + '  (select goodscode, sum(commit_ea+sellout_ea+cashbuy_ea) as stock_ea '
             + '   from stock ';
  if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
    SQLText := SQLText
             + '   where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
  end;
  SQLText := SQLText
             + '   group by goodscode) ss '
             + 'where g.goodscode = s.goodscode '
             + '  and g.pubcode = p.pubcode(+) '
             + '  and g.book_or_not = o2.oncate_kind(+) '
             + '  and g.oncate1_code = o2.oncate1_code(+) '
             + '  and g.oncate2_code = o2.oncate2_code(+) '
             + '  and g.goodscode = ss.goodscode(+) '
             + '  and g.book_or_not = ''' + xBook_Or_Not + ''' '
             + '  and g.oncate1_code = ''' + Format('%2.2d', [Integer(cmbbx_cate1.Items.Objects[cmbbx_cate1.ItemIndex])]) + ''' '
             + 'order by oncate2_code, goodsname, pubname ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
        dtpFromDate.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount+3;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := inttostr(i);
          Cells[1, i+1] := fieldbyname('oncate2_name').asstring;
          Cells[2, i+1] := fieldbyname('goodsname').asstring;
          Cells[3, i+1] := fieldbyname('pubname').asstring;
          Floats[4,i+1] := fieldbyname('price').AsCurrency;
          Floats[5,i+1] := fieldbyname('sale_ea').AsCurrency;
          Floats[6,i+1] := fieldbyname('sale_price').AsCurrency;
          Floats[7,i+1] := fieldbyname('sale_cost').AsCurrency;
          Floats[8,i+1] := fieldbyname('stock_ea').AsCurrency;

          Cells[10,i+1] := fieldbyname('goodscode').asstring;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
        FloatingFooter.Invalidate;
      end;
      Application.ProcessMessages;
    end;
  finally
    Screen.Cursor := crDefault;
    //--grdMain.OnRowChanging(Self, 1, 2, Allow);
    grdMain.Row := 2;
    grdMain.SetFocus;
  end;
end;

procedure TBM153_1.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,2]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    for i := 2 to iRow do begin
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

    StringDS153_1.RangeEnd := reCount;
    StringDS153_1.RangeEndCount := iRow;
    Report153_1.ShowReport;
    //--Report153_1.PrepareReport();
    //--Report153_1.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM153_1.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,2]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    for i := 2 to iRow do begin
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

    StringDS153_1.RangeEnd := reCount;
    StringDS153_1.RangeEndCount := iRow;
    //--Report153_1.ShowReport;
    Report153_1.PrepareReport();
    Report153_1.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM153_1.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM153_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM153_1.FormCreate(Sender: TObject);
var
  i : integer;
begin
  //--grdMain.HideColumns(4, 10);

  for i := 0 to 4 do grdMain.MergeCells(i, 0, 1, 2);
  grdMain.MergeCells(5, 0, 3, 1);
  grdMain.Cells[5, 1] := '수량';
  grdMain.Cells[6, 1] := '판매금액';
  grdMain.Cells[7, 1] := '실판매액';
  grdMain.MergeCells(8, 0, 1, 2);
end;

procedure TBM153_1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM153_1.FormShow(Sender: TObject);
var
  i, nIndex : integer;
begin
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
  end;
  cmbbxBranch.ItemIndex := xBranchIndex;

  cmbbxKind.ItemIndex := StrToInt(xBook_Or_Not) - 1;

  nIndex := 0;
  SQLText := 'select oncate1_code, oncate1_name '
           + 'from onlinecategory1 '
           + 'where oncate_kind = ''' + xBook_Or_Not + ''' '
           + 'order by oncate1_code';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbx_cate1.Items.Clear;
    cmbbx_cate1.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      cmbbx_cate1.Items.AddObject(FieldByName('oncate1_name').AsString, TObject(FieldByName('oncate1_code').AsInteger));
      if FieldByName('oncate1_code').AsString = xCate1_Code then nIndex := i;
      Next;
    end;
    cmbbx_cate1.ItemIndex := nIndex;
  end;

  dtpFromDate.Date := StrToDate(xFromDate);
  dtpToDate.Date := StrToDate(xToDate);

  btnFind.OnClick(Self);
end;

procedure TBM153_1.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..8]) then HAlign := taRightJustify;
end;

procedure TBM153_1.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
//--var
  //--i : integer;
  //--xFromDate, xToDate : string;
begin
  {
  if (NewRow < 2) or (NewRow > grdMain.RowCount-2) then begin
    GridClear(grdDetail);
    grdDetail.RowCount := 3;
    Screen.Cursor := crSQLWait;
    Exit;
  end;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail);
  try
    SQLText := 'select bh.branchcode, bh.name as branchname, '
             + '  g.goodscode, g.name as goodsname, p.name as pubname, g.writer, g.price, '
             + '  nvl(s.sale_ea,0) as sale_ea, nvl(s.sale_price,0) as sale_price, '
             + '  nvl(s.sale_cost,0) as sale_cost, nvl(ss.sum1_ea,0) as stock_ea, nvl(s.bizname,'''') as bizname '
             + 'from (select branchcode, bizcode, bizname, sum(sale_ea) as sale_ea, sum(sale_price) as sale_price, sum(sale_cost) as sale_cost '
             + '      from (select s.branchcode, s.bizcode, b.name as bizname, '
             + '              s.ea as sale_ea, (s.ea * s.price) as sale_price, (s.ea * sdc_price) as sale_cost '
             + '            from (select * from salede union all select * from tsalede) s, biz b '
             + '            where s.branchcode <> ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '              and s.goodscode = ''' + grdMain.Cells[10, NewRow] + ''' '
             + '              and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '              and s.bizcode = b.bizcode '
             + '           ) '
             + '      group by branchcode, bizcode, bizname) s, branch bh, goods g, pub p, stock_summary ss '
             + 'where bh.branchcode = s.branchcode '
             + '  and g.pubcode = p.pubcode '
             + '  and bh.branchcode = ss.branchcode '
             + '  and g.goodscode = ss.goodscode '
             + '  and g.goodscode = ''' + grdMain.Cells[10, NewRow] + ''' '
             + '  and bh.branchcode <> ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + 'order by branchcode, branchname, goodsname, pubname, writer, bizname ';
    with dm1.OraQuery6, grdDetail do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Cells[0,  i] := IntToStr(i);
          Cells[1,  i] := FieldByName('branchname').AsString;
          Cells[2,  i] := FieldByName('goodsname').AsString;
          Cells[3,  i] := FieldByName('pubname').AsString;
          Cells[4,  i] := FieldByName('writer').AsString;
          Floats[5, i] := FieldByName('price').AsCurrency;
          Floats[6, i] := FieldByName('sale_ea').AsCurrency;
          Floats[7, i] := FieldByName('sale_price').AsCurrency;
          Floats[8, i] := FieldByName('sale_cost').AsCurrency;
          Floats[9, i] := FieldByName('stock_ea').AsCurrency;
          Cells[10, i] := FieldByName('bizname').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[6,RowCount-1] := ColumnSum(6, 1, RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
        Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
        FloatingFooter.Invalidate;
      end;
      Application.ProcessMessages;
    end;
  finally
    Screen.Cursor := crDefault;
    grdMain.SetFocus;
  end;
  }
end;

procedure TBM153_1.Report153_1GetValue(const VarName: string;
  var Value: Variant);
begin
  if CompareText(VarName, 'branch') = 0 then  Value := '지점명 : ' + cmbbxBranch.Text;
  if CompareText(VarName, 'kind1') = 0 then  Value := '분류명 : ' + cmbbx_cate1.Text;
  if CompareText(VarName, 'kind2') = 0 then  Value := '판매기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS153_1.RecNo];
  if CompareText(VarName, 'oncate2_name') = 0 then Value := StringArray[1][StringDS153_1.RecNo];
  //--if CompareText(VarName, 'oncate3_name') = 0 then Value := StringArray[2][StringDS153_1.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[3][StringDS153_1.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[4][StringDS153_1.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[5][StringDS153_1.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[6][StringDS153_1.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[7][StringDS153_1.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[8][StringDS153_1.RecNo];
  if CompareText(VarName, 'stock') = 0 then Value := StringArray[9][StringDS153_1.RecNo];
end;

end.
