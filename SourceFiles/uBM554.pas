unit uBM554;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, CurrEdit,
  tmsAdvGridExcel, frxClass;

type
  TBM554 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    dtpRegDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
    cmbbxPosNo: TComboBox;
    Label2: TLabel;
    grdDetail: TAdvStringGrid;
    Label4: TLabel;
    Label6: TLabel;
    lblMessage: TLabel;
    ChangePanel: TLMDSimplePanel;
    Label15: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Panel9: TPanel;
    edtSaleMoney: TCurrencyEdit;
    edtDiscount: TCurrencyEdit;
    edtDcMoney: TCurrencyEdit;
    edtCashMoney: TCurrencyEdit;
    edtCardMoney: TCurrencyEdit;
    edtCouponMoney: TCurrencyEdit;
    edtExchangeMoney: TCurrencyEdit;
    edtMileageMoney: TCurrencyEdit;
    edtReturnMoney: TCurrencyEdit;
    edtReceiveMoney: TCurrencyEdit;
    edtExchangeRepay: TCurrencyEdit;
    Label19: TLabel;
    Label20: TLabel;
    btnDataChange: TButton;
    btnDataChangeCancel: TButton;
    btnSaleModify: TLMDButton;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    grdExcel: TAdvStringGrid;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report554: TfrxReport;
    StringDS554: TfrxUserDataSet;
    Label21: TLabel;
    edtCoupon1Money: TCurrencyEdit;
    Label22: TLabel;
    edtCoupon2Money: TCurrencyEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxBranchChange(Sender: TObject);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnSaleModifyClick(Sender: TObject);
    procedure btnDataChangeCancelClick(Sender: TObject);
    procedure btnDataChangeClick(Sender: TObject);
    procedure edtCashMoneyExit(Sender: TObject);
    procedure edtCashMoneyKeyPress(Sender: TObject; var Key: Char);
    procedure grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report554GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    PosUniNo : string;
    xSaleKind : string;

    StringArray : array of array of string;
    sum_quty, sum_money1, sum_money2 : Currency;

    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
    PublicBranchCode, PublicPosNo, PublicSaleDate : string;
  end;

var
  BM554: TBM554;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM554.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[16, GridRow] = '0' then begin
    if GridCol in [2..15] then Format.Format := '#,##0';
  end else if grdExcel.Cells[16, GridRow] = '1' then begin
    if GridCol in [5..9] then Format.Format := '#,##0';
  end;
end;

procedure TBM554.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[16, GridRow] = '0' then begin
    if GridCol in [0, 1] then ExportCellAsString := True;
    if GridCol in [2..15] then ExportCellAsString := False;
  end else if grdExcel.Cells[16, GridRow] = '1' then begin
    if GridCol in [1..4, 10] then ExportCellAsString := True;
    if GridCol in [5..9] then ExportCellAsString := False;
  end;
end;

procedure TBM554.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM554.btnDataChangeCancelClick(Sender: TObject);
begin
  ChangePanel.Visible := False;
  grdMain.setfocus;
end;

procedure TBM554.btnDataChangeClick(Sender: TObject);
begin
  if xSaleKind = '1' then begin
    if edtReturnMoney.Value < 0 then begin
      Application.MessageBox('받은금액이 부족합니다.', '확인', MB_OK);
      Exit;
    end;

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'select * from sale_modify '
               + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and pos_no = ''' + IntToStr(Integer(cmbbxPosNo.Items.Objects[cmbbxPosNo.ItemIndex])) + ''' '
               + '  and salecode = ''' + grdMain.Cells[20, grdMain.Row] + ''' ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          SQLText := 'insert into sale_modify '
                   + 'select * from sale '
                   + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                   + '  and pos_no = ''' + IntToStr(Integer(cmbbxPosNo.Items.Objects[cmbbxPosNo.ItemIndex])) + ''' '
                   + '  and salecode = ''' + grdMain.Cells[20, grdMain.Row] + ''' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;

      SQLText := 'update sale set '
               + '  receive_money = ' + FloatToStr(edtReceiveMoney.Value) + ', '
               + '  cash_money = ' + FloatToStr(edtCashMoney.Value) + ', '
               + '  card_money = ' + FloatToStr(edtCardMoney.Value) + ', '
               + '  coupon_money = ' + FloatToStr(edtCouponMoney.Value) + ', '
               + '  exchange_money = ' + FloatToStr(edtExchangeMoney.Value) + ', '
               + '  mileage_money = ' + FloatToStr(edtMileageMoney.Value) + ', '
               + '  exchange_repay = ' + FloatToStr(edtExchangeRepay.Value) + ', '
               + '  coupon1_money = ' + FloatToStr(edtCoupon1Money.Value) + ', '
               + '  coupon2_money = ' + FloatToStr(edtCoupon2Money.Value) + ', '
               + '  return_money = ' + FloatToStr(edtReturnMoney.Value)
               + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and pos_no = ''' + IntToStr(Integer(cmbbxPosNo.Items.Objects[cmbbxPosNo.ItemIndex])) + ''' '
               + '  and salecode = ''' + grdMain.Cells[20, grdMain.Row] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('정산이 정상적으로 수정되었습니다.', '확인', MB_OK);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('정산 수정이 실패하였습니다.', '확인', MB_OK);
      Exit;
    end;
    with grdMain do begin
      BeginUpdate;
      Floats[5, Row] := edtCashMoney.Value;
      Floats[6, Row] := edtCardMoney.Value;
      Floats[7, Row] := edtCouponMoney.Value;
      Floats[8, Row] := edtExchangeMoney.Value;
      Floats[9, Row] := edtMileageMoney.Value;
      Floats[10,Row] := edtCoupon1Money.Value;
      Floats[11,Row] := edtCoupon2Money.Value;
      Floats[15,Row] := edtExchangeRepay.Value;
      Floats[19,Row] := edtReturnMoney.Value;
      EndUpdate;
    end;
  end else begin
    if edtDcMoney.Value - edtReceiveMoney.Value <> 0 then begin
      Application.MessageBox('환불금액이 일치하지 합니다.', '확인', MB_OK);
      Exit;
    end;

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'select * from sale_modify '
               + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and pos_no = ''' + IntToStr(Integer(cmbbxPosNo.Items.Objects[cmbbxPosNo.ItemIndex])) + ''' '
               + '  and salecode = ''' + grdMain.Cells[20, grdMain.Row] + ''' ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          SQLText := 'insert into sale_modify '
                   + 'select * from sale '
                   + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                   + '  and pos_no = ''' + IntToStr(Integer(cmbbxPosNo.Items.Objects[cmbbxPosNo.ItemIndex])) + ''' '
                   + '  and salecode = ''' + grdMain.Cells[20, grdMain.Row] + ''' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;

      SQLText := 'update sale set '
               + '  cash_repay = ' + FloatToStr(edtCashMoney.Value) + ', '
               + '  card_repay = ' + FloatToStr(edtCardMoney.Value) + ', '
               + '  coupon_repay = ' + FloatToStr(edtCouponMoney.Value) + ', '
               + '  exchange_repay = ' + FloatToStr(edtExchangeMoney.Value) + ', '
               + '  mileage_repay = ' + FloatToStr(edtMileageMoney.Value) + ', '
               + '  coupon1_repay = ' + FloatToStr(edtCoupon1Money.Value) + ', '
               + '  coupon2_repay = ' + FloatToStr(edtCoupon2Money.Value) + '  '
               + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and pos_no = ''' + IntToStr(Integer(cmbbxPosNo.Items.Objects[cmbbxPosNo.ItemIndex])) + ''' '
               + '  and salecode = ''' + grdMain.Cells[20, grdMain.Row] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('정산이 정상적으로 수정되었습니다.', '확인', MB_OK);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('정산 수정이 실패하였습니다.', '확인', MB_OK);
      Exit;
    end;
    with grdMain do begin
      BeginUpdate;
      Floats[12, Row] := edtCashMoney.Value;
      Floats[13, Row] := edtCardMoney.Value;
      Floats[14, Row] := edtCouponMoney.Value;
      Floats[15, Row] := edtExchangeMoney.Value;
      Floats[16, Row] := edtMileageMoney.Value;
      Floats[17, Row] := edtCoupon1Money.Value;
      Floats[18, Row] := edtCoupon2Money.Value;
      EndUpdate;
    end;
  end;
  ChangePanel.Visible := False;
  grdMain.SetFocus;
end;

procedure TBM554.btnExcelClick(Sender: TObject);
var
  i, n : integer;
begin
  GridClear(grdExcel);
  grdExcel.RowCount := 1;
  grdExcel.BeginUpdate;
  for i := 2 to grdMain.RowCount-1 do begin
    grdExcel.AddRow;
    grdMain.Row := i;
    grdExcel.Cells[0, grdExcel.RowCount-1] := grdMain.Cells[0, i];
    grdExcel.Cells[1, grdExcel.RowCount-1] := grdMain.Cells[1, i];
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdMain.Cells[2, i];
    grdExcel.Cells[3, grdExcel.RowCount-1] := grdMain.Cells[3, i];
    grdExcel.Cells[4, grdExcel.RowCount-1] := grdMain.Cells[4, i];
    grdExcel.Cells[5, grdExcel.RowCount-1] := grdMain.Cells[5, i];
    grdExcel.Cells[6, grdExcel.RowCount-1] := grdMain.Cells[6, i];
    grdExcel.Cells[7, grdExcel.RowCount-1] := grdMain.Cells[7, i];
    grdExcel.Cells[8, grdExcel.RowCount-1] := grdMain.Cells[8, i];
    grdExcel.Cells[9, grdExcel.RowCount-1] := grdMain.Cells[9, i];
    grdExcel.Cells[10,grdExcel.RowCount-1] := grdMain.Cells[10,i];
    grdExcel.Cells[11,grdExcel.RowCount-1] := grdMain.Cells[11,i];
    grdExcel.Cells[12,grdExcel.RowCount-1] := grdMain.Cells[12,i];
    grdExcel.Cells[13,grdExcel.RowCount-1] := grdMain.Cells[13,i];
    grdExcel.Cells[14,grdExcel.RowCount-1] := grdMain.Cells[14,i];
    grdExcel.Cells[15,grdExcel.RowCount-1] := grdMain.Cells[15,i];
    grdExcel.Cells[16,grdExcel.RowCount-1] := grdMain.Cells[16,i];
    grdExcel.Cells[17,grdExcel.RowCount-1] := grdMain.Cells[17,i];
    grdExcel.Cells[18,grdExcel.RowCount-1] := grdMain.Cells[18,i];
    grdExcel.Cells[19,grdExcel.RowCount-1] := grdMain.Cells[19,i];
    grdExcel.Cells[20,grdExcel.RowCount-1] := '0';

    grdExcel.AddRow;
    grdExcel.Cells[1, grdExcel.RowCount-1] := 'NO';
    grdExcel.Cells[2, grdExcel.RowCount-1] := '출판사명';
    grdExcel.Cells[3, grdExcel.RowCount-1] := '상품명';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '저자명';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '정가';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '판매가';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '수량';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '판매금액';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '할인금액';
    grdExcel.Cells[10,grdExcel.RowCount-1] := '비고';
    for n := 1 to grdDetail.RowCount-1 do begin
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
      grdExcel.Cells[10,grdExcel.RowCount-1] := grdDetail.Cells[9, n];
      grdExcel.Cells[16,grdExcel.RowCount-1] := '1';
    end;
  end;
  grdExcel.EndUpdate;
  grdExcel.HideColumn(20);
  ExcelExport1(grdExcel, AdvGridExcelIO1);
  grdExcel.UnHideColumn(20);
  grdMain.Row := 2;
  grdMain.SetFocus;
end;

procedure TBM554.btnFindClick(Sender: TObject);
var
  i : integer;
  xRegDate : string;
  Allow : Boolean;
begin
  xRegDate := FormatDateTime('yyyymmdd', dtpRegDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  GridClear(grdDetail);

  SQLText := 'select * from posip where pos_no = ''' + IntToStr(Integer(cmbbxPosNo.Items.Objects[cmbbxPosNo.ItemIndex])) + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    PosUniNo := fieldbyname('uni_no').asstring;
  end;

  SQLText := 'select s.sale_date, s.sale_time, s.pos_no, s.salecode, s.cancel_flag, '
           + '  s.sale_money, s.dc_money, s.receive_money, s.cash_money, s.card_money, s.coupon_money, '
           + '  s.exchange_money, s.mileage_money, s.coupon1_money, s.coupon2_money, '
           + '  s.cash_repay, s.card_repay, s.coupon_repay, s.exchange_repay, s.mileage_repay, '
           + '  s.coupon1_repay, s.coupon2_repay, s.credit_money, s.return_money, '
           + '  s.dc_cash, s.mem_no, em.name as emp_name, m.name as membername '
           + 'from employeemanage em, membermanage m, '
           + '    (select sale_date, sale_time, pos_no, salecode, sale_money, dc_money, '
           + '       receive_money, cash_money, coupon_money, cancel_flag, exchange_money, '
           + '       card_money, mileage_money, cash_repay, coupon1_money, coupon2_money, exchange_repay, card_repay, '
           + '       coupon_repay, credit_money, return_money, mileage_repay, coupon1_repay, coupon2_repay, '
           + '       dc_cash, mem_no, emp_no '
           + '     from (select * from sale union all select * from tsale) '
           + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and pos_no = ''' + IntToStr(Integer(cmbbxPosNo.Items.Objects[cmbbxPosNo.ItemIndex])) + ''' '
           + '       and sale_date = ''' + xRegDate + ''' '
           + '     ) s '
           + 'where s.emp_no = em.emp_no(+) '
           + '  and s.mem_no = m.mem_no(+) '
           + 'order by s.sale_date, s.salecode';
  with dm1.OraQuery1, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0,  i+1] := inttostr(i);
        Cells[1,  i+1] := copy(fieldbyname('sale_time').asstring, 1, 2) + ':'
                        + copy(fieldbyname('sale_time').asstring, 3, 2) + ':'
                        + copy(fieldbyname('sale_time').asstring, 5, 2);
        Floats[2, i+1] := fieldbyname('sale_money').AsCurrency;
        Floats[3, i+1] := fieldbyname('sale_money').AsCurrency
                        - fieldbyname('dc_money').AsCurrency;
        Floats[4, i+1] := fieldbyname('dc_money').AsCurrency;

        Floats[5, i+1] := fieldbyname('cash_money').AsCurrency;
        Floats[6, i+1] := fieldbyname('card_money').AsCurrency;
        Floats[7, i+1] := fieldbyname('coupon_money').AsCurrency;
        Floats[8, i+1] := fieldbyname('exchange_money').AsCurrency;
        Floats[9, i+1] := fieldbyname('mileage_money').AsCurrency;
        Floats[10,i+1] := fieldbyname('coupon1_money').AsCurrency;
        Floats[11,i+1] := fieldbyname('coupon2_money').AsCurrency;
        Floats[12,i+1] := fieldbyname('cash_repay').AsCurrency;
        Floats[13,i+1] := fieldbyname('card_repay').AsCurrency;
        Floats[14,i+1] := fieldbyname('coupon_repay').AsCurrency;
        Floats[15,i+1] := fieldbyname('exchange_repay').AsCurrency;
        Floats[16,i+1] := fieldbyname('mileage_repay').AsCurrency;
        Floats[17,i+1] := fieldbyname('coupon1_repay').AsCurrency;
        Floats[18,i+1] := fieldbyname('coupon2_repay').AsCurrency;

        Floats[19,i+1] := fieldbyname('return_money').AsCurrency;

        Cells[20, i+1] := fieldbyname('salecode').asstring;
        Cells[21, i+1] := fieldbyname('emp_name').asstring;
        Cells[22, i+1] := fieldbyname('cancel_flag').asstring;
        Cells[23, i+1] := fieldbyname('membername').asstring;
        Cells[24, i+1] := fieldbyname('mem_no').asstring;
        Cells[25, i+1] := '1';
        if fieldbyname('sale_money').AsCurrency < 0 then Cells[25, i+1] := '2';

        Next;
      end;
      EndUpdate;
      Application.ProcessMessages;
      Row := 2;
      OnRowChanging(Sender, 0, 2, Allow);
      SetFocus;
    end else begin
      Screen.Cursor := crDefault;
      RowCount := 3;
      Application.MessageBox('자료가 없습니다.', ddinformation, mb_ok);
      dtpRegDate.SetFocus;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM554.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdDetail.Cells[0, 1]) = 0 then Exit;

  sum_quty := 0;
  sum_money1 := 0; sum_money2 := 0;

  with grdDetail do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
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

      sum_quty := sum_quty + Floats[6, i];
      sum_money1 := sum_money1 + Floats[7, i];
      sum_money2 := sum_money2 + Floats[8, i];
    end;

    StringDS554.RangeEnd := reCount;
    StringDS554.RangeEndCount := iRow;
    Report554.ShowReport;
    //--Report554.PrepareReport();
    //--Report554.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM554.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdDetail.Cells[0, 1]) = 0 then Exit;

  sum_quty := 0;
  sum_money1 := 0; sum_money2 := 0;

  with grdDetail do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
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

      sum_quty := sum_quty + Floats[6, i];
      sum_money1 := sum_money1 + Floats[7, i];
      sum_money2 := sum_money2 + Floats[8, i];
    end;

    StringDS554.RangeEnd := reCount;
    StringDS554.RangeEndCount := iRow;
    //--Report554.ShowReport;
    Report554.PrepareReport();
    Report554.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM554.btnSaleModifyClick(Sender: TObject);
var
  iRow : integer;
begin
  if grdMain.Cells[1, 2] = '' then begin
    Application.MessageBox('변경할 정산내역이 없습니다.', '확인', MB_OK);
    Exit;
  end;

  iRow := grdMain.Row;
  if grdMain.cells[22, iRow] = '1' then begin
    Application.MessageBox('전체 취소가 된 자료입니다.', '확인', MB_OK);
    grdMain.SetFocus;
    Exit;
  end;

  xSaleKind := '1';
  if grdMain.Floats[2, iRow] < 0 then xSaleKind := '2';

  ChangePanel.Left := 250;
  ChangePanel.Top := 188;
  ChangePanel.Visible := True;

  with grdMain do begin
    if xSaleKind = '1' then begin
      Label9.Caption := '받을금액';
      Label16.Visible := True;
      Label17.Visible := True;
      Label18.Visible := True;
      edtReceiveMoney.Visible := True;
      edtReturnMoney.Visible := True;
      edtExchangeRepay.Visible := True;

      edtSaleMoney.Value := Floats[2, iRow];
      edtDiscount.Value := Floats[3, iRow];
      edtDcMoney.Value := Floats[4, iRow];
      edtReceiveMoney.Value := Floats[4, iRow];

      edtCashMoney.Value := Floats[5, iRow];
      edtCardMoney.Value := Floats[6, iRow];
      edtCouponMoney.Value := Floats[7, iRow];
      edtExchangeMoney.Value := Floats[8, iRow];
      edtMileageMoney.Value := Floats[9, iRow];
      edtCoupon1Money.Value := Floats[10, iRow];
      edtCoupon2Money.Value := Floats[11, iRow];

      edtReturnMoney.Value := Floats[19, iRow];
      edtExchangeRepay.Value := Floats[15, iRow];
    end else begin
      Label9.caption := '환불금액';
      Label16.Visible := False;
      Label17.Visible := False;
      Label18.Visible := False;
      edtReceiveMoney.Visible := False;
      edtReturnMoney.Visible := False;
      edtExchangeRepay.Visible := False;

      edtSaleMoney.Value := Floats[2, iRow] * (-1);
      edtDiscount.Value := Floats[3, iRow] * (-1);
      edtDcMoney.Value := Floats[4, iRow] * (-1);
      edtReceiveMoney.Value := Floats[4, iRow] * (-1);

      edtCashMoney.Value := Floats[12, iRow];
      edtCardMoney.Value := Floats[13, iRow];
      edtCouponMoney.Value := Floats[14, iRow];
      edtExchangeMoney.Value := Floats[15, iRow];
      edtMileageMoney.Value := Floats[16, iRow];
      edtCoupon1Money.Value := Floats[17, iRow];
      edtCoupon2Money.Value := Floats[18, iRow];

      edtReturnMoney.Value := Floats[19, iRow];
    end;
  end;
  edtCashMoney.SetFocus;
end;

procedure TBM554.cmbbxBranchChange(Sender: TObject);
var
  i : integer;
begin
  SQLText := 'select pos_no, name from posip '
           + ' where pos_no like ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + '%'' '
          + ' order by pos_no ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxPosNo.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxPosNo.Items.AddObject(FieldByName('name').AsString, TObject(FieldByName('pos_no').AsInteger));
      Next;
    end;
    cmbbxPosNo.ItemIndex := 0;
  end;
end;

procedure TBM554.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  lblMessage.Caption := '영수증번호 : ' + PosUniNo + '-'
                      + copy(grdMain.Cells[20, iRow],3,6) + '-'
                      + copy(grdMain.Cells[20, iRow],9,4) + '    '
                      + '담당 : ' + grdMain.Cells[21, iRow];
  if Length(Trim(grdMain.Cells[23, iRow])) <> 0 then
    lblMessage.Caption := lblMessage.Caption
                        + '    회원 : '+ grdMain.Cells[23, iRow]
                        + ' ('+ grdMain.Cells[24, iRow] + ')';


  GridClear(grdDetail);
  SQLText := 'select s.salede_index, s.goodscode, s.goodsname, s.ea, s.price, s.dc_price, '
          + '  s.sale_money, s.goods_price, s.salediv_flag, g.writer, p.name as pname '
          + ' from goods g, pub p, '
          + '     (select salede_index, goodscode, goodsname, ea, price, dc_price, '
          + '        sale_money, goods_price, salediv_flag '
          + '      from salede '
          + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
          + '        and pos_no = ''' + IntToStr(Integer(cmbbxPosNo.Items.Objects[cmbbxPosNo.ItemIndex])) + ''' '
          + '        and salecode = ''' + grdMain.Cells[20, iRow] + ''' '
          + '     union all '
          + '      select salede_index, goodscode, goodsname, ea, price, dc_price, '
          + '        sale_money, goods_price, salediv_flag '
          + '      from tsalede '
          + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
          + '        and pos_no = ''' + IntToStr(Integer(cmbbxPosNo.Items.Objects[cmbbxPosNo.ItemIndex])) + ''' '
          + '        and salecode = ''' + grdMain.Cells[20, iRow] + ''' '
          + '     ) s '
          + ' where s.goodscode = g.goodscode(+) '
          + '   and g.pubcode = p.pubcode(+) '
          + ' order by s.salede_index ';
  with dm1.OraQuery7, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount + 2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := inttostr(i);
      Cells[1, i] := fieldbyname('pname').asstring;
      Cells[2, i] := fieldbyname('goodsname').asstring;
      Cells[3, i] := fieldbyname('writer').asstring;
      Floats[4,i] := fieldbyname('price').AsCurrency;
      Floats[5,i] := fieldbyname('dc_price').AsCurrency;
      Floats[6,i] := fieldbyname('ea').AsCurrency;
      Floats[7,i] := fieldbyname('sale_money').AsCurrency;
      if (fieldbyname('price').AsCurrency <> 0) and (fieldbyname('dc_price').AsCurrency <> 0) then begin
        Floats[8,i] := (fieldbyname('price').AsCurrency * fieldbyname('ea').AsCurrency)
                     - (fieldbyname('dc_price').AsCurrency * fieldbyname('ea').AsCurrency);
      end else begin
        Floats[8,i] := 0;
      end;
      Cells[9, i] := '';
      case fieldbyname('salediv_flag').asinteger of
        1 : Cells[9, i] := '';
        2 : Cells[9, i] := '반품';
        3 : Cells[9, i] := '임시';
        4 : Cells[9, i] := '취소';
      end;
      if (fieldbyname('sale_money').AsCurrency = 0) and (fieldbyname('dc_price').AsCurrency = 0) then begin
        Cells[9, i] := '묶음';
      end;

      Cells[10, i] := fieldbyname('salediv_flag').asstring;
      Next;
    end;
    EndUpdate;
    Cells[1,RowCount-1] := '합     계';
    Floats[6, RowCount-1] := 0;
    Floats[7, RowCount-1] := 0;
    Floats[8, RowCount-1] := 0;
    for i := 1 to RowCount-2 do begin
      if Cells[10, i] <> '4' then begin
        Floats[6, RowCount-1] := Floats[6, RowCount-1] + Floats[6, i];
        Floats[7, RowCount-1] := Floats[7, RowCount-1] + Floats[7, i];
        Floats[8, RowCount-1] := Floats[8, RowCount-1] + Floats[8, i];
      end;
    end;
    FloatingFooter.Invalidate;
    Application.ProcessMessages;
    Row := 1;
  end;
end;

procedure TBM554.edtCashMoneyExit(Sender: TObject);
begin
  edtReceiveMoney.Value := edtCashMoney.Value + edtCardMoney.Value + edtCouponMoney.Value
                         + edtExchangeMoney.Value + edtMileageMoney.Value + edtCoupon1Money.Value
                         + edtCoupon2Money.Value;
  edtReturnMoney.Value := edtReceiveMoney.Value - edtDcMoney.Value - edtExchangeRepay.Value;
end;

procedure TBM554.edtCashMoneyKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender As TWinControl, True, True);
  end;
end;

procedure TBM554.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM554.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM554.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    HideColumns(20, 31);
    for i := 0 to 4 do MergeCells(i, 0, 1, 2);
    MergeCells(5, 0, 7, 1);
    Cells[5, 1] := '현금';
    Cells[6, 1] := '카드';
    Cells[7, 1] := '상품권';
    Cells[8, 1] := '교환권';
    Cells[9, 1] := '적립금';
    Cells[10,1] := '기프트';
    Cells[11,1] := '모바일';
    MergeCells(12, 0, 7, 1);
    Cells[12,1] := '현금';
    Cells[13,1] := '카드';
    Cells[14,1] := '상품권';
    Cells[15,1] := '교환권';
    Cells[16,1] := '적립금';
    Cells[17,1] := '기프트';
    Cells[18,1] := '모바일';
    MergeCells(19, 0, 1, 2);
  end;

  with grdExcel do begin
    for i := 0 to 4 do MergeCells(i, 0, 1, 2);
    MergeCells(5, 0, 7, 1);
    Cells[5, 1] := '현금';
    Cells[6, 1] := '카드';
    Cells[7, 1] := '상품권';
    Cells[8, 1] := '교환권';
    Cells[9, 1] := '적립금';
    Cells[10,1] := '기프트';
    Cells[11,1] := '모바일';
    MergeCells(12, 0, 7, 1);
    Cells[12,1] := '현금';
    Cells[13,1] := '카드';
    Cells[14,1] := '상품권';
    Cells[15,1] := '교환권';
    Cells[16,1] := '적립금';
    Cells[17,1] := '기프트';
    Cells[18,1] := '모바일';
    MergeCells(19, 0, 1, 2);
  end;

  grdDetail.HideColumns(10, 31);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  SQLText := 'select pos_no, name from posip '
           + ' where pos_no like ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + '%'' '
           + ' order by pos_no ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxPosNo.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxPosNo.Items.AddObject(FieldByName('name').AsString, TObject(FieldByName('pos_no').AsInteger));
      Next;
    end;
    cmbbxPosNo.ItemIndex := 0;
  end;

  ChangePanel.Visible := False;
end;

procedure TBM554.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM554.FormShow(Sender: TObject);
var
  i, nIndex : integer;
begin
  if Length(Trim(PublicBranchCode)) <> 0 then begin
    nIndex := 0;
    for i := 0 to cmbbxBranch.Items.Count-1 do begin
      if IntToStr(Integer(cmbbxBranch.Items.Objects[i])) = PublicBranchCode then nIndex := i;
    end;
    cmbbxBranch.ItemIndex := nIndex;

    nIndex := 0;
    SQLText := 'select pos_no, name from posip '
             + ' where pos_no like ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + '%'' '
             + ' order by pos_no ';
    with dm1.OraQuery7 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxPosNo.Clear;
      for i := 0 to RecordCount-1 do begin
        cmbbxPosNo.Items.AddObject(FieldByName('name').AsString, TObject(FieldByName('pos_no').AsInteger));
        if IntToStr(Integer(cmbbxPosNo.Items.Objects[i])) = PublicPosNo then nIndex := i;
        Next;
      end;
      cmbbxPosNo.ItemIndex := nIndex;
    end;
    dtpRegDate.Date := StrToDate(PublicSaleDate);
    Application.ProcessMessages;
    btnFind.OnClick(Self);
  end else begin
    dtpRegDate.Date := Now();
    cmbbxBranch.SetFocus;
  end;
end;

procedure TBM554.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 9) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4..8]) then HAlign := taRightJustify;
end;

procedure TBM554.grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if grdDetail.Cells[10, ARow] = '4' then AFont.Color := clRed;
end;

procedure TBM554.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[16, ARow] = '0' then begin
    if (ARow > 0) and (ACol in [2..15]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[16, ARow] = '1' then begin
    if (ARow > 0) and (ACol = 10) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [5..9]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;
end;

procedure TBM554.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol in [0, 1]) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..19]) then HAlign := taRightJustify;
end;

procedure TBM554.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if grdMain.Cells[22, ARow] = '1' then AFont.Color := clRed;
end;

procedure TBM554.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 2] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM554.Report554GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'saledate') = 0 then  Value := HFormatDate(dtpRegDate.Date);
  if CompareText(VarName, 'posno') = 0 then  Value := cmbbxPosNo.Text;
  if CompareText(VarName, 'salecode') = 0 then  Value := PosUniNo + '-' + Copy(grdMain.Cells[20, grdMain.Row],3,6) + '-' + Copy(grdMain.Cells[20, grdMain.Row],9,4);
  if CompareText(VarName, 'emp') = 0 then  Value := grdMain.Cells[21, grdMain.Row];
  if CompareText(VarName, 'member') = 0 then  Value := grdMain.Cells[23, grdMain.Row] + ' ('+ grdMain.Cells[24, grdMain.Row] + ')';

  if grdMain.Floats[2, grdMain.Row] > 0 then begin
    if CompareText(VarName, 'salemoney') = 0 then  Value := grdMain.Cells[2, grdMain.Row] + ' 원';
    if CompareText(VarName, 'discount') = 0 then  Value := grdMain.Cells[3, grdMain.Row] + ' 원';
    if CompareText(VarName, 'dcmoney') = 0 then  Value := grdMain.Cells[4, grdMain.Row] + ' 원';
    if CompareText(VarName, 'receivemoney') = 0 then
      Value := Add_Comma(CurrToStr(
               grdMain.Floats[5, grdMain.Row] + grdMain.Floats[6, grdMain.Row] + grdMain.Floats[7, grdMain.Row]
             + grdMain.Floats[8, grdMain.Row] + grdMain.Floats[9, grdMain.Row] + grdMain.Floats[13, grdMain.Row])) + ' 원';
    if CompareText(VarName, 'returnmoney') = 0 then  Value := grdMain.Cells[15, grdMain.Row] + ' 원';

    if CompareText(VarName, 'cashmoney') = 0 then  Value := grdMain.Cells[5, grdMain.Row] + ' 원';
    if CompareText(VarName, 'cardmoney') = 0 then  Value := grdMain.Cells[6, grdMain.Row] + ' 원';
    if CompareText(VarName, 'couponmoney') = 0 then  Value := grdMain.Cells[7, grdMain.Row] + ' 원';
    if CompareText(VarName, 'exchangemoney') = 0 then  Value := grdMain.Cells[8, grdMain.Row] + ' 원';
    if CompareText(VarName, 'pointmoney') = 0 then  Value := grdMain.Cells[9, grdMain.Row] + ' 원';
    if CompareText(VarName, 'publicmoney') = 0 then  Value := grdMain.Cells[13, grdMain.Row] + ' 원';
  end else begin
    if CompareText(VarName, 'salemoney') = 0 then  Value := grdMain.Cells[2, grdMain.Row] + ' 원';
    if CompareText(VarName, 'discount') = 0 then  Value := grdMain.Cells[3, grdMain.Row] + ' 원';
    if CompareText(VarName, 'dcmoney') = 0 then  Value := grdMain.Cells[4, grdMain.Row] + ' 원';
    if CompareText(VarName, 'receivemoney') = 0 then
      Value := Add_Comma(CurrToStr(
               grdMain.Floats[10, grdMain.Row] + grdMain.Floats[11, grdMain.Row] + grdMain.Floats[12, grdMain.Row]
             + grdMain.Floats[13, grdMain.Row] + grdMain.Floats[14, grdMain.Row])) + ' 원';
    if CompareText(VarName, 'returnmoney') = 0 then  Value := grdMain.Cells[15, grdMain.Row] + ' 원';

    if CompareText(VarName, 'cashmoney') = 0 then  Value := Add_Comma(CurrToStr(grdMain.Floats[10, grdMain.Row] * (-1))) + ' 원';
    if CompareText(VarName, 'cardmoney') = 0 then  Value := Add_Comma(CurrToStr(grdMain.Floats[11, grdMain.Row] * (-1))) + ' 원';
    if CompareText(VarName, 'couponmoney') = 0 then  Value := Add_Comma(CurrToStr(grdMain.Floats[12, grdMain.Row] * (-1))) + ' 원';
    if CompareText(VarName, 'exchangemoney') = 0 then  Value := Add_Comma(CurrToStr(grdMain.Floats[13, grdMain.Row] * (-1))) + ' 원';
    if CompareText(VarName, 'pointmoney') = 0 then  Value := Add_Comma(CurrToStr(grdMain.Floats[14, grdMain.Row] * (-1))) + ' 원';
    if CompareText(VarName, 'publicmoney') = 0 then  Value := '0' + ' 원';
  end;

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS554.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[1][StringDS554.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[2][StringDS554.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS554.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS554.RecNo];
  if CompareText(VarName, 'cost') = 0 then Value := StringArray[5][StringDS554.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[6][StringDS554.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[7][StringDS554.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[8][StringDS554.RecNo];
  if CompareText(VarName, 'kind') = 0 then Value := StringArray[9][StringDS554.RecNo];

  if CompareText(VarName, 'sumquty') = 0 then Value := Add_Comma(CurrToStr(sum_quty));
  if CompareText(VarName, 'summoney1') = 0 then Value := Add_Comma(CurrToStr(sum_money1));
  if CompareText(VarName, 'summoney2') = 0 then Value := Add_Comma(CurrToStr(sum_money2));
end;

end.
