unit uBM7111;

interface

uses
  GUnit, ShellAPI, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass, LMDButtonControl, LMDCustomCheckBox, LMDCheckBox;

type
  TBM7111 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    grdMain: TAdvStringGrid;
    lblBranchName: TLabel;
    Label2: TLabel;
    btnFind: TLMDButton;
    edtPayDate: TEdit;
    Label6: TLabel;
    StatusBar1: TStatusBar;
    cmbbxBranch: TComboBox;
    Label7: TLabel;
    lblMessageBizName: TLabel;
    AppendPanel: TLMDSimplePanel;
    btnPaySave: TLMDButton;
    btnPaySaveCancel: TLMDButton;
    Label5: TLabel;
    Label17: TLabel;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    cmbbxBizKind: TComboBox;
    cmbbxBuyDiv: TComboBox;
    cmbbxSaleDiv: TComboBox;
    cmbbxPayKind: TComboBox;
    cmbbxBizState: TComboBox;
    edtFindBizName: TEdit;
    edtPayRate: TEdit;
    LMDCheckBox1: TLMDCheckBox;
    LMDCheckBox2: TLMDCheckBox;
    btnPaySave2: TLMDButton;
    Splitter1: TSplitter;
    grdDetail: TAdvStringGrid;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtPayDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnFindClick(Sender: TObject);
    procedure edtPayDateExit(Sender: TObject);
    procedure btnPaySaveClick(Sender: TObject);
    procedure btnPaySaveCancelClick(Sender: TObject);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnPaySave2Click(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM7111: TBM7111;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM7111.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..23] then Format.Format := '#,##0';
end;

procedure TBM7111.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1, 24..27] then ExportCellAsString := True;
  if GridCol in [2..23] then ExportCellAsString := False;
end;

procedure TBM7111.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM7111.btnPaySaveClick(Sender: TObject);
var
  i : integer;
begin
  dm1.OraSession1.StartTransaction;
  try
    for i := 1 to grdMain.RowCount-2 do begin
      SQLText := 'select * from payplan '
               + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '  and bizcode = ''' + grdMain.Cells[24, i] + ''' ';
      with dm1.OraQuery4 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          SQLText := 'insert into payplan (branchcode, pay_month, bizcode, '
                   + '  co_ca_planmoney, co_dr_planmoney, ca_ca_planmoney, ca_dr_planmoney, '
                   + '  co_ca_fixedmoney, co_dr_fixedmoney, ca_ca_fixedmoney, ca_dr_fixedmoney, '
                   + '  co_ca_decisionmoney, co_dr_decisionmoney, co_on_decisionmoney, '
                   + '  ca_ca_decisionmoney, ca_dr_decisionmoney, ca_on_decisionmoney, '
                   + '  plan_memo, decision_date, draft_finish_date, draft_no, state_flag) '
                   + 'values ('
                   + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                   + ' ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''', '
                   + ' ''' + grdMain.Cells[24, i] + ''', '
                   + ' '   + FloatToStr(grdMain.Floats[11, i]) + ', '
                   + ' 0, 0, 0, '
                   + ' 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '
                   + ' '''', '
                   + ' '''', '
                   + ' '''', '
                   + ' '''', '
                   + ' ''1'') ';
        end else begin
          SQLText := 'update payplan set '
                 + '  co_ca_planmoney = ' + FloatToStr(grdMain.Floats[11, i]) + ' '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
                 + '  and bizcode = ''' + grdMain.Cells[24, i] + ''' ';
        end;
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('지불예정금액을 등록 하였습니다.', '확인', MB_OK);
    btnPaySaveCancel.OnClick(Self);
  except
    dm1.oraSession1.Rollback;
    Application.MessageBox('지불예정금액 등록에 실패했습니다.', '확인', MB_OK);
  end;
end;

procedure TBM7111.btnPaySave2Click(Sender: TObject);
var
  i : integer;
begin
  try
    for i := 1 to grdMain.RowCount-2 do begin
      grdMain.BeginUpdate;
      grdMain.Floats[11, i] := grdMain.Floats[10, i];
      grdMain.EndUpdate;
    end;
  finally
    grdMain.Floats[11, grdMain.RowCount-1] := grdMain.ColumnSum(11, 1, grdMain.RowCount-2);
    grdMain.FloatingFooter.Invalidate;
  end;
end;

procedure TBM7111.btnPaySaveCancelClick(Sender: TObject);
var
  Allow : Boolean;
begin
  btnPaySave.Tag := 0;
  btnPaySave.Caption := '등록(F8)';
  MainPanel.Enabled := True;
  btnPaySaveCancel.Enabled := False;
  grdMain.OnRowChanging(Sender, 0, grdMain.Row, Allow);
  grdMain.SetFocus;
end;

procedure TBM7111.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '지불예정등록현황');
  grdMain.SetFocus;
end;

procedure TBM7111.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate1, xFromDate2, xToDate1, xToDate2 : string;
  Allow : Boolean;
begin
  xFromDate1 := '20180101';
  xFromDate2 := StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + '01';
  xToDate1 := FormatDateTime('yyyymmdd', StrToDate(Copy(xFromDate2,1,4)+'-'+Copy(xFromDate2,5,2)+'-'+Copy(xFromDate2,7,2))-1);
  xToDate2 := StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + '31';

  GridClear(grdMain);
  Screen.Cursor := crSQLWait;
  SQLText := 'select b.name, b.pay_div, '
           + '  decode(b.pay_div,''1'',''공간'',''2'',''판매금액'',''3'',''한도금액'',''4'',''한도(%)'',''5'',''월말지불'',''6'',''잔고(%)'',''7'',''현매'') as 지불형태, '
           + '  b.name as 매입처명, '
           + '  b.limit_money as 한도금액, '
           + '  b.guaranty_money as 보증금액, '
           + '  b.left_money as 기초잔액, '
           + '  nvl(trunc(b.left_money + (m.buy_jmoney-m.return_jmoney-m.pay_jmoney+m.settle_jmoney+m.account_jmoney)),0) as 전월잔액, '
           + '  nvl(m.buy_money0,0) as 매입금액, '
           + '  nvl(m.return_money0,0) as 반품금액, '
           + '  nvl(m.pay_money0,0) as 지불금액, '
           + '  nvl(m.settle_money0,0) as 장부조정, '
           + '  nvl(m.account_money0,0) as 장부대조, '
           + '  nvl(b.left_money + (m.buy_jmoney+m.buy_money0) - (m.return_jmoney+m.return_money0) - '
           + '    (m.pay_jmoney+m.pay_money0) + (m.settle_jmoney+m.settle_money0) + (m.account_jmoney+m.account_money0),0) as 금월잔액, '
           + '  nvl(s.sale_money0,0) as 매출금액, '
           + '  nvl(pp.plan_money,0) as 지불책정, '
           + '  nvl(ss.stock_money0,0) as 재고금액, '
           + '  nvl(b.left_money + (m.buy_jmoney+m.buy_money0) - (m.return_jmoney+m.return_money0) - '
           + '    (m.pay_jmoney+m.pay_money0) + (m.settle_jmoney+m.settle_money0) + (m.account_jmoney+m.account_money0) - ss.stock_money0,0) as 공간금액, '
           + '  nvl(m.buy_money1,0) as 위탁매입, '
           + '  nvl(s.sale_money1,0) as 위탁매출, '
           + '  nvl(ss.stock_money1,0) as 위탁재고, '
           + '  nvl(m.buy_money2,0) as 매절매입, '
           + '  nvl(s.sale_money2,0) as 매절매출, '
           + '  nvl(ss.stock_money2,0) as 매절재고, '
           + '  nvl(m.buy_money3,0) as 현매매입, '
           + '  nvl(s.sale_money3,0) as 현매매출, '
           + '  nvl(ss.stock_money3,0) as 현매재고, '
           + '  b.bizcode, '
           + '  b.biz_no '
           + 'from '
           + '  (select b.bizcode, b.name, b.biz_div, b.biz_kind, b.pay_div, b.buy_div, '
           + '     nvl(bd.guaranty_money,b.gruaranty_money) as guaranty_money, nvl(bd.limit_money,0) as limit_money, '
           + '     nvl(bd.pay_kind,''1'') as pay_kind, b.sale_div, b.left_money, b.biz_no, b.sale_state '
           + '   from biz b, (select * from bizde where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''') bd '
           + '   where b.bizcode = bd.bizcode(+) ';
  if cmbbxBizKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '     and b.biz_kind = ''' + IntToStr(cmbbxBizKind.ItemIndex) + ''' ';
  end;
  if cmbbxBuyDiv.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '     and b.buy_div = ''' + IntToStr(cmbbxBuyDiv.ItemIndex-1) + ''' ';
  end;
  if cmbbxSaleDiv.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '     and b.sale_div = ''' + IntToStr(cmbbxSaleDiv.ItemIndex-1) + ''' ';
  end;
  if cmbbxPayKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '     and b.pay_div = ''' + IntToStr(cmbbxPayKind.ItemIndex) + ''' ';
  end;
  if cmbbxBizState.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '     and b.sale_state = ''' + IntToStr(cmbbxBizState.ItemIndex-1) + ''' ';
  end;
  if Length(Trim(edtFindBizName.Text)) <> 0 then begin
    SQLText := SQLText
           + '     and b.name like ''%' + Trim(edtFindBizName.Text) + '%'' ';
  end;
  SQLText := SQLText
           + '  ) b, '
           + ' (select bizcode, '
           + '    nvl(sum(buy_jmoney),0) as buy_jmoney, '
           + '    nvl(sum(buy_money0),0) as buy_money0, nvl(sum(buy_money1),0) as buy_money1, '
           + '    nvl(sum(buy_money2),0) as buy_money2, nvl(sum(buy_money3),0) as buy_money3, '
           + '    nvl(sum(return_jmoney),0) as return_jmoney, '
           + '    nvl(sum(return_money0),0) as return_money0, '
           + '    nvl(sum(pay_jmoney),0) as pay_jmoney, '
           + '    nvl(sum(pay_money0),0) as pay_money0, '
           + '    nvl(sum(settle_jmoney),0) as settle_jmoney, nvl(sum(settle_money0),0) as settle_money0, '
           + '    nvl(sum(account_jmoney),0) as account_jmoney, nvl(sum(account_money0),0) as account_money0 '
           + '  from '
           + '   (select bizcode, '
           + '      (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as buy_jmoney, '
           + '      0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, 0 as return_money0, '
           + '      0 as pay_jmoney, 0 as pay_money0, '
           + '      0 as settle_jmoney, 0 as settle_money0, '
           + '      0 as account_jmoney, 0 as account_money0 '
           + '    from buy '
           + '    where reg_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, '
           + '      0 as buy_jmoney, '
           + '      (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as buy_money0, '
           + '      commit_tmoney as buy_money1, sellout_tmoney as buy_money2, cashbuy_tmoney as buy_money3, '
           + '      0 as return_jmoney, 0 as return_money0, '
           + '      0 as pay_jmoney, 0 as pay_money, '
           + '      0 as settle_jmoney, 0 as settle_money0, '
           + '      0 as account_jmoney, 0 as account_money0 '
           + '    from buy '
           + '    where reg_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, '
           + '      0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as return_jmoney, 0 as return_money0, '
           + '      0 as pay_jmoney, 0 as pay_money, '
           + '      0 as settle_jmoney, 0 as settle_money0, '
           + '      0 as account_jmoney, 0 as account_money0 '
           + '    from return '
           + '    where decision_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
           + '      and decision_flag = ''1'' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, '
           + '      0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as return_money0, '
           + '      0 as pay_jmoney, 0 as pay_money, '
           + '      0 as settle_jmoney, 0 as settle_money0, '
           + '      0 as account_jmoney, 0 as account_money0 '
           + '    from return '
           + '    where decision_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '      and decision_flag = ''1'' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '

           + '    select bizcode, 0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, 0 as return_money0, '
           + '      (co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney + ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as pay_jmoney, 0 as pay_money, '
           + '      0 as settle_jmoney, 0 as settle_money0, '
           + '      0 as account_jmoney, 0 as account_money0 '
           + '    from pay '
           + '    where pay_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, '
           + '      0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, 0  as return_money0, '
           + '      0  as pay_jmoney, '
           + '      (co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney+ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as pay_money0, '
           + '      0 as settle_jmoney, 0 as settle_money0, '
           + '      0 as account_jmoney, 0 as account_money0 '
           + '    from pay '
           + '    where pay_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, '
           + '      0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, 0 as return_money0, '
           + '      0 as pay_jmoney, 0 as pay_money, '
           + '      money as settle_jmoney, 0 as settle_money0, '
           + '      0 as account_jmoney, 0 as account_money0 '
           + '    from settle '
           + '    where settle_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, '
           + '      0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, 0 as return_money0, '
           + '      0 as pay_jmoney, 0 as pay_money, '
           + '      0 as settle_jmoney, money as settle_money0, '
           + '      0 as account_jmoney, 0 as account_money0 '
           + '    from settle '
           + '    where settle_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, '
           + '      0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, 0 as return_money0, '
           + '      0 as pay_jmoney, 0 as pay_money, '
           + '      0 as settle_jmoney, 0 as settle_money0, '
           + '      dd_settle_money as account_jmoney, 0 as account_money0 '
           + '    from account_compare '
           + '    where compare_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   union all '
           + '    select bizcode, '
           + '      0 as buy_jmoney, 0 as buy_money0, 0 as buy_money1, 0 as buy_money2, 0 as buy_money3, '
           + '      0 as return_jmoney, 0 as return_money0, '
           + '      0 as pay_jmoney, 0 as pay_money, '
           + '      0 as settle_jmoney, 0 as settle_money0, '
           + '      0 as account_jmoney, dd_settle_money as account_money0 '
           + '    from account_compare '
           + '    where compare_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   ) '
           + '   group by bizcode) m, '

           + '  (select bizcode, co_ca_planmoney as plan_money '
           + '   from payplan '
           + '   where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '     and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   ) pp, '

           + '  (select bizcode, '
           + '     nvl(sum(sale_money0),0) as sale_money0, nvl(sum(sale_money1),0) as sale_money1, '
           + '     nvl(sum(sale_money2),0) as sale_money2, nvl(sum(sale_money3),0) as Sale_money3 '
           + '   from '
           + '   (select bizcode, '
           + '      sum(trunc(sale_money * buy_rate * 0.01)) as sale_money0, '
           + '      decode(buydiv_flag,''1'', sum(trunc(sale_money * buy_rate * 0.01)),0) as sale_money1, '
           + '      decode(buydiv_flag,''2'', sum(trunc(sale_money * buy_rate * 0.01)),0) as sale_money2, '
           + '      decode(buydiv_flag,''3'', sum(trunc(sale_money * buy_rate * 0.01)),0) as sale_money3 '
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
           + '      decode(de.buydiv_flag,''3'',sum(decode(d.state_flag,''2'',trunc(de.deli_ea*de.price*de.buyrate*0.01),trunc((-1)*de.deli_ea*de.price*de.buyrate*0.01))),0) as sale_money3 '
           + '    from delivery d, deliveryde de '
           + '    where d.branchcode = de.branchcode '
           + '      and d.deli_no = de.deli_no '
           + '      and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '      and d.state_flag in (''2'',''4'') '
           + '      and d.complete_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '    group by de.bizcode, de.buydiv_flag) '
           + '   group by bizcode) s, '

           + '  (select bizcode, sum(stock_co_money+stock_se_money+stock_ca_money) as stock_money0, '
           + '     sum(stock_co_money) as stock_money1, sum(stock_se_money) as stock_money2, sum(stock_ca_money) as stock_money3 '
           + '   from month_summary '
           + '   where summary_date = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '     and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '     and (stock_co_money+stock_se_money+stock_ca_money) <> 0 '
           + '   group by bizcode) ss '
           + 'where b.bizcode = m.bizcode(+) '
           + '  and b.bizcode = s.bizcode(+) '
           + '  and b.bizcode = ss.bizcode(+) '
           + '  and b.bizcode = pp.bizcode(+) '
           + '  and not (m.buy_money0 = 0 and m.return_money0 = 0 and m.pay_money0 = 0 and s.sale_money0 = 0 and ss.stock_money0 = 0) '
           + 'order by 금월잔액 desc ';
           //--b.name, b.bizcode ';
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
        //--showmessage(FieldByName('bizcode').AsString);
        Cells[0,  i] := FieldByName('지불형태').AsString;
        Cells[1,  i] := FieldByName('매입처명').AsString;
        Floats[2, i] := FieldByName('한도금액').AsCurrency;
        Floats[3, i] := FieldByName('보증금액').AsCurrency;
        Floats[4, i] := FieldByName('매입금액').AsCurrency;
        Floats[5, i] := FieldByName('반품금액').AsCurrency;

        Floats[6, i] := Floats[4, i] - Floats[5, i];  //--실매입액

        Floats[7, i] := FieldByName('금월잔액').AsCurrency;
        Floats[8, i] := FieldByName('재고금액').AsCurrency;
        Floats[9, i] := FieldByName('매출금액').AsCurrency;

        Floats[10,i] := 0; //--FieldByName('지불예정').AsCurrency;
        Floats[11,i] := FieldByName('지불책정').AsCurrency;

        Floats[12,i] := FieldByName('공간금액').AsCurrency;
        Floats[13,i] := FieldByName('지불금액').AsCurrency;
        Floats[14,i] := FieldByName('전월잔액').AsCurrency;
        Floats[15,i] := FieldByName('현매매입').AsCurrency;
        Floats[16,i] := FieldByName('현매매출').AsCurrency;
        Floats[17,i] := FieldByName('현매재고').AsCurrency;
        Floats[18,i] := FieldByName('위탁매입').AsCurrency;
        Floats[19,i] := FieldByName('위탁매출').AsCurrency;
        Floats[20,i] := FieldByName('위탁재고').AsCurrency;
        Floats[21,i] := FieldByName('매절매입').AsCurrency;
        Floats[22,i] := FieldByName('매절매출').AsCurrency;
        Floats[23,i] := FieldByName('매절재고').AsCurrency;

        Cells[24, i] := FieldByName('bizcode').AsString;
        Cells[25, i] := FieldByName('biz_no').AsString;
        Cells[26, i] := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
        Cells[27, i] := FieldByName('pay_div').AsString;
        Next;
      end;

      //--1.공간금액  2.판매금액  3.한도금액  4.한도율(%)  5.월말지불  6.잔고율(%)  7.현매

      for i := 1 to RowCount-2 do begin
        //--Floats[9, i] * StrToFloat(edtPayRate.Text) * 0.01;
        if Cells[27, i] = '1' then Floats[10, i] := Floats[7, i] - Floats[8, i];
        if Cells[27, i] = '2' then Floats[10, i] := Floats[9, i];
        if Cells[27, i] = '3' then begin
          Floats[10, i] := Floats[7, i] - Floats[2, i];
          if Floats[10, i] < 0 then Floats[10, i] := 0;
        end;
        if Cells[27, i] = '4' then begin //--%를 만들어야 한다
          Floats[10, i] := Trunc(Floats[7, i] * Floats[2, i] / 100);
          if Floats[10, i] < 0 then Floats[10, i] := 0;
        end;
        if Cells[27, i] = '5' then Floats[10, i] := Floats[4, i] - Floats[5, i];
        if Cells[27, i] = '6' then begin
          SQLText := 'select * from biz where bizcode = ''' + Cells[24, i] + ''' ';
          with dm1.OraQuery7 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount = 1 then begin
              Floats[10, i] := Floats[7, i] * FieldByName('offer_rate').AsFloat / 100;
            end else begin
              Floats[10, i] := Floats[7, i] * 30 / 100;
            end;
          end;
        end;
        if Cells[27, i] = '7' then Floats[10, i] := Floats[4, i];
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
      FloatingFooter.Invalidate;
    end;
    Application.ProcessMessages;
    SelectRange(10, 10, 0, 0);
    Row := 1;
    OnRowChanging(Sender, 0, 1, Allow);
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM7111.edtPayDateExit(Sender: TObject);
begin
  if Length(Trim(StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]))) = 0 then Exit;

  edtPayDate.Text := StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]);
  if Length(Trim(edtPayDate.Text)) = 6 then begin
    edtPayDate.Text := Copy(edtPayDate.Text,1,4) + '-' + Copy(edtPayDate.Text,5,2);
  end else begin
    edtPayDate.Text := '';
  end;
end;

procedure TBM7111.edtPayDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM7111.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM7111.FormCreate(Sender: TObject);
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

procedure TBM7111.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFind.OnClick(Self);
    VK_F7 : btnPaySaveCancel.OnClick(Self);
    VK_F8 : btnPaySave.OnClick(Self);
  end;
end;

procedure TBM7111.FormShow(Sender: TObject);
begin
  edtPayDate.Text := FormatDateTime('yyyy-mm', IncMonth(Now(),-1));
  cmbbxBizKind.ItemIndex := 1;
  btnPaySaveCancel.Enabled := False;
  edtPayDate.SetFocus;
end;

procedure TBM7111.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..10]) then HAlign := taRightJustify;
end;

procedure TBM7111.grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol = 10) and (ARow > 0) then ABrush.Color := $00F0D9BB;
end;

procedure TBM7111.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ACol = 11) and ((ARow > 0) and (ARow <= grdMain.RowCount-1)) then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM7111.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [0..26] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM7111.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    SortSettings.Column := ACol;
    QSort;
    OnRowChanging(Sender, 0, grdMain.Row, Allow);
  end;
end;

procedure TBM7111.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol in [0, 24..26]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..23]) then HAlign := taRightJustify;
end;

procedure TBM7111.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol = 10) and (ARow > 0) then ABrush.Color := $00F0D9BB;
  if (ACol = 11) and (ARow > 0) then ABrush.Color := clInfoBk;
end;

procedure TBM7111.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0, 1, 24..26 : AStyle := ssAlphabetic;
           2..23 : AStyle := ssFinancial;
  end;
end;

procedure TBM7111.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
var
  i : integer;
  xBizCode : string;
begin
  GridClear(grdDetail);
  xBizCode := grdMain.Cells[24, NewRow];

  SQLText := 'select br.nickname, '
           + '  m.prev_Left_money, '
           + '  (m.buy_co_money+m.buy_se_money+m.buy_ca_money) as buy_money, '
           + '  (m.return_co_money+m.return_se_money+m.return_ca_money) as return_money, '
           + '  (m.pay_co_money+m.pay_ca_money) as pay_money, '
           + '  m.Left_money, '
           + '  (m.stock_co_money+m.stock_se_money+m.stock_ca_money) as stock_money, '
           + '  (m.sale_co_money+m.sale_se_money+m.sale_ca_money) as sale_money, '
           + '  nvl(pp.co_ca_planmoney,0) as plan_money '
           + 'from month_summary m, branch br, payplan pp '
           + 'where m.bizcode = ''' + xBizCode + ''' '
           + '  and m.summary_date = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '  and m.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and m.branchcode = br.branchcode '
           + '  and pp.branchcode = br.branchcode '
           + '  and pp.pay_month = m.summary_date '
           + '  and pp.bizcode = m.bizcode '
           + 'order by m.branchcode ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      RowCount := RecordCount + 2;
      First;
      for i := 1 to RecordCount do begin
        Cells[0,  i] := FieldByName('nickname').AsString;
        Floats[1, i] := FieldByName('prev_left_money').AsCurrency;
        Floats[2, i] := FieldByName('buy_money').AsCurrency;
        Floats[3, i] := FieldByName('return_money').AsCurrency;

        Floats[4, i] := Floats[2, i] - Floats[3, i];

        Floats[5, i] := FieldByName('pay_money').AsCurrency;
        Floats[6, i] := FieldByName('left_money').AsCurrency;
        Floats[7, i] := FieldByName('stock_money').AsCurrency;
        Floats[8, i] := FieldByName('sale_money').AsCurrency;
        Floats[9, i] := Floats[5, i] - Floats[6, i];
        Floats[10,i] := FieldByName('plan_money').AsCurrency;
        Next;
      end;
    end else begin
      RowCount := 3;
    end;
  end;
end;

end.
