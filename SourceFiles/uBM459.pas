unit uBM459;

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
  TBM459 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    DetailPanel: TPanel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    Label4: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    dtpFromDate: TDateTimePicker;
    Label35: TLabel;
    dtpToDate: TDateTimePicker;
    Label9: TLabel;
    btnFind: TLMDButton;
    Label8: TLabel;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM459: TBM459;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM459.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..13] then Format.Format := '#,##0';
end;

procedure TBM459.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..1] then ExportCellAsString := True;
  if GridCol in [2..13] then ExportCellAsString := False;
end;

procedure TBM459.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM459.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매출집계현황');
  grdMain.SetFocus;
end;

procedure TBM459.btnFindClick(Sender: TObject);
var
  i, n : integer;
  xFromDate, xToDate, PrevToDate, CurrFromDate, CurrToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  PrevToDate := Copy(xFromDate,1,4) + '0101';
  CurrFromDate := Copy(xFromDate,1,4) + '0101';
  CurrToDate := xToDate;

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  GridClear(grdMain);
  Screen.Cursor := crSQLWait;

  SQLText := 'select bizcode, name, '
           + '  sum(nvl(jun_money,0)) as jun_money, '
           + '  sum(nvl(jun_ymoney,0)) as jun_ymoney, '
           + '  sum(nvl(out_ymoney,0)) as out_ymoney, '
           + '  sum(nvl(in_ymoney,0)) as in_ymoney, '
           + '  sum(nvl(jun_mmoney,0)) as jun_mmoney, '
           + '  sum(nvl(out_mmoney,0)) as out_mmoney, '
           + '  sum(nvl(in_mmoney,0)) as in_mmoney, '
           + '  sum(nvl(bill_jymoney,0)) as bill_jymoney, '
           + '  sum(nvl(bill_ymoney1,0)) as bill_ymoney1, '
           + '  sum(nvl(bill_ymoney2,0)) as bill_ymoney2, '
           + '  sum(nvl(bill_jmmoney,0)) as bill_jmmoney, '
           + '  sum(nvl(bill_mmoney1,0)) as bill_mmoney1, '
           + '  sum(nvl(bill_mmoney2,0)) as bill_mmoney2 ';
  if IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) = '200' then begin
    SQLText := SQLText
           + 'from ( '
           //--------jun_money(delivery_jank)
           + '       select d.bizcode, b.name, '
           + '         nvl(sum(d.money),0) as jun_money, '
           + '         0 as jun_ymoney, '
           + '         0 as out_ymoney, 0 as in_ymoney, '
           + '         0 as jun_mmoney, 0 as out_mmoney, 0 as in_mmoney, '
           + '         0 as bill_jymoney, 0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '         0 as bill_jmmoney, 0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from delivery_jank d, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where d.bizcode = b.bizcode '
           + '       group by d.bizcode, b.name '
           + '      union all '
           //---------------jun_ymoney
           + '       select d.bizcode, b.name, '
           + '         0 as jun_money, '
           + '         nvl(sum(d.out_totalmoney-d.in_totalmoney),0) as jun_ymoney, '
           + '         0 as out_ymoney, 0 as in_ymoney, '
           + '         0 as jun_mmoney, 0 as out_mmoney, 0 as in_mmoney, '
           + '         0 as bill_jymoney, 0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '         0 as bill_jmmoney, 0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from delivery d, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where d.state_flag in (''2'',''4'') '
           + '         and d.complete_date < ''' + PrevToDate + ''' '
           + '         and d.bizcode = b.bizcode '
           + '       group by d.bizcode, b.name '
           + '      union all '
           //---------------out,in_ymoney
           + '       select d.bizcode, b.name, '
           + '         0 as jun_money, 0 as jun_ymoney, '
           + '         nvl(sum(d.out_totalmoney),0) as out_ymoney, '
           + '         nvl(sum(d.in_totalmoney),0) as in_ymoney, '
           + '         0 as jun_mmoney, 0 as out_mmoney, 0 as in_mmoney, '
           + '         0 as bill_jymoney, 0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '         0 as bill_jmmoney, 0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from delivery d, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where d.state_flag in (''2'',''4'') '
           + '         and d.complete_date between ''' + CurrFromDate + ''' and ''' + CurrToDate + ''' '
           + '         and d.bizcode = b.bizcode '
           + '       group by d.bizcode, b.name '
           + '      union all '
           //---------------jun_mmoney
           + '       select d.bizcode, b.name, '
           + '         0 as jun_money, 0 as jun_money, '
           + '         0 as out_ymoney, 0 as in_ymoney, '
           + '         nvl(sum(d.out_totalmoney-d.in_totalmoney),0) as jun_mmoney, '
           + '         0 as out_mmoney, 0 as in_mmoney, '
           + '         0 as bill_jymoney, 0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '         0 as bill_jmmoney, 0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from delivery d, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where d.state_flag in (''2'',''4'') '
           + '         and d.complete_date < ''' + xFromDate + ''' '
           + '         and d.bizcode = b.bizcode '
           + '       group by d.bizcode, b.name '
           + '      union all '
           //---------------out,in_mmoney
           + '       select d.bizcode, b.name, '
           + '         0 as jun_money, 0 as jun_ymoney, '
           + '         0 as out_ymoney, 0 as in_ymoney, 0 as jun_mmoney, '
           + '         nvl(sum(d.out_totalmoney),0) as out_mmoney, '
           + '         nvl(sum(d.in_totalmoney),0) as in_mmoney, '
           + '         0 as bill_jymoney, 0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '         0 as bill_jmmoney, 0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from delivery d, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where d.state_flag in (''2'',''4'') '
           + '         and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '         and d.bizcode = b.bizcode '
           + '       group by d.bizcode, b.name '
           + '      union all '
           //---------------bill_jymoney
           + '       select bi.bizcode, b.name, '
           + '         0 as jun_money, 0 as jun_ymoney, '
           + '         0 as out_ymoney, 0 as in_ymoney, '
           + '         0 as jun_mmoney, 0 as out_mmoney, 0 as in_mmoney, '
           + '         sum(nvl(bi.cash_money+bi.online_money+bi.card_money+bi.coupon_money+bi.dc_money+bi.fee,0)) as bill_jymoney, '
           + '         0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '         0 as bill_jmmoney, 0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from bill bi, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where bi.bizcode = b.bizcode '
           + '         and bi.bill_date < ''' + PrevToDate + ''' '
           + '       group by bi.bizcode, b.name '
           + '      union all '
           //---------------bill_ymoney
           + '       select bi.bizcode, b.name, '
           + '         0 as jun_money, 0 as jun_ymoney, '
           + '         0 as out_ymoney, 0 as in_ymoney, '
           + '         0 as jun_mmoney, 0 as out_mmoney, 0 as in_mmoney, '
           + '         0 as bill_jymoney, '
           + '         sum(nvl(bi.cash_money+bi.online_money+bi.card_money+bi.coupon_money+bi.dc_money,0)) as bill_ymoney1, '
           + '         sum(nvl(bi.fee,0)) as bill_ymoney2, '
           + '         0 as bill_jmmoney, 0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from bill bi, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where bi.bizcode = b.bizcode '
           + '         and bi.bill_date between ''' + CurrFromDate + ''' and ''' + CurrToDate + ''' '
           + '       group by bi.bizcode, b.name '
           + '      union all '
           //---------------bill_jmmoney
           + '       select bi.bizcode, b.name, '
           + '              0 as jun_money, 0 as jun_ymoney, '
           + '              0 as out_ymoney, 0 as in_ymoney, '
           + '              0 as jun_mmoney, 0 as out_mmoney, 0 as in_mmoney, '
           + '              0 as bill_jymoney, 0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '              sum(nvl(bi.cash_money+bi.online_money+bi.card_money+bi.coupon_money+bi.dc_money+bi.fee,0)) as bill_jmmoney, '
           + '              0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from bill bi, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where bi.bizcode = b.bizcode '
           + '         and bi.bill_date < ''' + xFromDate + ''' '
           + '       group by bi.bizcode, b.name '
           + '      union all '
           //---------------bill_mmoney
           + '       select bi.bizcode, b.name, '
           + '         0 as jun_money, 0 as jun_ymoney, '
           + '         0 as out_ymoney, 0 as in_ymoney, '
           + '         0 as jun_mmoney, 0 as out_mmoney, 0 as in_mmoney, '
           + '         0 as bill_jymoney, 0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '         0 as bill_jmmoney, '
           + '         sum(nvl(bi.cash_money+bi.online_money+bi.card_money+bi.coupon_money+bi.dc_money,0)) as bill_mmoney1, '
           + '         sum(nvl(bi.fee,0)) as bill_mmoney2 '
           + '       from bill bi, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where bi.bizcode = b.bizcode '
           + '         and bi.bill_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '       group by bi.bizcode, b.name '
           + '      ) ';
  end else begin
    SQLText := SQLText
           + 'from ( '
           //--------jun_money(delivery_jank)
           + '       select d.bizcode, b.name, '
           + '         nvl(sum(d.money),0) as jun_money, '
           + '         0 as jun_ymoney, '
           + '         0 as out_ymoney, 0 as in_ymoney, '
           + '         0 as jun_mmoney, 0 as out_mmoney, 0 as in_mmoney, '
           + '         0 as bill_jymoney, 0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '         0 as bill_jmmoney, 0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from delivery_jank d, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '         and d.bizcode = b.bizcode '
           + '       group by d.bizcode, b.name '
           + '      union all '
           //---------------jun_ymoney
           + '       select d.bizcode, b.name, '
           + '         0 as jun_money, '
           + '         nvl(sum(d.out_totalmoney-d.in_totalmoney),0) as jun_ymoney, '
           + '         0 as out_ymoney, 0 as in_ymoney, '
           + '         0 as jun_mmoney, 0 as out_mmoney, 0 as in_mmoney, '
           + '         0 as bill_jymoney, 0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '         0 as bill_jmmoney, 0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from delivery d, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '         and d.state_flag in (''2'',''4'') '
           + '         and d.complete_date < ''' + PrevToDate + ''' '
           + '         and d.bizcode = b.bizcode '
           + '       group by d.bizcode, b.name '
           + '      union all '
           //---------------out,in_ymoney
           + '       select d.bizcode, b.name, '
           + '         0 as jun_money, 0 as jun_ymoney, '
           + '         nvl(sum(d.out_totalmoney),0) as out_ymoney, '
           + '         nvl(sum(d.in_totalmoney),0) as in_ymoney, '
           + '         0 as jun_mmoney, 0 as out_mmoney, 0 as in_mmoney, '
           + '         0 as bill_jymoney, 0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '         0 as bill_jmmoney, 0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from delivery d, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '         and d.state_flag in (''2'',''4'') '
           + '         and d.complete_date between ''' + CurrFromDate + ''' and ''' + CurrToDate + ''' '
           + '         and d.bizcode = b.bizcode '
           + '       group by d.bizcode, b.name '
           + '      union all '
           //---------------jun_mmoney
           + '       select d.bizcode, b.name, '
           + '         0 as jun_money, 0 as jun_money, '
           + '         0 as out_ymoney, 0 as in_ymoney, '
           + '         nvl(sum(d.out_totalmoney-d.in_totalmoney),0) as jun_mmoney, '
           + '         0 as out_mmoney, 0 as in_mmoney, '
           + '         0 as bill_jymoney, 0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '         0 as bill_jmmoney, 0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from delivery d, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '         and d.state_flag in (''2'',''4'') '
           + '         and d.complete_date < ''' + xFromDate + ''' '
           + '         and d.bizcode = b.bizcode '
           + '       group by d.bizcode, b.name '
           + '      union all '
           //---------------out,in_mmoney
           + '       select d.bizcode, b.name, '
           + '         0 as jun_money, 0 as jun_ymoney, '
           + '         0 as out_ymoney, 0 as in_ymoney, 0 as jun_mmoney, '
           + '         nvl(sum(d.out_totalmoney),0) as out_mmoney, '
           + '         nvl(sum(d.in_totalmoney),0) as in_mmoney, '
           + '         0 as bill_jymoney, 0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '         0 as bill_jmmoney, 0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from delivery d, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '         and d.state_flag in (''2'',''4'') '
           + '         and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '         and d.bizcode = b.bizcode '
           + '       group by d.bizcode, b.name '
           + '      union all '
           //---------------bill_jymoney
           + '       select bi.bizcode, b.name, '
           + '         0 as jun_money, 0 as jun_ymoney, '
           + '         0 as out_ymoney, 0 as in_ymoney, '
           + '         0 as jun_mmoney, 0 as out_mmoney, 0 as in_mmoney, '
           + '         sum(nvl(bi.cash_money+bi.online_money+bi.card_money+bi.coupon_money+bi.dc_money+bi.fee,0)) as bill_jymoney, '
           + '         0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '         0 as bill_jmmoney, 0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from bill bi, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where bi.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '         and bi.bizcode = b.bizcode '
           + '         and bi.bill_date < ''' + PrevToDate + ''' '
           + '       group by bi.bizcode, b.name '
           + '      union all '
           //---------------bill_ymoney
           + '       select bi.bizcode, b.name, '
           + '         0 as jun_money, 0 as jun_ymoney, '
           + '         0 as out_ymoney, 0 as in_ymoney, '
           + '         0 as jun_mmoney, 0 as out_mmoney, 0 as in_mmoney, '
           + '         0 as bill_jymoney, '
           + '         sum(nvl(bi.cash_money+bi.online_money+bi.card_money+bi.coupon_money+bi.dc_money,0)) as bill_ymoney1, '
           + '         sum(nvl(bi.fee,0)) as bill_ymoney2, '
           + '         0 as bill_jmmoney, 0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from bill bi, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where bi.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '         and bi.bizcode = b.bizcode '
           + '         and bi.bill_date between ''' + CurrFromDate + ''' and ''' + CurrToDate + ''' '
           + '       group by bi.bizcode, b.name '
           + '      union all '
           //---------------bill_jmmoney
           + '       select bi.bizcode, b.name, '
           + '              0 as jun_money, 0 as jun_ymoney, '
           + '              0 as out_ymoney, 0 as in_ymoney, '
           + '              0 as jun_mmoney, 0 as out_mmoney, 0 as in_mmoney, '
           + '              0 as bill_jymoney, 0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '              sum(nvl(bi.cash_money+bi.online_money+bi.card_money+bi.coupon_money+bi.dc_money+bi.fee,0)) as bill_jmmoney, '
           + '              0 as bill_mmoney1, 0 as bill_mmoney2 '
           + '       from bill bi, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where bi.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '         and bi.bizcode = b.bizcode '
           + '         and bi.bill_date < ''' + xFromDate + ''' '
           + '       group by bi.bizcode, b.name '
           + '      union all '
           //---------------bill_mmoney
           + '       select bi.bizcode, b.name, '
           + '         0 as jun_money, 0 as jun_ymoney, '
           + '         0 as out_ymoney, 0 as in_ymoney, '
           + '         0 as jun_mmoney, 0 as out_mmoney, 0 as in_mmoney, '
           + '         0 as bill_jymoney, 0 as bill_ymoney1, 0 as bill_ymoney2, '
           + '         0 as bill_jmmoney, '
           + '         sum(nvl(bi.cash_money+bi.online_money+bi.card_money+bi.coupon_money+bi.dc_money,0)) as bill_mmoney1, '
           + '         sum(nvl(bi.fee,0)) as bill_mmoney2 '
           + '       from bill bi, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b '
           + '       where bi.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '         and bi.bizcode = b.bizcode '
           + '         and bi.bill_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '       group by bi.bizcode, b.name '
           + '      ) ';
  end;
  SQLText := SQLText
           + 'group by bizcode, name '
           + 'order by name ';
  with grdMain, dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+3;
      n := 1;
      BeginUpdate;
      for i := 0 to RecordCount-1 do begin
        if (FieldByName('jun_money').AsFloat = 0) and
           (FieldByName('jun_ymoney').AsFloat = 0) and
           (FieldByName('bill_jymoney').AsFloat = 0) and
           (FieldByName('out_ymoney').AsFloat = 0) and
           (FieldByName('in_ymoney').AsFloat = 0) and
           (FieldByName('bill_ymoney1').AsFloat = 0) and
           (FieldByName('bill_ymoney2').AsFloat = 0) and
           (FieldByName('jun_money').AsFloat = 0) and
           (FieldByName('jun_mmoney').AsFloat = 0) and
           (FieldByName('bill_jmmoney').AsFloat = 0) and
           (FieldByName('out_mmoney').AsFloat = 0) and
           (FieldByName('in_mmoney').AsFloat = 0) and
           (FieldByName('bill_mmoney1').AsFloat = 0) and
           (FieldByName('bill_mmoney2').AsFloat = 0) then begin
          RowCount := RowCount-1;
          Next;
          Continue;
        end;

        Inc(n);
        Cells[0,  n] := IntToStr(n-1);
        Cells[1,  n] := FieldByName('name').AsString;
        Floats[2, n] := FieldByName('jun_money').AsFloat + FieldByName('jun_ymoney').AsFloat - FieldByName('bill_jymoney').AsFloat;
        Floats[3, n] := FieldByName('out_ymoney').AsFloat;
        Floats[4, n] := FieldByName('in_ymoney').AsFloat;
        Floats[5, n] := Floats[3, n] - Floats[4, n];
        Floats[6, n] := FieldByName('bill_ymoney1').AsFloat;
        Floats[7, n] := FieldByName('bill_ymoney2').AsFloat;
        Floats[8, n] := Floats[2, n] + Floats[5, n] - Floats[6, n]- Floats[7, n];

        Floats[9, n] := FieldByName('out_mmoney').AsFloat;
        Floats[10,n] := FieldByName('in_mmoney').AsFloat;
        Floats[11,n] := Floats[9, n] - Floats[10, n];
        Floats[12,n] := FieldByName('bill_mmoney1').AsFloat;
        Floats[13,n] := FieldByName('bill_mmoney2').AsFloat;
        //--Cells[13, n] := FieldByName('bizcode').AsString;
        Next;
      end;
      EndUpdate;
      Cells[0,  RowCount-1] := '';
      Cells[1,  RowCount-1] := '합     계';
      Floats[2, RowCount-1] := ColumnSum(2, 2,RowCount-2);
      Floats[3, RowCount-1] := ColumnSum(3, 2,RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 2,RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 2,RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 2,RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 2,RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 2,RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 2,RowCount-2);
      Floats[10,RowCount-1] := ColumnSum(10,2,RowCount-2);
      Floats[11,RowCount-1] := ColumnSum(11,2,RowCount-2);
      Floats[12,RowCount-1] := ColumnSum(12,2,RowCount-2);
      Floats[13,RowCount-1] := ColumnSum(13,2,RowCount-2);
      FloatingFooter.Invalidate;
      Row := 2;
      SetFocus;
    end else begin
      RowCount := 4;
      Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM459.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM459.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM459.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  //--grdMain.HideColumns(12, 16);

  with grdMain do begin
    for i := 0 to 1 do MergeCells(i, 0, 1, 2);
    MergeCells(2, 0, 7, 1);
    Cells[2, 1] := '전년미수금';
    Cells[3, 1] := '매출금액';
    Cells[4, 1] := '반입금액';
    Cells[5, 1] := '실매출액';
    Cells[6, 1] := '수금액';
    Cells[7, 1] := '조정금액';
    Cells[8, 1] := '미수금액';
    MergeCells(9, 0, 5, 1);
    Cells[9, 1] := '매출금액';
    Cells[10,1] := '반입금액';
    Cells[11,1] := '실매출액';
    Cells[12,1] := '수금액';
    Cells[13,1] := '조정금액';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM459.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM459.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  dtpFromDate.SetFocus;
end;

procedure TBM459.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..13]) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM459.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 1) and (ARow < grdMain.RowCount-1) and (ACol = 7) then ABrush.Color := clInfoBk;
end;

end.
