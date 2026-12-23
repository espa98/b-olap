unit uBM957;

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
  TBM957 = class(TForm)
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
    btnFind: TLMDButton;
    chkbxStockZero: TCheckBox;
    Label4: TLabel;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Label7: TLabel;
    cmbbxBranch: TComboBox;
    cmbbxKind1: TComboBox;
    btnDetail: TLMDButton;
    btnDetailGoods: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnExcelClick(Sender: TObject);
    procedure grdMainCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnDetailClick(Sender: TObject);
    procedure btnDetailGoodsClick(Sender: TObject);
  private
    { Private declarations }
    aPage : integer;
    stock1, stock2, stock3, stock4, stock5, stock6, stock7, stock8, stock9 : Currency;
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    procedure InitDataFetch;
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM957: TBM957;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM161, uGoodsDetail, uBM957_1,
  uBM957_2;

procedure TBM957.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..8] then Format.Format := '#,##0';
end;

procedure TBM957.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 9, 10] then ExportCellAsString := True;
  if GridCol in [4..8] then ExportCellAsString := False;
end;

procedure TBM957.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM957.btnDetailClick(Sender: TObject);
var
  iRow : integer;
begin
  iRow := grdMain.Row;
  BM957_1 := TBM957_1.Create(self);
  try
    BM957_1.xBranchIndex := cmbbxBranch.ItemIndex;
    BM957_1.xBook_Or_Not := grdMain.Cells[16, iRow];
    BM957_1.xCate1_Code := grdMain.Cells[17, iRow];
    BM957_1.ShowModal;
  finally
    BM957_1.Free;
    grdMain.setfocus;
  end;
end;

procedure TBM957.btnDetailGoodsClick(Sender: TObject);
var
  iRow : integer;
begin
  iRow := grdMain.Row;
  BM957_2 := TBM957_2.Create(self);
  try
    BM957_2.xBranchIndex := cmbbxBranch.ItemIndex;
    BM957_2.xBook_Or_Not := grdMain.Cells[16, iRow];
    BM957_2.xCate1_Code := grdMain.Cells[17, iRow];
    BM957_2.ShowModal;
  finally
    BM957_2.Free;
    grdMain.setfocus;
  end;
end;

procedure TBM957.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM957.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
begin
  {
  if Length(Trim(edtFindPubName.Text)) = 0 then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindPubName.SetFocus();
    Exit;
  end;
  }

  GridClear(grdMain);

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select s.book_or_not, decode(s.book_or_not,''1'',''도서'',''2'',''음반'',''3'',''문구'',''4'',''잡화'') as book_kind, '
             + '  nvl(o.oncate1_code,''99'') as oncate1_code, nvl(o.oncate1_name,''Non Code'') as oncate1_name, '
             + '  s.stock_money, s.stock_ea, s.return_ea, s.deli_ea '
             + 'from onlinecategory1 o, '
             + ' (select g.book_or_not, g.oncate1_code, '
             + '    sum(g.price * (s.commit_ea+s.sellout_ea+s.cashbuy_ea) * s.buy_rate * 0.01) as stock_money, '
             + '    sum(s.commit_ea+s.sellout_ea+s.cashbuy_ea) as stock_ea, '
             + '    sum(s.return_ea) as return_ea, sum(s.deli_ea) as deli_ea '
             + '  from stock s, goods g '
             + '  where s.goodscode = g.goodscode ';
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLtext := SQLText
             + '    and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    SQLtext := SQLText
             + '    and s.bizcode <> ''00000'' '
             + '    and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    if chkbxStockZero.Checked then begin
      SQLtext := SQLText
             + '    and not (s.commit_ea = 0 and s.sellout_ea = 0 and s.cashbuy_ea = 0 and s.return_ea = 0 and s.deli_ea = 0) ';
    end;
    SQLtext := SQLText
             + '  group by g.book_or_not, g.oncate1_code) s '
             + 'where s.book_or_not = o.oncate_kind(+) '
             + '  and s.oncate1_code = o.oncate1_code(+) '
             + 'order by s.book_or_not, o.oncate1_code, o.oncate1_name ';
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
        Application.MessageBox('조회하신 분류의 재고가 존재하지 않습니다.', '확인', MB_OK);
        cmbbxBranch.SetFocus;
        Exit;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    //--grdMain.OnRowChanging(grdMain, 0, 2, Allow);
  end;
end;

procedure TBM957.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM957.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM957.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(11, 25);
  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if i in [0..3, 8] then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(4, 0, 4, 1);
    Cells[4, 1] := '재고수량';
    Cells[5, 1] := '반품예정';
    Cells[6, 1] := '납품예정';
    Cells[7, 1] := '합  계';
    MergeCells(9, 0, 2, 1);
    Cells[9, 1] := '수량';
    Cells[10,1] := '금액';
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

procedure TBM957.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM957.FormShow(Sender: TObject);
begin
  chkbxStockZero.Checked := True;
end;

procedure TBM957.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..7] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM957.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(11, 20);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(11, 20);
    AutoNumberCol(0);
  end;
end;

procedure TBM957.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 1, 3, 9, 10]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..8]) then HAlign := taRightJustify;
end;

procedure TBM957.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 1) and (ARow < grdMain.RowCount-1) and (ACol in [4, 7, 8]) then ABrush.Color := clInfoBk;
end;

procedure TBM957.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
     0..3 : AStyle := ssAlphabetic;
    4..10 : AStyle := ssFinancial;
  end;
end;

procedure TBM957.InitDataFetch;
var
  i : integer;
begin
  with dm1.OraQuery1, grdMain do begin
    First;
    BeginUpdate;
    RowCount := RecordCount+3;
    for i := 1 to RecordCount do begin
      Cells[0,  i+1] := IntToStr(i);
      Cells[1,  i+1] := FieldByName('book_kind').AsString;
      Cells[2,  i+1] := FieldByName('oncate1_name').AsString;
      Cells[3,  i+1] := FieldByName('oncate1_code').AsString;
      Floats[4, i+1] := FieldByName('stock_ea').AsCurrency;
      Floats[5, i+1] := FieldByName('return_ea').AsCurrency;
      Floats[6, i+1] := FieldByName('deli_ea').AsCurrency;
      Floats[7, i+1] := FieldByName('stock_ea').AsCurrency + FieldByName('return_ea').AsCurrency + FieldByName('deli_ea').AsCurrency;
      Floats[8, i+1] := FieldByName('stock_money').AsCurrency;

      Cells[16,i+1] := FieldByName('book_or_not').AsString;
      Cells[17,i+1] := FieldByName('oncate1_code').AsString;
      Next;
    end;
    EndUpdate;
    Cells[0,  RowCount-1] := '';
    Cells[2,  RowCount-1] := '분 류 수 : ' + FormatFloat('#,##0', RecordCount);
    Floats[4, RowCount-1] := ColumnSum(4,  2, RowCount-2);
    Floats[5, RowCount-1] := ColumnSum(5,  2, RowCount-2);
    Floats[6, RowCount-1] := ColumnSum(6,  2, RowCount-2);
    Floats[7, RowCount-1] := ColumnSum(7,  2, RowCount-2);
    Floats[8, RowCount-1] := ColumnSum(8,  2, RowCount-2);
    FloatingFooter.Invalidate;

    for i := 2 to RowCount-1 do begin
      if Floats[7, i] = 0 then begin
        Cells[9, i] := '0.00'
      end else begin
        Cells[9, i] := Format('%5.2f',[(Floats[7, i] / Floats[7, RowCount-1]) * 100]);
      end;
      if Floats[8, i] = 0 then begin
        Cells[10, i] := '0.00';
      end else begin
        Cells[10, i] := Format('%5.2f',[(Floats[8, i] / Floats[8, RowCount-1]) * 100]);
      end;
    end;

    Row := 2;
    grdMain.SetFocus;
  end;
end;

procedure TBM957.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
