unit uBM951;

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
  TBM951 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    btnExcel: TLMDButton;
    Label1: TLabel;
    BM142PopupMenu: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    N1: TMenuItem;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    Label15: TLabel;
    edtFindGoodsName: TEdit;
    Label3: TLabel;
    GroupBox1: TGroupBox;
    chkbxPubDate: TCheckBox;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label4: TLabel;
    GroupBox2: TGroupBox;
    chkbxOnCate: TCheckBox;
    combxOncate1: TComboBox;
    combxOncate2: TComboBox;
    Label6: TLabel;
    btnFind: TLMDButton;
    cmbbxBranch: TComboBox;
    N2: TMenuItem;
    mnuGoodsOrder: TMenuItem;
    chkbxStockZero: TCheckBox;
    chkbxSoldoutFlag: TCheckBox;
    chkbxFindKind: TCheckBox;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report951: TfrxReport;
    StringDS951: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    Label7: TLabel;
    Label8: TLabel;
    edtFindPubName: TEdit;
    cmbbxKind1: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure chkbxPubDateClick(Sender: TObject);
    procedure chkbxOnCateClick(Sender: TObject);
    procedure combxOncate1Change(Sender: TObject);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure cmbbxBranchChange(Sender: TObject);
    procedure mnuGoodsOrderClick(Sender: TObject);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnExcelClick(Sender: TObject);
    procedure Report951GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdMainCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    xOncateKind : string;
    StringArray : array of array of string;
    procedure GridPrint(xKind : integer);
    procedure InitDataFetch;
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM951: TBM951;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM161, uGoodsDetail;

procedure TBM951.chkbxOnCateClick(Sender: TObject);
var
  i : integer;
begin
  if chkbxOnCate.Checked then begin
    combxOncate1.Enabled := True;
    combxOncate2.Enabled := True;
    //--OnCate1
    SQLText := 'select * from onlinecategory1 '
             + 'where oncate_kind = ''1'' '
             + 'order by oncate1_code';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      First;
      combxOncate1.Clear;
      for i := 1 to RecordCount do begin
        combxOncate1.Items.AddObject(FieldByName('oncate1_name').AsString, TObject(FieldByName('oncate1_code').asInteger));
        Next;
      end;
      combxOncate1.ItemIndex := 0;
    end;

    //--OnCate2
    SQLText := 'select * from onlinecategory2 '
             + 'where oncate_kind = ''1'' '
             + '  and oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' '
             + 'order by oncate2_code';
    with dm1.OraQuery9 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      First;
      combxOncate2.Clear;
      combxOncate2.Items.AddObject('전체', TObject(0));
      for i := 1 to RecordCount do begin
        combxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').asInteger));
        Next;
      end;
      combxOncate2.ItemIndex := 0;
    end;
  end else begin
    combxOncate1.Clear;
    combxOncate2.Clear;
    combxOncate1.Enabled := False;
    combxOncate2.Enabled := False;
  end;
end;

procedure TBM951.chkbxPubDateClick(Sender: TObject);
begin
  if chkbxPubDate.Checked then begin
    dtpFromDate.Enabled := True;
    dtpToDate.Enabled := True;
    dtpFromDate.Date := Now()-7;
    dtpToDate.Date := Now();
  end else begin
    dtpFromDate.Enabled := False;
    dtpToDate.Enabled := False;
  end;
end;

procedure TBM951.cmbbxBranchChange(Sender: TObject);
begin
  if chkbxOnCate.Checked then begin
    chkbxOnCate.Checked := False;
    chkbxOnCate.Checked := True;
  end;
end;

procedure TBM951.combxOncate1Change(Sender: TObject);
var
  i : integer;
begin
  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + IntToStr(cmbbxBranch.ItemIndex) + ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' '
           + 'order by oncate2_code';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    combxOncate2.Clear;
    combxOncate2.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      combxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').asInteger));
      Next;
    end;
    combxOncate2.ItemIndex := 0;
  end;
end;

procedure TBM951.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..10] then Format.Format := '#,##0';
end;

procedure TBM951.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := False;
  if GridCol in [4..10] then ExportCellAsString := True;
end;

procedure TBM951.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM951.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '도서별재고현황');
  grdMain.SetFocus;
end;

procedure TBM951.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
  codeflag :Tcodeflag;
  xGoodsName, xBarcode, TrimMaskString1, TrimMaskString2 : string;
begin
  {
  if (Length(Trim(edtFindGoodsName.Text)) = 0) and (not chkbxPubDate.Checked) and (not chkbxOnCate.Checked) then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindGoodsName.SetFocus();
    Exit;
  end;
  }

  xBarcode := '';
  xGoodsName := '';
  xGoodsName := StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]);
  TrimMaskString1 := StringReplace(TrimMask(edtFindGoodsName.Text),'''','''''',[rfReplaceAll]);
  TrimMaskString2 := StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]);

  GridClear(grdMain);

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select g.goodscode, g.barcode, g.goodsname, g.pubname, g.writer, g.price, g.soldout_flag, '
             + ' sum(s.stock_ea) as stock_ea, sum(s.return_ea) as return_ea, sum(s.deli_ea) as deli_ea, '
             + ' sum(trunc(g.price * s.stock_ea * s.buy_rate * 0.01)) as stock_money '
             + 'from '
             + ' (select g.goodscode, g.barcode, g.name as goodsname, g.writer, g.price, '
             + '    g.soldout_flag, g.pub_date, g.reg_date, p.pubcode, p.name as pubname, '
             + '    g.oncate1_code, g.oncate2_code, g.book_or_not '
             + '  from goods g, pub p '
             + '  where g.pubcode = p.pubcode '
             + '    and p.name like ''%' + edtFindPubName.Text + '%'' ';
             {
    if Length(edtFindGoodsName.Text) > 13 then begin
    xBarcode := code_divergence(copy(edtFindGoodsName.Text, 1, 13), codeflag);
    case CodeFlag of
      cd_ERROR : begin
                  edtFindGoodsName.SetFocus;
                  Exit;
                 end;
      cd_INBOOK : SQLText := SQLText + ' and g.goodscode = ''' + barcode + ''' ';
      cd_MBOOKS : SQLText := SQLText + ' and g.barcode = ''' + barcode + ''' ';
      cd_NAME   : begin
                    SQLText := SQLText + ' and g.name like ''' + StringReplace(edtFindGoods.Text,'''','''''',[rfReplaceAll]) + '%'' ';
                  end;
      else
                  SQLText := SQLText + ' and g.barcode = ''' + barcode + ''' ';
    end;
  end else begin
    xGoodsName := StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]);

    TrimMaskString1 := StringReplace(TrimMask(edtFindGoodsName.Text),'''','''''',[rfReplaceAll]);
    TrimMaskString2 := StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]);
  end;
                }
    if chkbxFindKind.Checked then begin
      SQLText := SQLtext
             + '  and (replace(g.name,'' '','''') like ''%' + TrimMaskString1 + '%'' or g.name like ''%' + TrimMaskString2 + '%'') ';
    end else begin
      SQLText := SQLtext
             + '  and (replace(g.name,'' '','''') like ''' + TrimMaskString1 + '%'' or g.name like ''' + TrimMaskString2 + '%'') ';
    end;

    if chkbxSoldoutFlag.Checked then begin
      SQLText := SQLtext
             + '    and g.soldout_flag <> ''1'' ';
    end;
    if chkbxPubDate.Checked then begin
      SQLText := SQLtext
             + '    and g.pub_date between ''' + FormatDateTime('yyyymmdd', dtpFromDate.Date) + ''' and ''' + FormatDateTime('yyyymmdd', dtpToDate.Date) + ''' ';
    end;
    if chkbxOnCate.Checked then begin
      SQLText := SQLtext
             + '    and g.oncate1_code = ''' + Format('%2.2d', [Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])]) + ''' ';
      if combxOncate2.ItemIndex <> 0 then begin
        SQLText := SQLtext
             + '    and g.oncate2_code = ''' + Format('%2.2d', [Integer(combxOncate2.Items.Objects[combxOncate2.ItemIndex])]) + ''' ';
      end;
    end;
    SQLText := SQLtext
             + '    and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' '
             + ' ) g, '
             + ' onlinecategory1 o1, onlinecategory2 o2, '
             + ' (select s.goodscode, s.buy_rate, '
             + '    sum(s.commit_ea+s.sellout_ea+s.cashbuy_ea) as stock_ea, sum(s.return_ea) as return_ea, sum(s.deli_ea) as deli_ea '
             + '  from stock s, biz z '
             + '  where s.bizcode = z.bizcode '
             + '    and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '    and s.bizcode <> ''00000'' ';
    if chkbxStockZero.Checked then begin
      SQLtext := SQLText
             + '    and not (s.commit_ea = 0 and s.sellout_ea = 0 and s.cashbuy_ea = 0 and s.return_ea = 0 and s.deli_ea = 0) ';
    end;
    SQLtext := SQLText
             + '  group by s.goodscode, s.buy_rate) s '
             + 'where g.book_or_not = o1.oncate_kind(+) '
             + '  and g.oncate1_code = o1.oncate1_code(+) '
             + '  and g.book_or_not = o2.oncate_kind(+) '
             + '  and g.oncate1_code = o2.oncate1_code(+) '
             + '  and g.oncate2_code = o2.oncate2_code(+) '
             + '  and g.goodscode = s.goodscode '
             + 'group by g.goodscode, g.barcode, g.goodsname, g.pubname, g.writer, g.price, g.soldout_flag '
             + 'order by goodsname, pubname, writer, price desc ';
    //--ShowMessage(SQLText);
    Screen.Cursor := crSQLWait;
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        InitDataFetch;
      end else begin
        Screen.Cursor := crDefault;
        Application.MessageBox('조회하신 도서의 재고가 존재하지 않습니다.', '확인', MB_OK);
        edtFindGoodsName.SetFocus;
        Exit;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM951.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM951.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM951.edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM951.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM951.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(12, 25);
  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if i in [0..5, 10, 11] then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(6, 0, 4, 1);
    Cells[6, 1] := '재고수량';
    Cells[7, 1] := '반품예정';
    Cells[8, 1] := '납품예정';
    Cells[9, 1] := '합  계';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  SQLText := 'select * from branch_kind where kind = ''1'' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind1.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind1.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind1.ItemIndex := 0;
  end;
end;

procedure TBM951.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM951.FormShow(Sender: TObject);
begin
  edtFindGoodsName.Clear;
  chkbxFindKind.Checked := True;
  chkbxStockZero.Checked := True;
  chkbxSoldoutFlag.Checked := False;
  chkbxPubDate.Checked := False;
  dtpFromDate.Enabled := False;
  dtpToDate.Enabled := False;
  chkbxOnCate.Checked := False;
  combxOncate1.Clear;
  combxOncate2.Clear;
  edtFindGoodsName.SetFocus;
end;

procedure TBM951.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 1) and (ACol = 11) then begin
    grdMain.OnDblClickCell(Sender, ARow, ACol);
  end;
end;

procedure TBM951.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..9] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM951.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(12, 25);
    if ACol in [1..10] then SortSettings.Column := ACol;
    QSort;
    HideColumns(12, 25);
    AutoNumberCol(0);
  end;
end;

procedure TBM951.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdMain.Row := ARow;
  GoodsDetail := TGoodsDetail.Create(self);
  try
    GoodsDetail.xPublicModifyCheck := 'N';
    GoodsDetail.xPublicDetailGoodsCode := grdMain.Cells[17, ARow];
    GoodsDetail.ShowModal;
  finally
    GoodsDetail.Free;
  end;
end;

procedure TBM951.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 11]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..10]) then HAlign := taRightJustify;
end;

procedure TBM951.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  with grdMain do begin
    if (ARow > 1) and (Ints[19, ARow] <> 0) then begin
      AFont.Color := clRed;
    end else begin
      AFont.Color := clBlack;
    end;
    if (ARow > 1) and (ARow < grdMain.RowCount-1) and (ACol in [5, 8, 9]) then ABrush.Color := clInfoBk;
  end;
end;

procedure TBM951.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
     0..3 : AStyle := ssAlphabetic;
     4..9 : AStyle := ssFinancial;
       10 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM951.GridPrint(xKind: integer);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 14, iRow);
    for i := 1 to iRow do begin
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
      StringArray[11,aIndex] := Cells[11,i+1];
      StringArray[12,aIndex] := Cells[12,i+1];
      StringArray[13,aIndex] := Cells[13,i+1];
    end;

    StringDS951.RangeEnd := reCount;
    StringDS951.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report951.ShowReport;
    end else if xKind = 2 then begin
      Report951.PrepareReport();
      Report951.Print;
    end;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM951.InitDataFetch;
var
  i : integer;
begin
  with dm1.OraQuery1, grdMain do begin
    First;
    BeginUpdate;
    RowCount := RecordCount+3;
    for i := 1 to RecordCount do begin
      Cells[0,  i+1] := IntToStr(i);
      Cells[1,  i+1] := FieldByName('barcode').AsString;
      Cells[2,  i+1] := FieldByName('goodsname').AsString;
      Cells[3,  i+1] := FieldByName('pubname').AsString;
      Cells[4,  i+1] := FieldByName('writer').AsString;
      Floats[5, i+1] := FieldByName('price').AsCurrency;
      Floats[6, i+1] := FieldByName('stock_ea').AsCurrency;
      Floats[7, i+1] := FieldByName('return_ea').AsCurrency;
      Floats[8, i+1] := FieldByName('deli_ea').AsCurrency;
      Floats[9, i+1] := FieldByName('stock_ea').AsCurrency + FieldByName('return_ea').AsCurrency + FieldByName('deli_ea').AsCurrency;
      Floats[10,i+1] := FieldByName('stock_money').AsCurrency;
      AddButton(11, i+1, 30, 19, '상세', AdvGrid.haCenter, AdvGrid.vaCenter);

      //--Hide Column (Pub)
      Cells[17,i+1] := FieldByName('goodscode').AsString;
      Cells[19,i+1] := FieldByName('soldout_flag').AsString;
      Cells[20,i+1] := FieldByName('barcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1,  RowCount-1] := '도서종수 : ' + FormatFloat('#,##0', RecordCount);
    Floats[6, RowCount-1] := ColumnSum(6, 2, RowCount-2);
    Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
    Floats[8, RowCount-1] := ColumnSum(8, 2, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10,2, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 2;
    SetFocus;
  end;
end;

procedure TBM951.mnuGoodsOrderClick(Sender: TObject);
var
  iRow : integer;
begin
  iRow := grdMain.Row;
  BM161 := TBM161.Create(self);
  try
    BM161.FormStyle := fsNormal;
    BM161.Visible := False;
    BM161.edtFindPubName.Text := grdMain.Cells[2, iRow];
    BM161.edtFindGoodsName.Text := grdMain.Cells[1, iRow];
    BM161.ShowModal;
  finally
    BM161.free;
    grdMain.SetFocus;
  end;
end;

procedure TBM951.Report951GetValue(const VarName: string; var Value: Variant);
var
  xKind1, xKind2 : string;
begin
  if CompareText(VarName, 'title1') = 0 then Value := '도 서 별 재 고 현 황';
  xKind1 := '도서명 : ' + edtFindGoodsName.Text;
  if chkbxFindKind.Checked then xKind1 := xKind1 + ' (중간어검색)';
  if CompareText(VarName, 'kind1') = 0 then Value := xKind1;
  xKind2 := '';
  if chkbxPubDate.Checked then xKind2 := xKind2 + '신간일자 : ' + DateToStr(dtpFromDate.Date) + ' ~ ' + DateToStr(dtpToDate.Date) + '  ';
  if chkbxOnCate.Checked then xKind2 := xKind2 + '내용분류 : ' + combxOncate1.Text + ' > ' + combxOncate2.Text;
  if CompareText(VarName, 'kind2') = 0 then Value := xKind2;
  if CompareText(VarName, 'branchname') = 0 then Value := MainForm.UserBranchName;
  if CompareText(VarName, 'printdate') = 0 then Value := HFormatDate(Now());

  if CompareText(VarName, 'head1') = 0 then Value := grdMain.Cells[5, 0];
  if CompareText(VarName, 'head2') = 0 then Value := grdMain.Cells[9, 0];
  if CompareText(VarName, 'head3') = 0 then Value := grdMain.Cells[10,0];
  if CompareText(VarName, 'head4') = 0 then Value := grdMain.Cells[11,0];
  if CompareText(VarName, 'head5') = 0 then Value := grdMain.Cells[12,0];
  if CompareText(VarName, 'head6') = 0 then Value := grdMain.Cells[13,0];

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS951.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[1][StringDS951.RecNo];
  if CompareText(VarName, 'pname') = 0 then Value := StringArray[2][StringDS951.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS951.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS951.RecNo];
  if CompareText(VarName, 'stock1') = 0 then Value := StringArray[5][StringDS951.RecNo];
  if CompareText(VarName, 'stock2') = 0 then Value := StringArray[6][StringDS951.RecNo];
  if CompareText(VarName, 'stock3') = 0 then Value := StringArray[7][StringDS951.RecNo];
  if CompareText(VarName, 'stock4') = 0 then Value := StringArray[8][StringDS951.RecNo];
  if CompareText(VarName, 'stock5') = 0 then Value := StringArray[9][StringDS951.RecNo];
  if CompareText(VarName, 'stock6') = 0 then Value := StringArray[10][StringDS951.RecNo];
  if CompareText(VarName, 'stock7') = 0 then Value := StringArray[11][StringDS951.RecNo];
  if CompareText(VarName, 'stock8') = 0 then Value := StringArray[12][StringDS951.RecNo];
  if CompareText(VarName, 'stock9') = 0 then Value := StringArray[13][StringDS951.RecNo];
end;

procedure TBM951.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
