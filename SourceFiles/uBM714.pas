unit uBM714;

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
  TBM714 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    lblBranchName: TLabel;
    Label2: TLabel;
    btnFind: TLMDButton;
    edtPayDate: TEdit;
    grdMain: TAdvStringGrid;
    Label6: TLabel;
    StatusBar1: TStatusBar;
    Label11: TLabel;
    cmbbxBranch: TComboBox;
    chkbxBankNo: TCheckBox;
    btnOnlineSendCancel: TLMDButton;
    btnOnlineSendConfirm: TLMDButton;
    Label3: TLabel;
    Label4: TLabel;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report714: TfrxReport;
    StringDS714: TfrxUserDataSet;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtPayDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtPayDateExit(Sender: TObject);
    procedure btnOnlineSendCancelClick(Sender: TObject);
    procedure btnOnlineSendConfirmClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report714GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    smoney1, smoney2, smoney3 : Currency;
    aPage : integer;
  public
    { Public declarations }
  end;

var
  BM714: TBM714;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM714.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [5..7] then Format.Format := '#,##0';
end;

procedure TBM714.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..4] then ExportCellAsString := True;
  if GridCol in [5..7] then ExportCellAsString := False;
end;

procedure TBM714.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM714.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM714.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;

  GridClear(grdMain);

  SQLText := 'select p.bizcode, z.name as bizname, p.cash_money, p.draft_money, p.state_flag, p.sum_money, '
           + '  b.account_no, b.master, b.name as bankname '
           + 'from (select bizcode, '
           + '        co_ca_fixedmoney+ca_ca_fixedmoney as cash_money, '
           + '        co_dr_fixedmoney+ca_dr_fixedmoney as draft_money, '
           + '        state_flag, '
           + '        co_ca_fixedmoney+co_dr_fixedmoney+ca_ca_fixedmoney+ca_dr_fixedmoney as sum_money '
           + '      from payplan '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '        and state_flag = ''2'' '
           + '        and (co_ca_fixedmoney+co_dr_fixedmoney+ca_ca_fixedmoney+ca_dr_fixedmoney) <> 0 '
           + '     union all '
           + '      select bizcode, '
           + '        co_on_decisionmoney+ca_on_decisionmoney as cash_money, '
           + '        0 as draft_money, '
           + '        state_flag, '
           + '        co_on_decisionmoney+ca_on_decisionmoney as sum_money '
           + '       from payplan '
           + '       where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '         and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '         and state_flag = ''3'' '
           + '         and (co_on_decisionmoney+ca_on_decisionmoney) <> 0 '
           + '      ) p, biz z, bank b '
           + 'where p.bizcode = z.bizcode ';
    if chkbxBankNo.Checked then begin
      SQLText := SQLText
           + '  and z.bizcode = b.bizcode ';
    end else begin
      SQLText := SQLText
           + '  and z.bizcode = b.bizcode(+) ';
    end;
    SQLText := SQLText
           + 'order by bizname ';
  with dm1.OraQuery4, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 4;
    end else begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 2 to RecordCount+1 do begin
        Cells[0, i] := IntToStr(i-1);
        Cells[1, i] := FieldByName('bizname').AsString;
        Cells[2, i] := FieldByName('bankname').AsString;
        Cells[3, i] := FieldByName('account_no').AsString;
        Cells[4, i] := FieldByName('master').AsString;
        Floats[5,i] := FieldByName('cash_money').AsCurrency;
        Floats[6,i] := FieldByName('draft_money').AsCurrency;
        Floats[7,i] := FieldByName('sum_money').AsCurrency;
        Cells[8, i] := FieldByName('bizcode').AsString;
        Next;
      end;
      EndUpdate;
      Cells[1, RowCount-1] := '합  계';
      Floats[5,RowCount-1] := ColumnSum(5,2,RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6,2,RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7,2,RowCount-2);
      FloatingFooter.Invalidate;
    end;
    Row := 2;
    RowSelect[grdMain.Row] := True;
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM714.btnOnlineSendCancelClick(Sender: TObject);
var
  i, iRow : integer;
begin
  iRow := grdMain.Row;

  with grdMain do begin
    for i := RowCount-2 downto 2 do begin
      if RowSelect[i] then begin
        BeginUpdate;
        RemoveRows(i, 1);
        EndUpdate;
        if RowCount = 3 then begin
          GridClear(grdMain);
          RowCount := 4;
          iRow := 2;
          RowSelect[iRow] := True;
          SetFocus;
          Exit;
        end;
      end;
    end;
    AutoNumberCol(0);

    Floats[5,RowCount-1] := ColumnSum(5,2,RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6,2,RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7,2,RowCount-2);
    FloatingFooter.Invalidate;

    if iRow > RowCount-2 then iRow := RowCount-2;
    RowSelect[iRow] := True;
    SetFocus;
  end;
end;

procedure TBM714.btnOnlineSendConfirmClick(Sender: TObject);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, 1]) = 0 then begin
    Application.MessageBox('등록할 자료가 없습니다', '확인', MB_OK);
    Exit;
  end;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'delete from paysend '
             + 'where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
             + '  and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    with grdMain do begin
      for i := 2 to RowCount-2 do begin
        SQLText := 'insert into paysend (pay_month, branchcode, bizcode, '
                 + '  cash_money, draft_money, state_flag) '
                 + 'values ('
                 + ' ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''', '
                 + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                 + ' ''' + Cells[8, i] + ''', '
                 + ' ' + FloatToStr(Floats[5, i]) + ', '
                 + ' ' + FloatToStr(Floats[6, i]) + ', '
                 + ' ''1'') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('송금예정 확정이 정상적으로 등록 되었습니다', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('송금예정 확정등록이 실패하였습니다.', '확인', MB_OK);
  end;
  grdMain.SetFocus;
end;

procedure TBM714.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  smoney1 := 0;
  smoney2 := 0;
  smoney3 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 8, iRow);
    SetLength(SummaryArray, 3, iSumRow);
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

      smoney1 := smoney1 + Floats[5, i+1];
      smoney2 := smoney2 + Floats[6, i+1];
      smoney3 := smoney3 + Floats[7, i+1];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        SummaryArray[1, aSummary] := smoney2;
        SummaryArray[2, aSummary] := smoney3;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := smoney1;
      SummaryArray[1, aSummary] := smoney2;
      SummaryArray[2, aSummary] := smoney3;
    end;

    StringDS714.RangeEnd := reCount;
    StringDS714.RangeEndCount := iRow;
    Report714.ShowReport;
    //--Report714.PrepareReport();
    //--Report714.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM714.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  smoney1 := 0;
  smoney2 := 0;
  smoney3 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 8, iRow);
    SetLength(SummaryArray, 3, iSumRow);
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

      smoney1 := smoney1 + Floats[5, i+1];
      smoney2 := smoney2 + Floats[6, i+1];
      smoney3 := smoney3 + Floats[7, i+1];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        SummaryArray[1, aSummary] := smoney2;
        SummaryArray[2, aSummary] := smoney3;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := smoney1;
      SummaryArray[1, aSummary] := smoney2;
      SummaryArray[2, aSummary] := smoney3;
    end;

    StringDS714.RangeEnd := reCount;
    StringDS714.RangeEndCount := iRow;
    //--Report714.ShowReport;
    Report714.PrepareReport();
    Report714.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM714.edtPayDateExit(Sender: TObject);
begin
  if Length(Trim(StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]))) = 0 then Exit;

  edtPayDate.Text := StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]);
  if Length(Trim(edtPayDate.Text)) = 6 then begin
    edtPayDate.Text := Copy(edtPayDate.Text,1,4) + '-' + Copy(edtPayDate.Text,5,2);
  end else begin
    edtPayDate.Text := '';
  end;
end;

procedure TBM714.edtPayDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM714.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM714.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  chkbxBankNo.Checked := True;

  with grdMain do begin
    for i := 0 to 4 do MergeCells(i,0,1,2);
    MergeCells(5,0,2,1);
    Cells[5,1] := '현 금';
    Cells[6,1] := '어 음';
    MergeCells(7,0,1,2);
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

procedure TBM714.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM714.FormShow(Sender: TObject);
begin
  grdMain.HideColumns(8, 8);
  edtPayDate.Text := FormatDateTime('yyyy-mm', IncMonth(Now(),-1));
  edtPayDate.SetFocus;
end;

procedure TBM714.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 3) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [5..7]) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM714.Report714GetValue(const VarName: string; var Value: Variant);
begin
  if chkbxBankNo.Checked then begin
    if CompareText(VarName, 'kind1') = 0 then Value := '조건 : ' + chkbxBankNo.Caption;
  end else begin
    if CompareText(VarName, 'kind1') = 0 then Value := '';
  end;
  if CompareText(VarName, 'kind2') = 0 then Value := '지불일자 : ' + edtPayDate.Text;
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS714.RecNo];
  if CompareText(VarName, 'name') = 0 then Value := StringArray[1][StringDS714.RecNo];
  if CompareText(VarName, 'bank') = 0 then Value := StringArray[2][StringDS714.RecNo];
  if CompareText(VarName, 'bankno') = 0 then Value := StringArray[3][StringDS714.RecNo];
  if CompareText(VarName, 'bankname') = 0 then Value := StringArray[4][StringDS714.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[5][StringDS714.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[6][StringDS714.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[7][StringDS714.RecNo];

  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'smoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'smoney3') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
    Inc(aPage);
  end;
end;

end.

