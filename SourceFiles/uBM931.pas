unit uBM931;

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
  TBM931 = class(TForm)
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
    Label52: TLabel;
    dtpFromDate: TDateTimePicker;
    Label2: TLabel;
    dtpToDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report931: TfrxReport;
    StringDS931: TfrxUserDataSet;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure Report931GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
    aPage : integer;
    sstock1, sstock2, sstock3 :Currency;
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    procedure GridPrint(xKind : integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM931: TBM931;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM931.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 9..13] then Format.Format := '#,##0';
end;

procedure TBM931.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 5..8] then ExportCellAsString := True;
  if GridCol in [4, 9..13] then ExportCellAsString := False;
end;

procedure TBM931.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM931.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM931.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  SQLText := 'select g.name as goodsname, p.name as pubname, g.writer, g.price, '
           + '  to_date(sd.deci_date,''yyyy-mm-dd'') as deci_date, '
           + '  decode(sd.check_div,''1'',''매입처별'',''2'',''출판사별'',''3'',''상품별'',''4'',''전체'') as check_text, '
           + '  nvl(b.name, sd.bizcode) as bizname, decode(sd.buydiv_flag,''1'',''위탁'',''현매'') as buydiv_text, sd.buy_rate, '
           + '  (g.price * sd.buy_rate * 0.01) as buy_cost, sd.stock_ea, sd.real_ea, sd.differ_ea '
           + 'from goods g, pub p, biz b, stock_decision sd '
           + 'where g.goodscode = sd.goodscode '
           + '  and g.pubcode = p.pubcode '
           + '  and sd.bizcode = b.bizcode(+) '
           + '  and sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and sd.deci_Date between '''+ xFromDate + ''' and ''' + xToDate + ''' '
           + 'order by goodsname, pubname, g.writer, g.price desc, deci_date ';
  try
    with dm1.OraQuery3, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('검색조건에 만족하는 자료가 존재하지 않습니다', '확인', MB_OK);
        RowCount := 3;
        dtpFromDate.SetFocus;
        Exit;
      end;
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0,  i] := IntToStr(i);
        Cells[1,  i] := FieldByName('goodsname').AsString;
        Cells[2,  i] := FieldByName('pubname').AsString;
        Cells[3,  i] := FieldByName('writer').AsString;
        Floats[4, i] := FieldByName('price').AsCurrency;
        Cells[5,  i] := FieldByName('deci_date').AsString;
        Cells[6,  i] := FieldByName('check_text').AsString;
        Cells[7,  i] := FieldByName('bizname').AsString;
        Cells[8,  i] := FieldByName('buydiv_text').AsString;
        Floats[9, i] := FieldByName('buy_rate').AsCurrency;
        Floats[10,i] := FieldByName('buy_cost').AsCurrency;
        Floats[11,i] := FieldByName('stock_ea').AsCurrency;
        Floats[12,i] := FieldByName('real_ea').AsCurrency;
        Floats[13,i] := FieldByName('differ_ea').AsCurrency;
        Next;
      end;
      EndUpdate;
      Cells[1,  RowCount-1] := '합   계';
      Floats[11,RowCount-1] := ColumnSum(11, 1, RowCount-2);
      Floats[12,RowCount-1] := ColumnSum(12, 1, RowCount-2);
      Floats[13,RowCount-1] := ColumnSum(13, 1, RowCount-2);
      FloatingFooter.Invalidate;
    end;
    grdMain.Row := 1;
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM931.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM931.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM931.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM931.FormCreate(Sender: TObject);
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
end;

procedure TBM931.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
//  VK_F8 : btnRegistClick(Self);
  end;
end;

procedure TBM931.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM931.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 5, 6, 8, 9]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 10..13]) then HAlign := taRightJustify;
  if (ARow > 0) and (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM931.GridPrint(xKind: integer);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  sstock1 := 0;
  sstock2 := 0;
  sstock3 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 14, iRow);
    SetLength(SummaryArray, 3, iSumRow);
    aSummary := 0;
    xSummaryCheck := 'N';
    for i := 1 to iRow do begin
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
      StringArray[12,aIndex] := Cells[12,i];
      StringArray[13,aIndex] := Cells[13,i];

      sstock1 := sstock1 + Floats[11, i];
      sstock2 := sstock2 + Floats[12, i];
      sstock3 := sstock3 + Floats[13, i];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := sstock1;
        SummaryArray[1, aSummary] := sstock2;
        SummaryArray[2, aSummary] := sstock3;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sstock1;
      SummaryArray[1, aSummary] := sstock2;
      SummaryArray[2, aSummary] := sstock3;
    end;

    StringDS931.RangeEnd := reCount;
    StringDS931.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report931.ShowReport;
    end else if xKind = 2 then begin
      Report931.PrepareReport();
      Report931.Print;
    end;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM931.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM931.Report931GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'title1') = 0 then Value := '재 고 조정 현 황';
  if CompareText(VarName, 'kind1') = 0 then Value := '';
  if CompareText(VarName, 'kind2') = 0 then Value := '조회일자 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branchname') = 0 then Value := cmbbxBranch.Text;
  if CompareText(VarName, 'printdate') = 0 then Value := HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS931.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[1][StringDS931.RecNo];
  if CompareText(VarName, 'pname') = 0 then Value := StringArray[2][StringDS931.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS931.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS931.RecNo];
  if CompareText(VarName, 'date1') = 0 then Value := StringArray[5][StringDS931.RecNo];
  if CompareText(VarName, 'gubun') = 0 then Value := StringArray[6][StringDS931.RecNo];
  if CompareText(VarName, 'bname') = 0 then Value := StringArray[7][StringDS931.RecNo];
  if CompareText(VarName, 'div') = 0 then Value := StringArray[8][StringDS931.RecNo];
  if CompareText(VarName, 'rate') = 0 then Value := StringArray[9][StringDS931.RecNo];
  if CompareText(VarName, 'cost') = 0 then Value := StringArray[10][StringDS931.RecNo];
  if CompareText(VarName, 'stock1') = 0 then Value := StringArray[11][StringDS931.RecNo];
  if CompareText(VarName, 'stock2') = 0 then Value := StringArray[12][StringDS931.RecNo];
  if CompareText(VarName, 'stock3') = 0 then Value := StringArray[13][StringDS931.RecNo];

  if CompareText(VarName, 'sstock1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'sstock2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'sstock3') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
    Inc(aPage);
  end;
end;

procedure TBM931.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
