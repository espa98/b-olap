unit uBM758;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, Vcl.Samples.Spin,
  tmsAdvGridExcel, frxClass;

type
  TBM758 = class(TForm)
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
    Label34: TLabel;
    edtFindBizName: TEdit;
    edtFindBizCode: TEdit;
    edtSpinYear: TSpinEdit;
    Label4: TLabel;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report758: TfrxReport;
    StringDS758: TfrxUserDataSet;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure edtFindBizNameExit(Sender: TObject);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure Report758GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    smoney1, smoney2, smoney3, smoney4 : Currency;
    smoney5, smoney6, smoney7, smoney8, smoney9 : Currency;
    aPage : integer;
    procedure GridPrint(xKind : integer);
    function GetPrevLeftMoney(SerachMonth, FromDate, ToDate, BizCode: string): Extended;
  public
    { Public declarations }
  end;

var
  BM758: TBM758;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM758.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..9] then Format.Format := '#,##0';
end;

procedure TBM758.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..9] then ExportCellAsString := False;
end;

procedure TBM758.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM758.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매입처별잔액현황');
  grdMain.SetFocus;
end;

procedure TBM758.btnFindClick(Sender: TObject);
var
  xFromDate, xToDate : string;
  i : integer;
  PrevSearchMonth, PrevFromDate, PrevToDate: string;
  PrevLeftMoney: Extended;
begin
  xFromDate := edtSpinYear.Text + '0101';
  xToDate := edtSpinYear.Text + '1231';

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  PrevSearchMonth := '201801';
  PrevFromDate := '20180101';
  PrevToDate := IntToStr((edtSpinYear.Value - 1)) + '1231';
  PrevLeftMoney := GetPrevLeftMoney(PrevSearchMonth, PrevFromDate, PrevToDate, edtFindBizCode.Text);

  SQLText := 'select substr(reg_date,1,6) as reg_date, '
           + '  sum(decode(gubun,11,s_money,0)) as buy_money1, '
           + '  sum(decode(gubun,12,s_money,0)) as buy_money2, '
           + '  sum(decode(gubun,2,s_money,0)) as return_money, '
           + '  sum(decode(gubun,3,s_money,0)) as pay_money, '
           + '  sum(decode(gubun,4,s_money,0)) as settle_money, '
           + '  sum(decode(gubun,5,s_money,0)) as compare_money, '
           + '  sum(decode(gubun,6,s_money,0)) as sale_money, '
           + '  sum(decode(gubun,7,s_money,0)) as stock_money '
           + 'from (select 11 as gubun, reg_date, commit_tmoney+sellout_tmoney+cashbuy_tmoney as s_money '
           + '      from buy '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      union all '
           + '      select 12 as gubun, reg_date, cashbuy_tmoney as s_money '
           + '      from buy '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      union all '
           + '      select 2 as gubun, decision_date as reg_date, (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
           + '      from return '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and decision_flag = ''1'' '
           + '      union all '
           + '      select 3 as gubun, pay_date as reg_date, (co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney+'
           + '        ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as s_money '
           + '      from pay '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and pay_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      union all '
           + '      select 4 as gubun, settle_date as reg_date, money as s_money '
           + '      from settle '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and settle_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      union all '
           + '      select 5 as gubun, account_date as reg_date, dd_settle_money as s_money '
           + '      from account_compare '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and account_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      union all '
           + '      select 6 as gubun, sale_date as reg_date, (price * buy_rate * ea * 0.01) as s_money '
           + '      from (select * from salede union all select * from tsalede) '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and salediv_flag in (''1'',''2'') '
           + '      union all '
           + '      select 7 as gubun, summary_date as reg_date, (stock_co_money+stock_se_money+stock_ca_money) as s_money '
           + '      from month_summary '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and summary_date like ''' + edtSpinYear.Text + '%'' '
           + '     ) '
           + 'group by substr(reg_date,1,6) '
           + 'order by reg_date ';
  with dm1.OraQuery5, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      RowCount := RecordCount+3;
      BeginUpdate;
      Cells[0, 1] := '전월잔액';
      Floats[6,1] := PrevLeftMoney;
      for i := 2 to RecordCount+1 do begin
        Cells[0, i] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                     + Copy(FieldByName('reg_date').AsString,5,2);
        Floats[1,i] := FieldByName('buy_money1').AsCurrency;
        Floats[2,i] := FieldByName('return_money').AsCurrency;
        Floats[3,i] := FieldByName('pay_money').AsCurrency;
        Floats[4,i] := FieldByName('settle_money').AsCurrency;
        Floats[5,i] := FieldByName('compare_money').AsCurrency;
        if i = 2 then begin
          Floats[6,i] := PrevLeftMoney + Floats[1,i] - Floats[2,i] - Floats[3,i] + Floats[4,i] + Floats[5,i];
        end else begin
          Floats[6,i] := Floats[6,i-1] + Floats[1,i] - Floats[2,i] - Floats[3,i] + Floats[4,i] + Floats[5,i];
        end;
        Floats[7,i] := FieldByName('buy_money2').AsCurrency;
        Floats[8,i] := FieldByName('sale_money').AsCurrency;
        Floats[9,i] := FieldByName('stock_money').AsCurrency;
        Next;
      end;
      EndUpdate;
    end else begin
      RowCount := 3;
      BeginUpdate;
      Cells[0, 1] := '전월잔액';
      Floats[6,1] := PrevLeftMoney;
      EndUpdate;
    end;
    Cells[0, RowCount-1] := '합계';
    Floats[1,RowCount-1] := ColumnSum(1,1,RowCount-2);
    Floats[2,RowCount-1] := ColumnSum(2,1,RowCount-2);
    Floats[3,RowCount-1] := ColumnSum(3,1,RowCount-2);
    Floats[4,RowCount-1] := ColumnSum(4,1,RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5,1,RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6,RowCount-2,RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7,1,RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8,1,RowCount-2);
    Floats[9,RowCount-1] := ColumnSum(9,RowCount-2,RowCount-2);
    FloatingFooter.Invalidate;
  end;
  grdMain.Row := 1;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM758.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM758.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM758.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM758.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
end;

procedure TBM758.edtFindBizNameExit(Sender: TObject);
begin
  if not edtFindBizName.Modified then Exit;

  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    edtFindBizName.SetFocus;
    Exit;
  end;
end;

procedure TBM758.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtFindBizName.Text)) = 0 then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from biz where name Like ''' + Trim(edtFindBizName.Text) + '%'' ';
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

procedure TBM758.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM758.FormCreate(Sender: TObject);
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

procedure TBM758.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM758.FormShow(Sender: TObject);
begin
  edtSpinYear.Text := FormatDateTime('yyyy', Now());
  edtFindBizName.SetFocus;
end;

function TBM758.GetPrevLeftMoney(SerachMonth, FromDate, ToDate,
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

procedure TBM758.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..9]) then HAlign := taRightJustify;
end;

procedure TBM758.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 0) and (ARow < grdMain.RowCount-1) and (ACol = 6) then ABrush.Color := clInfoBk;
end;

procedure TBM758.GridPrint(xKind: integer);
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
  smoney8 := 0;
  smoney9 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 10, iRow);
    SetLength(SummaryArray, 9, iSumRow);
    aSummary := 0;
    for i := 1 to iRow do begin
      xSummaryCheck := 'N';
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[4, i];
      StringArray[5, aIndex] := Cells[5, i];
      StringArray[6, aIndex] := Cells[6, i];
      StringArray[7, aIndex] := Cells[7, i];
      StringArray[8, aIndex] := Cells[8, i];
      StringArray[9, aIndex] := Cells[9, i];

      if Cells[1, i] <> '' then smoney1 := smoney1 + Floats[1, i];
      if Cells[2, i] <> '' then smoney2 := smoney2 + Floats[2, i];
      if Cells[3, i] <> '' then smoney3 := smoney3 + Floats[3, i];
      if Cells[4, i] <> '' then smoney4 := smoney4 + Floats[4, i];
      if Cells[5, i] <> '' then smoney5 := smoney5 + Floats[5, i];
      if Cells[6, i] <> '' then smoney6 := smoney6 + Floats[6, i];
      if Cells[7, i] <> '' then smoney7 := smoney7 + Floats[7, i];
      if Cells[8, i] <> '' then smoney8 := smoney8 + Floats[8, i];
      if Cells[9, i] <> '' then smoney9 := smoney9 + Floats[9, i];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        SummaryArray[1, aSummary] := smoney2;
        SummaryArray[2, aSummary] := smoney3;
        SummaryArray[3, aSummary] := smoney4;
        SummaryArray[4, aSummary] := smoney5;
        SummaryArray[5, aSummary] := smoney6;
        SummaryArray[6, aSummary] := smoney7;
        SummaryArray[7, aSummary] := smoney8;
        SummaryArray[8, aSummary] := smoney9;
        Inc(aSummary);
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
      SummaryArray[7, aSummary] := smoney8;
      SummaryArray[8, aSummary] := smoney9;
    end;

    StringDS758.RangeEnd := reCount;
    StringDS758.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report758.ShowReport;
    end else if xKind = 2 then begin
      Report758.PrepareReport();
      Report758.Print;
    end;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM758.Report758GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then Value := '매입처명 : ' + edtFindBizName.Text;
  if CompareText(VarName, 'kind2') = 0 then Value := '조회일자 : ' + edtSpinYear.Text + ' 년';
  if CompareText(VarName, 'branchname') = 0 then Value := '지점명 : ' + MainForm.UserBranchName;
  if CompareText(VarName, 'printdate') = 0 then Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'date1') = 0 then Value := StringArray[0][StringDS758.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[1][StringDS758.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[2][StringDS758.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[3][StringDS758.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[4][StringDS758.RecNo];
  if CompareText(VarName, 'money5') = 0 then Value := StringArray[5][StringDS758.RecNo];
  if CompareText(VarName, 'money6') = 0 then Value := StringArray[6][StringDS758.RecNo];
  if CompareText(VarName, 'money7') = 0 then Value := StringArray[7][StringDS758.RecNo];
  if CompareText(VarName, 'money8') = 0 then Value := StringArray[8][StringDS758.RecNo];
  if CompareText(VarName, 'money9') = 0 then Value := StringArray[9][StringDS758.RecNo];

  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'smoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'smoney3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'smoney4') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'smoney5') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[4][aPage]));
  if CompareText(VarName, 'smoney6') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[5][aPage]));
  if CompareText(VarName, 'smoney7') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[6][aPage]));
  if CompareText(VarName, 'smoney8') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[7][aPage]));
  if CompareText(VarName, 'smoney9') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[8][aPage]));
    Inc(aPage);
  end;
end;

end.
