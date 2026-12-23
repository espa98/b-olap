unit uBM651;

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
  TBM651 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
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
    Label34: TLabel;
    edtFindBizName: TEdit;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    btnDetail2: TLMDButton;
    btnDetail: TLMDButton;
    Report651: TfrxReport;
    StringDS651: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    cmbbxKind1: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnDetailClick(Sender: TObject);
    procedure btnDetail2Click(Sender: TObject);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure Report651GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    TotalArray : array of array of Currency;
    smoney1, smoney2, smoney3, smoney4, smoney5, smoney6, smoney7 : Currency;
    tmoney1, tmoney2, tmoney3, tmoney4, tmoney5, tmoney6, tmoney7 : Currency;
    aPage : integer;
    procedure GridPrint(xKind : integer);
  public
    { Public declarations }
  end;

var
  BM651: TBM651;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM652, uBM653;

procedure TBM651.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..8] then Format.Format := '#,##0';
end;

procedure TBM651.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := True;
  if GridCol in [4..8] then ExportCellAsString := False;
end;

procedure TBM651.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM651.btnDetail2Click(Sender: TObject);
var
  ARow : integer;
begin
  ARow := grdMain.Row;
  BM653 := TBM653.Create(Self);
  try
    BM653.PublicBizCode := grdMain.Cells[3, ARow];
    BM653.PublicBizName := grdMain.Cells[2, ARow];
    BM653.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM653.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM653.ShowModal;
  finally
    BM653.Free;
    grdMain.SetFocus;
  end;
end;

procedure TBM651.btnDetailClick(Sender: TObject);
begin
  grdMain.OnDblClickCell(Self, grdMain.Row, grdMain.Col);
end;

procedure TBM651.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM651.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('판매일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select b.branchcode, b.nickname as branchname, z.name as bizname, z.bizcode, '
             + '  sum(s.sale_ea) as sale_ea, sum(s.sale_price) as sale_price, '
             + '  sum(s.sale_discount) as sale_discount, sum(s.sale_cost) as sale_cost, '
             + '  sum(s.sale_buy) as sale_buy '
             + 'from biz z, branch b, '
             + '    (select s.branchcode, s.bizcode, '
             + '       sum(s.ea) as sale_ea, '
             + '       sum(s.ea * s.price) as sale_price, '
             + '       sum((s.ea * s.price) - (s.ea * s.dc_price)) as sale_discount, '
             + '       sum(s.ea * s.dc_price) as sale_cost, '
             + '       sum(trunc(s.ea * s.price * s.buy_rate * 0.01)) as sale_buy '
             + '     from (select * from salede union all select * from tsalede) s, goods g '
             + '     where s.goodscode = g.goodscode '
             + '       and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '       and s.salediv_flag in (''1'', ''2'') ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText := SQLText
             + '       and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText := SQLText
              + '      and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + '     group by s.branchcode, s.bizcode) s '
             + 'where b.branchcode = s.branchcode '
             + '  and z.bizcode = s.bizcode ';
    if Length(Trim(edtFindBizName.Text)) <> 0 then begin
      SQLText := SQLText + ' and z.name like ''%' + edtFindBizName.Text + '%'' ';
    end;
    SQLText := SQLText
             + 'group by b.branchcode, b.nickname, z.name, z.bizcode '
             + 'order by z.name, z.bizcode, b.branchcode ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+3;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := IntToStr(i);
          Cells[1, i+1] := FieldByName('branchname').AsString;
          Cells[2, i+1] := FieldByName('bizname').AsString;
          Cells[3, i+1] := FieldByName('bizcode').AsString;
          Floats[4,i+1] := FieldByName('sale_ea').AsCurrency;
          Floats[5,i+1] := FieldByName('sale_price').AsCurrency;
          Floats[6,i+1] := FieldByName('sale_discount').AsCurrency;
          Floats[7,i+1] := FieldByName('sale_cost').AsCurrency;
          Floats[8,i+1] := FieldByName('sale_buy').AsCurrency;

          if (Floats[5,i+1] = 0) or (Floats[8,i+1] = 0) then begin
            Cells[9, i+1] := '0';
          end else begin
            Cells[9, i+1] := Format('%5.2f',[Floats[8,i+1] / Floats[5,i+1] * 100]); ;
          end;
          if (Floats[7,i+1] = 0) or (Floats[8,i+1] = 0) then begin
            Cells[10, i+1] := '0';
          end else begin
            Cells[10, i+1] := Format('%5.2f',[Floats[8,i+1] / Floats[7,i+1] * 100]); ;
          end;

          Cells[19, i+1] := FieldByName('branchcode').AsString;
          Cells[20,i+1] := FieldByName('bizcode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
        Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
        Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-2);

        if (Floats[5, RowCount-1] = 0) or (Floats[8, RowCount-1] = 0) then begin
          Cells[9, RowCount-1] := '0';
        end else begin
          Cells[9, RowCount-1] := Format('%5.2f',[Floats[8, RowCount-1] / Floats[5, RowCount-1] * 100]); ;
        end;
        if (Floats[7, RowCount-1] = 0) or (Floats[8, RowCount-1] = 0) then begin
          Cells[10, RowCount-1] := '0';
        end else begin
          Cells[10, RowCount-1] := Format('%5.2f',[Floats[8, RowCount-1] / Floats[7, RowCount-1] * 100]); ;
        end;

        FloatingFooter.Invalidate;
      end;
    end;
    Application.ProcessMessages;
    Screen.Cursor := crDefault;
    grdMain.Row := 2;
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM651.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM651.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM651.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM651.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM651.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(11, 21);

  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0..3, 6..8]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(4, 0, 2, 1);
    Cells[4, 1] := '수량';
    Cells[5, 1] := '금액';
    MergeCells(9, 0, 2, 1);
    Cells[9, 1] := '정가';
    Cells[10,1] := '판매가';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind1.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind1.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind1.ItemIndex := 0;
  end;
end;

procedure TBM651.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM651.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindBizName.SetFocus;
end;

procedure TBM651.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdMain.Row := ARow;
  BM652 := TBM652.Create(Self);
  try
    BM652.PublicBranchCode := grdMain.Cells[19, ARow];
    BM652.PublicBizCode := grdMain.Cells[3, ARow];
    BM652.PublicBizName := grdMain.Cells[2, ARow];
    BM652.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM652.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM652.ShowModal;
  finally
    BM652.Free;
    grdMain.SetFocus;
  end;
end;

procedure TBM651.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 3, 9, 10]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..8]) then HAlign := taRightJustify;
end;

procedure TBM651.GridPrint(xKind: integer);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  smoney1 := 0;
  smoney2 := 0;
  smoney3 := 0;
  smoney4 := 0;
  smoney5 := 0;
  smoney6 := 0;
  smoney7 := 0;

  tmoney1 := 0;
  tmoney2 := 0;
  tmoney3 := 0;
  tmoney4 := 0;
  tmoney5 := 0;
  tmoney6 := 0;
  tmoney7 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 11, iRow);
    SetLength(SummaryArray, 7, iSumRow);
    SetLength(TotalArray, 7, iSumRow);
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

      if Cells[4, i+1] <> '' then smoney1 := smoney1 + Floats[4, i+1];
      if Cells[5, i+1] <> '' then smoney2 := smoney2 + Floats[5, i+1];
      if Cells[6, i+1] <> '' then smoney3 := smoney3 + Floats[6, i+1];
      if Cells[7, i+1] <> '' then smoney4 := smoney4 + Floats[7, i+1];
      if Cells[8, i+1] <> '' then smoney5 := smoney5 + Floats[8, i+1];
      if Cells[9, i+1] <> '' then smoney6 := smoney5/smoney2*100;
      if Cells[10,i+1] <> '' then smoney7 := smoney5/smoney4*100;

      if Cells[4, i+1] <> '' then tmoney1 := tmoney1 + Floats[4, i+1];
      if Cells[5, i+1] <> '' then tmoney2 := tmoney2 + Floats[5, i+1];
      if Cells[6, i+1] <> '' then tmoney3 := tmoney3 + Floats[6, i+1];
      if Cells[7, i+1] <> '' then tmoney4 := tmoney4 + Floats[7, i+1];
      if Cells[8, i+1] <> '' then tmoney5 := tmoney5 + Floats[8, i+1];
      if Cells[9, i+1] <> '' then tmoney6 := tmoney5/tmoney2*100;
      if Cells[10,i+1] <> '' then tmoney7 := tmoney5/tmoney2*100;
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        SummaryArray[1, aSummary] := smoney2;
        SummaryArray[2, aSummary] := smoney3;
        SummaryArray[3, aSummary] := smoney4;
        SummaryArray[4, aSummary] := smoney5;
        SummaryArray[5, aSummary] := smoney6;
        SummaryArray[6, aSummary] := smoney7;

        TotalArray[0, aSummary] := tmoney1;
        TotalArray[1, aSummary] := tmoney2;
        TotalArray[2, aSummary] := tmoney3;
        TotalArray[3, aSummary] := tmoney4;
        TotalArray[4, aSummary] := tmoney5;
        TotalArray[5, aSummary] := tmoney6;
        TotalArray[6, aSummary] := tmoney7;
        Inc(aSummary);
        smoney1 := 0;
        smoney2 := 0;
        smoney3 := 0;
        smoney4 := 0;
        smoney5 := 0;
        smoney6 := 0;
        smoney7 := 0;
        xSummaryCheck := 'Y';
      end;
    end;

    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := smoney1;
      SummaryArray[1, aSummary] := smoney2;
      SummaryArray[2, aSummary] := smoney3;
      SummaryArray[3, aSummary] := smoney4;
      SummaryArray[4, aSummary] := smoney5;
      SummaryArray[5, aSummary] := smoney6;
      SummaryArray[6, aSummary] := smoney7;

      TotalArray[0, aSummary] := tmoney1;
      TotalArray[1, aSummary] := tmoney2;
      TotalArray[2, aSummary] := tmoney3;
      TotalArray[3, aSummary] := tmoney4;
      TotalArray[4, aSummary] := tmoney5;
      TotalArray[5, aSummary] := tmoney6;
      TotalArray[6, aSummary] := tmoney7;
    end;

    StringDS651.RangeEnd := reCount;
    StringDS651.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report651.ShowReport;
    end else if xKind = 2 then begin
      Report651.PrepareReport();
      Report651.Print;
    end;
    StringArray := Nil;
    SummaryArray := Nil;
    TotalArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM651.Report651GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then  Value := '매입처명 : ' + edtFindBizName.Text;
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := '지점명 : ' + cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS651.RecNo];
  if CompareText(VarName, 'branchname') = 0 then Value := StringArray[1][StringDS651.RecNo];
  if CompareText(VarName, 'bizname') = 0 then Value := StringArray[2][StringDS651.RecNo];
  if CompareText(VarName, 'bizcode') = 0 then Value := StringArray[3][StringDS651.RecNo];
  if CompareText(VarName, 'ea1') = 0 then Value := StringArray[4][StringDS651.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[5][StringDS651.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[6][StringDS651.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[7][StringDS651.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[8][StringDS651.RecNo];
  if CompareText(VarName, 'per1') = 0 then Value := StringArray[9][StringDS651.RecNo];
  if CompareText(VarName, 'per2') = 0 then Value := StringArray[10][StringDS651.RecNo];

  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'smoney2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'smoney3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'smoney4') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'smoney5') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[4][aPage]));
  if CompareText(VarName, 'smoney6') = 0 then Value := Format('%5.2f', [SummaryArray[4][aPage]/SummaryArray[1][aPage]*100]);  //--Add_Comma(CurrToStr(SummaryArray[5][aPage]));
  if CompareText(VarName, 'smoney7') = 0 then Value := Format('%5.2f', [SummaryArray[4][aPage]/SummaryArray[3][aPage]*100]);  //--Add_Comma(CurrToStr(SummaryArray[6][aPage]));

  if CompareText(VarName, 'tmoney1') = 0 then Value := Add_Comma(CurrToStr(TotalArray[0][aPage]));
  if CompareText(VarName, 'tmoney2') = 0 then Value := Add_Comma(CurrToStr(TotalArray[1][aPage]));
  if CompareText(VarName, 'tmoney3') = 0 then Value := Add_Comma(CurrToStr(TotalArray[2][aPage]));
  if CompareText(VarName, 'tmoney4') = 0 then Value := Add_Comma(CurrToStr(TotalArray[3][aPage]));
  if CompareText(VarName, 'tmoney5') = 0 then Value := Add_Comma(CurrToStr(TotalArray[4][aPage]));
  if CompareText(VarName, 'tmoney6') = 0 then Value := Format('%5.2f', [TotalArray[4][aPage]/TotalArray[1][aPage]*100]);  //--Add_Comma(CurrToStr(TotalArray[5][aPage]));
  if CompareText(VarName, 'tmoney7') = 0 then begin
    Value := Format('%5.2f', [TotalArray[4][aPage]/TotalArray[3][aPage]*100]);  //--Add_Comma(CurrToStr(TotalArray[6][aPage]));
    Inc(aPage);
  end;
end;

end.
