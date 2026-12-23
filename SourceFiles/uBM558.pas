unit uBM558;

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
  TBM558 = class(TForm)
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
    Report558: TfrxReport;
    StringDS558: TfrxUserDataSet;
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
    procedure Report558GetValue(const VarName: string; var Value: Variant);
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
  BM558: TBM558;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM558.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [5..10] then Format.Format := '#,##0';
end;

procedure TBM558.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..6, 11] then ExportCellAsString := True;
  if GridCol in [5..10] then ExportCellAsString := False;
end;

procedure TBM558.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM558.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM558.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  GridClear(grdMain);

  Screen.Cursor := crSQLWait;
  SQLText := 'select To_date(sd.sale_date,''yyyy-mm-dd'') sale_date, sd.sale_time, sd.pos_no, '
           + '  sd.goodsname, sd.price, sd.dc_price, p.name as pubname, g.writer, '
           + '  sd.ea, sd.sale_money, em.name as emp_name  '
           + 'from goods g, pub p, employeemanage em, '
           + '    (select s.sale_date, s.sale_time, s.pos_no, sd.goodscode, sd.goodsname, '
           + '       sd.price, sd.dc_price, sd.ea, sd.sale_money, s.emp_no '
           + '     from sale s, salede sd '
           + '     where s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and s.branchcode = sd.branchcode '
           + '       and s.pos_no = sd.pos_no '
           + '       and s.salecode = sd.salecode '
           + '       and sd.salediv_flag = ''2'' '
           + '       and sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    union all '
           + '     select s.sale_date, s.sale_time, s.pos_no, sd.goodscode, sd.goodsname, '
           + '       sd.price, sd.dc_price, sd.ea, sd.sale_money, s.emp_no '
           + '     from tsale s, tsalede sd '
           + '     where s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and s.branchcode = sd.branchcode '
           + '       and s.pos_no = sd.pos_no '
           + '       and s.salecode = sd.salecode '
           + '       and sd.salediv_flag = ''2'' '
           + '       and sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    ) sd '
           + 'where g.pubcode = p.pubcode '
           + '  and sd.goodscode = g.goodscode '
           + '  and sd.emp_no = em.emp_no ';
  if cmbbxPosNo.ItemIndex <> 0 then begin
    SQLText := SQLText + ' and sd.pos_no = ''' + IntToStr(Integer(cmbbxPosNo.Items.Objects[cmbbxPosNo.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + ' order by sale_date, pos_no, sale_time, pubname, goodsname ';
  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0,  i] := inttostr(i);
        Dates[1,  i] := fieldbyname('sale_date').asdatetime;
        Cells[2,  i] := fieldbyname('pos_no').asstring;
        Cells[3,  i] := copy(fieldbyname('sale_time').asstring, 1, 2) + ':'
                      + copy(fieldbyname('sale_time').asstring, 3, 2) + ':'
                      + copy(fieldbyname('sale_time').asstring, 5, 2);
        Cells[4,  i] := fieldbyname('pubname').asstring;
        Cells[5,  i] := fieldbyname('goodsname').asstring;
        Cells[6,  i] := fieldbyname('writer').asstring;
        Floats[7, i] := fieldbyname('price').AsCurrency;
        Floats[8, i] := fieldbyname('dc_price').AsCurrency;
        Floats[9, i] := (-1) * fieldbyname('ea').AsCurrency;
        Floats[10,i] := (-1) * fieldbyname('sale_money').AsCurrency;
        Cells[11, i] := fieldbyname('emp_name').asstring;
        Next;
      end;
      EndUpdate;
      Cells[1,  RowCount-1] := '합 계';
      Floats[9, RowCount-1] := ColumnSum(9,1,RowCount-2);
      Floats[10,RowCount-1] := ColumnSum(10,1,RowCount-2);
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

procedure TBM558.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 12, iRow);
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
      StringArray[10,aIndex] := Cells[10,i];
      StringArray[11,aIndex] := Cells[11,i];
      sum1 := sum1 + Floats[9, i];
      sum2 := sum2 + Floats[10, i];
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

    StringDS558.RangeEnd := reCount;
    StringDS558.RangeEndCount := iRow;
    Report558.ShowReport;
    //--Report558.PrepareReport();
    //--Report558.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM558.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 12, iRow);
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
      StringArray[10,aIndex] := Cells[10,i];
      StringArray[11,aIndex] := Cells[11,i];
      sum1 := sum1 + Floats[9, i];
      sum2 := sum2 + Floats[10, i];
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

    StringDS558.RangeEnd := reCount;
    StringDS558.RangeEndCount := iRow;
    //--Report558.ShowReport;
    Report558.PrepareReport();
    Report558.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM558.cmbbxBranchChange(Sender: TObject);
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

procedure TBM558.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM558.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM558.FormCreate(Sender: TObject);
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

procedure TBM558.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM558.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  cmbbxBranch.SetFocus;
end;

procedure TBM558.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol in [0..3]) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [7..10]) then HAlign := taRightJustify;
end;

procedure TBM558.Report558GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS558.RecNo];
  if CompareText(VarName, 'dates') = 0 then Value := StringArray[1][StringDS558.RecNo];
  if CompareText(VarName, 'posno') = 0 then Value := StringArray[2][StringDS558.RecNo];
  if CompareText(VarName, 'times') = 0 then Value := StringArray[3][StringDS558.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[4][StringDS558.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[5][StringDS558.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[6][StringDS558.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[7][StringDS558.RecNo];
  if CompareText(VarName, 'cost') = 0 then Value := StringArray[8][StringDS558.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[9][StringDS558.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[10][StringDS558.RecNo];
  if CompareText(VarName, 'empname') = 0 then Value := StringArray[11][StringDS558.RecNo];

  if CompareText(VarName, 'sum1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'sum2') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
    Inc(aPage);
  end;
end;

end.
