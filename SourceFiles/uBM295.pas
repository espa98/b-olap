unit uBM295;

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
  TBM295 = class(TForm)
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
    Label34: TLabel;
    edtFindPubName: TEdit;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    btnDetail2: TLMDButton;
    btnDetail: TLMDButton;
    Report295: TfrxReport;
    StringDS295: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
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
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnDetailClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report295GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure btnDetail2Click(Sender: TObject);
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
    sum_ea1, sum_money1, tot_ea1, tot_money1 : Currency;
    sum_ea2, sum_money2, tot_ea2, tot_money2 : Currency;
    sum_ea3, sum_money3, tot_ea3, tot_money3 : Currency;
    aPage : integer;
  public
    { Public declarations }
  end;

var
  BM295: TBM295;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM296, uBM298;

procedure TBM295.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 7..11] then Format.Format := '#,##0';
end;

procedure TBM295.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := True;
  if GridCol in [4..11] then ExportCellAsString := False;
end;

procedure TBM295.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM295.btnDetail2Click(Sender: TObject);
var
  ARow : integer;
begin
  ARow := grdMain.Row;
  BM298 := TBM298.Create(Self);
  try
    BM298.PublicPubCode := grdMain.Cells[3, ARow];
    BM298.PublicPubName := grdMain.Cells[2, ARow];
    BM298.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM298.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM298.ShowModal;
  finally
    BM298.Free;
  end;
end;

procedure TBM295.btnDetailClick(Sender: TObject);
begin
  grdMain.OnDblClickCell(Sender, grdMain.Row, grdMain.Col);
end;

procedure TBM295.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM295.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('매입일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select bz.nickname as branchname, b.branchcode, p.pubcode, p.name as pubname, '
             + '  buy_ea1, buy_money1, buy_ea2, buy_money2, buy_ea3, buy_money3 '
             + 'from (select branchcode, pubcode, '
             + '        sum(buy_ea1) as buy_ea1, sum(buy_money1) as buy_money1, '
             + '        sum(buy_ea2) as buy_ea2, sum(buy_money2) as buy_money2, '
             + '        sum(buy_ea3) as buy_ea3, sum(buy_money3) as buy_money3 '
             + '      from (select b.branchcode, g.pubcode, '
             + '              decode(bd.buydiv_flag, ''1'', bd.buy_ea, 0) as buy_ea1, '
             + '              decode(bd.buydiv_flag, ''1'', bd.buy_money, 0) as buy_money1, '
             + '              decode(bd.buydiv_flag, ''2'', bd.buy_ea, 0) as buy_ea2, '
             + '              decode(bd.buydiv_flag, ''2'', bd.buy_money, 0) as buy_money2, '
             + '              decode(bd.buydiv_flag, ''3'', bd.buy_ea, 0) as buy_ea3, '
             + '              decode(bd.buydiv_flag, ''3'', bd.buy_money, 0) as buy_money3 '
             + '            from buy b, buyde bd, '
             + '              (select * from goods ';
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '               where book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + '               ) g '
             + '            where b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText := SQLText
             + '              and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + '              and b.branchcode = bd.branchcode '
             + '              and b.buy_no = bd.buy_no '
             + '              and bd.goodscode = g.goodscode) b '
             + '      group by branchcode, pubcode) b, pub p, branch bz ';
    if Length(Trim(edtFindPubName.Text)) <> 0 then begin
      SQLText := SQLText
             + 'where p.name like ''%' + edtFindPubName.Text + '%'' '
             + '  and b.branchcode = bz.branchcode '
             + '  and b.pubcode = p.pubcode ';
    end else begin
      SQLText := SQLText
             + 'where b.branchcode = bz.branchcode '
             + '  and b.pubcode = p.pubcode ';
    end;
    SQLText := SQLText
             + 'order by pubname, p.pubcode, branchcode ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('매입자료가 없습니다.', '확인', MB_OK);
        edtFindPubName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+3;
        for i := 2 to RecordCount+1 do begin
          Cells[0,  i] := IntToStr(i-1);
          Cells[1,  i] := FieldByName('branchname').AsString;
          Cells[2,  i] := FieldByName('pubname').AsString;
          Cells[3,  i] := FieldByName('pubcode').AsString;
          Floats[4, i] := FieldByName('buy_ea1').AsCurrency;
          Floats[5, i] := FieldByName('buy_money1').AsCurrency;
          Floats[6, i] := FieldByName('buy_ea2').AsCurrency;
          Floats[7, i] := FieldByName('buy_money2').AsCurrency;
          Floats[8, i] := FieldByName('buy_ea3').AsCurrency;
          Floats[9, i] := FieldByName('buy_money3').AsCurrency;
          Floats[10,i] := Floats[4, i] + Floats[6, i] + Floats[8, i];
          Floats[11,i] := Floats[5, i] + Floats[7, i] + Floats[9, i];

          Cells[15,i] := FieldByName('branchcode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
        Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
        Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-2);
        Floats[10,RowCount-1] := ColumnSum(10, 2, RowCount-2);
        Floats[11,RowCount-1] := ColumnSum(11, 2, RowCount-2);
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

procedure TBM295.btnPreviewClick(Sender: TObject);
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
    iSumRow := Round(iRow div 22) + 1;
    SetLength(StringArray, 10, iRow);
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
      StringArray[8, aIndex] := Cells[8, i+1];
      StringArray[9, aIndex] := Cells[9, i+1];

      sum_ea1 := sum_ea1 + Floats[4, i+1];
      tot_ea1 := tot_ea1 + Floats[4, i+1];
      sum_money1 := sum_money1 + Floats[5, i+1];
      tot_money1 := tot_money1 + Floats[5, i+1];
      sum_ea2 := sum_ea2 + Floats[6, i+1];
      tot_ea2 := tot_ea2 + Floats[6, i+1];
      sum_money2 := sum_money2 + Floats[7, i+1];
      tot_money2 := tot_money2 + Floats[7, i+1];
      sum_ea3 := sum_ea3 + Floats[8, i+1];
      tot_ea3 := tot_ea3 + Floats[8, i+1];
      sum_money3 := sum_money3 + Floats[9, i+1];
      tot_money3 := tot_money3 + Floats[9, i+1];
      if (i mod 22) = 0 then begin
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

    StringDS295.RangeEnd := reCount;
    StringDS295.RangeEndCount := iRow;
    Report295.ShowReport;
    //--Report295.PrepareReport();
    //--Report295.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM295.btnPrintClick(Sender: TObject);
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
    iSumRow := Round(iRow div 22) + 1;
    SetLength(StringArray, 10, iRow);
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
      StringArray[8, aIndex] := Cells[8, i+1];
      StringArray[9, aIndex] := Cells[9, i+1];

      sum_ea1 := sum_ea1 + Floats[4, i+1];
      tot_ea1 := tot_ea1 + Floats[4, i+1];
      sum_money1 := sum_money1 + Floats[5, i+1];
      tot_money1 := tot_money1 + Floats[5, i+1];
      sum_ea2 := sum_ea2 + Floats[6, i+1];
      tot_ea2 := tot_ea2 + Floats[6, i+1];
      sum_money2 := sum_money2 + Floats[7, i+1];
      tot_money2 := tot_money2 + Floats[7, i+1];
      sum_ea3 := sum_ea3 + Floats[8, i+1];
      tot_ea3 := tot_ea3 + Floats[8, i+1];
      sum_money3 := sum_money3 + Floats[9, i+1];
      tot_money3 := tot_money3 + Floats[9, i+1];
      if (i mod 22) = 0 then begin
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

    StringDS295.RangeEnd := reCount;
    StringDS295.RangeEndCount := iRow;
    //--Report295.ShowReport;
    Report295.PrepareReport();
    Report295.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM295.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM295.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM295.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0..3]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(4, 0, 2, 1);
    Cells[4, 1] := '수량';
    Cells[5, 1] := '금액';
    MergeCells(6, 0, 2, 1);
    Cells[6, 1] := '수량';
    Cells[7, 1] := '금액';
    MergeCells(8, 0, 2, 1);
    Cells[8, 1] := '수량';
    Cells[9, 1] := '금액';
    MergeCells(10, 0, 2, 1);
    Cells[10, 1] := '수량';
    Cells[11, 1] := '금액';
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

procedure TBM295.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM295.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindPubName.SetFocus;
end;

procedure TBM295.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdMain.Row := ARow;
  BM296 := TBM296.Create(Self);
  try
    BM296.PublicBranchCode := grdMain.Cells[15, ARow];
    BM296.PublicPubCode := grdMain.Cells[3, ARow];
    BM296.PublicPubName := grdMain.Cells[2, ARow];
    BM296.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM296.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM296.ShowModal;
  finally
    BM296.Free;
  end;
end;

procedure TBM295.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 3]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..11]) then HAlign := taRightJustify;
end;

procedure TBM295.Report295GetValue(const VarName: string; var Value: Variant);
begin
  if edtFindPubName.Text = '' then begin
    if CompareText(VarName, 'kind1') = 0 then Value := '출판사명 : 전체';
  end else begin
    if CompareText(VarName, 'kind1') = 0 then  Value := '출판사명 : ' + edtFindPubName.Text;
  end;
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS295.RecNo];
  if CompareText(VarName, 'branchname') = 0 then Value := StringArray[1][StringDS295.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[2][StringDS295.RecNo];
  if CompareText(VarName, 'pubcode') = 0 then Value := StringArray[3][StringDS295.RecNo];
  if CompareText(VarName, 'ea1') = 0 then Value := StringArray[4][StringDS295.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[5][StringDS295.RecNo];
  if CompareText(VarName, 'ea2') = 0 then Value := StringArray[6][StringDS295.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[7][StringDS295.RecNo];
  if CompareText(VarName, 'ea3') = 0 then Value := StringArray[8][StringDS295.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[9][StringDS295.RecNo];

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
