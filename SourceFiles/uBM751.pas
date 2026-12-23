unit uBM751;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass,
  tmsAdvGridExcel;

type
  TBM751 = class(TForm)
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
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label2: TLabel;
    cmbbxBranch: TComboBox;
    Label34: TLabel;
    edtFindBizName: TEdit;
    edtFindBizCode: TEdit;
    btnDetailBuy: TLMDButton;
    btnDetailReturn: TLMDButton;
    Report751: TfrxReport;
    StringDS751: TfrxUserDataSet;
    btnReportPrint: TLMDButton;
    btnReportPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnDetailPay: TLMDButton;
    btnDetailSettle: TLMDButton;
    btnDetailAccount: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure edtFindBizNameExit(Sender: TObject);
    procedure btnDetailBuyClick(Sender: TObject);
    procedure btnDetailReturnClick(Sender: TObject);
    procedure btnReportPreviewClick(Sender: TObject);
    procedure Report751GetValue(const VarName: string; var Value: Variant);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnDetailPayClick(Sender: TObject);
    procedure btnDetailSettleClick(Sender: TObject);
    procedure btnDetailAccountClick(Sender: TObject);
    procedure btnReportPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    TotalArray : array of array of Currency;
    smoney1, smoney2, smoney3, smoney4, smoney5, smoney6, smoney7 : Currency;
    tmoney1, tmoney2, tmoney3, tmoney4, tmoney5, tmoney6, tmoney7 : Currency;
    aPage : integer;
    function GetPrevLeftMoney(SerachMonth, FromDate, ToDate, BizCode: string): Extended;
    procedure GridPrint(xKind : integer);
  public
    { Public declarations }
  end;

var
  BM751: TBM751;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1, uBM292, uBM392,
  uBM753_1, uBM709, uBM706;

procedure TBM751.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..7] then Format.Format := '#,##0';
end;

procedure TBM751.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 8] then ExportCellAsString := True;
  if GridCol in [1..7] then ExportCellAsString := False;
end;

procedure TBM751.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM751.btnDetailAccountClick(Sender: TObject);
var
  iRow : integer;
begin
  iRow := grdMain.Row;
  if grdMain.Floats[6, iRow] = 0 then begin
    Application.MessageBox('해당 일자에 장부대조자료가 존재하지 않습니다.', '확인', MB_OK);
    Exit;
  end;

  try
    BM706 := TBM706.Create(Application);
    BM706.FormStyle := fsNormal;
    BM706.Visible := False;
    BM706.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM706.PublicBizName := edtFindBizName.Text;
    BM706.PublicBizCode := edtFindBizCode.Text;
    BM706.PublicFromDate := grdMain.Cells[0, iRow];
    BM706.PublicToDate := grdMain.Cells[0, iRow];
    BM706.ShowModal;
  finally
    BM706.Free;
  end;
  grdMain.SetFocus;
end;

procedure TBM751.btnDetailBuyClick(Sender: TObject);
var
  iRow : integer;
begin
  iRow := grdMain.Row;
  if (grdMain.Floats[1, iRow] = 0) and (grdMain.Floats[2, iRow] = 0) then begin
    Application.MessageBox('해당 일자에 매입자료가 존재하지 않습니다.', '확인', MB_OK);
    Exit;
  end;

  try
    BM292 := TBM292.Create(Application);
    BM292.FormStyle := fsNormal;
    BM292.Visible := False;
    BM292.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM292.PublicBizName := edtFindBizName.Text;
    BM292.PublicBizCode := edtFindBizCode.Text;
    BM292.PublicFromDate := grdMain.Cells[0, iRow];
    BM292.PublicToDate := grdMain.Cells[0, iRow];
    BM292.ShowModal;
  finally
    BM292.Free;
  end;
  grdMain.SetFocus;
end;

procedure TBM751.btnDetailPayClick(Sender: TObject);
var
  iRow : integer;
begin
  iRow := grdMain.Row;
  if grdMain.Floats[4, iRow] = 0 then begin
    Application.MessageBox('해당 일자에 지불자료가 존재하지 않습니다.', '확인', MB_OK);
    Exit;
  end;

  try
    BM753_1 := TBM753_1.Create(Application);
    BM753_1.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM753_1.PublicBizName := edtFindBizName.Text;
    BM753_1.PublicBizCode := edtFindBizCode.Text;
    BM753_1.PublicFromDate := grdMain.Cells[0, iRow];
    BM753_1.PublicToDate := grdMain.Cells[0, iRow];
    BM753_1.ShowModal;
  finally
    BM753_1.Free;
  end;
  grdMain.SetFocus;
end;

procedure TBM751.btnDetailReturnClick(Sender: TObject);
var
  iRow : integer;
begin
  iRow := grdMain.Row;
  if grdMain.Floats[3, iRow] = 0 then begin
    Application.MessageBox('해당 일자에 반품자료가 존재하지 않습니다.', '확인', MB_OK);
    Exit;
  end;

  try
    BM392 := TBM392.Create(Application);
    BM392.FormStyle := fsNormal;
    BM392.Visible := False;
    BM392.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM392.PublicBizName := edtFindBizName.Text;
    BM392.PublicBizCode := edtFindBizCode.Text;
    BM392.PublicFromDate := grdMain.Cells[0, iRow];
    BM392.PublicToDate := grdMain.Cells[0, iRow];
    BM392.ShowModal;
  finally
    BM392.Free;
  end;
  grdMain.SetFocus;
end;

procedure TBM751.btnDetailSettleClick(Sender: TObject);
var
  iRow : integer;
begin
  iRow := grdMain.Row;
  if grdMain.Floats[5, iRow] = 0 then begin
    Application.MessageBox('해당 일자에 장부조정자료가 존재하지 않습니다.', '확인', MB_OK);
    Exit;
  end;

  try
    BM709 := TBM709.Create(Application);
    BM709.FormStyle := fsNormal;
    BM709.Visible := False;
    BM709.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM709.PublicBizName := edtFindBizName.Text;
    BM709.PublicBizCode := edtFindBizCode.Text;
    BM709.PublicFromDate := grdMain.Cells[0, iRow];
    BM709.PublicToDate := grdMain.Cells[0, iRow];
    BM709.ShowModal;
  finally
    BM709.Free;
  end;
  grdMain.SetFocus;
end;

procedure TBM751.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '거래원장 ' + edtFindBizName.Text);
  grdMain.SetFocus;
end;

procedure TBM751.btnFindClick(Sender: TObject);
var
  xFromDate, xToDate : string;
  i : integer;
  PrevSearchMonth, PrevFromDate, PrevToDate: string;
  PrevLeftMoney: Extended;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  PrevSearchMonth := '201801';
  PrevFromDate := '201801';
  PrevToDate := FormatDateTime('YYYYMMDD',dtpFromDate.Date-1);
  PrevLeftMoney := GetPrevLeftMoney(PrevSearchMonth, PrevFromDate, PrevToDate, edtFindBizCode.Text);

  SQLText := 'select to_date(reg_date, ''yyyy-mm-dd'') as reg_date, '
           + '  sum(decode(gubun,11,s_money,0)) as buy_money1, '
           + '  sum(decode(gubun,12,s_money,0)) as buy_money2, '
           + '  sum(decode(gubun,2,s_money,0)) as return_money, '
           + '  sum(decode(gubun,3,s_money,0)) as pay_money, '
           + '  sum(decode(gubun,4,s_money,0)) as settle_money, '
           + '  sum(decode(gubun,5,s_money,0)) as compare_money, '
           + '  max(decode(gubun,5,memo,'''')) as memo '
           + 'from (select 11 as gubun, reg_date, commit_tmoney as s_money, '''' as memo '
           + '      from buy '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      union all '
           + '      select 12 as gubun, reg_date, (sellout_tmoney+cashbuy_tmoney) as s_money, '''' as memo '
           + '      from buy '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      union all '
           + '      select 2 as gubun, decision_date as reg_date, (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money, '
           + '        '''' as memo '
           + '      from return '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and decision_flag = ''1'' '
           + '      union all '
           + '      select 3 as gubun, pay_date as reg_date, (co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney+'
           + '        ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as s_money, '
           + '        '''' as memo '
           + '      from pay '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and pay_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      union all '
           + '      select 4 as gubun, settle_date as reg_date, money as s_money, '''' as memo '
           + '      from settle '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and settle_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      union all '
           + '      select 5 as gubun, account_date as reg_date, dd_settle_money as s_money, '
           + '        decode(dd_settle_money,null,'''',''장부대조'') as memo '
           + '      from account_compare '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and account_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '     ) '
           + 'group by reg_date '
           + 'order by reg_date ';
  with dm1.OraQuery5, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      RowCount := RecordCount+4;
      BeginUpdate;
      Cells[0, 2] := '전월잔액';
      Floats[7,2] := PrevLeftMoney;
      for i := 3 to RecordCount+2 do begin
        Dates[0, i] := FieldByName('reg_date').AsDateTime;
        Floats[1,i] := FieldByName('buy_money1').AsCurrency;
        Floats[2,i] := FieldByName('buy_money2').AsCurrency;
        Floats[3,i] := FieldByName('return_money').AsCurrency;
        Floats[4,i] := FieldByName('pay_money').AsCurrency;
        Floats[5,i] := FieldByName('settle_money').AsCurrency;
        Floats[6,i] := FieldByName('compare_money').AsCurrency;
        if i = 3 then begin
          Floats[7,i] := PrevLeftMoney+Floats[1,i]+Floats[2,i]-Floats[3,i]-Floats[4,i]+Floats[5,i]+Floats[6,i];
        end else begin
          Floats[7,i] := Floats[7,i-1]+Floats[1,i]+Floats[2,i]-Floats[3,i]-Floats[4,i]+Floats[5,i]+Floats[6,i];
        end;
        Cells[8, i] := FieldByName('memo').AsString;
        Next;
      end;
      EndUpdate;
      Cells[0, RowCount-1] := '합계';
      Floats[1,RowCount-1] := ColumnSum(1,2,RowCount-2);
      Floats[2,RowCount-1] := ColumnSum(2,2,RowCount-2);
      Floats[3,RowCount-1] := ColumnSum(3,2,RowCount-2);
      Floats[4,RowCount-1] := ColumnSum(4,2,RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5,2,RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6,2,RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7,RowCount-2,RowCount-2);
      FloatingFooter.Invalidate;
    end else begin
      RowCount := 4;
      BeginUpdate;
      Cells[0, 2] := '전월잔액';
      Floats[7,2] := PrevLeftMoney;
      EndUpdate;
      Cells[0, RowCount-1] := '합계';
      Floats[1,RowCount-1] := ColumnSum(1,2,RowCount-2);
      Floats[2,RowCount-1] := ColumnSum(2,2,RowCount-2);
      Floats[3,RowCount-1] := ColumnSum(3,2,RowCount-2);
      Floats[4,RowCount-1] := ColumnSum(4,2,RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5,2,RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6,2,RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7,RowCount-2,RowCount-2);
      FloatingFooter.Invalidate;
    end;
  end;
  grdMain.Row := 2;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM751.btnReportPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM751.btnReportPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM751.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
end;

procedure TBM751.edtFindBizNameExit(Sender: TObject);
begin
  if not edtFindBizName.Modified then Exit;

  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    edtFindBizName.SetFocus;
    Exit;
  end;
end;

procedure TBM751.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtFindBizName.Text)) = 0 then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from biz where name Like ''%' + Trim(edtFindBizName.Text) + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtFindBizName.Text := FieldByName('name').AsString;
        edtFindBizCode.Text := FieldByName('bizcode').AsString;
      end else begin
        BizFind1 := TBizFind1.Create(Self);
        try
          BizFind1.txtSelectName := edtFindBizName.Text;
          BizFind1.ShowModal;
        finally
          if BizFind1.ModalResult = mrOk then begin
            Self.edtFindBizName.Text := BizFind1.txtSelectName;
            Self.edtFindBizCode.Text := BizFind1.txtSelectCode;
          end else begin
            Self.edtFindBizName.Clear;
            Self.edtFindBizCode.Clear;
          end;
          BizFind1.Free;
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM751.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM751.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM751.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    MergeCells(0,0,1,2);
    MergeCells(1,0,2,1);
    Cells[1,1] := '위탁';
    Cells[2,1] := '현매';
    for i := 3 to 8 do MergeCells(i,0,1,2);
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

procedure TBM751.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM751.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := IncMonth(Now(),-1);
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

function TBM751.GetPrevLeftMoney(SerachMonth, FromDate, ToDate,
  BizCode: string): Extended;
var
  PrevLeftMoney: Real;
begin
  PrevLeftMoney := 0;
  SQLText := 'select nvl(prev_left_money,0) as prev_left_money from month_summary '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and summary_date = ''' + SerachMonth + ''' '
           + '  and bizcode = ''' + bizcode + ''' ';
  with dm1.OraQuery4 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then PrevLeftMoney := FieldByName('prev_left_money').AsFloat;
  end;
  SQLText := 'select nvl(sum(decode(gubun,1,s_money,2,-s_money,3,-s_money,4,s_money,5,s_money,0)),0) as smoney '
           + 'from (select 1 as gubun, sum(commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
           + '      from buy '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + bizcode + ''' '
           + '        and reg_date between ''' + FromDate + ''' and ''' + ToDate + ''' '
           + '      union all '
           + '      select 2 as gubun, sum(commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
           + '      from return '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + bizcode + ''' '
           + '        and decision_date between ''' + FromDate + ''' and ''' + ToDate + ''' '
           + '        and decision_flag = ''1'' '
           + '      union all '
           + '      select 3 as gubun, sum(co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney+'
           + '        ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as s_money '
           + '      from pay '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + bizcode + ''' '
           + '        and pay_date between ''' + FromDate + ''' and ''' + ToDate + ''' '
           + '      union all '
           + '      select 4 as gubun, sum(money) as s_money '
           + '      from settle '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + bizcode + ''' '
           + '        and settle_date between ''' + FromDate + ''' and ''' + ToDate + ''' '
           + '      union all '
           + '      select 5 as gubun, sum(dd_settle_money) as s_money '
           + '      from account_compare '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + bizcode + ''' '
           + '        and account_date between ''' + FromDate + ''' and ''' + ToDate + ''' '
           + '     )';
  with dm1.OraQuery4 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    PrevLeftMoney := PrevLeftMoney + FieldByName('smoney').AsCurrency;
  end;
  Result := PrevLeftMoney;
end;

procedure TBM751.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0,1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..7]) then HAlign := taRightJustify;
end;

procedure TBM751.GridPrint(xKind: integer);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  smoney1 := 0;
  smoney2 := 0;
  smoney3 := 0;
  smoney4 := 0;
  smoney5 := 0;
  smoney6 := 0;
  smoney7 := 0;

  tmoney1 := 0;
  tmoney2 := 0;
  tmoney3 := 0;
  tmoney4 := 0;
  tmoney5 := 0;
  tmoney6 := 0;
  tmoney7 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 9, iRow);
    SetLength(SummaryArray, 7, iSumRow);
    SetLength(TotalArray, 7, iSumRow);
    aSummary := 0;
    for i := 1 to iRow do begin
      xSummaryCheck := 'N';
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i+1];
      StringArray[1, aIndex] := Cells[1, i+1];
      StringArray[2, aIndex] := Cells[2, i+1];
      StringArray[3, aIndex] := Cells[3, i+1];
      StringArray[4, aIndex] := Cells[4, i+1];
      StringArray[5, aIndex] := Cells[5, i+1];
      StringArray[6, aIndex] := Cells[6, i+1];
      StringArray[7, aIndex] := Cells[7, i+1];
      StringArray[8, aIndex] := Cells[8, i+1];

      if Cells[1, i+1] <> '' then smoney1 := smoney1 + Floats[1, i+1];
      if Cells[2, i+1] <> '' then smoney2 := smoney2 + Floats[2, i+1];
      if Cells[3, i+1] <> '' then smoney3 := smoney3 + Floats[3, i+1];
      if Cells[4, i+1] <> '' then smoney4 := smoney4 + Floats[4, i+1];
      if Cells[5, i+1] <> '' then smoney5 := smoney5 + Floats[5, i+1];
      if Cells[6, i+1] <> '' then smoney6 := smoney6 + Floats[6, i+1];
      if Cells[7, i+1] <> '' then smoney7 := Floats[7, i+1];

      if Cells[1, i+1] <> '' then tmoney1 := tmoney1 + Floats[1, i+1];
      if Cells[2, i+1] <> '' then tmoney2 := tmoney2 + Floats[2, i+1];
      if Cells[3, i+1] <> '' then tmoney3 := tmoney3 + Floats[3, i+1];
      if Cells[4, i+1] <> '' then tmoney4 := tmoney4 + Floats[4, i+1];
      if Cells[5, i+1] <> '' then tmoney5 := tmoney5 + Floats[5, i+1];
      if Cells[6, i+1] <> '' then tmoney6 := tmoney6 + Floats[6, i+1];
      if Cells[7, i+1] <> '' then tmoney7 := Floats[7, i+1];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        SummaryArray[1, aSummary] := smoney2;
        SummaryArray[2, aSummary] := smoney3;
        SummaryArray[3, aSummary] := smoney4;
        SummaryArray[4, aSummary] := smoney5;
        SummaryArray[5, aSummary] := smoney6;
        SummaryArray[6, aSummary] := smoney7;

        TotalArray[0, aSummary] := tmoney1;
        TotalArray[1, aSummary] := tmoney2;
        TotalArray[2, aSummary] := tmoney3;
        TotalArray[3, aSummary] := tmoney4;
        TotalArray[4, aSummary] := tmoney5;
        TotalArray[5, aSummary] := tmoney6;
        TotalArray[6, aSummary] := tmoney7;
        Inc(aSummary);
        smoney1 := 0;
        smoney2 := 0;
        smoney3 := 0;
        smoney4 := 0;
        smoney5 := 0;
        smoney6 := 0;
        smoney7 := 0;
        xSummaryCheck := 'Y';
      end;
    end;

    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := smoney1;
      SummaryArray[1, aSummary] := smoney2;
      SummaryArray[2, aSummary] := smoney3;
      SummaryArray[3, aSummary] := smoney4;
      SummaryArray[4, aSummary] := smoney5;
      SummaryArray[5, aSummary] := smoney6;
      SummaryArray[6, aSummary] := smoney7;

      TotalArray[0, aSummary] := tmoney1;
      TotalArray[1, aSummary] := tmoney2;
      TotalArray[2, aSummary] := tmoney3;
      TotalArray[3, aSummary] := tmoney4;
      TotalArray[4, aSummary] := tmoney5;
      TotalArray[5, aSummary] := tmoney6;
      TotalArray[6, aSummary] := tmoney7;
    end;

    StringDS751.RangeEnd := reCount;
    StringDS751.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report751.ShowReport;
    end else if xKind = 2 then begin
      Report751.PrepareReport();
      Report751.Print;
    end;
    StringArray := Nil;
    SummaryArray := Nil;
    TotalArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM751.Report751GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'bizname') = 0 then  Value := '매입처명 : ' + edtFindBizName.Text;
  if CompareText(VarName, 'branchname') = 0 then  Value := '지점명 : ' + cmbbxBranch.Text;
  if CompareText(VarName, 'finddate') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'printdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'reg_date') = 0 then Value := StringArray[0][StringDS751.RecNo];
  if CompareText(VarName, 'buymoney1') = 0 then Value := StringArray[1][StringDS751.RecNo];
  if CompareText(VarName, 'buymoney2') = 0 then Value := StringArray[2][StringDS751.RecNo];
  if CompareText(VarName, 'returnmoney') = 0 then Value := StringArray[3][StringDS751.RecNo];
  if CompareText(VarName, 'paymoney') = 0 then Value := StringArray[4][StringDS751.RecNo];
  if CompareText(VarName, 'settlemoney') = 0 then Value := StringArray[5][StringDS751.RecNo];
  if CompareText(VarName, 'comparemoney') = 0 then Value := StringArray[6][StringDS751.RecNo];
  if CompareText(VarName, 'leftmoney') = 0 then Value := StringArray[7][StringDS751.RecNo];
  if CompareText(VarName, 'remark') = 0 then Value := StringArray[8][StringDS751.RecNo];

  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'smoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'smoney3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'smoney4') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'smoney5') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[4][aPage]));
  if CompareText(VarName, 'smoney6') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[5][aPage]));
  if CompareText(VarName, 'smoney7') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[6][aPage]));

  if CompareText(VarName, 'tmoney1') = 0 then Value := Add_Comma(CurrToStr(TotalArray[0][aPage]));
  if CompareText(VarName, 'tmoney2') = 0 then Value := Add_Comma(CurrToStr(TotalArray[1][aPage]));
  if CompareText(VarName, 'tmoney3') = 0 then Value := Add_Comma(CurrToStr(TotalArray[2][aPage]));
  if CompareText(VarName, 'tmoney4') = 0 then Value := Add_Comma(CurrToStr(TotalArray[3][aPage]));
  if CompareText(VarName, 'tmoney5') = 0 then Value := Add_Comma(CurrToStr(TotalArray[4][aPage]));
  if CompareText(VarName, 'tmoney6') = 0 then Value := Add_Comma(CurrToStr(TotalArray[5][aPage]));
  if CompareText(VarName, 'tmoney7') = 0 then begin
    Value := Add_Comma(CurrToStr(TotalArray[6][aPage]));
    Inc(aPage);
  end;
end;

end.
