unit uBM977;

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
  TBM977 = class(TForm)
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
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnExcelClick(Sender: TObject);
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
    procedure InitDataFetch;
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM977: TBM977;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM977.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..10] then Format.Format := '#,##0';
end;

procedure TBM977.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := False;
  if GridCol in [4..10] then ExportCellAsString := True;
end;

procedure TBM977.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM977.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '도서별재고추이현황');
  grdMain.SetFocus;
end;

procedure TBM977.btnFindClick(Sender: TObject);
var
  TrimMaskString1, TrimMaskString2 : string;
begin
  TrimMaskString1 := StringReplace(TrimMask(edtFindGoodsName.Text),'''','''''',[rfReplaceAll]);
  TrimMaskString2 := StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]);

  GridClear(grdMain);

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select barcode, goodscode, goodsname, bizname, pubname, price, buy_rate, buydiv_flag, '
             + ' silsa_quty, stock_quty, sale_quty, loss_quty, '
             + ' (price * buy_rate * 0.01) as buy_cost, '
             + ' (price * buy_rate * 0.01) * loss_quty as loss_money '
             + 'from stock_loss '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    if edtFindGoodsName.Text <> '' then begin
      SQLText := SQLtext
             + '  and (replace(goodsname,'' '','''') like ''%' + TrimMaskString1 + '%'' or goodsname like ''%' + TrimMaskString2 + '%'') ';
    end;
    SQLText := SQLtext

             + '  and loss_quty <> 0 '
             + 'order by bizname, goodsname ';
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

procedure TBM977.edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM977.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM977.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(11, 12);
  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM977.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM977.FormShow(Sender: TObject);
begin
  edtFindGoodsName.Clear;
  edtFindGoodsName.SetFocus;
end;

procedure TBM977.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..10] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM977.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(11, 12);
    if ACol in [1..10] then SortSettings.Column := ACol;
    QSort;
    HideColumns(11, 12);
    AutoNumberCol(0);
  end;
end;

procedure TBM977.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 5]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..10]) then HAlign := taRightJustify;
end;

procedure TBM977.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  with grdMain do begin
    if (ARow > 0) and (ARow < grdMain.RowCount-1) and (ACol in [9, 10]) then ABrush.Color := clInfoBk;
  end;
end;

procedure TBM977.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
     0..3 : AStyle := ssAlphabetic;
     4..10 : AStyle := ssFinancial;
  end;
end;

procedure TBM977.InitDataFetch;
var
  i : integer;
begin
  with dm1.OraQuery1, grdMain do begin
    First;
    BeginUpdate;
    RowCount := RecordCount+2;
    for i := 1 to RecordCount do begin
      Cells[0,  i] := IntToStr(i);
      Cells[1,  i] := FieldByName('bizname').AsString;
      Cells[2,  i] := FieldByName('goodsname').AsString;
      Cells[3,  i] := FieldByName('pubname').AsString;
      Floats[4, i] := FieldByName('price').AsCurrency;
      Floats[5, i] := FieldByName('buy_rate').AsCurrency;
      Floats[6, i] := FieldByName('buy_cost').AsCurrency;
      Floats[7, i] := FieldByName('stock_quty').AsCurrency + FieldByName('sale_quty').AsCurrency;
      Floats[8, i] := FieldByName('silsa_quty').AsCurrency;
      Floats[9, i] := FieldByName('loss_quty').AsCurrency;
      Floats[10,i] := FieldByName('loss_money').AsCurrency;

      //--Hide Column (Pub)
      Cells[11, i] := FieldByName('barcode').AsString;
      Cells[12, i] := FieldByName('goodscode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1,  RowCount-1] := '도서종수 : ' + FormatFloat('#,##0', RecordCount);
    Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-1);
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-1);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-1);
    Floats[10,RowCount-1] := ColumnSum(10,1, RowCount-1);
    FloatingFooter.Invalidate;
    Row := 1;
    SetFocus;
  end;
end;

procedure TBM977.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
