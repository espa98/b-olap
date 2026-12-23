unit uBM774_3;

interface

uses
  GUnit,
  ShellAPI, ShlObj, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass;

type
  TBM774_3 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    grdMain: TAdvStringGrid;
    btnFind: TLMDButton;
    Label6: TLabel;
    StatusBar1: TStatusBar;
    Label11: TLabel;
    Label52: TLabel;
    dtpFromDate: TDateTimePicker;
    Label17: TLabel;
    dtpToDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    Label3: TLabel;
    Label7: TLabel;
    grdDetail: TAdvStringGrid;
    lblMessage: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report753: TfrxReport;
    StringDS753: TfrxUserDataSet;
    cmbbxKind: TComboBox;
    cmbbxKind3: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure Report753GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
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
    SaveFiles : string;
    PublicBranchCode : string;
    PublicBranchCodeIndex, PublicKindIndex, PublicBranchBranchIndex : integer;
  end;

var
  BM774_3: TBM774_3;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM705, uBM707;

procedure TBM774_3.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..9] then Format.Format := '#,##0';
end;

procedure TBM774_3.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := True;
  if GridCol in [4..9] then ExportCellAsString := False;
end;

procedure TBM774_3.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM774_3.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM774_3.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);
  Screen.Cursor := crSQLWait;

  GridClear(grdMain);

  SQLText := 'select b.branchcode, b.nickname as branchname, z.bizcode, z.name as bizname, '
           + '  sum(p.cash_money) as cash_money, sum(p.draft_money) as draft_money, '
           + '  sum(p.online_money) as online_money, '
           + '  sum(p.settle_money) as settle_money, sum(p.account_money) as account_money '
           + 'from branch b, biz z, '
           + '    (select branchcode, bizcode, '
           + '        sum(co_ca_decisionmoney + ca_ca_decisionmoney) as cash_money, '
           + '        sum(co_dr_decisionmoney + ca_dr_decisionmoney) as draft_money, '
           + '        sum(co_on_decisionmoney + ca_on_decisionmoney) as online_money, '
           + '        0 as settle_money, 0 as account_money '
           + '      from pay p '
           + '      where pay_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      group by branchcode, bizcode '
           + '     union all '
           + '      select branchcode, bizcode, 0 as cash_money, 0 as draft_money, 0 as online_money, '
           + '        sum(money) settle_money, 0 as account_money '
           + '      from settle '
           + '      where settle_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      group by branchcode, bizcode '
           + '     union all '
           + '      select branchcode, bizcode, 0 as cash_money, 0 as draft_money, 0 as online_money, '
           + '        0 as settle_money, sum(dd_settle_money) as account_money '
           + '      from account_compare '
           + '      where compare_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      group by branchcode, bizcode '
           + '     ) p '
           + 'where p.branchcode = b.branchcode '
           + '  and p.bizcode = z.bizcode ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '  and b.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '  and b.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '  and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '  and z.biz_kind = ''' + IntToStr(cmbbxKind.ItemIndex) + ''' ';
  end;
  SQLText := SQLText
           + 'group by b.branchcode, b.nickname, z.bizcode, z.name '
           + 'order by bizname, branchcode ';
  with dm1.OraQuery4, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 4;
      Application.MessageBox('조회된 내용이 없습니다.', '확인', MB_OK);
      Screen.Cursor := crDefault;
      Exit;
    end;
    RowCount := RecordCount+3;
    BeginUpdate;
    for i := 2 to RecordCount+1 do begin
      Cells[0, i] := inttostr(i-1);
      Cells[1, i] := FieldByName('branchname').AsString;
      Cells[2, i] := FieldByName('bizname').AsString;
      Cells[3, i] := FieldByName('bizcode').AsString;
      Floats[4,i] := FieldByName('cash_money').AsCurrency;
      Floats[5,i] := FieldByName('draft_money').AsCurrency;
      Floats[6,i] := FieldByName('online_money').AsCurrency;
      Floats[7,i] := Floats[4, i] + Floats[5, i] + Floats[6, i];
      Floats[8,i] := FieldByName('settle_money').AsCurrency;
      Floats[9,i] := FieldByName('account_money').AsCurrency;

      Cells[10,i] := FieldByName('branchcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1, RowCount-1] := '합  계';
    Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
    Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 2;
    OnRowChanging(Sender, 0, 2, Allow);
    Row := 2;
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM774_3.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM774_3.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM774_3.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM774_3.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM774_3.FormCreate(Sender: TObject);
var
  i : integer;
begin
  with grdMain do begin
    for i := 0 to 3 do MergeCells(i,0,1,2);
    MergeCells(4,0,4,1);
    Cells[4,1] := '수시지불';
    Cells[5,1] := '지불공제';
    Cells[6,1] := '정기지불';
    Cells[7,1] := '합계금액';
    for i := 8 to 9 do MergeCells(i,0,1,2);
  end;

  with grdDetail do begin
    for i := 0 to 1 do MergeCells(i,0,1,2);
    MergeCells(2,0,4,1);
    Cells[2,1] := '수시지불';
    Cells[3,1] := '지불공제';
    Cells[4,1] := '정기지불';
    Cells[5,1] := '합계금액';
    for i := 6 to 8 do MergeCells(i,0,1,2);
  end;
end;

procedure TBM774_3.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM774_3.FormShow(Sender: TObject);
var
  i : integer;
begin
  cmbbxBranch.ItemIndex := 0;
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
        Next;
      end;
      cmbbxBranch.ItemIndex := PublicBranchCodeIndex;
    end;
  end else begin
    SQLText := 'select * from branch where branchcode = ''' + PublicBranchCode + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxBranch.Clear;
      cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      cmbbxBranch.ItemIndex := PublicBranchCodeIndex;
    end;
  end;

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
    cmbbxKind.ItemIndex := PublicKindIndex;
  end;

  SQLText := 'select * from branch_branch order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind3.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind3.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind3.ItemIndex := PublicBranchBranchIndex;
  end;
  if (MainForm.UserLevel3 <> 'N') then begin
    cmbbxKind3.Visible := False;
    cmbbxKind3.Enabled := False;
  end else begin
    cmbbxKind3.Visible := True;
    cmbbxKind3.Enabled := True;
  end;

  btnFind.OnClick(Self);
end;

procedure TBM774_3.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 1) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..7]) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM774_3.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 3) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..9]) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM774_3.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);
  lblMessage.Caption := '지점명 : ' + grdMain.Cells[1, NewRow] + '     '
                      + '매입처명 : ' + grdMain.Cells[2, NewRow];

  Screen.Cursor := crSQLWait;

  GridClear(grdDetail);
  grdDetail.Refresh;
  SQLText := 'select pay_date, '
           + '  sum(money1) as money1, sum(money2) as money2, sum(money3) as money3, '
           + '  sum(money7) as money7, sum(money8) as money8, '
           + '  (memo1 || memo2 || memo3) as memo '
           + 'from (select to_date(pay_date, ''yyyy-mm-dd'') as pay_date, '
           + '        (co_ca_decisionmoney + ca_ca_decisionmoney) as money1, '
           + '        (co_dr_decisionmoney + ca_dr_decisionmoney) as money2, '
           + '        (co_on_decisionmoney + ca_on_decisionmoney) as money3, '
           + '        0 as money7, 0 as money8, memo as memo1, '''' as memo2, '''' as memo3 '
           + '      from pay '
           + '      where branchcode = ''' + grdMain.Cells[10, NewRow] + ''' '
           + '        and bizcode = ''' + grdMain.Cells[3, NewRow] + ''' '
           + '        and pay_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '     union all '
           + '      select to_date(settle_date, ''yyyy-mm-dd'') as pay_date, '
           + '        0 as money1, 0 as money2, 0 as money3, '
           + '        money as money7, 0 as money8, '''' as memo1, memo as memo2, '''' as memo3 '
           + '      from settle '
           + '      where branchcode = ''' + grdMain.Cells[10, NewRow] + ''' '
           + '        and bizcode = ''' + grdMain.Cells[3, NewRow] + ''' '
           + '        and settle_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and money <> 0 '
           + '     union all '
           + '      select to_date(compare_date, ''yyyy-mm-dd'') as pay_date, '
           + '        0 as money1, 0 as money2, 0 as money3, '
           + '        0 as money7, dd_settle_money as moneu8, '''' as memo1, '''' as memo2, memo as memo3 '
           + '      from account_compare '
           + '      where branchcode = ''' + grdMain.Cells[10, NewRow] + ''' '
           + '        and bizcode = ''' + grdMain.Cells[3, NewRow] + ''' '
           + '        and compare_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and dd_settle_money <> 0 '
           + '     ) '
           + 'group by pay_date, memo1, memo2, memo3 '
           + 'order by pay_date ';
  with dm1.OraQuery7, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 4;
    end else begin
      RowCount := RecordCount + 3;
      BeginUpdate;
      for i := 2 to RecordCount+1 do begin
        Cells[0,  i] := IntToStr(i-1);
        Dates[1,  i] := FieldByName('pay_date').AsDateTime;
        Floats[2, i] := FieldByName('money1').AsCurrency;
        Floats[3, i] := FieldByName('money2').AsCurrency;
        Floats[4, i] := FieldByName('money3').AsCurrency;
        Floats[5, i] := Floats[2, i] + Floats[3, i] + Floats[4, i];
        Floats[6, i] := FieldByName('money7').AsCurrency;
        Floats[7, i] := FieldByName('money8').AsCurrency;
        Cells[8,  i] := StringReplace(FieldByName('memo').AsString,#10#10,' ',[rfReplaceAll]);
        Next;
      end;
      EndUpdate;

      Cells[1,  RowCount-1] := '합계';
      Floats[2, RowCount-1] := ColumnSum(2, 2,RowCount-2);
      Floats[3, RowCount-1] := ColumnSum(3, 2,RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 2,RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 2,RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 2,RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 2,RowCount-2);
      FloatingFooter.Invalidate;
      Row := 2;
    end;
  end;
  Application.ProcessMessages;
  Screen.Cursor := crDefault;
end;

procedure TBM774_3.GridPrint(xKind: integer);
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

  tmoney1 := 0;
  tmoney2 := 0;
  tmoney3 := 0;
  tmoney4 := 0;
  tmoney5 := 0;
  tmoney6 := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 10, iRow);
    SetLength(SummaryArray, 6, iSumRow);
    SetLength(TotalArray, 6, iSumRow);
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

      if Cells[4, i+1] <> '' then smoney1 := smoney1 + Floats[4, i+1];
      if Cells[5, i+1] <> '' then smoney2 := smoney2 + Floats[5, i+1];
      if Cells[6, i+1] <> '' then smoney3 := smoney3 + Floats[6, i+1];
      if Cells[7, i+1] <> '' then smoney4 := smoney4 + Floats[7, i+1];
      if Cells[8, i+1] <> '' then smoney5 := smoney5 + Floats[8, i+1];
      if Cells[9, i+1] <> '' then smoney6 := smoney6 + Floats[9, i+1];

      if Cells[4, i+1] <> '' then tmoney1 := tmoney1 + Floats[4, i+1];
      if Cells[5, i+1] <> '' then tmoney2 := tmoney2 + Floats[5, i+1];
      if Cells[6, i+1] <> '' then tmoney3 := tmoney3 + Floats[6, i+1];
      if Cells[7, i+1] <> '' then tmoney4 := tmoney4 + Floats[7, i+1];
      if Cells[8, i+1] <> '' then tmoney5 := tmoney5 + Floats[8, i+1];
      if Cells[9, i+1] <> '' then tmoney6 := tmoney6 + Floats[9, i+1];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := smoney1;
        SummaryArray[1, aSummary] := smoney2;
        SummaryArray[2, aSummary] := smoney3;
        SummaryArray[3, aSummary] := smoney4;
        SummaryArray[4, aSummary] := smoney5;
        SummaryArray[5, aSummary] := smoney6;

        TotalArray[0, aSummary] := tmoney1;
        TotalArray[1, aSummary] := tmoney2;
        TotalArray[2, aSummary] := tmoney3;
        TotalArray[3, aSummary] := tmoney4;
        TotalArray[4, aSummary] := tmoney5;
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
      SummaryArray[1, aSummary] := smoney2;
      SummaryArray[2, aSummary] := smoney3;
      SummaryArray[3, aSummary] := smoney4;
      SummaryArray[4, aSummary] := smoney5;
      SummaryArray[5, aSummary] := smoney6;

      TotalArray[0, aSummary] := tmoney1;
      TotalArray[1, aSummary] := tmoney2;
      TotalArray[2, aSummary] := tmoney3;
      TotalArray[3, aSummary] := tmoney4;
      TotalArray[4, aSummary] := tmoney5;
      TotalArray[5, aSummary] := tmoney6;
    end;

    StringDS753.RangeEnd := reCount;
    StringDS753.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report753.ShowReport;
    end else if xKind = 2 then begin
      Report753.PrepareReport();
      Report753.Print;
    end;
    StringArray := Nil;
    SummaryArray := Nil;
    TotalArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM774_3.Report753GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then  Value := '조  건 : ' + cmbbxBranch.Text;
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branchname') = 0 then  Value := '지점명 : ' + MainForm.UserBranchName;
  if CompareText(VarName, 'printdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS753.RecNo];
  if CompareText(VarName, 'branch') = 0 then Value := StringArray[1][StringDS753.RecNo];
  if CompareText(VarName, 'name') = 0 then Value := StringArray[2][StringDS753.RecNo];
  if CompareText(VarName, 'code') = 0 then Value := StringArray[3][StringDS753.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[4][StringDS753.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[5][StringDS753.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[6][StringDS753.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[7][StringDS753.RecNo];
  if CompareText(VarName, 'money5') = 0 then Value := StringArray[8][StringDS753.RecNo];
  if CompareText(VarName, 'money6') = 0 then Value := StringArray[9][StringDS753.RecNo];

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
