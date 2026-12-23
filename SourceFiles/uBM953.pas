unit uBM953;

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
  TBM953 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    Label15: TLabel;
    edtFindPubName: TEdit;
    btnFind: TLMDButton;
    chkbxStockZero: TCheckBox;
    Label4: TLabel;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    Report953: TfrxReport;
    StringDS953: TfrxUserDataSet;
    Label7: TLabel;
    cmbbxBranch: TComboBox;
    btnDetail: TLMDButton;
    cmbbxKind1: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnExcelClick(Sender: TObject);
    procedure grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdExcelIsFixedCell(Sender: TObject; ARow, ACol: Integer;
      var IsFixed: Boolean);
    procedure Report953GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure grdMainCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure btnDetailClick(Sender: TObject);
    procedure grdMainDblClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    aPage : integer;
    stock1, stock2, stock3, stock4, stock5, stock6, stock7, stock8, stock9 : Currency;
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    procedure GridPrint(xKind : integer);
    procedure InitDataFetch;
    procedure DetailDataFetch(iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM953: TBM953;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM161, uGoodsDetail, uBM953_1;

procedure TBM953.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [3..12] then Format.Format := '#,##0';
end;

procedure TBM953.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..2] then ExportCellAsString := True;
  if GridCol in [3..12] then ExportCellAsString := False;
end;

procedure TBM953.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM953.btnDetailClick(Sender: TObject);
var
  ARow : integer;
begin
  ARow := grdMain.Row;
  BM953_1 := TBM953_1.Create(Self);
  try
    BM953_1.PublicBranch := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM953_1.PublicKind := IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex]));
    BM953_1.PublicPubCode := grdMain.Cells[2, ARow];
    BM953_1.PublicPubName := grdMain.Cells[1, ARow];
    BM953_1.ShowModal;
  finally
    BM953_1.Free;
  end;
end;

procedure TBM953.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM953.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
begin
  GridClear(grdMain);

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select p.pubcode, p.name as pubname, '
             + '  s.commit_ea, s.sellout_ea, s.cashbuy_ea, s.return_ea, s.deli_ea, '
             + '  s.commit_money, s.sellout_money, s.cashbuy_money '
             + 'from pub p, '
             + ' (select g.pubcode, '
             + '    sum(s.commit_ea) as commit_ea, sum(s.sellout_ea) as sellout_ea, sum(s.cashbuy_ea) as cashbuy_ea, '
             + '    sum(s.return_ea) as return_ea, sum(s.deli_ea) as deli_ea, '
             + '    sum(trunc(g.price * s.commit_ea * s.buy_rate * 0.01)) as commit_money, '
             + '    sum(trunc(g.price * s.sellout_ea * s.buy_rate * 0.01)) as sellout_money, '
             + '    sum(trunc(g.price * s.cashbuy_ea * s.buy_rate * 0.01)) as cashbuy_money '
             + '  from stock s, goods g '
             + '  where s.goodscode = g.goodscode '
             + '    and s.bizcode <> ''00000'' ';
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText := SQLText
              + '   and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + '    and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    if chkbxStockZero.Checked then begin
      SQLtext := SQLText
             + '    and not (commit_ea = 0 and sellout_ea = 0 and cashbuy_ea = 0 and return_ea = 0 and deli_ea = 0) ';
    end;
    SQLtext := SQLText
             + '  group by g.pubcode) s '
             + 'where p.pubcode = s.pubcode '
             +'   and p.name like ''%' + edtFindPubName.Text + '%'' '
             + 'order by pubname, p.pubcode ';
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        InitDataFetch;
      end else begin
        Screen.Cursor := crDefault;
        Application.MessageBox('조회하신 출판사의 재고가 존재하지 않습니다.', '확인', MB_OK);
        edtFindPubName.SetFocus;
        Exit;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    //--grdMain.OnRowChanging(grdMain, 0, 2, Allow);
  end;
end;

procedure TBM953.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM953.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM953.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM953.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM953.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(13, 25);
  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if i in [0..2] then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(3, 0, 6, 1);
    Cells[3, 1] := '위탁수량';
    Cells[4, 1] := '매절예정';
    Cells[5, 1] := '현매예정';
    Cells[6, 1] := '반품예정';
    Cells[7, 1] := '납품예정';
    Cells[8, 1] := '합    계';
    MergeCells(9, 0, 4, 1);
    Cells[9, 1] := '위탁금액';
    Cells[10,1] := '매절금액';
    Cells[11,1] := '현매금액';
    Cells[12,1] := '합    계';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  SQLText := 'select * from branch_kind order by kind ';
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
    cmbbxKind1.ItemIndex := 1;
  end;
end;

procedure TBM953.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM953.FormShow(Sender: TObject);
begin
  chkbxStockZero.Checked := True;
  edtFindPubName.Clear;
  edtFindPubName.SetFocus;
end;

procedure TBM953.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1, 4, 5]) then HAlign := taCenter;
  if (ARow = 2) and (ACol = 1) then HAlign := taCenter;
  if (ARow = 2) and (ACol in [2..10]) then HAlign := taRightJustify;
  if (ARow > 5) and (ACol in [0, 14]) then HAlign := taCenter;
  if (ARow > 5) and (ACol in [4..13]) then HAlign := taRightJustify;
end;

procedure TBM953.grdExcelIsFixedCell(Sender: TObject; ARow, ACol: Integer;
  var IsFixed: Boolean);
begin
  if (ARow = 4) or (ARow = 5) then IsFixed := True;
end;

procedure TBM953.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..12] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM953.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(13, 20);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(13, 20);
    AutoNumberCol(0);
  end;
end;

procedure TBM953.grdMainDblClick(Sender: TObject);
begin
  btnDetail.OnClick(Self);
end;

procedure TBM953.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 2]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..12]) then HAlign := taRightJustify;
end;

procedure TBM953.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 1) and (ARow < grdMain.RowCount-1) and (ACol in [3, 8, 12]) then ABrush.Color := clInfoBk;
end;

procedure TBM953.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..2 : AStyle := ssAlphabetic;
    3..12 : AStyle := ssFinancial;
  end;
end;

procedure TBM953.GridPrint(xKind: integer);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  {
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  stock1 := 0;
  stock2 := 0;
  stock3 := 0;
  stock4 := 0;
  stock5 := 0;
  stock6 := 0;
  stock7 := 0;
  stock8 := 0;
  stock9 := 0;

  with grdDetail do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 24) + 1;
    SetLength(StringArray, 14, iRow);
    SetLength(SummaryArray, 9, iSumRow);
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
      StringArray[11,aIndex] := Cells[11,i+1];
      StringArray[12,aIndex] := Cells[12,i+1];
      StringArray[13,aIndex] := Cells[13,i+1];

      stock1 := stock1 + Floats[5, i+1];
      stock2 := stock2 + Floats[6, i+1];
      stock3 := stock3 + Floats[7, i+1];
      stock4 := stock4 + Floats[8, i+1];
      stock5 := stock5 + Floats[9, i+1];
      stock6 := stock6 + Floats[10,i+1];
      stock7 := stock7 + Floats[11,i+1];
      stock8 := stock8 + Floats[12,i+1];
      stock9 := stock9 + Floats[13,i+1];
      if (i mod 24) = 0 then begin
        SummaryArray[0, aSummary] := stock1;
        SummaryArray[1, aSummary] := stock2;
        SummaryArray[2, aSummary] := stock3;
        SummaryArray[3, aSummary] := stock4;
        SummaryArray[4, aSummary] := stock5;
        SummaryArray[5, aSummary] := stock6;
        SummaryArray[6, aSummary] := stock7;
        SummaryArray[7, aSummary] := stock8;
        SummaryArray[8, aSummary] := stock9;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := stock1;
      SummaryArray[1, aSummary] := stock2;
      SummaryArray[2, aSummary] := stock3;
      SummaryArray[3, aSummary] := stock4;
      SummaryArray[4, aSummary] := stock5;
      SummaryArray[5, aSummary] := stock6;
      SummaryArray[6, aSummary] := stock7;
      SummaryArray[7, aSummary] := stock8;
      SummaryArray[8, aSummary] := stock9;
    end;

    StringDS953.RangeEnd := reCount;
    StringDS953.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report953.ShowReport;
    end else if xKind = 2 then begin
      Report953.PrepareReport();
      Report953.Print;
    end;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
  }
end;

procedure TBM953.InitDataFetch;
var
  i : integer;
begin
  with dm1.OraQuery1, grdMain do begin
    First;
    BeginUpdate;
    RowCount := RecordCount+3;
    for i := 1 to RecordCount do begin
      Cells[0,  i+1] := IntToStr(i);
      Cells[1,  i+1] := FieldByName('pubname').AsString;
      Cells[2,  i+1] := FieldByName('pubcode').AsString;
      Floats[3, i+1] := FieldByName('commit_ea').AsCurrency;
      Floats[4, i+1] := FieldByName('sellout_ea').AsCurrency;
      Floats[5, i+1] := FieldByName('cashbuy_ea').AsCurrency;
      Floats[6, i+1] := FieldByName('return_ea').AsCurrency;
      Floats[7, i+1] := FieldByName('deli_ea').AsCurrency;
      Floats[8, i+1] := FieldByName('commit_ea').AsCurrency + FieldByName('sellout_ea').AsCurrency + FieldByName('cashbuy_ea').AsCurrency
                      + FieldByName('return_ea').AsCurrency + FieldByName('deli_ea').AsCurrency;
      Floats[9, i+1] := FieldByName('commit_money').AsCurrency;
      Floats[10,i+1] := FieldByName('sellout_money').AsCurrency;
      Floats[11,i+1] := FieldByName('cashbuy_money').AsCurrency;
      Floats[12,i+1] := FieldByName('commit_money').AsCurrency + FieldByName('sellout_money').AsCurrency + FieldByName('cashbuy_money').AsCurrency;

      //--Hide Column (Pub)
      Cells[17,i+1] := FieldByName('pubcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[0,  RowCount-1] := '';
    Cells[1,  RowCount-1] := '출판사수 : ' + FormatFloat('#,##0', RecordCount);
    for i := 3 to 12 do Floats[i, RowCount-1] := ColumnSum(i,  2, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 2;
    grdMain.SetFocus;
  end;
end;

procedure TBM953.Report953GetValue(const VarName: string; var Value: Variant);
begin
  {
  if CompareText(VarName, 'title1') = 0 then Value := '출 판 사 별 재 고 현 황';
  if CompareText(VarName, 'kind1') = 0 then Value := '출판사명 : ' + grdMain.Cells[1, grdMain.Row];
  if CompareText(VarName, 'kind2') = 0 then Value := '재고수량 : ' + grdMain.Cells[3, grdMain.Row] + '   '
                                                   + '반품예정 : ' + grdMain.Cells[4, grdMain.Row] + '   '
                                                   + '납품예정 : ' + grdMain.Cells[5, grdMain.Row] + '   '
                                                   + '재고합계 : ' + grdMain.Cells[6, grdMain.Row];
  if CompareText(VarName, 'branchname') = 0 then Value := MainForm.UserBranchName;
  if CompareText(VarName, 'printdate') = 0 then Value := HFormatDate(Now());

  if CompareText(VarName, 'head1') = 0 then Value := grdDetail.Cells[5, 0];
  if CompareText(VarName, 'head2') = 0 then Value := grdDetail.Cells[9, 0];
  if CompareText(VarName, 'head3') = 0 then Value := grdDetail.Cells[10,0];
  if CompareText(VarName, 'head4') = 0 then Value := grdDetail.Cells[11,0];
  if CompareText(VarName, 'head5') = 0 then Value := grdDetail.Cells[12,0];
  if CompareText(VarName, 'head6') = 0 then Value := grdDetail.Cells[13,0];

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS953.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[1][StringDS953.RecNo];
  if CompareText(VarName, 'pname') = 0 then Value := StringArray[2][StringDS953.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS953.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS953.RecNo];
  if CompareText(VarName, 'stock1') = 0 then Value := StringArray[5][StringDS953.RecNo];
  if CompareText(VarName, 'stock2') = 0 then Value := StringArray[6][StringDS953.RecNo];
  if CompareText(VarName, 'stock3') = 0 then Value := StringArray[7][StringDS953.RecNo];
  if CompareText(VarName, 'stock4') = 0 then Value := StringArray[8][StringDS953.RecNo];
  if CompareText(VarName, 'stock5') = 0 then Value := StringArray[9][StringDS953.RecNo];
  if CompareText(VarName, 'stock6') = 0 then Value := StringArray[10][StringDS953.RecNo];
  if CompareText(VarName, 'stock7') = 0 then Value := StringArray[11][StringDS953.RecNo];
  if CompareText(VarName, 'stock8') = 0 then Value := StringArray[12][StringDS953.RecNo];
  if CompareText(VarName, 'stock9') = 0 then Value := StringArray[13][StringDS953.RecNo];

  if CompareText(VarName, 'sstock1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'sstock2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'sstock3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'sstock4') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'sstock5') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[4][aPage]));
  if CompareText(VarName, 'sstock6') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[5][aPage]));
  if CompareText(VarName, 'sstock7') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[6][aPage]));
  if CompareText(VarName, 'sstock8') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[7][aPage]));
  if CompareText(VarName, 'sstock9') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[8][aPage]));
    Inc(aPage);
  end;
  }
end;

procedure TBM953.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM953.DetailDataFetch(iRow: Integer);
var
  i : integer;
  xStock1, xStock2, xStock3, xStock4, xStock5, xStock6, xReturn1, xDeli1 : Extended;
begin
  {
  GridClear(grdDetail);
  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.writer, g.price, g.soldout_flag, '
           + '  g.pub_date, g.reg_date, g.pubcode, p.name as pubname, g.book_or_not, '
           + '  s.stock_ea201, s.stock_ea202, s.stock_ea203, s.stock_ea205, s.stock_ea206, '
           + '  s.stock_ea207, s.stock_ea208, s.stock_ea209, s.stock_ea210, '
           + '  s.return_ea201, s.return_ea202, s.return_ea203, s.return_ea205, s.return_ea206, '
           + '  s.return_ea207, s.return_ea208, s.return_ea209, s.return_ea210, '
           + '  s.deli_ea201, s.deli_ea202, s.deli_ea203, s.deli_ea205, s.deli_ea206, '
           + '  s.deli_ea207, s.deli_ea208, s.deli_ea209, s.deli_ea210 '
           + 'from goods g, pub p, '
           + ' (select s.goodscode, '
           + '   nvl(sum(decode(s.branchcode, ''201'', s.commit_ea+s.cashbuy_ea)),0) as stock_ea201, '
           + '   nvl(sum(decode(s.branchcode, ''201'', s.return_ea)),0) as return_ea201, '
           + '   nvl(sum(decode(s.branchcode, ''201'', s.deli_ea)),0) as deli_ea201, '
           + '   nvl(sum(decode(s.branchcode, ''202'', s.commit_ea+s.cashbuy_ea)),0) as stock_ea202, '
           + '   nvl(sum(decode(s.branchcode, ''202'', s.return_ea)),0) as return_ea202, '
           + '   nvl(sum(decode(s.branchcode, ''202'', s.deli_ea)),0) as deli_ea202, '
           + '   nvl(sum(decode(s.branchcode, ''203'', s.commit_ea+s.cashbuy_ea)),0) as stock_ea203, '
           + '   nvl(sum(decode(s.branchcode, ''203'', s.return_ea)),0) as return_ea203, '
           + '   nvl(sum(decode(s.branchcode, ''203'', s.deli_ea)),0) as deli_ea203, '
           + '   nvl(sum(decode(s.branchcode, ''205'', s.commit_ea+s.cashbuy_ea)),0) as stock_ea205, '
           + '   nvl(sum(decode(s.branchcode, ''205'', s.return_ea)),0) as return_ea205, '
           + '   nvl(sum(decode(s.branchcode, ''205'', s.deli_ea)),0) as deli_ea205, '
           + '   nvl(sum(decode(s.branchcode, ''206'', s.commit_ea+s.cashbuy_ea)),0) as stock_ea206, '
           + '   nvl(sum(decode(s.branchcode, ''206'', s.return_ea)),0) as return_ea206, '
           + '   nvl(sum(decode(s.branchcode, ''206'', s.deli_ea)),0) as deli_ea206, '
           + '   nvl(sum(decode(s.branchcode, ''207'', s.commit_ea+s.cashbuy_ea)),0) as stock_ea207, '
           + '   nvl(sum(decode(s.branchcode, ''207'', s.return_ea)),0) as return_ea207, '
           + '   nvl(sum(decode(s.branchcode, ''207'', s.deli_ea)),0) as deli_ea207, '
           + '   nvl(sum(decode(s.branchcode, ''208'', s.commit_ea+s.cashbuy_ea)),0) as stock_ea208, '
           + '   nvl(sum(decode(s.branchcode, ''208'', s.return_ea)),0) as return_ea208, '
           + '   nvl(sum(decode(s.branchcode, ''208'', s.deli_ea)),0) as deli_ea208, '
           + '   nvl(sum(decode(s.branchcode, ''209'', s.commit_ea+s.cashbuy_ea)),0) as stock_ea209, '
           + '   nvl(sum(decode(s.branchcode, ''209'', s.return_ea)),0) as return_ea209, '
           + '   nvl(sum(decode(s.branchcode, ''209'', s.deli_ea)),0) as deli_ea209, '
           + '   nvl(sum(decode(s.branchcode, ''210'', s.commit_ea+s.cashbuy_ea)),0) as stock_ea210, '
           + '   nvl(sum(decode(s.branchcode, ''210'', s.return_ea)),0) as return_ea210, '
           + '   nvl(sum(decode(s.branchcode, ''210'', s.deli_ea)),0) as deli_ea210 '
           + ' from stock s, goods g '
           + ' where g.pubcode = ''' + grdMain.Cells[17, iRow] + ''' '
           + '   and g.goodscode = s.goodscode '
           + '   and (s.commit_ea+s.cashbuy_ea+s.return_ea+s.deli_ea) <> 0 '
           + ' group by s.goodscode) s '
           + 'where g.goodscode = s.goodscode '
           + '  and g.pubcode = p.pubcode '
           + 'order by goodsname, pubname, writer, price desc ';
  with dm1.OraQuery5, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      First;
      BeginUpdate;
      RowCount := RecordCount+2;
      for i := 1 to RecordCount do begin

        if MainForm.UserBranchCode = '201' then begin
          xStock1 := FieldByName('stock_ea201').AsCurrency;
          xReturn1 := FieldByName('return_ea201').AsCurrency;
          xDeli1 := FieldByName('deli_ea201').AsCurrency;
          xStock2 := FieldByName('stock_ea202').AsCurrency + FieldByName('return_ea202').AsCurrency + FieldByName('deli_ea202').AsCurrency
                   + FieldByName('stock_ea205').AsCurrency + FieldByName('return_ea205').AsCurrency + FieldByName('deli_ea205').AsCurrency;
          xStock3 := FieldByName('stock_ea203').AsCurrency + FieldByName('return_ea203').AsCurrency + FieldByName('deli_ea203').AsCurrency;
          xStock4 := FieldByName('stock_ea206').AsCurrency + FieldByName('return_ea206').AsCurrency + FieldByName('deli_ea206').AsCurrency
                   + FieldByName('stock_ea207').AsCurrency + FieldByName('return_ea207').AsCurrency + FieldByName('deli_ea207').AsCurrency;
          xStock5 := FieldByName('stock_ea208').AsCurrency + FieldByName('return_ea208').AsCurrency + FieldByName('deli_ea208').AsCurrency
                   + FieldByName('stock_ea209').AsCurrency + FieldByName('return_ea209').AsCurrency + FieldByName('deli_ea209').AsCurrency;
          xStock6 := FieldByName('stock_ea210').AsCurrency + FieldByName('return_ea210').AsCurrency + FieldByName('deli_ea210').AsCurrency;
        end;
        if (MainForm.UserBranchCode = '202') or (MainForm.UserBranchCode = '205') then begin
          xStock1 := FieldByName('stock_ea202').AsCurrency + FieldByName('stock_ea205').AsCurrency;
          xReturn1 := FieldByName('return_ea202').AsCurrency + FieldByName('return_ea205').AsCurrency;
          xDeli1 := FieldByName('deli_ea202').AsCurrency + FieldByName('deli_ea205').AsCurrency;
          xStock2 := FieldByName('stock_ea201').AsCurrency + FieldByName('return_ea201').AsCurrency + FieldByName('deli_ea201').AsCurrency;
          xStock3 := FieldByName('stock_ea203').AsCurrency + FieldByName('return_ea203').AsCurrency + FieldByName('deli_ea203').AsCurrency;
          xStock4 := FieldByName('stock_ea206').AsCurrency + FieldByName('return_ea206').AsCurrency + FieldByName('deli_ea206').AsCurrency
                   + FieldByName('stock_ea207').AsCurrency + FieldByName('return_ea207').AsCurrency + FieldByName('deli_ea207').AsCurrency;
          xStock5 := FieldByName('stock_ea208').AsCurrency + FieldByName('return_ea208').AsCurrency + FieldByName('deli_ea208').AsCurrency
                   + FieldByName('stock_ea209').AsCurrency + FieldByName('return_ea209').AsCurrency + FieldByName('deli_ea209').AsCurrency;
          xStock6 := FieldByName('stock_ea210').AsCurrency + FieldByName('return_ea210').AsCurrency + FieldByName('deli_ea210').AsCurrency;
        end;
        if MainForm.UserBranchCode = '203' then begin
          xStock1 := FieldByName('stock_ea203').AsCurrency;
          xReturn1 := FieldByName('return_ea203').AsCurrency;
          xDeli1 := FieldByName('deli_ea203').AsCurrency;
          xStock2 := FieldByName('stock_ea201').AsCurrency + FieldByName('return_ea201').AsCurrency + FieldByName('deli_ea201').AsCurrency;
          xStock3 := FieldByName('stock_ea202').AsCurrency + FieldByName('return_ea202').AsCurrency + FieldByName('deli_ea202').AsCurrency
                   + FieldByName('stock_ea205').AsCurrency + FieldByName('return_ea205').AsCurrency + FieldByName('deli_ea205').AsCurrency;
          xStock4 := FieldByName('stock_ea206').AsCurrency + FieldByName('return_ea206').AsCurrency + FieldByName('deli_ea206').AsCurrency
                   + FieldByName('stock_ea207').AsCurrency + FieldByName('return_ea207').AsCurrency + FieldByName('deli_ea207').AsCurrency;
          xStock5 := FieldByName('stock_ea208').AsCurrency + FieldByName('return_ea208').AsCurrency + FieldByName('deli_ea208').AsCurrency
                   + FieldByName('stock_ea209').AsCurrency + FieldByName('return_ea209').AsCurrency + FieldByName('deli_ea209').AsCurrency;
          xStock6 := FieldByName('stock_ea210').AsCurrency + FieldByName('return_ea210').AsCurrency + FieldByName('deli_ea210').AsCurrency;
        end;
        if (MainForm.UserBranchCode = '206') or (MainForm.UserBranchCode = '207') then begin
          xStock1 := FieldByName('stock_ea206').AsCurrency + FieldByName('stock_ea207').AsCurrency;
          xReturn1 := FieldByName('return_ea206').AsCurrency + FieldByName('return_ea207').AsCurrency;
          xDeli1 := FieldByName('deli_ea206').AsCurrency + FieldByName('deli_ea207').AsCurrency;
          xStock2 := FieldByName('stock_ea201').AsCurrency + FieldByName('return_ea201').AsCurrency + FieldByName('deli_ea201').AsCurrency;
          xStock3 := FieldByName('stock_ea202').AsCurrency + FieldByName('return_ea202').AsCurrency + FieldByName('deli_ea202').AsCurrency
                   + FieldByName('stock_ea205').AsCurrency + FieldByName('return_ea205').AsCurrency + FieldByName('deli_ea205').AsCurrency;
          xStock4 := FieldByName('stock_ea203').AsCurrency + FieldByName('return_ea203').AsCurrency + FieldByName('deli_ea203').AsCurrency;
          xStock5 := FieldByName('stock_ea208').AsCurrency + FieldByName('return_ea208').AsCurrency + FieldByName('deli_ea208').AsCurrency
                   + FieldByName('stock_ea209').AsCurrency + FieldByName('return_ea209').AsCurrency + FieldByName('deli_ea209').AsCurrency;
          xStock6 := FieldByName('stock_ea210').AsCurrency + FieldByName('return_ea210').AsCurrency + FieldByName('deli_ea210').AsCurrency;
        end;
        if (MainForm.UserBranchCode = '208') or (MainForm.UserBranchCode = '209') then begin
          xStock1 := FieldByName('stock_ea208').AsCurrency + FieldByName('stock_ea209').AsCurrency;
          xReturn1 := FieldByName('return_ea208').AsCurrency + FieldByName('return_ea209').AsCurrency;
          xDeli1 := FieldByName('deli_ea208').AsCurrency + FieldByName('deli_ea209').AsCurrency;
          xStock2 := FieldByName('stock_ea201').AsCurrency + FieldByName('return_ea201').AsCurrency + FieldByName('deli_ea201').AsCurrency;
          xStock3 := FieldByName('stock_ea202').AsCurrency + FieldByName('return_ea202').AsCurrency + FieldByName('deli_ea202').AsCurrency
                   + FieldByName('stock_ea205').AsCurrency + FieldByName('return_ea205').AsCurrency + FieldByName('deli_ea205').AsCurrency;
          xStock4 := FieldByName('stock_ea203').AsCurrency + FieldByName('return_ea203').AsCurrency + FieldByName('deli_ea203').AsCurrency;
          xStock5 := FieldByName('stock_ea206').AsCurrency + FieldByName('return_ea206').AsCurrency + FieldByName('deli_ea206').AsCurrency
                   + FieldByName('stock_ea207').AsCurrency + FieldByName('return_ea207').AsCurrency + FieldByName('deli_ea207').AsCurrency;
          xStock6 := FieldByName('stock_ea210').AsCurrency + FieldByName('return_ea210').AsCurrency + FieldByName('deli_ea210').AsCurrency;
        end;
        if MainForm.UserBranchCode = '210' then begin
          xStock1 := FieldByName('stock_ea210').AsCurrency;
          xReturn1 := FieldByName('return_ea210').AsCurrency;
          xDeli1 := FieldByName('deli_ea210').AsCurrency;
          xStock2 := FieldByName('stock_ea201').AsCurrency + FieldByName('return_ea201').AsCurrency + FieldByName('deli_ea201').AsCurrency;
          xStock3 := FieldByName('stock_ea202').AsCurrency + FieldByName('return_ea202').AsCurrency + FieldByName('deli_ea202').AsCurrency
                   + FieldByName('stock_ea205').AsCurrency + FieldByName('return_ea205').AsCurrency + FieldByName('deli_ea205').AsCurrency;
          xStock4 := FieldByName('stock_ea203').AsCurrency + FieldByName('return_ea203').AsCurrency + FieldByName('deli_ea203').AsCurrency;
          xStock5 := FieldByName('stock_ea206').AsCurrency + FieldByName('return_ea206').AsCurrency + FieldByName('deli_ea206').AsCurrency
                   + FieldByName('stock_ea207').AsCurrency + FieldByName('return_ea207').AsCurrency + FieldByName('deli_ea207').AsCurrency;
          xStock6 := FieldByName('stock_ea208').AsCurrency + FieldByName('return_ea208').AsCurrency + FieldByName('deli_ea208').AsCurrency
                   + FieldByName('stock_ea209').AsCurrency + FieldByName('return_ea209').AsCurrency + FieldByName('deli_ea209').AsCurrency;
        end;

        Cells[0,  i+1] := IntToStr(i);
        Cells[1,  i+1] := FieldByName('goodsname').AsString;
        Cells[2,  i+1] := FieldByName('pubname').AsString;
        Cells[3,  i+1] := FieldByName('writer').AsString;
        Floats[4, i+1] := FieldByName('price').AsCurrency;
        Floats[5, i+1] := xStock1;
        Floats[6, i+1] := xReturn1;
        Floats[7, i+1] := xDeli1;
        Floats[8, i+1] := xStock1 + xReturn1 + xDeli1;
        Floats[9, i+1] := xStock2;
        Floats[10,i+1] := xStock3;
        Floats[11,i+1] := xStock4;
        Floats[12,i+1] := xStock5;
        Floats[13,i+1] := xStock6;
        AddButton(14, i+1, 30, 19, '상세', AdvGrid.haCenter, AdvGrid.vaCenter);

        //--Hide Column (Pub)
        Cells[17,i+1] := FieldByName('goodscode').AsString;
        Cells[18,i+1] := FieldByName('pubcode').AsString;
        Cells[19,i+1] := FieldByName('soldout_flag').AsString;
        Cells[20,i+1] := FieldByName('barcode').AsString;
        Next;
      end;
      EndUpdate;
      Row := 2;
    end;
  end;
  }
end;

end.
