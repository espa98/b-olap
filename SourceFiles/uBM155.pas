unit uBM155;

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
  TBM155 = class(TForm)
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
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdDetail: TAdvStringGrid;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label34: TLabel;
    edtFindGoodsName: TEdit;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    Label6: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    grdSummary: TAdvStringGrid;
    Label7: TLabel;
    Report155: TfrxReport;
    StringDS155: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    grdExcel: TAdvStringGrid;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report155GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    TotQuty, TotMoney1, TotMoney2, TotMoney3 : String;
    StringArray : array of array of string;
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM155: TBM155;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM155.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [3, 4] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [3..6] then Format.Format := '#,##0';
  end;
end;

procedure TBM155.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [0..2] then ExportCellAsString := True;
    if GridCol in [3, 4] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [0..2] then ExportCellAsString := True;
    if GridCol in [3..6] then ExportCellAsString := False;
  end;
end;

procedure TBM155.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM155.btnExcelClick(Sender: TObject);
var
  i, n : integer;
begin
  GridClear(grdExcel);
  grdExcel.BeginUpdate;
  //--grdExcel.AddRow;
  grdExcel.Cells[0, grdExcel.RowCount-1] := grdMain.Cells[0, grdMain.Row];
  grdExcel.Cells[1, grdExcel.RowCount-1] := grdMain.Cells[1, grdMain.Row];
  grdExcel.Cells[2, grdExcel.RowCount-1] := grdMain.Cells[2, grdMain.Row];
  grdExcel.Cells[3, grdExcel.RowCount-1] := grdMain.Cells[3, grdMain.Row];
  grdExcel.Cells[4, grdExcel.RowCount-1] := grdMain.Cells[4, grdMain.Row];
  grdExcel.Cells[12,grdExcel.RowCount-1] := '0';
  grdExcel.AddRow;
  for i := 0 to grdSummary.RowCount-1 do begin
    grdExcel.AddRow;
    grdExcel.Cells[0, grdExcel.RowCount-1] := grdSummary.Cells[0, i];
    grdExcel.Cells[1, grdExcel.RowCount-1] := grdSummary.Cells[1, i];
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdSummary.Cells[2, i];
    grdExcel.Cells[3, grdExcel.RowCount-1] := grdSummary.Cells[3, i];
    grdExcel.Cells[4, grdExcel.RowCount-1] := grdSummary.Cells[4, i];
    grdExcel.Cells[5, grdExcel.RowCount-1] := grdSummary.Cells[5, i];
    grdExcel.Cells[6, grdExcel.RowCount-1] := grdSummary.Cells[6, i];
  end;
  grdExcel.AddRow;

  grdExcel.AddRow;
  grdExcel.Cells[0, grdExcel.RowCount-1] := 'No';
  grdExcel.Cells[1, grdExcel.RowCount-1] := '판매일자';
  grdExcel.Cells[2, grdExcel.RowCount-1] := '매입처명';
  grdExcel.Cells[3, grdExcel.RowCount-1] := '판매수량';
  grdExcel.Cells[4, grdExcel.RowCount-1] := '판매금액';
  grdExcel.Cells[5, grdExcel.RowCount-1] := '할인금액';
  grdExcel.Cells[6, grdExcel.RowCount-1] := '실판매액';
  for n := 1 to grdDetail.RowCount-1 do begin
    grdExcel.AddRow;
    grdDetail.Row := n;
    grdExcel.Cells[0, grdExcel.RowCount-1] := grdDetail.Cells[0, n];
    grdExcel.Cells[1, grdExcel.RowCount-1] := grdDetail.Cells[1, n];
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdDetail.Cells[2, n];
    grdExcel.Cells[3, grdExcel.RowCount-1] := grdDetail.Cells[3, n];
    grdExcel.Cells[4, grdExcel.RowCount-1] := grdDetail.Cells[4, n];
    grdExcel.Cells[5, grdExcel.RowCount-1] := grdDetail.Cells[5, n];
    grdExcel.Cells[6, grdExcel.RowCount-1] := grdDetail.Cells[6, n];
    grdExcel.Cells[12,grdExcel.RowCount-1] := '1';
  end;
  grdExcel.EndUpdate;

  grdExcel.HideColumn(12);
  ExcelExport1(grdExcel, AdvGridExcelIO1);
  grdExcel.UnHideColumn(12);
  grdMain.SetFocus;
end;

procedure TBM155.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
  CodeFlag : TCodeFlag;
  GoodsNameText, TrimMaskString1, TrimMaskString2 : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);
  {
  if Length(Trim(edtFindGoodsName.Text)) = 0 then begin
    Application.MessageBox('상품명을 등록하셔야 합니다.', '확인', MB_OK);
    edtFindGoodsName.SetFocus;
    Exit;
  end;
  }
  if xFromDate > xToDate then begin
    Application.MessageBox('판매일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select g.goodscode, g.name as goodsname, g.pubcode, p.name as pubname, '
             + '  sum(s.ea) as sale_ea, sum(s.ea * s.price) as sale_price, '
             + '  sum((s.ea * s.price) - (s.ea * s.dc_price)) as sale_discount, '
             + '  sum(s.ea * s.dc_price) as sale_cost '
             + 'from (select * from salede union select * from tsalede) s, goods g, pub p '
             + 'where s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and s.salediv_flag in (''1'', ''2'') '
             + '  and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if Length(Trim(edtFindGoodsName.Text)) <> 0 then begin
      edtFindGoodsName.Text := TrimMASK(edtFindGoodsName.Text);
      TrimMaskString1 := StringReplace(TrimMask(edtFindGoodsName.Text),'''','''''',[rfReplaceAll]);
      TrimMaskString2 := StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]);

      GoodsNameText := Code_Divergence(edtFindGoodsName.Text, CodeFlag);
      if CodeFlag = cd_ERROR then begin
        Application.MessageBox('도서명(코드)를 정확히 입력하세요!', '확인', MB_OK);
        Exit;
      end;
      case CodeFlag of
        cd_OLD, cd_INBOOK, cd_INGOODS :
          SQLText := SQLText
                   + '  and g.goodscode = ''' + GoodsNameText + ''' ';
        cd_Name :
          SQLText := SQLText
                   + '  and (replace(g.name,'' '','''') like ''%' + TrimMaskString1 + '%'' or g.name like ''%' + TrimMaskString2 + '%'') ';
        cd_EAN8, cd_UPCA, cd_EAN13G, cd_EAN13B, cd_ISBN :
          SQLText := SQLText
                   + '  and g.barcode = ''' + GoodsNameText + ''' ';
        cd_MBOOKS :
          SQLText := SQLText
                   + '  and g.barcode = ''' + GoodsNameText + ''' ';
      end;
      //--SQLText := SQLText + ' and g.name like ''%' + edtFindGoodsName.Text + '%'' ';
    end;
    SQLText := SQLText
             + '  and s.goodscode = g.goodscode '
             + '  and g.pubcode = p.pubcode '
             + 'group by g.goodscode, g.name, g.pubcode, p.name '
             + 'order by goodsname, pubname ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
        edtFindGoodsName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('goodsname').AsString;
          Cells[2, i] := FieldByName('pubname').AsString;
          Floats[3,i] := FieldByName('sale_ea').AsCurrency;
          Floats[4,i] := FieldByName('sale_price').AsCurrency;

          Cells[10, i] := FieldByName('goodscode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[3,RowCount-1] := ColumnSum(3, 1, RowCount-2);
        Floats[4,RowCount-1] := ColumnSum(4, 1, RowCount-2);
        FloatingFooter.Invalidate;
      end;
      Application.ProcessMessages;
    end;
    Screen.Cursor := crDefault;
    grdMain.Row := 1;
    grdMain.OnRowChanging(Sender, 0, 1, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM155.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdDetail.Cells[0,1]) = 0 then Exit;

  with grdDetail do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 7, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[4, i];
      StringArray[5, aIndex] := Cells[5, i];
      StringArray[6, aIndex] := Cells[6, i];
    end;
    TotQuty := Cells[3, RowCount-1];
    TotMoney1 := Cells[4, RowCount-1];
    TotMoney2 := Cells[5, RowCount-1];
    TotMoney3 := Cells[6, RowCount-1];

    StringDS155.RangeEnd := reCount;
    StringDS155.RangeEndCount := iRow;
    Report155.ShowReport;
    //--Report155.PrepareReport();
    //--Report155.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM155.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdDetail.Cells[0,1]) = 0 then Exit;

  with grdDetail do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 7, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[4, i];
      StringArray[5, aIndex] := Cells[5, i];
      StringArray[6, aIndex] := Cells[6, i];
    end;
    TotQuty := Cells[3, RowCount-1];
    TotMoney1 := Cells[4, RowCount-1];
    TotMoney2 := Cells[5, RowCount-1];
    TotMoney3 := Cells[6, RowCount-1];

    StringDS155.RangeEnd := reCount;
    StringDS155.RangeEndCount := iRow;
    //--Report155.ShowReport;
    Report155.PrepareReport();
    Report155.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM155.edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM155.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM155.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(5, 10);
  grdDetail.HideColumns(7, 31);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM155.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM155.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindGoodsName.SetFocus;
end;

procedure TBM155.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3..6]) then HAlign := taRightJustify;
end;

procedure TBM155.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[12, ARow] = '0' then begin
    if (ARow > 0) and (ACol in [3, 4]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '1' then begin
    if (ARow > 0) and (ACol in [1, 2]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [4..7]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;
end;

procedure TBM155.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3, 4]) then HAlign := taRightJustify;
end;

procedure TBM155.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM155.grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  HAlign := taCenter;
end;

procedure TBM155.Report155GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'branch') = 0 then  Value := '지점명 : ' + cmbbxBranch.Text;
  if CompareText(VarName, 'kind1') = 0 then  Value := '도서명 : ' + grdMain.Cells[1, grdMain.Row] + ' ( ' + grdMain.Cells[2, grdMain.Row] + ' )';
  if CompareText(VarName, 'kind2') = 0 then  Value := '판매일자 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS155.RecNo];
  if CompareText(VarName, 'saledate') = 0 then Value := StringArray[1][StringDS155.RecNo];
  if CompareText(VarName, 'bizname') = 0 then Value := StringArray[2][StringDS155.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[3][StringDS155.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[4][StringDS155.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[5][StringDS155.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[6][StringDS155.RecNo];

  if CompareText(VarName, 'sumquty') = 0 then Value := TotQuty;
  if CompareText(VarName, 'summoney1') = 0 then Value := TotMoney1;
  if CompareText(VarName, 'summoney2') = 0 then Value := TotMoney2;
  if CompareText(VarName, 'summoney3') = 0 then Value := TotMoney3;
end;

procedure TBM155.DetailDataFetch(iRow: Integer);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  lblMessage1.Caption := '';
  GridClear(grdSummary);
  SQLText := 'select sum(decode(kind, 1,quty)) as buy_ea, nvl(sum(decode(kind, 2, quty)),0) as return_ea, '
           + '  nvl(sum(decode(kind, 3, quty)),0) as sale_ea, nvl(sum(decode(kind, 4, quty, 5, -quty)),0) as deli_ea, '
           + '  nvl(sum(decode(kind, 6, quty)),0) as putin_ea, nvl(sum(decode(kind, 7, quty)),0) as putout_ea, '
           + '  nvl(sum(decode(kind, 8, quty)),0) as stock_ea '
           + 'from ( '
           + '  select 1 as kind, sum(bd.buy_ea) as quty '
           + '  from buy b, buyde bd '
           + '  where b.branchcode = bd.branchcode '
           + '    and b.buy_no = bd.buy_no '
           + '    and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '    and b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and bd.goodscode = ''' + grdMain.Cells[10, iRow] + ''' '
           + ' union all '
           + '  select 2 as kind, sum(rd.return_ea) as quty '
           + '  from return r, returnde rd '
           + '  where r.branchcode = rd.branchcode '
           + '    and r.return_no = rd.return_no '
           + '    and r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '    and r.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and rd.goodscode = ''' + grdMain.Cells[10, iRow] + ''' '
           + ' union all '
           + '  select 3 as kind, sum(ea) as quty '
           + '  from (select * from salede union all select * from tsalede) '
           + '  where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '    and salediv_flag in (''1'', ''2'') '
           + '    and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and goodscode = ''' + grdMain.Cells[10, iRow] + ''' '
           + ' union all '
           + '  select 4 as kind, sum(dd.deli_ea) as quty '
           + '  from delivery d, deliveryde dd '
           + '  where d.branchcode = dd.branchcode '
           + '    and d.deli_no = dd.deli_no '
           + '    and d.state_flag = ''2'' '
           + '    and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '    and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and dd.goodscode = ''' + grdMain.Cells[10, iRow] + ''' '
           + ' union all '
           + '  select 5 as kind, sum(dd.deli_ea) as quty '
           + '  from delivery d, deliveryde dd '
           + '  where d.branchcode = dd.branchcode '
           + '    and d.deli_no = dd.deli_no '
           + '    and d.state_flag = ''4'' '
           + '    and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '    and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and dd.goodscode = ''' + grdMain.Cells[10, iRow] + ''' '
           + ' union all '
           + '  select 6 as kind, sum(id.intra_ea) as quty '
           + '  from intrade i, intradede id '
           + '  where i.intra_no = id.intra_no '
           + '    and i.t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '    and i.putin_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and id.goodscode = ''' + grdMain.Cells[10, iRow] + ''' '
           + ' union all '
           + '  select 7 as kind, sum(id.intra_ea) as quty '
           + '  from intrade i, intradede id '
           + '  where i.intra_no = id.intra_no '
           + '    and i.f_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '    and i.putout_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and id.goodscode = ''' + grdMain.Cells[10, iRow] + ''' '
           + ' union all '
           + '  select 8 as kind, sum(commit_ea+cashbuy_ea) as quty '
           + '  from stock '
           + '  where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   and goodscode = ''' + grdMain.Cells[10, iRow] + ''' '
           + ' ) ';
  with dm1.OraQuery7, grdSummary do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+1;
    BeginUpdate;
    Floats[0,1] := FieldByName('buy_ea').AsCurrency;
    Floats[1,1] := FieldByName('return_ea').AsCurrency;
    Floats[2,1] := FieldByName('sale_ea').AsCurrency;
    Floats[3,1] := FieldByName('deli_ea').AsCurrency;
    Floats[4,1] := FieldByName('putout_ea').AsCurrency;
    Floats[5,1] := FieldByName('putin_ea').AsCurrency;
    Floats[6,1] := FieldByName('stock_ea').AsCurrency;
    EndUpdate;
  end;
  Application.ProcessMessages;

  GridClear(grdDetail);
  SQLText := 'select to_date(s.sale_date, ''yyyy-mm-dd'') as sale_date, s.bizcode, '
           + '  nvl(b.name, s.bizcode) as bizname, '
           + '  sum(s.ea) as sale_ea, sum(s.ea * s.price) as sale_price, '
           + '  sum((s.ea * s.price) - (s.ea * s.dc_price)) as sale_discount, '
           + '  sum(s.ea * s.dc_price) as sale_cost '
           + 'from (select * from salede union select * from tsalede) s, biz b '
           + 'where s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and s.salediv_flag in (''1'', ''2'') '
           + '  and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and s.goodscode = ''' + grdMain.Cells[10, iRow] + ''' '
           + '  and s.bizcode = b.bizcode(+) '
           + 'group by s.sale_date, s.bizcode, b.name '
           + 'order by sale_date, bizname ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Dates[1, i] := FieldByName('sale_date').AsDateTime;
      Cells[2, i] := FieldByName('bizname').AsString;
      Floats[3,i] := FieldByName('sale_ea').AsCurrency;
      Floats[4,i] := FieldByName('sale_price').AsCurrency;
      Floats[5,i] := FieldByName('sale_discount').AsCurrency;
      Floats[6,i] := FieldByName('sale_cost').AsCurrency;
      Next;
    end;
    EndUpdate;
    Cells[0,  RowCount-1] := '';
    Cells[1,  RowCount-1] := '합  계';
    Floats[3, RowCount-1] := ColumnSum(3, 1, RowCount-2);
    Floats[4, RowCount-1] := ColumnSum(4, 1, RowCount-2);
    Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
    Floats[6, RowCount-1] := ColumnSum(6, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 1;
  end;
  Application.ProcessMessages;
end;

end.
