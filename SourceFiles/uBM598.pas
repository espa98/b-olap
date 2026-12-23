unit uBM598;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel, frxClass,
  LMDButtonControl, LMDCustomCheckBox, LMDCheckBox;

type
  TBM598 = class(TForm)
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
    cmbbxKind3: TComboBox;
    Label4: TLabel;
    edtFindText: TEdit;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Label5: TLabel;
    cmbbxKind1: TComboBox;
    Kind2Panel: TLMDSimplePanel;
    chkbxAllSelect: TLMDCheckBox;
    chkbxPOSSelect: TLMDCheckBox;
    chkbxDv1Select: TLMDCheckBox;
    chkbxDv2Select: TLMDCheckBox;
    chkbxDv3Select: TLMDCheckBox;
    grdSummary: TAdvStringGrid;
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
    procedure grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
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
  BM598: TBM598;
  SQLText, SQLText1, SQLText2, SQLText3, SQLText4 : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM598.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [3..13, 15, 16] then Format.Format := '#,##0';
  if GridCol in [14, 17] then Format.Format := '#0.00';
end;

procedure TBM598.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..2] then ExportCellAsString := True;
  if GridCol in [3..17] then ExportCellAsString := False;
end;

procedure TBM598.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM598.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[2, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport3(grdSummary, grdMain, AdvGridExcelIO1, '매입처별 매출분석현황');
  grdMain.SetFocus;
end;

procedure TBM598.btnFindClick(Sender: TObject);
var
  i, j, k, fr, tr, nCnt : integer;
  xFromDate, xToDate : string;
  tmpBizcode : string;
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
  GridClear(grdSummary);

  if (chkbxAllSelect.Checked = True) or (chkbxPosSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText1 := 'select bizcode, name, branchcode, '
              + '  sum(commit_ea) as commit_ea, sum(commit_money) as commit_money, '
              + '  sum(sellout_ea) as sellout_ea, sum(sellout_money) as sellout_money, '
              + '  sum(cashbuy_ea) as cashbuy_ea, sum(cashbuy_money) as cashbuy_money, '
              + '  sum(discount_money) as discount_money, sum(sale_money) as sale_money, '
              + '  sum(buy_money) as buy_money, sum(vat_money) as vat_money, sum(vat_vat_money) as vat_vat_money, '
              + '  sum(buy_vat_money) as buy_vat_money '
              + 'from '
              + '( '
              + 'select sd.bizcode, nvl(b.name,sd.bizcode) as name, sd.branchcode, '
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
              + 'from biz b, '
              + '  (select sd.branchcode, sd.sale_date, sd.pos_no, sd.salecode, sd.salede_index, sd.salediv_flag, sd.goodscode, sd.price, sd.dc_price, '
              + '     sd.sale_money, sd.ea, sd.bizcode, sd.buy_rate, sd.buydiv_flag, sd.vat_flag, '
              + '     (sd.price * sd.ea) - (sd.dc_price * sd.ea) as dc_money, '
              + '     (sd.dc_price * sd.ea) as sale_cost, '
              + '     trunc(sd.price * sd.ea * sd.buy_rate * 0.01) as buy_money, '
              + '     decode(sd.vat_flag, ''D'', round(sd.sale_money / 1.1), sd.sale_money) as vat_money, '
              + '     decode(sd.vat_flag, ''D'', sd.sale_money - round(sd.sale_money / 1.1), 0) as vat_vat_money, '
              + '     decode(sd.vat_flag, ''D'', round((sd.price * sd.buy_rate * sd.ea * 0.01) / 1.1), round(sd.price * sd.buy_rate * sd.ea * 0.01)) as buy_vat_money, '
              + '     nvl(decode(sd.buydiv_flag, ''1'', sd.ea), 0) as commit_ea, '
              + '     nvl(decode(sd.buydiv_flag, ''1'', (sd.price * sd.ea)), 0) as commit_money, '
              + '     nvl(decode(sd.buydiv_flag, ''2'', sd.ea), 0) as sellout_ea, '
              + '     nvl(decode(sd.buydiv_flag, ''2'', (sd.price * sd.ea)), 0) as sellout_money, '
              + '     nvl(decode(sd.buydiv_flag, ''3'', sd.ea), 0) as cashbuy_ea, '
              + '     nvl(decode(sd.buydiv_flag, ''3'', (sd.price * sd.ea)), 0) as cashbuy_money '
              + '   from (select * from salede union all select * from tsalede) sd, goods g, branch bh '
              + '   where sd.branchcode = bh.branchcode '
              + '     and sd.goodscode = g.goodscode(+) '
              + '     and sd.salediv_flag in (''1'',''2'') '
              + '     and sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' ';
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
              + '     and sd.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText1 := SQLText1
              + '     and sd.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end;
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText1 := SQLText1
              + '     and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    SQLText1 := SQLText1
              + '  ) sd '
              + 'where sd.bizcode = b.bizcode(+) ';
    if Length(Trim(edtFindText.Text)) <> 0 then begin
      SQLText1 := SQLText1
              + '  and b.name like ''%' + edtFindText.Text + '%'' ';
    end;
    SQLText1 := SQLText1
              + 'group by sd.bizcode, b.name, sd.branchcode '
              + ') '
              + 'group by bizcode, name, branchcode ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText2 := 'select bizcode, name, branchcode, '
              + '  sum(commit_ea) as commit_ea, sum(commit_money) as commit_money, '
              + '  sum(sellout_ea) as sellout_ea, sum(sellout_money) as sellout_money, '
              + '  sum(cashbuy_ea) as cashbuy_ea, sum(cashbuy_money) as cashbuy_money, '
              + '  sum(discount_money) as discount_money, sum(sale_money) as sale_money, '
              + '  sum(buy_money) as buy_money, sum(vat_money) as vat_money, sum(vat_vat_money) as vat_vat_money, '
              + '  sum(buy_vat_money) as buy_vat_money '
              + 'from '
              + '( '
              + 'select de.bizcode, nvl(b.name,de.bizcode) as name, d.branchcode, '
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
              + 'from biz b, goods g, '
              + '  (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '   from delivery d, biz b '
              + '   where d.bizcode = b.bizcode) d, '
              + '  (select branchcode, deli_no, deli_index, goodscode, price, offercost, deli_ea, bizcode, buyrate, buydiv_flag, vat_flag, '
              + '     (price * deli_ea) as sale_money, '
              + '     (price * deli_ea) - (offercost * deli_ea) as dc_money, '
              + '     (offercost * deli_ea) as sale_cost, '
              + '     trunc(price * deli_ea * buyrate * 0.01) as buy_money, '
              + '     decode(vat_flag, ''D'', round((offercost * deli_ea) / 1.1), (offercost * deli_ea)) as vat_money, '
              + '     decode(vat_flag, ''D'', (offercost * deli_ea) - round((offercost * deli_ea) / 1.1), 0) as vat_vat_money, '
              + '     decode(vat_flag, ''D'', round((price * buyrate * deli_ea * 0.01) / 1.1), round(price * buyrate * deli_ea * 0.01)) as buy_vat_money, '
              + '     nvl(decode(buydiv_flag, ''1'', deli_ea), 0) as commit_ea, nvl(decode(buydiv_flag, ''1'', deli_ea * price), 0) as commit_money, '
              + '     nvl(decode(buydiv_flag, ''2'', deli_ea), 0) as sellout_ea, nvl(decode(buydiv_flag, ''2'', deli_ea * price), 0) as sellout_money, '
              + '     nvl(decode(buydiv_flag, ''3'', deli_ea), 0) as cashbuy_ea, nvl(decode(buydiv_flag, ''3'', deli_ea * price), 0) as cashbuy_money '
              + '   from deliveryde) de '
              + 'where d.branchcode = de.branchcode '
              + '  and d.deli_no = de.deli_no '
              + '  and d.state_flag in (''2'',''4'') '
              + '  and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText2 := SQLText2
              + '  and d.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText2 := SQLText2
              + '  and d.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end;
    SQLText2 := SQLText2
              + '  and de.bizcode = b.bizcode(+) '
              + '  and de.goodscode = g.goodscode ';
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText2 := SQLText2
              + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    if Length(Trim(edtFindText.Text)) <> 0 then begin
      SQLText2 := SQLText2
              + '  and b.name like ''%' + edtFindText.Text + '%'' ';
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
              + 'group by de.bizcode, b.name, d.branchcode '
              + ') '
              + 'group by bizcode, name, branchcode ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText := 'select s.bizcode, s.name, s.branchcode, b.nickname as branchname, '
             + '  sum(s.commit_ea) as commit_ea, sum(s.commit_money) as commit_money, '
             + '  sum(s.sellout_ea) as sellout_ea, sum(s.sellout_money) as sellout_money, '
             + '  sum(s.cashbuy_ea) as cashbuy_ea, sum(s.cashbuy_money) as cashbuy_money, '
             + '  sum(s.discount_money) as discount_money, sum(s.sale_money) as sale_money, '
             + '  sum(s.buy_money) as buy_money, sum(s.vat_money) as vat_money, sum(s.vat_vat_money) as vat_vat_money, '
             + '  sum(s.buy_vat_money) as buy_vat_money '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) s, branch b '
             + 'where s.branchcode = b.branchcode '
             + 'group by s.bizcode, s.name, s.branchcode, b.nickname '
             + 'order by s.name, s.bizcode, s.branchcode ';
  end else if (chkbxPosSelect.Checked = True) and
     (chkbxDv1Select.Checked = False) and (chkbxDv2Select.Checked = False) then begin
    SQLText := 'select s.bizcode, s.name, s.branchcode, b.nickname as branchname, '
             + '  sum(s.commit_ea) as commit_ea, sum(s.commit_money) as commit_money, '
             + '  sum(s.sellout_ea) as sellout_ea, sum(s.sellout_money) as sellout_money, '
             + '  sum(s.cashbuy_ea) as cashbuy_ea, sum(s.cashbuy_money) as cashbuy_money, '
             + '  sum(s.discount_money) as discount_money, sum(s.sale_money) as sale_money, '
             + '  sum(s.buy_money) as buy_money, sum(s.vat_money) as vat_money, sum(s.vat_vat_money) as vat_vat_money, '
             + '  sum(s.buy_vat_money) as buy_vat_money '
             + 'from '
             + ' ( '
             + SQLText1
             + ' ) s, branch b '
             + 'where s.branchcode = b.branchcode '
             + 'group by s.bizcode, s.name, s.branchcode, b.nickname '
             + 'order by s.name, s.bizcode, s.branchcode ';
  end else if (chkbxPosSelect.Checked = False) and
    ((chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True)) then begin
    SQLText := 'select s.bizcode, s.name, s.branchcode, b.nickname as branchname, '
             + '  sum(s.commit_ea) as commit_ea, sum(s.commit_money) as commit_money, '
             + '  sum(s.sellout_ea) as sellout_ea, sum(s.sellout_money) as sellout_money, '
             + '  sum(s.cashbuy_ea) as cashbuy_ea, sum(s.cashbuy_money) as cashbuy_money, '
             + '  sum(s.discount_money) as discount_money, sum(s.sale_money) as sale_money, '
             + '  sum(s.buy_money) as buy_money, sum(s.vat_money) as vat_money, sum(s.vat_vat_money) as vat_vat_money, '
             + '  sum(s.buy_vat_money) as buy_vat_money '
             + 'from '
             + ' ( '
             + SQLText2
             + ' ) s, branch b '
             + 'where s.branchcode = b.branchcode '
             + 'group by s.bizcode, s.name, s.branchcode, b.nickname '
             + 'order by s.name, s.bizcode, s.branchcode ';
  end else begin
    SQLText := 'select s.bizcode, s.name, s.branchcode, b.nickname as branchname, '
             + '  sum(s.commit_ea) as commit_ea, sum(s.commit_money) as commit_money, '
             + '  sum(s.sellout_ea) as sellout_ea, sum(s.sellout_money) as sellout_money, '
             + '  sum(s.cashbuy_ea) as cashbuy_ea, sum(s.cashbuy_money) as cashbuy_money, '
             + '  sum(s.discount_money) as discount_money, sum(s.sale_money) as sale_money, '
             + '  sum(s.buy_money) as buy_money, sum(s.vat_money) as vat_money, sum(s.vat_vat_money) as vat_vat_money, '
             + '  sum(s.buy_vat_money) as buy_vat_money '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) s, branch b '
             + 'where s.branchcode = b.branchcode '
             + 'group by s.bizcode, s.name, s.branchcode, b.nickname '
             + 'order by s.name, s.bizcode, s.branchcode ';
  end;

  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      i := 2;
      fr := 0;
      tr := 0;
      nCnt := 0;
      tmpBizcode := '';
      RowCount := RecordCount+2;
      BeginUpdate;
      while not Eof do begin
        if tmpBizcode = '' then begin
          Inc(nCnt);
          Cells[0, i] := IntToStr(nCnt);
          Cells[1, i] := FieldByName('name').AsString;
          tmpBizcode := fieldbyname('bizcode').asstring;
          fr := i;
          tr := 1;
        end;
        if tmpBizcode <> fieldbyname('bizcode').asstring then begin
          MergeCells(0, fr, 1, (tr-fr)+1);
          MergeCells(1, fr, 1, (tr-fr)+1);
          RowCount := RowCount+1;
          Cells[2, i] := '소계';
          FontStyles[2, i] := FontStyles[2, i] + [fsBold];

          for k := 3 to 17 do begin
            if k in [14, 17] then Continue;
            Floats[k, i] := ColumnSum(k, fr, tr);
            FontStyles[k, i] := FontStyles[k, i] + [fsBold];
          end;

          if (Floats[10, i] = 0) or (Floats[13, i] = 0) then begin
            Cells[14, i] := '0';
          end else begin
            Cells[14, i] := FormatFloat('#,##0.00',((Floats[13, i] / Floats[10, i]) * 100));
          end;
          FontStyles[14, i] := FontStyles[14, i] + [fsBold];

          if (Floats[12, i] = 0) or (Floats[16, i] = 0) then begin
            Cells[17, i] := '0';
          end else begin
            Cells[17, i] := FormatFloat('#,##0.00',((Floats[16, i] / Floats[12, i]) * 100));
          end;
          FontStyles[17, i] := FontStyles[17, i] + [fsBold];

          tmpBizcode := fieldbyname('bizcode').asstring;
          Inc(i);
          Inc(nCnt);
          Cells[0, i] := IntToStr(nCnt);
          Cells[1, i] := fieldbyname('name').asstring;
          fr := i;
        end;

        //--Cells[0,  i] := inttostr(i-1);
        //--Cells[1,  i] := FieldByName('name').AsString;
        Cells[2,  i] := FieldByName('branchname').AsString;
        Floats[3, i] := FieldByName('commit_ea').AsCurrency;
        Floats[4, i] := FieldByName('commit_money').AsCurrency;
        Floats[5, i] := FieldByName('sellout_ea').AsCurrency + FieldByName('cashbuy_ea').AsCurrency;
        Floats[6, i] := FieldByName('sellout_money').AsCurrency + FieldByName('cashbuy_money').AsCurrency;
        Floats[7, i] := Floats[3, i] + Floats[5, i];
        Floats[8, i] := Floats[4, i] + Floats[6, i];
        Floats[9, i] := FieldByName('discount_money').AsCurrency;
        Floats[10,i] := FieldByName('sale_money').AsCurrency;

        Floats[11,i] := FieldByName('vat_vat_money').AsCurrency;
        Floats[12,i] := FieldByName('vat_money').AsCurrency;

        Floats[13,i] := FieldByName('buy_money').AsCurrency;
        if (Floats[10, i] = 0) or (Floats[13, i] = 0) then begin
          Cells[14, i] := '0';
        end else begin
          Cells[14, i] := FormatFloat('#,##0.00',((Floats[13, i] / Floats[10, i]) * 100));
        end;

        Floats[15,i] := FieldByName('buy_money').AsCurrency - FieldByName('buy_vat_money').AsCurrency;
        Floats[16,i] := FieldByName('buy_vat_money').AsCurrency;

        if (Floats[12, i] = 0) or (Floats[16, i] = 0) then begin
          Cells[17, i] := '0';
        end else begin
          Cells[17, i] := FormatFloat('#,##0.00',((Floats[16, i] / Floats[12, i]) * 100));
        end;

        Inc(i);
        tr := i;
        Next;
      end;

      MergeCells(0, fr, 1, (tr-fr)+1);
      MergeCells(1, fr, 1, (tr-fr)+1);
      RowCount := RowCount+1;
      Cells[2, i] := '소계';
      FontStyles[2, i] := FontStyles[2, i] + [fsBold];

      for k := 3 to 17 do begin
        if k in [14, 17] then Continue;
        Floats[k, i] := ColumnSum(k, fr, tr);
        FontStyles[k, i] := FontStyles[k, i] + [fsBold];
      end;

      if (Floats[10, i] = 0) or (Floats[13, i] = 0) then begin
        Cells[14, i] := '0';
      end else begin
        Cells[14, i] := FormatFloat('#,##0.00',((Floats[13, i] / Floats[10, i]) * 100));
      end;
      FontStyles[14, i] := FontStyles[14, i] + [fsBold];

      if (Floats[12, i] = 0) or (Floats[16, i] = 0) then begin
        Cells[17, i] := '0';
      end else begin
        Cells[17, i] := FormatFloat('#,##0.00',((Floats[16, i] / Floats[12, i]) * 100));
      end;
      FontStyles[17, i] := FontStyles[17, i] + [fsBold];
      EndUpdate;
    end else begin
      MessageBox(Handle, '검색된 자료가 없습니다!!', '확인', MB_OK+MB_ICONERROR);
      RowCount := 3;
      grdMain.Row := 2;
      grdMain.SetFocus;
      Screen.Cursor := crDefault;
      Exit;
    end;
  end;
  grdMain.Row := 2;
  grdMain.SetFocus;

  //--Summary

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
              + 'from biz b, '
              + '  (select sd.branchcode, sd.sale_date, sd.pos_no, sd.salecode, sd.salede_index, sd.salediv_flag, sd.goodscode, sd.price, sd.dc_price, '
              + '     sd.sale_money, sd.ea, sd.bizcode, sd.buy_rate, sd.buydiv_flag, sd.vat_flag, '
              + '     (sd.price * sd.ea) - (sd.dc_price * sd.ea) as dc_money, '
              + '     (sd.dc_price * sd.ea) as sale_cost, '
              + '     trunc(sd.price * sd.ea * sd.buy_rate * 0.01) as buy_money, '
              + '     decode(sd.vat_flag, ''D'', round(sd.sale_money / 1.1), sd.sale_money) as vat_money, '
              + '     decode(sd.vat_flag, ''D'', sd.sale_money - round(sd.sale_money / 1.1), 0) as vat_vat_money, '
              + '     decode(sd.vat_flag, ''D'', round((sd.price * sd.buy_rate * sd.ea * 0.01) / 1.1), round(sd.price * sd.buy_rate * sd.ea * 0.01)) as buy_vat_money, '
              + '     nvl(decode(sd.buydiv_flag, ''1'', sd.ea), 0) as commit_ea, '
              + '     nvl(decode(sd.buydiv_flag, ''1'', (sd.price * sd.ea)), 0) as commit_money, '
              + '     nvl(decode(sd.buydiv_flag, ''2'', sd.ea), 0) as sellout_ea, '
              + '     nvl(decode(sd.buydiv_flag, ''2'', (sd.price * sd.ea)), 0) as sellout_money, '
              + '     nvl(decode(sd.buydiv_flag, ''3'', sd.ea), 0) as cashbuy_ea, '
              + '     nvl(decode(sd.buydiv_flag, ''3'', (sd.price * sd.ea)), 0) as cashbuy_money '
              + '   from (select * from salede union all select * from tsalede) sd, goods g, branch bh '
              + '   where sd.branchcode = bh.branchcode '
              + '     and sd.goodscode = g.goodscode(+) '
              + '     and sd.salediv_flag in (''1'',''2'') '
              + '     and sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' ';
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
              + '     and sd.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText1 := SQLText1
              + '     and sd.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end;
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText1 := SQLText1
              + '     and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText1 := SQLText1
              + '     and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    SQLText1 := SQLText1
              + '  ) sd '
              + 'where sd.bizcode = b.bizcode(+) ';
    if Length(Trim(edtFindText.Text)) <> 0 then begin
      SQLText1 := SQLText1
              + '  and b.name like ''%' + edtFindText.Text + '%'' ';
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
              + 'from biz b, goods g, '
              + '  (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '   from delivery d, biz b '
              + '   where d.bizcode = b.bizcode) d, '
              + '  (select branchcode, deli_no, deli_index, goodscode, price, offercost, deli_ea, bizcode, buyrate, buydiv_flag, vat_flag, '
              + '     (price * deli_ea) as sale_money, '
              + '     (price * deli_ea) - (offercost * deli_ea) as dc_money, '
              + '     (offercost * deli_ea) as sale_cost, '
              + '     trunc(price * deli_ea * buyrate * 0.01) as buy_money, '
              + '     decode(vat_flag, ''D'', round((offercost * deli_ea) / 1.1), (offercost * deli_ea)) as vat_money, '
              + '     decode(vat_flag, ''D'', (offercost * deli_ea) - round((offercost * deli_ea) / 1.1), 0) as vat_vat_money, '
              + '     decode(vat_flag, ''D'', round((price * buyrate * deli_ea * 0.01) / 1.1), round(price * buyrate * deli_ea * 0.01)) as buy_vat_money, '
              + '     nvl(decode(buydiv_flag, ''1'', deli_ea), 0) as commit_ea, nvl(decode(buydiv_flag, ''1'', deli_ea * price), 0) as commit_money, '
              + '     nvl(decode(buydiv_flag, ''2'', deli_ea), 0) as sellout_ea, nvl(decode(buydiv_flag, ''2'', deli_ea * price), 0) as sellout_money, '
              + '     nvl(decode(buydiv_flag, ''3'', deli_ea), 0) as cashbuy_ea, nvl(decode(buydiv_flag, ''3'', deli_ea * price), 0) as cashbuy_money '
              + '   from deliveryde) de '
              + 'where d.branchcode = de.branchcode '
              + '  and d.deli_no = de.deli_no '
              + '  and d.state_flag in (''2'',''4'') '
              + '  and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText2 := SQLText2
              + '  and d.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText2 := SQLText2
              + '  and d.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end;
    SQLText2 := SQLText2
              + '  and de.bizcode = b.bizcode(+) '
              + '  and de.goodscode = g.goodscode ';
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText2 := SQLText2
              + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    if Length(Trim(edtFindText.Text)) <> 0 then begin
      SQLText2 := SQLText2
              + '  and b.name like ''%' + edtFindText.Text + '%'' ';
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
    SQLText := 'select s.branchcode, b.nickname as branchname, '
             + '  sum(s.commit_ea) as commit_ea, sum(s.commit_money) as commit_money, '
             + '  sum(s.sellout_ea) as sellout_ea, sum(s.sellout_money) as sellout_money, '
             + '  sum(s.cashbuy_ea) as cashbuy_ea, sum(s.cashbuy_money) as cashbuy_money, '
             + '  sum(s.discount_money) as discount_money, sum(s.sale_money) as sale_money, '
             + '  sum(s.buy_money) as buy_money, sum(s.vat_money) as vat_money, sum(s.vat_vat_money) as vat_vat_money, '
             + '  sum(s.buy_vat_money) as buy_vat_money '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) s, branch b '
             + 'where s.branchcode = b.branchcode '
             + 'group by s.branchcode, b.nickname '
             + 'order by s.branchcode ';
  end else if (chkbxPosSelect.Checked = True) and
     (chkbxDv1Select.Checked = False) and (chkbxDv2Select.Checked = False) then begin
    SQLText := 'select s.branchcode, b.nickname as branchname, '
             + '  sum(s.commit_ea) as commit_ea, sum(s.commit_money) as commit_money, '
             + '  sum(s.sellout_ea) as sellout_ea, sum(s.sellout_money) as sellout_money, '
             + '  sum(s.cashbuy_ea) as cashbuy_ea, sum(s.cashbuy_money) as cashbuy_money, '
             + '  sum(s.discount_money) as discount_money, sum(s.sale_money) as sale_money, '
             + '  sum(s.buy_money) as buy_money, sum(s.vat_money) as vat_money, sum(s.vat_vat_money) as vat_vat_money, '
             + '  sum(s.buy_vat_money) as buy_vat_money '
             + 'from '
             + ' ( '
             + SQLText1
             + ' ) s, branch b '
             + 'where s.branchcode = b.branchcode '
             + 'group by s.branchcode, b.nickname '
             + 'order by s.branchcode ';
  end else if (chkbxPosSelect.Checked = False) and
    ((chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True)) then begin
    SQLText := 'select s.branchcode, b.nickname as branchname, '
             + '  sum(s.commit_ea) as commit_ea, sum(s.commit_money) as commit_money, '
             + '  sum(s.sellout_ea) as sellout_ea, sum(s.sellout_money) as sellout_money, '
             + '  sum(s.cashbuy_ea) as cashbuy_ea, sum(s.cashbuy_money) as cashbuy_money, '
             + '  sum(s.discount_money) as discount_money, sum(s.sale_money) as sale_money, '
             + '  sum(s.buy_money) as buy_money, sum(s.vat_money) as vat_money, sum(s.vat_vat_money) as vat_vat_money, '
             + '  sum(s.buy_vat_money) as buy_vat_money '
             + 'from '
             + ' ( '
             + SQLText2
             + ' ) s, branch b '
             + 'where s.branchcode = b.branchcode '
             + 'group by s.branchcode, b.nickname '
             + 'order by s.branchcode ';
  end else begin
    SQLText := 'select s.branchcode, b.nickname as branchname, '
             + '  sum(s.commit_ea) as commit_ea, sum(s.commit_money) as commit_money, '
             + '  sum(s.sellout_ea) as sellout_ea, sum(s.sellout_money) as sellout_money, '
             + '  sum(s.cashbuy_ea) as cashbuy_ea, sum(s.cashbuy_money) as cashbuy_money, '
             + '  sum(s.discount_money) as discount_money, sum(s.sale_money) as sale_money, '
             + '  sum(s.buy_money) as buy_money, sum(s.vat_money) as vat_money, sum(s.vat_vat_money) as vat_vat_money, '
             + '  sum(s.buy_vat_money) as buy_vat_money '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) s, branch b '
             + 'where s.branchcode = b.branchcode '
             + 'group by s.branchcode, b.nickname '
             + 'order by s.branchcode ';
  end;

  with dm1.OraQuery3, grdSummary do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := recordCount+1;
    BeginUpdate;
    for i := 0 to RowCount -1 do begin
      MergeCells(0, i, 3, 1);
      Cells[1,  i] := FieldByName('branchname').AsString;
      Floats[3, i] := FieldByName('commit_ea').AsCurrency;
      Floats[4, i] := FieldByName('commit_money').AsCurrency;
      Floats[5, i] := FieldByName('sellout_ea').AsCurrency + FieldByName('cashbuy_ea').AsCurrency;
      Floats[6, i] := FieldByName('sellout_money').AsCurrency + FieldByName('cashbuy_money').AsCurrency;
      Floats[7, i] := Floats[3, i] + Floats[5, i];
      Floats[8, i] := Floats[4, i] + Floats[6, i];
      Floats[9, i] := FieldByName('discount_money').AsCurrency;
      Floats[10,i] := FieldByName('sale_money').AsCurrency;

      Floats[11,i] := FieldByName('vat_vat_money').AsCurrency;
      Floats[12,i] := FieldByName('vat_money').AsCurrency;

      Floats[13,i] := FieldByName('buy_money').AsCurrency;
      if (Floats[10, i] = 0) or (Floats[13, i] = 0) then begin
        Cells[14, i] := '0';
      end else begin
        Cells[14, i] := FormatFloat('#,##0.00',((Floats[13, i] / Floats[10, i]) * 100));
      end;

      Floats[15,i] := FieldByName('buy_money').AsCurrency - FieldByName('buy_vat_money').AsCurrency;
      Floats[16,i] := FieldByName('buy_vat_money').AsCurrency;

      if (Floats[12, i] = 0) or (Floats[16, i] = 0) then begin
        Cells[17, i] := '0';
      end else begin
        Cells[17, i] := FormatFloat('#,##0.00',((Floats[16, i] / Floats[12, i]) * 100));
      end;
      Next;
    end;

    EndUpdate;

    MergeCells(0, RowCount-1, 3, 1);
    Cells[1,  RowCount-1] := '전 지 점';
    Floats[3, RowCount-1] := ColumnSum(3, 0, RowCount-2);
    Floats[4, RowCount-1] := ColumnSum(4, 0, RowCount-2);
    Floats[5, RowCount-1] := ColumnSum(5, 0, RowCount-2);
    Floats[6, RowCount-1] := ColumnSum(6, 0, RowCount-2);
    Floats[7, RowCount-1] := ColumnSum(7, 0, RowCount-2);
    Floats[8, RowCount-1] := ColumnSum(8, 0, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 0, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10,0, RowCount-2);
    Floats[11,RowCount-1] := ColumnSum(11,0, RowCount-2);
    Floats[12,RowCount-1] := ColumnSum(12,0, RowCount-2);
    Floats[13,RowCount-1] := ColumnSum(13,0, RowCount-2);
    Floats[15,RowCount-1] := ColumnSum(15,0, RowCount-2);
    Floats[16,RowCount-1] := ColumnSum(16,0, RowCount-2);

    if (Floats[10, RowCount-1] = 0) or (Floats[13, RowCount-1] = 0) then begin
      Cells[14, RowCount-1] := '0';
    end else begin
      Cells[14, RowCount-1] := FormatFloat('#,##0.00',((Floats[13, RowCount-1] / Floats[10, RowCount-1]) * 100));
    end;

    if (Floats[12, RowCount-1] = 0) or (Floats[16, RowCount-1] = 0) then begin
      Cells[17, RowCount-1] := '0';
    end else begin
      Cells[17, RowCount-1] := FormatFloat('#,##0.00',((Floats[16, RowCount-1] / Floats[12, RowCount-1]) * 100));
    end;

    FloatingFooter.Invalidate;
  end;
  grdSummary.Row := 0;
  Screen.Cursor := crDefault;
end;

procedure TBM598.chkbxAllSelectChange(Sender: TObject);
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

procedure TBM598.chkbxDv1SelectChange(Sender: TObject);
begin
  if chkbxDv1Select.Checked = True then begin
    chkbxDv1Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv1Select.Font.Color := clWhite;
  end;
end;

procedure TBM598.chkbxDv2SelectChange(Sender: TObject);
begin
  if chkbxDv2Select.Checked = True then begin
    chkbxDv2Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv2Select.Font.Color := clWhite;
  end;
end;

procedure TBM598.chkbxDv3SelectChange(Sender: TObject);
begin
  if chkbxDv3Select.Checked = True then begin
    chkbxDv3Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv3Select.Font.Color := clWhite;
  end;
end;

procedure TBM598.chkbxPOSSelectChange(Sender: TObject);
begin
  if chkbxPosSelect.Checked = True then begin
    chkbxPosSelect.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxPosSelect.Font.Color := clWhite;
  end;
end;

procedure TBM598.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM598.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM598.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    for i := 0 to 2 do MergeCells(i, 0, 1, 2);
    MergeCells(3, 0, 2, 1);
    MergeCells(5, 0, 2, 1);
    MergeCells(7, 0, 2, 1);
    for i := 3 to 8 do begin
      if i mod 2 = 1 then Cells[i, 1] := '수량';
      if i mod 2 = 0 then Cells[i, 1] := '금액';
    end;
    for i := 9 to 17 do MergeCells(i, 0, 1, 2);
  end;

  grdSummary.ColCount := grdMain.ColCount;
  for i := 0 to grdSummary.ColCount-1 do grdSummary.ColWidths[i] := grdMain.ColWidths[i];
  with grdSummary do begin
    RowCount := 2;
    for i := 0 to RowCount-1 do MergeCells(0, i, 3, 1);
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
    Label2.Left := Label2.Left - 90;
    Label4.Left := Label4.Left - 90;
    Label52.Left := Label52.Left - 90;
    dtpFromDate.Left := dtpFromDate.Left - 90;
    dtpToDate.Left := dtpToDate.Left - 90;
    edtFindText.Left := edtFindText.Left - 90;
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

procedure TBM598.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM598.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindText.Clear;
  dtpFromDate.SetFocus;
end;

procedure TBM598.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow in [0, 1] then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..13, 15, 16]) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [0, 14, 17]) then HAlign := taCenter;
end;

procedure TBM598.grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ACol in [0, 1, 2] then HAlign := taCenter;
  if (ARow >= 0) and (ACol in [3..13, 15, 16]) then HAlign := taRightJustify;
  if (ARow >= 0) and (ACol in [0, 14, 17]) then HAlign := taCenter;
end;

end.
