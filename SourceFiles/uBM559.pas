unit uBM559;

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
  TBM559 = class(TForm)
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
    cmbbxBranch: TComboBox;
    dtpToDate: TDateTimePicker;
    cmbbxPosNo: TComboBox;
    Label2: TLabel;
    Report559: TfrxReport;
    StringDS559: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxBranchChange(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report559GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    sum1, sum2 : Currency;
    SummaryArray : array of array of Currency;
    aPage : integer;
  public
    { Public declarations }
  end;

var
  BM559: TBM559;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM559.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [5..8] then Format.Format := '#,##0';
end;

procedure TBM559.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..4, 9] then ExportCellAsString := True;
  if GridCol in [5..8] then ExportCellAsString := False;
end;

procedure TBM559.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM559.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM559.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  GridClear(grdMain);

  Screen.Cursor := crSQLWait;
  SQLText := 'select To_date(sd.sale_date,''yyyy-mm-dd'') sale_date, sd.pos_no, sd.sale_time, '
           + '  sd.goodsname, sd.price, sd.dc_price, sd.ea, sd.sale_money, em.name as emp_name  '
           + 'from employeemanage em, '
           + '    (select s.sale_date, s.sale_time, s.pos_no, sd.goodsname, '
           + '       sd.price, sd.dc_price, sd.ea, sd.sale_money, s.emp_no '
           + '      from sale s, salede sd '
           + '      where s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and s.branchcode = sd.branchcode '
           + '        and s.pos_no = sd.pos_no '
           + '        and s.salecode = sd.salecode '
           + '        and sd.salediv_flag = ''3'' '
           + '     union all '
           + '      select s.sale_date, s.sale_time, s.pos_no, sd.goodsname, '
           + '       sd.price, sd.dc_price, sd.ea, sd.sale_money, s.emp_no '
           + '      from tsale s, tsalede sd '
           + '      where s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and s.branchcode = sd.branchcode '
           + '        and s.pos_no = sd.pos_no '
           + '        and s.salecode = sd.salecode '
           + '        and sd.salediv_flag = ''3'' '
           + '    ) sd '
           + 'where sd.emp_no = em.emp_no(+) ';
  if cmbbxPosNo.ItemIndex <> 0 then begin
    SQLText := SQLText + ' and sd.pos_no = ''' + IntToStr(Integer(cmbbxPosNo.Items.Objects[cmbbxPosNo.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + 'order by sd.sale_date, sd.pos_no, sd.sale_time, sd.goodsname ';
  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := inttostr(i);
        Dates[1, i] := fieldbyname('sale_date').asdatetime;
        Cells[2, i] := fieldbyname('pos_no').asstring;
        Cells[3, i] := copy(fieldbyname('sale_time').asstring, 1, 2) + ':'
                     + copy(fieldbyname('sale_time').asstring, 3, 2) + ':'
                     + copy(fieldbyname('sale_time').asstring, 5, 2);
        Cells[4, i] := fieldbyname('goodsname').asstring;
        Floats[5,i] := fieldbyname('price').AsCurrency;
        Floats[6,i] := fieldbyname('dc_price').AsCurrency;
        Floats[7,i] := fieldbyname('ea').AsCurrency;
        Floats[8,i] := fieldbyname('sale_money').AsCurrency;
        Cells[9, i] := fieldbyname('emp_name').asstring;
        Next;
      end;
      EndUpdate;
      Cells[1,  RowCount-1] := '합 계';
      Floats[6, RowCount-1] := ColumnSum(6,1,RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7,1,RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8,1,RowCount-2);
      FloatingFooter.Invalidate;
      Screen.Cursor := crDefault;
      grdMain.Row := 1;
      SetFocus;
    end else begin
      Screen.Cursor := crDefault;
      RowCount := 3;
      Application.MessageBox('자료가 없습니다.', ddinformation, mb_ok);
      dtpFromDate.SetFocus;
    end;
  end;
end;

procedure TBM559.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    iSumRow := Round(iRow div 24) + 1;
    SetLength(SummaryArray, 2, iSumRow);

    aPage := 0;
    sum1 := 0; sum2 := 0;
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
      sum1 := sum1 + Floats[7, i];
      sum2 := sum2 + Floats[8, i];
      if (i mod 24) = 0 then begin
        SummaryArray[0, aSummary] := sum1;
        SummaryArray[1, aSummary] := sum2;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sum1;
      SummaryArray[1, aSummary] := sum2;
    end;

    StringDS559.RangeEnd := reCount;
    StringDS559.RangeEndCount := iRow;
    Report559.ShowReport;
    //--Report559.PrepareReport();
    //--Report559.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM559.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    iSumRow := Round(iRow div 22) + 1;
    SetLength(SummaryArray, 2, iSumRow);

    aPage := 0;
    sum1 := 0; sum2 := 0;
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
      sum1 := sum1 + Floats[7, i];
      sum2 := sum2 + Floats[8, i];
      if (i mod 22) = 0 then begin
        SummaryArray[0, aSummary] := sum1;
        SummaryArray[1, aSummary] := sum2;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sum1;
      SummaryArray[1, aSummary] := sum2;
    end;

    StringDS559.RangeEnd := reCount;
    StringDS559.RangeEndCount := iRow;
    //--Report559.ShowReport;
    Report559.PrepareReport();
    Report559.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM559.cmbbxBranchChange(Sender: TObject);
var
  i : integer;
begin
  SQLText := 'select pos_no, name from posip '
           + ' where pos_no like ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + '%'' '
           + ' order by pos_no ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxPosNo.Clear;
    cmbbxPosNo.Items.AddObject('포스전체', TObject(0));
    for i := 1 to RecordCount do begin
      cmbbxPosNo.Items.AddObject(FieldByName('name').AsString, TObject(FieldByName('pos_no').AsInteger));
      Next;
    end;
    cmbbxPosNo.ItemIndex := 0;
  end;
end;

procedure TBM559.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM559.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM559.FormCreate(Sender: TObject);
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

  SQLText := 'select pos_no, name from posip '
           + ' where pos_no like ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + '%'' '
           + ' order by pos_no ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxPosNo.Clear;
    cmbbxPosNo.Items.AddObject('포스전체', TObject(0));
    for i := 1 to RecordCount do begin
      cmbbxPosNo.Items.AddObject(FieldByName('name').AsString, TObject(FieldByName('pos_no').AsInteger));
      Next;
    end;
    cmbbxPosNo.ItemIndex := 0;
  end;
end;

procedure TBM559.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM559.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  cmbbxBranch.SetFocus;
end;

procedure TBM559.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol in [0..3]) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5..8]) then HAlign := taRightJustify;
end;

procedure TBM559.Report559GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS559.RecNo];
  if CompareText(VarName, 'dates') = 0 then Value := StringArray[1][StringDS559.RecNo];
  if CompareText(VarName, 'posno') = 0 then Value := StringArray[2][StringDS559.RecNo];
  if CompareText(VarName, 'times') = 0 then Value := StringArray[3][StringDS559.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[4][StringDS559.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[5][StringDS559.RecNo];
  if CompareText(VarName, 'cost') = 0 then Value := StringArray[6][StringDS559.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[7][StringDS559.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[8][StringDS559.RecNo];
  if CompareText(VarName, 'empname') = 0 then Value := StringArray[9][StringDS559.RecNo];

  if CompareText(VarName, 'sum1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'sum2') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
    Inc(aPage);
  end;
end;

end.
