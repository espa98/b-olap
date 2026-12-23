unit uBM1019;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass, LMDButtonControl, LMDCustomCheckBox, LMDCheckBox;

type
  TBM1019 = class(TForm)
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
    grdMain: TAdvStringGrid;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label2: TLabel;
    cmbbxBranch: TComboBox;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    Label4: TLabel;
    cmbbxKind3: TComboBox;
    Kind2Panel: TLMDSimplePanel;
    chkbxAllSelect: TLMDCheckBox;
    chkbxPOSSelect: TLMDCheckBox;
    chkbxDv1Select: TLMDCheckBox;
    chkbxDv2Select: TLMDCheckBox;
    chkbxDv3Select: TLMDCheckBox;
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
    procedure chkbxAllSelectChange(Sender: TObject);
    procedure chkbxPOSSelectChange(Sender: TObject);
    procedure chkbxDv3SelectChange(Sender: TObject);
    procedure chkbxDv2SelectChange(Sender: TObject);
    procedure chkbxDv1SelectChange(Sender: TObject);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM1019: TBM1019;
  SQLText, SQLText1, SQLText2, SQLText3, SQLText4 : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM1019.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..18] then Format.Format := '#,##0';
end;

procedure TBM1019.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol = 0 then ExportCellAsString := True;
  if GridCol in [1..18] then ExportCellAsString := False;
end;

procedure TBM1019.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM1019.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM1019.btnFindClick(Sender: TObject);
var
  i : integer;
  KindSelect, xFromDate, xToDate : string;
begin
  if (chkbxPosSelect.Checked = False) and (chkbxDv1Select.Checked = False) and
     (chkbxDv2Select.Checked = False) and (chkbxDv3Select.Checked = False) then begin
    chkbxAllSelect.Checked := True;
  end;
  if (chkbxAllSelect.Checked = True) or ((chkbxPosSelect.Checked = True) and (chkbxDv3Select.Checked = True)) then begin
    KindSelect := 'all';
  end else if (chkbxPosSelect.Checked = True) and (chkbxDv3Select.Checked = False) then begin
    KindSelect := 'pos';
  end else if (chkbxPosSelect.Checked = False) and (chkbxDv3Select.Checked = True) then begin
    KindSelect := 'online';
  end;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  if (chkbxAllSelect.Checked = True) or (chkbxPosSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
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
              + '  select s.sale_date, '
              + '    nvl(count(s.salecode),0) as sale_cnt, '
              + '    0 as sale_ea, '
              + '    nvl(sum(s.dc_money),0) as sale_money, '
              + '    nvl(sum(s.cash_money - s.cash_repay - s.return_money),0) as cash_money, '
              + '    nvl(sum(s.card_money - s.card_repay + s.easypay_money - s.easypay_repay),0) as card_money, '
              + '    nvl(sum(s.coupon_money - s.coupon_repay),0) as coupon_money, '
              + '    nvl(sum(s.exchange_money - s.exchange_repay),0) as exchange_money, '
              + '    nvl(sum(s.mileage_money - s.mileage_repay),0) as mileage_money, '
              + '    nvl(sum(s.coupon1_money - s.coupon1_repay),0) as coupon1_money, '
              + '    nvl(sum(s.coupon2_money - s.coupon2_repay),0) as coupon2_money, '
              + '    0 as bill_money, 0 as vat_money, '
              + '    0 as buy_money, 0 as vat_vat_money, 0 as buy_vat_money '
              + '  from (select * from sale union all select * from tsale) s, branch bh '
              + '  where s.branchcode = bh.branchcode '
              + '    and s.cancel_flag = ''0'' '
              + '    and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' ';
    if KindSelect = 'all' then begin
      SQLText1 := SQLText1
              + '    and bh.biz_kind in (''0'',''1'') ';
    end else if KindSelect = 'pos' then begin
      SQLText1 := SQLText1
              + '    and bh.biz_kind = ''0'' ';
    end else if KindSelect = 'online' then begin
            SQLText1 := SQLText1
              + '    and bh.biz_kind = ''1'' ';
    end;
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText1 := SQLText1
              + '    and s.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText1 := SQLText1
              + '    and s.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText1 := SQLText1
              + '    and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    SQLText1 := SQLText1
              + '  group by s.sale_date '
              + ' union all '
              + '  select sale_date, 0 as sale_cnt, '
              + '    nvl(sum(ea),0) as sale_ea, '
              + '    0 as sale_money, 0 as cash_money, '
              + '    0 as card_money, 0 as coupon_money, '
              + '    0 as exchange_money, 0 as mileage_money, '
              + '    0 as coupon1_money, 0 as coupon2_money, '
              + '    0 as bill_money, sum(vat_money) as vat_money, '
              + '    nvl(sum(buy_money),0) as buy_money, '
              + '    nvl(sum(vat_vat_money),0) as vat_vat_money, '
              + '    nvl(sum(buy_vat_money),0) as buy_vat_money '
              + '  from (select s.sale_date, s.ea, decode(s.vat_flag, ''D'', trunc(s.sale_money / 1.1), s.sale_money) as vat_money, '
              + '          trunc(price * ea * buy_rate * 0.01) as buy_money, '
              + '          decode(vat_flag, ''D'', sale_money - trunc(sale_money / 1.1), 0) as vat_vat_money, '
              + '          decode(vat_flag, ''D'', trunc((price * buy_rate * ea * 0.01) / 1.1), trunc(price * buy_rate * ea * 0.01)) as buy_vat_money '
              + '        from (select * from salede union all select * from tsalede) s, branch bh '
              + '        where s.branchcode = bh.branchcode '
              + '          and s.salediv_flag in (''1'',''2'') '
              + '          and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' ';
    if KindSelect = 'all' then begin
      SQLText1 := SQLText1
              + '          and bh.biz_kind in (''0'',''1'') ';
    end else if KindSelect = 'pos' then begin
      SQLText1 := SQLText1
              + '          and bh.biz_kind = ''0'' ';
    end else if KindSelect = 'online' then begin
            SQLText1 := SQLText1
              + '          and bh.biz_kind = ''1'' ';
    end;
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText1 := SQLText1
              + '          and s.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText1 := SQLText1
              + '          and s.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText1 := SQLText1
              + '          and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    SQLText1 := SQLText1
              + '       ) '
              + '  group by sale_date '
              + '  ) '
              + 'group by sale_date ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True) or (chkbxDv3Select.Checked = True) then begin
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
              + '       decode(vat_flag, ''D'', trunc((offercost * deli_ea) / 1.1), (offercost * deli_ea))as vat_money, '
              + '       trunc(price * deli_ea * buyrate * 0.01) as buy_money, '
              + '       decode(vat_flag, ''D'', (offercost * deli_ea) - trunc((offercost * deli_ea) / 1.1), 0) as vat_vat_money, '
              + '       decode(vat_flag, ''D'', trunc((price * buyrate * deli_ea * 0.01) / 1.1), trunc(price * buyrate * deli_ea * 0.01)) as buy_vat_money '
              + '     from deliveryde) de '
              + '  where d.branchcode = de.branchcode '
              + '    and d.deli_no = de.deli_no '
              + '    and d.state_flag in (''2'',''4'') '
              + '    and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText2 := SQLText2
              + '    and d.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText2 := SQLText2
              + '    and d.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText2 := SQLText2
              + '    and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    if (chkbxAllSelect.Checked = True) then begin
      SQLText2 := SQLText2
              + '    and d.style_kind in (''0'',''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '    and d.style_kind in (''0'',''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '    and d.style_kind in (''0'',''1'') ';
    end else if (chkbxDv1Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '    and d.style_kind in (''0'',''2'') ';
    end else if (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '    and d.style_kind in (''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '    and d.style_kind = ''0'' ';
    end else if (chkbxDv2Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '    and d.style_kind = ''1'' ';
    end else if (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '    and d.style_kind = ''2'' ';
    end;

    SQLText2 := SQLText2
              + '  group by d.complete_date '
              + '  ) '
              + 'group by sale_date ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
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
  end else if (chkbxPosSelect.Checked = True) and
     (chkbxDv1Select.Checked = False) and (chkbxDv2Select.Checked = False) then begin
    SQLText := SQLText1 + 'order by sale_date ';
  end else if (chkbxPosSelect.Checked = False) and
    ((chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True)) then begin
    SQLText := SQLText2 + 'order by sale_date ';
  end else begin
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

procedure TBM1019.chkbxAllSelectChange(Sender: TObject);
begin
  if chkbxAllSelect.Checked = True then begin
    chkbxAllSelect.Font.Color := clYellow;
    chkbxPosSelect.Checked := False;
    chkbxDv1Select.Checked := False;
    chkbxDv2Select.Checked := False;
    chkbxDv3Select.Checked := False;
  end else begin
    chkbxAllSelect.Font.Color := clWhite;
    if (chkbxPosSelect.Checked = False) and (chkbxDv1Select.Checked = False) and
       (chkbxDv2Select.Checked = False) and (chkbxDv3Select.Checked = False) then begin
      chkbxAllSelect.Checked := True;
      chkbxAllSelect.Font.Color := clYellow;
    end;
  end;
end;

procedure TBM1019.chkbxDv1SelectChange(Sender: TObject);
begin
  if chkbxDv1Select.Checked = True then begin
    chkbxDv1Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv1Select.Font.Color := clWhite;
  end;
end;

procedure TBM1019.chkbxDv2SelectChange(Sender: TObject);
begin
  if chkbxDv2Select.Checked = True then begin
    chkbxDv2Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv2Select.Font.Color := clWhite;
  end;
end;

procedure TBM1019.chkbxDv3SelectChange(Sender: TObject);
begin
  if chkbxDv3Select.Checked = True then begin
    chkbxDv3Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv3Select.Font.Color := clWhite;
  end;
end;

procedure TBM1019.chkbxPOSSelectChange(Sender: TObject);
begin
  if chkbxPosSelect.Checked = True then begin
    chkbxPosSelect.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxPosSelect.Font.Color := clWhite;
  end;
end;

procedure TBM1019.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM1019.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM1019.FormCreate(Sender: TObject);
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
  
  SQLText := 'select * from branch_branch order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind3.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind3.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind3.ItemIndex := 0;
  end;

  if (MainForm.UserLevel3 <> 'N') then begin
    cmbbxKind3.Visible := False;
    cmbbxKind3.Enabled := False;
    Label2.Left := Label2.Left - 90;
    Label52.Left := Label52.Left - 90;
    dtpFromDate.Left := dtpFromDate.Left - 90;
    dtpToDate.Left := dtpToDate.Left - 90;
    Kind2Panel.Left := Kind2Panel.Left - 90;
  end else begin
    cmbbxKind3.Visible := True;
    cmbbxKind3.Enabled := True;
  end;

  chkbxAllSelect.Checked := True;
  chkbxPosSelect.Checked := False;
  chkbxDv1Select.Checked := False;
  chkbxDv2Select.Checked := False;
  chkbxDv3Select.Checked := False;

  if (MainForm.UserCode <> '20191017001') and (MainForm.UserCode <> '20220925001') then grdMain.HideColumns(14, 18);
end;

procedure TBM1019.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM1019.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM1019.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..14, 16, 17]) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [15, 18]) then HAlign := taCenter;
end;

procedure TBM1019.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 1) then begin
    if grdMain.Floats[3, ARow] <> (grdMain.Floats[4, ARow] + grdMain.Floats[5, ARow]
        + grdMain.Floats[6, ARow] + grdMain.Floats[7, ARow] + grdMain.Floats[8, ARow]
        + grdMain.Floats[9, ARow] + grdMain.Floats[10, ARow] + grdMain.Floats[11, ARow]) then begin
      AFont.Color := clRed;
    end;
  end;
end;

end.
