unit uBM1012;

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
  TBM1012 = class(TForm)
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
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    Label4: TLabel;
    cmbbxKind2: TComboBox;
    Label5: TLabel;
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
  BM1012: TBM1012;
  SQLText, SQLText1, SQLText2, SQLText3, SQLText4 : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM1012.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..20] then Format.Format := '#,##0';
end;

procedure TBM1012.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol = 0 then ExportCellAsString := True;
  if GridCol in [1..20] then ExportCellAsString := False;
end;

procedure TBM1012.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM1012.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM1012.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  if (cmbbxKind2.ItemIndex = 0) or (cmbbxKind2.ItemIndex = 1) then begin
    SQLText1 := 'select sale_date, sum(sale_cnt) as sale_cnt, sum(sale_ea) as sale_ea, '
              + '  sum(sale_money1) as sale_money1, sum(sale_money2) as sale_money2, '
              + '  sum(sale_money3) as sale_money3, sum(sale_money4) as sale_money4, '
              + '  sum(sale_money5) as sale_money5, sum(sale_money6) as sale_money6, '
              + '  sum(sale_money1+sale_money2+sale_money3+sale_money4+sale_money5) as sale_summary, '
              + '  sum(sale_money7) as sale_money7, sum(sale_money8) as sale_money8, sum(sale_money9) as sale_money9, '
              + '  sum(vat_money) as vat_money, sum(buy_money) as buy_money, '
              + '  sum(vat_vat_money) as vat_vat_money, sum(buy_vat_money) as buy_vat_money '
              + 'from '
              + '  ( '
              + '  select sd.sale_date, 0 as sale_cnt, sum(ea) as sale_ea, '
              + '    sum(decode(g.book_or_not,''1'',sd.sale_money,0)) as sale_money1, '
              + '    sum(decode(g.book_or_not,''2'',sd.sale_money,0)) as sale_money2, '
              + '    sum(decode(g.book_or_not,''3'',sd.sale_money,0)) as sale_money3, '
              + '    sum(decode(g.book_or_not,''4'',sd.sale_money,0)) as sale_money4, '
              + '    sum(decode(g.book_or_not,''5'',sd.sale_money,0)) as sale_money5, '
              + '    0 as sale_money6, 0 as sale_money7, 0 as sale_money8, 0 as sale_money9, '
              + '    nvl(sum(sd.vat_money),0) as vat_money, sum(sd.buy_money) as buy_money, '
              + '    sum(sd.vat_vat_money) as vat_vat_money, sum(sd.buy_vat_money) as buy_vat_money '
              + '  from goods g, '
              + '    (select branchcode, sale_date, pos_no, salecode, salede_index, salediv_flag, goodscode, price, dc_price, '
              + '       sale_money, ea, bizcode, buy_rate, buydiv_flag, vat_flag, '
              + '       decode(vat_flag, ''D'', trunc(sale_money / 1.1), sale_money) as vat_money, '
              + '       trunc(price * ea * buy_rate * 0.01) as buy_money, '
              + '       decode(vat_flag, ''D'', sale_money - trunc(sale_money / 1.1), 0) as vat_vat_money, '
              + '       decode(vat_flag, ''D'', trunc((price * buy_rate * ea * 0.01) / 1.1), trunc(price * buy_rate * ea * 0.01)) as buy_vat_money '
              + '     from (select * from salede union all select * from tsalede) '
              + '    ) sd '
              + '  where sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText1 := SQLText1
              + '    and sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
    SQLText1 := SQLText1
              + '    and sd.salediv_flag in (''1'',''2'') '
              + '    and sd.goodscode = g.goodscode '
              + '  group by sd.sale_date, g.book_or_not '
              + ' union all '
              + '  select sd.sale_date, 0 as sale_cnt, 0 as sale_ea, '
              + '    0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money4, 0 as sale_money5, '
              + '    nvl(sum(sd.sale_money),0) as sale_money6, 0 as sale_money7, 0 as sale_money8, 0 as sale_money9, '
              + '    0 as vat_money, 0 as buy_money, 0 as vat_vat_money, 0 as buy_vat_money '
              + '  from salede sd, goods g '
              + '  where sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText1 := SQLText1
              + '    and sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
    SQLText1 := SQLText1
              + '    and sd.salediv_flag in (''1'',''2'') '
              + '    and sd.goodscode = g.goodscode '
              + '    and g.book_or_not = ''2'' '
              + '    and g.oncate1_code = ''99'' '
              + '    and g.oncate2_code = ''88'' '
              + '  group by sd.sale_date, g.book_or_not '
              + ' union all '
              + '  select sd.sale_date, 0 as sale_cnt, 0 as sale_ea, '
              + '    0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money4, 0 as sale_money5, '
              + '    0 as sale_money6, 0 as sale_money7, nvl(sum(sd.sale_money),0) as sale_money8, 0 as sale_money9, '
              + '    0 as vat_money, 0 as buy_money, 0 as vat_vat_money, 0 as buy_vat_money '
              + '  from salede sd, goods g '
              + '  where sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText1 := SQLText1
              + '    and sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
    SQLText1 := SQLText1
              + '    and sd.salediv_flag in (''1'',''2'') '
              + '    and sd.goodscode = g.goodscode '
              + '    and g.book_or_not = ''1'' '
              + '    and g.oncate1_code = ''16'' '
              + '  group by sd.sale_date, g.book_or_not '
              + ' union all '
              + '  select sd.sale_date, 0 as sale_cnt, 0 as sale_ea, '
              + '    0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money4, 0 as sale_money5, '
              + '    0 as sale_money6, 0 as sale_money7, 0 as sale_money8, nvl(sum(sd.sale_money),0) as sale_money9, '
              + '    0 as vat_money, 0 as buy_money, 0 as vat_vat_money, 0 as buy_vat_money '
              + '  from salede sd, goods g '
              + '  where sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText1 := SQLText1
              + '    and sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
    SQLText1 := SQLText1
              + '    and sd.salediv_flag in (''1'',''2'') '
              + '    and sd.goodscode = g.goodscode '
              + '    and g.book_or_not = ''1'' '
              + '    and g.oncate1_code = ''12'' '
              + '  group by sd.sale_date, g.book_or_not '
              + ' union all '
              + '  select sale_date, count(salecode) as sale_cnt, 0 as sale_ea, '
              + '    0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money4, 0 as sale_money5, '
              + '    0 as sale_money6, 0 as sale_money7, 0 as sale_money8, 0 as sale_money9, '
              + '    0 as vat_money, 0 as buy_money, 0 as vat_vat_money, 0 as buy_vat_money '
              + '  from sale '
              + '  where sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' '
              + '    and cancel_flag = ''0'' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText1 := SQLText1
              + '    and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
    SQLText1 := SQLText1
              + '  group by sale_date '
              + ') '
              + 'group by sale_date ';
  end;

  if (cmbbxKind2.ItemIndex = 0) or (cmbbxKind2.ItemIndex = 2) then begin
    SQLText2 := 'select sale_date, sum(sale_cnt) as sale_cnt, sum(sale_ea) as sale_ea, '
              + '  sum(sale_money1) as sale_money1, sum(sale_money2) as sale_money2, '
              + '  sum(sale_money3) as sale_money3, sum(sale_money4) as sale_money4, '
              + '  sum(sale_money5) as sale_money5, sum(sale_money6) as sale_money6, '
              + '  0 as sale_summary, sum(sale_money7) as sale_money7, sum(sale_money8) as sale_money8, sum(sale_money9) as sale_money9, '
              + '  sum(vat_money) as vat_money, sum(buy_money) as buy_money, '
              + '  sum(vat_vat_money) as vat_vat_money, sum(buy_vat_money) as buy_vat_money '
              + 'from '
              + '  ( '
              + '  select de.complete_date as sale_date, '
              + '    0 as sale_cnt, '
              + '    sum(de.deli_ea) as sale_ea, '
              + '    sum(decode(g.book_or_not,''1'',de.sale_cost,0)) as sale_money1, '
              + '    sum(decode(g.book_or_not,''2'',de.sale_cost,0)) as sale_money2, '
              + '    sum(decode(g.book_or_not,''3'',de.sale_cost,0)) as sale_money3, '
              + '    sum(decode(g.book_or_not,''4'',de.sale_cost,0)) as sale_money4, '
              + '    sum(decode(g.book_or_not,''5'',de.sale_cost,0)) as sale_money5, '
              + '    0 as sale_money6, '
              + '    sum(de.sale_cost) as sale_money7, 0 as sale_money8, 0 as sale_money9, '
              + '    sum(nvl(de.vat_money,0)) as vat_money, sum(buy_money) as buy_money, '
              + '    sum(vat_vat_money) as vat_vat_money, sum(buy_vat_money) as buy_vat_money '
              + '  from goods g, '
              + '    (select de.branchcode, de.deli_no, de.deli_index, de.goodscode, de.price, de.offercost, de.deli_ea, '
              + '       de.bizcode, de.buyrate, de.buydiv_flag, de.vat_flag, d.state_flag, d.complete_date, b.biz_style as style_kind, '
              + '       decode(d.state_flag,''2'',(de.price * de.deli_ea), (de.price * de.deli_ea)*(-1)) as sale_money, '
              + '       decode(d.state_flag,''2'',(de.offercost * de.deli_ea), (de.offercost * de.deli_ea)*(-1)) as sale_cost, '
              + '       decode(d.state_flag,''2'', '
              + '              (decode(de.vat_flag, ''D'', trunc((de.offercost * de.deli_ea) / 1.1), (de.offercost * de.deli_ea))), '
              + '              (decode(de.vat_flag, ''D'', trunc((de.offercost * de.deli_ea) / 1.1), (de.offercost * de.deli_ea))*(-1))) '
              + '              as vat_money, '
              + '       trunc(price * deli_ea * buyrate * 0.01) as buy_money, '
              + '       decode(vat_flag, ''D'', (offercost * deli_ea) - trunc((offercost * deli_ea) / 1.1), 0) as vat_vat_money, '
              + '       decode(vat_flag, ''D'', trunc((price * buyrate * deli_ea * 0.01) / 1.1), trunc(price * buyrate * deli_ea * 0.01)) as buy_vat_money '
              + '     from deliveryde de, delivery d, biz b '
              + '     where de.branchcode = d.branchcode '
              + '       and de.deli_no = d.deli_no '
              + '       and d.state_flag in (''2'',''4'') '
              + '       and d.bizcode = b.bizcode) de '
              + '  where de.style_kind = ''0'' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText2 := SQLText2
              + '    and de.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
    SQLText2 := SQLText2
              + '    and de.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
              + '    and de.goodscode = g.goodscode '
              + '  group by de.complete_date, g.book_or_not '
              + ' union all '
              + '  select d.complete_date as sale_date, count(d.deli_no) as sale_cnt, 0 as sale_ea, '
              + '    0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money4, '
              + '    0 as sale_money5, 0 as sale_money6, 0 as sale_money7, 0 as sale_money8, 0 as sale_money9, '
              + '    0 as vat_money, 0 as buy_money, 0 as vat_vat_money, 0 as buy_vat_money '
              + '  from biz b, '
              + '    (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '     from delivery d, biz b '
              + '     where d.bizcode = b.bizcode) d '
              + '  where d.bizcode = b.bizcode '
              + '    and d.state_flag in (''2'',''4'') '
              + '    and d.style_kind = ''0'' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText2 := SQLText2
              + '    and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
    SQLText2 := SQLText2
              + '    and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
              + '  group by d.complete_date '
              //--  b.biz_style as style_kind,
              + ' union all '
              + '  select d.complete_date as sale_date, 0 as sale_cnt, 0 as sale_ea, '
              + '    0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money4, 0 as sale_money5, '
              + '    0 as sale_money6, 0 as sale_money7, '
              + '    sum(decode(d.state_flag,''2'',(de.offercost * de.deli_ea), (de.offercost * de.deli_ea)*(-1))) as sale_money8, '
              + '    0 as sale_money9, '
              + '    0 as vat_money, 0 as buy_money, 0 as vat_vat_money, 0 as buy_vat_money '
              + '  from goods g, deliveryde de, delivery d '
              + '  where de.branchcode = d.branchcode '
              + '    and de.deli_no = d.deli_no '
              + '    and d.state_flag in (''2'',''4'') '
              + '    and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
              + '    and de.goodscode = g.goodscode '
              + '    and g.book_or_not = ''1'' '
              + '    and g.oncate1_code = ''16'' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText2 := SQLText2
              + '    and de.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end;
    SQLText2 := SQLText2
              + '  group by d.complete_date '
              + ' union all '
              + '  select d.complete_date as sale_date, 0 as sale_cnt, 0 as sale_ea, '
              + '    0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money4, 0 as sale_money5, '
              + '    0 as sale_money6, 0 as sale_money7, 0 as sale_money8, '
              + '    sum(decode(d.state_flag,''2'',(de.offercost * de.deli_ea), (de.offercost * de.deli_ea)*(-1))) as sale_money9, '
              + '    0 as vat_money, 0 as buy_money, 0 as vat_vat_money, 0 as buy_vat_money '
              + '  from goods g, deliveryde de, delivery d, biz b '
              + '  where de.branchcode = d.branchcode '
              + '    and de.deli_no = d.deli_no '
              + '    and d.state_flag in (''2'',''4'') '
              + '    and d.bizcode = b.bizcode '
              + '    and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
              + '    and de.goodscode = g.goodscode '
              + '    and g.book_or_not = ''1'' '
              + '    and g.oncate1_code = ''12'' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText2 := SQLText2
              + '    and de.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end;
    SQLText2 := SQLText2
              + '  group by d.complete_date '
              //--
              + '  ) '
              + 'group by sale_date ';
  end;

  case cmbbxKind2.ItemIndex of
    0 : begin
         SQLText := 'select sale_date, sum(sale_cnt) as sale_cnt, sum(sale_ea) as sale_ea, '
                  + '  sum(sale_money1) as sale_money1, sum(sale_money2) as sale_money2, '
                  + '  sum(sale_money3) as sale_money3, sum(sale_money4) as sale_money4, '
                  + '  sum(sale_money5) as sale_money5, sum(sale_money6) as sale_money6, '
                  + '  sum(sale_summary) as sale_summary, sum(sale_money7) as sale_money7, '
                  + '  sum(sale_money8) as sale_money8, sum(sale_money9) as sale_money9, '
                  + '  sum(vat_money) as vat_money, sum(buy_money) as buy_money, '
                  + '  sum(vat_vat_money) as vat_vat_money, sum(buy_vat_money) as buy_vat_money '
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
        Floats[3, i+1] := FieldByName('sale_money1').AsCurrency - FieldByName('sale_money8').AsCurrency
                        - FieldByName('sale_money9').AsCurrency;
        Floats[4, i+1] := FieldByName('sale_money8').AsCurrency;
        Floats[5, i+1] := FieldByName('sale_money9').AsCurrency;
        Floats[6, i+1] := FieldByName('sale_money2').AsCurrency - FieldByName('sale_money6').AsCurrency;
        Floats[7, i+1] := FieldByName('sale_money3').AsCurrency;
        Floats[8, i+1] := FieldByName('sale_money4').AsCurrency;
        Floats[9, i+1] := FieldByName('sale_money5').AsCurrency;
        Floats[10,i+1] := FieldByName('sale_money6').AsCurrency;
        Floats[11,i+1] := FieldByName('sale_summary').AsCurrency;
        Floats[12,i+1] := FieldByName('sale_money7').AsCurrency;
        Floats[13,i+1] := FieldByName('sale_summary').AsCurrency + FieldByName('sale_money7').AsCurrency;
        Floats[14,i+1] := FieldByName('sale_summary').AsCurrency + FieldByName('sale_money7').AsCurrency
                        - FieldByName('vat_money').AsCurrency;
        Floats[15,i+1] := FieldByName('vat_money').AsCurrency;
        Floats[16,i+1] := FieldByName('buy_money').AsCurrency;

        if (Floats[13,i+1] = 0) or (Floats[16,i+1] = 0) then begin
          Cells[17,i+1] := '0';
        end else begin
          Cells[17,i+1] := FormatFloat('#,##0.00',((Floats[16,i+1] / Floats[13,i+1]) * 100));
        end;
        Floats[18,i+1] := FieldByName('buy_money').AsCurrency - FieldByName('buy_vat_money').AsCurrency;
        Floats[19,i+1] := FieldByName('buy_vat_money').AsCurrency;
        if (Floats[15,i+1] = 0) or (Floats[19,i+1] = 0) then begin
          Cells[20,i+1] := '0';
        end else begin
          Cells[20,i+1] := FormatFloat('#,##0.00',((Floats[19,i+1] / Floats[15,i+1]) * 100));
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
      Floats[15,RowCount-1] := ColumnSum(15,2, RowCount-2);
      Floats[17,RowCount-1] := ColumnSum(17,2, RowCount-2);
      Floats[18,RowCount-1] := ColumnSum(18,2, RowCount-2);
      Floats[19,RowCount-1] := ColumnSum(19,2, RowCount-2);

      if (Floats[13, RowCount-1] = 0) or (Floats[16, RowCount-1] = 0) then begin
        Cells[17, RowCount-1] := '0';
      end else begin
        Cells[17, RowCount-1] := FormatFloat('#,##0.00',((Floats[16, RowCount-1] / Floats[13, RowCount-1]) * 100));
      end;
      if (Floats[15, RowCount-1] = 0) or (Floats[19, RowCount-1] = 0) then begin
        Cells[20, RowCount-1] := '0';
      end else begin
        Cells[20, RowCount-1] := FormatFloat('#,##0.00',((Floats[19, RowCount-1] / Floats[15, RowCount-1]) * 100));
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

procedure TBM1012.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM1012.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM1012.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    for i := 0 to 2 do MergeCells(i, 0, 1, 2);
    MergeCells(3, 0, 8, 1);
    Cells[3, 1] := '도  서';
    Cells[4, 1] := '학  습';
    Cells[5, 1] := '어린이/유아';
    Cells[6, 1] := '음  반';
    Cells[7, 1] := '문  구';
    Cells[8, 1] := '잡  화';
    Cells[9, 1] := 'F / B';
    Cells[10,1] := '사인회';
    for i := 11 to 20 do MergeCells(i, 0, 1, 2);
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

  grdMain.HideColumns(16, 20);
  grdMain.ColumnSize.Stretch := True;
  grdMain.ColumnSize.StretchColumn := 15;
end;

procedure TBM1012.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM1012.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM1012.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..16, 18, 19]) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [17, 20]) then HAlign := taCenter;
end;

end.
