unit uBM153;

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
  TBM153 = class(TForm)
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
    dtpFromDate1: TDateTimePicker;
    dtpToDate1: TDateTimePicker;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    Label9: TLabel;
    dtpFromDate2: TDateTimePicker;
    Label10: TLabel;
    dtpToDate2: TDateTimePicker;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    btnDetail: TLMDButton;
    Report153: TfrxReport;
    StringDS153: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    cmbbxKind: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnDetailClick(Sender: TObject);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report153GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    Tot_1, Tot_2, Tot_3, Tot_4, Tot_5, Tot_6, Tot_7, Tot_8 : String;
    StringArray : array of array of string;
  public
    { Public declarations }
  end;

var
  BM153: TBM153;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM153_1;

procedure TBM153.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..7] then Format.Format := '#,##0';
  if GridCol in [8..10] then Format.Format := '#,##0.00';
end;

procedure TBM153.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1] then ExportCellAsString := True;
  if GridCol in [2..10] then ExportCellAsString := False;
end;

procedure TBM153.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM153.btnDetailClick(Sender: TObject);
var
  iRow : integer;
  state_flag : string;
begin
  iRow := grdMain.Row;
  state_flag := '0';
  BM153_1:= TBM153_1.Create(self);
  try
    BM153_1.xBranchIndex := cmbbxBranch.ItemIndex;
    BM153_1.xState_Flag := state_flag;
    BM153_1.xBook_Or_Not := grdMain.Cells[23, iRow];
    BM153_1.xCate1_Code := grdMain.Cells[20, iRow];
    BM153_1.xFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate1.Date);
    BM153_1.xToDate := FormatDateTime('yyyy-mm-dd', dtpToDate1.Date);
    BM153_1.ShowModal;
  finally
    BM153_1.Free;
    grdMain.setfocus;
  end;
end;

procedure TBM153.btnFindClick(Sender: TObject);
var
  tmpBook_OR_Not, tmpCate1_Code, tmpCate2_Code : string;
  i, k, n, f_row, t_row, f_row1, t_row1, f_row2, t_row2 : integer;
  xFromDate1, xToDate1, xFromDate2, xToDate2 : string;
begin
  xFromDate1 := FormatDateTime('yyyymmdd', dtpFromDate1.Date);
  xToDate1 := FormatDateTime('yyyymmdd', dtpToDate1.Date);
  xFromDate2 := FormatDateTime('yyyymmdd', dtpFromDate2.Date);
  xToDate2 := FormatDateTime('yyyymmdd', dtpToDate2.Date);

  if xFromDate1 > xToDate1 then begin
    Application.MessageBox('조회기간을 확인하세요.', '확인', MB_OK);
    dtpFromDate1.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  SQLText := 'select s.book_or_not, '
           + '  decode(s.book_or_not,''1'',''도서'',''2'',''음반'',''3'',''문구'',''4'',''잡화'',''5'',''기타'') as goods_kind, '
           + '  nvl(o1.oncate1_name,''미분류'') as oncate1_name, s.oncate1_code, '
           + '  sum(s.sale_ea1) as sale_ea1, sum(s.sale_price1) as sale_price1, '
           + '  sum(s.sale_ea2) as sale_ea2, sum(s.sale_price2) as sale_price2 '
           + 'from (select s.goodscode, g.book_or_not, g.oncate1_code,  '
           + '        s.ea as sale_ea1, s.sale_money as sale_price1, 0 as sale_ea2, 0 as sale_price2 '
           + '      from (select * from salede union all select * from tsalede) s, goods g '
           + '      where s.sale_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
           + '        and s.salediv_flag in (''1'', ''2'') '
           + '        and s.goodscode = g.goodscode(+) ';
  if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
    SQLText := SQLText
           + '        and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  end;
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '     union all '
           + '      select s.goodscode, g.book_or_not, g.oncate1_code, '
           + '        0 as sale_ea1, 0 as sale_price1, s.ea as sale_ea2, s.sale_money as sale_price2 '
           + '      from (select * from salede union all select * from tsalede) s, goods g '
           + '      where s.sale_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '        and s.salediv_flag in (''1'', ''2'') '
           + '        and s.goodscode = g.goodscode(+) ';
  if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
    SQLText := SQLText
           + '        and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  end;
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '     ) s, onlinecategory1 o1 '
           + 'where s.book_or_not = o1.oncate_kind(+) '
           + '  and s.oncate1_code = o1.oncate1_code(+) '
           + 'group by s.book_or_not, s.oncate1_code, oncate1_name '
           + 'order by s.book_or_not, s.oncate1_code ';
  with dm1.OraQuery8, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 4;
      Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
      dtpFromDate1.SetFocus;
      Screen.Cursor := crdefault;
      Exit;
    end else begin
      BeginUpdate;
      RowCount := RecordCount+3;
      for i := 1 to RecordCount do begin
        Cells[0, i+1] := FieldByName('oncate1_code').asstring;
        Cells[1, i+1] := Trim(fieldbyname('oncate1_name').asstring);
        Floats[2,i+1] := fieldbyname('sale_ea1').AsCurrency;
        Floats[3,i+1] := fieldbyname('sale_ea2').AsCurrency;
        Floats[4,i+1] := fieldbyname('sale_ea1').AsCurrency - fieldbyname('sale_ea2').AsCurrency;
        Floats[5,i+1] := fieldbyname('sale_price1').AsCurrency;
        Floats[6,i+1] := fieldbyname('sale_price2').AsCurrency;
        Floats[7,i+1] := fieldbyname('sale_price1').AsCurrency - fieldbyname('sale_price2').AsCurrency;
        Cells[8, i+1] := '';
        Cells[9, i+1] := '';
        Cells[10,i+1] := '';

        Cells[20,i+1] := fieldbyname('oncate1_code').asstring;
        Cells[23,i+1] := fieldbyname('book_or_not').asstring;
        Next;
      end;
      EndUpdate;
      Cells[0, RowCount-1] := '';
      Cells[1, RowCount-1] := '합     계';
      Floats[2,RowCount-1] := ColumnSum(2, 2, RowCount-2);
      Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-2);
      Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);

      for i := 2 to RowCount-2 do begin
        if (Floats[6, i] = 0) or (Floats[7, i] = 0) then begin
          Cells[8, i] := '0';
        end else begin
          Cells[8, i] := Format('%5.2f',[(Floats[7, i] / Floats[6, i]) * 100]);
        end;
        Cells[9, i] := Format('%5.2f',[(Floats[2, i] / Floats[2, RowCount-1]) * 100]);
        Cells[10,i] := Format('%5.2f',[(Floats[5, i] / Floats[5, RowCount-1]) * 100]);
      end;
      if (Floats[6, RowCount-1] = 0) or (Floats[7, RowCount-1] = 0) then begin
        Cells[8, RowCount-1] := '0';
      end else begin
        Cells[8, RowCount-1] := Format('%5.2f',[(Floats[7, RowCount-1] / Floats[6, RowCount-1]) * 100]);
      end;
      FloatingFooter.Invalidate;
      Application.ProcessMessages;
    end;
    Screen.Cursor := crDefault;
    Row := 2;
    SetFocus;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM153.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,2]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 12, iRow);
    for i := 2 to iRow do begin
      aIndex := i-2;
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
      StringArray[10, aIndex] := Cells[10, i];
      StringArray[11, aIndex] := Cells[11, i];
    end;
    Tot_1 := Cells[4, RowCount-1];
    Tot_2 := Cells[5, RowCount-1];
    Tot_3 := Cells[6, RowCount-1];
    Tot_4 := Cells[7, RowCount-1];
    Tot_5 := Cells[8, RowCount-1];
    Tot_6 := Cells[9, RowCount-1];
    Tot_7 := Cells[10, RowCount-1];
    Tot_8 := Cells[11, RowCount-1];

    StringDS153.RangeEnd := reCount;
    StringDS153.RangeEndCount := iRow;
    Report153.ShowReport;
    //--Report153.PrepareReport();
    //--Report153.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM153.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,2]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 12, iRow);
    for i := 2 to iRow do begin
      aIndex := i-2;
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
      StringArray[10, aIndex] := Cells[10, i];
      StringArray[11, aIndex] := Cells[11, i];
    end;
    Tot_1 := Cells[4, RowCount-1];
    Tot_2 := Cells[5, RowCount-1];
    Tot_3 := Cells[6, RowCount-1];
    Tot_4 := Cells[7, RowCount-1];
    Tot_5 := Cells[8, RowCount-1];
    Tot_6 := Cells[9, RowCount-1];
    Tot_7 := Cells[10, RowCount-1];
    Tot_8 := Cells[11, RowCount-1];

    StringDS153.RangeEnd := reCount;
    StringDS153.RangeEndCount := iRow;
    //--Report153.ShowReport;
    Report153.PrepareReport();
    Report153.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM153.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM153.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM153.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    for i := 0 to 1 do MergeCells(i, 0, 1, 2);
    MergeCells(2, 0, 3, 1);
    Cells[2, 1] := '조회';
    Cells[3, 1] := '대비';
    Cells[4, 1] := '증감';
    MergeCells(5, 0, 4, 1);
    Cells[5, 1] := '조회';
    Cells[6, 1] := '대비';
    Cells[7, 1] := '증감';
    Cells[8, 1] := '증감율';
    MergeCells(9, 0, 2, 1);
    Cells[9, 1] := '수량';
    Cells[10,1] := '금액';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  cmbbxKind.ItemIndex := 0;
  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind.Items.AddObject(FieldByName('kindname').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind.ItemIndex := 1;
  end;
end;

procedure TBM153.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM153.FormShow(Sender: TObject);
begin
  dtpFromDate1.Date := Now();
  dtpToDate1.Date := Now();
  dtpFromDate2.Date := Now();
  dtpToDate2.Date := Now();
  dtpFromDate1.SetFocus;
end;

procedure TBM153.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnDetail.OnClick(Self);
end;

procedure TBM153.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..7]) then  HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [8..10]) then HAlign := taCenter;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM153.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM153.Report153GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'branch') = 0 then  Value := '지점명 : ' + cmbbxBranch.Text;
  if CompareText(VarName, 'date1') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate1.Date) + ' ~ ' + HFormatDate(dtpToDate1.Date);
  if CompareText(VarName, 'date2') = 0 then  Value := '대비기간 : ' + HFormatDate(dtpFromDate2.Date) + ' ~ ' + HFormatDate(dtpToDate2.Date);
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'kind') = 0 then Value := StringArray[0][StringDS153.RecNo];
  if CompareText(VarName, 'oncate1_name') = 0 then Value := StringArray[1][StringDS153.RecNo];
  if CompareText(VarName, 'oncate2_name') = 0 then Value := StringArray[2][StringDS153.RecNo];
  //--if CompareText(VarName, 'oncate3_name') = 0 then Value := StringArray[3][StringDS153.RecNo];
  if CompareText(VarName, 'quty1') = 0 then Value := StringArray[4][StringDS153.RecNo];
  if CompareText(VarName, 'quty2') = 0 then Value := StringArray[5][StringDS153.RecNo];
  if CompareText(VarName, 'quty3') = 0 then Value := StringArray[6][StringDS153.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[7][StringDS153.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[8][StringDS153.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[9][StringDS153.RecNo];
  if CompareText(VarName, 'rate1') = 0 then Value := StringArray[10][StringDS153.RecNo];
  if CompareText(VarName, 'rate2') = 0 then Value := StringArray[11][StringDS153.RecNo];

  if StringDS153.RecNo > 1 then begin
    if StringArray[1][StringDS153.RecNo] = StringArray[1][StringDS153.RecNo-1] then if CompareText(VarName, 'kind') = 0 then Value := '';
    if StringArray[2][StringDS153.RecNo] = StringArray[2][StringDS153.RecNo-1] then if CompareText(VarName, 'oncate1_name') = 0 then Value := '';
    if StringArray[3][StringDS153.RecNo] = StringArray[3][StringDS153.RecNo-1] then if CompareText(VarName, 'oncate2_name') = 0 then Value := '';
  end;

  if CompareText(VarName, 'sumquty1') = 0 then Value := Tot_1;
  if CompareText(VarName, 'sumquty2') = 0 then Value := Tot_2;
  if CompareText(VarName, 'sumquty3') = 0 then Value := Tot_3;
  if CompareText(VarName, 'summoney1') = 0 then Value := Tot_4;
  if CompareText(VarName, 'summoney2') = 0 then Value := Tot_5;
  if CompareText(VarName, 'summoney3') = 0 then Value := Tot_6;
  if CompareText(VarName, 'sumrate1') = 0 then Value := Tot_7;
  if CompareText(VarName, 'sumrate2') = 0 then Value := Tot_8;
end;

end.
