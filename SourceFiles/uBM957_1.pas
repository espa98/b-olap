unit uBM957_1;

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
  TBM957_1 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    cmbbxBranch: TComboBox;
    cmbbx_cate1: TComboBox;
    btnExcel: TLMDButton;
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
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure cmbbx_cate1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    StringArray : array of array of string;
  public
    { Public declarations }
    xBranchIndex : integer;
    xBook_Or_Not, xCate1_Code : string;
  end;

var
  BM957_1: TBM957_1;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM957_1.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [3..7] then Format.Format := '#,##0';
end;

procedure TBM957_1.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..2, 8, 9] then ExportCellAsString := True;
  if GridCol in [3..7] then ExportCellAsString := False;
end;

procedure TBM957_1.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM957_1.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM957_1.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  try
    SQLText := 'select s.book_or_not, decode(s.book_or_not,''1'',''도서'',''2'',''음반'',''3'',''문구'',''4'',''잡화'') as book_kind, '
             + '  s.oncate1_code, nvl(o.oncate2_code,''99'') as oncate2_code, nvl(o.oncate2_name,''non Code'') as oncate2_name, '
             + '  s.stock_money, s.stock_ea, s.return_ea, s.deli_ea '
             + 'from onlinecategory2 o, '
             + ' (select g.book_or_not, g.oncate1_code, g.oncate2_code, '
             + '    sum(g.price * (s.commit_ea+s.sellout_ea+s.cashbuy_ea) * s.buy_rate * 0.01) as stock_money, '
             + '    sum(s.commit_ea+s.sellout_ea+s.cashbuy_ea) as stock_ea, '
             + '    sum(s.return_ea) as return_ea, sum(s.deli_ea) as deli_ea '
             + '  from stock s, goods g '
             + '  where s.goodscode = g.goodscode ';
    if cmbbxKind.ItemIndex = 0 then begin
      SQLtext := SQLText
             + '    and g.oncate1_code = ''' + Format('%2.2d',[Integer(cmbbx_cate1.Items.Objects[cmbbx_cate1.ItemIndex])]) + ''' ';
    end else begin
      SQLtext := SQLText
             + '    and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' '
             + '    and g.oncate1_code = ''' + Format('%2.2d',[Integer(cmbbx_cate1.Items.Objects[cmbbx_cate1.ItemIndex])]) + ''' ';
    end;
    SQLtext := SQLText
             + '    and s.bizcode <> ''00000'' '
             + '    and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  group by g.book_or_not, g.oncate1_code, g.oncate2_code) s '
             + 'where s.book_or_not = o.oncate_kind(+) '
             + '  and s.oncate1_code = o.oncate1_code(+) '
             + '  and s.oncate2_code = o.oncate2_code(+) '
             + 'order by s.book_or_not, o.oncate2_code, o.oncate2_name ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('재고자료가 없습니다.', '확인', MB_OK);
        cmbbx_cate1.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount+3;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := inttostr(i);
          Cells[1, i+1] := fieldbyname('oncate2_name').asstring;
          Cells[2, i+1] := fieldbyname('oncate2_code').asstring;
          Floats[3, i+1] := FieldByName('stock_ea').AsCurrency;
          Floats[4, i+1] := FieldByName('return_ea').AsCurrency;
          Floats[5, i+1] := FieldByName('deli_ea').AsCurrency;
          Floats[6, i+1] := FieldByName('stock_ea').AsCurrency + FieldByName('return_ea').AsCurrency + FieldByName('deli_ea').AsCurrency;
          Floats[7, i+1] := FieldByName('stock_money').AsCurrency;

          Cells[16,i+1] := FieldByName('book_or_not').AsString;
          Cells[17,i+1] := FieldByName('oncate1_code').AsString;
          Cells[18,i+1] := FieldByName('oncate2_code').AsString;
          Next;
        end;
        EndUpdate;
        Cells[0,  RowCount-1] := '';
        Cells[1,  RowCount-1] := '분 류 수 : ' + FormatFloat('#,##0', RecordCount);
        Floats[3, RowCount-1] := ColumnSum(3,  2, RowCount-2);
        Floats[4, RowCount-1] := ColumnSum(4,  2, RowCount-2);
        Floats[5, RowCount-1] := ColumnSum(5,  2, RowCount-2);
        Floats[6, RowCount-1] := ColumnSum(6,  2, RowCount-2);
        Floats[7, RowCount-1] := ColumnSum(7,  2, RowCount-2);
        FloatingFooter.Invalidate;

        for i := 2 to RowCount-1 do begin
          if Floats[6, i] = 0 then begin
            Cells[8, i] := '0.00'
          end else begin
            Cells[8, i] := Format('%5.2f',[(Floats[6, i] / Floats[6, RowCount-1]) * 100]);
          end;
          if Floats[7, i] = 0 then begin
            Cells[9, i] := '0.00';
          end else begin
            Cells[9, i] := Format('%5.2f',[(Floats[7, i] / Floats[7, RowCount-1]) * 100]);
          end;
        end;
      end;
      Application.ProcessMessages;
    end;
  finally
    Screen.Cursor := crDefault;
    grdMain.Row := 2;
    grdMain.SetFocus;
  end;
end;

procedure TBM957_1.cmbbx_cate1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM957_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM957_1.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(10, 25);
  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if i in [0..2, 7] then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(3, 0, 4, 1);
    Cells[3, 1] := '재고수량';
    Cells[4, 1] := '반품예정';
    Cells[5, 1] := '납품예정';
    Cells[6, 1] := '합  계';
    MergeCells(8, 0, 2, 1);
    Cells[8, 1] := '수량';
    Cells[9, 1] := '금액';
  end;
end;

procedure TBM957_1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM957_1.FormShow(Sender: TObject);
var
  i, nIndex : integer;
begin
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
  end;
  cmbbxBranch.ItemIndex := xBranchIndex;

  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind.ItemIndex := StrToInt(xBook_Or_Not);
  end;

  nIndex := 0;
  SQLText := 'select oncate1_code, oncate1_name '
           + 'from onlinecategory1 '
           + 'where oncate_kind = ''' + xBook_Or_Not + ''' '
           + 'order by oncate1_code';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbx_cate1.Items.Clear;
    cmbbx_cate1.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      cmbbx_cate1.Items.AddObject(FieldByName('oncate1_name').AsString, TObject(FieldByName('oncate1_code').AsInteger));
      if FieldByName('oncate1_code').AsString = xCate1_Code then nIndex := i;
      Next;
    end;
    cmbbx_cate1.ItemIndex := nIndex;
  end;

  btnFind.OnClick(Self);
end;

procedure TBM957_1.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 2, 8, 9]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..7]) then HAlign := taRightJustify;
end;

end.
