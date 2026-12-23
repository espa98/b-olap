unit uBM557;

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
  TBM557 = class(TForm)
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
    cmbbxPosNo: TComboBox;
    Label2: TLabel;
    Report557: TfrxReport;
    StringDS557: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxBranchChange(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report557GetValue(const VarName: string; var Value: Variant);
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
  BM557: TBM557;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM557.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [7..9] then Format.Format := '#,##0';
end;

procedure TBM557.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..6, 10] then ExportCellAsString := True;
  if GridCol in [7..9] then ExportCellAsString := False;
end;

procedure TBM557.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM557.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM557.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  GridClear(grdMain);

  Screen.Cursor := crSQLWait;
  SQLText := 'select To_date(sd.sale_date,''yyyy-mm-dd'') sale_date, sd.sale_time, sd.pos_no, sd.goodsname, '
           + '  p.name as pubname, g.writer, sd.goods_price, sd.price, sd.ea, em.name as emp_name '
           + 'from goods g, pub p, employeemanage em, '
           + '    (select s.sale_date, s.sale_time, s.pos_no, sd.goodsname, sd.goodscode, '
           + '            sd.goods_price, sd.price, sd.ea, s.emp_no '
           + '     from sale s, salede sd '
           + '     where s.branchcode = sd.branchcode '
           + '       and s.pos_no = sd.pos_no '
           + '       and s.salecode = sd.salecode '
           + '       and sd.salediv_flag = ''4'' '
           + '       and sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    union all '
           + '     select s.sale_date, s.sale_time, s.pos_no, sd.goodsname, sd.goodscode, '
           + '            sd.goods_price, sd.price, sd.ea, s.emp_no '
           + '     from tsale s, tsalede sd '
           + '     where s.branchcode = sd.branchcode '
           + '       and s.pos_no = sd.pos_no '
           + '       and s.salecode = sd.salecode '
           + '       and sd.salediv_flag = ''4'' '
           + '       and sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    ) sd '
           + 'where g.pubcode = p.pubcode '
           + '  and sd.goodscode = g.goodscode '
           + '  and sd.emp_no = em.emp_no ';
  if cmbbxPosNo.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '  and sd.pos_no = ''' + IntToStr(Integer(cmbbxPosNo.Items.Objects[cmbbxPosNo.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + 'order by sale_date, pos_no, sale_time, pubname, goodsname';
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
        Cells[2, i] := fieldbyname('pos_no').asstring;
        Cells[3, i] := copy(fieldbyname('sale_time').asstring, 1, 2) + ':'
                     + copy(fieldbyname('sale_time').asstring, 3, 2) + ':'
                     + copy(fieldbyname('sale_time').asstring, 5, 2);
        Cells[4, i] := fieldbyname('pubname').asstring;
        Cells[5, i] := fieldbyname('goodsname').asstring;
        Cells[6, i] := fieldbyname('writer').asstring;
        Floats[7,i] := fieldbyname('goods_price').AsCurrency;
        Floats[8,i] := fieldbyname('price').AsCurrency;
        Floats[9,i] := fieldbyname('ea').AsCurrency;
        Cells[10,i] := fieldbyname('emp_name').asstring;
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

procedure TBM557.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 11, iRow);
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
      StringArray[9, aIndex] := Cells[9, i];
      StringArray[10,aIndex] := Cells[10,i];
    end;

    StringDS557.RangeEnd := reCount;
    StringDS557.RangeEndCount := iRow;
    Report557.ShowReport;
    //--Report557.PrepareReport();
    //--Report557.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM557.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 11, iRow);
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
      StringArray[9, aIndex] := Cells[9, i];
      StringArray[10,aIndex] := Cells[10,i];
    end;

    StringDS557.RangeEnd := reCount;
    StringDS557.RangeEndCount := iRow;
    //--Report557.ShowReport;
    Report557.PrepareReport();
    Report557.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM557.cmbbxBranchChange(Sender: TObject);
var
  i : integer;
begin
  SQLText := 'select pos_no, name from posip '
           + ' where pos_no like ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + '%'' '
           + ' order by pos_no ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxPosNo.Clear;
    cmbbxPosNo.Items.AddObject('포스전체', TObject(0));
    for i := 1 to RecordCount do begin
      cmbbxPosNo.Items.AddObject(FieldByName('name').AsString, TObject(FieldByName('pos_no').AsInteger));
      Next;
    end;
    cmbbxPosNo.ItemIndex := 0;
  end;
end;

procedure TBM557.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM557.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM557.FormCreate(Sender: TObject);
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

  SQLText := 'select pos_no, name from posip '
           + ' where pos_no like ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + '%'' '
           + ' order by pos_no ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxPosNo.Clear;
    cmbbxPosNo.Items.AddObject('포스전체', TObject(0));
    for i := 1 to RecordCount do begin
      cmbbxPosNo.Items.AddObject(FieldByName('name').AsString, TObject(FieldByName('pos_no').AsInteger));
      Next;
    end;
    cmbbxPosNo.ItemIndex := 0;
  end;
end;

procedure TBM557.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM557.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  cmbbxBranch.SetFocus;
end;

procedure TBM557.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol in [0..3]) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [7..9]) then HAlign := taRightJustify;
end;

procedure TBM557.Report557GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS557.RecNo];
  if CompareText(VarName, 'dates') = 0 then Value := StringArray[1][StringDS557.RecNo];
  if CompareText(VarName, 'posno') = 0 then Value := StringArray[2][StringDS557.RecNo];
  if CompareText(VarName, 'times') = 0 then Value := StringArray[3][StringDS557.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[4][StringDS557.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[5][StringDS557.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[6][StringDS557.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[7][StringDS557.RecNo];
  if CompareText(VarName, 'cost') = 0 then Value := StringArray[8][StringDS557.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[9][StringDS557.RecNo];
  if CompareText(VarName, 'empname') = 0 then Value := StringArray[10][StringDS557.RecNo];
end;

end.
