unit uBM589;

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
  TBM589 = class(TForm)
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
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    Label4: TLabel;
    cmbbxKind1: TComboBox;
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
    procedure chkbxDv1SelectChange(Sender: TObject);
    procedure chkbxDv2SelectChange(Sender: TObject);
    procedure chkbxDv3SelectChange(Sender: TObject);
  private
    { Private declarations }
    StringArray : array of array of string;
    sea1, sea3, sea : Currency;
    smoney1, smoney3, smoney : Currency;
    sdiscount, sdcmoney, sbuymoney, srate : Currency;
    SummaryArray : array of array of Currency;
    aPage : integer;
  public
    { Public declarations }
  end;

var
  BM589: TBM589;
  SQLText, SQLText1, SQLText2, SQLText3, SQLText4 : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM589.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..12, 14, 15, 17, 19] then Format.Format := '#,##0';
  if GridCol in [13, 16, 18, 20] then Format.Format := '#0.00';
end;

procedure TBM589.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..1] then ExportCellAsString := True;
  if GridCol in [2..20] then ExportCellAsString := False;
end;

procedure TBM589.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM589.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '지점별 매출분석현황');
  grdMain.SetFocus;
end;

procedure TBM589.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
  KindSelect : string;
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
    SQLText1 := 'select branchcode, '
              + '  sum(commit_ea) as commit_ea, sum(commit_money) as commit_money, '
              + '  sum(sellout_ea) as sellout_ea, sum(sellout_money) as sellout_money, '
              + '  sum(cashbuy_ea) as cashbuy_ea, sum(cashbuy_money) as cashbuy_money, '
              + '  sum(discount_money) as discount_money, sum(sale_money) as sale_money, '
              + '  sum(buy_money) as buy_money, sum(vat_money) as vat_money, sum(vat_vat_money) as vat_vat_money, '
              + '  sum(buy_vat_money) as buy_vat_money '
              + 'from '
              + '( '
              + 'select sd.branchcode, '
              + '  nvl(sum(sd.commit_ea),0) as commit_ea, '
              + '  nvl(sum(sd.commit_money),0) as commit_money, '
              + '  nvl(sum(sd.sellout_ea),0) as sellout_ea, '
              + '  nvl(sum(sd.sellout_money),0) as sellout_money, '
              + '  nvl(sum(sd.cashbuy_ea),0) as cashbuy_ea, '
              + '  nvl(sum(sd.cashbuy_money),0) as cashbuy_money, '
              + '  nvl(sum(sd.dc_money),0) as discount_money, '
              + '  nvl(sum(sd.sale_cost),0) as sale_money, '
              + '  nvl(sum(sd.buy_money),0) as buy_money, '
              + '  nvl(sum(sd.vat_money),0) as vat_money, '
              + '  nvl(sum(sd.vat_vat_money),0) as vat_vat_money, '
              + '  nvl(sum(sd.buy_vat_money),0) as buy_vat_money '
              + 'from goods g, '
              + '  (select branchcode, sale_date, pos_no, salecode, salede_index, salediv_flag, goodscode, price, dc_price, '
              + '     sale_money, ea, bizcode, buy_rate, buydiv_flag, vat_flag, '
              + '     (price * ea) - (dc_price * ea) as dc_money, '
              + '     (dc_price * ea) as sale_cost, '
              + '     trunc(price * ea * buy_rate * 0.01) as buy_money, '
              + '     decode(vat_flag, ''D'', trunc(sale_money / 1.1), sale_money) as vat_money, '
              + '     decode(vat_flag, ''D'', sale_money - trunc((sale_money / 1.1)), 0) as vat_vat_money, '
              + '     decode(vat_flag, ''D'', trunc((price * buy_rate * ea * 0.01) / 1.1), trunc(price * buy_rate * ea * 0.01)) as buy_vat_money, '
              + '     nvl(decode(buydiv_flag, ''1'', ea), 0) as commit_ea, '
              + '     nvl(decode(buydiv_flag, ''1'', (price * ea)), 0) as commit_money, '
              + '     nvl(decode(buydiv_flag, ''2'', ea), 0) as sellout_ea, '
              + '     nvl(decode(buydiv_flag, ''2'', (price * ea)), 0) as sellout_money, '
              + '     nvl(decode(buydiv_flag, ''3'', ea), 0) as cashbuy_ea, '
              + '     nvl(decode(buydiv_flag, ''3'', (price * ea)), 0) as cashbuy_money '
              + '   from (select * from salede union all select * from tsalede) '
              + '  ) sd, branch bh '
              + 'where sd.branchcode = bh.branchcode '
              + '  and sd.goodscode = g.goodscode(+) '
              + '  and sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' '
              + '  and sd.salediv_flag in (''1'',''2'') ';
    if KindSelect = 'all' then begin
      SQLText1 := SQLText1
              + '     and bh.biz_kind in (''0'',''1'') ';
    end else if KindSelect = 'pos' then begin
      SQLText1 := SQLText1
              + '     and bh.biz_kind = ''0'' ';
    end else if KindSelect = 'online' then begin
            SQLText1 := SQLText1
              + '     and bh.biz_kind = ''1'' ';
    end;
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText1 := SQLText1
              + '  and sd.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText1 := SQLText1
              + '  and sd.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end;
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText1 := SQLText1
              + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText1 := SQLText1
              + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    SQLText1 := SQLText1
              + 'group by sd.branchcode '
              + ') '
              + 'group by branchcode ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText2 := 'select branchcode, '
              + '  sum(commit_ea) as commit_ea, sum(commit_money) as commit_money, '
              + '  sum(sellout_ea) as sellout_ea, sum(sellout_money) as sellout_money, '
              + '  sum(cashbuy_ea) as cashbuy_ea, sum(cashbuy_money) as cashbuy_money, '
              + '  sum(discount_money) as discount_money, sum(sale_money) as sale_money, '
              + '  sum(buy_money) as buy_money, sum(vat_money) as vat_money, sum(vat_vat_money) as vat_vat_money, '
              + '  sum(buy_vat_money) as buy_vat_money '
              + 'from '
              + '( '
              + 'select d.branchcode, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.commit_ea,(-1)*de.commit_ea)),0) as commit_ea, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.commit_money,(-1)*de.commit_money)),0) as commit_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.sellout_ea,(-1)*de.sellout_ea)),0) as sellout_ea, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.sellout_money,(-1)*de.sellout_money)),0) as sellout_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.cashbuy_ea,(-1)*de.cashbuy_ea)),0) as cashbuy_ea, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.cashbuy_money,(-1)*de.cashbuy_money)),0) as cashbuy_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.dc_money,(-1)*de.dc_money)),0) as discount_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.sale_cost,(-1)*de.sale_cost)),0) as sale_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.buy_money,(-1)*de.buy_money)),0) as buy_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.vat_money,(-1)*de.vat_money)),0) as vat_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.vat_vat_money,(-1)*de.vat_vat_money)),0) as vat_vat_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.buy_vat_money,(-1)*de.buy_vat_money)),0) as buy_vat_money '
              + 'from  goods g, '
              + '  (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '   from delivery d, biz b '
              + '   where d.bizcode = b.bizcode) d, '
              + '  (select branchcode, deli_no, deli_index, goodscode, price, offercost, deli_ea, bizcode, buyrate, buydiv_flag, vat_flag, '
              + '     (price * deli_ea) as sale_money, '
              + '     (price * deli_ea) - (offercost * deli_ea) as dc_money, '
              + '     (offercost * deli_ea) as sale_cost, '
              + '     trunc(price * deli_ea * buyrate * 0.01) as buy_money, '
              + '     decode(vat_flag, ''D'', trunc((offercost * deli_ea) / 1.1), (offercost * deli_ea)) as vat_money, '
              + '     decode(vat_flag, ''D'', (offercost * deli_ea) - trunc((offercost * deli_ea) / 1.1), 0) as vat_vat_money, '
              + '     decode(vat_flag, ''D'', trunc((price * buyrate * deli_ea * 0.01) / 1.1), trunc(price * buyrate * deli_ea * 0.01)) as buy_vat_money, '
              + '     nvl(decode(buydiv_flag, ''1'', deli_ea), 0) as commit_ea, nvl(decode(buydiv_flag, ''1'', deli_ea * price), 0) as commit_money, '
              + '     nvl(decode(buydiv_flag, ''2'', deli_ea), 0) as sellout_ea, nvl(decode(buydiv_flag, ''2'', deli_ea * price), 0) as sellout_money, '
              + '     nvl(decode(buydiv_flag, ''3'', deli_ea), 0) as cashbuy_ea, nvl(decode(buydiv_flag, ''3'', deli_ea * price), 0) as cashbuy_money '
              + '   from deliveryde) de '
              + 'where d.branchcode = de.branchcode '
              + '  and d.deli_no = de.deli_no '
              + '  and d.state_flag in (''2'',''4'') '
              + '  and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
              + '  and de.goodscode = g.goodscode(+) ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText2 := SQLText2
              + '  and d.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText2 := SQLText2
              + '  and d.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end;
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText2 := SQLText2
              + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    if (chkbxAllSelect.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''0'',''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''0'',''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''0'',''1'') ';
    end else if (chkbxDv1Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''0'',''2'') ';
    end else if (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind = ''0'' ';
    end else if (chkbxDv2Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind = ''1'' ';
    end else if (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind = ''2'' ';
    end;
    SQLText2 := SQLText2
              + 'group by d.branchcode '
              + ') '
              + 'group by branchcode ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText := 'select branchcode, '
             + '  sum(commit_ea) as commit_ea, sum(commit_money) as commit_money, '
             + '  sum(sellout_ea) as sellout_ea, sum(sellout_money) as sellout_money, '
             + '  sum(cashbuy_ea) as cashbuy_ea, sum(cashbuy_money) as cashbuy_money, '
             + '  sum(discount_money) as discount_money, sum(sale_money) as sale_money, '
             + '  sum(buy_money) as buy_money, sum(vat_money) as vat_money, sum(vat_vat_money) as vat_vat_money, '
             + '  sum(buy_vat_money) as buy_vat_money '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) '
             + 'group by branchcode '
             + 'order by branchcode ';
  end else if (chkbxPosSelect.Checked = True) and
     (chkbxDv1Select.Checked = False) and (chkbxDv2Select.Checked = False) then begin
    SQLText := SQLText1 + 'order by branchcode ';
  end else if (chkbxPosSelect.Checked = False) and
    ((chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True)) then begin
    SQLText := SQLText2 + 'order by branchcode ';
  end else begin
    SQLText := 'select branchcode, '
             + '  sum(commit_ea) as commit_ea, sum(commit_money) as commit_money, '
             + '  sum(sellout_ea) as sellout_ea, sum(sellout_money) as sellout_money, '
             + '  sum(cashbuy_ea) as cashbuy_ea, sum(cashbuy_money) as cashbuy_money, '
             + '  sum(discount_money) as discount_money, sum(sale_money) as sale_money, '
             + '  sum(buy_money) as buy_money, sum(vat_money) as vat_money, sum(vat_vat_money) as vat_vat_money, '
             + '  sum(buy_vat_money) as buy_vat_money '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) '
             + 'group by branchcode '
             + 'order by branchcode ';
  end;
  
  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 2 to RecordCount+1 do begin
        Cells[0,  i] := inttostr(i-1);
        Cells[1,  i] := FieldByName('branchcode').AsString;

        SQLText := 'select * from branch where branchcode = ''' + FieldByName('branchcode').AsString + ''' ';
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            Cells[1, i] := FieldByName('nickname').AsString;
          end;
        end;

        Floats[2, i] := FieldByName('commit_ea').AsCurrency;
        Floats[3, i] := FieldByName('commit_money').AsCurrency;
        Floats[4, i] := FieldByName('sellout_ea').AsCurrency + FieldByName('cashbuy_ea').AsCurrency;
        Floats[5, i] := FieldByName('sellout_money').AsCurrency + FieldByName('cashbuy_money').AsCurrency;
        Floats[6, i] := Floats[2,i] + Floats[4,i];
        Floats[7, i] := Floats[3,i] + Floats[5,i];
        Floats[8, i] := FieldByName('discount_money').AsCurrency;
        Floats[9, i] := FieldByName('sale_money').AsCurrency;

        Floats[10,i] := FieldByName('vat_vat_money').AsCurrency;
        Floats[11,i] := FieldByName('vat_money').AsCurrency;

        Floats[12,i] := FieldByName('buy_money').AsCurrency;

        Floats[14,i] := FieldByName('buy_money').AsCurrency - FieldByName('buy_vat_money').AsCurrency;
        Floats[15,i] := FieldByName('buy_vat_money').AsCurrency;

        Floats[17,i] := Floats[9, i] - Floats[12,i];
        Floats[19,i] := Floats[11,i] - Floats[15,i];

        if (Floats[9, i] = 0) or (Floats[12, i] = 0) then begin
          Cells[13, i] := '0';
          Cells[18, i] := '0';
        end else begin
          Cells[13, i] := FormatFloat('#,##0.00',((Floats[12, i] / Floats[9, i]) * 100));
          Cells[18, i] := FormatFloat('#,##0.00',((Floats[17, i] / Floats[9, i]) * 100));
        end;

        if (Floats[11, i] = 0) or (Floats[15, i] = 0) then begin
          Cells[16, i] := '0';
          Cells[20, i] := '0';
        end else begin
          Cells[16, i] := FormatFloat('#,##0.00',((Floats[15, i] / Floats[11, i]) * 100));
          Cells[20, i] := FormatFloat('#,##0.00',((Floats[19, i] / Floats[11, i]) * 100));
        end;

        Next;
      end;
      EndUpdate;

      Cells[0,  RowCount-1] := '합계';
      Cells[1,  RowCount-1] := '총 ' + CurrToStr(RowCount-3) +' 건';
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
      Floats[14,RowCount-1] := ColumnSum(14,2, RowCount-2);
      Floats[15,RowCount-1] := ColumnSum(15,2, RowCount-2);
      Floats[17,RowCount-1] := ColumnSum(17,2, RowCount-2);
      Floats[19,RowCount-1] := ColumnSum(19,2, RowCount-2);

      if (Floats[9, RowCount-1] = 0) or (Floats[12, RowCount-1] = 0) then begin
        Cells[13, RowCount-1] := '0';
        Cells[18, RowCount-1] := '0';
      end else begin
        Cells[13, RowCount-1] := FormatFloat('#,##0.00',((Floats[12,RowCount-1] / Floats[9,RowCount-1]) * 100));
        Cells[18, RowCount-1] := FormatFloat('#,##0.00',((Floats[17,RowCount-1] / Floats[9,RowCount-1]) * 100));
      end;
      if (Floats[11, RowCount-1] = 0) or (Floats[15, RowCount-1] = 0) then begin
        Cells[16, RowCount-1] := '0';
        Cells[20, RowCount-1] := '0';
      end else begin
        Cells[16, RowCount-1] := FormatFloat('#,##0.00',((Floats[15,RowCount-1] / Floats[11,RowCount-1]) * 100));
        Cells[20, RowCount-1] := FormatFloat('#,##0.00',((Floats[19,RowCount-1] / Floats[11,RowCount-1]) * 100));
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

procedure TBM589.chkbxAllSelectChange(Sender: TObject);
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

procedure TBM589.chkbxDv1SelectChange(Sender: TObject);
begin
  if chkbxDv1Select.Checked = True then begin
    chkbxDv1Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv1Select.Font.Color := clWhite;
  end;
end;

procedure TBM589.chkbxDv2SelectChange(Sender: TObject);
begin
  if chkbxDv2Select.Checked = True then begin
    chkbxDv2Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv2Select.Font.Color := clWhite;
  end;
end;

procedure TBM589.chkbxDv3SelectChange(Sender: TObject);
begin
  if chkbxDv3Select.Checked = True then begin
    chkbxDv3Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv3Select.Font.Color := clWhite;
  end;
end;

procedure TBM589.chkbxPOSSelectChange(Sender: TObject);
begin
  if chkbxPosSelect.Checked = True then begin
    chkbxPosSelect.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxPosSelect.Font.Color := clWhite;
  end;
end;

procedure TBM589.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM589.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM589.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    for i := 0 to 1 do MergeCells(i, 0, 1, 2);
    MergeCells(2, 0, 2, 1);
    MergeCells(4, 0, 2, 1);
    MergeCells(6, 0, 2, 1);
    for i := 2 to 7 do begin
      if i mod 2 = 0 then Cells[i, 1] := '수량';
      if i mod 2 = 1 then Cells[i, 1] := '금액';
    end;
    for i := 8 to 16 do MergeCells(i, 0, 1, 2);
    MergeCells(17, 0, 2, 1);
    Cells[17, 1] := '금액';
    Cells[18, 1] := '(%)';
    MergeCells(19, 0, 2, 1);
    Cells[19, 1] := '금액';
    Cells[20, 1] := '(%)';
  end;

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
    cmbbxKind1.ItemIndex := 0;
  end;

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
end;

procedure TBM589.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM589.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM589.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..12, 14, 15, 17, 19]) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [1, 13, 16, 18, 20]) then HAlign := taCenter;
end;

end.
