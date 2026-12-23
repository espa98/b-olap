unit uBM291;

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
  TBM291 = class(TForm)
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
    edtFindBizName: TEdit;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    edtFindBizCode: TEdit;
    Report291: TfrxReport;
    StringDS291: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    btnDetail: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnDetail2: TLMDButton;
    cmbbxKind: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report291GetValue(const VarName: string; var Value: Variant);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnPrintClick(Sender: TObject);
    procedure btnDetailClick(Sender: TObject);
    procedure btnDetail2Click(Sender: TObject);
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
  BM291: TBM291;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM292, uBM294;

procedure TBM291.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..11] then Format.Format := '#,##0';
end;

procedure TBM291.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..4] then ExportCellAsString := True;
  if GridCol in [4..11] then ExportCellAsString := False;
end;

procedure TBM291.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM291.btnDetail2Click(Sender: TObject);
var
  ARow : integer;
begin
  ARow := grdMain.Row;
  BM294 := TBM294.Create(Self);
  try
    BM294.PublicBizCode := grdMain.Cells[3, ARow];
    BM294.PublicBizName := grdMain.Cells[2, ARow];
    BM294.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM294.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM294.ShowModal;
  finally
    BM294.Free;
  end;
end;

procedure TBM291.btnDetailClick(Sender: TObject);
begin
  grdMain.OnDblClickCell(Self, grdMain.Row, grdMain.Col);
end;

procedure TBM291.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM291.btnFindClick(Sender: TObject);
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
    SQLText := 'select b.branchcode, bz.nickname as branchname, b.bizcode, z.name as bizname, '
             + '  sum(commit_tea) as buy_commit_ea, sum(sellout_tea) as buy_sellout_ea, sum(cashbuy_tea) as buy_cashbuy_ea, '
             + '  sum(commit_tea+sellout_tea+cashbuy_tea) as buy_ea, '
             + '  sum(commit_tmoney) as buy_commit_money, sum(sellout_tmoney) as buy_sellout_money, sum(cashbuy_tmoney) as buy_cashbuy_money, '
             + '  sum(commit_tmoney+sellout_tmoney+cashbuy_tmoney) as buy_money '
             + 'from buy b, branch bz, '
             + '  (select * from biz ';
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '   where biz_kind = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + '  ) z '
             + 'where b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText := SQLText
             + '  and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
    if Length(Trim(edtFindBizCode.Text)) = 0 then begin
      if Length(Trim(edtFindBizName.Text)) <> 0 then begin
        SQLText := SQLText
             + '  and z.name like ''%' + edtFindBizName.Text + '%'' ';
      end;
    end else begin
      SQLText := SQLText
             + '  and z.bizcode = ''' + edtFindBizCode.Text + ''' ';
    end;
    SQLText := SQLText
             + '  and b.bizcode = z.bizcode '
             + '  and b.branchcode = bz.branchcode '
             + 'group by b.branchcode, b.bizcode, z.name, bz.nickname '
             + 'order by bizname, b.bizcode, branchcode ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('매입자료가 없습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+3;
        for i := 1 to RecordCount do begin
          Cells[0,  i+1] := IntToStr(i);
          Cells[1,  i+1] := FieldByName('branchname').AsString;
          Cells[2,  i+1] := FieldByName('bizname').AsString;
          Cells[3,  i+1] := FieldByName('bizcode').AsString;
          Floats[4, i+1] := FieldByName('buy_commit_ea').AsCurrency;
          Floats[5, i+1] := FieldByName('buy_commit_money').AsCurrency;
          Floats[6, i+1] := FieldByName('buy_sellout_ea').AsCurrency;
          Floats[7, i+1] := FieldByName('buy_sellout_money').AsCurrency;
          Floats[8, i+1] := FieldByName('buy_cashbuy_ea').AsCurrency;
          Floats[9, i+1] := FieldByName('buy_cashbuy_money').AsCurrency;
          Floats[10,i+1] := FieldByName('buy_ea').AsCurrency;
          Floats[11,i+1] := FieldByName('buy_money').AsCurrency;

          Cells[15,i+1] := FieldByName('branchcode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1,  RowCount-1] := '합      계';
        Floats[4, RowCount-1] := ColumnSum(4,  2, RowCount-2);
        Floats[5, RowCount-1] := ColumnSum(5,  2, RowCount-2);
        Floats[6, RowCount-1] := ColumnSum(6,  2, RowCount-2);
        Floats[7, RowCount-1] := ColumnSum(7,  2, RowCount-2);
        Floats[8, RowCount-1] := ColumnSum(8,  2, RowCount-2);
        Floats[9, RowCount-1] := ColumnSum(9,  2, RowCount-2);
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

procedure TBM291.btnPreviewClick(Sender: TObject);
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

    StringDS291.RangeEnd := reCount;
    StringDS291.RangeEndCount := iRow;
    Report291.ShowReport;
    //--Report291.PrepareReport();
    //--Report291.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM291.btnPrintClick(Sender: TObject);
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

    StringDS291.RangeEnd := reCount;
    StringDS291.RangeEndCount := iRow;
    //--Report291.ShowReport;
    Report291.PrepareReport();
    Report291.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM291.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM291.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM291.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(12, 15);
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
  if MainForm.UserLevel3 = 'N' then begin
    SQLText := 'select * from branch order by branchcode ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxBranch.Clear;
      cmbbxBranch.Items.AddObject('전지점', TObject(200));
      for i := 1 to RecordCount do begin
        cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
        if FieldByName('branchcode').AsString = MainForm.UserBranchCode then nIndex := i;
        Next;
      end;
      cmbbxBranch.ItemIndex := nIndex;
    end;
  end else begin
    SQLText := 'select * from branch where branchcode = ''' + MainForm.UserBranchCode + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxBranch.Clear;
      cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      cmbbxBranch.ItemIndex := nIndex;
    end;
  end;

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

procedure TBM291.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM291.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindBizCode.Clear;
  edtFindBizName.SetFocus;
end;

procedure TBM291.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdMain.Row := ARow;
  BM292 := TBM292.Create(Self);
  try
    BM292.PublicBranchCode := grdMain.Cells[10, ARow];
    BM292.PublicBizCode := grdMain.Cells[3, ARow];
    BM292.PublicBizName := grdMain.Cells[2, ARow];
    BM292.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM292.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM292.ShowModal;
  finally
    BM292.Free;
  end;
end;

procedure TBM291.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 3) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..11]) then HAlign := taRightJustify;
end;

procedure TBM291.Report291GetValue(const VarName: string; var Value: Variant);
begin
  if edtFindBizName.Text = '' then begin
    if CompareText(VarName, 'kind1') = 0 then Value := '매입처명 : 전체';
  end else begin
    if CompareText(VarName, 'kind1') = 0 then  Value := '매입처명 : ' + edtFindBizName.Text;
  end;
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS291.RecNo];
  if CompareText(VarName, 'branchname') = 0 then Value := StringArray[1][StringDS291.RecNo];
  if CompareText(VarName, 'bizname') = 0 then Value := StringArray[2][StringDS291.RecNo];
  if CompareText(VarName, 'bizcode') = 0 then Value := StringArray[3][StringDS291.RecNo];
  if CompareText(VarName, 'ea1') = 0 then Value := StringArray[4][StringDS291.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[5][StringDS291.RecNo];
  if CompareText(VarName, 'ea2') = 0 then Value := StringArray[6][StringDS291.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[7][StringDS291.RecNo];
  if CompareText(VarName, 'ea3') = 0 then Value := StringArray[8][StringDS291.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[9][StringDS291.RecNo];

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
