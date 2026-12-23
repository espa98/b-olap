unit uBM353;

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
  TBM353 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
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
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report353: TfrxReport;
    StringDS353: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    btnDetail: TLMDButton;
    cmbbxKind: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure btnDetailClick(Sender: TObject);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report353GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    sum_ea1, sum_money1, tot_ea1, tot_money1 : Currency;
    sum_ea2, sum_money2, tot_ea2, tot_money2 : Currency;
    sum_ea3, sum_money3, tot_ea3, tot_money3 : Currency;
    aPage : integer;
  public
    { Public declarations }
  end;

var
  BM353: TBM353;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM353_1;

procedure TBM353.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..7] then Format.Format := '#,##0';
end;

procedure TBM353.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1] then ExportCellAsString := True;
  if GridCol in [2..9] then ExportCellAsString := False;
end;

procedure TBM353.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM353.btnDetailClick(Sender: TObject);
begin
  grdMain.OnDblClickCell(Self, grdMain.Row, grdMain.Col);
end;

procedure TBM353.btnExcelClick(Sender: TObject);
begin
if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM353.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('반품일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select book_or_not, oncate1_code, oncate1_name, '
             + '  sum(return_ea1) as return_ea1, sum(return_money1) as return_money1, '
             + '  sum(return_ea2) as return_ea2, sum(return_money2) as return_money2, '
             + '  sum(return_ea3) as return_ea3, sum(return_money3) as return_money3 '
             + 'from ('
             + '  select nvl(g.book_or_not, substr(rd.goodscode,1,1)) as book_or_not, '
             + '    nvl(g.oncate1_code,''99'') as oncate1_code, nvl(g.oncate1_name,''미분류'') as oncate1_name, '
             + '    sum(decode(rd.buydiv_flag, ''1'', rd.return_ea, 0)) as return_ea1, '
             + '    sum(decode(rd.buydiv_flag, ''1'', rd.return_price, 0)) as return_money1, '
             + '    sum(decode(rd.buydiv_flag, ''2'', rd.return_ea, 0)) as return_ea2, '
             + '    sum(decode(rd.buydiv_flag, ''2'', rd.return_price, 0)) as return_money2, '
             + '    sum(decode(rd.buydiv_flag, ''3'', rd.return_ea, 0)) as return_ea3, '
             + '    sum(decode(rd.buydiv_flag, ''3'', rd.return_price, 0)) as return_money3 '
             + '  from return r, returnde rd, '
             + '   (select g.goodscode, g.book_or_not, g.oncate1_code, o1.oncate1_name '
             + '    from goods g, onlinecategory1 o1 '
             + '    where g.book_or_not = o1.oncate_kind '
             + '      and g.oncate1_code = o1.oncate1_code) g '
             + '  where r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '    and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '    and r.decision_flag = ''1'' '
             + '    and r.branchcode = rd.branchcode '
             + '    and r.return_no = rd.return_no '
             + '    and rd.goodscode = g.goodscode(+) '
             + '  group by g.book_or_not, rd.goodscode, g.oncate1_code, g.oncate1_name '
             + '  ) ';
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + 'where book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + 'group by book_or_not, oncate1_code, oncate1_name '
             + 'order by book_or_not, oncate1_code, oncate1_name ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('반품자료가 없습니다.', '확인', MB_OK);
        dtpFromDate.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+3;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := IntToStr(i);
          Cells[1, i+1] := FieldByName('oncate1_name').AsString;
          Floats[2,i+1] := FieldByName('return_ea1').AsCurrency;
          Floats[3,i+1] := FieldByName('return_money1').AsCurrency;
          Floats[4,i+1] := FieldByName('return_ea2').AsCurrency;
          Floats[5,i+1] := FieldByName('return_money2').AsCurrency;
          Floats[6,i+1] := FieldByName('return_ea3').AsCurrency;
          Floats[7,i+1] := FieldByName('return_money3').AsCurrency;

          Floats[8,i+1] := Floats[2, i+1] + Floats[4, i+1]+ Floats[6, i+1];
          Floats[9,i+1] := Floats[3, i+1] + Floats[5, i+1]+ Floats[7, i+1];

          Cells[10, i+1] := FieldByName('book_or_not').AsString;
          Cells[11, i+1] := FieldByName('oncate1_code').AsString;
          Cells[12,i+1] := FieldByName('oncate1_name').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[2,RowCount-1] := ColumnSum(2, 2, RowCount-2);
        Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-2);
        Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdMain.Row := 2;
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM353.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  sum_ea1 := 0;   sum_money1 := 0;
  tot_ea1 := 0;   tot_money1 := 0;
  sum_ea2 := 0;   sum_money2 := 0;
  tot_ea2 := 0;   tot_money2 := 0;
  sum_ea3 := 0;   sum_money3 := 0;
  tot_ea3 := 0;   tot_money3 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 35) + 1;
    SetLength(StringArray, 8, iRow);
    SetLength(SummaryArray, 12, iSumRow);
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

      sum_ea1 := sum_ea1 + Floats[2, i+1];
      tot_ea1 := tot_ea1 + Floats[2, i+1];
      sum_money1 := sum_money1 + Floats[3, i+1];
      tot_money1 := tot_money1 + Floats[3, i+1];
      sum_ea2 := sum_ea2 + Floats[4, i+1];
      tot_ea2 := tot_ea2 + Floats[4, i+1];
      sum_money2 := sum_money2 + Floats[5, i+1];
      tot_money2 := tot_money2 + Floats[5, i+1];
      sum_ea3 := sum_ea3 + Floats[6, i+1];
      tot_ea3 := tot_ea3 + Floats[6, i+1];
      sum_money3 := sum_money3 + Floats[7, i+1];
      tot_money3 := tot_money3 + Floats[7, i+1];
      if (i mod 35) = 0 then begin
        SummaryArray[0, aSummary] := sum_ea1;
        SummaryArray[1, aSummary] := sum_money1;
        SummaryArray[2, aSummary] := tot_ea1;
        SummaryArray[3, aSummary] := tot_money1;
        SummaryArray[4, aSummary] := sum_ea2;
        SummaryArray[5, aSummary] := sum_money2;
        SummaryArray[6, aSummary] := tot_ea2;
        SummaryArray[7, aSummary] := tot_money2;
        SummaryArray[8, aSummary] := sum_ea3;
        SummaryArray[9, aSummary] := sum_money3;
        SummaryArray[10,aSummary] := tot_ea3;
        SummaryArray[11,aSummary] := tot_money3;
        sum_ea1 := 0;
        sum_money1 := 0;
        sum_ea2 := 0;
        sum_money2 := 0;
        sum_ea3 := 0;
        sum_money3 := 0;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sum_ea1;
      SummaryArray[1, aSummary] := sum_money1;
      SummaryArray[2, aSummary] := tot_ea1;
      SummaryArray[3, aSummary] := tot_money1;
      SummaryArray[4, aSummary] := sum_ea2;
      SummaryArray[5, aSummary] := sum_money2;
      SummaryArray[6, aSummary] := tot_ea2;
      SummaryArray[7, aSummary] := tot_money2;
      SummaryArray[8, aSummary] := sum_ea3;
      SummaryArray[9, aSummary] := sum_money3;
      SummaryArray[10,aSummary] := tot_ea3;
      SummaryArray[11,aSummary] := tot_money3;
    end;

    StringDS353.RangeEnd := reCount;
    StringDS353.RangeEndCount := iRow;
    Report353.ShowReport;
    //--Report353.PrepareReport();
    //--Report353.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM353.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  sum_ea1 := 0;   sum_money1 := 0;
  tot_ea1 := 0;   tot_money1 := 0;
  sum_ea2 := 0;   sum_money2 := 0;
  tot_ea2 := 0;   tot_money2 := 0;
  sum_ea3 := 0;   sum_money3 := 0;
  tot_ea3 := 0;   tot_money3 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 35) + 1;
    SetLength(StringArray, 8, iRow);
    SetLength(SummaryArray, 12, iSumRow);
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

      sum_ea1 := sum_ea1 + Floats[2, i+1];
      tot_ea1 := tot_ea1 + Floats[2, i+1];
      sum_money1 := sum_money1 + Floats[3, i+1];
      tot_money1 := tot_money1 + Floats[3, i+1];
      sum_ea2 := sum_ea2 + Floats[4, i+1];
      tot_ea2 := tot_ea2 + Floats[4, i+1];
      sum_money2 := sum_money2 + Floats[5, i+1];
      tot_money2 := tot_money2 + Floats[5, i+1];
      sum_ea3 := sum_ea3 + Floats[6, i+1];
      tot_ea3 := tot_ea3 + Floats[6, i+1];
      sum_money3 := sum_money3 + Floats[7, i+1];
      tot_money3 := tot_money3 + Floats[7, i+1];
      if (i mod 35) = 0 then begin
        SummaryArray[0, aSummary] := sum_ea1;
        SummaryArray[1, aSummary] := sum_money1;
        SummaryArray[2, aSummary] := tot_ea1;
        SummaryArray[3, aSummary] := tot_money1;
        SummaryArray[4, aSummary] := sum_ea2;
        SummaryArray[5, aSummary] := sum_money2;
        SummaryArray[6, aSummary] := tot_ea2;
        SummaryArray[7, aSummary] := tot_money2;
        SummaryArray[8, aSummary] := sum_ea3;
        SummaryArray[9, aSummary] := sum_money3;
        SummaryArray[10,aSummary] := tot_ea3;
        SummaryArray[11,aSummary] := tot_money3;
        sum_ea1 := 0;
        sum_money1 := 0;
        sum_ea2 := 0;
        sum_money2 := 0;
        sum_ea3 := 0;
        sum_money3 := 0;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sum_ea1;
      SummaryArray[1, aSummary] := sum_money1;
      SummaryArray[2, aSummary] := tot_ea1;
      SummaryArray[3, aSummary] := tot_money1;
      SummaryArray[4, aSummary] := sum_ea2;
      SummaryArray[5, aSummary] := sum_money2;
      SummaryArray[6, aSummary] := tot_ea2;
      SummaryArray[7, aSummary] := tot_money2;
      SummaryArray[8, aSummary] := sum_ea3;
      SummaryArray[9, aSummary] := sum_money3;
      SummaryArray[10,aSummary] := tot_ea3;
      SummaryArray[11,aSummary] := tot_money3;
    end;

    StringDS353.RangeEnd := reCount;
    StringDS353.RangeEndCount := iRow;
    //--Report353.ShowReport;
    Report353.PrepareReport();
    Report353.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM353.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM353.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM353.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(10, 15);

  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if i in [0, 1] then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(2, 0, 2, 1);
    Cells[2, 1] := '수량';
    Cells[3, 1] := '금액';
    MergeCells(4, 0, 2, 1);
    Cells[4, 1] := '수량';
    Cells[5, 1] := '금액';
    MergeCells(6, 0, 2, 1);
    Cells[6, 1] := '수량';
    Cells[7, 1] := '금액';
    MergeCells(8, 0, 2, 1);
    Cells[8, 1] := '수량';
    Cells[9, 1] := '금액';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  cmbbxKind.ItemIndex := 0;
  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind.Items.AddObject(FieldByName('kindname').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind.ItemIndex := 0;
  end;
end;

procedure TBM353.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM353.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM353.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdMain.Row := ARow;
  BM353_1 := TBM353_1.Create(Self);
  try
    BM353_1.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM353_1.PublicBookOrNot := grdMain.Cells[10, ARow];
    BM353_1.PublicOncate1Code := Format('%2.2d', [grdMain.Ints[11, ARow]]);
    BM353_1.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM353_1.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM353_1.ShowModal;
  finally
    BM353_1.Free;
  end;
end;

procedure TBM353.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..9]) then HAlign := taRightJustify;
end;

procedure TBM353.Report353GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then Value := '';
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS353.RecNo];
  if CompareText(VarName, 'oncate1_name') = 0 then Value := StringArray[1][StringDS353.RecNo];
  if CompareText(VarName, 'ea1') = 0 then Value := StringArray[2][StringDS353.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[3][StringDS353.RecNo];
  if CompareText(VarName, 'ea2') = 0 then Value := StringArray[4][StringDS353.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[5][StringDS353.RecNo];
  if CompareText(VarName, 'ea3') = 0 then Value := StringArray[6][StringDS353.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[7][StringDS353.RecNo];

  if CompareText(VarName, 'sumea1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'summoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'totea1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'totmoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'sumea2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[4][aPage]));
  if CompareText(VarName, 'summoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[5][aPage]));
  if CompareText(VarName, 'totea2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[6][aPage]));
  if CompareText(VarName, 'totmoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[7][aPage]));
  if CompareText(VarName, 'sumea3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[8][aPage]));
  if CompareText(VarName, 'summoney3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[9][aPage]));
  if CompareText(VarName, 'totea3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[10][aPage]));
  if CompareText(VarName, 'totmoney3') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[11][aPage]));
    Inc(aPage);
  end;
end;

end.
