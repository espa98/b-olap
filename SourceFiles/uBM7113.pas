unit uBM7113;

interface

uses
  GUnit, ShellAPI, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB, DateUtils,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass, LMDButtonControl, LMDCustomCheckBox, LMDCheckBox;

type
  TBM7113 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    grdMain: TAdvStringGrid;
    lblBranchName: TLabel;
    Label2: TLabel;
    btnFind: TLMDButton;
    Label6: TLabel;
    StatusBar1: TStatusBar;
    Label7: TLabel;
    lblMessageBizName: TLabel;
    Label5: TLabel;
    Label17: TLabel;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Label18: TLabel;
    Label20: TLabel;
    Label23: TLabel;
    Splitter1: TSplitter;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label4: TLabel;
    cmbbxBranch: TComboBox;
    cmbbxBizKind: TComboBox;
    cmbbxPayBill: TComboBox;
    Label3: TLabel;
    cmbbxPayKind: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnFindClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM7113: TBM7113;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM7113.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..24] then Format.Format := '#,##0';
end;

procedure TBM7113.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1, 25] then ExportCellAsString := True;
  if GridCol in [2..24] then ExportCellAsString := False;
end;

procedure TBM7113.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM7113.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매입처별 매출분석현황');
  grdMain.SetFocus;
end;

procedure TBM7113.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate1, xFromDate2, xToDate1, xToDate2 : string;
begin
  xFromDate1 := '20180101';
  xFromDate2 := FormatDateTime('yyyymmdd', dtpFromDate.Date);//    StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + '01';
  xToDate1 := FormatDateTime('yyyymmdd', dtpFromDate.Date-1);
  xToDate2 := FormatDateTime('yyyymmdd', dtpToDate.Date);//StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + '31';

  GridClear(grdMain);
  Screen.Cursor := crSQLWait;
  SQLText := 'select b.pay_div, '
           + '  decode(b.pay_div,''1'',''공간'',''2'',''판매금액'',''3'',''한도금액'',''4'',''한도(%)'',''5'',''월말지불'',''6'',''잔고(%)'',''7'',''현매'') as 지불형태, '
           + '  b.name as 매입처명, '
           + '  b.limit_money as 한도금액, '
           + '  b.guaranty_money as 보증금액, '
           + '  b.left_money as 기초잔액, '
           + '  b.left_money + (m.buy_jmoney-m.return_jmoney-m.pay_jmoney+m.settle_jmoney+m.account_jmoney) as 전월잔액, '
           + '  m.buy_money0 as 매입금액, '
           + '  m.return_money0 as 반품금액, '
           + '  m.pay_money0 as 지불금액, '
           + '  m.settle_money0 as 장부조정, '
           + '  m.account_money0 as 장부대조, '
           + '  b.left_money + (m.buy_jmoney+m.buy_money0) - (m.return_jmoney+m.return_money0) - '
           + '  (m.pay_jmoney+m.pay_money0) + (m.settle_jmoney+m.settle_money0) + (m.account_jmoney+m.account_money0) as 금월잔액, '
           + '  s.sale_money0 as 매출금액, '
           + '  s.sale_money9 as 판매가금액, '
           + '  ss.prev_stock_money as 기초재고, '
           + '  ss.stock_money0 as 재고금액, '
           + '  b.left_money + (m.buy_jmoney+m.buy_money0) - (m.return_jmoney+m.return_money0) - '
           + '  (m.pay_jmoney+m.pay_money0) + (m.settle_jmoney+m.settle_money0) + (m.account_jmoney+m.account_money0) - ss.stock_money0 as 공간금액, '
           + '  m.buy_money1 as 위탁매입, '
           + '  s.sale_money1 as 위탁매출, '
           + '  ss.stock_money1 as 위탁재고, '
           + '  m.buy_money2 as 매절매입, '
           + '  s.sale_money2 as 매절매출, '
           + '  ss.stock_money2 as 매절재고, '
           + '  m.buy_money3 as 현매매입, '
           + '  s.sale_money3 as 현매매출, '
           + '  ss.stock_money3 as 현매재고, '
           + '  b.bizcode, '
           + '  b.biz_no '
           + 'from '
           + '  (select b.bizcode, b.name, b.biz_div, b.biz_kind, b.pay_div, b.buy_div, nvl(bd.guaranty_money,0) as guaranty_money, '
           + '     nvl(bd.limit_money,0) as limit_money, nvl(bd.pay_kind,''1'') as pay_kind, b.sale_div, b.left_money, b.biz_no, b.sale_state '
           + '   from biz b, (select * from bizde where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''') bd '
           + '   where b.bizcode = bd.bizcode(+) ';
  if cmbbxBizKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '     and b.biz_kind = ''' + IntToStr(cmbbxBizKind.ItemIndex) + ''' ';
  end;
  if cmbbxPayBill.ItemIndex = 1 then begin
    SQLText := SQLText
           + '     and b.paybill_date = ''' + cmbbxPayBill.Text + ''' ';
  end;
  if cmbbxPayKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '     and b.pay_div = ''' + IntToStr(cmbbxPayKind.ItemIndex) + ''' ';
  end;
  SQLText := SQLText
           + '  ) b, '

           + ' (select bizcode, nvl(sum(buy_jmoney),0) as buy_jmoney, nvl(sum(buy_money0),0) as buy_money0, nvl(sum(buy_money1),0) as buy_money1, '
           + '    nvl(sum(buy_money2),0) as buy_money2, nvl(sum(buy_money3),0) as buy_money3, nvl(sum(return_jmoney),0) as return_jmoney, '
           + '    nvl(sum(return_money0),0) as return_money0, nvl(sum(pay_jmoney),0) as pay_jmoney, nvl(sum(pay_money0),0) as pay_money0, '
           + '    nvl(sum(settle_jmoney),0) as settle_jmoney, nvl(sum(settle_money0),0) as settle_money0, nvl(sum(account_jmoney),0) as account_jmoney, '
           + '    nvl(sum(account_money0),0) as account_money0 '
           + '  from '
           + '   (select bizcode, (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, 0 as return_money0, 0 as pay_jmoney, 0 as pay_money0, 0 as settle_jmoney, 0 as settle_money0, 0 as account_jmoney, 0 as account_money0 '
           + '    from buy '
           + '    where reg_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, 0 as buy_jmoney, (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as buy_money0, commit_tmoney as buy_money1, sellout_tmoney as buy_money2, cashbuy_tmoney as buy_money3, '
           + '      0 as return_jmoney, 0 as return_money0, 0 as pay_jmoney, 0 as pay_money, 0 as settle_jmoney, 0 as settle_money0, 0 as account_jmoney, 0 as account_money0 '
           + '    from buy '
           + '    where reg_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, 0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      (commit_tmoney+sellout_tmoney+cashbuy_tmoney)  as return_jmoney, 0 as return_money0, 0 as pay_jmoney, 0 as pay_money, 0 as settle_jmoney, 0 as settle_money0, 0 as account_jmoney, 0 as account_money0 '
           + '    from return '
           + '    where decision_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
           + '      and decision_flag = ''1'' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, 0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, (commit_tmoney+sellout_tmoney+cashbuy_tmoney)  as return_money0, 0 as pay_jmoney, 0 as pay_money, 0 as settle_jmoney, 0 as settle_money0, 0 as account_jmoney, 0 as account_money0 '
           + '    from return '
           + '    where decision_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '      and decision_flag = ''1'' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, 0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, 0 as return_money0, '
           + '      (co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney + ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as pay_jmoney, 0 as pay_money, 0 as settle_jmoney, 0 as settle_money0, 0 as account_jmoney, 0 as account_money0 '
           + '    from pay '
           + '    where pay_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, 0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, 0  as return_money0, 0  as pay_jmoney, '
           + '      (co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney + ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as pay_money0, 0 as settle_jmoney, 0 as settle_money0, 0 as account_jmoney, 0 as account_money0 '
           + '    from pay '
           + '    where pay_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, 0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, 0 as return_money0, 0  as pay_jmoney, 0 as pay_money, money as settle_jmoney, 0 as settle_money0, 0 as account_jmoney, 0 as account_money0 '
           + '    from settle '
           + '    where settle_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, 0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, 0 as return_money0, 0 as pay_jmoney, 0 as pay_money, 0 as settle_jmoney, money as settle_money0, 0 as account_jmoney, 0 as account_money0 '
           + '    from settle '
           + '    where settle_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, 0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, 0 as return_money0, 0 as pay_jmoney, 0 as pay_money, 0 as settle_jmoney, 0 as settle_money0, dd_settle_money as account_jmoney, 0 as account_money0 '
           + '    from account_compare '
           + '    where compare_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, 0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, 0 as return_money0, 0 as pay_jmoney, 0 as pay_money, 0 as settle_jmoney, 0 as settle_money0, 0 as account_jmoney, dd_settle_money as account_money0 '
           + '    from account_compare '
           + '    where compare_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   ) '
           + '   group by bizcode) m, '

           + '  (select bizcode, '
           + '     nvl(sum(sale_money0),0) as sale_money0, nvl(sum(sale_money1),0) as sale_money1, '
           + '     nvl(sum(sale_money2),0) as sale_money2, nvl(sum(sale_money3),0) as Sale_money3, '
           + '     nvl(sum(sale_money9),0) as sale_money9 '
           + '   from '
           + '   (select bizcode, '
           + '      sum(trunc(sale_money * buy_rate * 0.01)) as sale_money0, '
           + '      decode(buydiv_flag,''1'', sum(trunc(sale_money * buy_rate * 0.01)),0) as sale_money1, '
           + '      decode(buydiv_flag,''2'', sum(trunc(sale_money * buy_rate * 0.01)),0) as sale_money2, '
           + '      decode(buydiv_flag,''3'', sum(trunc(sale_money * buy_rate * 0.01)),0) as sale_money3, '
           + '      sum(ea * dc_price) as sale_money9 '
           + '    from salede '
           + '    where sale_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '      and salediv_flag in (''1'',''2'') '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '    group by bizcode, buydiv_flag '
           + '   union all '
           + '    select de.bizcode, '
           + '      sum(decode(d.state_flag,''2'',trunc(de.deli_ea*de.price*de.buyrate*0.01),trunc((-1)*de.deli_ea*de.price*de.buyrate*0.01))) as sale_money0, '
           + '      decode(de.buydiv_flag,''1'',sum(decode(d.state_flag,''2'',trunc(de.deli_ea*de.price*de.buyrate*0.01),trunc((-1)*de.deli_ea*de.price*de.buyrate*0.01))),0) as sale_money1, '
           + '      decode(de.buydiv_flag,''2'',sum(decode(d.state_flag,''2'',trunc(de.deli_ea*de.price*de.buyrate*0.01),trunc((-1)*de.deli_ea*de.price*de.buyrate*0.01))),0) as sale_money2, '
           + '      decode(de.buydiv_flag,''3'',sum(decode(d.state_flag,''2'',trunc(de.deli_ea*de.price*de.buyrate*0.01),trunc((-1)*de.deli_ea*de.price*de.buyrate*0.01))),0) as sale_money3, '
           + '      sum(decode(d.state_flag,''2'',trunc(de.deli_ea*de.price*de.offerrate*0.01),trunc((-1)*de.deli_ea*de.price*de.offerrate*0.01))) as sale_money9 '
           + '    from delivery d, deliveryde de '
           + '    where d.branchcode = de.branchcode '
           + '      and d.deli_no = de.deli_no '
           + '      and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '      and d.state_flag in (''2'',''4'') '
           + '      and d.complete_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '    group by de.bizcode, de.buydiv_flag) '
           + '   group by bizcode) s, '
           + '  (select bizcode, '
           + '     (prev_co_money+prev_se_money+prev_ca_money) as prev_stock_money, '
           + '     (stock_co_money+stock_se_money+stock_ca_money) as stock_money0, '
           + '     stock_co_money as stock_money1, stock_se_money as stock_money2, stock_ca_money as stock_money3 '
           + '   from month_summary '
           + '   where summary_date = ''' + Copy(xToDate2,1,6) + ''' '
           + '     and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '     and (stock_co_money+stock_se_money+stock_ca_money) <> 0) ss '
           + 'where b.bizcode = m.bizcode(+) '
           + '  and b.bizcode = s.bizcode(+) '
           + '  and b.bizcode = ss.bizcode(+) '
           + '  and not (m.buy_money0 = 0 and m.return_money0 = 0 and m.pay_money0 = 0 and s.sale_money9 = 0 and ss.stock_money0 = 0) '
           + 'order by b.name, b.bizcode ';
  with dm1.OraQuery4, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 3;
    end else begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0,  i] := FieldByName('지불형태').AsString;
        Cells[1,  i] := FieldByName('매입처명').AsString;
        Floats[2, i] := FieldByName('한도금액').AsCurrency;
        Floats[3, i] := FieldByName('보증금액').AsCurrency;
        Floats[4, i] := FieldByName('매입금액').AsCurrency;
        Floats[5, i] := FieldByName('반품금액').AsCurrency;
        Floats[6, i] := Floats[4, i] - Floats[5, i];

        Floats[7, i] := FieldByName('전월잔액').AsCurrency;
        Floats[8, i] := FieldByName('금월잔액').AsCurrency;

        Floats[9, i] := FieldByName('기초재고').AsCurrency;; //--기초재고 prev_stock_money
        Floats[10,i] := FieldByName('재고금액').AsCurrency;
        Floats[11,i] := FieldByName('매출금액').AsCurrency;
        Floats[12,i] := FieldByName('판매가금액').AsCurrency;
        Floats[13,i] := FieldByName('매출금액').AsCurrency;  //--지불예정
        Floats[14,i] := FieldByName('공간금액').AsCurrency;
        Floats[15,i] := FieldByName('지불금액').AsCurrency;

        Floats[16,i] := FieldByName('현매매입').AsCurrency;
        Floats[17,i] := FieldByName('현매매출').AsCurrency;
        Floats[18,i] := FieldByName('현매재고').AsCurrency;
        Floats[19,i] := FieldByName('위탁매입').AsCurrency;
        Floats[20,i] := FieldByName('위탁매출').AsCurrency;
        Floats[21,i] := FieldByName('위탁재고').AsCurrency;
        Floats[22,i] := FieldByName('매절매입').AsCurrency;
        Floats[23,i] := FieldByName('매절매출').AsCurrency;
        Floats[24,i] := FieldByName('매절재고').AsCurrency;
        Cells[25, i] := FieldByName('bizcode').AsString;
        Cells[26, i] := FieldByName('biz_no').AsString;
        Next;
      end;
      EndUpdate;

      Cells[0,  RowCount-1] := '';
      Cells[1,  RowCount-1] := '합계 : ' + FloatToStr(RowCount-2) + ' 건';
      Floats[2, RowCount-1] := ColumnSum(2, 1,RowCount-2);
      Floats[3, RowCount-1] := ColumnSum(3, 1,RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 1,RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 1,RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 1,RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 1,RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 1,RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 1,RowCount-2);
      Floats[10,RowCount-1] := ColumnSum(10,1,RowCount-2);
      Floats[11,RowCount-1] := ColumnSum(11,1,RowCount-2);
      Floats[12,RowCount-1] := ColumnSum(12,1,RowCount-2);
      Floats[13,RowCount-1] := ColumnSum(13,1,RowCount-2);
      Floats[14,RowCount-1] := ColumnSum(14,1,RowCount-2);
      Floats[15,RowCount-1] := ColumnSum(15,1,RowCount-2);
      Floats[16,RowCount-1] := ColumnSum(16,1,RowCount-2);
      Floats[17,RowCount-1] := ColumnSum(17,1,RowCount-2);
      Floats[18,RowCount-1] := ColumnSum(18,1,RowCount-2);
      Floats[19,RowCount-1] := ColumnSum(19,1,RowCount-2);
      Floats[20,RowCount-1] := ColumnSum(20,1,RowCount-2);
      Floats[21,RowCount-1] := ColumnSum(21,1,RowCount-2);
      Floats[22,RowCount-1] := ColumnSum(22,1,RowCount-2);
      Floats[23,RowCount-1] := ColumnSum(23,1,RowCount-2);
      Floats[24,RowCount-1] := ColumnSum(24,1,RowCount-2);
      FloatingFooter.Invalidate;
    end;
    Application.ProcessMessages;
    Row := 1;
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM7113.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM7113.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM7113.FormCreate(Sender: TObject);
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

  cmbbxPayBill.ItemIndex := 0;
  cmbbxBizKind.ItemIndex := 1;
  cmbbxPayKind.ItemIndex := 0;
end;

procedure TBM7113.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFind.OnClick(Self);
  end;
end;

procedure TBM7113.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := StartOfTheMonth(Now());
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM7113.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [0..26] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM7113.grdMainClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMain do begin
    SortSettings.Column := ACol;
    QSort;
  end;
end;

procedure TBM7113.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol in [0, 25, 26]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..24]) then HAlign := taRightJustify;
end;

procedure TBM7113.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol = 13) and (ARow > 0) then ABrush.Color := $00F0D9BB;
end;

procedure TBM7113.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0, 1, 25, 26 : AStyle := ssAlphabetic;
    2..24 : AStyle := ssFinancial;
  end;
end;

end.
