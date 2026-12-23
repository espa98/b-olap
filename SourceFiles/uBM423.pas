unit uBM423;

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
  TBM423 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    grdMain: TAdvStringGrid;
    btnRegist: TLMDButton;
    btnModify: TLMDButton;
    lblBranchName: TLabel;
    btnFind: TLMDButton;
    Label6: TLabel;
    StatusBar1: TStatusBar;
    Label11: TLabel;
    btnDelete: TLMDButton;
    Label52: TLabel;
    dtpFromDate: TDateTimePicker;
    Label17: TLabel;
    dtpToDate: TDateTimePicker;
    Label34: TLabel;
    edtFindBizName: TEdit;
    cmbbxBranch: TComboBox;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    edtFindBizCode: TEdit;
    Report423: TfrxReport;
    StringDS423: TfrxUserDataSet;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnFindClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnModifyClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure Report423GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    TotalArray : array of array of Currency;
    smoney1, smoney2, smoney3, smoney4, smoney5, smoney6 : Currency;
    tmoney1, tmoney2, tmoney3, tmoney4, tmoney5, tmoney6 : Currency;
    aPage : integer;
    procedure GridPrint(xKind : integer);
  public
    { Public declarations }
    PublicBranchCode, PublicBizCode, PublicBizName, PublicFromDate, PublicToDate : string;
  end;

var
  BM423: TBM423;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM424, uBM425;

procedure TBM423.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [3..8] then Format.Format := '#,##0';
end;

procedure TBM423.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..2] then ExportCellAsString := True;
  if GridCol in [3..8] then ExportCellAsString := False;
end;

procedure TBM423.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM423.btnDeleteClick(Sender: TObject);
var
  iRow : integer;
begin
  //--마감확인
  iRow := grdMain.Row;
  SQLText := 'select m_flag from closing '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   and yearmonth = ''' + Copy(grdMain.Cells[2, iRow],1,4) + Copy(grdMain.Cells[2, iRow],6,2) + ''' ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      if FieldByName('m_flag').AsString = '1' then begin
        Application.MessageBox('마감된 자료입니다.', '확인', MB_OK);
        grdMain.SetFocus;
        Exit;
      end;
    end;
  end;

  if Application.MessageBox('삭제하시겠습니까?.', '확인', MB_YESNO) = IDNO then Exit;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'delete from bill '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and bizcode = ''' + grdMain.Cells[10, iRow] + ''' '
             + '  and bill_date = ''' + StringReplace(grdMain.Cells[2, iRow],'-','',[rfReplaceAll]) + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('수금 자료를 삭제하였습니다.', '확인', MB_OK);
    btnFind.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('수금 자료 삭제에 실패하였습니다.', '확인', MB_OK);
  end;
end;

procedure TBM423.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM423.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);
  Screen.Cursor := crSQLWait;

  GridClear(grdMain);

  SQLText := 'select b.bizcode, z.name as bizname, to_date(b.bill_date,''yyyy-mm-dd'') as bill_date, '
           + '  b.cash_money, b.online_money, b.card_money, b.coupon_money, b.dc_money, b.fee, b.memo '
           + 'from bill b, biz z '
           + 'where b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and b.bizcode = z.bizcode '
           + '  and b.bill_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if Length(edtFindBizCode.Text) = 0 then begin
    if Length(edtFindBizName.Text) <> 0 then begin
      SQLText := SQLText
           + '  and z.name like ''' + edtFindBizName.Text + '%'' ';
    end;
  end else begin
    SQLText := SQLText
           + '  and z.bizcode = ''' + edtFindBizCode.Text + ''' ';
  end;
  SQLText := SQLText
           + 'order by bill_date, bizname ';
  with dm1.OraQuery6, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 3;
      Application.MessageBox('조회된 내용이 없습니다.', '확인', MB_OK);
      Exit;
    end;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('bizname').AsString;
      Dates[2, i] := FieldByName('bill_date').AsDateTime;
      Floats[3,i] := FieldByName('cash_money').AsFloat;
      Floats[4,i] := FieldByName('online_money').AsFloat;
      Floats[5,i] := FieldByName('card_money').AsFloat;
      Floats[6,i] := FieldByName('coupon_money').AsFloat;
      Floats[7,i] := FieldByName('dc_money').AsFloat;
      Floats[8,i] := FieldByName('fee').AsFloat;
      Cells[9, i] := FieldByName('memo').AsString;

      Cells[10,i] := FieldByName('bizcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1, RowCount-1] := '합  계';
    Floats[3,RowCount-1] := ColumnSum(3, 1, RowCount-2);
    Floats[4,RowCount-1] := ColumnSum(4, 1, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 1, RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6, 1, RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 1;
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM423.btnModifyClick(Sender: TObject);
var
  iRow : integer;
begin
  //--마감확인
  iRow := grdMain.Row;
  SQLText := 'select m_flag from closing '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   and yearmonth = ''' + Copy(grdMain.Cells[2, iRow],1,4) + Copy(grdMain.Cells[2, iRow],6,2) + ''' ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      if FieldByName('m_flag').AsString = '1' then begin
        Application.MessageBox('마감된 자료입니다.', '확인', MB_OK);
        grdMain.SetFocus;
        Exit;
      end;
    end;
  end;

  try
    BM425 := TBM425.Create(Application);
    BM425.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM425.PublicBizCode := Self.grdMain.Cells[10, iRow];
    BM425.PublicBillDate := Self.grdMain.Cells[2, iRow];
    BM425.ShowModal;
  finally
    BM425.Free;
  end;
  btnFind.OnClick(Self);
end;

procedure TBM423.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM423.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM423.btnRegistClick(Sender: TObject);
begin
  try
    BM424 := TBM424.Create(Application);
    BM424.FormStyle := fsNormal;
    BM424.Visible := False;
    BM424.ShowModal;
  finally
    BM424.Free;
  end;
  btnFind.OnClick(Self);
end;

procedure TBM423.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM423.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM423.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(10, 20);

  nIndex := 0;
  if MainForm.UserLevel3 = 'N' then begin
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
  end else begin
    SQLText := 'select * from branch where branchcode = ''' + MainForm.UserBranchCode + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxBranch.Clear;
      cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      cmbbxBranch.ItemIndex := nIndex;
    end;
  end;
end;

procedure TBM423.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM423.FormShow(Sender: TObject);
var
  i , nIndex : integer;
begin
  if Length(Trim(PublicBizCode)) <> 0 then begin
    nIndex := 0;
    for i := 0 to cmbbxBranch.Items.Count-1 do begin
      if IntToStr(Integer(cmbbxBranch.Items.Objects[i])) = PublicBranchCode then nIndex := i;
    end;
    cmbbxBranch.ItemIndex := nIndex;
    edtFindBizName.Text := PublicBizName;
    edtFindBizCode.Text := PublicBizCode;
    dtpFromDate.Date := StrToDate(PublicFromDate);
    dtpToDate.Date := StrToDate(PublicToDate);
    btnFind.OnClick(Self);
  end else begin
    dtpFromDate.Date := IncMonth(Now(),-1);
    dtpToDate.Date := Now();
    edtFindBizCode.Clear;
    dtpFromDate.SetFocus;
  end;
end;

procedure TBM423.grdMainClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMain do begin
    if ACol in [1, 2] then begin
      UnHideColumns(10, 20);
      SortSettings.Column := ACol;
      QSort;
      HideColumns(10, 20);
      AutoNumberCol(0);
    end;
  end;
end;

procedure TBM423.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3..8]) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM423.GridPrint(xKind: integer);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  smoney1 := 0;
  smoney2 := 0;
  smoney3 := 0;
  smoney4 := 0;
  smoney5 := 0;
  smoney6 := 0;
  tmoney1 := 0;
  tmoney2 := 0;
  tmoney3 := 0;
  tmoney4 := 0;
  tmoney5 := 0;
  tmoney6 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 24) + 1;
    SetLength(StringArray, 10, iRow);
    SetLength(SummaryArray, 6, iSumRow);
    SetLength(TotalArray, 6, iSumRow);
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

      smoney1 := smoney1 + Floats[3, i];
      tmoney1 := tmoney1 + Floats[3, i];
      smoney2 := smoney2 + Floats[4, i];
      tmoney2 := tmoney2 + Floats[4, i];
      smoney3 := smoney3 + Floats[5, i];
      tmoney3 := tmoney3 + Floats[5, i];
      smoney4 := smoney4 + Floats[6, i];
      tmoney4 := tmoney4 + Floats[6, i];
      smoney5 := smoney5 + Floats[7, i];
      tmoney5 := tmoney5 + Floats[7, i];
      smoney6 := smoney6 + Floats[8, i];
      tmoney6 := tmoney6 + Floats[8, i];
      if (i mod 24) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        TotalArray[0, aSummary] := tmoney1;
        SummaryArray[1, aSummary] := smoney2;
        TotalArray[1, aSummary] := tmoney2;
        SummaryArray[2, aSummary] := smoney3;
        TotalArray[2, aSummary] := tmoney3;
        SummaryArray[3, aSummary] := smoney4;
        TotalArray[3, aSummary] := tmoney4;
        SummaryArray[4, aSummary] := smoney5;
        TotalArray[4, aSummary] := tmoney5;
        SummaryArray[5, aSummary] := smoney6;
        TotalArray[5, aSummary] := tmoney6;
        Inc(aSummary);
        smoney1 := 0;
        smoney2 := 0;
        smoney3 := 0;
        smoney4 := 0;
        smoney5 := 0;
        smoney6 := 0;
        xSummaryCheck := 'Y';
      end;
    end;

    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := smoney1;
      TotalArray[0, aSummary] := tmoney1;
      SummaryArray[1, aSummary] := smoney2;
      TotalArray[1, aSummary] := tmoney2;
      SummaryArray[2, aSummary] := smoney3;
      TotalArray[2, aSummary] := tmoney3;
      SummaryArray[3, aSummary] := smoney4;
      TotalArray[3, aSummary] := tmoney4;
      SummaryArray[4, aSummary] := smoney5;
      TotalArray[4, aSummary] := tmoney5;
      SummaryArray[5, aSummary] := smoney6;
      TotalArray[5, aSummary] := tmoney6;
    end;

    StringDS423.RangeEnd := reCount;
    StringDS423.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report423.ShowReport;
    end else if xKind = 2 then begin
      Report423.PrepareReport();
      Report423.Print;
    end;
    StringArray := Nil;
    SummaryArray := Nil;
    TotalArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM423.Report423GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then Value := '매출처명 : ' + edtFindBizName.Text;
  if CompareText(VarName, 'kind2') = 0 then Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branchname') = 0 then Value := cmbbxBranch.Text;
  if CompareText(VarName, 'printdate') = 0 then Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS423.RecNo];
  if CompareText(VarName, 'name') = 0 then Value := StringArray[1][StringDS423.RecNo];
  if CompareText(VarName, 'date1') = 0 then Value := StringArray[2][StringDS423.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[3][StringDS423.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[4][StringDS423.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[5][StringDS423.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[6][StringDS423.RecNo];
  if CompareText(VarName, 'money5') = 0 then Value := StringArray[7][StringDS423.RecNo];
  if CompareText(VarName, 'money6') = 0 then Value := StringArray[8][StringDS423.RecNo];
  if CompareText(VarName, 'mark') = 0 then Value := StringArray[9][StringDS423.RecNo];

  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'smoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'smoney3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'smoney4') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'smoney5') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[4][aPage]));
  if CompareText(VarName, 'smoney6') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[5][aPage]));

  if CompareText(VarName, 'tmoney1') = 0 then Value := Add_Comma(CurrToStr(TotalArray[0][aPage]));
  if CompareText(VarName, 'tmoney2') = 0 then Value := Add_Comma(CurrToStr(TotalArray[1][aPage]));
  if CompareText(VarName, 'tmoney3') = 0 then Value := Add_Comma(CurrToStr(TotalArray[2][aPage]));
  if CompareText(VarName, 'tmoney4') = 0 then Value := Add_Comma(CurrToStr(TotalArray[3][aPage]));
  if CompareText(VarName, 'tmoney5') = 0 then Value := Add_Comma(CurrToStr(TotalArray[4][aPage]));
  if CompareText(VarName, 'tmoney6') = 0 then begin
    Value := Add_Comma(CurrToStr(TotalArray[5][aPage]));
    Inc(aPage);
  end;
end;

end.
