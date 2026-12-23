unit uBM168;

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
  TBM168 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    grpbxKind2: TGroupBox;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    cmbbxBranch: TComboBox;
    frxReport168: TfrxReport;
    StringDS168: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    grpbxKind1: TGroupBox;
    chkbxPeriod: TCheckBox;
    dtpFromDate: TDateTimePicker;
    Label8: TLabel;
    dtpToDate: TDateTimePicker;
    combxOncate1: TComboBox;
    combxOncate2: TComboBox;
    chkbxOnCate: TCheckBox;
    cmbbxDiv: TComboBox;
    edtFindName: TEdit;
    cmbbxKind: TComboBox;
    AdvGridExcelIO1: TAdvGridExcelIO;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure combxOncate1Change(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure btnPreviewClick(Sender: TObject);
    procedure frxReport168GetValue(const VarName: string; var Value: Variant);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxKindChange(Sender: TObject);
    procedure chkbxPeriodClick(Sender: TObject);
    procedure chkbxOnCateClick(Sender: TObject);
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
    StringArray : array of array of string;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure OncateChange1;
    procedure OncateChange2;
  public
    { Public declarations }
  end;

var
  BM168: TBM168;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM168.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [6, 7] then Format.Format := '#,##0';
end;

procedure TBM168.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..7, 10] then ExportCellAsString := True;
  if GridCol in [8, 9] then ExportCellAsString := False;
end;

procedure TBM168.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM168.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM168.btnFindClick(Sender: TObject);
var
  i : integer;
  CodeFlag : TCodeFlag;
  xFromDate, xToDate, xGoodscode : string;
  TrimMaskString1, TrimMaskString2 : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  TrimMaskString1 := StringReplace(TrimMask(edtFindName.Text),'''','''''',[rfReplaceAll]);
  TrimMaskString2 := StringReplace(edtFindName.Text,'''','''''',[rfReplaceAll]);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  GridClear(grdMain);
  Screen.Cursor := crSQLWait;

  SQLText := 'select o.order_date, g.name as goodsname, p.name as pubname, g.writer, '
           + '  b.name as bizname, o.special_flag, o.buydiv_flag, o.buy_rate, o.goods_ea, '
           + '  o.fax_date, o.instock_ea, o.order_flag, o.goodscode '
           + 'from orders o, goods g, biz b, pub p, onlinecategory1 o1, onlinecategory2 o2 '
           + 'where o.orderstate_flag = ''4'' '
           + '  and o.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and o.goodscode = g.goodscode '
           + '  and o.bizcode = b.bizcode '
           + '  and g.pubcode = p.pubcode '
           + '  and g.book_or_not = o1.oncate_kind '
           + '  and g.oncate1_code = o1.oncate1_code '
           + '  and g.book_or_not = o2.oncate_kind '
           + '  and g.oncate1_code = o2.oncate1_code '
           + '  and g.oncate2_code = o2.oncate2_code ';
  if cmbbxDiv.ItemIndex = 0 then begin
    SQLText := SQLText
           + '  and b.name like ''%' + StringReplace(edtFindName.Text, '''', '''''', [rfReplaceAll]) + '%'' ';
  end else if cmbbxDiv.ItemIndex = 1 then begin
    SQLText := SQLText
           + '  and p.name like ''%' + StringReplace(edtFindName.Text, '''', '''''', [rfReplaceAll]) + '%'' ';
  end else if cmbbxDiv.ItemIndex = 2 then begin
    SQLText := SQLText
           + '  and (replace(g.name,'' '','''') like ''%' + TrimMaskString1 + '%'' or g.name like ''%' + TrimMaskString2 + '%'') ';
  end else if cmbbxDiv.ItemIndex = 3 then begin
    xGoodsCode := Code_Divergence(edtFindName.Text, CodeFlag);
    if CodeFlag = cd_ERROR then begin
      Application.MessageBox('도서명(코드)를 정확히 입력하세요!', '확인', MB_OK);
      Exit;
    end;
    case CodeFlag of
      cd_OLD, cd_INBOOK, cd_INGOODS :
        SQLText := SQLText + ' and g.goodscode = ''' + xGoodsCode + ''' ';
      cd_Name :
        SQLText := SQLText + ' and g.name like ''%' + edtFindName.Text + '%'' ';
      cd_EAN8, cd_UPCA, cd_EAN13G, cd_EAN13B, cd_ISBN :
        SQLText := SQLText + ' and g.barcode = ''' + xGoodsCode + ''' ';
      cd_MBOOKS :
        SQLText := SQLText + '  and g.barcode = ''' + xGoodsCode + ''' ';
    end;
  end;
  if chkbxPeriod.Checked then begin
    SQLText := SQLText
           + '  and o.order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  end;
  if chkbxOnCate.Checked then begin
     SQLText := SQLText
           + '  and g.book_or_not = ' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ' '
           + '  and g.oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' ';
    if combxOncate2.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '  and g.oncate2_code = ' + IntToStr(Integer(combxOncate2.Items.Objects[combxOncate2.ItemIndex])) + ' ';
    end;
  end;
  SQLText := SQLText
           + 'order by bizname, goodsname, order_date, pubname, o.special_flag, o.buydiv_flag ';
  try
    with dm1.OraQuery6, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if recordcount = 0 then begin
        Application.MessageBox('검색조건에 맞는 주문서가 존재하지 않습니다',ddcaution,mb_ok);
        dtpFromDate.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount+1;
      end;
      BeginUpdate;
      for i := 1 to recordcount do begin
        Cells[0,i] := IntToStr(i);
        Cells[1,i] := FieldByName('bizname').AsString;
        Cells[2,i] := Copy(FieldByName('order_date').AsString,1,4) + '-'
                    + Copy(FieldByName('order_date').AsString,5,2) + '-'
                    + Copy(FieldByName('order_date').AsString,7,2);
        Cells[3,i] := Copy(FieldByName('fax_date').AsString,1,4) + '-'
                    + Copy(FieldByName('fax_date').AsString,5,2) + '-'
                    + Copy(FieldByName('fax_date').AsString,7,2);
        Cells[4,i] := FieldByName('goodsname').AsString;
        Cells[5,i] := FieldByName('pubname').AsString;
        Cells[6,i] := FieldByName('writer').AsString;
        if FieldByName('special_flag').AsString = '0' then begin
          Cells[7,i] := '일반';
        end else begin
          Cells[7,i] := '특판';
        end;
        Floats[8,i] := FieldByName('Goods_Ea').Ascurrency;
        Floats[9,i] := FieldByName('InStock_Ea').Ascurrency;
        Case FieldByName('order_flag').AsInteger of
          1 : Cells[10,i] := 'FaxServer';
          2 : Cells[10,i] := 'E-Mail';
          3 : Cells[10,i] := 'Fax';
          4 : Cells[10,i] := 'Tel';
        end;
        Cells[11,i] := FieldByName('goodscode').AsString;
        Cells[12,i] := FieldByName('buydiv_flag').AsString;
        Cells[13,i] := FieldByName('special_flag').AsString;
        Next;
      end;
      EndUpdate;
    end;
    grdMain.Row := 1;
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM168.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  aIndex := 0;
  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 11, iRow);
    for i := 1 to iRow do begin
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
      Inc(aIndex);
    end;
    StringDS168.RangeEnd := reCount;
    StringDS168.RangeEndCount := iRow;
    frxReport168.ShowReport;
    //--frxReport168.PrepareReport();
    //--frxReport168.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM168.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  aIndex := 0;
  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 11, iRow);
    for i := 1 to iRow do begin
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
      Inc(aIndex);
    end;
    StringDS168.RangeEnd := reCount;
    StringDS168.RangeEndCount := iRow;
    //--frxReport168.ShowReport;
    frxReport168.PrepareReport();
    frxReport168.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM168.chkbxOnCateClick(Sender: TObject);
begin
  if chkbxOnCate.Checked then begin
    cmbbxKind.Enabled := True;
    combxOncate1.Enabled := True;
    combxOncate2.Enabled := True;

    cmbbxKind.AddItem('도서', TObject(1));
    cmbbxKind.AddItem('문구', TObject(4));
    cmbbxKind.ItemIndex := 0;
    cmbbxKind.OnChange(Self);
  end else begin
    cmbbxKind.Clear;
    cmbbxKind.Enabled := False;
    combxOncate1.Clear;
    combxOncate1.Enabled := False;
    combxOncate2.Clear;
    combxOncate2.Enabled := False;
  end;
end;

procedure TBM168.chkbxPeriodClick(Sender: TObject);
begin
  if chkbxPeriod.Checked then begin
    dtpFromDate.Enabled := True;
    dtpToDate.Enabled := True;
  end else begin
    dtpFromDate.Enabled := False;
    dtpToDate.Enabled := False;
  end;
end;

procedure TBM168.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM168.cmbbxKindChange(Sender: TObject);
begin
  OncateChange1;
  OncateChange2;
end;

procedure TBM168.combxOncate1Change(Sender: TObject);
begin
  OncateChange2;
end;

procedure TBM168.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM168.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(11, 20);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM168.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM168.FormShow(Sender: TObject);
begin
  cmbbxDiv.ItemIndex := 0;
  chkbxPeriod.Checked := True;
  dtpFromDate.Date := Now()-1;
  dtpToDate.Date := Now();
  cmbbxKind.AddItem('도서', TObject(1));
  cmbbxKind.AddItem('음반', TObject(2));
  cmbbxKind.AddItem('문구', TObject(3));
  cmbbxKind.AddItem('잡화', TObject(4));
  cmbbxKind.ItemIndex := 0;

  chkbxOnCate.Checked := True;
  cmbbxKind.OnChange(Self);
  chkbxOnCate.Checked := False;

  edtFindName.SetFocus;
end;

procedure TBM168.frxReport168GetValue(const VarName: string;
  var Value: Variant);
begin
  if cmbbxDiv.ItemIndex = 0 then begin
    if CompareText(VarName, 'kind') = 0 then Value := '출판사명 : ' + edtFindName.Text;
  end else if cmbbxDiv.ItemIndex = 1 then begin
    if CompareText(VarName, 'kind') = 0 then Value := '매입처명 : ' + edtFindName.Text;
  end else if cmbbxDiv.ItemIndex = 2 then begin
    if CompareText(VarName, 'kind') = 0 then Value := '도서명 : ' + edtFindName.Text;
  end;
  if CompareText(VarName, 'branch') = 0 then Value := '주문지점 : ' + cmbbxBranch.Text;
  if chkbxPeriod.Checked then begin
    if CompareText(VarName, 'period') = 0 then Value := '주문기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  end else begin
    if CompareText(VarName, 'period') = 0 then Value := '';
  end;
  if chkbxOnCate.Checked then begin
    if CompareText(VarName, 'cont') = 0 then Value := '내용분류 : ' + combxOncate1.Text + ' > ' + combxOncate2.Text;
  end else begin
    if CompareText(VarName, 'cont') = 0 then Value := '';
  end;

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS168.RecNo];
  if CompareText(VarName, 'bizname') = 0 then Value := StringArray[1][StringDS168.RecNo];
  if CompareText(VarName, 'orderdate') = 0 then Value := StringArray[2][StringDS168.RecNo];
  if CompareText(VarName, 'confirmdate') = 0 then Value := StringArray[3][StringDS168.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[4][StringDS168.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[5][StringDS168.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[6][StringDS168.RecNo];
  if CompareText(VarName, 'gubun') = 0 then Value := StringArray[7][StringDS168.RecNo];
  if CompareText(VarName, 'oquty') = 0 then Value := Add_Comma(StringArray[8][StringDS168.RecNo]);
  if CompareText(VarName, 'bquty') = 0 then Value := Add_Comma(StringArray[9][StringDS168.RecNo]);
  if CompareText(VarName, 'orderkind') = 0 then Value := StringArray[10][StringDS168.RecNo];
end;

procedure TBM168.grdMainClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMain do begin
    if ACol in [1..5] then begin
      UnHideColumns(11, 20);
      SortSettings.Column := ACol;
      QSort;
      grdMain.HideColumns(11, 20);
      AutoNumberCol(0);
      Row := 1;
      SetFocus;
    end;
  end;
end;

procedure TBM168.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3, 7]) then HAlign := taCenter;
  if (ARow > 0) and (Acol in [8, 9]) then HAlign := taRightJustify;
end;

procedure TBM168.OncateChange1;
var
  i : integer;
begin
  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' '
           + 'order by oncate1_code';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    combxOncate1.Clear;
    for i := 1 to RecordCount do begin
      combxOncate1.Items.AddObject(FieldByName('oncate1_name').AsString, TObject(FieldByName('oncate1_code').asInteger));
      Next;
    end;
    combxOncate1.ItemIndex := 0;
  end;
end;

procedure TBM168.OncateChange2;
var
  i : integer;
begin
  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' '
           + 'order by oncate2_code';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    combxOncate2.Clear;
    combxOncate2.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      combxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').asInteger));
      Next;
    end;
    combxOncate2.ItemIndex := 0;
  end;
end;

procedure TBM168.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
