unit uBM130_2;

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
  TBM130_2 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    Label26: TLabel;
    DetailPanel: TPanel;
    Label1: TLabel;
    Label6: TLabel;
    edtBizCode: TEdit;
    edtBizName: TEdit;
    grdDetail1: TAdvStringGrid;
    Label3: TLabel;
    grdDetail2: TAdvStringGrid;
    cmbbxBranchSelect: TComboBox;
    grdDetail3: TAdvStringGrid;
    chkbxQuty: TCheckBox;
    StatusBar1: TStatusBar;
    Panel4: TPanel;
    btnClose: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    Report130_2: TfrxReport;
    StringDS130_2: TfrxUserDataSet;
    Label2: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure cmbbxBranchSelectChange(Sender: TObject);
    procedure grdDetail3GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetail1ClickSort(Sender: TObject; ACol: Integer);
    procedure grdDetail1GetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure chkbxQutyClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report130_2GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    StringArray : array of array of string;
  public
    { Public declarations }
    procedure InitDataFetch(BizCode: string);
    procedure BranchDataFetch(BizCode: string);
  end;

var
  BM130_2: TBM130_2;
  QLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, uBM130, uDataUnit;

procedure TBM130_2.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..2] then ExportCellAsString := True;
  if GridCol in [4..9] then ExportCellAsString := False;
end;

procedure TBM130_2.BranchDataFetch(BizCode: string);
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;
  try
    GridClear(grdDetail3);
    SQLText := 'select b.branchcode, b.name as branchname, count(distinct s.goodscode) as stock_cnt, '
             + '  sum(s.commit_ea+s.cashbuy_ea+s.return_ea+s.deli_ea) as stock_ea, '
             + '  sum((s.commit_ea+s.cashbuy_ea+s.return_ea+s.deli_ea) * s.buy_rate * g.price * 0.01) as stock_money '
             + 'from stock s, branch b, goods g '
             + 'where s.branchcode = b.branchcode '
             + '  and s.goodscode = g.goodscode '
             + '  and s.bizcode = ''' + BizCode + ''' '
             + 'group by b.branchcode, b.name '
             + 'order by b.branchcode ';
    with dm1.OraQuery8, grdDetail3 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 2;
        for i := 1 to RecordCount do begin
          Cells[0, i] := FieldByName('branchname').AsString;
          Floats[1,i] := FieldByName('stock_cnt').AsFloat;
          Floats[2,i] := FieldByName('stock_ea').AsFloat;
          Floats[3,i] := FieldByName('stock_money').AsFloat;
          Next;
        end;
        EndUpdate;
        Cells[0, RowCount-1] := '합   계';
        for i := 1 to 3 do Floats[i, RowCount-1] := ColumnSum(i, 1, RowCount-2);
        FloatingFooter.Invalidate;
      end else begin
        RowCount := 3;
      end;
    end;
  finally
    dm1.OraQuery8.Params.Clear;
    dm1.OraQuery8.Active := False;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM130_2.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM130_2.btnExcelClick(Sender: TObject);
begin
  if grdDetail1.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail1, AdvGridExcelIO1);
  grdDetail1.SetFocus;
end;

procedure TBM130_2.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdDetail1.Cells[0,2]) = 0 then Exit;

  with grdDetail1 do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    for i := 2 to iRow+1 do begin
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
    end;
    StringDS130_2.RangeEnd := reCount;
    StringDS130_2.RangeEndCount := iRow;
    Report130_2.ShowReport;
    //--Report130_2.PrepareReport();
    //--Report130_2.Print;
    StringArray := Nil;
  end;
  grdDetail1.SetFocus;
end;

procedure TBM130_2.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdDetail1.Cells[0,2]) = 0 then Exit;

  with grdDetail1 do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    for i := 2 to iRow+1 do begin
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
    end;
    StringDS130_2.RangeEnd := reCount;
    StringDS130_2.RangeEndCount := iRow;
    //--Report130_2.ShowReport;
    Report130_2.PrepareReport();
    Report130_2.Print;
    StringArray := Nil;
  end;
  grdDetail1.SetFocus;
end;

procedure TBM130_2.chkbxQutyClick(Sender: TObject);
begin
  InitDataFetch(edtBizCode.Text);
end;

procedure TBM130_2.cmbbxBranchSelectChange(Sender: TObject);
begin
  InitDataFetch(edtBizCode.Text);
  grdDetail1.SetFocus;
end;

procedure TBM130_2.FormActivate(Sender: TObject);
begin
  InitDataFetch(edtBizCode.Text);
  BranchDataFetch(edtBizCode.Text);
  grdDetail1.SetFocus;
end;

procedure TBM130_2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM130_2.FormCreate(Sender: TObject);
var
  i : integer;
begin
  with grdDetail1 do begin
    for i := 0 to 3 do MergeCells(i, 0, 1, 2);
    MergeCells(4, 0, 5, 1);
    Cells[4, 1] := '위탁';
    Cells[5, 1] := '현매';
    Cells[6, 1] := '반품';
    Cells[7, 1] := '납품';
    Cells[8, 1] := '합계';
    MergeCells(9, 0, 1, 2);
  end;
  with grdDetail2 do begin
    MergeCells(0, 0, 1, 2);
    MergeCells(1, 0, 5, 1);
    Cells[1, 1] := '위탁';
    Cells[2, 1] := '현매';
    Cells[3, 1] := '반품';
    Cells[4, 1] := '납품';
    Cells[5, 1] := '합계';
    MergeCells(6, 0, 1, 2);
  end;
end;

procedure TBM130_2.FormShow(Sender: TObject);
var
  i, iIndex : integer;
begin
  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery5 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    iIndex := -1;
    cmbbxBranchSelect.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxBranchSelect.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('branchcode').AsInteger));
      if FieldByName('branchcode').AsString = MainForm.UserBranchCode then iIndex := i;
      Next;
    end;
    cmbbxBranchSelect.ItemIndex := iIndex;
  end;
  Application.ProcessMessages;
end;

procedure TBM130_2.grdDetail1ClickSort(Sender: TObject; ACol: Integer);
begin
  Screen.Cursor := crSQLWait;
  with grdDetail1 do begin
    if ACol in [0..2] then SortSettings.Column := ACol;
    QSort;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM130_2.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow in [0, 1] then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..9]) then HAlign := taRightJustify;
  if (ARow = grdDetail1.RowCount-1) and (ACol in [0, 1]) then HAlign := taCenter;
end;

procedure TBM130_2.grdDetail1GetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..2 : AStyle := ssAlphabetic;
    3..9 : AStyle := ssAlphaNumeric;
  end;
end;

procedure TBM130_2.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow in [0, 1] then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..6]) then HAlign := taRightJustify;
  if (ARow = grdDetail2.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM130_2.grdDetail3GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..3]) then HAlign := taRightJustify;
  if (ARow = grdDetail3.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM130_2.InitDataFetch(BizCode: string);
var
  i : integer;
  xBranchCode : string;
begin
  Screen.Cursor := crSQLWait;
  xBranchCode := IntToStr(Integer(cmbbxBranchSelect.Items.Objects[cmbbxBranchSelect.ItemIndex]));
  try
    GridClear(grdDetail1);
    SQLText := 'select g.goodscode, g.name as goodsname, p.name as pubname, g.writer, g.price, '
             + '  sum(s.commit_ea) as commit_ea, sum(s.cashbuy_ea) as cashbuy_ea, sum(s.return_ea) as return_ea, sum(s.deli_ea) as deli_ea, '
             + '  sum(s.commit_ea+s.cashbuy_ea+s.return_ea+s.deli_ea) as stock_ea, '
             + '  sum((s.commit_ea+s.cashbuy_ea+s.return_ea+s.deli_ea) * s.buy_rate * g.price * 0.01) as stock_money '
             + 'from stock s, goods g, pub p '
             + 'where s.branchcode = ''' + xBranchCode + ''' '
             + '  and s.goodscode = g.goodscode '
             + '  and g.pubcode = p.pubcode '
             + '  and s.bizcode = ''' + BizCode + ''' ';
    if not chkbxQuty.Checked then begin
      SQLText := SQLText
             + '  and (s.commit_ea+s.cashbuy_ea+s.return_ea+s.deli_ea) <> 0 ';
    end;
    SQLText := SQLText
             + 'group by g.goodscode, g.name, p.name, g.writer, g.price '
             + 'order by goodsname, pubname, g.writer,  g.price ';
    with dm1.OraQuery6, grdDetail1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 3;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := FieldByName('goodsname').AsString;
          Cells[1, i+1] := FieldByName('pubname').AsString;
          Cells[2, i+1] := FieldByName('writer').AsString;
          Floats[3,i+1] := FieldByName('price').AsFloat;
          Floats[4,i+1] := FieldByName('commit_ea').AsFloat;
          Floats[5,i+1] := FieldByName('cashbuy_ea').AsFloat;
          Floats[6,i+1] := FieldByName('return_ea').AsFloat;
          Floats[7,i+1] := FieldByName('deli_ea').AsFloat;
          Floats[8,i+1] := FieldByName('stock_ea').AsFloat;
          Floats[9,i+1] := FieldByName('stock_money').AsFloat;
          Next;
        end;
        EndUpdate;
        for i := 0 to 3 do Cells[i, RowCount-1] := '';
        Cells[0, RowCount-1] := '합  계 : 도서종수 = ' + IntToStr(RowCount - FixedRows - FixedFooters) + ' 종';
        for i := 4 to 9 do Floats[i, RowCount-1] := ColumnSum(i, 2, RowCount-2);
        FloatingFooter.Invalidate;
        Row := 2;
      end else begin
        RowCount := 4;
      end;
    end;
  finally
    Application.ProcessMessages;
  end;

  try
    GridClear(grdDetail2);
    SQLText := 'select p.name as pubname, '
             + '  sum(s.commit_ea) as commit_ea, sum(s.cashbuy_ea) as cashbuy_ea, sum(s.return_ea) as return_ea, sum(s.deli_ea) as deli_ea, '
             + '  sum(s.commit_ea+s.cashbuy_ea+s.return_ea+s.deli_ea) as stock_ea, '
             + '  sum((s.commit_ea+s.cashbuy_ea+s.return_ea+s.deli_ea) * s.buy_rate * g.price * 0.01) as stock_money '
             + 'from stock s, goods g, pub p '
             + 'where s.branchcode = ''' + xBranchCode + ''' '
             + '   and s.goodscode = g.goodscode '
             + '   and g.pubcode = p.pubcode '
             + '   and s.bizcode = ''' + BizCode + ''' ';
    if not chkbxQuty.Checked then begin
      SQLText := SQLText
             + '  and (s.commit_ea+s.cashbuy_ea+s.return_ea+s.deli_ea) <> 0 ';
    end;
    SQLText := SQLText
             + 'group by p.name '
             + 'order by pubname ';
    with dm1.OraQuery7, grdDetail2 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 3;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := FieldByName('pubname').AsString;
          Floats[1,i+1] := FieldByName('commit_ea').AsFloat;
          Floats[2,i+1] := FieldByName('cashbuy_ea').AsFloat;
          Floats[3,i+1] := FieldByName('return_ea').AsFloat;
          Floats[4,i+1] := FieldByName('deli_ea').AsFloat;
          Floats[5,i+1] := FieldByName('stock_ea').AsFloat;
          Floats[6,i+1] := FieldByName('stock_money').AsFloat;
          Next;
        end;
        EndUpdate;
        Cells[0, RowCount-1] := '합    계';
        for i := 1 to 6 do Floats[i, RowCount-1] := ColumnSum(i, 2, RowCount-2);
        FloatingFooter.Invalidate;
        Row := 2;
      end else begin
        RowCount := 4;
      end;
    end;
  finally
    Application.ProcessMessages;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM130_2.Report130_2GetValue(const VarName: string;
  var Value: Variant);
begin
  if CompareText(VarName, 'branch') = 0 then  Value := '지점명 : ' + cmbbxBranchSelect.Text;
  if CompareText(VarName, 'pbiz') = 0 then  Value := '거래처명 : (' + edtBizCode.Text + ') ' + edtBizName.Text;
  if chkbxQuty.Checked then begin
    if CompareText(VarName, 'cont1') = 0 then  Value := '조건 : 재고가 0 인 자료 포함';
  end else begin
    if CompareText(VarName, 'cont1') = 0 then  Value := '조건 : 재고가 0 인 자료 제외';
  end;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[0][StringDS130_2.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[1][StringDS130_2.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[2][StringDS130_2.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[3][StringDS130_2.RecNo];
  if CompareText(VarName, 'ea1') = 0 then Value := StringArray[4][StringDS130_2.RecNo];
  if CompareText(VarName, 'ea2') = 0 then Value := StringArray[5][StringDS130_2.RecNo];
  if CompareText(VarName, 'ea3') = 0 then Value := StringArray[6][StringDS130_2.RecNo];
  if CompareText(VarName, 'ea4') = 0 then Value := StringArray[7][StringDS130_2.RecNo];
  if CompareText(VarName, 'ea5') = 0 then Value := StringArray[8][StringDS130_2.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[9][StringDS130_2.RecNo];

  if CompareText(VarName, 'sea1') = 0 then Value := grdDetail1.Cells[4, grdDetail1.RowCount-1];
  if CompareText(VarName, 'sea2') = 0 then Value := grdDetail1.Cells[5, grdDetail1.RowCount-1];
  if CompareText(VarName, 'sea3') = 0 then Value := grdDetail1.Cells[6, grdDetail1.RowCount-1];
  if CompareText(VarName, 'sea4') = 0 then Value := grdDetail1.Cells[7, grdDetail1.RowCount-1];
  if CompareText(VarName, 'sea5') = 0 then Value := grdDetail1.Cells[8, grdDetail1.RowCount-1];
  if CompareText(VarName, 'smoney') = 0 then Value := grdDetail1.Cells[9, grdDetail1.RowCount-1];
end;

end.
