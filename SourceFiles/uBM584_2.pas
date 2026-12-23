unit uBM584_2;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel;

type
  TBM584_2 = class(TForm)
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
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    cmbbxOncate1: TComboBox;
    cmbbxOncate2: TComboBox;
    cmbbxKind: TComboBox;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnDetail: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxOncate1Change(Sender: TObject);
    procedure cmbbxKindChange(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnDetailClick(Sender: TObject);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure cmbbxBranchChange(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
  public
    { Public declarations }
    PublicBranchIndex : integer;
    PublicOnKind, PublicOncate1Code, PublicOncate2Code : string;
    PublicFromDate, PublicToDate : TDateTime;
  end;

var
  BM584_2: TBM584_2;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uGoodsDetail;

procedure TBM584_2.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [6..9] then Format.Format := '#,##0';
end;

procedure TBM584_2.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..5, 10..13] then ExportCellAsString := True;
  if GridCol in [6..9] then ExportCellAsString := False;
end;

procedure TBM584_2.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM584_2.btnDetailClick(Sender: TObject);
begin
  grdMain.OnDblClickCell(Sender, grdMain.Row, grdMain.Col);
end;

procedure TBM584_2.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  grdMain.UnHideColumns(12, 13);
  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.HideColumns(12, 13);
  grdMain.SetFocus;
end;

procedure TBM584_2.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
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
    SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, g.writer, g.price, '
             + '  g.oncate2_code, o2.oncate2_name, '
             + '  s.sale_ea, s.sale_price, s.sale_cost, '
             + '  nvl(ss.stock_ea,0) as stock_ea, b.name as bizname, '
             + '  nvl(lg.stand1_info, '''') as stand1_info, nvl(lg.stand2_info, '''') as stand2_info, '
             + '  nvl(lg.stand3_info, '''') as stand3_info '
             + 'from (select goodscode, bizcode, sum(sale_ea) as sale_ea, sum(sale_price) as sale_price, sum(sale_cost) as sale_cost '
             + '      from (select goodscode, bizcode, ea as sale_ea, (ea * price) as sale_price, sale_money as sale_cost '
             + '            from (select * from salede union all select * from tsalede) '
             + '            where salediv_flag in (''1'', ''2'') '
             + '              and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
    SQLText := SQLText
             + '              and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
             + '           ) '
             + '      group by goodscode, bizcode) s, '
             + '  goods g, pub p, biz b, onlinecategory1 o1, onlinecategory2 o2, '
             + '  (select goodscode, sum(commit_ea+sellout_ea+cashbuy_ea) as stock_ea '
             + '   from stock ';
  if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
    SQLText := SQLText
             + '   where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
             + '   group by goodscode) ss, '
             + '  (select goodscode, max(layer_name) as layer_name, max(stand1_info) as stand1_info, max(stand2_info) as stand2_info, max(stand3_info) as stand3_info '
             + '   from '
             + '    (select lg.goodscode, lb.layer_name, '
             + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand1_info, '
             + '       '''' as  stand2_info, '''' as  stand3_info '
             + '     from locate_base lb, locate_goods lg '
             + '     where lb.branchcode = lg.branchcode '
             + '       and lb.locate_code = lg.locate1_code ';
  if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
    SQLText := SQLText
             + '       and lg.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  end else begin
    SQLText := SQLText
             + '       and lg.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end;
  SQLText := SQLText
             + '    union all '
             + '     select lg.goodscode, '''' as layer_name, '''' as stand1_info, '
             + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand2_info, '
             + '      '''' as  stand3_info '
             + '     from locate_base lb, locate_goods lg '
             + '     where lb.branchcode = lg.branchcode '
             + '       and lb.locate_code = lg.locate2_code ';
  if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
    SQLText := SQLText
             + '       and lg.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  end else begin
    SQLText := SQLText
             + '       and lg.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end;
  SQLText := SQLText
             + '    union all '
             + '     select lg.goodscode, '''' as layer_name, '''' as  stand1_info, '''' as  stand2_info, '
             + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand3_info '
             + '     from locate_base lb, locate_goods lg '
             + '     where lb.branchcode = lg.branchcode '
             + '       and lb.locate_code = lg.locate3_code ';
  if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
    SQLText := SQLText
             + '       and lg.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  end else begin
    SQLText := SQLText
             + '       and lg.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end;
  SQLText := SQLText
             + '    ) '
             + '   group by goodscode) lg '
             + 'where s.goodscode = g.goodscode '
             + '  and s.bizcode = b.bizcode(+) '
             + '  and g.pubcode = p.pubcode(+) '
             + '  and g.book_or_not = o1.oncate_kind(+) '
             + '  and g.oncate1_code = o1.oncate1_code(+) '
             + '  and g.book_or_not = o2.oncate_kind(+) '
             + '  and g.oncate1_code = o2.oncate1_code(+) '
             + '  and g.oncate2_code = o2.oncate2_code(+) '
             + '  and g.goodscode = ss.goodscode(+) '
             + '  and g.goodscode = lg.goodscode(+) '
             + '  and s.sale_price <> 0 '
             + '  and g.book_or_not = ''' + IntToStr(cmbbxKind.ItemIndex) + ''' '
             + '  and g.oncate1_code = ' + Format('%2.2d', [Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])]) + ' ';
    if cmbbxOncate2.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '  and g.oncate2_code = ' + Format('%2.2d', [Integer(cmbbxOncate2.Items.Objects[cmbbxOncate2.ItemIndex])]) + ' ';
    end;
    SQLText := SQLText
             + 'order by oncate2_code, goodsname, pubname, writer, bizname ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
        dtpFromDate.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+3;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := IntToStr(i);
          Cells[1, i+1] := FieldByName('oncate2_name').AsString;
          Cells[2, i+1] := FieldByName('goodsname').AsString;
          Cells[3, i+1] := FieldByName('pubname').AsString;
          Cells[4, i+1] := FieldByName('writer').AsString;
          Floats[5,i+1] := FieldByName('price').AsCurrency;
          Floats[6,i+1] := FieldByName('sale_ea').AsCurrency;
          Floats[7,i+1] := FieldByName('sale_price').AsCurrency;
          Floats[8,i+1] := FieldByName('sale_cost').AsCurrency;
          Floats[9,i+1] := FieldByName('stock_ea').AsCurrency;
          Cells[10,i+1] := FieldByName('bizname').AsString;

          Cells[11,i+1] := FieldByName('stand1_info').AsString;
          if FieldByName('stand2_info').AsString <> '' then begin
            Cells[11,i+1] := Cells[11,i+1] + ' , ' + FieldByName('stand2_info').AsString;
          end;
          if FieldByName('stand3_info').AsString <> '' then begin
            Cells[11,i+1] := Cells[11,i+1] + ' , ' + FieldByName('stand3_info').AsString;
          end;

          Cells[12,i+1] := FieldByName('barcode').AsString;
          Cells[13,i+1] := FieldByName('goodscode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
        Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
        FloatingFooter.Invalidate;
      end;
      Application.ProcessMessages;
    end;
  finally
    Screen.Cursor := crDefault;
    //--grdMain.OnRowChanging(Self, 1, 2, Allow);
    grdMain.Row := 2;
    grdMain.SetFocus;
  end;
end;

procedure TBM584_2.cmbbxBranchChange(Sender: TObject);
var
  tmpIndex : integer;
begin
  tmpIndex := cmbbxKind.ItemIndex;
  cmbbxKind.ItemIndex := 0;
  if tmpIndex <> cmbbxKind.ItemIndex then cmbbxKind.OnChange(Self);
end;

procedure TBM584_2.cmbbxKindChange(Sender: TObject);
var
  i, nIndex : integer;
begin
  nIndex := 0;
  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + IntToStr(cmbbxKind.ItemIndex+1)+ ''' '
           + 'order by oncate1_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOncate1.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxOncate1.Items.AddObject(FieldByName('oncate1_name').AsString, TObject(FieldByName('oncate1_code').AsInteger));
      Next;
    end;
    cmbbxOncate1.ItemIndex := 0;
  end;

  nIndex := 0;
  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + IntToStr(cmbbxKind.ItemIndex+1)+ ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])) + ' '
           + 'order by oncate2_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOncate2.Clear;
    cmbbxOncate2.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      cmbbxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').AsInteger));
      Next;
    end;
    cmbbxOncate2.ItemIndex := 0;
  end;
end;

procedure TBM584_2.cmbbxOncate1Change(Sender: TObject);
var
  i, nIndex : integer;
begin
  nIndex := 0;
  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + IntToStr(cmbbxKind.ItemIndex+1)+ ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])) + ' '
           + 'order by oncate1_code, oncate2_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOncate2.Clear;
    cmbbxOncate2.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      cmbbxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').AsInteger));
      Next;
    end;
    cmbbxOncate2.ItemIndex := 0;
  end;
end;

procedure TBM584_2.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM584_2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM584_2.FormCreate(Sender: TObject);
var
  i : integer;
begin
  with grdMain do begin
    HideColumns(12, 13);
    for i := 0 to ColCount-1 do begin
      if (i in [0..5, 9, 10..13]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(6, 0, 3, 1);
    Cells[6, 1] := '수량';
    Cells[7, 1] := '판매금액';
    Cells[8, 1] := '실판매액';
  end;
end;

procedure TBM584_2.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM584_2.FormShow(Sender: TObject);
var
  i, nIndex : integer;
begin
  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
  end;
  cmbbxBranch.ItemIndex := PublicBranchIndex;

  nIndex := 0;
  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxKind.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      if FieldByName('kind').AsString = PublicOnKind then nIndex := i;
      Next;
    end;
    cmbbxKind.ItemIndex := nIndex;
  end;

  nIndex := 0;
  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + IntToStr(cmbbxKind.ItemIndex)+ ''' '
           + 'order by oncate1_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOncate1.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxOncate1.Items.AddObject(FieldByName('oncate1_name').AsString, TObject(FieldByName('oncate1_code').AsInteger));
      if FieldByName('oncate1_code').AsString = PublicOncate1Code then nIndex := i;
      Next;
    end;
    cmbbxOncate1.ItemIndex := nIndex;
  end;

  nIndex := 0;
  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + IntToStr(cmbbxKind.ItemIndex)+ ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])) + ' '
           + 'order by oncate1_code, oncate2_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOncate2.Clear;
    cmbbxOncate2.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      cmbbxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').AsInteger));
      if FieldByName('oncate2_code').AsString = PublicOncate2Code then nIndex := i;
      Next;
    end;
    cmbbxOncate2.ItemIndex := nIndex;
  end;

  dtpFromDate.Date := PublicFromDate;
  dtpToDate.Date := PublicToDate;

  btnFind.OnClick(Self);
end;

procedure TBM584_2.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdMain.Row := ARow;
  GoodsDetail := TGoodsDetail.Create(self);
  try
    GoodsDetail.xPublicModifyCheck := 'N';
    GoodsDetail.xPublicDetailGoodsCode := grdMain.Cells[13, ARow];
    GoodsDetail.ShowModal;
  finally
    GoodsDetail.Free;
    grdMain.SetFocus;
  end;
end;

procedure TBM584_2.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [5..9]) then HAlign := taRightJustify;
end;

procedure TBM584_2.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
//--var
  //--i : integer;
  //--xFromDate, xToDate : string;
begin
  {
  if (NewRow < 2) or (NewRow > grdMain.RowCount-2) then begin
    GridClear(grdDetail);
    grdDetail.RowCount := 3;
    Screen.Cursor := crSQLWait;
    Exit;
  end;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail);
  try
    SQLText := 'select bh.branchcode, bh.name as branchname, '
             + '  g.goodscode, g.name as goodsname, p.name as pubname, g.writer, g.price, '
             + '  nvl(s.sale_ea,0) as sale_ea, nvl(s.sale_price,0) as sale_price, '
             + '  nvl(s.sale_cost,0) as sale_cost, nvl(ss.sum1_ea,0) as stock_ea, nvl(s.bizname,'''') as bizname '
             + 'from (select branchcode, bizcode, bizname, sum(sale_ea) as sale_ea, sum(sale_price) as sale_price, sum(sale_cost) as sale_cost '
             + '      from (select s.branchcode, s.bizcode, b.name as bizname, '
             + '              s.ea as sale_ea, (s.ea * s.price) as sale_price, (s.ea * s.sale_cost) as sale_cost '
             + '            from (select * from salebuyrate union all select * from tsalebuyrate) s, biz b '
             + '            where s.branchcode <> ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '              and s.goodscode = ''' + grdMain.Cells[13, NewRow] + ''' '
             + '              and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '              and s.bizcode = b.bizcode '
             + '           ) '
             + '      group by branchcode, bizcode, bizname) s, branch bh, goods g, pub p, stock_summary ss '
             + 'where bh.branchcode = s.branchcode '
             + '  and g.pubcode = p.pubcode '
             + '  and bh.branchcode = ss.branchcode '
             + '  and g.goodscode = ss.goodscode '
             + '  and g.goodscode = ''' + grdMain.Cells[13, NewRow] + ''' '
             + '  and bh.branchcode <> ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + 'order by branchcode, branchname, goodsname, pubname, writer, bizname ';
    with dm1.OraQuery6, grdDetail do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Cells[0,  i] := IntToStr(i);
          Cells[1,  i] := FieldByName('branchname').AsString;
          Cells[2,  i] := FieldByName('goodsname').AsString;
          Cells[3,  i] := FieldByName('pubname').AsString;
          Cells[4,  i] := FieldByName('writer').AsString;
          Floats[5, i] := FieldByName('price').AsCurrency;
          Floats[6, i] := FieldByName('sale_ea').AsCurrency;
          Floats[7, i] := FieldByName('sale_price').AsCurrency;
          Floats[8, i] := FieldByName('sale_cost').AsCurrency;
          Floats[9, i] := FieldByName('stock_ea').AsCurrency;
          Cells[10, i] := FieldByName('bizname').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[6,RowCount-1] := ColumnSum(6, 1, RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
        Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
        FloatingFooter.Invalidate;
      end;
      Application.ProcessMessages;
    end;
  finally
    Screen.Cursor := crDefault;
    grdMain.SetFocus;
  end;
  }
end;

end.
