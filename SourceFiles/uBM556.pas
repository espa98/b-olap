unit uBM556;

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
  TBM556 = class(TForm)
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
    dtpFromDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
    dtpToDate: TDateTimePicker;
    Label2: TLabel;
    Report556: TfrxReport;
    StringDS556: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    btnPriceModify: TLMDButton;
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
    procedure btnPriceModifyClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report556GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
  public
    { Public declarations }
  end;

var
  BM556: TBM556;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uGoodsDetail;

procedure TBM556.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [5..7] then Format.Format := '#,##0';
end;

procedure TBM556.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..4, 8] then ExportCellAsString := True;
  if GridCol in [5..7] then ExportCellAsString := False;
end;

procedure TBM556.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM556.btnExcelClick(Sender: TObject);
begin
 if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM556.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  GridClear(grdMain);

  Screen.Cursor := crSQLWait;
  SQLText := 'select To_Date(sd.sale_date,''yyyy-mm-dd'') sale_date, g.name as goodsname, p.name as pubname, '
           + '  g.writer, sd.goods_price, sd.price, sd.ea, sd.goodscode, em.name as emp_name '
           + 'from goods g, pub p, employeemanage em, '
           + '    (select sd.sale_date, sd.goods_price, sd.price, sd.ea, sd.goodscode, s.emp_no '
           + '     from sale s, salede sd '
           + '     where sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '       and sd.salediv_flag in (''1'',''2'') '
           + '       and sd.goods_price <> sd.price '
           + '       and s.branchcode = sd.branchcode '
           + '       and s.salecode = sd.salecode '
           + '       and s.pos_no = sd.pos_no '
           + '     union all '
           + '     select sd.sale_date, sd.goods_price, sd.price, sd.ea, sd.goodscode, s.emp_no '
           + '     from tsale s, tsalede sd '
           + '     where sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '       and sd.salediv_flag in (''1'',''2'') '
           + '       and sd.goods_price <> sd.price '
           + '       and s.branchcode = sd.branchcode '
           + '       and s.salecode = sd.salecode '
           + '       and s.pos_no = sd.pos_no '
           + '     ) sd '
           + 'where sd.goodscode = g.goodscode '
           + '  and g.pubcode = p.pubcode '
           + '  and sd.emp_no = em.emp_no '
           + 'order by sd.sale_date, pubname, goodsname ';
  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := inttostr(i);
        Dates[1, i] := fieldbyname('sale_date').asdatetime;
        Cells[2, i] := fieldbyname('pubname').asstring;
        Cells[3, i] := fieldbyname('goodsname').asstring;
        Cells[4, i] := fieldbyname('writer').asstring;
        Floats[5,i] := fieldbyname('goods_price').AsCurrency;
        Floats[6,i] := fieldbyname('price').AsCurrency;
        Floats[7,i] := fieldbyname('ea').AsCurrency;
        Cells[8, i] := fieldbyname('emp_name').asstring;
        Cells[9, i] := fieldbyname('goodscode').asstring;
        Next;
      end;
      EndUpdate;
      Screen.Cursor := crDefault;
      grdMain.Row := 1;
      SetFocus;
    end else begin
      Screen.Cursor := crDefault;
      RowCount := 2;
      Application.MessageBox('자료가 없습니다.', ddinformation, mb_ok);
      dtpFromDate.SetFocus;
    end;
  end;
end;

procedure TBM556.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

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

    StringDS556.RangeEnd := reCount;
    StringDS556.RangeEndCount := iRow;
    Report556.ShowReport;
    //--Report556.PrepareReport();
    //--Report556.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM556.btnPriceModifyClick(Sender: TObject);
var
  ARow : integer;
begin
  ARow := grdMain.Row;
  GoodsDetail := TGoodsDetail.Create(self);
  try
    GoodsDetail.xPublicModifyCheck := 'Y';
    GoodsDetail.xPublicDetailGoodsCode := grdMain.Cells[9, ARow];
    GoodsDetail.ShowModal;
  finally
    GoodsDetail.Free;
    grdMain.SetFocus;
  end;
end;

procedure TBM556.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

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

    StringDS556.RangeEnd := reCount;
    StringDS556.RangeEndCount := iRow;
    //--Report556.ShowReport;
    Report556.PrepareReport();
    Report556.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM556.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM556.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM556.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(9, 9);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM556.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM556.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  cmbbxBranch.SetFocus;
end;

procedure TBM556.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol in [0, 1]) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5..7]) then HAlign := taRightJustify;
end;

procedure TBM556.Report556GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS556.RecNo];
  if CompareText(VarName, 'dates') = 0 then Value := StringArray[1][StringDS556.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[2][StringDS556.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[3][StringDS556.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[4][StringDS556.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[5][StringDS556.RecNo];
  if CompareText(VarName, 'cost') = 0 then Value := StringArray[6][StringDS556.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[7][StringDS556.RecNo];
  if CompareText(VarName, 'empname') = 0 then Value := StringArray[8][StringDS556.RecNo];
end;

end.
