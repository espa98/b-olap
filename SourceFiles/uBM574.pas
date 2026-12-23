unit uBM574;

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
  TBM574 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label2: TLabel;
    cmbbxBranch: TComboBox;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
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
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM574: TBM574;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM574.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..16] then Format.Format := '#,##0';
end;

procedure TBM574.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol = 0 then ExportCellAsString := True;
  if GridCol in [1..12] then ExportCellAsString := False;
end;

procedure TBM574.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM574.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM574.btnFindClick(Sender: TObject);
var
  i, j, k : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  for i := 1 to 11 do begin
    for j := 1 to 14 do begin
      grdMain.BeginUpdate;
      grdMain.Floats[i, j] := 0;
      grdMain.EndUpdate;
    end;
  end;

  Screen.Cursor := crSQLWait;
  SQLText := 'select substr(sale_time,1,2) as sale_time, '
           + '  count(distinct salecode) as sale_count, '
           + '  sum(sale_money) as sale_money, sum(dc_money) as dc_money, '
           + '  sum(cash_money - cash_repay - return_money) as cash_money, '
           + '  sum(card_money - card_repay) as card_money, '
           + '  sum(easypay_money - easypay_repay) as easypay_money, '
           + '  sum(coupon_money - coupon_repay) as coupon_money, '
           + '  sum(exchange_money - exchange_repay) as exchange_money, '
           + '  sum(mileage_money - mileage_repay) as mileage_money, '
           + '  sum(coupon1_money - coupon1_repay) as coupon1_money, '
           + '  sum(coupon2_money - coupon2_repay) as coupon2_money, '
           + '  sum(credit_money) As credit_money, '
           + '  sum(sale_money - dc_money) As discount_money '
           + 'from (select * from sale union select * from tsale) '
           + 'where sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '  and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '  and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '  and cancel_flag = ''0'' '
           + 'group by substr(sale_time,1,2) ';
  with dm1.OraQuery1, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Screen.Cursor := crDefault;
      Exit;
    end;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Case FieldByName('sale_time').AsInteger of
        00..09 : K := 1;
            10 : K := 2;
            11 : K := 3;
            12 : K := 4;
            13 : K := 5;
            14 : K := 6;
            15 : K := 7;
            16 : K := 8;
            17 : K := 9;
            18 : K := 10;
            19 : K := 11;
            20 : K := 12;
            21 : K := 13;
        22..24 : K := 14;
      end;
      Floats[1, K] := Floats[1, K] + FieldByName('sale_count').AsCurrency;
      Floats[2, K] := Floats[2, K] + FieldByName('cash_money').AsCurrency;
      Floats[3, K] := Floats[3, K] + FieldByName('card_money').AsCurrency;
      Floats[4, K] := Floats[4, K] + FieldByName('coupon_money').AsCurrency;
      Floats[5, K] := Floats[5, K] + FieldByName('mileage_money').AsCurrency;
      Floats[6, K] := Floats[6, K] + FieldByName('exchange_money').AsCurrency;
      Floats[7, K] := Floats[7, K] + FieldByName('coupon1_money').AsCurrency;
      Floats[8, K] := Floats[8, K] + FieldByName('coupon2_money').AsCurrency;
      Floats[9, K] := Floats[9, K] + FieldByName('easypay_money').AsCurrency;

      Floats[10,K] := Floats[10,K] + FieldByName('sale_money').AsCurrency;
      Floats[11,K] := Floats[11,K] + FieldByName('discount_money').AsCurrency;
      Floats[12,K] := Floats[12,K] + FieldByName('dc_money').AsCurrency;
      Next;
    end;
    EndUpdate;
    Cells[0,  RowCount-1] := '합 계';
    Floats[1, RowCount-1] := ColumnSum(1, 1, RowCount-2);
    Floats[2, RowCount-1] := ColumnSum(2, 1, RowCount-2);
    Floats[3, RowCount-1] := ColumnSum(3, 1, RowCount-2);
    Floats[4, RowCount-1] := ColumnSum(4, 1, RowCount-2);
    Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
    Floats[6, RowCount-1] := ColumnSum(6, 1, RowCount-2);
    Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10,1, RowCount-2);
    Floats[11,RowCount-1] := ColumnSum(11,1, RowCount-2);
    Floats[12,RowCount-1] := Floats[10,RowCount-1] - Floats[11,RowCount-1];
    FloatingFooter.Invalidate;
  end;
  grdMain.Row := 1;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM574.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM574.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM574.FormCreate(Sender: TObject);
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

procedure TBM574.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM574.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM574.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..12]) then HAlign := taRightJustify;
end;

end.
