unit uBM194;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, Vcl.Samples.Spin,
  tmsAdvGridExcel, frxClass;

type
  TBM194 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    DetailPanel: TPanel;
    Label3: TLabel;
    grdDetail1: TAdvStringGrid;
    Label2: TLabel;
    Label4: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    btnFind: TLMDButton;
    lblMessage: TLabel;
    Label6: TLabel;
    edtSpinYear: TSpinEdit;
    Label10: TLabel;
    Report194: TfrxReport;
    StringDS194: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    Label11: TLabel;
    cmbbxSelectBranch: TComboBox;
    grdDetail2: TAdvStringGrid;
    btnExcelDetail: TLMDButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure grdDetail1GetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure grdDetail1RowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnCloseClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetail1GetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdDetail2GetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report194GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure btnExcelDetailClick(Sender: TObject);
  private
    { Private declarations }
    xBranchStr, xBranchName : string;
    StringArray : array of array of string;
    smem1, smem2, smem3, smem4 : Currency;
    smoney1, smoney2, smoney3, smoney4 : Currency;
    sper1, sper2, spoint1, spoint2 : Currency;
    SummaryArray : array of array of Currency;
    aPage : integer;
  public
    { Public declarations }
  end;

var
  BM194: TBM194;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM194.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..5, 7..11, 13, 14] then Format.Format := '#,##0';
  if GridCol in [6, 12] then Format.Format := '#0.00';
end;

procedure TBM194.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..14] then ExportCellAsString := False;
end;

procedure TBM194.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM194.btnExcelClick(Sender: TObject);
begin
  if grdDetail1.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail1, AdvGridExcelIO1);
  grdDetail1.SetFocus;
end;

procedure TBM194.btnExcelDetailClick(Sender: TObject);
begin
  if grdDetail2.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  AdvGridExcelIO1.AdvStringGrid := grdDetail2;
  ExcelExport1(grdDetail2, AdvGridExcelIO1);
  grdDetail1.SetFocus;
end;

procedure TBM194.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := edtSpinYear.Text + '0101';
  xToDate := edtSpinYear.Text + '1231';

  Screen.Cursor := crsqlwait;
  GridClear(grdDetail1);

  SQLText := 'select substr(sale_date,1,6) as sale_date, sum(sale_count) as sale_count, sum(dc_money) as dc_money, '
           + '  sum(com_count) as com_count, sum(vip_count) as vip_count, sum(vvip_count) as vvip_count, '
           + '  sum(com_money) as com_money, sum(vip_money) as vip_money, sum(vvip_money) as vvip_money, '
           + '  sum(point_money0) as point_money0, sum(point_money1) as point_money1, sum(point_money2) as point_money2, '
           + '  sum(point_money4) as point_money4, sum(point_money9) as point_money9 '
           + 'from '
           + ' (select sale_date, count(salecode) as sale_count, sum(dc_money) as dc_money, '
           + '    0 as com_count, 0 as vip_count, 0 as vvip_count, 0 as com_money, 0 as vip_money, 0 as vvip_money, '
           + '    0 as point_money0, 0 as point_money1,  0 as point_money2, 0 as point_money4, 0 as point_money9 '
           + '  from (select * from sale union all select * from tsale) '
           + '  where sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and cancel_flag = ''0'' ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '    and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '  group by sale_date '
           + ' union all '
           + '  select s.sale_date, 0 as sale_count, 0 as dc_money, nvl(count(decode(m.div,''0'',s.salecode)),0) as com_count, '
           + '    nvl(count(decode(m.div,''1'',s.salecode)),0) as vip_count, nvl(count(decode(m.div,''2'',s.salecode)),0) as vvip_count, '
           + '    nvl(sum(decode(m.div,''0'',s.dc_money)),0) as com_money, nvl(sum(decode(m.div,''1'',s.dc_money)),0) as vip_money, '
           + '    nvl(sum(decode(m.div,''2'',s.dc_money)),0) as vvip_money, 0 as point_money0, 0 as point_money1, '
           + '    0 as point_money2, 0 as point_money4, 0 as point_money9 '
           + '  from (select * from sale union all select * from tsale) s, membermanage m '
           + '  where s.mem_no = m.mem_no '
           + '    and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and s.cancel_flag = ''0'' '
           + '    and s.mem_no is not null ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '    and s.branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '   group by s.sale_date '
           + '  union all '
           + '   select write_date as sale_date, 0 as sale_count, 0 as dc_money, '
           + '     0 as com_count, 0 as vip_count, 0 as vvip_count, 0 as com_money, 0 as vip_money, 0 as vvip_money, '
           + '     nvl(sum(decode(save_or_use,''0'',lay)),0) as point_money0, nvl(sum(decode(save_or_use,''1'',lay)),0) as point_money1, '
           + '     nvl(sum(decode(save_or_use,''2'',lay)),0) as point_money2, nvl(sum(decode(save_or_use,''4'',lay)),0) as point_money4, '
           + '     nvl(sum(decode(save_or_use,''9'',lay)),0) as point_money9 '
           + '   from (select * from accumulation union all select * from taccumulation) '
           + '   where write_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '     and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '   group by write_date '
           + ' ) '
           + 'group by substr(sale_date,1,6) '
           + 'order by sale_date ';
  with dm1.OraQuery4, grdDetail1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+3;
      BeginUpdate;
      FloatFormat := '%.0n';
      for i := 1 to RecordCount do begin
        Cells[0,  i+1]  := Copy(FieldByName('sale_date').AsString,1,4) + '-'
                         + Copy(FieldByName('sale_date').AsString,5,2);
        Floats[1, i+1] := FieldByName('sale_count').AsCurrency;
        Floats[2, i+1] := FieldByName('vvip_count').AsCurrency;
        Floats[3, i+1] := FieldByName('vip_count').AsCurrency;
        Floats[4, i+1] := FieldByName('com_count').AsCurrency;
        Floats[5, i+1] := Floats[2, i+1] + Floats[3, i+1] + Floats[4, i+1];
        Floats[6, i+1] := 0;
        Floats[7, i+1] := FieldByName('dc_money').AsCurrency;
        Floats[8, i+1] := FieldByName('vvip_money').AsCurrency;
        Floats[9, i+1] := FieldByName('vip_money').AsCurrency;
        Floats[10,i+1] := FieldByName('com_money').AsCurrency;
        Floats[11,i+1] := Floats[8,i+1] + Floats[9,i+1] + Floats[10,i+1];
        Floats[12,i+1] := 0;
        Floats[13,i+1] := FieldByName('point_money0').AsCurrency
                        + FieldByName('point_money2').AsCurrency
                        + FieldByName('point_money4').AsCurrency
                        + FieldByName('point_money9').AsCurrency;
        Floats[14,i+1] := FieldByName('point_money1').AsCurrency;

        Cells[15, i+1] := FieldByName('sale_date').AsString;
        Next;
      end;
      EndUpdate;
      Cells[0, RowCount-1] := '합계';
      for i := 1 to 14 do begin
        Floats[i, RowCount-1] := ColumnSum(i, 2, RowCount-2);
      end;
      FloatFormat := '%.2n';
      for i := 1 to RowCount-1 do begin
        if Floats[5, i] <> 0 then Floats[6, i] := Floats[5, i] / Floats[1, i] * 100;
        if Floats[11,i] <> 0 then Floats[12,i] := Floats[11, i] / Floats[7, i] * 100;
      end;
      FloatingFooter.Invalidate;
      Application.ProcessMessages;
      Row := 2;
      SetFocus;
      OnRowChanging(grdDetail1, 0, 2, Allow);
    end else begin
      Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM194.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail1.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  smem1 := 0;
  smem2 := 0;
  smem3 := 0;
  smem4 := 0;
  smoney1 := 0;
  smoney2 := 0;
  smoney3 := 0;
  smoney4 := 0;
  sper1 := 0;
  sper1 := 0;
  spoint1 := 0;
  spoint2 := 0;
  with grdDetail1 do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 13, iRow);
    SetLength(SummaryArray,12, iSumRow);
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

      smem1 := smem1 + Floats[1, i+1];
      smem2 := smem2 + Floats[2, i+1];
      smem3 := smem3 + Floats[3, i+1];
      smem4 := smem4 + Floats[4, i+1];
      //--sper1 := sper1 + Floats[5, i+1];
      smoney1 := smoney1 + Floats[6, i+1];
      smoney2 := smoney2 + Floats[7, i+1];
      smoney3 := smoney3 + Floats[8, i+1];
      smoney4 := smoney4 + Floats[9, i+1];
      //--sper2 := sper2 + Floats[10, i+1];
      spoint1 := spoint1 + Floats[11, i+1];
      spoint2 := spoint2 + Floats[12, i+1];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := smem1;
        SummaryArray[1, aSummary] := smem2;
        SummaryArray[2, aSummary] := smem3;
        SummaryArray[3, aSummary] := smem4;
        if smem4 <> 0 then sper1 := smem4 / smem1 * 100;
        SummaryArray[4, aSummary] := sper1;
        SummaryArray[5, aSummary] := smoney1;
        SummaryArray[6, aSummary] := smoney2;
        SummaryArray[7, aSummary] := smoney3;
        SummaryArray[8, aSummary] := smoney4;
        if smoney4 <> 0 then sper2 := smoney4 / smoney1 * 100;
        SummaryArray[9, aSummary] := sper2;
        SummaryArray[10, aSummary] := spoint1;
        SummaryArray[11, aSummary] := spoint2;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := smem1;
      SummaryArray[1, aSummary] := smem2;
      SummaryArray[2, aSummary] := smem3;
      SummaryArray[3, aSummary] := smem4;
      if smem4 <> 0 then sper1 := smem4 / smem1 * 100;
      SummaryArray[4, aSummary] := sper1;
      SummaryArray[5, aSummary] := smoney1;
      SummaryArray[6, aSummary] := smoney2;
      SummaryArray[7, aSummary] := smoney3;
      SummaryArray[8, aSummary] := smoney4;
      if smoney4 <> 0 then sper2 := smoney4 / smoney1 * 100;
      SummaryArray[9, aSummary] := sper2;
      SummaryArray[10, aSummary] := spoint1;
      SummaryArray[11, aSummary] := spoint2;;
    end;

    StringDS194.RangeEnd := reCount;
    StringDS194.RangeEndCount := iRow;
    Report194.ShowReport;
    //--Report194.PrepareReport();
    //--Report194.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail1.SetFocus;
end;

procedure TBM194.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail1.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  smem1 := 0;
  smem2 := 0;
  smem3 := 0;
  smem4 := 0;
  smoney1 := 0;
  smoney2 := 0;
  smoney3 := 0;
  smoney4 := 0;
  sper1 := 0;
  sper1 := 0;
  spoint1 := 0;
  spoint2 := 0;
  with grdDetail1 do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 13, iRow);
    SetLength(SummaryArray,12, iSumRow);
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

      smem1 := smem1 + Floats[1, i+1];
      smem2 := smem2 + Floats[2, i+1];
      smem3 := smem3 + Floats[3, i+1];
      smem4 := smem4 + Floats[4, i+1];
      //--sper1 := sper1 + Floats[5, i+1];
      smoney1 := smoney1 + Floats[6, i+1];
      smoney2 := smoney2 + Floats[7, i+1];
      smoney3 := smoney3 + Floats[8, i+1];
      smoney4 := smoney4 + Floats[9, i+1];
      //--sper2 := sper2 + Floats[10, i+1];
      spoint1 := spoint1 + Floats[11, i+1];
      spoint2 := spoint2 + Floats[12, i+1];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := smem1;
        SummaryArray[1, aSummary] := smem2;
        SummaryArray[2, aSummary] := smem3;
        SummaryArray[3, aSummary] := smem4;
        if smem4 <> 0 then sper1 := smem4 / smem1 * 100;
        SummaryArray[4, aSummary] := sper1;
        SummaryArray[5, aSummary] := smoney1;
        SummaryArray[6, aSummary] := smoney2;
        SummaryArray[7, aSummary] := smoney3;
        SummaryArray[8, aSummary] := smoney4;
        if smoney4 <> 0 then sper2 := smoney4 / smoney1 * 100;
        SummaryArray[9, aSummary] := sper2;
        SummaryArray[10, aSummary] := spoint1;
        SummaryArray[11, aSummary] := spoint2;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := smem1;
      SummaryArray[1, aSummary] := smem2;
      SummaryArray[2, aSummary] := smem3;
      SummaryArray[3, aSummary] := smem4;
      if smem4 <> 0 then sper1 := smem4 / smem1 * 100;
      SummaryArray[4, aSummary] := sper1;
      SummaryArray[5, aSummary] := smoney1;
      SummaryArray[6, aSummary] := smoney2;
      SummaryArray[7, aSummary] := smoney3;
      SummaryArray[8, aSummary] := smoney4;
      if smoney4 <> 0 then sper2 := smoney4 / smoney1 * 100;
      SummaryArray[9, aSummary] := sper2;
      SummaryArray[10, aSummary] := spoint1;
      SummaryArray[11, aSummary] := spoint2;;
    end;

    StringDS194.RangeEnd := reCount;
    StringDS194.RangeEndCount := iRow;
    //--Report194.ShowReport;
    Report194.PrepareReport();
    Report194.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail1.SetFocus;
end;

procedure TBM194.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM194.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM194.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdDetail1.HideColumns(15, 18);
  with grdDetail1 do begin
    MergeCells(0, 0, 1, 2);
    MergeCells(1, 0, 6, 1);
    Cells[1, 1] := '전체';
    Cells[2, 1] := '플래티넘';
    Cells[3, 1] := '프라임';
    Cells[4, 1] := '일반';
    Cells[5, 1] := '회원계';
    Cells[6, 1] := '(%)';
    MergeCells(7, 0, 6, 1);
    Cells[7, 1] := '전체';
    Cells[8, 1] := '플래티넘';
    Cells[9, 1] := '프라임';
    Cells[10,1] := '일반';
    Cells[11,1] := '회원계';
    Cells[12,1] := '(%)';
    MergeCells(13, 0, 2, 1);
    Cells[13,1] := '적립금액';
    Cells[14,1] := '사용적립금';
  end;

  grdDetail2.HideColumns(15, 18);
  with grdDetail2 do begin
    MergeCells(0, 0, 1, 2);
    MergeCells(1, 0, 6, 1);
    Cells[1, 1] := '전체';
    Cells[2, 1] := '플래티넘';
    Cells[3, 1] := '프라임';
    Cells[4, 1] := '일반';
    Cells[5, 1] := '회원계';
    Cells[6, 1] := '(%)';
    MergeCells(7, 0, 6, 1);
    Cells[7, 1] := '전체';
    Cells[8, 1] := '플래티넘';
    Cells[9, 1] := '프라임';
    Cells[10,1] := '일반';
    Cells[11,1] := '회원계';
    Cells[12,1] := '(%)';
    MergeCells(13, 0, 2, 1);
    Cells[13,1] := '적립금액';
    Cells[14,1] := '사용적립금';
  end;

  nIndex := 0;
  cmbbxSelectBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxSelectBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxSelectBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxSelectBranch.ItemIndex := nIndex;
end;

procedure TBM194.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM194.FormShow(Sender: TObject);
begin
  edtSpinYear.Text := FormatDateTime('yyyy', Now());

  edtSpinYear.SetFocus;
end;

procedure TBM194.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1])then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 6, 12]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..5, 7..11, 13, 14]) then HAlign := taRightJustify;
  if (ARow = grdDetail1.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM194.grdDetail1GetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 1) and (ARow < grdDetail1.RowCount-1) and (ACol in [5, 11]) then ABrush.Color := clInfoBk;
end;

procedure TBM194.grdDetail1GetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    1, 3, 6..10 : AStyle := ssAlphabetic;
        2, 4, 5 : AStyle := ssFinancial;
  end;
end;

procedure TBM194.grdDetail1RowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := grdDetail1.Cells[15, NewRow] + '01';
  xToDate := grdDetail1.Cells[15, NewRow] + '31';

  lblMessage.Caption := '조회일자 : ' + grdDetail1.Cells[0, NewRow];

  GridClear(grdDetail2);

  SQLText := 'select sale_date, sum(sale_count) as sale_count, sum(dc_money) as dc_money, '
           + '  sum(com_count) as com_count, sum(vip_count) as vip_count, sum(vvip_count) as vvip_count, '
           + '  sum(com_money) as com_money, sum(vip_money) as vip_money, sum(vvip_money) as vvip_money, '
           + '  sum(point_money0) as point_money0, sum(point_money1) as point_money1, sum(point_money2) as point_money2, '
           + '  sum(point_money4) as point_money4, sum(point_money9) as point_money9 '
           + 'from '
           + ' (select sale_date, count(salecode) as sale_count, sum(dc_money) as dc_money, '
           + '    0 as com_count, 0 as vip_count, 0 as vvip_count, 0 as com_money, 0 as vip_money, 0 as vvip_money, '
           + '    0 as point_money0, 0 as point_money1,  0 as point_money2, 0 as point_money4, 0 as point_money9 '
           + '  from (select * from sale union all select * from tsale) '
           + '  where sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and cancel_flag = ''0'' ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '    and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '  group by sale_date '
           + ' union all '
           + '  select s.sale_date, 0 as sale_count, 0 as dc_money, nvl(count(decode(m.div,''0'',s.salecode)),0) as com_count, '
           + '    nvl(count(decode(m.div,''1'',s.salecode)),0) as vip_count, nvl(count(decode(m.div,''2'',s.salecode)),0) as vvip_count, '
           + '    nvl(sum(decode(m.div,''0'',s.dc_money)),0) as com_money, nvl(sum(decode(m.div,''1'',s.dc_money)),0) as vip_money, '
           + '    nvl(sum(decode(m.div,''2'',s.dc_money)),0) as vvip_money, 0 as point_money0, 0 as point_money1, '
           + '    0 as point_money2, 0 as point_money4, 0 as point_money9 '
           + '  from (select * from sale union all select * from tsale) s, membermanage m '
           + '  where s.mem_no = m.mem_no '
           + '    and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and s.cancel_flag = ''0'' '
           + '    and s.mem_no is not null ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '    and s.branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '   group by s.sale_date '
           + '  union all '
           + '   select write_date as sale_date, 0 as sale_count, 0 as dc_money, '
           + '     0 as com_count, 0 as vip_count, 0 as vvip_count, 0 as com_money, 0 as vip_money, 0 as vvip_money, '
           + '     nvl(sum(decode(save_or_use,''0'',lay)),0) as point_money0, nvl(sum(decode(save_or_use,''1'',lay)),0) as point_money1, '
           + '     nvl(sum(decode(save_or_use,''2'',lay)),0) as point_money2, nvl(sum(decode(save_or_use,''4'',lay)),0) as point_money4, '
           + '     nvl(sum(decode(save_or_use,''9'',lay)),0) as point_money9 '
           + '   from (select * from accumulation union all select * from taccumulation) '
           + '   where write_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '     and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '   group by write_date '
           + ' ) '
           + 'group by sale_date '
           + 'order by sale_date ';
  with dm1.OraQuery7, grdDetail2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+3;
      BeginUpdate;
      FloatFormat := '%.0n';
      for i := 1 to RecordCount do begin
        Cells[0,  i+1]  := Copy(FieldByName('sale_date').AsString,1,4) + '-'
                         + Copy(FieldByName('sale_date').AsString,5,2) + '-'
                         + Copy(FieldByName('sale_date').AsString,7,2);
        Floats[1, i+1] := FieldByName('sale_count').AsCurrency;
        Floats[2, i+1] := FieldByName('vvip_count').AsCurrency;
        Floats[3, i+1] := FieldByName('vip_count').AsCurrency;
        Floats[4, i+1] := FieldByName('com_count').AsCurrency;
        Floats[5, i+1] := Floats[2, i+1] + Floats[3, i+1] + Floats[4, i+1];
        Floats[6, i+1] := 0;
        Floats[7, i+1] := FieldByName('dc_money').AsCurrency;
        Floats[8, i+1] := FieldByName('vvip_money').AsCurrency;
        Floats[9, i+1] := FieldByName('vip_money').AsCurrency;
        Floats[10,i+1] := FieldByName('com_money').AsCurrency;
        Floats[11,i+1] := Floats[8,i+1] + Floats[9,i+1] + Floats[10,i+1];
        Floats[12,i+1] := 0;
        Floats[13,i+1] := FieldByName('point_money0').AsCurrency
                        + FieldByName('point_money2').AsCurrency
                        + FieldByName('point_money4').AsCurrency
                        + FieldByName('point_money9').AsCurrency;
        Floats[14,i+1] := FieldByName('point_money1').AsCurrency;

        Cells[15, i+1] := FieldByName('sale_date').AsString;
        Next;
      end;
      EndUpdate;
      Cells[0, RowCount-1] := '합계';
      for i := 1 to 14 do begin
        Floats[i, RowCount-1] := ColumnSum(i, 2, RowCount-2);
      end;
      FloatFormat := '%.2n';
      for i := 1 to RowCount-1 do begin
        if Floats[5, i] <> 0 then Floats[6, i] := Floats[5, i] / Floats[1, i] * 100;
        if Floats[11,i] <> 0 then Floats[12,i] := Floats[11, i] / Floats[7, i] * 100;
      end;
      FloatingFooter.Invalidate;
      Application.ProcessMessages;
      Row := 2;
    end else begin
      RowCount := 4;
    end;
  end;
end;

procedure TBM194.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1])then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 6, 12]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..5, 7..11, 13, 14]) then HAlign := taRightJustify;
  if (ARow = grdDetail2.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM194.grdDetail2GetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 1) and (ARow < grdDetail2.RowCount-1) and (ACol in [5, 11]) then ABrush.Color := clInfoBk;
end;

procedure TBM194.Report194GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then  Value := '조    건 : ' + xBranchName;
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + edtSpinYear.Text + ' 년';
  if CompareText(VarName, 'branch') = 0 then  Value := MainForm.UserBranchName;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'dates') = 0 then Value := StringArray[0][StringDS194.RecNo];
  if CompareText(VarName, 'mem1') = 0 then Value := StringArray[1][StringDS194.RecNo];
  if CompareText(VarName, 'mem2') = 0 then Value := StringArray[2][StringDS194.RecNo];
  if CompareText(VarName, 'mem3') = 0 then Value := StringArray[3][StringDS194.RecNo];
  if CompareText(VarName, 'mem4') = 0 then Value := StringArray[4][StringDS194.RecNo];
  if CompareText(VarName, 'per1') = 0 then Value := StringArray[5][StringDS194.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[6][StringDS194.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[7][StringDS194.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[8][StringDS194.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[9][StringDS194.RecNo];
  if CompareText(VarName, 'per2') = 0 then Value := StringArray[10][StringDS194.RecNo];
  if CompareText(VarName, 'point1') = 0 then Value := StringArray[11][StringDS194.RecNo];
  if CompareText(VarName, 'point2') = 0 then Value := StringArray[12][StringDS194.RecNo];

  if CompareText(VarName, 'smem1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'smem2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'smem3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'smem4') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'sper1') = 0 then Value := FormatFloat('##.##', SummaryArray[4][aPage]);
  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[5][aPage]));
  if CompareText(VarName, 'smoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[6][aPage]));
  if CompareText(VarName, 'smoney3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[7][aPage]));
  if CompareText(VarName, 'smoney4') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[8][aPage]));
  if CompareText(VarName, 'sper2') = 0 then Value := FormatFloat('##.##', SummaryArray[9][aPage]);
  if CompareText(VarName, 'spoint1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[10][aPage]));
  if CompareText(VarName, 'spoint2') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[11][aPage]));
    Inc(aPage);
  end;
end;

end.
