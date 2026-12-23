unit uBM532;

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
  TBM532 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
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
    dtpToDate: TDateTimePicker;
    Label2: TLabel;
    cmbbxBranch: TComboBox;
    edtRank: TSpinEdit;
    Label4: TLabel;
    Label5: TLabel;
    btnPreview: TLMDButton;
    btnPrint: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report532: TfrxReport;
    StringDS532: TfrxUserDataSet;
    cmbbxKind: TComboBox;
    cmbbxOncate1: TComboBox;
    cmbbxOncate2: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report532GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure cmbbxKindChange(Sender: TObject);
    procedure cmbbxOncate1Change(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    procedure OnCate1_Display;
    procedure OnCate2_Display;
  public
    { Public declarations }
  end;

var
  BM532: TBM532;
  SQLText, SQLText1, SQLText2 : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM532.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [5, 7] then Format.Format := '#,##0';
end;

procedure TBM532.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..4, 6, 8, 9] then ExportCellAsString := True;
  if GridCol in [5, 7] then ExportCellAsString := False;
end;

procedure TBM532.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM532.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '베스트셀러-분류별');
  grdMain.SetFocus;
end;

procedure TBM532.btnFindClick(Sender: TObject);
var
  xFromDate, xToDate : string;
  i : integer;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  SQLText := 'select rank() over (order by s.sale_ea desc) as ranking, g.barcode, g.name as goodsname, '
           + '   p.name as pubname, g.writer, g.price, g.pub_date, s.sale_ea, o1.oncate1_name, o2.oncate2_name '
           + 'from goods g, pub p, onlinecategory1 o1, onlinecategory2 o2, '
           + '    (select goodscode, sum(ea) as sale_ea '
           + '     from (select * from salede union all select * from tsalede) '
           + '     where sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '       and salediv_flag in (''1'',''2'') ';
  if MainForm.UserLevel3 = 'N' then begin
    if cmbbxBranch.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '       and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end else if (MainForm.UserBranchCode = '201') or (MainForm.UserBranchCode = '204') then begin
    if cmbbxBranch.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '       and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end else begin
    SQLText := SQLText
           + '       and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end;
  SQLText := SQLText
           + '     group by goodscode) s '
           + 'where g.pubcode = p.pubcode '
           + '  and g.book_or_not = o1.oncate_kind '
           + '  and g.oncate1_code = o1.oncate1_code '
           + '  and g.book_or_not = o2.oncate_kind '
           + '  and g.oncate1_code = o2.oncate1_code '
           + '  and g.oncate2_code = o2.oncate2_code '
           + '  and g.goodscode = s.goodscode '
           + '  and g.book_or_not = ''' + InttoStr(cmbbxKind.ItemIndex+1) + ''' '
           + '  and g.oncate1_code = ''' + Format('%2.2d', [Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])]) + ''' ';
  if cmbbxOncate2.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '  and g.oncate2_code = ''' + Format('%2.2d', [Integer(cmbbxOncate2.Items.Objects[cmbbxOncate2.ItemIndex])]) + ''' ';
  end;
  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := 2;
      i := 0;
      BeginUpdate;
      while not dm1.OraQuery3.Eof do begin
        if (edtRank.Value >= FieldByName('ranking').AsInteger) then begin
          if i > 0 then RowCount := RowCount + 1;
          Cells[0, i+1] := FieldByName('ranking').asstring;
        end else begin
          Break;
        end;
        Cells[1, i+1] := FieldByName('barcode').AsString;
        Cells[2, i+1] := FieldByName('goodsname').AsString;
        Cells[3, i+1] := FieldByName('pubname').AsString;
        Cells[4, i+1] := FieldByName('writer').AsString;
        Floats[5,i+1] := FieldByName('price').AsCurrency;
        Cells[6, i+1] := Copy(FieldByName('pub_date').AsString,1,4) + '-'
                       + Copy(FieldByName('pub_date').AsString,5,2) + '-'
                       + Copy(FieldByName('pub_date').AsString,7,2);
        Floats[7,i+1] := FieldByName('sale_ea').AsCurrency;
        Cells[8, i+1] := FieldByName('oncate1_name').AsString;
        Cells[9, i+1] := FieldByName('oncate2_name').AsString;
        inc(i);
        Next;
      end;
      EndUpdate;
    end else begin
      RowCount := 2;
    end;
  end;
  grdMain.Row := 1;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM532.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 9, iRow);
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
    end;
    StringDS532.RangeEnd := reCount;
    StringDS532.RangeEndCount := iRow;
    Report532.ShowReport;
    //--Report532.PrepareReport();
    //--Report532.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM532.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 9, iRow);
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
    end;
    StringDS532.RangeEnd := reCount;
    StringDS532.RangeEndCount := iRow;
    //--Report532.ShowReport;
    Report532.PrepareReport();
    Report532.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM532.cmbbxKindChange(Sender: TObject);
begin
  OnCate1_Display;
  OnCate2_Display;
end;

procedure TBM532.cmbbxOncate1Change(Sender: TObject);
begin
  OnCate2_Display;
end;

procedure TBM532.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM532.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM532.FormCreate(Sender: TObject);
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

  if (MainForm.UserBranchCode = '201') or (MainForm.UserBranchCode = '204') then begin
    SQLText := 'select * from branch order by branchcode ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxBranch.Clear;
      cmbbxBranch.Items.AddObject('전지점', TObject(200));
      for i := 1 to RecordCount do begin
        cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
        if FieldByName('branchcode').AsString = MainForm.UserBranchCode then nIndex := i;
        Next;
      end;
      cmbbxBranch.ItemIndex := nIndex;
    end;
  end;

  cmbbxKind.ItemIndex := 0;
  OnCate1_Display;
  OnCate2_Display;
end;

procedure TBM532.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM532.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM532.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 7]) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol in [1, 6]) then HAlign := taCenter;
end;

procedure TBM532.OnCate1_Display;
var
  i, nIndex : integer;
begin
  nIndex := 0;
  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + IntToStr(cmbbxKind.ItemIndex+1)+ ''' '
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
end;

procedure TBM532.OnCate2_Display;
var
  i, nIndex : integer;
begin
  nIndex := 0;
  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + IntToStr(cmbbxKind.ItemIndex+1)+ ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])) + ' '
           + 'order by oncate1_code, oncate2_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOncate2.Clear;
    cmbbxOncate2.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      cmbbxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').AsInteger));
      Next;
    end;
    cmbbxOncate2.ItemIndex := 0;
  end;
end;

procedure TBM532.Report532GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'branch') = 0 then Value := '지점명 : ' + cmbbxBranch.Text;
  if CompareText(VarName, 'prank') = 0 then
    Value := '분류 : ' + Trim(cmbbxKind.Text) + ' > ' + Trim(cmbbxOncate1.Text) + ' > ' + Trim(cmbbxOncate2.Text) + ' (순위 : ' + edtRank.Text + '위)';
  if CompareText(VarName, 'date1') = 0 then Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'pdate') = 0 then Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'rank') = 0 then Value := StringArray[0][StringDS532.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[1][StringDS532.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[2][StringDS532.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS532.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS532.RecNo];
  if CompareText(VarName, 'sale_ea') = 0 then Value := StringArray[5][StringDS532.RecNo];
  if CompareText(VarName, 'oncate1_name') = 0 then Value := StringArray[6][StringDS532.RecNo];
  if CompareText(VarName, 'oncate2_name') = 0 then Value := StringArray[7][StringDS532.RecNo];
  if CompareText(VarName, 'oncate3_name') = 0 then Value := StringArray[8][StringDS532.RecNo];
end;

end.
