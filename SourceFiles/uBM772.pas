unit uBM772;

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
  TBM772 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    grdMain: TAdvStringGrid;
    Label15: TLabel;
    edtFindBizName: TEdit;
    btnFind: TLMDButton;
    Label4: TLabel;
    Label6: TLabel;
    cmbbxBranch: TComboBox;
    Label52: TLabel;
    dtpFromDate: TDateTimePicker;
    Label7: TLabel;
    dtpToDate: TDateTimePicker;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report772: TfrxReport;
    StringDS772: TfrxUserDataSet;
    cmbbxKind: TComboBox;
    cmbbxKind3: TComboBox;
    btnDetailBuy: TLMDButton;
    btnDetailReturn: TLMDButton;
    btnDetailPay: TLMDButton;
    btnDetailSettle: TLMDButton;
    btnDetailAccount: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure Report772GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnDetailBuyClick(Sender: TObject);
    procedure btnDetailReturnClick(Sender: TObject);
    procedure btnDetailPayClick(Sender: TObject);
    procedure btnDetailSettleClick(Sender: TObject);
    procedure btnDetailAccountClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
    StringArray : array of array of string;
    procedure GridPrint(xKind : integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM772: TBM772;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM161, uBizFind1, uBM292, uBM392,
  uBM753_1, uBM706, uBM709;

procedure TBM772.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..8] then Format.Format := '#,##0';
end;

procedure TBM772.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..1] then ExportCellAsString := True;
  if GridCol in [2..8] then ExportCellAsString := False;
end;

procedure TBM772.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM772.btnDetailAccountClick(Sender: TObject);
begin
  if grdMain.Floats[7, grdMain.Row] = 0 then begin
    Application.MessageBox('해당 기간에 장부대조자료가 존재하지 않습니다.', '확인', MB_OK);
    Exit;
  end;

  try
    BM706 := TBM706.Create(Application);
    BM706.FormStyle := fsNormal;
    BM706.Visible := False;
    BM706.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM706.PublicBizName := grdMain.Cells[21, grdMain.Row];
    BM706.PublicBizCode := grdMain.Cells[20, grdMain.Row];
    BM706.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM706.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM706.ShowModal;
  finally
    BM706.Free;
  end;
  grdMain.SetFocus;
end;

procedure TBM772.btnDetailBuyClick(Sender: TObject);
begin
  if (grdMain.Floats[3, grdMain.Row] = 0) then begin
    Application.MessageBox('해당 기간에 매입자료가 존재하지 않습니다.', '확인', MB_OK);
    Exit;
  end;

  try
    BM292 := TBM292.Create(Application);
    BM292.FormStyle := fsNormal;
    BM292.Visible := False;
    BM292.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM292.PublicBizName := grdMain.Cells[21, grdMain.Row];
    BM292.PublicBizCode := grdMain.Cells[20, grdMain.Row];
    BM292.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM292.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM292.ShowModal;
  finally
    BM292.Free;
  end;
  grdMain.SetFocus;
end;

procedure TBM772.btnDetailPayClick(Sender: TObject);
begin
  if grdMain.Floats[5, grdMain.Row] = 0 then begin
    Application.MessageBox('해당 기간에 지불자료가 존재하지 않습니다.', '확인', MB_OK);
    Exit;
  end;

  try
    BM753_1 := TBM753_1.Create(Application);
    BM753_1.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM753_1.PublicBizName := grdMain.Cells[21, grdMain.Row];
    BM753_1.PublicBizCode := grdMain.Cells[20, grdMain.Row];
    BM753_1.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM753_1.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM753_1.ShowModal;
  finally
    BM753_1.Free;
  end;
  grdMain.SetFocus;
end;

procedure TBM772.btnDetailReturnClick(Sender: TObject);
begin
  if grdMain.Floats[4, grdMain.Row] = 0 then begin
    Application.MessageBox('해당 기간에 반품자료가 존재하지 않습니다.', '확인', MB_OK);
    Exit;
  end;

  try
    BM392 := TBM392.Create(Application);
    BM392.FormStyle := fsNormal;
    BM392.Visible := False;
    BM392.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM392.PublicBizName := grdMain.Cells[21, grdMain.Row];
    BM392.PublicBizCode := grdMain.Cells[20, grdMain.Row];
    BM392.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM392.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM392.ShowModal;
  finally
    BM392.Free;
  end;
  grdMain.SetFocus;
end;

procedure TBM772.btnDetailSettleClick(Sender: TObject);
begin
  if grdMain.Floats[6, grdMain.Row] = 0 then begin
    Application.MessageBox('해당 일자에 장부조정자료가 존재하지 않습니다.', '확인', MB_OK);
    Exit;
  end;

  try
    BM709 := TBM709.Create(Application);
    BM709.FormStyle := fsNormal;
    BM709.Visible := False;
    BM709.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM709.PublicBizName := grdMain.Cells[21, grdMain.Row];
    BM709.PublicBizCode := grdMain.Cells[20, grdMain.Row];
    BM709.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM709.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM709.ShowModal;
  finally
    BM709.Free;
  end;
  grdMain.SetFocus;
end;

procedure TBM772.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매입처별 잔액추이현황 ' + edtFindBizName.Text);
  grdMain.SetFocus;
end;

procedure TBM772.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
  PrevSearchMonth, PrevFromDate, PrevToDate: string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  if xFromDate < '20180101' then xFromDate := '20180101';
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  PrevSearchMonth := '201801';
  PrevFromDate := '20180101';
  PrevToDate := FormatDateTime('YYYYMMDD',dtpFromDate.Date-1);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  GridClear(grdMain);

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select z.bizcode, z.name, '
             + '  sum(decode(gubun,0,s_money,0)) as prev_left_money, sum(decode(gubun,1,s_money,0)) as prev_buy_money, '
             + '  sum(decode(gubun,2,s_money,0)) as prev_return_money, sum(decode(gubun,3,s_money,0)) as prev_pay_money, '
             + '  sum(decode(gubun,4,s_money,0)) as prev_settle_money, sum(decode(gubun,5,s_money,0)) as prev_compare_money, '
             + '  sum(decode(gubun,0,s_money,1,s_money,2,-s_money,3,-s_money,4,s_money,5,s_money,0)) as left_money, '
             + '  sum(decode(gubun,11,s_money,0)) as buy_money, sum(decode(gubun,21,s_money,0)) as return_money, '
             + '  sum(decode(gubun,31,s_money,0)) as pay_money, sum(decode(gubun,41,s_money,0)) as settle_money, '
             + '  sum(decode(gubun,51,s_money,0)) as compare_money, '
             + '  sum(decode(gubun,0,s_money,1,s_money,2,-s_money,3,-s_money,4,s_money,5,s_money,'
             + '                             11,s_money,21,-s_money,31,-s_money,41,s_money,51,s_money,0)) as right_money '
             + 'from branch b, biz z, '
             + ' (select 0 as gubun, branchcode, bizcode, sum(prev_left_money) as s_money '
             + '  from month_summary '
             + '  where summary_date = ''' + PrevSearchMonth + ''' '
             + '  group by branchcode, bizcode '
             + ' union all '
             + '  select 1 as gubun, branchcode, bizcode, sum(commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
             + '  from buy '
             + '  where reg_date between ''' + PrevFromDate + ''' and ''' + PrevToDate + ''' '
             + '  group by branchcode, bizcode '
             + ' union all '
             + '  select 2 as gubun, branchcode, bizcode, sum(commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
             + '  from return '
             + '  where decision_date between ''' + PrevFromDate + ''' and ''' + PrevToDate + ''' '
             + '    and decision_flag = ''1'' '
             + '  group by branchcode, bizcode '
             + ' union all '
             + '  select 3 as gubun, branchcode, bizcode, '
             + '    sum(co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney+ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as s_money '
             + '  from pay '
             + '  where pay_date between ''' + PrevFromDate + ''' and ''' + PrevToDate + ''' '
             + '  group by branchcode, bizcode '
             + ' union all '
             + '  select 4 as gubun, branchcode, bizcode, sum(money) as s_money '
             + '  from settle '
             + '  where settle_date between ''' + PrevFromDate + ''' and ''' + PrevToDate + ''' '
             + '  group by branchcode, bizcode '
             + ' union all '
             + '  select 5 as gubun, branchcode, bizcode, sum(dd_settle_money) as s_money '
             + '  from account_compare '
             + '  where compare_date between ''' + PrevFromDate + ''' and ''' + PrevToDate + ''' '
             + '  group by branchcode, bizcode '
             + ' union all '
             + '  select 11 as gubun, branchcode, bizcode, sum(commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
             + '  from buy '
             + '  where reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  group by branchcode, bizcode '
             + ' union all '
             + '  select 21 as gubun, branchcode, bizcode, sum(commit_tmoney+sellout_tmoney+cashbuy_tmoney) as s_money '
             + '  from return '
             + '  where decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '    and decision_flag = ''1'' '
             + '  group by branchcode, bizcode '
             + ' union all '
             + '  select 31 as gubun, branchcode, bizcode, '
             + '    sum(co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney+ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as s_money '
             + '  from pay '
             + '  where pay_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  group by branchcode, bizcode '
             + ' union all '
             + '  select 41 as gubun, branchcode, bizcode, sum(money) as s_money '
             + '  from settle '
             + '  where settle_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  group by branchcode, bizcode'
             + ' union all '
             + '  select 51 as gubun, branchcode, bizcode, sum(dd_settle_money) as s_money'
             + '  from account_compare '
             + '  where compare_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  group by branchcode, bizcode ) p '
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
    if Length(Trim(edtFindBizName.Text)) <> 0 then begin
      SQLText := SQLText
             + '  and z.name like ''%' + Trim(edtFindBizName.Text) + '%'' ';
    end;
    SQLText := SQLText
             + 'group by z.bizcode, z.name '
             + 'order by z.name, z.bizcode ';
    Screen.Cursor := crSQLWait;
    with dm1.OraQuery1, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        Rowcount := RecordCount + 2;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('name').AsString;
          Floats[2,i] := FieldByName('left_money').AsCurrency;
          Floats[3,i] := FieldByName('buy_money').AsCurrency;
          Floats[4,i] := FieldByName('return_money').AsCurrency;
          Floats[5,i] := FieldByName('pay_money').AsCurrency;
          Floats[6,i] := FieldByName('settle_money').AsCurrency;
          Floats[7,i] := FieldByName('compare_money').AsCurrency;
          Floats[8,i] := FieldByName('right_money').AsCurrency;

          Cells[20,i] := FieldByName('bizcode').AsString;
          Cells[21,i] := FieldByName('name').AsString;
          Next;
        end;
        EndUpdate;

        Cells[1, RowCount-1] := '     합   계';
        Floats[2,RowCount-1] := ColumnSum(2,1,RowCount-2);
        Floats[3,RowCount-1] := ColumnSum(3,1,RowCount-2);
        Floats[4,RowCount-1] := ColumnSum(4,1,RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5,1,RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6,1,RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7,1,RowCount-2);
        Floats[8,RowCount-1] := ColumnSum(8,1,RowCount-2);
        FloatingFooter.Invalidate;

        Row := 1;
        SetFocus;
      end else begin
        Rowcount := 3;
        Screen.Cursor := crDefault;
        Application.MessageBox('조회하신 매입처의 자료가 존재하지 않습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM772.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM772.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM772.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM772.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM772.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(9, 25);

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
    cmbbxKind3.ItemIndex := 0;
  end;
  if (MainForm.UserLevel3 <> 'N') then begin
    cmbbxKind3.Visible := False;
    cmbbxKind3.Enabled := False;
  end else begin
    cmbbxKind3.Visible := True;
    cmbbxKind3.Enabled := True;
  end;
end;

procedure TBM772.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM772.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindBizName.Clear;

  edtFindBizName.SetFocus;
end;

procedure TBM772.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..8]) then HAlign := taRightJustify;
end;

procedure TBM772.GridPrint(xKind: integer);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  with grdMain do begin
    iRow := (RowCount-Integer(FloatingFooter.Visible)-FixedRows) div 2 ;
    SetLength(StringArray, 20, iRow);
    aIndex := 0;
    for i := 1 to iRow do begin
      StringArray[0, aIndex] := Cells[0, i*2];
      StringArray[1, aIndex] := Cells[1, i*2];

      StringArray[2, aIndex] := Cells[3, i*2];
      StringArray[3, aIndex] := Cells[4, i*2];
      StringArray[4, aIndex] := Cells[5, i*2];
      StringArray[5, aIndex] := Cells[6, i*2];
      StringArray[6, aIndex] := Cells[7, i*2];
      StringArray[7, aIndex] := Cells[8, i*2];
      StringArray[8, aIndex] := Cells[9, i*2];
      StringArray[9, aIndex] := Cells[10,i*2];
      StringArray[10,aIndex] := Cells[11,i*2];

      StringArray[11,aIndex] := Cells[3, i*2+1];
      StringArray[12,aIndex] := Cells[4, i*2+1];
      StringArray[13,aIndex] := Cells[5, i*2+1];
      StringArray[14,aIndex] := Cells[6, i*2+1];
      StringArray[15,aIndex] := Cells[7, i*2+1];
      StringArray[16,aIndex] := Cells[8, i*2+1];
      StringArray[17,aIndex] := Cells[9, i*2+1];
      StringArray[18,aIndex] := Cells[10,i*2+1];
      StringArray[19,aIndex] := Cells[11,i*2+1];
      Inc(aIndex);
    end;
    {
    StringDS772.RangeEnd := reCount;
    StringDS772.RangeEndCount := iRow;
    if xKind = 1 then begin
      StringDS772.ShowReport;
    end else if xKind = 2 then begin
      StringDS772.PrepareReport();
      StringDS772.Print;
    end;
    }
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM772.Report772GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'title1') = 0 then Value := '매입처별 잔액추이현황';
  if CompareText(VarName, 'kind1') = 0 then Value := '';
  if CompareText(VarName, 'kind2') = 0 then Value := '조회일자 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branchname') = 0 then Value := cmbbxBranch.Text;
  if CompareText(VarName, 'printdate') = 0 then Value := HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS772.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[1][StringDS772.RecNo];

  if CompareText(VarName, 'stock0') = 0 then Value := StringArray[2][StringDS772.RecNo];
  if CompareText(VarName, 'stock1') = 0 then Value := StringArray[3][StringDS772.RecNo];
  if CompareText(VarName, 'stock2') = 0 then Value := StringArray[4][StringDS772.RecNo];
  if CompareText(VarName, 'stock3') = 0 then Value := StringArray[5][StringDS772.RecNo];
  if CompareText(VarName, 'stock4') = 0 then Value := StringArray[6][StringDS772.RecNo];
  if CompareText(VarName, 'stock5') = 0 then Value := StringArray[7][StringDS772.RecNo];
  if CompareText(VarName, 'stock6') = 0 then Value := StringArray[8][StringDS772.RecNo];
  if CompareText(VarName, 'stock7') = 0 then Value := StringArray[9][StringDS772.RecNo];
  if CompareText(VarName, 'stock8') = 0 then Value := StringArray[10][StringDS772.RecNo];

  if CompareText(VarName, 'money0') = 0 then Value := StringArray[11][StringDS772.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[12][StringDS772.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[13][StringDS772.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[14][StringDS772.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[15][StringDS772.RecNo];
  if CompareText(VarName, 'money5') = 0 then Value := StringArray[16][StringDS772.RecNo];
  if CompareText(VarName, 'money6') = 0 then Value := StringArray[17][StringDS772.RecNo];
  if CompareText(VarName, 'money7') = 0 then Value := StringArray[18][StringDS772.RecNo];
  if CompareText(VarName, 'money8') = 0 then Value := StringArray[19][StringDS772.RecNo];
end;

procedure TBM772.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
