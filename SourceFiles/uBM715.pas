unit uBM715;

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
  TBM715 = class(TForm)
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
    Label6: TLabel;
    StatusBar1: TStatusBar;
    Label11: TLabel;
    chkbxConfirm: TCheckBox;
    btnOnlineSendCancel: TLMDButton;
    btnOnlineSendConfirm: TLMDButton;
    Label3: TLabel;
    Label4: TLabel;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    Label7: TLabel;
    StringDS715: TfrxUserDataSet;
    Report715: TfrxReport;
    grdMain: TAdvStringGrid;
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
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report715GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    smoney1, smoney2, smoney3 : Currency;
    smoney4, smoney5, smoney6, smoney7 : Currency;
    aPage : integer;
  public
    { Public declarations }
  end;

var
  BM715: TBM715;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM715.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [5..11] then Format.Format := '#,##0';
end;

procedure TBM715.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..4] then ExportCellAsString := True;
  if GridCol in [5..11] then ExportCellAsString := False;
end;

procedure TBM715.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM715.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM715.btnFindClick(Sender: TObject);
var
  i : integer;
  xStateFlagString : string;
begin
  Screen.Cursor := crSQLWait;

  GridClear(grdMain);

  if chkbxConfirm.Checked = False then begin
    xStateFlagString := ' in (''1'', ''2'') ';
  end else begin
    xStateFlagString := ' = ''1'' ';
  end;

  SQLText := 'select b.bizcode, b.name as bizname, '
           + '  nvl(sum(p.send_money1),0) as send_money1, '
           + '  nvl(sum(p.send_money2),0) as send_money2, '
           + '  nvl(sum(p.send_money3),0) as send_money3, '
           + '  nvl(sum(p.send_money4),0) as send_money4, '
           + '  nvl(sum(p.send_money5),0) as send_money5, '
           + '  nvl(sum(p.send_money6),0) as send_money6, '
           + '  nvl(sum(p.send_money7),0) as send_money7, '
           + '  nvl(sum(p.send_money8),0) as send_money8, '
           + '  nvl(sum(p.send_money1+p.send_money2+p.send_money3+p.send_money4+p.send_money5+p.send_money6+p.send_money7+p.send_money8),0) as sum_money, '
           + '  bb.account_no, bb.master, bb.name as bankname '
           + 'from ('
           + '      select bizcode, (cash_money+draft_money) as send_money1, '
           + '        0 as send_money2, 0 as send_money3, 0 as send_money4, 0 as send_money5, '
           + '        0 as send_money6,  0 as send_money7, 0 as send_money8 '
           + '      from paysend '
           + '      where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '        and branchcode = ''201'' '
           + '        and state_flag ' + xStateFlagString + ' '
           + '      select bizcode, 0 as send_money1, (cash_money+draft_money) as send_money2, '
           + '        0 as send_money3, 0 as send_money4, 0 as send_money5, 0 as send_money6, '
           + '        0 as send_money7, 0 as send_money8 '
           + '      from paysend '
           + '      where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '        and branchcode = ''202'' '
           + '        and state_flag ' + xStateFlagString + ' '
           + '     union all '
           + '      select bizcode, 0 as send_money1, 0 as send_money2, '
           + '        (cash_money+draft_money) as send_money3, '
           + '        0 as send_money4, 0 as send_money5, 0 as send_money6, 0 as send_money7, 0 as send_money8 '
           + '      from paysend '
           + '      where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '        and branchcode = ''203'' '
           + '        and state_flag ' + xStateFlagString + ' '
           + '     union all '
           + '      select bizcode, 0 as send_money1, 0 as send_money2, 0 as send_money3, '
           + '        (cash_money+draft_money) as send_money4, 0 as send_money5, 0 as send_money6, '
           + '        0 as send_money7, 0 as send_money8 '
           + '      from paysend '
           + '      where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '        and branchcode = ''204'' '
           + '        and state_flag ' + xStateFlagString + ' '
           + '     union all '
           + '      select bizcode, 0 as send_money1, 0 as send_money2, 0 as send_money3, 0 as send_money4, '
           + '        (cash_money+draft_money) as send_money5, '
           + '        0 as send_money6, 0 as send_money7, 0 as send_money8 '
           + '      from paysend '
           + '      where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '        and branchcode = ''205'' '
           + '        and state_flag ' + xStateFlagString + ' '
           + '     union all '
           + '      select bizcode, 0 as send_money1, 0 as send_money2, 0 as send_money3, '
           + '        0 as send_money4, 0 as send_money5, '
           + '        (cash_money+draft_money) as send_money6, 0 as send_money7, 0 as send_money8 '
           + '      from paysend '
           + '      where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '        and branchcode = ''301'' '
           + '        and state_flag ' + xStateFlagString + ' '
           + '     union all '
           + '      select bizcode, 0 as send_money1, 0 as send_money2, 0 as send_money3, 0 as send_money4, '
           + '        0 as send_money5, 0 as send_money6, '
           + '        (cash_money+draft_money) as send_money7, 0 as send_money8 '
           + '      from paysend '
           + '      where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '        and branchcode = ''302'' '
           + '        and state_flag ' + xStateFlagString + ' '
           + '     union all '
           + '      select bizcode, 0 as send_money1, 0 as send_money2, 0 as send_money3, 0 as send_money4, '
           + '        0 as send_money5, 0 as send_money6, 0 as send_money7, (cash_money+draft_money) as send_money8 '
           + '      from paysend '
           + '      where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '        and branchcode = ''303'' '
           + '        and state_flag ' + xStateFlagString + ' '
           + '     ) p, biz b, bank bb '
           + ' where p.bizcode = b.bizcode '
           + '   and b.bizcode = bb.bizcode(+) '
           + ' group by b.bizcode, b.name, bb.account_no, bb.master, bb.name '
           + ' order by bizname ';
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
        Cells[0,  i] := IntToStr(i-1);
        Cells[1,  i] := FieldByName('bizname').AsString;
        Cells[2,  i] := FieldByName('bankname').AsString;
        Cells[3,  i] := FieldByName('account_no').AsString;
        Cells[4,  i] := FieldByName('master').AsString;
        Floats[5, i] := FieldByName('send_money1').AsCurrency;
        Floats[6, i] := FieldByName('send_money2').AsCurrency;
        Floats[7, i] := FieldByName('send_money3').AsCurrency;
        Floats[8, i] := FieldByName('send_money4').AsCurrency;
        Floats[9, i] := FieldByName('send_money5').AsCurrency;
        Floats[10,i] := FieldByName('send_money6').AsCurrency;
        Floats[11,i] := FieldByName('sum_money').AsCurrency;
        Cells[12, i] := FieldByName('bizcode').AsString;
        Next;
      end;
      EndUpdate;
      Cells[1, RowCount-1] := '합  계';
      Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 2, RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 2, RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
      Floats[10,RowCount-1] := ColumnSum(10,2, RowCount-2);
      Floats[11,RowCount-1] := ColumnSum(11,2, RowCount-2);
      FloatingFooter.Invalidate;
    end;
    Row := 2;
    RowSelect[grdMain.Row] := True;
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM715.btnOnlineSendCancelClick(Sender: TObject);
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

    Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[6, RowCount-1] := ColumnSum(6, 2, RowCount-2);
    Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
    Floats[8, RowCount-1] := ColumnSum(8, 2, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10,2, RowCount-2);
    Floats[11,RowCount-1] := ColumnSum(11,2, RowCount-2);
    FloatingFooter.Invalidate;

    if iRow > RowCount-2 then iRow := RowCount-2;
    RowSelect[iRow] := True;
    SetFocus;
  end;
end;

procedure TBM715.btnOnlineSendConfirmClick(Sender: TObject);
var
  i, n, iBranchCnt, iCol : integer;
  xBranchCode : string;
begin
  if Length(grdMain.Cells[1, 1]) = 0 then begin
    Application.MessageBox('결재할 자료가 없습니다', '확인', MB_OK);
    Exit;
  end;

  dm1.OraSession1.StartTransaction;
  try
    with grdMain do begin
      for n := 1 to iBranchCnt do begin
        case n of
          1 : begin
                xBranchCode := '201';
                iCol := 5;
              end;
          2 : begin
                xBranchCode := '202';
                iCol := 6;
              end;
          3 : begin
                xBranchCode := '203';
                iCol := 7;
              end;
          4 : begin
                xBranchCode := '204';
                iCol := 8;
              end;
          5 : begin
                xBranchCode := '205';
                iCol := 9;
              end;
          6 : begin
                xBranchCode := '301';
                iCol := 10;
              end;
          7 : begin
                xBranchCode := '302';
                iCol := 11;
              end;
          8 : begin
                xBranchCode := '303';
                iCol := 12;
              end;
        end;

        for i := 2 to RowCount-2 do begin
          SQLText := 'select * from paysend '
                   + 'where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
                   + '  and branchcode = ''' + xBranchCode + ''' '
                   + '  and bizcode = ''' + Cells[12, i] + ''' ';
          with dm1.OraQuery4 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if (RecordCount <> 0) and (FieldByName('state_flag').AsString = '1') then begin
              //--PaySend
              SQLText := 'update paysend set state_flag = ''2'' '
                       + 'where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
                       + '  and branchcode = ''' + xBranchCode + ''' '
                       + '  and bizcode = ''' + Cells[12, i] + ''' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;

              //--PayPlan
              SQLText := 'update payplan set state_flag = ''3'' '
                       + 'where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
                       + '  and branchcode = ''' + xBranchCode + ''' '
                       + '  and bizcode = ''' + Cells[12, i] + ''' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;

              //--Pay
              SQLText := 'select nvl(max(pay_no+1),' + FormatDateTime('yyyymmdd', Now()) + '0001) as max_no '
                       + 'from pay '
                       + 'where branchcode = ''' + xBranchCode + ''' '
                       + '  and pay_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' ';
              with dm1.OraQuery6 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                Open;
              end;

              SQLText := 'insert into pay (branchcode, pay_no, pay_date, bizcode, '
                      + '  co_ca_decisionmoney, co_dr_decisionmoney, co_on_decisionmoney, '
                      + '  ca_ca_decisionmoney, ca_dr_decisionmoney, ca_on_decisionmoney, '
                      + '  draft_finish_date, draft_no, emp_no, reg_date, memo ) '
                      + 'values ( '
                      + ' ''' + xBranchCode + ''', '
                      + ' ''' + dm1.OraQuery6.FieldByName('max_no').AsString + ''', '
                      + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                      + ' ''' + Cells[12, i] + ''', '
                      + ' 0, '
                      + ' 0, '
                      + '   ' + FloatToStr(Floats[iCol, i]) + ', '
                      + ' 0, '
                      + ' 0, '
                      + ' 0, '
                      + ' '''', '
                      + ' '''', '
                      + ' ''' + MainForm.UserCode + ''', '
                      + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                      + ' ''정기지불(송금)'') ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
          end;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('송금 결재가 정상적으로 등록 되었습니다', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('송금 결재등록이 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
  grdMain.SetFocus;
end;

procedure TBM715.btnPreviewClick(Sender: TObject);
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

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 12, iRow);
    SetLength(SummaryArray, 7, iSumRow);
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
      StringArray[9, aIndex] := Cells[9, i+1];
      StringArray[10,aIndex] := Cells[10,i+1];
      StringArray[11,aIndex] := Cells[11,i+1];

      smoney1 := smoney1 + Floats[5, i+1];
      smoney2 := smoney2 + Floats[6, i+1];
      smoney3 := smoney3 + Floats[7, i+1];
      smoney4 := smoney4 + Floats[8, i+1];
      smoney5 := smoney5 + Floats[9, i+1];
      smoney6 := smoney6 + Floats[10,i+1];
      smoney7 := smoney7 + Floats[11,i+1];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        SummaryArray[1, aSummary] := smoney2;
        SummaryArray[2, aSummary] := smoney3;
        SummaryArray[3, aSummary] := smoney4;
        SummaryArray[4, aSummary] := smoney5;
        SummaryArray[5, aSummary] := smoney6;
        SummaryArray[6, aSummary] := smoney7;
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
    end;

    StringDS715.RangeEnd := reCount;
    StringDS715.RangeEndCount := iRow;
    Report715.ShowReport;
    //--Report715.PrepareReport();
    //--Report715.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM715.btnPrintClick(Sender: TObject);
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

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 12, iRow);
    SetLength(SummaryArray, 7, iSumRow);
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
      StringArray[9, aIndex] := Cells[9, i+1];
      StringArray[10,aIndex] := Cells[10,i+1];
      StringArray[11,aIndex] := Cells[11,i+1];

      smoney1 := smoney1 + Floats[5, i+1];
      smoney2 := smoney2 + Floats[6, i+1];
      smoney3 := smoney3 + Floats[7, i+1];
      smoney4 := smoney4 + Floats[8, i+1];
      smoney5 := smoney5 + Floats[9, i+1];
      smoney6 := smoney6 + Floats[10,i+1];
      smoney7 := smoney7 + Floats[11,i+1];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        SummaryArray[1, aSummary] := smoney2;
        SummaryArray[2, aSummary] := smoney3;
        SummaryArray[3, aSummary] := smoney4;
        SummaryArray[4, aSummary] := smoney5;
        SummaryArray[5, aSummary] := smoney6;
        SummaryArray[6, aSummary] := smoney7;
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
    end;

    StringDS715.RangeEnd := reCount;
    StringDS715.RangeEndCount := iRow;
    //--Report715.ShowReport;
    Report715.PrepareReport();
    Report715.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM715.edtPayDateExit(Sender: TObject);
begin
  if Length(Trim(StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]))) = 0 then Exit;

  edtPayDate.Text := StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]);
  if Length(Trim(edtPayDate.Text)) = 6 then begin
    edtPayDate.Text := Copy(edtPayDate.Text,1,4) + '-' + Copy(edtPayDate.Text,5,2);
  end else begin
    edtPayDate.Text := '';
  end;
end;

procedure TBM715.edtPayDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM715.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM715.FormCreate(Sender: TObject);
var
  i, xBranchCount : integer;
begin
  chkbxConfirm.Checked := True;

  SQLText := 'select * from branch';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    xBranchCount := RecordCount;
    for i := 1 to xBranchCount do begin
      grdMain.AddColumn;
      Next;
    end;
  end;
  with grdMain do begin
    for i := 0 to 4 do MergeCells(i,0,1,2);
    MergeCells(5,0,6,1);
    Cells[5, 1] := '종로점';
    Cells[6, 1] := '울산점';
    Cells[7, 1] := '청라점';
    Cells[8, 1] := '용인점';
    Cells[9, 1] := '울산점';
    Cells[10,1] := '신촌점';
    MergeCells(11,0,1,2);
  end;
end;

procedure TBM715.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM715.FormShow(Sender: TObject);
begin
  grdMain.HideColumns(12, 13);

  edtPayDate.Text := FormatDateTime('yyyy-mm', IncMonth(Now(),-1));
  edtPayDate.SetFocus;
end;

procedure TBM715.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 3) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [5..11]) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM715.Report715GetValue(const VarName: string; var Value: Variant);
begin
  if chkbxConfirm.Checked then begin
    if CompareText(VarName, 'kind1') = 0 then Value := '조건 : ' + chkbxConfirm.Caption;
  end else begin
    if CompareText(VarName, 'kind1') = 0 then Value := '';
  end;
  if CompareText(VarName, 'kind2') = 0 then Value := '지불일자 : ' + edtPayDate.Text;
  if CompareText(VarName, 'branch') = 0 then  Value := MainForm.UserBranchName;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS715.RecNo];
  if CompareText(VarName, 'name') = 0 then Value := StringArray[1][StringDS715.RecNo];
  if CompareText(VarName, 'bank') = 0 then Value := StringArray[2][StringDS715.RecNo];
  if CompareText(VarName, 'bankno') = 0 then Value := StringArray[3][StringDS715.RecNo];
  if CompareText(VarName, 'bankname') = 0 then Value := StringArray[4][StringDS715.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[5][StringDS715.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[6][StringDS715.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[7][StringDS715.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[8][StringDS715.RecNo];
  if CompareText(VarName, 'money5') = 0 then Value := StringArray[9][StringDS715.RecNo];
  if CompareText(VarName, 'money6') = 0 then Value := StringArray[10][StringDS715.RecNo];
  if CompareText(VarName, 'money7') = 0 then Value := StringArray[11][StringDS715.RecNo];

  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'smoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'smoney3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'smoney4') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'smoney5') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[4][aPage]));
  if CompareText(VarName, 'smoney6') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[5][aPage]));
  if CompareText(VarName, 'smoney7') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[6][aPage]));
    Inc(aPage);
  end;
end;

end.
