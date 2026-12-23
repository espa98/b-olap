unit uBM355;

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
  TSummary = record
    Ea : Currency;
    Total : Currency;
    Tex : Currency;
  end;

  TBM355 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdDetail: TAdvStringGrid;
    dtpFromDate: TDateTimePicker;
    Label34: TLabel;
    edtFindReturnNo: TEdit;
    cmbbxBranch: TComboBox;
    Label6: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    grdExcel: TAdvStringGrid;
    Report355: TfrxReport;
    StringDS355: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    cmbbxKind: TComboBox;
    btnReport: TLMDButton;
    frxReport1: TfrxReport;
    StringDS: TfrxUserDataSet;
    btnConfirmCancel: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure edtFindReturnNoKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report355GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnReportClick(Sender: TObject);
    procedure frxReport1GetValue(const VarName: string; var Value: Variant);
    procedure btnConfirmCancelClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    sum_ea, sum_money, tot_ea, tot_money : Currency;
    Sub_1, Sub_2, Tot_1, Tot_2 : Currency;
    CurrentPage, TotalPage : string;
    aPage : integer;
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM355: TBM355;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM355.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [5..6] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [5..9] then Format.Format := '#,##0';
  end;
end;

procedure TBM355.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [0..4] then ExportCellAsString := True;
    if GridCol in [5..6] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [1..4] then ExportCellAsString := True;
    if GridCol in [5..9] then ExportCellAsString := False;
  end;
end;

procedure TBM355.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM355.btnConfirmCancelClick(Sender: TObject);
var
  i : integer;
  sum1, sum2, sum3 : TSummary;
  ssql : string;
begin
  if Application.MessageBox('확정을 취소하시겠습니까?'+#13+#13+'취소하고 싶으시면 확인 버튼을 누르십시요',ddcaution,mb_okCancel)= IDCANCEL then
    Exit;

  sum1.ea := 0; sum1.Total := 0; sum1.Tex := 0;
  sum2.ea := 0; sum2.Total := 0; sum2.Tex := 0;
  sum3.ea := 0; sum3.Total := 0; sum3.Tex := 0;

  with grdDetail do begin
    for i := 1 to RowCount-2 do begin
      Case strtoint(Cells[12, i]) of
        1: begin
            Sum1.Ea := Sum1.Ea + Floats[7, i];
            Sum1.Total := Sum1.Total + Floats[8, i];
            Sum1.Tex := 0;
           end;
        2: begin
            Sum2.Ea := Sum2.Ea + Floats[7, i];
            Sum2.Total := Sum2.Total + Floats[8, i];
            Sum2.Tex := 0;
           end;
        3: begin
            Sum3.Ea := Sum3.Ea + Floats[7, i];
            Sum3.Total := Sum3.Total + Floats[8, i];
            Sum3.Tex := 0;
           end;
      end;
    end;
  end;

  dm1.OraSession1.StartTransaction;
  Try
    //--Return Update
    ssql := 'Update Return set Decision_Flag = ''0'' '
          + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
          + '  and return_no = ''' + grdMain.Cells[9, grdMain.Row] + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := ssql;
      ExecSQL;
    end;

    ssql := 'update month_summary set '
          + '  return_co_ea = return_co_ea - ' + CurrToStr(Sum1.Ea) + ', '
          + '  return_co_money = return_co_money - ' + CurrToStr(Sum1.Total) + ', '
          + '  return_se_ea = return_se_ea - ' + CurrToStr(Sum2.Ea) + ', '
          + '  return_se_money = return_se_money - ' + CurrToStr(Sum2.Total) + ', '
          + '  return_ca_ea = return_ca_ea - ' + CurrToStr(Sum3.Ea) + ', '
          + '  return_ca_money = return_ca_money - ' + CurrToStr(Sum3.Total) + ', '
          + '  left_money = left_money + ' + CurrToStr(Sum1.Total+Sum2.Total+Sum3.Total) + ' '
          + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
          + '  and summary_date = ''' + Copy(grdMain.Cells[10, grdMain.Row],1,6) + ''' '
          + '  and bizcode = ''' + grdMain.Cells[8, grdMain.Row] + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := ssql;
      ExecSQL;
    end;

    with grdDetail do begin
      for i := 1 to RowCount-2 do begin
        ssql := 'update stock set return_ea = return_ea + ' + FloatToStr(Floats[7, i]) + ' '
              + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
              + '  and bizcode = ''' + Cells[17, i] + ''' '
              + '  and goodscode = ''' + Cells[10, i] + ''' '
              + '  and buydiv_flag = ''' + Cells[12, i] + ''' '
              + '  and buy_rate = ' + Cells[13, i] + ' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := ssql;
          ExecSQL;
        end;

        ssql := 'update stock_summary set sum2_ea = sum2_ea + ' + FloatToStr(Floats[7, i]) + ' '
              + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
              + '  and goodscode = ''' + Cells[10, i] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := ssql;
          ExecSQL;
        end;
      end
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('확정취소가 정상적으로 처리되었습니다',ddcaution,mb_ok);
    btnFind.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('확정취소를 실패하였습니다',ddcaution,mb_ok);
  end;
end;

procedure TBM355.btnExcelClick(Sender: TObject);
var
  i, n : integer;
begin
  GridClear(grdExcel);
  grdExcel.BeginUpdate;
  for i := 1 to grdMain.RowCount-2 do begin
    if i > 1 then grdExcel.AddRow;
    grdMain.Row := i;
    grdExcel.Cells[0, grdExcel.RowCount-1] := grdMain.Cells[0, i];
    grdExcel.Cells[1, grdExcel.RowCount-1] := grdMain.Cells[1, i];
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdMain.Cells[2, i];
    grdExcel.Cells[3, grdExcel.RowCount-1] := grdMain.Cells[3, i];
    grdExcel.Cells[4, grdExcel.RowCount-1] := grdMain.Cells[4, i];
    grdExcel.Cells[5, grdExcel.RowCount-1] := grdMain.Cells[5, i];
    grdExcel.Cells[6, grdExcel.RowCount-1] := grdMain.Cells[6, i];
    grdExcel.Cells[12,grdExcel.RowCount-1] := '0';

    grdExcel.AddRow;
    grdExcel.Cells[1, grdExcel.RowCount-1] := 'NO';
    grdExcel.Cells[2, grdExcel.RowCount-1] := '상품명';
    grdExcel.Cells[3, grdExcel.RowCount-1] := '출판사명';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '구분';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '정가';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '(%)';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '단가';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '수량';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '반품금액';
    for n := 1 to grdDetail.RowCount-2 do begin
      grdExcel.AddRow;
      grdDetail.Row := n;
      grdExcel.Cells[1, grdExcel.RowCount-1] := grdDetail.Cells[0, n];
      grdExcel.Cells[2, grdExcel.RowCount-1] := grdDetail.Cells[1, n];
      grdExcel.Cells[3, grdExcel.RowCount-1] := grdDetail.Cells[2, n];
      grdExcel.Cells[4, grdExcel.RowCount-1] := grdDetail.Cells[3, n];
      grdExcel.Cells[5, grdExcel.RowCount-1] := grdDetail.Cells[4, n];
      grdExcel.Cells[6, grdExcel.RowCount-1] := grdDetail.Cells[5, n];
      grdExcel.Cells[7, grdExcel.RowCount-1] := grdDetail.Cells[6, n];
      grdExcel.Cells[8, grdExcel.RowCount-1] := grdDetail.Cells[7, n];
      grdExcel.Cells[9, grdExcel.RowCount-1] := grdDetail.Cells[8, n];
      grdExcel.Cells[12,grdExcel.RowCount-1] := '1';
    end;
  end;
  grdExcel.EndUpdate;
  grdExcel.HideColumn(12);
  ExcelExport1(grdExcel, AdvGridExcelIO1);
  grdExcel.UnHideColumn(12);
  grdMain.Row := 1;
  grdMain.SetFocus;
end;

procedure TBM355.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select z.bizcode, r.return_no, r.reg_date, r.decision_date, r.bizcode, z.name as bizname, '
             + '  (r.commit_ea+r.sellout_ea+r.cashbuy_ea) as return_ea, '
             + '  (r.commit_tmoney+r.sellout_tmoney+r.cashbuy_tmoney) as return_money '
             + 'from return r, biz z '
             + 'where r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    if Length(Trim(edtFindReturnNo.Text)) <> 0 then begin
      SQLText := SQLText
             + '  and r.return_no = ''' + edtFindReturnNo.Text + ''' ';
    end else begin
      if cmbbxKind.ItemIndex = 0 then begin
        SQLText := SQLText
             + '  and r.decision_date = ''' + xFromDate + ''' ';
      end else begin
        SQLText := SQLText
             + '  and r.reg_date = ''' + xFromDate + ''' ';
      end;
    end;
    SQLText := SQLText
             + '  and r.decision_flag = ''1'' ';
    SQLText := SQLText
             + '  and r.bizcode = z.bizcode '
             + 'order by r.return_no, r.decision_date ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('반품자료가 없습니다.', '확인', MB_OK);
        edtFindReturnNo.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := Copy(FieldByName('reg_date').AsString, 1, 4) + '-'
                       + Copy(FieldByName('reg_date').AsString, 5, 2) + '-'
                       + Copy(FieldByName('reg_date').AsString, 7, 2);
          Cells[2, i] := Copy(FieldByName('return_no').AsString,1,8) + '-'
                       + Copy(FieldByName('return_no').AsString,9,4);
          Cells[3, i] := Copy(FieldByName('decision_date').AsString, 1, 4) + '-'
                       + Copy(FieldByName('decision_date').AsString, 5, 2) + '-'
                       + Copy(FieldByName('decision_date').AsString, 7, 2);
          Cells[4, i] := FieldByName('bizname').AsString;
          Floats[5,i] := FieldByName('return_ea').AsCurrency;
          Floats[6,i] := FieldByName('return_money').AsCurrency;

          Cells[7, i] := FieldByName('reg_date').AsString;
          Cells[8, i] := FieldByName('bizcode').AsString;
          Cells[9, i] := FieldByName('return_no').AsString;
          Cells[10,i] := FieldByName('decision_date').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[5,RowCount-1] := ColumnSum(5, 1, RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6, 1, RowCount-2);
        FloatingFooter.Invalidate;
        Application.ProcessMessages;
      end;
    end;
    Screen.Cursor := crDefault;
    grdMain.Row := 1;
    grdMain.OnRowChanging(Sender, 0, 1, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM355.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  sum_ea := 0;   sum_money := 0;
  tot_ea := 0;   tot_money := 0;

  with grdDetail do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 10, iRow);
    SetLength(SummaryArray, 4, iSumRow);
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

      sum_ea := sum_ea + Floats[7, i];
      tot_ea := tot_ea + Floats[7, i];
      sum_money := sum_money + Floats[8, i];
      tot_money := tot_money + Floats[8, i];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := sum_ea;
        SummaryArray[1, aSummary] := sum_money;
        SummaryArray[2, aSummary] := tot_ea;
        SummaryArray[3, aSummary] := tot_money;
        sum_ea := 0;
        sum_money := 0;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sum_ea;
      SummaryArray[1, aSummary] := sum_money;
      SummaryArray[2, aSummary] := tot_ea;
      SummaryArray[3, aSummary] := tot_money;
    end;

    StringDS355.RangeEnd := reCount;
    StringDS355.RangeEndCount := iRow;
    Report355.ShowReport;
    //--Report355.PrepareReport();
    //--Report355.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM355.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  sum_ea := 0;   sum_money := 0;
  tot_ea := 0;   tot_money := 0;

  with grdDetail do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 10, iRow);
    SetLength(SummaryArray, 4, iSumRow);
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

      sum_ea := sum_ea + Floats[7, i];
      tot_ea := tot_ea + Floats[7, i];
      sum_money := sum_money + Floats[8, i];
      tot_money := tot_money + Floats[8, i];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := sum_ea;
        SummaryArray[1, aSummary] := sum_money;
        SummaryArray[2, aSummary] := tot_ea;
        SummaryArray[3, aSummary] := tot_money;
        sum_ea := 0;
        sum_money := 0;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sum_ea;
      SummaryArray[1, aSummary] := sum_money;
      SummaryArray[2, aSummary] := tot_ea;
      SummaryArray[3, aSummary] := tot_money;
    end;

    StringDS355.RangeEnd := reCount;
    StringDS355.RangeEndCount := iRow;
    //--Report355.ShowReport;
    Report355.PrepareReport();
    Report355.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM355.btnReportClick(Sender: TObject);
var
  i, n, aIndex, iRow, iPage, iRem, nRow : integer;
  sRow, eRow : integer;

  tmpBranchCode, S_Minus : string;
  hN : Extended;
begin
  if Length(grdDetail.Cells[0,1]) = 0 then Exit;

  Tot_1 := 0;
  Tot_2 := 0;
  with grdDetail do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iPage := iRow div 15;
    iRem := iRow mod 15;
    if iRem > 0 then iPage := iPage + 1;
    TotalPage := IntToStr(iPage);
    nRow := 0;
    sRow := 0;
    eRow := 0;
    for n := 1 to iPage do begin
      CurrentPage := IntToStr(n);
      sRow := n*15-14;
      eRow := n*15;
      SetLength(StringArray, 8, 15);
      aIndex := 0;
      Sub_1 := 0;
      Sub_2 := 0;
      for i := sRow to eRow do begin
        if i > RowCount-2 then begin
          StringArray[0, aIndex] := '';
          StringArray[1, aIndex] := '';
          StringArray[2, aIndex] := '';
          StringArray[3, aIndex] := '';
          StringArray[4, aIndex] := '';
          StringArray[5, aIndex] := '';
          StringArray[6, aIndex] := '';
          StringArray[7, aIndex] := '';
        end else begin
          StringArray[0, aIndex] := Cells[0, i];
          StringArray[1, aIndex] := Cells[1, i];
          StringArray[2, aIndex] := Cells[18,i];
          StringArray[3, aIndex] := Cells[4, i];
          StringArray[4, aIndex] := Cells[5, i];
          StringArray[5, aIndex] := Cells[6, i];
          StringArray[6, aIndex] := Cells[7, i];
          StringArray[7, aIndex] := Cells[8, i];

          Sub_1 := Sub_1 + Floats[7, i];
          Sub_2 := Sub_2 + Floats[8, i];
          Tot_1 := Tot_1 + Floats[7, i];
          Tot_2 := Tot_2 + Floats[8, i];
        end;
        Inc(aIndex);
      end;
      StringDS.RangeEnd := reCount;
      StringDS.RangeEndCount := 15; //sl.Count;
      //--frxReport1.ShowReport;
      frxReport1.PrepareReport();
      frxReport1.Print;
      StringArray := Nil;
    end;
  end;
end;

procedure TBM355.edtFindReturnNoKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM355.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM355.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(7, 10);
  grdDetail.HideColumns(9, 31);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM355.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM355.FormShow(Sender: TObject);
begin
  cmbbxKind.ItemIndex := 0;
  dtpFromDate.Date := Now();
  edtFindReturnNo.SetFocus;
end;

procedure TBM355.frxReport1GetValue(const VarName: string; var Value: Variant);
var
  tmpBranchCode, S_Minus : string;
  hN : Extended;
begin
  with grdDetail do begin
    hN := Floats[8, RowCount-1];
    if hN > 0 then
      S_Minus :=''
    else begin
      S_Minus :='-';
    end;
    hN := ABS(hN);
    if CompareText(VarName, 'totalsum') = 0 then
      Value := '  합 계 : ' + S_Minus+NumberToHangle(hN)+' 원' + ' ' + '(\' + Cells[8, RowCount-1]+' 원)' + '     '
             + ' 부수 : ' + Cells[7, RowCount-1]+' 부';
    if CompareText(VarName, 'page1') = 0 then Value := 'Page ' + CurrentPage + ' of ' + TotalPage;

    try
      SQLText := 'select * from bizde '
            + 'where BranchCode = ''' + MainForm.UserBranchCode + ''' '
            + '  and BizCode = ''' + grdMain.Cells[8, grdMain.Row] + ''' ';
      with dm1.OraQuery1 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          tmpBranchCode := fieldbyname('order_branch').asstring;
        end else begin
          tmpBranchCode := MainForm.UserBranchCode;
        end;
      end;
      SQLText := 'select * from Branch where BranchCode = ''' + tmpBranchCode + '''';
      with dm1.OraQuery1 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if CompareText(VarName, 'branchname') = 0 then Value := FieldByName('Name').AsString;
        if CompareText(VarName, 'branchceo') = 0 then Value := FieldByName('Ceo').AsString;
        if CompareText(VarName, 'branchbizno') = 0 then
          Value := Copy(FieldByName('Biz_No').AsString,1,3) + '-'
                 + Copy(FieldByName('Biz_No').AsString,4,2) + '-'
                 + Copy(FieldByName('Biz_No').AsString,6,5);
        if CompareText(VarName, 'branchaddr') = 0 then Value := FieldByName('Addr').AsString;
        if CompareText(VarName, 'branchtel') = 0 then Value := FieldByName('Tel').AsString;
        if CompareText(VarName, 'branchfax') = 0 then Value := FieldByName('Fax').AsString;
      end;

      with grdMain, dm1.OraQuery1 do begin
        if CompareText(VarName, 'regdate') = 0 then Value := '등록일자 : ' + HFormatDate(StrToDateTime(grdMain.Cells[1, grdMain.Row]));
        if CompareText(VarName, 'bizname') = 0 then Value := grdMain.Cells[4, grdMain.Row];
        if CompareText(VarName, 'returnno') = 0 then Value := '전표번호 : ' + grdMain.Cells[2, grdMain.Row];

        SQLText := 'select bd.tel1, bd.fax, nvl(t.name,'''') as transname '
              + ' from bizde bd, trans t '
              + ' where bd.transback = t.transcode(+) '
              + '   and bd.branchCode =''' + MainForm.UserBranchCode + ''' '
              + '   and bd.bizCode = ''' + grdMain.Cells[8, grdMain.Row] + ''' ';
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if CompareText(VarName, 'biztel') = 0 then Value := '전화번호 : ' + FieldByName('tel1').AsString
                                                          + '      '
                                                          + '팩스번호 : ' + FieldByName('fax').AsString;
        if CompareText(VarName, 'transname') = 0 then Value := FieldByName('transname').AsString;
      end;
    finally
      if CompareText(VarName, 'printdate') = 0 then Value := '출력일자 : ' + HFormatDate(now);
      SQLText := 'select * from employeemanage where emp_no = ''' + MainForm.UserCode + '''';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if CompareText(VarName, 'printemp') = 0 then Value := '출력담당 : ' + Trim(FieldByName('Name').AsString);
      end;
    end;
  end;

  if CompareText(VarName, 'no011') = 0 then Value := StringArray[0][0];
  if CompareText(VarName, 'no021') = 0 then Value := StringArray[0][1];
  if CompareText(VarName, 'no031') = 0 then Value := StringArray[0][2];
  if CompareText(VarName, 'no041') = 0 then Value := StringArray[0][3];
  if CompareText(VarName, 'no051') = 0 then Value := StringArray[0][4];
  if CompareText(VarName, 'no061') = 0 then Value := StringArray[0][5];
  if CompareText(VarName, 'no071') = 0 then Value := StringArray[0][6];
  if CompareText(VarName, 'no081') = 0 then Value := StringArray[0][7];
  if CompareText(VarName, 'no091') = 0 then Value := StringArray[0][8];
  if CompareText(VarName, 'no101') = 0 then Value := StringArray[0][9];
  if CompareText(VarName, 'no111') = 0 then Value := StringArray[0][10];
  if CompareText(VarName, 'no121') = 0 then Value := StringArray[0][11];
  if CompareText(VarName, 'no131') = 0 then Value := StringArray[0][12];
  if CompareText(VarName, 'no141') = 0 then Value := StringArray[0][13];
  if CompareText(VarName, 'no151') = 0 then Value := StringArray[0][14];

  if CompareText(VarName, 'name011') = 0 then Value := StringArray[1][0];
  if CompareText(VarName, 'name021') = 0 then Value := StringArray[1][1];
  if CompareText(VarName, 'name031') = 0 then Value := StringArray[1][2];
  if CompareText(VarName, 'name041') = 0 then Value := StringArray[1][3];
  if CompareText(VarName, 'name051') = 0 then Value := StringArray[1][4];
  if CompareText(VarName, 'name061') = 0 then Value := StringArray[1][5];
  if CompareText(VarName, 'name071') = 0 then Value := StringArray[1][6];
  if CompareText(VarName, 'name081') = 0 then Value := StringArray[1][7];
  if CompareText(VarName, 'name091') = 0 then Value := StringArray[1][8];
  if CompareText(VarName, 'name101') = 0 then Value := StringArray[1][9];
  if CompareText(VarName, 'name111') = 0 then Value := StringArray[1][10];
  if CompareText(VarName, 'name121') = 0 then Value := StringArray[1][11];
  if CompareText(VarName, 'name131') = 0 then Value := StringArray[1][12];
  if CompareText(VarName, 'name141') = 0 then Value := StringArray[1][13];
  if CompareText(VarName, 'name151') = 0 then Value := StringArray[1][14];

  if CompareText(VarName, 'pub011') = 0 then Value := StringArray[2][0];
  if CompareText(VarName, 'pub021') = 0 then Value := StringArray[2][1];
  if CompareText(VarName, 'pub031') = 0 then Value := StringArray[2][2];
  if CompareText(VarName, 'pub041') = 0 then Value := StringArray[2][3];
  if CompareText(VarName, 'pub051') = 0 then Value := StringArray[2][4];
  if CompareText(VarName, 'pub061') = 0 then Value := StringArray[2][5];
  if CompareText(VarName, 'pub071') = 0 then Value := StringArray[2][6];
  if CompareText(VarName, 'pub081') = 0 then Value := StringArray[2][7];
  if CompareText(VarName, 'pub091') = 0 then Value := StringArray[2][8];
  if CompareText(VarName, 'pub101') = 0 then Value := StringArray[2][9];
  if CompareText(VarName, 'pub111') = 0 then Value := StringArray[2][10];
  if CompareText(VarName, 'pub121') = 0 then Value := StringArray[2][11];
  if CompareText(VarName, 'pub131') = 0 then Value := StringArray[2][12];
  if CompareText(VarName, 'pub141') = 0 then Value := StringArray[2][13];
  if CompareText(VarName, 'pub151') = 0 then Value := StringArray[2][14];

  if CompareText(VarName, 'price011') = 0 then Value := StringArray[3][0];
  if CompareText(VarName, 'price021') = 0 then Value := StringArray[3][1];
  if CompareText(VarName, 'price031') = 0 then Value := StringArray[3][2];
  if CompareText(VarName, 'price041') = 0 then Value := StringArray[3][3];
  if CompareText(VarName, 'price051') = 0 then Value := StringArray[3][4];
  if CompareText(VarName, 'price061') = 0 then Value := StringArray[3][5];
  if CompareText(VarName, 'price071') = 0 then Value := StringArray[3][6];
  if CompareText(VarName, 'price081') = 0 then Value := StringArray[3][7];
  if CompareText(VarName, 'price091') = 0 then Value := StringArray[3][8];
  if CompareText(VarName, 'price101') = 0 then Value := StringArray[3][9];
  if CompareText(VarName, 'price111') = 0 then Value := StringArray[3][10];
  if CompareText(VarName, 'price121') = 0 then Value := StringArray[3][11];
  if CompareText(VarName, 'price131') = 0 then Value := StringArray[3][12];
  if CompareText(VarName, 'price141') = 0 then Value := StringArray[3][13];
  if CompareText(VarName, 'price151') = 0 then Value := StringArray[3][14];

  if CompareText(VarName, 'rate011') = 0 then Value := StringArray[4][0];
  if CompareText(VarName, 'rate021') = 0 then Value := StringArray[4][1];
  if CompareText(VarName, 'rate031') = 0 then Value := StringArray[4][2];
  if CompareText(VarName, 'rate041') = 0 then Value := StringArray[4][3];
  if CompareText(VarName, 'rate051') = 0 then Value := StringArray[4][4];
  if CompareText(VarName, 'rate061') = 0 then Value := StringArray[4][5];
  if CompareText(VarName, 'rate071') = 0 then Value := StringArray[4][6];
  if CompareText(VarName, 'rate081') = 0 then Value := StringArray[4][7];
  if CompareText(VarName, 'rate091') = 0 then Value := StringArray[4][8];
  if CompareText(VarName, 'rate101') = 0 then Value := StringArray[4][9];
  if CompareText(VarName, 'rate111') = 0 then Value := StringArray[4][10];
  if CompareText(VarName, 'rate121') = 0 then Value := StringArray[4][11];
  if CompareText(VarName, 'rate131') = 0 then Value := StringArray[4][12];
  if CompareText(VarName, 'rate141') = 0 then Value := StringArray[4][13];
  if CompareText(VarName, 'rate151') = 0 then Value := StringArray[4][14];

  if CompareText(VarName, 'cost011') = 0 then Value := StringArray[5][0];
  if CompareText(VarName, 'cost021') = 0 then Value := StringArray[5][1];
  if CompareText(VarName, 'cost031') = 0 then Value := StringArray[5][2];
  if CompareText(VarName, 'cost041') = 0 then Value := StringArray[5][3];
  if CompareText(VarName, 'cost051') = 0 then Value := StringArray[5][4];
  if CompareText(VarName, 'cost061') = 0 then Value := StringArray[5][5];
  if CompareText(VarName, 'cost071') = 0 then Value := StringArray[5][6];
  if CompareText(VarName, 'cost081') = 0 then Value := StringArray[5][7];
  if CompareText(VarName, 'cost091') = 0 then Value := StringArray[5][8];
  if CompareText(VarName, 'cost101') = 0 then Value := StringArray[5][9];
  if CompareText(VarName, 'cost111') = 0 then Value := StringArray[5][10];
  if CompareText(VarName, 'cost121') = 0 then Value := StringArray[5][11];
  if CompareText(VarName, 'cost131') = 0 then Value := StringArray[5][12];
  if CompareText(VarName, 'cost141') = 0 then Value := StringArray[5][13];
  if CompareText(VarName, 'cost151') = 0 then Value := StringArray[5][14];

  if CompareText(VarName, 'quty011') = 0 then Value := StringArray[6][0];
  if CompareText(VarName, 'quty021') = 0 then Value := StringArray[6][1];
  if CompareText(VarName, 'quty031') = 0 then Value := StringArray[6][2];
  if CompareText(VarName, 'quty041') = 0 then Value := StringArray[6][3];
  if CompareText(VarName, 'quty051') = 0 then Value := StringArray[6][4];
  if CompareText(VarName, 'quty061') = 0 then Value := StringArray[6][5];
  if CompareText(VarName, 'quty071') = 0 then Value := StringArray[6][6];
  if CompareText(VarName, 'quty081') = 0 then Value := StringArray[6][7];
  if CompareText(VarName, 'quty091') = 0 then Value := StringArray[6][8];
  if CompareText(VarName, 'quty101') = 0 then Value := StringArray[6][9];
  if CompareText(VarName, 'quty111') = 0 then Value := StringArray[6][10];
  if CompareText(VarName, 'quty121') = 0 then Value := StringArray[6][11];
  if CompareText(VarName, 'quty131') = 0 then Value := StringArray[6][12];
  if CompareText(VarName, 'quty141') = 0 then Value := StringArray[6][13];
  if CompareText(VarName, 'quty151') = 0 then Value := StringArray[6][14];

  if CompareText(VarName, 'money011') = 0 then Value := StringArray[7][0];
  if CompareText(VarName, 'money021') = 0 then Value := StringArray[7][1];
  if CompareText(VarName, 'money031') = 0 then Value := StringArray[7][2];
  if CompareText(VarName, 'money041') = 0 then Value := StringArray[7][3];
  if CompareText(VarName, 'money051') = 0 then Value := StringArray[7][4];
  if CompareText(VarName, 'money061') = 0 then Value := StringArray[7][5];
  if CompareText(VarName, 'money071') = 0 then Value := StringArray[7][6];
  if CompareText(VarName, 'money081') = 0 then Value := StringArray[7][7];
  if CompareText(VarName, 'money091') = 0 then Value := StringArray[7][8];
  if CompareText(VarName, 'money101') = 0 then Value := StringArray[7][9];
  if CompareText(VarName, 'money111') = 0 then Value := StringArray[7][10];
  if CompareText(VarName, 'money121') = 0 then Value := StringArray[7][11];
  if CompareText(VarName, 'money131') = 0 then Value := StringArray[7][12];
  if CompareText(VarName, 'money141') = 0 then Value := StringArray[7][13];
  if CompareText(VarName, 'money151') = 0 then Value := StringArray[7][14];

  if CompareText(VarName, 'qutysum1') = 0 then Value := Add_Comma(FloatToStr(Sub_1));
  if CompareText(VarName, 'moneysum1') = 0 then Value := Add_Comma(FloatToStr(Sub_2));
  if CompareText(VarName, 'qutytot1') = 0 then Value := Add_Comma(FloatToStr(Tot_1));
  if CompareText(VarName, 'moneytot1') = 0 then Value := Add_Comma(FloatToStr(Tot_2));
end;

procedure TBM355.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 3, 5]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..9]) then HAlign := taRightJustify;
end;

procedure TBM355.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[12, ARow] = '0' then begin
    if (ARow > 0) and (ACol in [0..3]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [5, 6]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '1' then begin
    if (ARow > 0) and (ACol in [1, 4, 6]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [5, 7..9]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;
end;

procedure TBM355.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0..3]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 6]) then HAlign := taRightJustify;
end;

procedure TBM355.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM355.Report355GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then  Value := '반품일자 : ' + grdMain.Cells[1, grdMain.Row] + '  '
                                                    + '전표번호 : ' + grdMain.Cells[2, grdMain.Row] + '  '
                                                    + '확정일자 : ' + grdMain.Cells[3, grdMain.Row];
  if CompareText(VarName, 'kind2') = 0 then  Value := '매입처명 : ' + grdMain.Cells[4, grdMain.Row];
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS355.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[1][StringDS355.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[2][StringDS355.RecNo];
  if CompareText(VarName, 'div') = 0 then Value := StringArray[3][StringDS355.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS355.RecNo];
  if CompareText(VarName, 'rate') = 0 then Value := StringArray[5][StringDS355.RecNo];
  if CompareText(VarName, 'cost') = 0 then Value := StringArray[6][StringDS355.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[7][StringDS355.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[8][StringDS355.RecNo];

  if CompareText(VarName, 'sumea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'summoney') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'totea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'totmoney') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
    Inc(aPage);
  end;
end;

procedure TBM355.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  GridClear(grdDetail);
  SQLText := 'select rd.goods_index, g.name as goodsname, g.barcode, p.name as pubname, '
           + '  rd.buydiv_flag, rd.price, rd.buy_rate, rd.return_cost, rd.return_ea, '
           + '  rd.return_price, rd.goodscode, rd.bizcode  '
           + 'from return r, returnde rd, goods g, pub p '
           + 'where r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and r.return_no = ''' + grdMain.Cells[9, iRow] + ''' '
           + '  and r.branchcode = rd.branchcode '
           + '  and r.return_no = rd.return_no '
           + '  and rd.goodscode = g.goodscode '
           + '  and g.pubcode = p.pubcode '
           + 'order by goods_index ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      case FieldByName('buydiv_flag').Asinteger of
        1 : Cells[3, i] := '위탁';
        2 : Cells[3, i] := '매절';
        3 : Cells[3, i] := '현매';
      end;
      Floats[4, i] := FieldByName('price').AsCurrency;
      Floats[5, i] := FieldByName('buy_rate').AsCurrency;
      Floats[6, i] := FieldByName('return_cost').AsCurrency;
      Floats[7, i] := FieldByName('return_ea').AsCurrency;
      Floats[8, i] := FieldByName('return_price').AsCurrency;

      Cells[10, i] := FieldByName('goodscode').AsString;
      Cells[12, i] := FieldByName('buydiv_flag').AsString;
      Cells[13, i] := FieldByName('buy_rate').AsString;
      Floats[15,i] := FieldByName('price').AsCurrency;
      Floats[16,i] := FieldByName('return_cost').AsCurrency;
      Cells[17, i] := FieldByName('bizcode').AsString;
      Cells[18, i] := FieldByName('barcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[0,  RowCount-1] := '';
    Cells[1,  RowCount-1] := '합  계';
    Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Application.ProcessMessages;
    Row := 1;
  end;
end;

end.
