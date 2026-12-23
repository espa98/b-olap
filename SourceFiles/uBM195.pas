unit uBM195;

interface

uses
  GUnit,  tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass;

type
  TBM195 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    DetailPanel: TPanel;
    Label3: TLabel;
    grdDetail1: TAdvStringGrid;
    Label4: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    dtpFromDate: TDateTimePicker;
    Label35: TLabel;
    dtpToDate: TDateTimePicker;
    Label9: TLabel;
    btnFind: TLMDButton;
    Label8: TLabel;
    cmbbxMoney: TComboBox;
    edtFindPrice: TEdit;
    Label6: TLabel;
    cmbbxKind: TComboBox;
    Report195: TfrxReport;
    StringDS195: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    btnDetail: TLMDButton;
    Label2: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindPriceExit(Sender: TObject);
    procedure grdDetail1DblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnDetailClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report195GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    xBranchName : string;
    StringArray : array of array of string;
    smoney1, smoney2, smoney3, smoney4, smoney5 : Currency;
    SummaryArray : array of array of Currency;
    aPage : integer;
  public
    { Public declarations }
  end;

var
  BM195: TBM195;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM191;

procedure TBM195.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..8] then Format.Format := '#,##0';
end;

procedure TBM195.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 9, 10] then ExportCellAsString := True;
  if GridCol in [4..8] then ExportCellAsString := False;
end;

procedure TBM195.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM195.btnDetailClick(Sender: TObject);
begin
  grdDetail1.OnDblClickCell(Sender, grdDetail1.Row, grdDetail1.Col);
end;

procedure TBM195.btnExcelClick(Sender: TObject);
begin
  if grdDetail1.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail1, AdvGridExcelIO1);
  grdDetail1.SetFocus;
end;

procedure TBM195.btnFindClick(Sender: TObject);
var
  i, nRowCount, mRowCount : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crsqlwait;
  GridClear(grdDetail1);

  SQLText := 'select name, mem_no, div, tel, hp, point, '
           + '  dc_money1, dc_money2, point_money0, point_money1, point_money2, '
           + '  point_money4, point_money9 '
           + 'from '
           + '( '
           + 'select m.name, m.mem_no, m.div, m.tel, m.hp, m.point, '
           + '  sum(s.dc_money1) as dc_money1, sum(s.dc_money2) as dc_money2, '
           + '  sum(s.point_money0) as point_money0, sum(s.point_money1) as point_money1, '
           + '  sum(s.point_money2) as point_money2, sum(s.point_money4) as point_money4, '
           + '  sum(s.point_money9) as point_money9 '
           + 'from membermanage m, '
           + ' (select mem_no, 0 as dc_money1, 0 as dc_money2, '
           + '    nvl(decode(save_or_use,''0'',lay),0) as point_money0, nvl(decode(save_or_use,''1'',lay),0) as point_money1, '
           + '    nvl(decode(save_or_use,''2'',lay),0) as point_money2, nvl(decode(save_or_use,''4'',lay),0) as point_money4, '
           + '    nvl(decode(save_or_use,''9'',lay),0) as point_money9 '
           + '  from (select * from accumulation union all select * from taccumulation) '
           + ' union all '
           + '   select mem_no, dc_money as dc_money1, 0 as dc_money2, '
           + '     0 as point_money0, 0 as point_money1, 0 as point_money2, 0 as point_money4, 0 as point_money9 '
           + '   from (select * from sale union all select * from tsale) '
           + '   where cancel_flag = ''0'' '
           + '     and mem_no is not null '
           + '  union all '
           + '   select mem_no, 0 as dc_money1, dc_money as dc_money2, '
           + '     0 as point_money0, 0 as point_money1, 0 as point_money2, 0 as point_money4, 0 as point_money9 '
           + '   from (select * from sale union all select * from tsale) '
           + '   where sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '     and cancel_flag = ''0'' '
           + '     and mem_no is not null '
           + ' ) s '
           + 'where m.mem_no = s.mem_no '
           + 'group by m.name, m.mem_no, m.div, m.tel, m.hp, m.point '
           + ') ';
  case cmbbxMoney.ItemIndex of
    0 : SQLText := SQLText + 'where point >= ' + Remove_Comma(edtFindPrice.Text) + ' ';
    1 : SQLText := SQLText + 'where point_money1 >= ' + Remove_Comma(edtFindPrice.Text) + ' ';
    2 : SQLText := SQLText + 'where dc_money1 >= ' + Remove_Comma(edtFindPrice.Text) + ' ';
    3 : SQLText := SQLText + 'where cdc_money2 >= ' + Remove_Comma(edtFindPrice.Text) + ' ';
  end;
  case cmbbxKind.ItemIndex of
    1 : SQLText := SQLText + '  and div = ''2'' ';
    2 : SQLText := SQLText + '  and div = ''1'' ';
    3 : SQLText := SQLText + '  and div = ''0'' ';
  end;

  case cmbbxMoney.ItemIndex of
    0 : SQLText := SQLText + 'order by point desc, name, mem_no ';
    1 : SQLText := SQLText + 'order by point_money desc, name, mem_no ';
    2 : SQLText := SQLText + 'order by dc_money desc, name, mem_no ';
    3 : SQLText := SQLText + 'order by cdc_money desc, name, mem_no ';
  end;
  with dm1.OraQuery5, grdDetail1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := fieldbyname('name').asstring;
        Cells[2, i] := fieldbyname('mem_no').asstring;
        if fieldbyname('div').asstring = '2' then begin
          Cells[3,i] := '플래티넘';
        end else if fieldbyname('div').asstring = '1' then begin
          Cells[3,i] := '프라임';
        end else begin
          Cells[3,i] := '패밀리';
        end;
        Floats[4,i] := fieldbyname('point').AsCurrency;
        Floats[5,i] := fieldbyname('dc_money2').AsCurrency;
        Floats[6,i] := fieldbyname('dc_money1').AsCurrency;
        Floats[7,i] := fieldbyname('point_money0').AsCurrency
                     + fieldbyname('point_money2').AsCurrency
                     + fieldbyname('point_money4').AsCurrency
                     + fieldbyname('point_money9').AsCurrency;
        Floats[8,i] := fieldbyname('point_money1').AsCurrency;
        Cells[9, i] := fieldbyname('tel').AsString;
        Cells[10,i] := fieldbyname('hp').AsString;
        Next;
      end;
      EndUpdate;
      Cells[1,RowCount-1] := '합     계';
      Floats[4, RowCount-1] := ColumnSum(4, 1, RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 1, RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
      FloatingFooter.Invalidate;

      Row := 1;
      SetFocus;
    end else begin
      GridClear(grdDetail1);
      RowCount := 3;
      Application.MessageBox('자료가 없습니다.', ddinformation, mb_ok);
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM195.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail1.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  smoney1 := 0;
  smoney2 := 0;
  smoney3 := 0;
  smoney4 := 0;
  smoney5 := 0;
  with grdDetail1 do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 11, iRow);
    SetLength(SummaryArray, 5, iSumRow);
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

      smoney1 := smoney1 + Floats[4, i];
      smoney2 := smoney2 + Floats[5, i];
      smoney3 := smoney3 + Floats[6, i];
      smoney4 := smoney4 + Floats[7, i];
      smoney5 := smoney5 + Floats[8, i];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        SummaryArray[1, aSummary] := smoney2;
        SummaryArray[2, aSummary] := smoney3;
        SummaryArray[3, aSummary] := smoney4;
        SummaryArray[4, aSummary] := smoney5;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := smoney1;
      SummaryArray[1, aSummary] := smoney2;
      SummaryArray[2, aSummary] := smoney3;
      SummaryArray[3, aSummary] := smoney4;
      SummaryArray[4, aSummary] := smoney5;
    end;

    StringDS195.RangeEnd := reCount;
    StringDS195.RangeEndCount := iRow;
    Report195.ShowReport;
    //--Report195.PrepareReport();
    //--Report195.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail1.SetFocus;
end;

procedure TBM195.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail1.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  smoney1 := 0;
  smoney2 := 0;
  smoney3 := 0;
  smoney4 := 0;
  smoney5 := 0;
  with grdDetail1 do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 11, iRow);
    SetLength(SummaryArray, 5, iSumRow);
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

      smoney1 := smoney1 + Floats[4, i];
      smoney2 := smoney2 + Floats[5, i];
      smoney3 := smoney3 + Floats[6, i];
      smoney4 := smoney4 + Floats[7, i];
      smoney5 := smoney5 + Floats[8, i];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        SummaryArray[1, aSummary] := smoney2;
        SummaryArray[2, aSummary] := smoney3;
        SummaryArray[3, aSummary] := smoney4;
        SummaryArray[4, aSummary] := smoney5;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := smoney1;
      SummaryArray[1, aSummary] := smoney2;
      SummaryArray[2, aSummary] := smoney3;
      SummaryArray[3, aSummary] := smoney4;
      SummaryArray[4, aSummary] := smoney5;
    end;

    StringDS195.RangeEnd := reCount;
    StringDS195.RangeEndCount := iRow;
    //--Report195.ShowReport;
    Report195.PrepareReport();
    Report195.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail1.SetFocus;
end;

procedure TBM195.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM195.edtFindPriceExit(Sender: TObject);
begin
  if Length(Trim(edtFindPrice.Text)) = 0 then edtFindPrice.Text := '0';
  edtFindPrice.Text := Add_Comma(Remove_Comma(edtFindPrice.Text));
end;

procedure TBM195.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM195.FormCreate(Sender: TObject);
begin
  grdDetail1.HideColumns(11, 16);
end;

procedure TBM195.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM195.FormShow(Sender: TObject);
begin
  cmbbxKind.ItemIndex := 0;
  cmbbxMoney.ItemIndex := 0;
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  dtpFromDate.SetFocus;
end;

procedure TBM195.grdDetail1DblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdDetail1.Row := ARow;
  BM191 := TBM191.Create(Self);
  try
    BM191.FormStyle := fsNormal;
    BM191.Visible := False;
    BM191.PublicMemberName := grdDetail1.Cells[1, ARow];
    BM191.PublicMemberCode := grdDetail1.Cells[2, ARow];
    BM191.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM191.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM191.ShowModal;
  finally
    BM191.Free;
  end;
end;

procedure TBM195.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2, 3, 9, 10]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4..8]) then HAlign := taRightJustify;
  if (ARow = grdDetail1.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM195.Report195GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then  Value := '조    건 : ' + xBranchName;
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + cmbbxKind.Text + '   '
                                                    + cmbbxMoney.Text + ' ' + edtFindPrice.Text + '원 이상   '
                                                    + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := MainForm.UserBranchName;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS195.RecNo];
  if CompareText(VarName, 'name') = 0 then Value := StringArray[1][StringDS195.RecNo];
  if CompareText(VarName, 'mem_no') = 0 then Value := StringArray[2][StringDS195.RecNo];
  if CompareText(VarName, 'gubun') = 0 then Value := StringArray[3][StringDS195.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[4][StringDS195.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[5][StringDS195.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[6][StringDS195.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[7][StringDS195.RecNo];
  if CompareText(VarName, 'money5') = 0 then Value := StringArray[8][StringDS195.RecNo];
  if CompareText(VarName, 'tel') = 0 then Value := StringArray[9][StringDS195.RecNo];
  if CompareText(VarName, 'hp') = 0 then Value := StringArray[10][StringDS195.RecNo];

  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'smoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'smoney3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'smoney4') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'smoney5') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[4][aPage]));
    Inc(aPage);
  end;
end;

end.
