unit uBM169;

interface

uses
  GUnit, tmsuFlxFormats, Clipbrd,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel;

type
  TBM169 = class(TForm)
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
    DetailPanel: TLMDSimplePanel;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label34: TLabel;
    edtFindBizName: TEdit;
    grdDetail2: TAdvStringGrid;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    cmbbxFromTime: TComboBox;
    Label35: TLabel;
    cmbbxToTime: TComboBox;
    Label62: TLabel;
    N2: TMenuItem;
    N3: TMenuItem;
    lblInBizname: TLabel;
    Label2: TLabel;
    cmbbxBranch: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdDetail2KeyPress(Sender: TObject; var Key: Char);
    procedure N3Click(Sender: TObject);
    procedure grdDetail2DblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdMainCheckBoxClick(Sender: TObject; ACol, ARow: Integer;
      State: Boolean);
  private
    { Private declarations }
    procedure DetailDataFetch2(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM169: TBM169;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uGoodsDetail;

procedure TBM169.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [3..7] then Format.Format := '#,##0';
end;

procedure TBM169.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..2, 8, 9] then ExportCellAsString := True;
  if GridCol in [3..7] then ExportCellAsString := False;
end;

procedure TBM169.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM169.btnExcelClick(Sender: TObject);
var
  i, n, k : integer;
begin
  if grdDetail2.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdDetail2, AdvGridExcelIO1, '주문현황 : ' + grdMain.Cells[1, grdMain.Row]);
  grdDetail2.SetFocus;
end;

procedure TBM169.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd',dtpFromDate.Date) + cmbbxFromTime.Text + '0000';
  xToDate := FormatDateTime('yyyymmdd',dtpToDate.Date) + cmbbxToTime.Text + '9999';

  if xFromDate > xToDate then begin
    Application.MessageBox('판매일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  GridClear(grdDetail2);
  try
    SQLText := 'select nvl(b.name,s.bizcode) as bizname, s.bizcode, '
             + '  sum(s.sale_ea) as sale_ea, sum(s.sale_money) as sale_money '
             + 'from biz b, '
             + '    (select sd.bizcode, sum(sd.ea) as sale_ea, sum(sd.sale_money) as sale_money '
             + '     from (select * from salede union all select * from tsalede) sd, '
             + '          (select * from sale union all select * from tsale) s '
             + '     where s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '       and s.cancel_flag = ''0'' '
             + '       and s.sale_date||s.sale_time between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '       and s.branchcode = sd.branchcode '
             + '       and s.salecode = sd.salecode '
             + '       and s.pos_no = sd.pos_no '
             + '       and sd.salediv_flag in (''1'',''2'') '
             + '     group by bizcode) s '
             + 'where s.bizcode = b.bizcode(+) ';
    if Length(Trim(edtFindBizName.Text)) <> 0 then begin
      SQLText := SQLText + ' and b.name like ''%' + edtFindBizName.Text + '%'' ';
    end;
    SQLText := SQLText
             + 'group by b.name, s.bizcode '
             + 'order by b.name, s.bizcode ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('bizname').AsString;
          Floats[2,i] := FieldByName('sale_ea').AsCurrency;
          Floats[3,i] := FieldByName('sale_money').AsCurrency;
          AddCheckBox(4, i, False, False);

          Cells[9, i] := 'N';
          Cells[10,i] := FieldByName('bizcode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[2,RowCount-1] := ColumnSum(2, 1, RowCount-2);
        Floats[3,RowCount-1] := ColumnSum(3, 1, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
    Application.ProcessMessages;
    Screen.Cursor := crDefault;
    grdMain.Row := 1;
    grdMain.AddCheckBox(4, 1, True, False);
    grdMain.OnCheckBoxClick(Sender, grdMain.Col, grdMain.Row, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM169.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM169.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM169.FormCreate(Sender: TObject);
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

  grdMain.AddCheckBoxColumn(4);
  grdMain.AddCheckBox(4, 0, False, False);
  //--grdMain.MouseActions.CheckAllCheck := True;

  grdMain.HideColumns(5, 10);
  grdDetail2.HideColumns(10, 10);
end;

procedure TBM169.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM169.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  cmbbxFromTime.ItemIndex := 8;
  dtpToDate.Date := Now();
  cmbbxToTime.ItemIndex := 19;

  lblInBizname.Caption := '';
  edtFindBizName.SetFocus;
end;

procedure TBM169.grdDetail2DblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  if ARow = 0 then Exit;

  ARow := grdDetail2.Row;
  GoodsDetail := TGoodsDetail.Create(self);
  try
    GoodsDetail.xPublicModifyCheck := 'Y';
    GoodsDetail.xPublicDetailGoodsCode := grdDetail2.Cells[10, ARow];
    GoodsDetail.ShowModal;
  finally
    GoodsDetail.Free;
  end;
end;

procedure TBM169.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 8]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3..7]) then HAlign := taRightJustify;
end;

procedure TBM169.grdDetail2KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #3 then begin
    Clipboard.AsText := Trim(grdDetail2.Cells[7, grdDetail2.Row]);
  end;
end;

procedure TBM169.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 4 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM169.grdMainCheckBoxClick(Sender: TObject; ACol, ARow: Integer;
  State: Boolean);
begin
  if grdMain.Cells[1, 1] = '' then Exit;
  DetailDataFetch2(ARow);
  grdMain.SetFocus;
end;

procedure TBM169.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..3]) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol = 4) then HAlign := taCenter;
end;

procedure TBM169.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (grdMain.Cells[9, ARow] = 'Y') then begin
    if (ARow > 0) and (ACol = 1) then begin
      aFont.Style := aFont.Style + [fsBold];
    end else begin
      aFont.Style := aFont.Style - [fsBold];
    end
  end;
  //--if grdMain.Cells[9, ARow] = 'Y' then AFont.Color := clRed;
end;

procedure TBM169.N3Click(Sender: TObject);
begin
  Clipboard.AsText := Trim(grdDetail2.Cells[8, grdDetail2.Row]);
end;

procedure TBM169.DetailDataFetch2(iRow: Integer);
var
  i, n : integer;
  Allow : Boolean;
  xFromDate, xToDate, inBizCode : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  xFromDate := FormatDateTime('yyyymmdd',dtpFromDate.Date) + cmbbxFromTime.Text + '0000';
  xToDate := FormatDateTime('yyyymmdd',dtpToDate.Date) + cmbbxToTime.Text + '9999';

  with grdMain do begin
    n := 0;
    inBizCode := '';
    lblInBizname.Caption := '매입처명 : ';
    for i := 1 to RowCount-1 do begin
      GetCheckBoxState(4, i, Allow);
      if Allow then begin
        if n = 0 then begin
          inBizCode := inBizCode + '''' + Cells[10, i];
          lblInBizname.Caption := lblInBizname.Caption + Cells[1, i];
        end else begin
          inBizCode := inBizCode + ''',''' + Cells[10, i];
          lblInBizname.Caption := lblInBizname.Caption + ', ' + Cells[1, i];
        end;
        Inc(n);
        Cells[9, i] := 'Y';
      end else begin
        Cells[9, i] := 'N';
      end;
    end;
    if inBizCode <> '' then begin
      inBizCode := '(' + inBizCode + ''')';
    end else begin
      lblInBizname.Caption := '';
      GridClear(grdDetail2);
      grdDetail2.RowCount := 3;
      Exit;
    end;
  end;

  GridClear(grdDetail2);
  SQLText := 'select g.goodscode, g.name as goodsname, p.name as pubname, g.writer, g.price, '
           + '  b.buy_ea, s.sale_ea, ss.stock_ea, 0 as order_ea, g.barcode, '
           + '  nvl(lg.stand1_info, '''') as stand1_info, nvl(lg.stand2_info, '''') as stand2_info, nvl(lg.stand3_info, '''') as stand3_info '
           + 'from goods g, pub p, '
           + '  (select sd.goodscode, sum(sd.ea) as sale_ea '
           + '   from (select * from salede union all select * from tsalede) sd, '
           + '        (select * from sale union all select * from tsale) s '
           + '   where s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '     and s.cancel_flag = ''0'' '
           + '     and s.sale_date||s.sale_time between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '     and s.branchcode = sd.branchcode '
           + '     and s.salecode = sd.salecode '
           + '     and s.pos_no = sd.pos_no '
           + '     and sd.salediv_flag in (''1'',''2'') '
           + '     and sd.bizcode in ' + inBizCode + ' '
           + '   group by goodscode) s, '
           + '  (select bd.goodscode, sum(bd.buy_ea) as buy_ea '
           + '   from buyde bd, buy b '
           + '   where b.branchcode = bd.branchcode '
           + '     and b.buy_no = bd.buy_no '
           + '     and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '     and b.reg_date <= ''' + Copy(xToDate,1,8) + ''' '
           + '     and b.bizcode in ' + inBizCode + ' '
           + '   group by bd.goodscode ) b, '
           + '  (select goodscode, sum(commit_ea+sellout_ea+cashbuy_ea) as stock_ea '
           + '   from stock '
           + '   where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '   group by goodscode) ss, '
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
           + 'where g.pubcode = p.pubcode '
           + '  and s.goodscode = g.goodscode '
           + '  and ss.goodscode = g.goodscode '
           + '  and g.goodscode = b.goodscode(+) '
           + '  and g.goodscode = lg.goodscode(+) '
           + 'order by goodsname, pubname, writer ';
  with dm1.OraQuery5, grdDetail2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Floats[3,i] := FieldByName('price').AsCurrency;
      Floats[4,i] := FieldByName('buy_ea').AsCurrency;
      Floats[5,i] := FieldByName('sale_ea').AsCurrency;
      Floats[6,i] := FieldByName('stock_ea').AsCurrency;
      Floats[7,i] := FieldByName('order_ea').AsCurrency;
      Cells[8, i] := FieldByName('barcode').AsString;
      Cells[9, i] := FieldByName('stand1_info').AsString;
      if FieldByName('stand2_info').AsString <> '' then begin
        Cells[9, i] := Cells[9, i] + ' , ' + FieldByName('stand2_info').AsString;
      end;
      if FieldByName('stand3_info').AsString <> '' then begin
        Cells[9, i] := Cells[9, i] + ' , ' + FieldByName('stand3_info').AsString;
      end;

      Cells[10, i] := FieldByName('goodscode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합     계';
    Floats[4,RowCount-1] := ColumnSum(4, 1, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 1, RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Application.ProcessMessages;
    Row := 1;
  end;
end;

end.
