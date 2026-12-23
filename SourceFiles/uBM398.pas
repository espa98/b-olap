unit uBM398;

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
  TBM398 = class(TForm)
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
    Label44: TLabel;
    Label34: TLabel;
    edtFindPubName: TEdit;
    Label2: TLabel;
    grdDetail2: TAdvStringGrid;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    edtFindPubCode: TEdit;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    edtFromDate: TEdit;
    edtToDate: TEdit;
    Report398: TfrxReport;
    StringDS398: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report398GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    sum_ea, sum_money, tot_ea, tot_money : Currency;
    aPage : integer;
  public
    PublicPubCode, PublicPubName, PublicFromDate, PublicToDate : string;
    { Public declarations }
  end;

var
  BM398: TBM398;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM398.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 7..17] then Format.Format := '#,##0';
end;

procedure TBM398.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 5, 6] then ExportCellAsString := True;
  if GridCol in [4, 7..17] then ExportCellAsString := False;
end;

procedure TBM398.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM398.btnExcelClick(Sender: TObject);
begin
  if grdDetail2.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail2, AdvGridExcelIO1);
  grdDetail2.SetFocus;
end;

procedure TBM398.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := StringReplace(edtFromDate.Text,'-','',[rfReplaceAll]);
  xToDate := StringReplace(edtToDate.Text,'-','',[rfReplaceAll]);

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail2);
  try
    SQLText := 'select r.name as goodsname, p.name as pubname, r.writer, r.price, r.goodscode, r.buydiv_flag, '
             + '  decode(r.buydiv_flag, ''1'', ''위탁'', ''2'', ''매절'', ''현매'') as buydiv_text, r.buy_rate, r.return_cost, '
             + '  sum(r.return_ea201) as return_ea201, sum(r.return_ea202) as return_ea202, sum(r.return_ea203) as return_ea203, sum(r.return_ea204) as return_ea204, '
             + '  sum(r.return_ea206) as return_ea206, sum(r.return_ea207) as return_ea207, sum(r.return_ea208) as return_ea208, sum(r.return_ea209) as return_ea209, '
             + '  sum(r.return_ea210) as return_ea210 '
             + 'from pub p, '
             + '    (select g.name, g.writer, g.price, g.pubcode, rd.goodscode, rd.buydiv_flag, rd.buy_rate, rd.return_cost, '
             + '       rd.return_ea as return_ea201, 0 as return_ea202, 0 as return_ea203, 0 as return_ea204, '
             + '       0 as return_ea206, 0 as return_ea207, 0 as return_ea208, 0 as return_ea209, 0 as return_ea210 '
             + '     from return r, returnde rd, goods g '
             + '     where r.branchcode = ''201'' '
             + '       and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '       and g.pubcode = ''' + edtFindPubCode.Text + ''' '
             + '       and r.decision_flag = ''1'' '
             + '       and r.branchcode = rd.branchcode '
             + '       and r.return_no = rd.return_no '
             + '       and rd.goodscode = g.goodscode '
             + '    union all '
             + '     select g.name, g.writer, g.price, g.pubcode, rd.goodscode, rd.buydiv_flag, rd.buy_rate, rd.return_cost, '
             + '       0 as return_ea201, rd.return_ea as return_ea202, 0 as return_ea203, 0 as return_ea204, '
             + '       0 as return_ea206, 0 as return_ea207, 0 as return_ea208, 0 as return_ea209, 0 as return_ea210 '
             + '     from return r, returnde rd, goods g '
             + '     where r.branchcode = ''202'' '
             + '       and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '       and g.pubcode = ''' + edtFindPubCode.Text + ''' '
             + '       and r.decision_flag = ''1'' '
             + '       and r.branchcode = rd.branchcode '
             + '       and r.return_no = rd.return_no '
             + '       and rd.goodscode = g.goodscode '
             + '    union all '
             + '     select g.name, g.writer, g.price, g.pubcode, rd.goodscode, rd.buydiv_flag, rd.buy_rate, rd.return_cost, '
             + '       0 as return_ea201, 0 as return_ea202, rd.return_ea as return_ea203, 0 as return_ea204, '
             + '       0 as return_ea206, 0 as return_ea207, 0 as return_ea208, 0 as return_ea209, 0 as return_ea210 '
             + '     from return r, returnde rd, goods g '
             + '     where r.branchcode = ''203'' '
             + '       and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '       and g.pubcode = ''' + edtFindPubCode.Text + ''' '
             + '       and r.decision_flag = ''1'' '
             + '       and r.branchcode = rd.branchcode '
             + '       and r.return_no = rd.return_no '
             + '       and rd.goodscode = g.goodscode '
             + '    union all '
             + '     select g.name, g.writer, g.price, g.pubcode, rd.goodscode, rd.buydiv_flag, rd.buy_rate, rd.return_cost, '
             + '       0 as return_ea201, 0 as return_ea202, 0 as return_ea203, rd.return_ea as return_ea204, '
             + '       0 as return_ea206, 0 as return_ea207, 0 as return_ea208, 0 as return_ea209, 0 as return_ea210 '
             + '     from return r, returnde rd, goods g '
             + '     where r.branchcode = ''204'' '
             + '       and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '       and g.pubcode = ''' + edtFindPubCode.Text + ''' '
             + '       and r.decision_flag = ''1'' '
             + '       and r.branchcode = rd.branchcode '
             + '       and r.return_no = rd.return_no '
             + '       and rd.goodscode = g.goodscode '
             + '    union all '
             + '     select g.name, g.writer, g.price, g.pubcode, rd.goodscode, rd.buydiv_flag, rd.buy_rate, rd.return_cost, '
             + '       0 as return_ea201, 0 as return_ea202, 0 as return_ea203, 0 as return_ea204, '
             + '       rd.return_ea as return_ea206, 0 as return_ea207, 0 as return_ea208, 0 as return_ea209, 0 as return_ea210 '
             + '     from return r, returnde rd, goods g '
             + '     where r.branchcode = ''206'' '
             + '       and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '       and g.pubcode = ''' + edtFindPubCode.Text + ''' '
             + '       and r.decision_flag = ''1'' '
             + '       and r.branchcode = rd.branchcode '
             + '       and r.return_no = rd.return_no '
             + '       and rd.goodscode = g.goodscode '
             + '    union all '
             + '      select g.name, g.writer, g.price, g.pubcode, rd.goodscode, rd.buydiv_flag, rd.buy_rate, rd.return_cost, '
             + '       0 as return_ea201, 0 as return_ea202, 0 as return_ea203, 0 as return_ea204, '
             + '       0 as return_ea206, rd.return_ea as return_ea207, 0 as return_ea208, 0 as return_ea209, 0 as return_ea210 '
             + '     from return r, returnde rd, goods g '
             + '     where r.branchcode = ''207'' '
             + '       and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '       and g.pubcode = ''' + edtFindPubCode.Text + ''' '
             + '       and r.decision_flag = ''1'' '
             + '       and r.branchcode = rd.branchcode '
             + '       and r.return_no = rd.return_no '
             + '       and rd.goodscode = g.goodscode '
             + '     union all '
             + '      select g.name, g.writer, g.price, g.pubcode, rd.goodscode, rd.buydiv_flag, rd.buy_rate, rd.return_cost, '
             + '       0 as return_ea201, 0 as return_ea202, 0 as return_ea203, 0 as return_ea204, '
             + '       0 as return_ea206, 0 as return_ea207, rd.return_ea as return_ea208, 0 as return_ea209, 0 as return_ea210 '
             + '     from return r, returnde rd, goods g '
             + '     where r.branchcode = ''208'' '
             + '       and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '       and g.pubcode = ''' + edtFindPubCode.Text + ''' '
             + '       and r.decision_flag = ''1'' '
             + '       and r.branchcode = rd.branchcode '
             + '       and r.return_no = rd.return_no '
             + '       and rd.goodscode = g.goodscode '
             + '     union all '
             + '      select g.name, g.writer, g.price, g.pubcode, rd.goodscode, rd.buydiv_flag, rd.buy_rate, rd.return_cost, '
             + '       0 as return_ea201, 0 as return_ea202, 0 as return_ea203, 0 as return_ea204, '
             + '       0 as return_ea206, 0 as return_ea207, 0 as return_ea208, rd.return_ea as return_ea209, 0 as return_ea210 '
             + '     from return r, returnde rd, goods g '
             + '     where r.branchcode = ''209'' '
             + '       and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '       and g.pubcode = ''' + edtFindPubCode.Text + ''' '
             + '       and r.decision_flag = ''1'' '
             + '       and r.branchcode = rd.branchcode '
             + '       and r.return_no = rd.return_no '
             + '       and rd.goodscode = g.goodscode '
             + '     union all '
             + '      select g.name, g.writer, g.price, g.pubcode, rd.goodscode, rd.buydiv_flag, rd.buy_rate, rd.return_cost, '
             + '       0 as return_ea201, 0 as return_ea202, 0 as return_ea203, 0 as return_ea204, '
             + '       0 as return_ea206, 0 as return_ea207, 0 as return_ea208, 0 as return_ea209, rd.return_ea as return_ea210 '
             + '     from return r, returnde rd, goods g '
             + '     where r.branchcode = ''290'' '
             + '       and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '       and g.pubcode = ''' + edtFindPubCode.Text + ''' '
             + '       and r.decision_flag = ''1'' '
             + '       and r.branchcode = rd.branchcode '
             + '       and r.return_no = rd.return_no '
             + '       and rd.goodscode = g.goodscode '
             + '    ) r '
             + 'where r.pubcode = p.pubcode '
             + 'group by r.name, p.name, r.writer, r.price, r.goodscode, r.buydiv_flag, r.buy_rate, r.return_cost '
             + 'order by goodsname, pubname, r.writer, r.price, r.buydiv_flag, r.buy_rate ';
    with dm1.OraQuery8, grdDetail2 do begin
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
          Cells[0,  i] := IntToStr(i-1);
          Cells[1,  i] := FieldByName('goodsname').AsString;
          Cells[2,  i] := FieldByName('pubname').AsString;
          Cells[3,  i] := FieldByName('writer').AsString;
          Floats[4, i] := FieldByName('price').AsCurrency;
          Cells[5,  i] := FieldByName('buydiv_text').AsString;
          Floats[6, i] := FieldByName('buy_rate').AsCurrency;
          Floats[7, i] := FieldByName('return_cost').AsCurrency;

          Floats[8, i] := FieldByName('return_ea201').AsCurrency;
          Floats[9, i] := FieldByName('return_ea202').AsCurrency;
          Floats[10,i] := FieldByName('return_ea203').AsCurrency;
          Floats[11,i] := FieldByName('return_ea204').AsCurrency;
          Floats[12,i] := FieldByName('return_ea206').AsCurrency;
          Floats[13,i] := FieldByName('return_ea207').AsCurrency;
          Floats[14,i] := FieldByName('return_ea208').AsCurrency;
          Floats[15,i] := FieldByName('return_ea209').AsCurrency;
          Floats[16,i] := FieldByName('return_ea210').AsCurrency;
          Floats[17,i] := Floats[8, i] + Floats[9, i] + Floats[10, i]
                        + Floats[11, i] + Floats[12, i] + Floats[13, i]
                        + Floats[14, i] + Floats[15, i] + Floats[16, i];
          Next;
        end;
        EndUpdate;
        Cells[0,  RowCount-1] := '';
        Cells[1,  RowCount-1] := '합     계';
        Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
        Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
        Floats[10,RowCount-1] := ColumnSum(10,1, RowCount-2);
        Floats[11,RowCount-1] := ColumnSum(11,1, RowCount-2);
        Floats[12,RowCount-1] := ColumnSum(12,1, RowCount-2);
        Floats[13,RowCount-1] := ColumnSum(13,1, RowCount-2);
        Floats[14,RowCount-1] := ColumnSum(14,1, RowCount-2);
        Floats[15,RowCount-1] := ColumnSum(15,1, RowCount-2);
        Floats[16,RowCount-1] := ColumnSum(16,1, RowCount-2);
        Floats[17,RowCount-1] := ColumnSum(17,1, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdDetail2.Row := 1;
    grdDetail2.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM398.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail2.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  sum_ea := 0;   sum_money := 0;
  tot_ea := 0;   tot_money := 0;

  with grdDetail2 do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 10, iRow);
    SetLength(SummaryArray, 4, iSumRow);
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

      sum_ea := sum_ea + Floats[8, i];
      tot_ea := tot_ea + Floats[8, i];
      sum_money := sum_money + Floats[9, i];
      tot_money := tot_money + Floats[9, i];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := sum_ea;
        SummaryArray[1, aSummary] := sum_money;
        SummaryArray[2, aSummary] := tot_ea;
        SummaryArray[3, aSummary] := tot_money;
        sum_ea := 0;
        sum_money := 0;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sum_ea;
      SummaryArray[1, aSummary] := sum_money;
      SummaryArray[2, aSummary] := tot_ea;
      SummaryArray[3, aSummary] := tot_money;
    end;

    StringDS398.RangeEnd := reCount;
    StringDS398.RangeEndCount := iRow;
    Report398.ShowReport;
    //--Report398.PrepareReport();
    //--Report398.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail2.SetFocus;
end;

procedure TBM398.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail2.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  sum_ea := 0;   sum_money := 0;
  tot_ea := 0;   tot_money := 0;

  with grdDetail2 do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 10, iRow);
    SetLength(SummaryArray, 4, iSumRow);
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

      sum_ea := sum_ea + Floats[8, i];
      tot_ea := tot_ea + Floats[8, i];
      sum_money := sum_money + Floats[9, i];
      tot_money := tot_money + Floats[9, i];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := sum_ea;
        SummaryArray[1, aSummary] := sum_money;
        SummaryArray[2, aSummary] := tot_ea;
        SummaryArray[3, aSummary] := tot_money;
        sum_ea := 0;
        sum_money := 0;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sum_ea;
      SummaryArray[1, aSummary] := sum_money;
      SummaryArray[2, aSummary] := tot_ea;
      SummaryArray[3, aSummary] := tot_money;
    end;

    StringDS398.RangeEnd := reCount;
    StringDS398.RangeEndCount := iRow;
    //--Report398.ShowReport;
    Report398.PrepareReport();
    Report398.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail2.SetFocus;
end;

procedure TBM398.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM398.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM398.FormCreate(Sender: TObject);
var
  i : integer;
begin
  with grdDetail2 do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0..7]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(8, 0, 10, 1);
    Cells[8,  1] := '종로점';
    Cells[9,  1] := '울산점';
    Cells[10, 1] := '청라점';
    Cells[11, 1] := '용인점';
    Cells[12, 1] := '미사점';
    Cells[13, 1] := '다산점';
    Cells[14, 1] := '달성점';
    Cells[15, 1] := '강남점';
    Cells[16, 1] := '온라인';
    Cells[17, 1] := '합  계';
  end;
end;

procedure TBM398.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM398.FormShow(Sender: TObject);
begin
  if Length(Trim(PublicPubCode)) <> 0 then begin
    edtFindPubName.Text := PublicPubName;
    edtFindPubCode.Text := PublicPubCode;
    edtFromDate.Text := PublicFromDate;
    edtToDate.Text := PublicToDate;
    btnFind.OnClick(Self);
  end else begin
    edtFindPubName.Clear;
    edtFindPubCode.Clear;
    edtFromDate.Clear;
    edtToDate.Clear;
    edtFindPubName.SetFocus;
  end;
end;

procedure TBM398.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 5, 6]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4, 7..17]) then HAlign := taRightJustify;
end;

procedure TBM398.Report398GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then  Value := '출판사명 : ' + edtFindPubName.Text;
  if CompareText(VarName, 'kind2') = 0 then  Value := '매입일자 : ' + edtFromDate.Text + ' -> ' + edtToDate.Text;
  if CompareText(VarName, 'branch') = 0 then  Value := '';
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS398.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[1][StringDS398.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[2][StringDS398.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS398.RecNo];
  if CompareText(VarName, 'div') = 0 then Value := StringArray[4][StringDS398.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[5][StringDS398.RecNo];
  if CompareText(VarName, 'rate') = 0 then Value := StringArray[6][StringDS398.RecNo];
  if CompareText(VarName, 'cost') = 0 then Value := StringArray[7][StringDS398.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[8][StringDS398.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[9][StringDS398.RecNo];

  if CompareText(VarName, 'sumea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'summoney') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'totea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'totmoney') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
    Inc(aPage);
  end;
end;

end.
