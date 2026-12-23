unit uBM957_2;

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
  TBM957_2 = class(TForm)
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
    Report153_1: TfrxReport;
    StringDS153_1: TfrxUserDataSet;
    cmbbxKind: TComboBox;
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
  BM957_2: TBM957_2;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM957_2.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [7, 8] then Format.Format := '#,##0';
end;

procedure TBM957_2.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..6, 9] then ExportCellAsString := True;
  if GridCol in [7, 8] then ExportCellAsString := False;
end;

procedure TBM957_2.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM957_2.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM957_2.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  try
    SQLText := 'select s.book_or_not, '
             + '  decode(s.book_or_not,''1'',''도서'',''2'',''음반'',''3'',''문구'',''4'',''잡화'') as book_kind, '
             + '  s.barcode, s.goodsname, s.pubname, s.price, o1.oncate1_code, o1.oncate1_name, '
             + '  nvl(o2.oncate2_code,''99'') as oncate2_code, nvl(o2.oncate2_name,''non Code'') as oncate2_name, '
             + '  s.stock_ea, s.return_ea, s.deli_ea, '
             + '  nvl(lg.stand1_info, '''') as stand1_info, nvl(lg.stand2_info, '''') as stand2_info, nvl(lg.stand3_info, '''') as stand3_info '
             + 'from onlinecategory1 o1, onlinecategory2 o2, '
             + ' (select g.barcode, g.goodscode, g.name as goodsname, p.name as pubname, g.price, g.book_or_not, '
             + '    g.oncate1_code, g.oncate2_code,s.stock_ea, s.return_ea, s.deli_ea '
             + '  from goods g, pub p, '
             + '      (select branchcode, goodscode, sum(commit_ea+sellout_ea+cashbuy_ea) as stock_ea, '
             + '         sum(return_ea) as return_ea, sum(deli_ea) as deli_ea '
             + '       from stock '
             + '       where bizcode <> ''00000'' '
             + '         and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '       group by branchcode, goodscode) s '
             + '  where s.goodscode = g.goodscode '
             + '    and g.pubcode = p.pubcode ';
    if cmbbxKind.ItemIndex = 0 then begin
      SQLtext := SQLText
             + '    and g.oncate1_code = ''' + Format('%2.2d',[Integer(cmbbx_cate1.Items.Objects[cmbbx_cate1.ItemIndex])]) + ''' ';
    end else begin
      SQLtext := SQLText
             + '    and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' '
             + '    and g.oncate1_code = ''' + Format('%2.2d',[Integer(cmbbx_cate1.Items.Objects[cmbbx_cate1.ItemIndex])]) + ''' ';
    end;
    SQLtext := SQLText
             + '  ) s, '
             + '  (select goodscode, max(layer_name) as layer_name, max(stand1_info) as stand1_info, max(stand2_info) as stand2_info, max(stand3_info) as stand3_info '
             + '   from '
             + '    (select lg.goodscode, lb.layer_name, '
             + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand1_info, '
             + '       '''' as  stand2_info, '''' as  stand3_info '
             + '     from locate_base lb, locate_goods lg '
             + '     where lb.branchcode = lg.branchcode '
             + '       and lb.locate_code = lg.locate1_code '
             + '       and lg.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '    union all '
             + '     select lg.goodscode, '''' as layer_name, '''' as stand1_info, '
             + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand2_info, '
             + '      '''' as  stand3_info '
             + '     from locate_base lb, locate_goods lg '
             + '     where lb.branchcode = lg.branchcode '
             + '       and lb.locate_code = lg.locate2_code '
             + '       and lg.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '    union all '
             + '     select lg.goodscode, '''' as layer_name, '''' as  stand1_info, '''' as  stand2_info, '
             + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand3_info '
             + '     from locate_base lb, locate_goods lg '
             + '     where lb.branchcode = lg.branchcode '
             + '       and lb.locate_code = lg.locate3_code '
             + '       and lg.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '    ) '
             + '   group by goodscode) lg '
             //
             + 'where s.book_or_not = o1.oncate_kind(+) '
             + '  and s.oncate1_code = o1.oncate1_code(+) '
             + '  and s.book_or_not = o2.oncate_kind(+) '
             + '  and s.oncate1_code = o2.oncate1_code(+) '
             + '  and s.oncate2_code = o2.oncate2_code(+) '
             + '  and s.goodscode = lg.goodscode(+) '
             + 'order by s.book_or_not, o1.oncate1_code, o2.oncate2_code, s.goodsname ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('재고자료가 없습니다.', '확인', MB_OK);
        cmbbx_cate1.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount+2;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := inttostr(i);
          Cells[1, i] := fieldbyname('book_kind').asstring;
          Cells[2, i] := fieldbyname('oncate1_name').asstring;
          Cells[3, i] := fieldbyname('oncate2_name').asstring;
          Cells[4, i] := fieldbyname('barcode').asstring;
          Cells[5, i] := FieldByName('goodsname').asstring;
          Cells[6, i] := FieldByName('pubname').asstring;
          Floats[7,i] := FieldByName('price').AsCurrency;
          Floats[8,i] := FieldByName('stock_ea').AsCurrency + FieldByName('return_ea').AsCurrency + FieldByName('deli_ea').AsCurrency;
          Cells[9, i] := FieldByName('stand1_info').AsString;
          if FieldByName('stand2_info').AsString <> '' then begin
            Cells[9, i] := Cells[9, i] + ' , ' + FieldByName('stand2_info').AsString;
          end;
          if FieldByName('stand3_info').AsString <> '' then begin
            Cells[9, i] := Cells[9, i] + ' , ' + FieldByName('stand3_info').AsString;
          end;

          Cells[16,i+1] := FieldByName('book_or_not').AsString;
          Cells[17,i+1] := FieldByName('oncate1_code').AsString;
          Cells[18,i+1] := FieldByName('oncate2_code').AsString;
          Next;
        end;
        EndUpdate;
        Cells[0,  RowCount-1] := '';
        Cells[5,  RowCount-1] := '도서종수 : ' + FormatFloat('#,##0', RecordCount);
        Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
        FloatingFooter.Invalidate;
      end;
      Application.ProcessMessages;
    end;
  finally
    Screen.Cursor := crDefault;
    grdMain.Row := 1;
    grdMain.SetFocus;
  end;
end;

procedure TBM957_2.cmbbx_cate1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM957_2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM957_2.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM957_2.FormShow(Sender: TObject);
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

procedure TBM957_2.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [7, 8]) then HAlign := taRightJustify;
end;

end.
