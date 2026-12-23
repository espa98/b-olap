unit uBM754;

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
  TBM754 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    grdMain: TAdvStringGrid;
    btnFind: TLMDButton;
    StatusBar1: TStatusBar;
    Label11: TLabel;
    Label52: TLabel;
    dtpFromDate: TDateTimePicker;
    Label17: TLabel;
    dtpToDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
    Label7: TLabel;
    lblMessage: TLabel;
    cmbbxKind1: TComboBox;
    cmbbxKind2: TComboBox;
    Label2: TLabel;
    Label3: TLabel;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    rbSort1: TRadioButton;
    rbSort2: TRadioButton;
    Report754: TfrxReport;
    StringDS754: TfrxUserDataSet;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnFindClick(Sender: TObject);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure rbSort1Click(Sender: TObject);
    procedure rbSort2Click(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure Report754GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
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
    procedure GridPrint(xKind : integer);
  public
    { Public declarations }
  end;

var
  BM754: TBM754;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM705, uBM707;

procedure TBM754.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [3..9] then Format.Format := '#,##0';
end;

procedure TBM754.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..2, 10] then ExportCellAsString := True;
  if GridCol in [3..9] then ExportCellAsString := False;
end;

procedure TBM754.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM754.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '지불구분별 지불현황');
  grdMain.SetFocus;
end;

procedure TBM754.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);
  Screen.Cursor := crSQLWait;

  GridClear(grdMain);

  SQLText := 'select z.name as bizname, to_date(p.pay_date, ''yyyy-mm-dd'') as pay_date, '
           + '  sum(p.co_ca_decisionmoney) as co_ca_decisionmoney, sum(p.co_dr_decisionmoney) as co_dr_decisionmoney, '
           + '  sum(p.co_on_decisionmoney) as co_on_decisionmoney, sum(p.ca_ca_decisionmoney) as ca_ca_decisionmoney, '
           + '  sum(p.ca_dr_decisionmoney) as ca_dr_decisionmoney, sum(p.ca_on_decisionmoney) as ca_on_decisionmoney, '
           + '  max(p.memo) as memo, max(p.draft_finish_date) as draft_finish_date, max(p.draft_no) as draft_no, '
           + '  max(z.biz_no) as biz_no '
           + 'from pay p, biz z '
           + 'where p.bizcode = z.bizcode '
           + '  and p.pay_date between ''' + xFromDate + ''' and ''' + xToDate + '''';
  if cmbbxBranch.ItemIndex = 0 then begin
    SQLText := SQLText
           + '  and p.branchcode in (''201'',''202'',''203'',''204'',''205'',''206'',''207'',''208'',''209'',''210'') ';
  end else if cmbbxBranch.ItemIndex = 1 then begin
    SQLText := SQLText
           + '  and p.branchcode in (''201'',''202'',''204'',''206'',''208'') ';
  end else if cmbbxBranch.ItemIndex = 2 then begin
    SQLText := SQLText
           + '  and p.branchcode in (''203'',''205'',''207'',''209'',''210'') ';
  end else if cmbbxBranch.ItemIndex > 2 then begin
    SQLText := SQLText
           + '  and p.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  end;

  case cmbbxKind1.ItemIndex of
    0 : begin
          case cmbbxKind2.ItemIndex of
            1 : SQLText := SQLText + ' and (p.co_ca_decisionmoney + p.ca_ca_decisionmoney) > 0 ';
            2 : SQLText := SQLText + ' and (p.co_dr_decisionmoney + p.ca_dr_decisionmoney) > 0 ';
            3 : SQLText := SQLText + ' and (p.co_on_decisionmoney + p.ca_on_decisionmoney) > 0 ';
            4 : SQLText := SQLText + ' and (p.co_ca_decisionmoney + p.co_on_decisionmoney + p.ca_ca_decisionmoney + p.ca_on_decisionmoney) > 0 ';
          end;
        end;
    1 : begin
          case cmbbxKind2.ItemIndex of
            0 : SQLText := SQLText + ' and (p.co_ca_decisionmoney + p.co_dr_decisionmoney + p.co_on_decisionmoney) > 0 ';
            1 : SQLText := SQLText + ' and p.co_ca_decisionmoney > 0 ';
            2 : SQLText := SQLText + ' and p.co_dr_decisionmoney > 0 ';
            3 : SQLText := SQLText + ' and p.co_on_decisionmoney > 0 ';
            4 : SQLText := SQLText + ' and (p.co_ca_decisionmoney + p.co_on_decisionmoney) > 0 ';
          end;
        end;
    2 : begin
          case cmbbxKind2.ItemIndex of
            0 : SQLText := SQLText + ' and (p.ca_ca_decisionmoney + p.ca_dr_decisionmoney + p.ca_on_decisionmoney) > 0 ';
            1 : SQLText := SQLText + ' and p.ca_ca_decisionmoney > 0 ';
            2 : SQLText := SQLText + ' and p.ca_dr_decisionmoney > 0 ';
            3 : SQLText := SQLText + ' and p.ca_on_decisionmoney > 0 ';
            4 : SQLText := SQLText + ' and (p.ca_ca_decisionmoney + p.ca_on_decisionmoney) > 0 ';
          end;
        end;
  end;
  if rbSort1.Checked then begin
    SQLText := SQLText
           + 'group by z.name, p.pay_date '
           + 'order by pay_date, bizname ';
  end else if rbSort2.Checked then begin
    SQLText := SQLText
           + 'group by z.name, p.pay_date '
           + 'order by bizname, pay_date ';
  end;
  with dm1.OraQuery4, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 4;
      Application.MessageBox('조회된 내용이 없습니다.', '확인', MB_OK);
    end else begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 2 to RecordCount+1 do begin
        Cells[0, i] := inttostr(i-1);
        Dates[1, i] := FieldByName('pay_date').AsDateTime;
        Cells[2, i] := FieldByName('bizname').AsString;
        Floats[3,i] := FieldByName('co_ca_decisionmoney').AsFloat;
        Floats[4,i] := FieldByName('co_dr_decisionmoney').AsFloat;
        Floats[5,i] := FieldByName('co_on_decisionmoney').AsFloat;
        Floats[6,i] := FieldByName('ca_ca_decisionmoney').AsFloat;
        Floats[7,i] := FieldByName('ca_dr_decisionmoney').AsFloat;
        Floats[8,i] := FieldByName('ca_on_decisionmoney').AsFloat;
        Floats[9,i] := Floats[3, i] + Floats[4, i] + Floats[5, i]
                     + Floats[6, i] + Floats[7, i] + Floats[8, i];
        Cells[10,i] := FieldByName('memo').AsString;StringReplace(FieldByName('memo').AsString,#10#10,' ',[rfReplaceAll]);
        if Length(FieldByName('draft_no').AsString) <> 0 then begin
          Cells[10, i] := FieldByName('draft_no').AsString + ', ' + Cells[10, i];
        end;
        if Length(FieldByName('draft_finish_date').AsString) <> 0 then begin
          Cells[10, i] := FieldByName('draft_finish_date').AsString + ', ' + Cells[10, i];
        end;
        Cells[11, i] := '';
        if Length(FieldByName('biz_no').AsString) = 10 then begin
          Cells[11, i] := Copy(FieldByName('biz_no').AsString,1,3) + '-'
                        + Copy(FieldByName('biz_no').AsString,4,2) + '-'
                        + Copy(FieldByName('biz_no').AsString,6,10);
        end;
        Next;
      end;
      EndUpdate;
      Cells[1, RowCount-1] := '합  계';
      Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-2);
      Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
      Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
      Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-2);
      FloatingFooter.Invalidate;
    end;
    Row := 2;
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM754.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM754.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM754.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM754.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    for i := 0 to 2 do MergeCells(i,0,1,2);
    MergeCells(3,0,3,1);
    Cells[3,1] := '현금';
    Cells[4,1] := '어음';
    Cells[5,1] := '송금';
    MergeCells(6,0,3,1);
    Cells[6,1] := '현금';
    Cells[7,1] := '어음';
    Cells[8,1] := '송금';
    for i := 9 to 10 do MergeCells(i,0,1,2);
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  cmbbxKind1.ItemIndex := 0;
  cmbbxKind2.ItemIndex := 0;
  //--rbSort1.Checked := True;
  //--rbSort2.Checked := False;
end;

procedure TBM754.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM754.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := IncMonth(Now(),-1);
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM754.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 1) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..9]) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM754.GridPrint(xKind: integer);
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
    SetLength(StringArray, 11, iRow);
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
      StringArray[9, aIndex] := Cells[9, i+1];
      StringArray[10,aIndex] := Cells[10,i+1];

      if Cells[3, i+1] <> '' then smoney1 := smoney1 + Floats[3, i+1];
      if Cells[4, i+1] <> '' then smoney2 := smoney2 + Floats[4, i+1];
      if Cells[5, i+1] <> '' then smoney3 := smoney3 + Floats[5, i+1];
      if Cells[6, i+1] <> '' then smoney4 := smoney4 + Floats[6, i+1];
      if Cells[7, i+1] <> '' then smoney5 := smoney5 + Floats[7, i+1];
      if Cells[8, i+1] <> '' then smoney6 := smoney6 + Floats[8, i+1];
      if Cells[9, i+1] <> '' then smoney7 := smoney7 + Floats[9, i+1];

      if Cells[3, i+1] <> '' then tmoney1 := tmoney1 + Floats[3, i+1];
      if Cells[4, i+1] <> '' then tmoney2 := tmoney2 + Floats[4, i+1];
      if Cells[5, i+1] <> '' then tmoney3 := tmoney3 + Floats[5, i+1];
      if Cells[6, i+1] <> '' then tmoney4 := tmoney4 + Floats[6, i+1];
      if Cells[7, i+1] <> '' then tmoney5 := tmoney5 + Floats[7, i+1];
      if Cells[8, i+1] <> '' then tmoney6 := tmoney6 + Floats[8, i+1];
      if Cells[9, i+1] <> '' then tmoney7 := tmoney7 + Floats[9, i+1];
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

    StringDS754.RangeEnd := reCount;
    StringDS754.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report754.ShowReport;
    end else if xKind = 2 then begin
      Report754.PrepareReport();
      Report754.Print;
    end;
    StringArray := Nil;
    SummaryArray := Nil;
    TotalArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM754.rbSort1Click(Sender: TObject);
begin
  if rbSort1.Checked then btnFind.OnClick(Self);
end;

procedure TBM754.rbSort2Click(Sender: TObject);
begin
  if rbSort2.Checked then btnFind.OnClick(Self);
end;

procedure TBM754.Report754GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then  Value := '조  건 : ' + cmbbxBranch.Text + '    ' + cmbbxKind1.Text + '    ' + cmbbxKind2.Text;
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branchname') = 0 then  Value := MainForm.UserBranchName;
  if CompareText(VarName, 'printdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS754.RecNo];
  if CompareText(VarName, 'date') = 0 then Value := StringArray[1][StringDS754.RecNo];
  if CompareText(VarName, 'name') = 0 then Value := StringArray[2][StringDS754.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[3][StringDS754.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[4][StringDS754.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[5][StringDS754.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[6][StringDS754.RecNo];
  if CompareText(VarName, 'money5') = 0 then Value := StringArray[7][StringDS754.RecNo];
  if CompareText(VarName, 'money6') = 0 then Value := StringArray[8][StringDS754.RecNo];
  if CompareText(VarName, 'money7') = 0 then Value := StringArray[9][StringDS754.RecNo];
  if CompareText(VarName, 'remark') = 0 then Value := StringArray[10][StringDS754.RecNo];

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
