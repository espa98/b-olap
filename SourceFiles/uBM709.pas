unit uBM709;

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
  TBM709 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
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
    Report709: TfrxReport;
    StringDS709: TfrxUserDataSet;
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
    procedure Report709GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    TotalArray : array of array of Currency;
    smoney1, tmoney1 : Currency;
    aPage : integer;
    procedure GridPrint(xKind : integer);
  public
    { Public declarations }
    PublicBranchCode, PublicBizCode, PublicBizName, PublicFromDate, PublicToDate : string;
  end;

var
  BM709: TBM709;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM708, uBM710;

procedure TBM709.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4] then Format.Format := '#,##0';
end;

procedure TBM709.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 5] then ExportCellAsString := True;
  if GridCol in [4] then ExportCellAsString := False;
end;

procedure TBM709.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM709.btnDeleteClick(Sender: TObject);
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
    SQLText := 'delete from settle '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and settle_no = ''' + grdMain.Cells[8, iRow] + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('장부조정 자료를 삭제하였습니다.', '확인', MB_OK);
    btnFind.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('장부조정 자료 삭제에 실패하였습니다.', '확인', MB_OK);
  end;
end;

procedure TBM709.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM709.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);
  Screen.Cursor := crSQLWait;

  GridClear(grdMain);

  SQLText := 'select s.branchcode, s.settle_no, s.bizcode, z.name as bizname, s.settle_date, '
           + '  s.reg_date, s.money, s.memo '
           + 'from settle s, biz z '
           + 'where s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and s.bizcode = z.bizcode '
           + '  and s.settle_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if Length(edtFindBizCode.Text) = 0 then begin
    if Length(edtFindBizName.Text) <> 0 then begin
      SQLText := SQLText
           + '  and z.name like ''%' + edtFindBizName.Text + '%'' ';
    end;
  end else begin
    SQLText := SQLText
           + '  and z.bizcode = ''' + edtFindBizCode.Text + ''' ';
  end;
  SQLText := SQLText
           + 'order by settle_date, bizname ';
  with dm1.OraQuery2, grdMain do begin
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
      Cells[0, i] := inttostr(i);
      Cells[1, i] := FieldByName('bizname').AsString;
      Cells[2, i] := Copy(FieldByName('settle_date').AsString,1,4) + '-' +
                     Copy(FieldByName('settle_date').asString,5,2) + '-' +
                     Copy(FieldByName('settle_date').asString,7,2);
      Cells[3, i] := Copy(FieldByName('reg_date').asString,1,4) + '-' +
                     Copy(FieldByName('reg_date').asString,5,2) + '-' +
                     Copy(FieldByName('reg_date').asString,7,2);
      Floats[4,i] := FieldByName('money').AsCurrency;
      Cells[5, i] := FieldByName('memo').AsString;
      Cells[6, i] := FieldByName('bizcode').AsString;
      Cells[7, i] := FieldByName('branchcode').AsString;
      Cells[8, i] := FieldByName('settle_no').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1, RowCount-1] := '합  계';
    Floats[4,RowCount-1] := ColumnSum(4, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 1;
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM709.btnModifyClick(Sender: TObject);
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
    BM710 := TBM710.Create(Application);
    BM710.xSettleBranchCode := Self.grdMain.Cells[7, iRow];
    BM710.xSettleNo := Self.grdMain.Cells[8, iRow];
    BM710.xSettleBizCode := Self.grdMain.Cells[6, iRow];
    BM710.xSettleSettle_date := StringReplace(Self.grdMain.Cells[2, iRow],'-','',[rfReplaceAll]);
    BM710.ShowModal;
  finally
    BM710.Free;
  end;
  btnFind.OnClick(Self);
end;

procedure TBM709.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM709.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM709.btnRegistClick(Sender: TObject);
begin
  try
    BM708 := TBM708.Create(Application);
    BM708.FormStyle := fsNormal;
    BM708.Visible := False;
    BM708.ShowModal;
  finally
    BM708.Free;
  end;
  btnFind.OnClick(Self);
end;

procedure TBM709.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM709.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM709.FormCreate(Sender: TObject);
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
end;

procedure TBM709.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM709.FormShow(Sender: TObject);
var
  i , nIndex : integer;
begin
  grdMain.HideColumns(6, 13);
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

procedure TBM709.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3]) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 4) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM709.GridPrint(xKind: integer);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  aPage := 0;
  smoney1 := 0;
  tmoney1 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 38) + 1;
    SetLength(StringArray, 6, iRow);
    SetLength(SummaryArray, 1, iSumRow);
    SetLength(TotalArray, 1, iSumRow);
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

      smoney1 := smoney1 + Floats[4, i];
      tmoney1 := tmoney1 + Floats[4, i];
      if (i mod 38) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        TotalArray[0, aSummary] := tmoney1;
        Inc(aSummary);
        smoney1 := 0;
        xSummaryCheck := 'Y';
      end;
    end;

    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := smoney1;
      TotalArray[0, aSummary] := tmoney1;
    end;

    StringDS709.RangeEnd := reCount;
    StringDS709.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report709.ShowReport;
    end else if xKind = 2 then begin
      Report709.PrepareReport();
      Report709.Print;
    end;
    StringArray := Nil;
    SummaryArray := Nil;
    TotalArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM709.Report709GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then Value := '매입처명 : ' + edtFindBizName.Text;
  if CompareText(VarName, 'kind2') = 0 then Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branchname') = 0 then Value := cmbbxBranch.Text;
  if CompareText(VarName, 'printdate') = 0 then Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS709.RecNo];
  if CompareText(VarName, 'name') = 0 then Value := StringArray[1][StringDS709.RecNo];
  if CompareText(VarName, 'date1') = 0 then Value := StringArray[2][StringDS709.RecNo];
  if CompareText(VarName, 'date2') = 0 then Value := StringArray[3][StringDS709.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[4][StringDS709.RecNo];
  if CompareText(VarName, 'mark') = 0 then Value := StringArray[5][StringDS709.RecNo];

  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));

  if CompareText(VarName, 'tmoney1') = 0 then begin
    Value := Add_Comma(CurrToStr(TotalArray[0][aPage]));
    Inc(aPage);
  end;
end;

end.
