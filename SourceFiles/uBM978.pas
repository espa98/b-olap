unit uBM978;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel;

type
  TBM978 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdDetail: TAdvStringGrid;
    cmbbxBranch: TComboBox;
    Label6: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    grdExcel: TAdvStringGrid;
    Label9: TLabel;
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
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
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
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM978: TBM978;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM978.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [2, 3] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [4..9] then Format.Format := '#,##0';
  end;
end;

procedure TBM978.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [0, 1] then ExportCellAsString := True;
    if GridCol in [2, 3] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [1..3] then ExportCellAsString := True;
    if GridCol in [4..9] then ExportCellAsString := False;
  end;
end;

procedure TBM978.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM978.btnExcelClick(Sender: TObject);
var
  i, n, k : integer;
begin
  {
  GridClear(grdExcel);
  grdExcel.BeginUpdate;
  for i := 1 to grdMain.RowCount-2 do begin
    if i > 1 then grdExcel.AddRow;
    grdMain.Row := i;
    grdExcel.Cells[0, grdExcel.RowCount-1] := grdMain.Cells[0, i];
    grdExcel.Cells[1, grdExcel.RowCount-1] := grdMain.Cells[1, i];
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdMain.Cells[2, i];
    grdExcel.Cells[3, grdExcel.RowCount-1] := grdMain.Cells[3, i];
    grdExcel.Cells[12,grdExcel.RowCount-1] := '0';

    grdExcel.AddRow;
    grdExcel.Cells[1, grdExcel.RowCount-1] := 'NO';
    grdExcel.Cells[2, grdExcel.RowCount-1] := '매입일자';
    grdExcel.Cells[3, grdExcel.RowCount-1] := '전표일자';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '위탁수량';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '위탁금액';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '현매수량';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '현매금액';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '합계수량';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '합계금액';
    for n := 2 to grdDetail.RowCount-2 do begin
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
      grdExcel.Cells[12,grdExcel.RowCount-1] := '1';
      grdExcel.AddRow;
      grdExcel.Cells[2, grdExcel.RowCount-1] := 'NO';
      grdExcel.Cells[3, grdExcel.RowCount-1] := '도서명';
      grdExcel.Cells[4, grdExcel.RowCount-1] := '출판사명';
      grdExcel.Cells[5, grdExcel.RowCount-1] := '구분';
      grdExcel.Cells[6, grdExcel.RowCount-1] := '정가';
      grdExcel.Cells[7, grdExcel.RowCount-1] := '매입율';
      grdExcel.Cells[8, grdExcel.RowCount-1] := '단가금액';
      grdExcel.Cells[9, grdExcel.RowCount-1] := '매입수량';
      grdExcel.Cells[10,grdExcel.RowCount-1] := '매입금액';
      grdExcel.Cells[11,grdExcel.RowCount-1] := '부가세';
    end;
  end;
  grdExcel.EndUpdate;
  grdExcel.HideColumn(12);
  ExcelExport2(grdMain, AdvGridExcelIO1, '매입처별 매입현황');
  grdExcel.UnHideColumn(12);
  }
  grdMain.Row := 1;
  grdMain.SetFocus;
end;

procedure TBM978.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select bizname, bizcode, sum(loss_quty) loss_quty, sum((price * buy_rate * 0.01) * loss_quty) as loss_money '
             + 'from stock_loss '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + 'group by bizname, bizcode '
             + 'order by bizname ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('로스자료가 없습니다.', '확인', MB_OK);
        cmbbxBranch.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('bizname').AsString;
          Floats[2,i] := FieldByName('loss_quty').AsCurrency;
          Floats[3,i] := FieldByName('loss_money').AsCurrency;

          Cells[4, i] := FieldByName('bizcode').AsString;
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

procedure TBM978.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM978.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM978.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(4, 10);
  grdDetail.HideColumns(10, 31);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM978.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM978.FormShow(Sender: TObject);
begin
  cmbbxBranch.SetFocus;
end;

procedure TBM978.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 4]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3, 5..9]) then HAlign := taRightJustify;
end;

procedure TBM978.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[12, ARow] = '0' then begin
    if (ARow > 0) and (ACol in [2, 3]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '1' then begin
    if (ARow > 0) and (ACol in [1..3]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [4..9]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;
end;

procedure TBM978.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3]) then HAlign := taRightJustify;
end;

procedure TBM978.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM978.DetailDataFetch(iRow: Integer);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  lblMessage1.Caption := '매입처명 : ' + grdMain.Cells[1, iRow];

  GridClear(grdDetail);
  SQLText := 'select barcode, goodscode, goodsname, pubname, price, buy_rate, buydiv_flag, '
             + ' silsa_quty, stock_quty, sale_quty, loss_quty, '
             + ' (price * buy_rate * 0.01) as buy_cost, '
             + ' (price * buy_rate * 0.01) * loss_quty as loss_money '
             + 'from stock_loss '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and bizcode = ''' + grdMain.Cells[4, iRow] + ''' '
             + '  and loss_quty <> 0 '
             + 'order by goodsname ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Floats[3,i] := FieldByName('price').AsCurrency;
      Floats[4,i] := FieldByName('buy_rate').AsCurrency;
      Floats[5,i] := FieldByName('buy_cost').AsCurrency;
      Floats[6,i] := FieldByName('stock_quty').AsCurrency + FieldByName('sale_quty').AsCurrency;
      Floats[7,i] := FieldByName('silsa_quty').AsCurrency;
      Floats[8,i] := FieldByName('loss_quty').AsCurrency;
      Floats[9,i] := FieldByName('loss_money').AsCurrency;

      //--Hide Column (Pub)
      Cells[11, i] := FieldByName('barcode').AsString;
      Cells[12, i] := FieldByName('goodscode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1,  RowCount-1] := '도서종수 : ' + FormatFloat('#,##0', RecordCount);
    Floats[6, RowCount-1] := ColumnSum(6, 1, RowCount-1);
    Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-1);
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-1);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-1);
    FloatingFooter.Invalidate;
    Row := 1;
  end;
  Application.ProcessMessages;
end;

end.
