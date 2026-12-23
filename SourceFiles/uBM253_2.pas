unit uBM253_2;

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
  TBM253_2 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    DetailPanel: TLMDSimplePanel;
    Label44: TLabel;
    Label8: TLabel;
    grdDetail2: TAdvStringGrid;
    cmbbxOncate1: TComboBox;
    cmbbxOncate2: TComboBox;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report253_2: TfrxReport;
    StringDS253_2: TfrxUserDataSet;
    Label23: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report253_2GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure cmbbxBranchChange(Sender: TObject);
    procedure cmbbxOncate1Change(Sender: TObject);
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
    PublicBranchCode, PublicBookOrNot, PublicOncate1Code, PublicOncate2Code, PublicFromDate, PublicToDate : string;
  end;

var
  BM253_2: TBM253_2;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM253_2.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..9] then Format.Format := '#,##0';
end;

procedure TBM253_2.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1] then ExportCellAsString := True;
  if GridCol in [2..9] then ExportCellAsString := False;
end;

procedure TBM253_2.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM253_2.btnExcelClick(Sender: TObject);
begin
  if grdDetail2.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail2, AdvGridExcelIO1);
  grdDetail2.SetFocus;
end;

procedure TBM253_2.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date) + '0000';
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date) + '9999';

  if xFromDate > xToDate then begin
    Application.MessageBox('매입일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail2);
  try
    SQLText := 'select g.book_or_not, g.oncate1_code, g.oncate2_code, g.oncate3_code, o3.oncate3_name, '
             + '  sum(decode(bd.buydiv_flag, ''1'', buy_ea, 0)) as buy_ea1, '
             + '  sum(decode(bd.buydiv_flag, ''1'', buy_money, 0)) as buy_money1, '
             + '  sum(decode(bd.buydiv_flag, ''2'', buy_ea, 0)) as buy_ea2, '
             + '  sum(decode(bd.buydiv_flag, ''2'', buy_money, 0)) as buy_money2, '
             + '  sum(decode(bd.buydiv_flag, ''3'', buy_ea, 0)) as buy_ea3, '
             + '  sum(decode(bd.buydiv_flag, ''3'', buy_money, 0)) as buy_money3 '
             + 'from buy b, buyde bd, goods g, onlinecategory3 o3 '
             + 'where b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and b.buy_no between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and g.book_or_not = ''' + PublicBookOrNot + ''' '
             + '  and g.oncate1_code = ' + IntToStr(Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])) + ' '
             + '  and g.oncate2_code = ' + IntToStr(Integer(cmbbxOncate2.Items.Objects[cmbbxOncate2.ItemIndex])) + ' '
             + '  and b.branchcode = bd.branchcode '
             + '  and b.buy_no = bd.buy_no '
             + '  and bd.goodscode = g.goodscode '
             + '  and g.book_or_not = o3.book_or_not '
             + '  and g.oncate1_code = o3.oncate1_code '
             + '  and g.oncate2_code = o3.oncate2_code '
             + '  and g.oncate3_code = o3.oncate3_code '
             + 'group by g.book_or_not, g.oncate1_code, g.oncate2_code, g.oncate3_code, o3.oncate3_name '
             + 'order by g.oncate3_code ';
    with dm1.OraQuery8, grdDetail2 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('매입자료가 없습니다.', '확인', MB_OK);
        dtpFromDate.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount+3;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := IntToStr(i);
          Cells[1, i+1] := FieldByName('oncate3_name').AsString;
          Floats[2,i+1] := FieldByName('buy_ea1').AsCurrency;
          Floats[3,i+1] := FieldByName('buy_money1').AsCurrency;
          Floats[4,i+1] := FieldByName('buy_ea2').AsCurrency;
          Floats[5,i+1] := FieldByName('buy_money2').AsCurrency;
          Floats[6,i+1] := FieldByName('buy_ea3').AsCurrency;
          Floats[7,i+1] := FieldByName('buy_money3').AsCurrency;
          Floats[8,i+1] := Floats[2, i+1] + Floats[4, i+1] + Floats[6, i+1];
          Floats[9,i+1] := Floats[3, i+1] + Floats[5, i+1] + Floats[7, i+1];
          Next;
        end;
        EndUpdate;
        Cells[0, RowCount-1] := '';
        Cells[1, RowCount-1] := '합  계';
        Floats[2,RowCount-1] := ColumnSum(2, 2, RowCount-2);
        Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-2);
        Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
        Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
        Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdDetail2.Row := 2;
    grdDetail2.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM253_2.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail2.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  sum_ea1 := 0;   sum_money1 := 0;
  tot_ea1 := 0;   tot_money1 := 0;
  sum_ea2 := 0;   sum_money2 := 0;
  tot_ea2 := 0;   tot_money2 := 0;
  sum_ea3 := 0;   sum_money3 := 0;
  tot_ea3 := 0;   tot_money3 := 0;

  with grdDetail2 do begin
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

    StringDS253_2.RangeEnd := reCount;
    StringDS253_2.RangeEndCount := iRow;
    Report253_2.ShowReport;
    //--Report253_2.PrepareReport();
    //--Report253_2.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail2.SetFocus;
end;

procedure TBM253_2.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail2.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  sum_ea1 := 0;   sum_money1 := 0;
  tot_ea1 := 0;   tot_money1 := 0;
  sum_ea2 := 0;   sum_money2 := 0;
  tot_ea2 := 0;   tot_money2 := 0;
  sum_ea3 := 0;   sum_money3 := 0;
  tot_ea3 := 0;   tot_money3 := 0;

  with grdDetail2 do begin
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

    StringDS253_2.RangeEnd := reCount;
    StringDS253_2.RangeEndCount := iRow;
    //--Report253_2.ShowReport;
    Report253_2.PrepareReport();
    Report253_2.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail2.SetFocus;
end;

procedure TBM253_2.cmbbxBranchChange(Sender: TObject);
begin
  GridClear(grdDetail2);
end;

procedure TBM253_2.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM253_2.cmbbxOncate1Change(Sender: TObject);
var
  i : integer;
begin
  GridClear(grdDetail2);
  SQLText := 'select * from onlinecategory2 '
           + 'where book_or_not = ''' + PublicBookOrNot + ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])) + ' '
           + 'order by oncate2_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOncate2.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').AsInteger));
      Next;
    end;
    cmbbxOncate2.ItemIndex := 0;
  end;
end;

procedure TBM253_2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM253_2.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdDetail2 do begin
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

  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + PublicBookOrNot + ''' '
           + 'order by oncate1_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOncate1.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxOncate1.Items.AddObject(FieldByName('oncate1_name').AsString, TObject(FieldByName('oncate1_code').AsInteger));
      Next;
    end;
    cmbbxOncate1.ItemIndex := 0;
  end;

  SQLText := 'select * from onlinecategory2 where book_or_not = ''0'' and oncate1_code = 0 order by oncate2_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOncate2.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').AsInteger));
      Next;
    end;
    cmbbxOncate2.ItemIndex := 0;
  end;
end;

procedure TBM253_2.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM253_2.FormShow(Sender: TObject);
var
  i, nIndex : integer;
begin
  if Length(Trim(PublicOncate1Code)) <> 0 then begin
    nIndex := 0;
    for i := 0 to cmbbxBranch.Items.Count-1 do begin
      if IntToStr(Integer(cmbbxBranch.Items.Objects[i])) = PublicBranchCode then nIndex := i;
    end;
    cmbbxBranch.ItemIndex := nIndex;
    nIndex := 0;
    SQLText := 'select * from onlinecategory1 '
             + 'where book_or_not = ''' + PublicBookOrNot + ''' '
             + 'order by oncate1_code ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxOncate1.Clear;
      for i := 0 to RecordCount-1 do begin
        cmbbxOncate1.Items.AddObject(FieldByName('oncate1_name').AsString, TObject(FieldByName('oncate1_code').AsInteger));
        if IntToStr(Integer(cmbbxOncate1.Items.Objects[i])) = PublicOncate1Code then nIndex := i;
        Next;
      end;
      cmbbxOncate1.ItemIndex := nIndex;
    end;
    nIndex := 0;
    SQLText := 'select * from onlinecategory2 '
             + 'where book_or_not = ''' + PublicBookOrNot + ''' '
             + '  and oncate1_code = ' + PublicOncate1Code + ' '
             + 'order by oncate2_code ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxOncate2.Clear;
      for i := 0 to RecordCount-1 do begin
        cmbbxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').AsInteger));
        if IntToStr(Integer(cmbbxOncate2.Items.Objects[i])) = PublicOncate2Code then nIndex := i;
        Next;
      end;
      cmbbxOncate2.ItemIndex := nIndex;
    end;

    dtpFromDate.Date := StrToDate(PublicFromDate);
    dtpToDate.Date := StrToDate(PublicToDate);
    btnFind.OnClick(Self);
  end else begin
    dtpFromDate.Date := Now();
    dtpToDate.Date := Now();
    dtpFromDate.SetFocus;
  end;
end;

procedure TBM253_2.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..9]) then HAlign := taRightJustify;
end;

procedure TBM253_2.Report253_2GetValue(const VarName: string;
  var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then Value := '분류명 : ' + Trim(cmbbxOncate1.Text) + '  ->  ' + cmbbxOncate2.Text;
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS253_2.RecNo];
  if CompareText(VarName, 'oncate3_name') = 0 then Value := StringArray[1][StringDS253_2.RecNo];
  if CompareText(VarName, 'ea1') = 0 then Value := StringArray[2][StringDS253_2.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[3][StringDS253_2.RecNo];
  if CompareText(VarName, 'ea2') = 0 then Value := StringArray[4][StringDS253_2.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[5][StringDS253_2.RecNo];
  if CompareText(VarName, 'ea3') = 0 then Value := StringArray[6][StringDS253_2.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[7][StringDS253_2.RecNo];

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
