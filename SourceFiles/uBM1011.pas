unit uBM1011;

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
  TBM1011 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label2: TLabel;
    cmbbxBranch: TComboBox;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    Label4: TLabel;
    cmbbxKind2: TComboBox;
    Label5: TLabel;
    grdMain: TAdvStringGrid;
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
  BM1011: TBM1011;
  SQLText, SQLText1, SQLText2, SQLText3, SQLText4 : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM1011.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..18] then Format.Format := '#,##0';
end;

procedure TBM1011.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol = 0 then ExportCellAsString := True;
  if GridCol in [1..18] then ExportCellAsString := False;
end;

procedure TBM1011.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM1011.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM1011.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  if (cmbbxKind2.ItemIndex = 0) or (cmbbxKind2.ItemIndex = 1) then begin
    SQLText1 := 'select sale_date, '
              + '  nvl(sum(sale_cnt),0) as sale_cnt, nvl(sum(sale_ea),0) as sale_ea, '
              + '  nvl(sum(sale_money),0) as sale_money, '
              + '  nvl(sum(cash_money),0) as cash_money, '
              + '  nvl(sum(card_money),0) as card_money, '
              + '  nvl(sum(coupon_money),0) as coupon_money, '
              + '  nvl(sum(exchange_money),0) as exchange_money, '
              + '  nvl(sum(mileage_money),0) as mileage_money, '
              + '  nvl(sum(coupon1_money),0) as coupon1_money, '
              + '  nvl(sum(coupon2_money),0) as coupon2_money, '
              + '  nvl(sum(bill_money),0) as bill_money, '
              + '  nvl(sum(vat_money),0) as vat_money, '
              + '  nvl(sum(buy_money),0) as buy_money, '
              + '  nvl(sum(vat_vat_money),0) as vat_vat_money, '
              + '  nvl(sum(buy_vat_money),0) as buy_vat_money '
              + 'from ( '
              + '  select sale_date, '
              + '    nvl(count(salecode),0) as sale_cnt, '
              + '    0 as sale_ea, '
              + '    nvl(sum(dc_money),0) as sale_money, '
              + '    nvl(sum(cash_money - cash_repay - return_money),0) as cash_money, '
              + '    nvl(sum(card_money - card_repay + easypay_money - easypay_repay),0) as card_money, '
              + '    nvl(sum(coupon_money - coupon_repay),0) as coupon_money, '
              + '    nvl(sum(exchange_money - exchange_repay),0) as exchange_money, '
              + '    nvl(sum(mileage_money - mileage_repay),0) as mileage_money, '
              + '    nvl(sum(coupon1_money - coupon1_repay),0) as coupon1_money, '
              + '    nvl(sum(coupon2_money - coupon2_repay),0) as coupon2_money, '
              + '    0 as bill_money, 0 as vat_money, '
              + '    0 as buy_money, 0 as vat_vat_money, 0 as buy_vat_money '
              + '  from (select * from sale union all select * from tsale) '
              + '  where cancel_flag = ''0'' '
              + '    and sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText1 := SQLText1
              + '    and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
    SQLText1 := SQLText1
              + '  group by sale_date '
              + ' union all '
              + '  select sale_date, 0 as sale_cnt, '
              + '    nvl(sum(ea),0) as sale_ea, '
              + '    0 as sale_money, 0 as cash_money, '
              + '    0 as card_money, 0 as coupon_money, '
              + '    0 as exchange_money, 0 as mileage_money, '
              + '    0 as coupon1_money, 0 as coupon2_money, '
              + '    0 as bill_money, '
              + '    nvl(sum(vat_money),0) as vat_money, '
              + '    nvl(sum(buy_money),0) as buy_money, '
              + '    nvl(sum(vat_vat_money),0) as vat_vat_money, '
              + '    nvl(sum(buy_vat_money),0) as buy_vat_money '
              + '  from (select sale_date, ea, '
              + '          decode(vat_flag, ''D'', trunc(sale_money / 1.1), sale_money) as vat_money, '
              + '          trunc(price * ea * buy_rate * 0.01) as buy_money, '
              + '          decode(vat_flag, ''D'', sale_money - trunc(sale_money / 1.1), 0) as vat_vat_money, '
              + '          decode(vat_flag, ''D'', trunc((price * buy_rate * ea * 0.01) / 1.1), trunc(price * buy_rate * ea * 0.01)) as buy_vat_money '
              + '        from (select * from salede union all select * from tsalede) '
              + '        where salediv_flag in (''1'',''2'') '
              + '          and sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText1 := SQLText1
              + '          and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
    SQLText1 := SQLText1
              + '       ) '
              + '  group by sale_date '
              + '  ) '
              + 'group by sale_date ';
  end;

  if (cmbbxKind2.ItemIndex = 0) or (cmbbxKind2.ItemIndex = 2) then begin
    SQLText2 := 'select sale_date, '
              + '  nvl(sum(sale_cnt),0) as sale_cnt, nvl(sum(sale_ea),0) as sale_ea, '
              + '  nvl(sum(sale_money),0) as sale_money, '
              + '  nvl(sum(cash_money),0) as cash_money, '
              + '  nvl(sum(card_money),0) as card_money, '
              + '  nvl(sum(coupon_money),0) as coupon_money, '
              + '  nvl(sum(exchange_money),0) as exchange_money, '
              + '  nvl(sum(mileage_money),0) as mileage_money, '
              + '  nvl(sum(coupon1_money),0) as coupon1_money, '
              + '  nvl(sum(coupon2_money),0) as coupon2_money, '
              + '  nvl(sum(bill_money),0) as bill_money, '
              + '  nvl(sum(vat_money),0) as vat_money, '
              + '  nvl(sum(buy_money),0) as buy_money, '
              + '  nvl(sum(vat_vat_money),0) as vat_vat_money, '
              + '  nvl(sum(buy_vat_money),0) as buy_vat_money '
              + 'from ( '
              + '  select d.complete_date as sale_date, '
              + '    count(distinct d.deli_no) as sale_cnt, '
              + '    nvl(sum(decode(d.state_flag,''2'',de.deli_ea,(-1)*de.deli_ea)),0) as sale_ea, '
              + '    nvl(sum(decode(d.state_flag,''2'',de.sale_cost,(-1)*sale_cost)),0) as sale_money, '
              + '    0 as cash_money, 0 as card_money, '
              + '    0 as coupon_money, 0 as exchange_money, '
              + '    0 as mileage_money, 0 as coupon1_money, 0 as coupon2_money, '
              + '    nvl(sum(decode(d.state_flag,''2'',de.sale_cost,(-1)*sale_cost)),0) as bill_money, '
              + '    nvl(sum(decode(d.state_flag,''2'',de.vat_money,(-1)*de.vat_money)),0) as vat_money, '
              + '    nvl(sum(decode(d.state_flag,''2'',de.buy_money,(-1)*de.buy_money)),0) as buy_money, '
              + '    nvl(sum(decode(d.state_flag,''2'',de.vat_vat_money,(-1)*de.vat_vat_money)),0) as vat_vat_money, '
              + '    nvl(sum(decode(d.state_flag,''2'',de.buy_vat_money,(-1)*de.buy_vat_money)),0) as buy_vat_money '
              + '  from '
              + '    (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '     from delivery d, biz b '
              + '     where d.bizcode = b.bizcode) d, '
              + '    (select branchcode, deli_no, deli_index, goodscode, price, offercost, deli_ea, bizcode, buyrate, buydiv_flag, vat_flag, '
              + '       (price * deli_ea) as sale_money, (offercost * deli_ea) as sale_cost, '
              + '       decode(vat_flag, ''D'', round((offercost * deli_ea) / 1.1), (offercost * deli_ea))as vat_money, '
              + '       trunc(price * deli_ea * buyrate * 0.01) as buy_money, '
              + '       decode(vat_flag, ''D'', (offercost * deli_ea) - trunc((offercost * deli_ea) / 1.1), 0) as vat_vat_money, '
              + '       decode(vat_flag, ''D'', trunc((price * buyrate * deli_ea * 0.01) / 1.1), trunc(price * buyrate * deli_ea * 0.01)) as buy_vat_money '
              + '     from deliveryde) de '
              + '  where d.branchcode = de.branchcode '
              + '    and d.deli_no = de.deli_no '
              + '    and d.state_flag in (''2'',''4'') '
              + '    and d.style_kind = ''0'' '
              + '    and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText2 := SQLText2
              + '    and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;

    SQLText2 := SQLText2
              + '  group by d.complete_date '
              + '  ) '
              + 'group by sale_date ';
  end;

  case cmbbxKind2.ItemIndex of
    0 : begin
         SQLText := 'select sale_date, '
                  + '  sum(sale_cnt) as sale_cnt, sum(sale_ea) as sale_ea, '
                  + '  sum(sale_money) as sale_money, sum(cash_money) as cash_money, '
                  + '  sum(card_money) as card_money, sum(coupon_money) as coupon_money, '
                  + '  sum(exchange_money) as exchange_money, sum(mileage_money) as mileage_money, '
                  + '  sum(coupon1_money) as coupon1_money, sum(coupon2_money) as coupon2_money, '
                  + '  sum(bill_money) as bill_money, sum(vat_money) as vat_money, '
                  + '  sum(buy_money) as buy_money, sum(vat_vat_money) as vat_vat_money, '
                  + '  sum(buy_vat_money) as buy_vat_money '
                  + 'from '
                  + ' ( '
                  + SQLText1
                  + ' union all '
                  + SQLText2
                  + ' ) '
                  + 'group by sale_date '
                  + 'order by sale_date ';
         end;
    1 : SQLText := SQLText1 + 'order by sale_date ';
    2 : SQLText := SQLText2 + 'order by sale_date ';
  end;

  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0,  i+1] := Copy(FieldByName('sale_date').AsString,1,4) + '-'
                        + Copy(FieldByName('sale_date').AsString,5,2) + '-'
                        + Copy(FieldByName('sale_date').AsString,7,2);
        Floats[1, i+1] := FieldByName('sale_cnt').AsCurrency;
        Floats[2, i+1] := FieldByName('sale_ea').AsCurrency;
        Floats[3, i+1] := FieldByName('sale_money').AsCurrency;
        Floats[4, i+1] := FieldByName('cash_money').AsCurrency;
        Floats[5, i+1] := FieldByName('card_money').AsCurrency;
        Floats[6, i+1] := FieldByName('coupon_money').AsCurrency;
        Floats[7, i+1] := FieldByName('exchange_money').AsCurrency;
        Floats[8, i+1] := FieldByName('mileage_money').AsCurrency;
        Floats[9, i+1] := FieldByName('coupon1_money').AsCurrency;
        Floats[10,i+1] := FieldByName('coupon2_money').AsCurrency;
        Floats[11,i+1] := FieldByName('bill_money').AsCurrency;
        Floats[12,i+1] := FieldByName('sale_money').AsCurrency - FieldByName('vat_money').AsCurrency;
        Floats[13,i+1] := FieldByName('vat_money').AsCurrency;
        Floats[14,i+1] := FieldByName('buy_money').AsCurrency;
        if (Floats[3,i+1] = 0) or (Floats[14,i+1] = 0) then begin
          Cells[15,i+1] := '0';
        end else begin
          Cells[15,i+1] := FormatFloat('#,##0.00',((Floats[14,i+1] / Floats[3,i+1]) * 100));
        end;
        Floats[16,i+1] := FieldByName('buy_money').AsCurrency - FieldByName('buy_vat_money').AsCurrency;
        Floats[17,i+1] := FieldByName('buy_vat_money').AsCurrency;
        if (Floats[13,i+1] = 0) or (Floats[17,i+1] = 0) then begin
          Cells[18,i+1] := '0';
        end else begin
          Cells[18,i+1] := FormatFloat('#,##0.00',((Floats[17,i+1] / Floats[13,i+1]) * 100));
        end;

        Next;
      end;
      EndUpdate;
      Cells[0,  RowCount-1] := '합계';
      Floats[1 ,RowCount-1] := ColumnSum(1 ,2, RowCount-2);
      Floats[2, RowCount-1] := ColumnSum(2, 2, RowCount-2);
      Floats[3, RowCount-1] := ColumnSum(3, 2, RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 2, RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 2, RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 2, RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
      Floats[10,RowCount-1] := ColumnSum(10,2, RowCount-2);
      Floats[11,RowCount-1] := ColumnSum(11,2, RowCount-2);
      Floats[12,RowCount-1] := ColumnSum(12,2, RowCount-2);
      Floats[13,RowCount-1] := ColumnSum(13,2, RowCount-2);
      Floats[14,RowCount-1] := ColumnSum(14,2, RowCount-2);
      Floats[16,RowCount-1] := ColumnSum(16,2, RowCount-2);
      Floats[17,RowCount-1] := ColumnSum(17,2, RowCount-2);
      if (Floats[3, RowCount-1] = 0) or (Floats[14, RowCount-1] = 0) then begin
        Cells[15, RowCount-1] := '0';
      end else begin
        Cells[15, RowCount-1] := FormatFloat('#,##0.00',((Floats[14, RowCount-1] / Floats[3, RowCount-1]) * 100));
      end;
      if (Floats[13, RowCount-1] = 0) or (Floats[17, RowCount-1] = 0) then begin
        Cells[18, RowCount-1] := '0';
      end else begin
        Cells[18, RowCount-1] := FormatFloat('#,##0.00',((Floats[17, RowCount-1] / Floats[13, RowCount-1]) * 100));
      end;

      FloatingFooter.Invalidate;
    end else begin
      RowCount := 4;
    end;
  end;
  grdMain.Row := 2;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM1011.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM1011.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM1011.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    for i := 0 to 3 do MergeCells(i, 0, 1, 2);
    for i := 12 to 18 do MergeCells(i, 0, 1, 2);
    MergeCells(4, 0, 8, 1);
    Cells[4, 1] := '현 금';
    Cells[5, 1] := '카 드';
    Cells[6, 1] := '상품권';
    Cells[7, 1] := '교환증';
    Cells[8, 1] := '적립금';
    Cells[9, 1] := '교환권';
    Cells[10,1] := '모바일';
    Cells[11,1] := '특 판';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  cmbbxKind2.ItemIndex := 0;

  //--if (MainForm.UserCode <> '20191017001') and (MainForm.UserCode <> '20220925001') then begin
  grdMain.HideColumns(14, 18);
  grdMain.ColumnSize.Stretch := True;
  grdMain.ColumnSize.StretchColumn := 13;
  //--end;
end;

procedure TBM1011.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM1011.FormShow(Sender: TObject);
var
  i, nIndex : integer;
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM1011.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..14, 16, 17]) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [15, 18]) then HAlign := taCenter;
end;

end.
