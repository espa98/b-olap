unit uBM759;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, Vcl.Samples.Spin,
  tmsAdvGridExcel;

type
  TBM759 = class(TForm)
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
    cmbbxBranch: TComboBox;
    dtpFromDate: TDateTimePicker;
    Label2: TLabel;
    dtpToDate: TDateTimePicker;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    chkbxSaleNot: TCheckBox;
    cmbbxKind: TComboBox;
    cmbbxKind3: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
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
  BM759: TBM759;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM759.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..11] then Format.Format := '#,##0';
end;

procedure TBM759.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1] then ExportCellAsString := True;
  if GridCol in [2..11] then ExportCellAsString := False;
end;

procedure TBM759.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM759.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '거래집계현황');
  grdMain.SetFocus;
end;

procedure TBM759.btnFindClick(Sender: TObject);
var
  xFromDate, xToDate : string;
  i, n : integer;
  PrevSearchMonth, PrevFromDate, PrevToDate: string;
  CurrFromDate, CurrToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  PrevSearchMonth := '201801';
  PrevFromDate := '20180101';
  if MainForm.UserBranchCode = '405' then PrevFromDate := '20210801';  //--대표자변경 참조 (??)

  PrevToDate := IntToStr(StrToInt(Copy(xFromDate,1,4))-1) + '1231';
  CurrFromDate := Copy(xFromDate,1,4) + '0101';
  CurrToDate := xToDate;  //--Copy(xFromDate,1,4) + '1231';

  SQLText := 'select p.bizcode, nvl(z.name,p.bizcode) as bizname, '
           + '  nvl(sum(decode(gubun,0,s_money,1,s_money,2,-s_money,3,-s_money,4,s_money,5,s_money,0)),0) as left_money, '
           + '  sum(decode(gubun,11,s_money,0)) as buy_money1, '
           + '  sum(decode(gubun,12,s_money,0)) as return_money1, '
           + '  sum(decode(gubun,13,s_money,0)) as pay_money1, '
           + '  sum(decode(gubun,14,s_money,0)) as settle_money1, '
           + '  sum(decode(gubun,15,s_money,0)) as compare_money1, '
           + '  sum(decode(gubun,21,s_money,0)) as buy_money2, '
           + '  sum(decode(gubun,22,s_money,0)) as return_money2, '
           + '  sum(decode(gubun,23,s_money,0)) as pay_money2, '
           + '  sum(decode(gubun,24,s_money,0)) as settle_money2, '
           + '  sum(decode(gubun,25,s_money,0)) as compare_money2 '
           + 'from (select 0 as gubun, bizcode, nvl(prev_left_money,0) as s_money '
           + '      from month_summary '
           + '      where summary_date = ''' + PrevSearchMonth + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           //--Prev Left Money
           + '      select 1 as gubun, bizcode, (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
           + '      from buy '
           + '      where reg_date between ''' + PrevFromDate + ''' and ''' + PrevToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           + '      select 2 as gubun, bizcode, (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
           + '      from return '
           + '      where decision_date between ''' + PrevFromDate + ''' and ''' + PrevToDate + ''' '
           + '        and decision_flag = ''1'' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           + '      select 3 as gubun, bizcode, (co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney+'
           + '        ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as s_money '
           + '      from pay '
           + '      where pay_date between ''' + PrevFromDate + ''' and ''' + PrevToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           + '      select 4 as gubun, bizcode, money as s_money '
           + '      from settle '
           + '      where settle_date between ''' + PrevFromDate + ''' and ''' + PrevToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           + '      select 5 as gubun, bizcode, dd_settle_money as s_money '
           + '      from account_compare '
           + '      where account_date between ''' + PrevFromDate + ''' and ''' + PrevToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           //--Current Summary
           + '      select 11 as gubun, bizcode, commit_tmoney+sellout_tmoney+cashbuy_tmoney as s_money '
           + '      from buy '
           + '      where reg_date between ''' + CurrFromDate + ''' and ''' + CurrToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           + '      select 12 as gubun, bizcode, (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
           + '      from return '
           + '      where decision_date between ''' + CurrFromDate + ''' and ''' + CurrToDate + ''' '
           + '        and decision_flag = ''1'' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           + '      select 13 as gubun, bizcode, (co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney+'
           + '        ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as s_money '
           + '      from pay '
           + '      where pay_date between ''' + CurrFromDate + ''' and ''' + CurrToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           + '      select 14 as gubun, bizcode, money as s_money '
           + '      from settle '
           + '      where settle_date between ''' + CurrFromDate + ''' and ''' + CurrToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           + '      select 15 as gubun, bizcode, dd_settle_money as s_money '
           + '      from account_compare '
           + '      where account_date between ''' + CurrFromDate + ''' and ''' + CurrToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           //--Current Date between
           + '      select 21 as gubun, bizcode, commit_tmoney+sellout_tmoney+cashbuy_tmoney as s_money '
           + '      from buy '
           + '      where reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           + '      select 22 as gubun, bizcode, (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
           + '      from return '
           + '      where decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and decision_flag = ''1'' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           + '      select 23 as gubun, bizcode, (co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney+'
           + '        ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as s_money '
           + '      from pay '
           + '      where pay_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           + '      select 24 as gubun, bizcode, money as s_money '
           + '      from settle '
           + '      where settle_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     union all '
           + '      select 25 as gubun, bizcode, dd_settle_money as s_money '
           + '      from account_compare '
           + '      where account_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '     ) p, biz z '
           + 'where p.bizcode = z.bizcode '
           + '  and z.biz_div in (''1'',''3'') ';
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '  and z.biz_kind = ''' + IntToStr(cmbbxKind.ItemIndex) + ''' ';
  end;
  SQLText := SQLText
           + 'group by p.bizcode, z.name '
           + 'order by bizname ';
  with dm1.OraQuery5, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      RowCount := 4;
      n := 0;
      BeginUpdate;
      for i := 1 to RecordCount do begin

        if chkbxSaleNot.Checked then begin
          if (FieldByName('left_money').AsCurrency = 0) and
             (FieldByName('buy_money1').AsCurrency = 0) and
             (FieldByName('return_money1').AsCurrency = 0) and
             (FieldByName('pay_money1').AsCurrency = 0) and
             (FieldByName('settle_money1').AsCurrency = 0) and
             (FieldByName('compare_money1').AsCurrency = 0) and
             (FieldByName('buy_money2').AsCurrency = 0) and
             (FieldByName('return_money2').AsCurrency = 0) and
             (FieldByName('pay_money2').AsCurrency = 0) and
             (FieldByName('settle_money2').AsCurrency = 0) and
             (FieldByName('compare_money2').AsCurrency = 0) then begin
            Next;
            Continue;
          end;
        end;
        if Length(Cells[1, 2]) <> 0 then AddRow;

        Inc(n);
        Cells[0,  n+1] := IntToStr(n);
        Cells[1,  n+1] := FieldByName('bizname').AsString;
        Floats[2, n+1] := FieldByName('left_money').AsCurrency;
        Floats[3, n+1] := FieldByName('buy_money1').AsCurrency;
        Floats[4, n+1] := FieldByName('return_money1').AsCurrency;
        Floats[5, n+1] := FieldByName('pay_money1').AsCurrency;
        Floats[6, n+1] := FieldByName('settle_money1').AsCurrency + FieldByName('compare_money1').AsCurrency;
        Floats[7, n+1] := Floats[2, n+1] + Floats[3, n+1] - Floats[4, n+1] - Floats[5, n+1] + Floats[6, n+1];
        Floats[8, n+1] := FieldByName('buy_money2').AsCurrency;
        Floats[9, n+1] := FieldByName('return_money2').AsCurrency;
        Floats[10,n+1] := FieldByName('pay_money2').AsCurrency;
        Floats[11,n+1] := FieldByName('settle_money2').AsCurrency + FieldByName('compare_money2').AsCurrency;

        Next;
      end;
      EndUpdate;

      Cells[0,  RowCount-1] := '';
      Cells[1,  RowCount-1] := '합  계';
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
      FloatingFooter.Invalidate;
    end else begin
      RowCount := 4;
    end;
    Row := 2;
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM759.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM759.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM759.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    for i := 0 to 1 do MergeCells(i, 0, 1, 2);
    MergeCells(2, 0, 6, 1);
    MergeCells(8, 0, 4, 1);
    Cells[2, 1] := '전년잔액';
    Cells[3, 1] := '매입금액';
    Cells[4, 1] := '반품금액';
    Cells[5, 1] := '지불금액';
    Cells[6, 1] := '조정+대조';
    Cells[7, 1] := '현 잔 액';
    Cells[8, 1] := '매입금액';
    Cells[9, 1] := '반품금액';
    Cells[10,1] := '지불금액';
    Cells[11,1] := '조정+대조';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind.ItemIndex := 1;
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
  end else begin
    cmbbxKind3.Visible := True;
    cmbbxKind3.Enabled := True;
  end;
end;

procedure TBM759.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM759.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM759.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..11]) then HAlign := taRightJustify;
end;

procedure TBM759.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 1) and (ARow < grdMain.RowCount-1) and (ACol = 7) then ABrush.Color := clInfoBk;
end;

end.
