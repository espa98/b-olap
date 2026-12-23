unit uBM192;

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
  TBM192 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    DetailPanel: TPanel;
    Label3: TLabel;
    grdDetail1: TAdvStringGrid;
    Label2: TLabel;
    Label4: TLabel;
    grdDetail2: TAdvStringGrid;
    Panel4: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    dtpFromDate: TDateTimePicker;
    Label35: TLabel;
    dtpToDate: TDateTimePicker;
    Label9: TLabel;
    btnFind: TLMDButton;
    lblMessage: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcelSave: TLMDButton;
    Label6: TLabel;
    Report192: TfrxReport;
    StringDS192: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    cmbbxSelectBranch: TComboBox;
    Label10: TLabel;
    cmbbxKind: TComboBox;
    Label11: TLabel;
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
    procedure btnExcelSaveClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report192GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    xBranchName, xMemberKind : string;
    StringArray : array of array of string;
    smoney1, smoney2, smoney3, smoney4 : Currency;
    SummaryArray : array of array of Currency;
    aPage : integer;
  public
    { Public declarations }
  end;

var
  BM192: TBM192;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM192.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..7] then Format.Format := '#,##0';
end;

procedure TBM192.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 8, 9] then ExportCellAsString := True;
  if GridCol in [4..7] then ExportCellAsString := False;
end;

procedure TBM192.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM192.btnExcelSaveClick(Sender: TObject);
begin
  if grdDetail1.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail1, AdvGridExcelIO1);
  grdDetail1.SetFocus;
end;

procedure TBM192.btnFindClick(Sender: TObject);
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

  Screen.Cursor := crsqlwait;
  GridClear(grdDetail1);
  GridClear(grdDetail2);

  case cmbbxKind.ItemIndex of
    0 : xMemberKind := '전체회원';
    1 : xMemberKind := '플래티넘';
    2 : xMemberKind := '프라임';
    3 : xMemberKind := '패밀리';
  end;

  SQLText := 'select m.name, m.mem_no, m.tel, m.hp, m.point, m.div, '
           + '  decode(m.div,''2'',''플래티넘'',''1'',''프라임'',''패밀리'') as div_text, '
           + '  dc_money, point_money0, point_money1, point_money2, point_money4, point_money9 '
           + 'from ('
           + ' select mem_no, sum(dc_money) as dc_money, sum(point_money0) as point_money0, sum(point_money1) as point_money1, '
           + '   sum(point_money2) as point_money2, sum(point_money4) as point_money4, sum(point_money9) as point_money9 '
           + ' from ('
           + '  select mem_no, nvl(dc_money,0) as dc_money, 0 as point_money0, 0 as point_money1, 0 as point_money2, '
           + '    0 as point_money4, 0 as point_money9 '
           + '  from (select * from sale union all select * from tsale) '
           + '  where sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and cancel_flag = ''0'' '
           + '    and mem_no is not null ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '    and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '  union all '
           + '  select mem_no, 0 as dc_money, nvl(decode(save_or_use,''0'',lay),0) as point_money0, '
           + '    nvl(decode(save_or_use,''1'',lay),0) as point_money1, nvl(decode(save_or_use,''2'',lay),0) as point_money2, '
           + '    nvl(decode(save_or_use,''4'',lay),0) as point_money4, nvl(decode(save_or_use,''9'',lay),0) as point_money9 '
           + '  from (select * from accumulation union all select * from taccumulation) '
           + '  where write_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '    and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '  ) '
           + '  group by mem_no '
           + ' ) s, membermanage m '
           + 'where m.mem_no = s.mem_no ';
  if cmbbxKind.ItemIndex = 1 then begin
     SQLText := SQLText
           + '  and m.div = ''2'' ';
  end else if cmbbxKind.ItemIndex = 2 then begin
     SQLText := SQLText
           + '  and m.div = ''1'' ';
  end else if cmbbxKind.ItemIndex = 3 then begin
     SQLText := SQLText
           + '  and m.div = ''0'' ';
  end;
  SQLText := SQLText
           + 'order by m.name, m.mem_no ';
  with dm1.OraQuery3, grdDetail1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('name').AsString;
        Cells[2, i] := FieldByName('mem_no').AsString;
        Cells[3, i] := FieldByName('div_text').AsString;
        Floats[4,i] := FieldByName('dc_money').AsCurrency;
        Floats[5,i] := FieldByName('point_money0').AsCurrency
                     + FieldByName('point_money2').AsCurrency
                     + (FieldByName('point_money4').AsCurrency * (-1))
                     + FieldByName('point_money9').AsCurrency;
        Floats[6,i] := FieldByName('point_money1').AsCurrency;
        Floats[7,i] := FieldByName('point').AsCurrency;
        Cells[8, i] := FieldByName('tel').AsString;
        Cells[9, i] := FieldByName('hp').AsString;
        Next;
      end;
      EndUpdate;
      Cells[1,  RowCount-1] := '합     계';
      Floats[4, RowCount-1] := ColumnSum(4, 1, RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 1, RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
      FloatingFooter.Invalidate;
      Application.ProcessMessages;

      Row := 1;
      SetFocus;
      OnRowChanging(grdDetail1, 0, 1, Allow);
    end else begin
      GridClear(grdDetail1);
      RowCount := 3;
      Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM192.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail1.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  smoney1 := 0;
  smoney2 := 0;
  smoney3 := 0;
  smoney4 := 0;

  with grdDetail1 do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 24) + 1;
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

      smoney1 := smoney1 + Floats[4, i];
      smoney2 := smoney2 + Floats[5, i];
      smoney3 := smoney3 + Floats[6, i];
      smoney4 := smoney4 + Floats[7, i];
      if (i mod 24) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        SummaryArray[1, aSummary] := smoney2;
        SummaryArray[2, aSummary] := smoney3;
        SummaryArray[3, aSummary] := smoney4;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := smoney1;
      SummaryArray[1, aSummary] := smoney2;
      SummaryArray[2, aSummary] := smoney3;
      SummaryArray[3, aSummary] := smoney4;
    end;

    StringDS192.RangeEnd := reCount;
    StringDS192.RangeEndCount := iRow;
    Report192.ShowReport;
    //--Report192.PrepareReport();
    //--Report192.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail1.SetFocus;
end;

procedure TBM192.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdDetail1.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  smoney1 := 0;
  smoney2 := 0;
  smoney3 := 0;
  smoney4 := 0;

  with grdDetail1 do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 24) + 1;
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

      smoney1 := smoney1 + Floats[4, i];
      smoney2 := smoney2 + Floats[5, i];
      smoney3 := smoney3 + Floats[6, i];
      smoney4 := smoney4 + Floats[7, i];
      if (i mod 24) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        SummaryArray[1, aSummary] := smoney2;
        SummaryArray[2, aSummary] := smoney3;
        SummaryArray[3, aSummary] := smoney4;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := smoney1;
      SummaryArray[1, aSummary] := smoney2;
      SummaryArray[2, aSummary] := smoney3;
      SummaryArray[3, aSummary] := smoney4;
    end;

    StringDS192.RangeEnd := reCount;
    StringDS192.RangeEndCount := iRow;
    //--Report192.ShowReport;
    Report192.PrepareReport();
    Report192.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdDetail1.SetFocus;
end;

procedure TBM192.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM192.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM192.FormCreate(Sender: TObject);
var
  i : integer;
begin
  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxSelectBranch.Clear;
    cmbbxSelectBranch.Items.AddObject('전지점', TObject(200));
    for i := 1 to RecordCount do begin
      cmbbxSelectBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
  end;
  cmbbxSelectBranch.ItemIndex := 0;

  cmbbxKind.ItemIndex := 0;

  grdDetail1.HideColumns(10, 16);
  grdDetail2.HideColumns(11, 16);
end;

procedure TBM192.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM192.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  dtpFromDate.SetFocus;
end;

procedure TBM192.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2, 3]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4..7]) then HAlign := taRightJustify;
  if (ARow = grdDetail1.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM192.grdDetail1GetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    1, 3, 6..10 : AStyle := ssAlphabetic;
        2, 4, 5 : AStyle := ssFinancial;
  end;
end;

procedure TBM192.grdDetail1RowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  lblMessage.Caption := '회원명 : ' + grdDetail1.Cells[1, NewRow];
  GridClear(grdDetail2);
  grdDetail2.RowCount := 3;

  SQLText := 'select s.branchcode, s.sale_date, s.pos_no, s.salecode, '
           + '  max(s.sale_time) as sale_time, max(bt.nickname) as branchname, '
           + '  max(e.name) as empname, max(s.emp_no) as emp_no,'
           + '  sum(s.dc_money) as dc_money, sum(s.point_money0) as point_money0, '
           + '  sum(s.point_money1) as point_money1, sum(s.point_money2) as point_money2, '
           + '  sum(s.point_money4) as point_money4, sum(s.point_money9) as point_money9 '
           + 'from  branch bt, employeemanage e, '
           + '(select branchcode, sale_date, pos_no, salecode, sale_time, nvl(emp_no,'''') as emp_no, '
           + '   nvl(dc_money,0) as dc_money, 0 as point_money0, 0 as point_money1, 0 as point_money2, '
           + '  0 as point_money4, 0 as point_money9 '
           + ' from (select * from sale union all select * from tsale) '
           + ' where cancel_flag = ''0'' '
           + '   and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '   and mem_no = ''' + grdDetail1.Cells[2, NewRow] + ''' ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '   and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + ' union all '
           + ' select branchcode, write_date as sale_date, pos_no, salecode, '
           + '   write_time as sale_time, nvl(emp_no,'''') as emp_no, '
           + '   0 as dc_money, nvl(decode(save_or_use, ''0'', lay),0) as point_money0, '
           + '   nvl(decode(save_or_use, ''1'', lay),0) as point_money1, '
           + '  0 as point_money2, 0 as point_money4, 0 as point_money9 '
           + ' from (select * from accumulation union all select * from taccumulation) '
           + ' where mem_no = ''' + grdDetail1.Cells[2, NewRow] + ''' '
           + '   and write_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '   and save_or_use in (''0'',''1'') ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '   and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + ' union all '
           + ' select branchcode, write_date as sale_date, '
           + '   decode(save_or_use,''2'', branchcode||''92'', ''9'', branchcode||''93'', ''4'', branchcode||''94'', pos_no) as pos_no, '
           + '   salecode, write_time as sale_time, nvl(emp_no,'''') as emp_no, '
           + '   0 as dc_money, 0 as point_money0, 0 as point_money1, '
           + '   nvl(decode(save_or_use, ''2'', lay),0) as point_money2, '
           + '   nvl(decode(save_or_use, ''4'', lay),0) as point_money4, '
           + '   nvl(decode(save_or_use, ''9'', lay),0) as point_money9 '
           + ' from (select * from accumulation union all select * from taccumulation) '
           + ' where mem_no = ''' + grdDetail1.Cells[2, NewRow] + ''' '
           + '   and write_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '   and save_or_use in (''2'',''4'',''9'') ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '   and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + ') s '
           + 'where s.branchcode = bt.branchcode '
           + '  and s.emp_no = e.emp_no(+) '
           + 'group by s.branchcode, s.sale_date, s.pos_no, s.salecode '
           + 'order by sale_date, sale_time, salecode, pos_no ';
  with dm1.OraQuery8, grdDetail2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount + 2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := copy(fieldbyname('sale_date').asstring, 1, 4) + '-'
                     + copy(fieldbyname('sale_date').asstring, 5, 2) + '-'
                     + copy(fieldbyname('sale_date').asstring, 7, 2);
        Floats[2,i] := fieldbyname('dc_money').AsCurrency;
        Cells[3, i] := '판매';
        if fieldbyname('point_money2').AsCurrency + fieldbyname('point_money9').AsCurrency <> 0 then begin
          Cells[3, i] := '추가';
        end else if fieldbyname('point_money4').AsCurrency <> 0 then begin
          Cells[3, i] := '조정';
        end;
        Floats[4,i] := fieldbyname('point_money0').AsCurrency
                     + fieldbyname('point_money2').AsCurrency
                     + fieldbyname('point_money4').AsCurrency
                     + fieldbyname('point_money9').AsCurrency;
        Floats[5,i] := fieldbyname('point_money1').AsCurrency;
        Cells[6, i] := fieldbyname('branchname').asstring;
        Cells[7, i] := fieldbyname('pos_no').AsString;
        Cells[8, i] := fieldbyname('salecode').AsString;
        Cells[9, i] := copy(fieldbyname('sale_time').asstring, 1, 2) + ':'
                     + copy(fieldbyname('sale_time').asstring, 3, 2) + ':'
                     + copy(fieldbyname('sale_time').asstring, 5, 2);
        Cells[10, i] := fieldbyname('empname').AsString;
        Cells[13,i] := fieldbyname('branchcode').AsString;
        Cells[14,i] := fieldbyname('sale_date').AsString;
        Next;
      end;
      EndUpdate;

      Cells[0,  RowCount-1] := '';
      Cells[1,  RowCount-1] := '합     계';
      Floats[2, RowCount-1] := ColumnSum(2, 1, RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 1, RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
      FloatingFooter.Invalidate;

      Row := 1;
    end;
  end;
end;

procedure TBM192.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 3, 7..9]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 4, 5]) then HAlign := taRightJustify;
  if (ARow = grdDetail2.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM192.Report192GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then  Value := '조    건 : ' + xMemberKind + ' - ' + xBranchName;
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := MainForm.UserBranchName;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS192.RecNo];
  if CompareText(VarName, 'name') = 0 then Value := StringArray[1][StringDS192.RecNo];
  if CompareText(VarName, 'memno') = 0 then Value := StringArray[2][StringDS192.RecNo];
  if CompareText(VarName, 'kind') = 0 then Value := StringArray[3][StringDS192.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[4][StringDS192.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[5][StringDS192.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[6][StringDS192.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[7][StringDS192.RecNo];
  if CompareText(VarName, 'tel') = 0 then Value := StringArray[8][StringDS192.RecNo];
  if CompareText(VarName, 'hp') = 0 then Value := StringArray[9][StringDS192.RecNo];

  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'smoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'smoney3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'smoney4') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
    Inc(aPage);
  end;
end;

end.
