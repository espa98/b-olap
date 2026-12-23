unit uBM296;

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
  TBM296 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdDetail: TAdvStringGrid;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label34: TLabel;
    edtFindPubName: TEdit;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    Label6: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    edtFindPubCode: TEdit;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnDetail: TLMDButton;
    Report296: TfrxReport;
    StringDS296: TfrxUserDataSet;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report296GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure grdDetailDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnDetailClick(Sender: TObject);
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
    PublicBranchCode, PublicPubCode, PublicPubName, PublicFromDate, PublicToDate : string;
  end;

var
  BM296: TBM296;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM297;

procedure TBM296.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..11] then Format.Format := '#,##0';
end;

procedure TBM296.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := True;
  if GridCol in [4..11] then ExportCellAsString := False;
end;

procedure TBM296.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM296.btnDetailClick(Sender: TObject);
begin
  grdDetail.OnDblClickCell(Sender, grdDetail.Row, grdDetail.Col);
end;

procedure TBM296.btnExcelClick(Sender: TObject);
begin
  if grdDetail.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail, AdvGridExcelIO1);
  grdDetail.SetFocus;
end;

procedure TBM296.btnFindClick(Sender: TObject);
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
  GridClear(grdDetail);
  try
    SQLText := 'select b.buy_no, b.reg_date, b.chit_date, b.bizcode, z.name as bizname, '
             + '  sum(buy_ea1) as buy_ea1, sum(buy_money1) as buy_money1, '
             + '  sum(buy_ea2) as buy_ea2, sum(buy_money2) as buy_money2, '
             + '  sum(buy_ea3) as buy_ea3, sum(buy_money3) as buy_money3, '
             + '  sum(buy_ea1+buy_ea2+buy_ea3) as buy_ea, sum(buy_money1+buy_money2+buy_money3) as buy_money '
             + 'from biz z, '
             + '  (select b.buy_no, b.reg_date, b.chit_date, b.bizcode, '
             + '     decode(bd.buydiv_flag, ''1'', buy_ea, 0) as buy_ea1, '
             + '     decode(bd.buydiv_flag, ''1'', buy_money, 0) as buy_money1, '
             + '     decode(bd.buydiv_flag, ''2'', buy_ea, 0) as buy_ea2, '
             + '     decode(bd.buydiv_flag, ''2'', buy_money, 0) as buy_money2, '
             + '     decode(bd.buydiv_flag, ''3'', buy_ea, 0) as buy_ea3, '
             + '     decode(bd.buydiv_flag, ''3'', buy_money, 0) as buy_money3 '
             + '   from buy b, buyde bd, goods g, pub p '
             + '   where b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '     and b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     and p.pubcode = ''' + edtFindPubCode.Text + ''' '
             + '     and b.branchcode = bd.branchcode '
             + '     and b.buy_no = bd.buy_no '
             + '     and bd.goodscode = g.goodscode '
             + '     and g.pubcode = p.pubcode) b '
             + 'where b.bizcode = z.bizcode '
             + 'group by b.buy_no, b.reg_date, b.chit_date, b.bizcode, z.name '
             + 'order by b.reg_date, b.chit_date, bizname ';
    with dm1.OraQuery8, grdDetail do begin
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
        RowCount := RecordCount+3;
        BeginUpdate;
        for i := 2 to RecordCount+1 do begin
          Cells[0, i] := IntToStr(i-1);
          Cells[1, i] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                       + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                       + Copy(FieldByName('reg_date').AsString,7,2);
          Cells[2, i] := FieldByName('chit_date').AsString;
          Cells[3, i] := FieldByName('bizname').AsString;
          Floats[4,i] := FieldByName('buy_ea1').AsCurrency;
          Floats[5,i] := FieldByName('buy_money1').AsCurrency;
          Floats[6,i] := FieldByName('buy_ea2').AsCurrency;
          Floats[7,i] := FieldByName('buy_money2').AsCurrency;
          Floats[8,i] := FieldByName('buy_ea3').AsCurrency;
          Floats[9,i] := FieldByName('buy_money3').AsCurrency;
          Floats[10,i] := FieldByName('buy_ea').AsCurrency;
          Floats[11,i] := FieldByName('buy_money').AsCurrency;

          Cells[15,i] := FieldByName('buy_no').AsString;
          Next;
        end;
        EndUpdate;
        Cells[0, RowCount-1] := '';
        Cells[1, RowCount-1] := '합  계';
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
    grdDetail.Row := 2;
    grdDetail.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM296.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  sum_ea1 := 0;   sum_money1 := 0;
  tot_ea1 := 0;   tot_money1 := 0;
  sum_ea2 := 0;   sum_money2 := 0;
  tot_ea2 := 0;   tot_money2 := 0;
  sum_ea3 := 0;   sum_money3 := 0;
  tot_ea3 := 0;   tot_money3 := 0;

  with grdDetail do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 22) + 1;
    SetLength(StringArray, 11, iRow);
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

    StringDS296.RangeEnd := reCount;
    StringDS296.RangeEndCount := iRow;
    Report296.ShowReport;
    //--Report296.PrepareReport();
    //--Report296.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail.SetFocus;
end;

procedure TBM296.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  sum_ea1 := 0;   sum_money1 := 0;
  tot_ea1 := 0;   tot_money1 := 0;
  sum_ea2 := 0;   sum_money2 := 0;
  tot_ea2 := 0;   tot_money2 := 0;
  sum_ea3 := 0;   sum_money3 := 0;
  tot_ea3 := 0;   tot_money3 := 0;

  with grdDetail do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 22) + 1;
    SetLength(StringArray, 11, iRow);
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

    StringDS296.RangeEnd := reCount;
    StringDS296.RangeEndCount := iRow;
    //--Report296.ShowReport;
    Report296.PrepareReport();
    Report296.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail.SetFocus;
end;

procedure TBM296.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM296.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM296.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdDetail.HideColumns(12, 31);

  with grdDetail do begin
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
end;

procedure TBM296.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM296.FormShow(Sender: TObject);
var
  i , nIndex : integer;
begin
  if Length(Trim(PublicPubCode)) <> 0 then begin
    nIndex := 0;
    for i := 0 to cmbbxBranch.Items.Count-1 do begin
      if IntToStr(Integer(cmbbxBranch.Items.Objects[i])) = PublicBranchCode then nIndex := i;
    end;
    cmbbxBranch.ItemIndex := nIndex;
    edtFindPubName.Text := PublicPubName;
    edtFindPubCode.Text := PublicPubCode;
    dtpFromDate.Date := StrToDate(PublicFromDate);
    dtpToDate.Date := StrToDate(PublicToDate);
    btnFind.OnClick(Self);
  end else begin
    dtpFromDate.Date := Now();
    dtpToDate.Date := Now();
    edtFindPubName.Clear;
    edtFindPubCode.Clear;
    edtFindPubName.SetFocus;
  end;
end;

procedure TBM296.grdDetailDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdDetail.Row := ARow;
  BM297 := TBM297.Create(Self);
  try
    BM297.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM297.PublicPubCode := edtFindPubCode.Text;
    BM297.PublicPubName := edtFindPubName.Text;
    BM297.PublicRegDate := grdDetail.Cells[1, ARow];
    BM297.PublicChitDate := grdDetail.Cells[2, ARow];
    BM297.PublicBuyNo := grdDetail.Cells[15, ARow];
    BM297.ShowModal;
  finally
    BM297.Free;
  end;
end;

procedure TBM296.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0..2]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..11]) then HAlign := taRightJustify;
end;

procedure TBM296.Report296GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then  Value := '출판사명 : ' + edtFindPubName.Text;
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS296.RecNo];
  if CompareText(VarName, 'regdate') = 0 then Value := StringArray[1][StringDS296.RecNo];
  if CompareText(VarName, 'chitdate') = 0 then Value := StringArray[2][StringDS296.RecNo];
  if CompareText(VarName, 'bizname') = 0 then Value := StringArray[3][StringDS296.RecNo];
  if CompareText(VarName, 'ea1') = 0 then Value := StringArray[4][StringDS296.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[5][StringDS296.RecNo];
  if CompareText(VarName, 'ea2') = 0 then Value := StringArray[6][StringDS296.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[7][StringDS296.RecNo];
  if CompareText(VarName, 'ea3') = 0 then Value := StringArray[8][StringDS296.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[9][StringDS296.RecNo];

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
