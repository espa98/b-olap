unit uBM952_1;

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
  TBM952_1 = class(TForm)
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
    Label3: TLabel;
    btnFind: TLMDButton;
    cmbbxBranch: TComboBox;
    N2: TMenuItem;
    mnuGoodsOrder: TMenuItem;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report951: TfrxReport;
    StringDS951: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    Label7: TLabel;
    Label8: TLabel;
    edtFindBizName: TEdit;
    chkbxStockZero: TCheckBox;
    chkbxSoldoutFlag: TCheckBox;
    edtFindBizCode: TEdit;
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
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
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
    PublicBranch, PublicKind, PublicBizCode, PublicBizName : string;
  end;

var
  BM952_1: TBM952_1;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM161, uGoodsDetail;

procedure TBM952_1.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [5..10] then Format.Format := '#,##0';
end;

procedure TBM952_1.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..4, 11..13] then ExportCellAsString := True;
  if GridCol in [5..10] then ExportCellAsString := False;
end;

procedure TBM952_1.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM952_1.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '재고현황 ' + edtFindBizName.Text);
  grdMain.SetFocus;
end;

procedure TBM952_1.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
begin
  GridClear(grdMain);

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select g.goodscode, g.barcode, g.goodsname, g.pubname, g.writer, g.price, g.soldout_flag, '
             + ' g.last_saledate, l.section_code, l.section_name, l.stand_info, '
             + ' sum(s.stock_ea) as stock_ea, sum(s.return_ea) as return_ea, sum(s.deli_ea) as deli_ea, '
             + ' sum(trunc(g.price * s.stock_ea * s.buy_rate * 0.01)) as stock_money '
             + 'from '
             + ' (select g.goodscode, g.barcode, g.name as goodsname, g.writer, g.price, '
             + '    g.soldout_flag, g.pub_date, g.reg_date, p.pubcode, p.name as pubname, '
             + '    g.oncate1_code, g.oncate2_code, g.book_or_not, nvl(sm.last_saledate,'''') as last_saledate '
             + '  from goods g, pub p, '
             + '    (select * from stockmanage where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''') sm ';
    if cmbbxKind1.ItemIndex = 0 then begin
      SQLtext := SQLText
             + '     where g.pubcode = p.pubcode '
             + '       and g.goodscode = sm.goodscode(+) ';
    end else begin
      SQLtext := SQLText
             + '     where g.pubcode = p.pubcode '
             + '       and g.goodscode = sm.goodscode(+) '
             + '       and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    SQLtext := SQLText
             + ' ) g, onlinecategory1 o1, onlinecategory2 o2, '
             + ' (select goodscode, buy_rate, '
             + '    sum(commit_ea+sellout_ea+cashbuy_ea) as stock_ea, sum(return_ea) as return_ea, sum(deli_ea) as deli_ea '
             + '  from stock '
             + '  where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '    and bizcode = ''' + edtFindBizCode.Text + ''' ';
    if chkbxStockZero.Checked then begin
      SQLtext := SQLText
             + '    and not (commit_ea = 0 and sellout_ea = 0 and cashbuy_ea = 0 and return_ea = 0 and deli_ea = 0) ';
    end;
    SQLtext := SQLText
             + '  group by goodscode, buy_rate) s, '
             + ' (select lg.goodscode, lb.section_code, lb.section_name, lb.stand_info '
             + '  from locate_goods lg, locate_base lb '
             + '  where lg.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '    and lg.branchcode = lb.branchcode '
             + '    and lg.locate1_code = lb.locate_code) l '
             + 'where g.book_or_not = o1.oncate_kind(+) '
             + '  and g.oncate1_code = o1.oncate1_code(+) '
             + '  and g.book_or_not = o2.oncate_kind(+) '
             + '  and g.oncate1_code = o2.oncate1_code(+) '
             + '  and g.oncate2_code = o2.oncate2_code(+) '
             + '  and g.goodscode = l.goodscode(+) '
             + '  and g.goodscode = s.goodscode ';
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLtext := SQLText
             + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    SQLtext := SQLText
             + 'group by g.goodscode, g.barcode, g.goodsname, g.pubname, g.writer, g.price, g.soldout_flag, '
             + '         g.last_saledate, l.section_code, l.section_name, l.stand_info '
             + 'order by goodsname, pubname, writer, price desc ';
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
        edtFindBizName.SetFocus;
        Exit;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM952_1.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM952_1.btnPrintClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM952_1.edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM952_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM952_1.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(14, 20);
  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if i in [0..5, 10, 11..13] then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(6, 0, 4, 1);
    Cells[6, 1] := '재고수량';
    Cells[7, 1] := '반품예정';
    Cells[8, 1] := '납품예정';
    Cells[9, 1] := '합  계';
  end;
end;

procedure TBM952_1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM952_1.FormShow(Sender: TObject);
var
  i, nIndex : integer;
begin
  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if PublicBranch <> '' then begin
      if MainForm.AccessBranch[i] = PublicBranch then nIndex := i;
    end else begin
      if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
    end;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  nIndex := 0;
  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind1.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxKind1.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      if FieldByName('kind').AsString = PublicKind then nIndex := i;
      Next;
    end;
    cmbbxKind1.ItemIndex := nIndex;
  end;

  edtFindBizName.Text := PublicBizName;
  edtFindBizCode.Text := PublicBizCode;
  chkbxStockZero.Checked := True;
  chkbxSoldoutFlag.Checked := False;
  btnFind.OnClick(Self);
end;

procedure TBM952_1.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 1) and (ACol = 13) then begin
    grdMain.OnDblClickCell(Sender, ARow, ACol);
  end;
end;

procedure TBM952_1.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..12] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM952_1.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(14, 20);
    if ACol in [1..12] then SortSettings.Column := ACol;
    QSort;
    HideColumns(14, 20);
    AutoNumberCol(0);
  end;
end;

procedure TBM952_1.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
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

procedure TBM952_1.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 1, 11, 13]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [5..10]) then HAlign := taRightJustify;
end;

procedure TBM952_1.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  with grdMain do begin
    if (ARow > 1) and (Ints[19, ARow] <> 0) then begin
      AFont.Color := clRed;
    end else begin
      AFont.Color := clBlack;
    end;
    if (ARow > 1) and (ARow < grdMain.RowCount-1) and (ACol in [6, 9, 10]) then ABrush.Color := clInfoBk;
  end;
end;

procedure TBM952_1.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
      0..4 : AStyle := ssAlphabetic;
     5..10 : AStyle := ssFinancial;
    11..13 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM952_1.GridPrint(xKind: integer);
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

procedure TBM952_1.InitDataFetch;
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
      if FieldByName('last_saledate').AsString = '' then begin
        Cells[11, i+1] := FieldByName('last_saledate').AsString;
      end else begin
        Cells[11, i+1] := Copy(FieldByName('last_saledate').AsString,1,4) + '-'
                        + Copy(FieldByName('last_saledate').AsString,5,2) + '-'
                        + Copy(FieldByName('last_saledate').AsString,7,2);
      end;
      Cells[12, i+1] := Trim(FieldByName('section_code').AsString) + ' '
                      + Trim(FieldByName('section_name').AsString) + ' '
                      + Trim(FieldByName('stand_info').AsString);
      AddButton(13, i+1, 30, 19, '상세', AdvGrid.haCenter, AdvGrid.vaCenter);

      //--Hide Column (Pub)
      Cells[17,i+1] := FieldByName('goodscode').AsString;
      Cells[19,i+1] := FieldByName('soldout_flag').AsString;
      Cells[20,i+1] := FieldByName('barcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[2,  RowCount-1] := '도서종수 : ' + FormatFloat('#,##0', RecordCount);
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

procedure TBM952_1.mnuGoodsOrderClick(Sender: TObject);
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

procedure TBM952_1.Report951GetValue(const VarName: string; var Value: Variant);
var
  xKind1, xKind2 : string;
begin
  if CompareText(VarName, 'title1') = 0 then Value := '도 서 별 재 고 현 황';
  xKind1 := ''; //--'도서명 : ' + edtFindGoodsName.Text;
  xKind1 := ''; //--xKind1 + ' (중간어검색)';
  if CompareText(VarName, 'kind1') = 0 then Value := xKind1;
  xKind2 := '';
  xKind2 := '';  //--xKind2 + '신간일자 : ' + DateToStr(dtpFromDate.Date) + ' ~ ' + DateToStr(dtpToDate.Date) + '  ';
  xKind2 := '';  //--xKind2 + '내용분류 : ' + combxOncate1.Text + ' > ' + combxOncate2.Text;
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

procedure TBM952_1.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
