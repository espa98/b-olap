unit uBM562;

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
  TBM562 = class(TForm)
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
    dtpFromDate1: TDateTimePicker;
    dtpToDate1: TDateTimePicker;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    Label9: TLabel;
    dtpFromDate2: TDateTimePicker;
    Label10: TLabel;
    dtpToDate2: TDateTimePicker;
    btnExcel: TLMDButton;
    btnDetail: TLMDButton;
    Report153: TfrxReport;
    StringDS153: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    cmbbxKind: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnDetailClick(Sender: TObject);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM562: TBM562;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM153_1;

procedure TBM562.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..7] then Format.Format := '#,##0';
  if GridCol in [8..14] then Format.Format := '#,##0.00';
end;

procedure TBM562.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1] then ExportCellAsString := True;
  if GridCol in [2..14] then ExportCellAsString := False;
end;

procedure TBM562.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM562.btnDetailClick(Sender: TObject);
var
  iRow : integer;
  state_flag : string;
begin
  iRow := grdMain.Row;
  state_flag := '0';
  BM153_1:= TBM153_1.Create(self);
  try
    BM153_1.xBranchIndex := cmbbxBranch.ItemIndex;
    BM153_1.xState_Flag := state_flag;
    BM153_1.xBook_Or_Not := grdMain.Cells[23, iRow];
    BM153_1.xCate1_Code := grdMain.Cells[20, iRow];
    BM153_1.xFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate1.Date);
    BM153_1.xToDate := FormatDateTime('yyyy-mm-dd', dtpToDate1.Date);
    BM153_1.ShowModal;
  finally
    BM153_1.Free;
    grdMain.setfocus;
  end;
end;

procedure TBM562.btnFindClick(Sender: TObject);
var
  tmpBook_OR_Not, tmpCate1_Code, tmpCate2_Code : string;
  i, k, n, f_row, t_row, f_row1, t_row1, f_row2, t_row2 : integer;
  xFromDate1, xToDate1, xFromDate2, xToDate2 : string;
begin
  xFromDate1 := FormatDateTime('yyyymmdd', dtpFromDate1.Date);
  xToDate1 := FormatDateTime('yyyymmdd', dtpToDate1.Date);
  xFromDate2 := FormatDateTime('yyyymmdd', dtpFromDate2.Date);
  xToDate2 := FormatDateTime('yyyymmdd', dtpToDate2.Date);

  if xFromDate1 > xToDate1 then begin
    Application.MessageBox('조회기간을 확인하세요.', '확인', MB_OK);
    dtpFromDate1.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  SQLText := 'select s.book_or_not, '
           + '  decode(s.book_or_not,''1'',''도서'',''2'',''음반'',''3'',''문구'',''4'',''잡화'',''5'',''기타'') as goods_kind, '
           + '  nvl(o1.oncate1_name,''미분류'') as oncate1_name, s.oncate1_code, '
           + '  sum(s.sale_ea1) as sale_ea1, sum(s.sale_price1) as sale_price1, sum(s.buy_money1) as buy_money1, '
           + '  sum(s.sale_ea2) as sale_ea2, sum(s.sale_price2) as sale_price2, sum(s.buy_money2) as buy_money2 '
           + 'from (select s.goodscode, g.book_or_not, g.oncate1_code,  '
           + '        s.ea as sale_ea1, (s.dc_price * s.ea) as sale_price1, 0 as sale_ea2, 0 as sale_price2, '
           + '        trunc(s.price * s.ea * s.buy_rate * 0.01) as buy_money1, 0 as buy_money2 '
           + '      from (select * from salede union all select * from tsalede) s, goods g '
           + '      where s.sale_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
           + '        and s.salediv_flag in (''1'', ''2'') '
           + '        and s.goodscode = g.goodscode(+) ';
  if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
    SQLText := SQLText
           + '        and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  end;
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '     union all '
           + '      select s.goodscode, g.book_or_not, g.oncate1_code, '
           + '        0 as sale_ea1, 0 as sale_price1, s.ea as sale_ea2, (s.dc_price * s.ea) as sale_price2, '
           + '        0 as buy_money1, trunc(s.price * s.ea * s.buy_rate * 0.01) as buy_money2 '
           + '      from (select * from salede union all select * from tsalede) s, goods g '
           + '      where s.sale_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
           + '        and s.salediv_flag in (''1'', ''2'') '
           + '        and s.goodscode = g.goodscode(+) ';
  if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
    SQLText := SQLText
           + '        and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  end;
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '     ) s, onlinecategory1 o1 '
           + 'where s.book_or_not = o1.oncate_kind(+) '
           + '  and s.oncate1_code = o1.oncate1_code(+) '
           + 'group by s.book_or_not, s.oncate1_code, oncate1_name '
           + 'order by s.book_or_not, s.oncate1_code ';
  with dm1.OraQuery8, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 4;
      Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
      dtpFromDate1.SetFocus;
      Screen.Cursor := crdefault;
      Exit;
    end else begin
      BeginUpdate;
      RowCount := RecordCount+3;
      for i := 1 to RecordCount do begin
        Cells[0, i+1] := FieldByName('oncate1_code').asstring;
        Cells[1, i+1] := Trim(fieldbyname('oncate1_name').asstring);
        Floats[2,i+1] := fieldbyname('sale_ea1').AsCurrency;
        Floats[3,i+1] := fieldbyname('sale_ea2').AsCurrency;
        Floats[4,i+1] := fieldbyname('sale_ea1').AsCurrency - fieldbyname('sale_ea2').AsCurrency;
        Floats[5,i+1] := fieldbyname('sale_price1').AsCurrency;
        Floats[6,i+1] := fieldbyname('sale_price2').AsCurrency;
        Floats[7,i+1] := fieldbyname('sale_price1').AsCurrency - fieldbyname('sale_price2').AsCurrency;
        Cells[8, i+1] := '';

        Cells[9, i+1] := '';
        Cells[10,i+1] := '';

        Floats[11,i+1] := fieldbyname('buy_money1').AsCurrency;
        Floats[12,i+1] := fieldbyname('buy_money2').AsCurrency;
        Floats[13,i+1] := fieldbyname('buy_money1').AsCurrency - fieldbyname('buy_money2').AsCurrency;
        Cells[14, i+1] := '';

        Cells[20,i+1] := fieldbyname('oncate1_code').asstring;
        Cells[23,i+1] := fieldbyname('book_or_not').asstring;
        Next;
      end;
      EndUpdate;
      Cells[0,  RowCount-1] := '';
      Cells[1,  RowCount-1] := '합     계';
      Floats[2, RowCount-1] := ColumnSum(2, 2, RowCount-2);
      Floats[3, RowCount-1] := ColumnSum(3, 2, RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 2, RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 2, RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
      Floats[11,RowCount-1] := ColumnSum(11,2, RowCount-2);
      Floats[12,RowCount-1] := ColumnSum(12,2, RowCount-2);
      Floats[13,RowCount-1] := ColumnSum(13,2, RowCount-2);

      for i := 2 to RowCount-2 do begin
        if (Floats[6, i] = 0) or (Floats[7, i] = 0) then begin
          Cells[8, i] := '0';
        end else begin
          Cells[8, i] := Format('%5.2f',[(Floats[7, i] / Floats[6, i]) * 100]);
        end;

        Cells[9, i] := Format('%5.2f',[(Floats[2, i] / Floats[2, RowCount-1]) * 100]);
        Cells[10,i] := Format('%5.2f',[(Floats[5, i] / Floats[5, RowCount-1]) * 100]);

        if (Floats[11, i] = 0) or (Floats[12, i] = 0) then begin
          Cells[14, i] := '0';
        end else begin
          Cells[14, i] := Format('%5.2f',[(Floats[13, i] / Floats[12, i]) * 100]);
        end;
      end;
      if (Floats[6, RowCount-1] = 0) or (Floats[7, RowCount-1] = 0) then begin
        Cells[8, RowCount-1] := '0';
      end else begin
        Cells[8, RowCount-1] := Format('%5.2f',[(Floats[7, RowCount-1] / Floats[6, RowCount-1]) * 100]);
      end;

      if (Floats[11, RowCount-1] = 0) or (Floats[12, RowCount-1] = 0) then begin
        Cells[14, RowCount-1] := '0';
      end else begin
        Cells[14, RowCount-1] := Format('%5.2f',[(Floats[13, RowCount-1] / Floats[12, RowCount-1]) * 100]);
      end;
      FloatingFooter.Invalidate;
      Application.ProcessMessages;
    end;
    Screen.Cursor := crDefault;
    Row := 2;
    SetFocus;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM562.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM562.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM562.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    for i := 0 to 1 do MergeCells(i, 0, 1, 2);
    MergeCells(2, 0, 3, 1);
    Cells[2, 1] := '조회';
    Cells[3, 1] := '대비';
    Cells[4, 1] := '증감';
    MergeCells(5, 0, 4, 1);
    Cells[5, 1] := '조회';
    Cells[6, 1] := '대비';
    Cells[7, 1] := '증감';
    Cells[8, 1] := '증감율';
    MergeCells(9, 0, 2, 1);
    Cells[9, 1] := '수량';
    Cells[10,1] := '금액';
    MergeCells(11,0, 4, 1);
    Cells[11,1] := '조회';
    Cells[12,1] := '대비';
    Cells[13,1] := '증감';
    Cells[14,1] := '증감율';
  end;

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
end;

procedure TBM562.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM562.FormShow(Sender: TObject);
begin
  dtpFromDate1.Date := Now();
  dtpToDate1.Date := Now();
  dtpFromDate2.Date := Now();
  dtpToDate2.Date := Now();
  dtpFromDate1.SetFocus;
end;

procedure TBM562.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnDetail.OnClick(Self);
end;

procedure TBM562.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..7, 11..13]) then  HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [8..10, 14]) then HAlign := taCenter;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM562.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

end.
