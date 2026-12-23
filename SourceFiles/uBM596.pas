unit uBM596;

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
  TBM596 = class(TForm)
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    Report596: TfrxReport;
    StringDS596: TfrxUserDataSet;
    Label5: TLabel;
    TopPanel: TLMDSimplePanel;
    Label52: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    btnFind: TLMDButton;
    dtpFromDate1: TDateTimePicker;
    dtpToDate1: TDateTimePicker;
    cmbbxBranch: TComboBox;
    cmbbxKind: TComboBox;
    dtpFromDate2: TDateTimePicker;
    dtpToDate2: TDateTimePicker;
    cmbbxSortKind: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report596GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    tm1, tm2, tm3, tm4 : Currency;
    sea, sm1, sm2, sm3, sm4 : Currency;
    sp1, sp2, sp3, sp4 : Currency;
    sb1, sb2 : String;
    SummaryArray : array of array of Currency;
    aPage : integer;
  public
    { Public declarations }
  end;

var
  BM596: TBM596;
  SQLText, SQLText1, SQLText2 : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM596.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2, 3, 5, 7, 9] then Format.Format := '#,##0';
  if GridCol in [4, 6, 8] then Format.Format := '#0.00';
end;

procedure TBM596.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..1, 11, 12] then ExportCellAsString := True;
  if GridCol in [2..10] then ExportCellAsString := False;
end;

procedure TBM596.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM596.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '베스트거래현황-출판사별');
  grdMain.SetFocus;
end;

procedure TBM596.btnFindClick(Sender: TObject);
var
  xFromDate1, xToDate1, xFromDate2, xToDate2 : string;
  i : integer;
begin
  xFromDate1 := FormatDateTime('yyyymmdd', dtpFromDate1.Date);
  xToDate1 := FormatDateTime('yyyymmdd', dtpToDate1.Date);
  xFromDate2 := FormatDateTime('yyyymmdd', dtpFromDate2.Date);
  xToDate2 := FormatDateTime('yyyymmdd', dtpToDate2.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  if cmbbxKind.ItemIndex <> 2 then begin
    SQLText1 := 'select s.pubcode, nvl(p.name, s.pubcode) as pubname, '
              + '  sum(s.sale_ea1) as sale_ea1, sum(s.sale_price1) as sale_price1, '
              + '  sum(s.sale_dcprice1) as sale_dcprice1, '
              + '  sum(s.sale_price2) as sale_price2, sum(s.sale_dcprice2) as sale_dcprice2 '
              + 'from (select g.pubcode, sum(s.ea) as sale_ea1, '
              + '        sum(s.ea*s.price) as sale_price1, sum(s.ea*s.sale_cost) as sale_dcprice1, '
              + '        0 as sale_price2, 0 as sale_dcprice2 '
              + '      from (select * from salebuyrate union all select * from tsalebuyrate) s, goods g '
              + '      where s.goodscode = g.goodscode '
              + '        and s.sale_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
              + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
              + '      group by g.pubcode '
              + '     union all '
              + '      select g.pubcode, 0 as sale_ea1, '
              + '        0 as sale_price1, 0 as sale_dcprice1, '
              + '        sum(s.ea*s.price) as sale_price2, sum(s.ea*s.sale_cost) as sale_dcprice2 '
              + '      from (select * from salebuyrate union all select * from tsalebuyrate) s, goods g '
              + '      where s.goodscode = g.goodscode '
              + '        and s.sale_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
              + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
              + '      group by g.pubcode '
              + '     ) s, pub p '
              + 'where s.pubcode = p.pubcode(+) '
              + 'group by s.pubcode, p.name ';
  end;

  if cmbbxKind.ItemIndex <> 1 then begin
    SQLText2 := 'select d.pubcode, nvl(p.name,d.pubcode) as pubname, '
              + '  sum(sale_ea1) as sale_ea1, sum(sale_price1) as sale_price1, '
              + '  sum(sale_dcprice1) as sale_dcprice1, '
              + '  sum(sale_price2) as sale_price2, sum(sale_dcprice2) as sale_dcprice2 '
              + 'from (select de.pubcode, '
              + '        sum(decode(d.state_flag,''2'',de.deli_ea,(-1)*de.deli_ea)) as sale_ea1, '
              + '        sum(decode(d.state_flag,''2'',de.deli_ea*de.price,(-1)*de.deli_ea*de.price)) as sale_price1, '
              + '        sum(decode(d.state_flag,''2'',de.deli_ea*de.price*de.offerrate*0.01,(-1)*de.deli_ea*de.price*de.offerrate*0.01)) as sale_dcprice1, '
              + '        0 as sale_price2, 0 as sale_dcprice2 '
              + '      from delivery d, deliveryde de '
              + '      where d.branchcode = de.branchcode '
              + '        and d.deli_no = de.deli_no '
              + '        and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
              + '	       and d.state_flag in (''2'',''4'') '
              + '        and d.complete_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
              + '      group by de.pubcode '
              + '     union all '
              + '      select de.pubcode, '
              + '        0 as sale_ea1, 0 as sale_price1, 0 as sale_dcprice1, '
              + '        sum(decode(d.state_flag,''2'',de.deli_ea*de.price,(-1)*de.deli_ea*de.price)) as sale_price2, '
              + '        sum(decode(d.state_flag,''2'',de.deli_ea*de.price*de.offerrate*0.01,(-1)*de.deli_ea*de.price*de.offerrate*0.01)) as sale_dcprice2 '
              + '      from delivery d, deliveryde de '
              + '      where d.branchcode = de.branchcode '
              + '        and d.deli_no = de.deli_no '
              + '        and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
              + '	       and d.state_flag in (2,4) '
              + '        and d.complete_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
              + '      group by de.pubcode '
              + '     ) d, pub p '
              + 'where d.pubcode = p.pubcode(+) '
              + 'group by d.pubcode, p.name ';
  end;

  case cmbbxKind.ItemIndex of
    0 : begin
          SQLText := 'select pubcode, pubname, sum(sale_ea1) as sale_ea1, '
                   + '  sum(sale_price1) as sale_price1, sum(sale_dcprice1) as sale_dcprice1, '
                   + '  sum(sale_price2) as sale_price2, sum(sale_dcprice2) as sale_dcprice2 '
                   + 'from ('
                   + SQLText1
                   + ' union All '
                   + SQLText2
                   + ') group by pubcode, pubname ';
         end;
    1 : SQLText := SQLText1;
    2 : SQLText := SQLText2;
  end;
  case cmbbxSortKind.ItemIndex of
    0 : SQLText := SQLText + 'order by sale_price1 desc, sale_dcprice1 desc, pubname, pubcode ';
    1 : SQLText := SQLText + ' order by sale_dcprice1 desc, sale_price1 desc, pubname, pubcode ';
    2 : SQLText := SQLText + ' order by pubname, pubcode ';
  end;
  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i+1] := inttostr(i);
        Cells[1, i+1] := fieldbyname('pubname').asstring;
        Floats[2,i+1] := fieldbyname('sale_ea1').AsCurrency;
        Floats[3,i+1] := fieldbyname('sale_price1').AsCurrency;
        Cells[4, i+1] := '';
        Floats[5,i+1] := fieldbyname('sale_dcprice1').AsCurrency;
        Cells[6, i+1] := '';
        Floats[7,i+1] := fieldbyname('sale_price2').AsCurrency;
        Cells[8, i+1] := '';
        Floats[9,i+1] := fieldbyname('sale_dcprice2').AsCurrency;
        Cells[10,i+1] := '';
        Cells[11,i+1] := '';
        Cells[12,i+1] := '';
        Cells[13,i+1] := fieldbyname('pubcode').asstring;
        Next;
      end;
      EndUpdate;

      Cells[1, RowCount-1] := '합     계';
      Floats[2,RowCount-1] := ColumnSum(2, 2, RowCount-1);
      Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-1);
      Cells[4, RowCount-1] := '';
      Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-1);
      Cells[4, RowCount-1] := '';
      Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-1);
      Cells[4, RowCount-1] := '';
      Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-1);
      Cells[10,RowCount-1] := '';
      Cells[11,RowCount-1] := '';
      Cells[12,RowCount-1] := '';

      if Floats[3, RowCount-1] <> 0 then
        Cells[4, RowCount-1] := FormatFloat('###',(Floats[3, RowCount-1] / Floats[3, RowCount-1]) * 100);
      if Floats[5, RowCount-1] <> 0 then
        Cells[6, RowCount-1] := FormatFloat('###',(Floats[5, RowCount-1] / Floats[5, RowCount-1]) * 100);
      if Floats[7, RowCount-1] <> 0 then
        Cells[8, RowCount-1] := FormatFloat('###',(Floats[7, RowCount-1] / Floats[7, RowCount-1]) * 100);
      if Floats[9, RowCount-1] <> 0 then
        Cells[10, RowCount-1] := FormatFloat('###',(Floats[9, RowCount-1] / Floats[9, RowCount-1]) * 100);
      if Floats[3, RowCount-1] < Floats[7, RowCount-1] then Cells[11, RowCount-1] := '감소';
      if Floats[5, RowCount-1] < Floats[9, RowCount-1] then Cells[12, RowCount-1] := '감소';

      for i := 2 to RowCount-2 do begin
        if Floats[3, RowCount-1] <> 0 then
          Cells[4, i] := FormatFloat('##0.00',(Floats[3, i] / Floats[3, RowCount-1]) * 100);
        if Floats[5, RowCount-1] <> 0 then
          Cells[6, i] := FormatFloat('##0.00',(Floats[5, i] / Floats[5, RowCount-1]) * 100);
        if Floats[7, RowCount-1] <> 0 then
          Cells[8, i] := FormatFloat('##0.00',(Floats[7, i] / Floats[7, RowCount-1]) * 100);
        if Floats[9, RowCount-1] <> 0 then
          Cells[10,i] := FormatFloat('##0.00',(Floats[9, i] / Floats[9, RowCount-1]) * 100);

        if Floats[3, i] < Floats[7, i] then Cells[11, i] := '감소';
        if Floats[5, i] < Floats[9, i] then Cells[12, i] := '감소';
      end;
      FloatingFooter.Invalidate;
    end else begin
      RowCount := 4;
    end;
  end;
  grdMain.Row := 2;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM596.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  tm1 := grdMain.Floats[3, grdMain.RowCount-1];
  tm2 := grdMain.Floats[5, grdMain.RowCount-1];
  tm3 := grdMain.Floats[7, grdMain.RowCount-1];
  tm4 := grdMain.Floats[9, grdMain.RowCount-1];

  aPage := 0;
  sea := 0;
  sm1 := 0; sm2 := 0; sm3 := 0; sm4 := 0;
  sp1 := 0; sp2 := 0; sp3 := 0; sp4 := 0;
  sb1 := ''; sb2 := '';

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 13, iRow);
    SetLength(SummaryArray, 9, iSumRow);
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
      StringArray[12,aIndex] := Cells[12,i+1];

      sea := sea + Floats[2, i+1];
      sm1 := sm1 + Floats[3, i+1];
      sp1 := sp1 + Floats[4, i+1];
      sm2 := sm2 + Floats[5, i+1];
      sp2 := sp2 + Floats[6, i+1];
      sm3 := sm3 + Floats[7, i+1];
      sp3 := sp3 + Floats[8, i+1];
      sm4 := sm4 + Floats[9, i+1];
      sp4 := sp4 + Floats[10,i+1];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := sea;
        SummaryArray[1, aSummary] := sm1;
        SummaryArray[2, aSummary] := sp1;
        SummaryArray[3, aSummary] := sm2;
        SummaryArray[4, aSummary] := sp2;
        SummaryArray[5, aSummary] := sm3;
        SummaryArray[6, aSummary] := sp3;
        SummaryArray[7, aSummary] := sm4;
        SummaryArray[8, aSummary] := sp4;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sea;
      SummaryArray[1, aSummary] := sm1;
      SummaryArray[2, aSummary] := sp1;
      SummaryArray[3, aSummary] := sm2;
      SummaryArray[4, aSummary] := sp2;
      SummaryArray[5, aSummary] := sm3;
      SummaryArray[6, aSummary] := sp3;
      SummaryArray[7, aSummary] := sm4;
      SummaryArray[8, aSummary] := sp4;
    end;

    StringDS596.RangeEnd := reCount;
    StringDS596.RangeEndCount := iRow;
    Report596.ShowReport;
    //--Report596.PrepareReport();
    //--Report596.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM596.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  tm1 := grdMain.Floats[3, grdMain.RowCount-1];
  tm2 := grdMain.Floats[5, grdMain.RowCount-1];
  tm3 := grdMain.Floats[7, grdMain.RowCount-1];
  tm4 := grdMain.Floats[9, grdMain.RowCount-1];

  aPage := 0;
  sea := 0;
  sm1 := 0; sm2 := 0; sm3 := 0; sm4 := 0;
  sp1 := 0; sp2 := 0; sp3 := 0; sp4 := 0;
  sb1 := ''; sb2 := '';

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 13, iRow);
    SetLength(SummaryArray, 9, iSumRow);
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
      StringArray[12,aIndex] := Cells[12,i+1];

      sea := sea + Floats[2, i+1];
      sm1 := sm1 + Floats[3, i+1];
      sp1 := sp1 + Floats[4, i+1];
      sm2 := sm2 + Floats[5, i+1];
      sp2 := sp2 + Floats[6, i+1];
      sm3 := sm3 + Floats[7, i+1];
      sp3 := sp3 + Floats[8, i+1];
      sm4 := sm4 + Floats[9, i+1];
      sp4 := sp4 + Floats[10,i+1];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := sea;
        SummaryArray[1, aSummary] := sm1;
        SummaryArray[2, aSummary] := sp1;
        SummaryArray[3, aSummary] := sm2;
        SummaryArray[4, aSummary] := sp2;
        SummaryArray[5, aSummary] := sm3;
        SummaryArray[6, aSummary] := sp3;
        SummaryArray[7, aSummary] := sm4;
        SummaryArray[8, aSummary] := sp4;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sea;
      SummaryArray[1, aSummary] := sm1;
      SummaryArray[2, aSummary] := sp1;
      SummaryArray[3, aSummary] := sm2;
      SummaryArray[4, aSummary] := sp2;
      SummaryArray[5, aSummary] := sm3;
      SummaryArray[6, aSummary] := sp3;
      SummaryArray[7, aSummary] := sm4;
      SummaryArray[8, aSummary] := sp4;
    end;

    StringDS596.RangeEnd := reCount;
    StringDS596.RangeEndCount := iRow;
    //--Report596.ShowReport;
    Report596.PrepareReport();
    Report596.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM596.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM596.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM596.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    for i := 0 to 1 do MergeCells(i, 0, 1, 2);
    MergeCells(2, 0, 5, 1);
    Cells[2, 1] := '수 량';
    Cells[3, 1] := '매출금액';
    Cells[4, 1] := '(%)';
    Cells[5, 1] := '실매출액';
    Cells[6, 1] := '(%)';
    MergeCells(7, 0, 4, 1);
    Cells[7, 1] := '매출금액';
    Cells[8, 1] := '(%)';
    Cells[9, 1] := '실매출액';
    Cells[10,1] := '(%)';
    MergeCells(11, 0, 2, 1);
    Cells[11,1] := '매출';
    Cells[12,1] := '실매출';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
  cmbbxKind.ItemIndex := 1;
  cmbbxSortKind.ItemIndex := 0;
end;

procedure TBM596.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM596.FormShow(Sender: TObject);
begin
  dtpFromDate1.Date := Now();
  dtpToDate1.Date := Now();
  dtpFromDate2.Date := Now();
  dtpToDate2.Date := Now();
  dtpFromDate1.SetFocus;
end;

procedure TBM596.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2, 3, 5, 7, 9]) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [4, 6, 8, 10..12]) then HAlign := taCenter;
  if (ARow = grdMain.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM596.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol in [5, 9]) and ((ARow > 1) and (ARow < grdMain.RowCount-1)) then ABrush.Color := clInfoBk;
end;

procedure TBM596.Report596GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind0') = 0 then  Value := '조    건 : ' + cmbbxBranch.Text + '  ( ' + cmbbxKind.Text + ' )    ' + cmbbxSortKind.Text;
  if CompareText(VarName, 'kind1') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate1.Date) + ' ~ ' + HFormatDate(dtpToDate1.Date);
  if CompareText(VarName, 'kind2') = 0 then  Value := '대비기간 : ' + HFormatDate(dtpFromDate2.Date) + ' ~ ' + HFormatDate(dtpToDate2.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS596.RecNo];
  if CompareText(VarName, 'name') = 0 then Value := StringArray[1][StringDS596.RecNo];
  if CompareText(VarName, 'ea') = 0 then Value := StringArray[2][StringDS596.RecNo];
  if CompareText(VarName, 'm1') = 0 then Value := StringArray[3][StringDS596.RecNo];
  if CompareText(VarName, 'p1') = 0 then Value := StringArray[4][StringDS596.RecNo];
  if CompareText(VarName, 'm2') = 0 then Value := StringArray[5][StringDS596.RecNo];
  if CompareText(VarName, 'p2') = 0 then Value := StringArray[6][StringDS596.RecNo];
  if CompareText(VarName, 'm3') = 0 then Value := StringArray[7][StringDS596.RecNo];
  if CompareText(VarName, 'p3') = 0 then Value := StringArray[8][StringDS596.RecNo];
  if CompareText(VarName, 'm4') = 0 then Value := StringArray[9][StringDS596.RecNo];
  if CompareText(VarName, 'p4') = 0 then Value := StringArray[10][StringDS596.RecNo];
  if CompareText(VarName, 'b1') = 0 then Value := StringArray[11][StringDS596.RecNo];
  if CompareText(VarName, 'b2') = 0 then Value := StringArray[12][StringDS596.RecNo];

  if CompareText(VarName, 'sea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'sm1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'sp1') = 0 then begin
    if SummaryArray[1][aPage] > 0 then begin
      Value := Format('%3.0f',[(SummaryArray[1][aPage] / tm1) * 100]);
    end else begin
      Value := '';
    end;
  end;
  if CompareText(VarName, 'sm2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'sp2') = 0 then begin
    if SummaryArray[3][aPage] > 0 then begin
      Value := Format('%3.0f',[(SummaryArray[3][aPage] / tm2) * 100]);
    end else begin
      Value := '';
    end;
  end;
  if CompareText(VarName, 'sm3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[5][aPage]));
  if CompareText(VarName, 'sp3') = 0 then begin
    if SummaryArray[5][aPage] > 0 then begin
      Value := Format('%3.0f',[(SummaryArray[5][aPage] / tm3) * 100]);
    end else begin
      Value := '';
    end;
  end;
  if CompareText(VarName, 'sm4') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[7][aPage]));
  if CompareText(VarName, 'sp4') = 0 then begin
    if SummaryArray[7][aPage] > 0 then begin
      Value := Format('%3.0f',[(SummaryArray[7][aPage] / tm4) * 100]);
    end else begin
      Value := '';
    end;
  end;
  if CompareText(VarName, 'sb1') = 0 then begin
    if SummaryArray[1][aPage] < SummaryArray[5][aPage] then begin
      Value := '감소';
    end else begin
      Value := '';
    end;
  end;
  if CompareText(VarName, 'sb2') = 0 then begin
    if SummaryArray[3][aPage] < SummaryArray[7][aPage] then begin
      Value := '감소';
    end else begin
      Value := '';
    end;
    Inc(aPage);
  end;
end;

end.
