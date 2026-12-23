unit uBM952;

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
  TBM952 = class(TForm)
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
    edtFindBizName: TEdit;
    btnFind: TLMDButton;
    chkbxStockZero: TCheckBox;
    Label4: TLabel;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    Report952: TfrxReport;
    StringDS952: TfrxUserDataSet;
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
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnExcelClick(Sender: TObject);
    procedure grdExcelIsFixedCell(Sender: TObject; ARow, ACol: Integer;
      var IsFixed: Boolean);
    procedure grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure Report952GetValue(const VarName: string; var Value: Variant);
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
  BM952: TBM952;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM161, uGoodsDetail, uBM952_1;

procedure TBM952.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [3..12] then Format.Format := '#,##0';
end;

procedure TBM952.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..2] then ExportCellAsString := True;
  if GridCol in [3..12] then ExportCellAsString := False;
end;

procedure TBM952.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM952.btnDetailClick(Sender: TObject);
var
  ARow : integer;
begin
  ARow := grdMain.Row;
  BM952_1 := TBM952_1.Create(Self);
  try
    BM952_1.PublicBranch := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM952_1.PublicKind := IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex]));
    BM952_1.PublicBizCode := grdMain.Cells[2, ARow];
    BM952_1.PublicBizName := grdMain.Cells[1, ARow];
    BM952_1.ShowModal;
  finally
    BM952_1.Free;
  end;
end;

procedure TBM952.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM952.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
begin
  {
  if Length(Trim(edtFindBizName.Text)) = 0 then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindBizName.SetFocus();
    Exit;
  end;
  }

  GridClear(grdMain);

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select z.bizcode, z.name as bizname, '
             + '  s.commit_ea, s.sellout_ea, s.cashbuy_ea, s.return_ea, s.deli_ea, '
             + '  s.commit_money, s.sellout_money, s.cashbuy_money '
             + 'from biz z, '
             + ' (select s.bizcode, '
             + '    sum(s.commit_ea) as commit_ea, sum(s.sellout_ea) as sellout_ea, sum(s.cashbuy_ea) as cashbuy_ea, '
             + '    sum(s.return_ea) as return_ea, sum(s.deli_ea) as deli_ea, '
             + '    sum(trunc(g.price * s.commit_ea * s.buy_rate * 0.01)) as commit_money, '
             + '    sum(trunc(g.price * s.sellout_ea * s.buy_rate * 0.01)) as sellout_money, '
             + '    sum(trunc(g.price * s.cashbuy_ea * s.buy_rate * 0.01)) as cashbuy_money '
             + '  from stock s, '
             + '    (select g.goodscode, g.price from goods g, pub p ';
    if cmbbxKind1.ItemIndex = 0 then begin
      SQLtext := SQLText
              + '     where g.pubcode = p.pubcode) g ';
    end else begin
      SQLtext := SQLText
             + '     where g.pubcode = p.pubcode '
             + '       and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''') g ';
    end;
    SQLtext := SQLText
             + '  where s.goodscode = g.goodscode '
             + '    and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '    and s.bizcode <> ''00000'' '
             + '  group by s.bizcode) s '
             + 'where z.bizcode = s.bizcode(+) '
             + '  and z.name like ''%' + edtFindBizName.Text + '%'' ';
    if chkbxStockZero.Checked then begin
      SQLtext := SQLText
             + '  and not (s.commit_ea = 0 and s.sellout_ea = 0 and s.cashbuy_ea = 0 and s.return_ea = 0 and s.deli_ea = 0) ';
    end;
    SQLtext := SQLText
             + 'order by bizname, z.bizcode ';
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        InitDataFetch;
      end else begin
        Screen.Cursor := crDefault;
        Application.MessageBox('조회하신 매입처의 재고가 존재하지 않습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM952.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM952.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM952.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM952.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM952.FormCreate(Sender: TObject);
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
    Cells[4, 1] := '매절수량';
    Cells[5, 1] := '현매수량';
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

procedure TBM952.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM952.FormShow(Sender: TObject);
begin
  chkbxStockZero.Checked := True;
  edtFindBizName.Clear;
  edtFindBizName.SetFocus;
end;

procedure TBM952.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1, 4, 5]) then HAlign := taCenter;
  if (ARow = 2) and (ACol = 1) then HAlign := taCenter;
  if (ARow = 2) and (ACol in [2..10]) then HAlign := taRightJustify;
  if (ARow > 5) and (ACol in [0, 14]) then HAlign := taCenter;
  if (ARow > 5) and (ACol in [4..13]) then HAlign := taRightJustify;
end;

procedure TBM952.grdExcelIsFixedCell(Sender: TObject; ARow, ACol: Integer;
  var IsFixed: Boolean);
begin
  if (ARow = 4) or (ARow = 5) then IsFixed := True;
end;

procedure TBM952.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..12] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM952.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(13, 25);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(13, 25);
    AutoNumberCol(0);
  end;
end;

procedure TBM952.grdMainDblClick(Sender: TObject);
begin
  btnDetail.OnClick(Self);
end;

procedure TBM952.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 2]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..12]) then HAlign := taRightJustify;
end;

procedure TBM952.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 1) and (ARow < grdMain.RowCount-1) and (ACol in [3, 8, 12]) then ABrush.Color := clInfoBk;
end;

procedure TBM952.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..2 : AStyle := ssAlphabetic;
    3..12 : AStyle := ssFinancial;
  end;
end;

procedure TBM952.GridPrint(xKind: integer);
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

    StringDS952.RangeEnd := reCount;
    StringDS952.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report952.ShowReport;
    end else if xKind = 2 then begin
      Report952.PrepareReport();
      Report952.Print;
    end;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
  }
end;

procedure TBM952.InitDataFetch;
var
  i : integer;
  xStock1, xStock2, xStock3, xStock4, xStock5, xStock6, xReturn1, xDeli1 : Extended;
begin
  with dm1.OraQuery1, grdMain do begin
    First;
    BeginUpdate;
    RowCount := RecordCount+3;
    for i := 1 to RecordCount do begin
      Cells[0,  i+1] := IntToStr(i);
      Cells[1,  i+1] := FieldByName('bizname').AsString;
      Cells[2,  i+1] := FieldByName('bizcode').AsString;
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
      Cells[17,i+1] := FieldByName('bizcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[0,  RowCount-1] := '';
    Cells[1,  RowCount-1] := '거래처수 : ' + FormatFloat('#,##0', RecordCount);
    for i := 3 to 12 do Floats[i, RowCount-1] := ColumnSum(i,  2, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 2;
    grdMain.SetFocus;
  end;
end;

procedure TBM952.Report952GetValue(const VarName: string; var Value: Variant);
begin
  {
  if CompareText(VarName, 'title1') = 0 then Value := '매 입 처 별 재 고 현 황';
  if CompareText(VarName, 'kind1') = 0 then Value := '매입처명 : ' + grdMain.Cells[1, grdMain.Row];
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

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS952.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[1][StringDS952.RecNo];
  if CompareText(VarName, 'pname') = 0 then Value := StringArray[2][StringDS952.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS952.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS952.RecNo];
  if CompareText(VarName, 'stock1') = 0 then Value := StringArray[5][StringDS952.RecNo];
  if CompareText(VarName, 'stock2') = 0 then Value := StringArray[6][StringDS952.RecNo];
  if CompareText(VarName, 'stock3') = 0 then Value := StringArray[7][StringDS952.RecNo];
  if CompareText(VarName, 'stock4') = 0 then Value := StringArray[8][StringDS952.RecNo];
  if CompareText(VarName, 'stock5') = 0 then Value := StringArray[9][StringDS952.RecNo];
  if CompareText(VarName, 'stock6') = 0 then Value := StringArray[10][StringDS952.RecNo];
  if CompareText(VarName, 'stock7') = 0 then Value := StringArray[11][StringDS952.RecNo];
  if CompareText(VarName, 'stock8') = 0 then Value := StringArray[12][StringDS952.RecNo];
  if CompareText(VarName, 'stock9') = 0 then Value := StringArray[13][StringDS952.RecNo];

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

procedure TBM952.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM952.DetailDataFetch(iRow: Integer);
begin
  //--
end;

end.
