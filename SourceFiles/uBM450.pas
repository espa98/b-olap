unit uBM450;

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
  TBM450 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    grdMain: TAdvStringGrid;
    Label2: TLabel;
    Label34: TLabel;
    edtFindBizName: TEdit;
    Label4: TLabel;
    FindPanel: TLMDSimplePanel;
    Label3: TLabel;
    Label54: TLabel;
    grdFind: TAdvStringGrid;
    dtpFromDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
    dtpToDate: TDateTimePicker;
    btnFind: TLMDButton;
    Label1: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Report450_2: TfrxReport;
    Report415_1: TfrxReport;
    StringDS450_2: TfrxUserDataSet;
    StringDS415_1: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint2: TLMDButton;
    btnPreview2: TLMDButton;
    btnPrint1: TLMDButton;
    btnPreview1: TLMDButton;
    AdvGridExcelIO2: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    btnExcel2: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure btnFindClick(Sender: TObject);
    procedure grdFindRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnPrint2Click(Sender: TObject);
    procedure btnPreview2Click(Sender: TObject);
    procedure Report415_1GetValue(const VarName: string; var Value: Variant);
    procedure Report450_2GetValue(const VarName: string; var Value: Variant);
    procedure btnPrint1Click(Sender: TObject);
    procedure btnPreview1Click(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO2ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO2CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure btnExcel2Click(Sender: TObject);
  private
    { Private declarations }
    aPage : integer;
    xDeliveryDate : string;
    xKind1, xKind2, xKind3, xKind4 : string;
    xKind11, xKind12, xKind13, xKind14, xKind15, xKind16 : string;
    xHead1, xHead2, xHead3, xMessage1 : string;
    PageQuty1, PageMoney1, SumQuty1, SumMoney1, sMoney1, sMoney2, sMoney3 : Currency;
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    procedure GridPrint1(xKind : integer);
    procedure GridPrint2(xKind : integer);
    procedure DetailDataFetch(iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
    OpenState : string;
  end;

var
  BM450: TBM450;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM410_1;

procedure TBM450.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 5] then Format.Format := '#,##0';
end;

procedure TBM450.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 6..8] then ExportCellAsString := True;
  if GridCol in [4, 5] then ExportCellAsString := False;
end;

procedure TBM450.AdvGridExcelIO2CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 6..11] then Format.Format := '#,##0';
end;

procedure TBM450.AdvGridExcelIO2ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 5] then ExportCellAsString := True;
  if GridCol in [4, 6..11] then ExportCellAsString := False;
end;

procedure TBM450.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM450.btnExcel2Click(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO2, '납품목록');
  grdMain.SetFocus;
end;

procedure TBM450.btnExcelClick(Sender: TObject);
begin
  if grdFind.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdFind, AdvGridExcelIO1, '납품현황');
  grdFind.SetFocus;
end;

procedure TBM450.btnFindClick(Sender: TObject);
var
  i : integer;
  isData, Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  GridClear(grdFind);
  GridClear(grdMain);
  SQLText := 'select decode(d.state_flag,''2'',''납품'',''4'',''반입'','''') hstate, '
           + '  To_date(d.reg_date,''yyyy-mm-dd'') reg_date, d.bizcode, b.name, d.memo, d.biz_offerrate, '
           + '  d.out_totalmoney, d.in_totalmoney, To_date(d.print_date,''yyyy-mm-dd'') as print_date, d.deli_no '
           + 'from delivery d, biz b '
           + 'where d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    if Length(edtFindBizName.Text) <> 0 then begin
    SQLText := SQLText + ' and b.name like ''%' + edtFindBizName.Text + '%'' ';
  end;
  SQLText := SQLText
           + '  and d.bizcode = b.bizcode '
           + '  and d.state_flag in (''2'',''4'') '
           + '  and d.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + ' order by b.name, d.deli_no ';
  with dm1.OraQuery3, grdFind do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      isData := False;
      Exit;
    end;
    isData := True;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('name').AsString;
      Cells[2, i] := FieldByName('reg_date').AsString;
      Floats[3,i] := FieldByName('biz_offerrate').AsFloat;
      Floats[4,i] := FieldByName('out_totalmoney').AsFloat;
      Floats[5,i] := FieldByName('in_totalmoney').AsFloat;
      Cells[6, i] := FieldByName('hstate').AsString;
      Cells[7, i] := FieldByName('deli_no').AsString;
      Cells[8, i] := StringReplace(FieldByName('memo').AsString,#10#10,#13,[rfReplaceAll]);
      Cells[9, i] := '';
      if not FieldByName('print_date').IsNull then
        Dates[9, i] := FieldByName('print_date').AsDateTime;
      Cells[10,i] := FieldByName('bizcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1, RowCount-1] := '합     계';
    Floats[4, RowCount-1] := ColumnSum(4, 1, RowCount-2);
    Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 1;
    OnRowChanging(Sender, 0, 1, Allow);
    Row := 1;
    SetFocus;
  end;
end;

procedure TBM450.btnPreview1Click(Sender: TObject);
begin
  BM410_1 := TBM410_1.Create(Self);
  try
    BM410_1.Caption := '납품일자';
    BM410_1.lblCaption.Caption := '납품일자';
    if grdFind.Cells[9, grdFind.Row] = '' then begin
      BM410_1.dtpPrintDate.Date := grdFind.Dates[2, grdFind.Row];
    end else begin
      BM410_1.dtpPrintDate.Date := grdFind.Dates[9, grdFind.Row];
    end;
    BM410_1.ShowModal;
  finally
    if BM410_1.ModalResult = mrOk then begin
      xDeliveryDate := FormatDateTime('yyyymmdd', BM410_1.dtpPrintDate.Date);
    end;
    BM410_1.Free;
  end;

  GridPrint1(1);
end;

procedure TBM450.btnPreview2Click(Sender: TObject);
begin
  GridPrint2(1);
end;

procedure TBM450.btnPrint1Click(Sender: TObject);
begin
  BM410_1 := TBM410_1.Create(Self);
  try
    if grdFind.Cells[9, grdFind.Row] = '' then begin
      BM410_1.dtpPrintDate.Date := grdFind.Dates[2, grdFind.Row];
    end else begin
      BM410_1.dtpPrintDate.Date := grdFind.Dates[9, grdFind.Row];
    end;
    BM410_1.ShowModal;
  finally
    if BM410_1.ModalResult = mrOk then begin
      xDeliveryDate := FormatDateTime('yyyymmdd', BM410_1.dtpPrintDate.Date);
    end;
    BM410_1.Free;
  end;

  GridPrint1(2);
end;

procedure TBM450.btnPrint2Click(Sender: TObject);
begin
  GridPrint2(2);
end;

procedure TBM450.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender As TWinControl, True, True);
  end;
end;

procedure TBM450.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdFind.Cells[1, iRow]) = 0 then Exit;

  GridClear(grdMain);
  SQLText := 'select goodscode, goodsname, org_index, writer, price, '
           + '  offercost, offerrate, pubcode, pubname, force_flag, vat_flag, '
           + '  sum(deli_ea) as deli_ea, sum(summary_ea) as summary_ea '
           + 'from deliveryde '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and deli_no = ''' + grdFind.Cells[7, iRow] + ''' '
           + 'group by goodscode, goodsname, org_index, writer, price, '
           + '  offercost, offerrate, pubcode, pubname, force_flag, vat_flag '
           + 'order by org_index ';
  with dm1.OraQuery6, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then Exit;
    BeginUpdate;
    RowCount := RecordCount+2;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Cells[3, i] := FieldByName('writer').AsString;
      Floats[4,i] := FieldByName('price').AsCurrency;
      Cells[5, i] := FieldByName('offerrate').AsString;
      Floats[6,i] := FieldByName('offercost').AsCurrency;
      Floats[7,i] := FieldByName('deli_ea').AsInteger;
      Floats[8,i] := FieldByName('summary_ea').AsInteger;
      Floats[9,i] := FieldByName('offercost').AsFloat * FieldByName('deli_ea').AsInteger;

      if (FieldByName('vat_flag').AsString = 'F') then begin
        Floats[10,i] := Floats[9,i];
        Floats[11,i] := 0;
      end else begin
        if (Floats[9,i] = 0) then begin
          Floats[10,i] := 0;
          Floats[11,i] := 0;
        end else begin
          Floats[10,i] := Round(Floats[9,i] / 1.1);
          Floats[11,i] := Floats[9,i] - Floats[10,i];
        end;
      end;

      Cells[21,i] := FieldByName('goodscode').AsString;
      Cells[22,i] := FieldByName('pubcode').AsString;
      Cells[23,i] := FieldByName('force_flag').AsString;
      Cells[24,i] := FieldByName('org_index').AsString;
      Cells[25,i] := FieldByName('vat_flag').AsString;
      //--Cells[26,i] := FormatDateTime('YYYYMMDD',grdFind.Dates[2, iRow]);
      Next;
    end;
    EndUpdate;
    Cells[1,  RowCount-1] := '합          계';
    Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10,1, RowCount-2);
    Floats[11,RowCount-1] := ColumnSum(11,1, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 1;
  end;
end;

procedure TBM450.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
end;

procedure TBM450.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM450.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  {
  with grdMain do begin
    if Length(Cells[1, 1]) = 0 then begin
      CanClose := True;
    end else begin
      Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
      CanClose := False;
    end;
  end;
  }
end;

procedure TBM450.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(12, 30);
  grdFind.HideColumns(9, 20);

  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM450.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
    VK_F9 : btnCloseClick(Self);
  end;
end;

procedure TBM450.FormShow(Sender: TObject);
begin
  edtFindBizName.Clear;
  dtpFromDate.SetFocus;
end;

procedure TBM450.grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3, 6, 7]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 5]) then hAlign := taRightJustify;
end;

procedure TBM450.grdFindRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdFind.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdFind.SetFocus;
end;

procedure TBM450.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 5]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..11]) then hAlign := taRightJustify;
end;

procedure TBM450.GridPrint1(xKind: integer);
var
  i, nBlank, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  xKind1 := ''; //--'견적일자 : ' + '         년      월     일';
  xKind2 := '납품일자 : ' + Copy(xDeliveryDate,1,4) + ' 년 ' + Copy(xDeliveryDate,5,2) + ' 월 ' + Copy(xDeliveryDate,7,2) + ' 일';
  xKind3 := '  ' + grdFind.Cells[1, grdFind.Row] + ' 貴中 ';
  xKind4 := '합계금액 : '
          + NumberToHangle(grdFind.Floats[4, grdFind.Row]) + ' 원     '
          + '(￦ ' + FormatFloat('#,##0',grdFind.Floats[4, grdFind.Row]) + ' 원)';

  xKind11 := cmbbxBranch.Text;
  SQLText := 'select * from branch where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      xKind11 := FieldByName('name').AsString;
      xKind12 := FieldByName('ceo').AsString;
      xKind13 := Copy(FieldByName('biz_no').AsString,1,3) + '-'
               + Copy(FieldByName('biz_no').AsString,4,2) + '-'
               + Copy(FieldByName('biz_no').AsString,6,5);
      xKind14 := FieldByName('addr').AsString;
      xKind15 := FieldByName('tel').AsString;
      xKind16 := FieldByName('fax').AsString;
    end else begin
      xKind12 := '';
      xKind13 := '';
      xKind14 := '';
      xKind15 := '';
      xKind16 := '';
    end;
  end;

  xHead1 := '도    서    명';
  xHead2 := '출 판 사';
  xHead3 := '저 자 명';
  xMessage1 := '';  //--'좋은 책과 문화인을 섬기는 (주)종로서적 대단히 감사합니다.';

  aPage := 0;
  PageQuty1 := 0;
  PageMoney1 := 0;
  SumQuty1 := 0;
  SumMoney1 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 27) + 1;
    //--SetLength(StringArray, 8, iRow);
    SetLength(StringArray, 8, iSumRow*27);
    SetLength(SummaryArray, 4, iSumRow);
    aSummary := 0;
    nBlank := 0;
    for i := 1 to iRow do begin
      Inc(nBlank);
      xSummaryCheck := 'N';
      aIndex := i - 1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[7, i];
      StringArray[5, aIndex] := Cells[4, i];
      StringArray[6, aIndex] := Cells[5, i];
      StringArray[7, aIndex] := Cells[9, i];

      PageQuty1 := PageQuty1 + Floats[7, i];
      PageMoney1 := PageMoney1 + Floats[9, i];
      SumQuty1 := SumQuty1 + Floats[7, i];
      SumMoney1 := SumMoney1 + Floats[9, i];
      if (i mod 27) = 0 then begin
        SummaryArray[0, aSummary] := PageQuty1;
        SummaryArray[1, aSummary] := PageMoney1;
        SummaryArray[2, aSummary] := SumQuty1;
        SummaryArray[3, aSummary] := SumMoney1;
        PageQuty1 := 0;
        PageMoney1 := 0;
        nBlank := 0;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    for i := 1 to 27-nBlank do begin
      Inc(aIndex);
      StringArray[0, aIndex] := '';
      StringArray[1, aIndex] := '';
      StringArray[2, aIndex] := '';
      StringArray[3, aIndex] := '';
      StringArray[4, aIndex] := '';
      StringArray[5, aIndex] := '';
      StringArray[6, aIndex] := '';
      StringArray[7, aIndex] := '';
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := PageQuty1;
      SummaryArray[1, aSummary] := PageMoney1;
      SummaryArray[2, aSummary] := SumQuty1;
      SummaryArray[3, aSummary] := SumMoney1;
    end;

    StringDS415_1.RangeEnd := reCount;
    StringDS415_1.RangeEndCount := iSumRow*27;  //--iRow;
    if xKind = 1 then begin
      Report415_1.ShowReport;
    end else if xKind = 2 then begin
      Report415_1.PrepareReport();
      Report415_1.Print;
    end;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM450.GridPrint2(xKind: integer);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdFind.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  sMoney1 := 0;
  sMoney2 := 0;
  sMoney3 := 0;

  with grdFind do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 25) + 1;
    SetLength(StringArray, 9, iRow);
    SetLength(SummaryArray, 3, iSumRow);
    aSummary := 0;
    for i := 1 to iRow do begin
      xSummaryCheck := 'N';
      aIndex := i - 1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[4, i];
      StringArray[5, aIndex] := Cells[5, i];
      StringArray[6, aIndex] := FormatFloat('#,##0', (Floats[4, i] - Floats[5, i]));
      StringArray[7, aIndex] := Cells[7, i];
      StringArray[8, aIndex] := Cells[8, i];

      sMoney1 := sMoney1 + Floats[4, i];
      sMoney2 := sMoney2 + Floats[5, i];
      sMoney3 := sMoney3 + (Floats[4, i] - Floats[5, i]);
      if (i mod 25) = 0 then begin
        SummaryArray[0, aSummary] := sMoney1;
        SummaryArray[1, aSummary] := sMoney2;
        SummaryArray[2, aSummary] := sMoney3;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sMoney1;
      SummaryArray[1, aSummary] := sMoney2;
      SummaryArray[2, aSummary] := sMoney3;
    end;

    StringDS450_2.RangeEnd := reCount;
    StringDS450_2.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report450_2.ShowReport;
    end else if xKind = 2 then begin
      Report450_2.PrepareReport();
      Report450_2.Print;
    end;
    StringArray := Nil;
  end;
  grdFind.SetFocus;
end;

procedure TBM450.Report415_1GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then Value := xKind1;
  if CompareText(VarName, 'kind2') = 0 then Value := xKind2;
  if CompareText(VarName, 'kind3') = 0 then Value := xKind3;
  if CompareText(VarName, 'kind4') = 0 then Value := xKind4;

  if CompareText(VarName, 'kind11') = 0 then Value := xKind11;
  if CompareText(VarName, 'kind12') = 0 then Value := xKind12;
  if CompareText(VarName, 'kind13') = 0 then Value := xKind13;
  if CompareText(VarName, 'kind14') = 0 then Value := xKind14;
  if CompareText(VarName, 'kind15') = 0 then Value := xKind15;
  if CompareText(VarName, 'kind16') = 0 then Value := xKind16;

  if CompareText(VarName, 'head1') = 0 then Value := xHead1;
  if CompareText(VarName, 'head2') = 0 then Value := xHead2;
  if CompareText(VarName, 'head3') = 0 then Value := xHead3;

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS415_1.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[1][StringDS415_1.RecNo];
  if CompareText(VarName, 'pname') = 0 then Value := StringArray[2][StringDS415_1.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS415_1.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[4][StringDS415_1.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[5][StringDS415_1.RecNo];
  if CompareText(VarName, 'rate') = 0 then Value := StringArray[6][StringDS415_1.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[7][StringDS415_1.RecNo];

  if CompareText(VarName, 'pagequty') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'pagemoney') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'sumquty') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'summoney') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
    Inc(aPage);
  end;

  if CompareText(VarName, 'message1') = 0 then Value := xMessage1;
end;

procedure TBM450.Report450_2GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then Value := '매입처명 : ' + edtFindBizName.Text;
  if CompareText(VarName, 'kind2') = 0 then Value := '조회일자 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branchname') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'printdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS450_2.RecNo];
  if CompareText(VarName, 'bname') = 0 then Value := StringArray[1][StringDS450_2.RecNo];
  if CompareText(VarName, 'date1') = 0 then Value := StringArray[2][StringDS450_2.RecNo];
  if CompareText(VarName, 'rate') = 0 then Value := StringArray[3][StringDS450_2.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[4][StringDS450_2.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[5][StringDS450_2.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[6][StringDS450_2.RecNo];
  if CompareText(VarName, 'estino') = 0 then Value := StringArray[7][StringDS450_2.RecNo];
  if CompareText(VarName, 'remark') = 0 then Value := StringArray[8][StringDS450_2.RecNo];

  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'smoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'smoney3') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
    Inc(aPage);
  end;
end;

procedure TBM450.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
