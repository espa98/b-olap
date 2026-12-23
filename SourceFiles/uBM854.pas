unit uBM854;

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
  TBM854 = class(TForm)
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
    Label44: TLabel;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    cmbbxFromBranch: TComboBox;
    Label2: TLabel;
    grdDetail: TAdvStringGrid;
    Label8: TLabel;
    cmbbxToBranch: TComboBox;
    GroupBox1: TGroupBox;
    rbKind1: TRadioButton;
    rbKind2: TRadioButton;
    lblMessage1: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    lblDirection: TLabel;
    edtFindGoodsName: TEdit;
    Label7: TLabel;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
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
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure cmbbxFromBranchKeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxFromBranchChange(Sender: TObject);
    procedure rbKind1Click(Sender: TObject);
    procedure rbKind2Click(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM854: TBM854;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM854.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [2..3] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [7..11] then Format.Format := '#,##0';
  end;
end;

procedure TBM854.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [0, 1] then ExportCellAsString := True;
    if GridCol in [2, 3] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [1..6] then ExportCellAsString := True;
    if GridCol in [7..11] then ExportCellAsString := False;
  end;
end;

procedure TBM854.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM854.btnExcelClick(Sender: TObject);
var
  i, n : integer;
begin
  GridClear(grdExcel);
  grdExcel.BeginUpdate;
  for i := 1 to grdMain.RowCount-2 do begin
    //--grdExcel.AddRow;
    grdMain.Row := i;
    grdExcel.Cells[0, grdExcel.RowCount-1] := grdMain.Cells[0, i];
    grdExcel.Cells[1, grdExcel.RowCount-1] := grdMain.Cells[1, i];
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdMain.Cells[2, i];
    grdExcel.Cells[3, grdExcel.RowCount-1] := grdMain.Cells[3, i];
    grdExcel.Cells[12,grdExcel.RowCount-1] := '0';

    grdExcel.AddRow;
    grdExcel.Cells[1, grdExcel.RowCount-1] := 'NO';
    grdExcel.Cells[1, grdExcel.RowCount-1] := 'NO';
    if rbKind1.Checked then begin
      grdExcel.Cells[2, grdExcel.RowCount-1] := '입고일자';
    end else begin
      grdExcel.Cells[2, grdExcel.RowCount-1] := '출고일자';
    end;
    grdExcel.Cells[3, grdExcel.RowCount-1] := '전표번호';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '구분';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '매입처명';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '구분';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '정가';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '매입율';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '단가';
    grdExcel.Cells[10,grdExcel.RowCount-1] := '수량';
    grdExcel.Cells[11,grdExcel.RowCount-1] := '금액';
    for n := 1 to grdDetail.RowCount-2 do begin
      grdExcel.AddRow;
      grdDetail.Row := n;
      grdExcel.Cells[1, grdExcel.RowCount-1] := grdDetail.Cells[0, n];
      grdExcel.Cells[2, grdExcel.RowCount-1] := grdDetail.Cells[1, n];
      grdExcel.Cells[3, grdExcel.RowCount-1] := grdDetail.Cells[2, n];
      grdExcel.Cells[4, grdExcel.RowCount-1] := grdDetail.Cells[3, n];
      grdExcel.Cells[5, grdExcel.RowCount-1] := grdDetail.Cells[4, n];
      grdExcel.Cells[6, grdExcel.RowCount-1] := grdDetail.Cells[5, n];
      grdExcel.Cells[7, grdExcel.RowCount-1] := grdDetail.Cells[6, n];
      grdExcel.Cells[8, grdExcel.RowCount-1] := grdDetail.Cells[7, n];
      grdExcel.Cells[9, grdExcel.RowCount-1] := grdDetail.Cells[8, n];
      grdExcel.Cells[10,grdExcel.RowCount-1] := grdDetail.Cells[9, n];
      grdExcel.Cells[11,grdExcel.RowCount-1] := grdDetail.Cells[10,n];
      grdExcel.Cells[12,grdExcel.RowCount-1] := '1';
    end;
  end;
  grdExcel.EndUpdate;
  grdExcel.HideColumn(12);
  ExcelExport1(grdExcel, AdvGridExcelIO1);
  grdExcel.UnHideColumn(12);
  grdMain.Row := 1;
  grdMain.SetFocus;
end;

procedure TBM854.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select i.goodscode, g.name as goodsname, '
             + '  nvl(sum(i.intra_ea), 0) as intra_ea, '
             + '  nvl(sum(i.buy_money), 0) as intra_money '
             + 'from (select i.t_branchcode, i.f_branchcode, i.putin_date, i.putout_date, '
             + '        i.intra_no, id.goodscode, id.intra_ea, id.buy_money '
             + '      from intrade i, intradede id '
             + '      where i.intra_no = id.intra_no '
             + '        and i.flow_flag = ''4'' '
             + '        and i.did_print = ''1'' '
             + '     union all '
             + '      select i.t_branchcode, i.f_branchcode, i.putin_date, i.putout_date, '
             + '        i.intra_no, id.goodscode, id.intra_ea, id.buy_money '
             + '      from intrade2 i, intradede2 id '
             + '      where i.intra_no = id.intra_no '
             + '        and i.flow_flag = ''4'' '
             + '        and i.did_print = ''1'') i, goods g '
             + 'where i.goodscode = g.goodscode '
             + '  and g.name like ''%' + StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]) + '%'' ';
    if (rbKind1.Checked) then begin
      SQLText := SQLText
             + '  and i.putin_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and i.f_branchcode = ''' + IntToStr(Integer(cmbbxToBranch.Items.Objects[cmbbxToBranch.ItemIndex])) + ''' '
             + '  and i.t_branchcode = ''' + IntToStr(Integer(cmbbxFromBranch.Items.Objects[cmbbxFromBranch.ItemIndex])) + ''' ';
    end else if (rbKind2.Checked) then begin
      SQLText := SQLText
             + '  and i.putout_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and i.f_branchcode = ''' + IntToStr(Integer(cmbbxFromBranch.Items.Objects[cmbbxFromBranch.ItemIndex])) + ''' '
             + '  and i.t_branchcode = ''' + IntToStr(Integer(cmbbxToBranch.Items.Objects[cmbbxToBranch.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + 'group by i.goodscode, g.name '
             + 'order by goodsname ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('내부업무자료가 없습니다.', '확인', MB_OK);
        dtpFromDate.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('goodsname').AsString;
          Floats[2,i] := FieldByName('intra_ea').AsCurrency;
          Floats[3,i] := FieldByName('intra_money').AsCurrency;

          Cells[4, i] := FieldByName('goodscode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[2,RowCount-1] := ColumnSum(2, 1, RowCount-2);
        Floats[3,RowCount-1] := ColumnSum(3, 1, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdMain.Row := 1;
    grdMain.OnRowChanging(Sender, 0, 1, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM854.cmbbxFromBranchChange(Sender: TObject);
var
  i : integer;
begin
  SQLText := 'select * from branch '
           + 'where branchcode <> ''' + IntToStr(Integer(cmbbxFromBranch.Items.Objects[cmbbxFromBranch.ItemIndex])) + ''' '
           + 'order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxToBranch.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxToBranch.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
    cmbbxToBranch.ItemIndex := 0;
  end;
end;

procedure TBM854.cmbbxFromBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM854.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM854.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(4, 10);

  rbKind1.Checked := True;
  rbKind2.Checked := False;

  with grdMain do begin
    Cells[2, 0] := '입고수량';
    Cells[3, 0] := '입고금액';
  end;
  grdDetail.Cells[1, 0] := '입고일자';
  lblDirection.Caption := '<-';

  nIndex := 0;
  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxFromBranch.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxFromBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      if FieldByName('branchcode').AsString = MainForm.UserBranchCode then nIndex := i;
      Next;
    end;
    cmbbxFromBranch.ItemIndex := nIndex;
  end;

  SQLText := 'select * from branch '
           + 'where branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + 'order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxToBranch.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxToBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
    cmbbxToBranch.ItemIndex := 0;
  end;
end;

procedure TBM854.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM854.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
end;

procedure TBM854.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0..3, 5, 7]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [6, 8..10]) then HAlign := taRightJustify;
end;

procedure TBM854.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[12, ARow] = '0' then begin
    if (ARow > 0) and (ACol in [0]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [2, 3]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '1' then begin
    if (ARow > 0) and (ACol in [1..4, 6, 8]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [7, 9..11]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;
end;

procedure TBM854.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3]) then HAlign := taRightJustify;
end;

procedure TBM854.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM854.rbKind1Click(Sender: TObject);
begin
  with grdMain do begin
    Cells[2, 0] := '입고수량';
    Cells[3, 0] := '입고금액';
  end;
  with grdExcel do begin
    Cells[2, 0] := '입고수량';
    Cells[3, 0] := '입고금액';
  end;
  grdDetail.Cells[1, 0] := '입고일자';
  lblDirection.Caption := '<-';

  GridClear(grdMain);
  grdMain.RowCount := 3;
  GridClear(grdDetail);
  grdDetail.RowCount := 3;
end;

procedure TBM854.rbKind2Click(Sender: TObject);
begin
  with grdMain do begin
    Cells[2, 0] := '출고수량';
    Cells[3, 0] := '출고금액';
  end;
  with grdExcel do begin
    Cells[2, 0] := '출고수량';
    Cells[3, 0] := '출고금액';
  end;
  grdDetail.Cells[1, 0] := '출고일자';
  lblDirection.Caption := '->';

  GridClear(grdMain);
  grdMain.RowCount := 3;
  GridClear(grdDetail);
  grdDetail.RowCount := 3;
end;

procedure TBM854.DetailDataFetch(iRow: Integer);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  SQLText := 'select g.goodscode, g.name as goodsname, p.name as pubname, g.price '
             + 'from goods g, pub p '
             + 'where g.pubcode = p.pubcode '
             + '  and g.goodscode = ''' + grdMain.Cells[4, iRow] + ''' ';
  with dm1.OraQuery5, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      lblMessage1.Caption := FieldByName('goodsname').AsString + ' / '
                           + FieldByName('pubname').AsString + ' / '
                           + Add_Comma(FieldByName('price').AsString);
    end else begin
      lblMessage1.Caption := '';
    end;
  end;

  GridClear(grdDetail);
  if (rbKind1.Checked) then begin
    SQLText := 'select i.putin_date as put_date, i.intra_no, b.name as bizname, '
  end else if (rbKind2.Checked) then begin
    SQLText := 'select i.putout_date as put_date, i.intra_no, b.name as bizname, '
  end;
  SQLText := SQLText
             + '  i.kind, i.buydiv_flag, i.intra_ea, i.buy_money, i.buy_cost, i.buy_rate, i.goods_price '
             + 'from (select i.t_branchcode, i.f_branchcode, i.putin_date, i.putout_date, i.intra_no, '
             + '        id.goodscode, id.bizcode, id.buydiv_flag, id.intra_ea, id.buy_money, '
             + '        id.buy_cost, id.buy_rate, id.goods_price, ''1'' as kind '
             + '      from intrade i, intradede id '
             + '      where i.intra_no = id.intra_no '
             + '        and i.flow_flag = ''4'' '
             + '        and i.did_print = ''1'' '
             + '     union all '
             + '      select i.t_branchcode, i.f_branchcode, i.putin_date, i.putout_date, i.intra_no, '
             + '        id.goodscode, id.bizcode, id.buydiv_flag, id.intra_ea, id.buy_money, '
             + '        id.buy_cost, id.buy_rate, id.goods_price, ''2'' as kind '
             + '      from intrade2 i, intradede2 id '
             + '      where i.intra_no = id.intra_no '
             + '        and i.flow_flag = ''4'' '
             + '        and i.did_print = ''1'') i, biz b '
             + 'where i.bizcode = b.bizcode '
             + '  and i.goodscode = ''' + grdMain.Cells[4, iRow] + ''' ';
    if (rbKind1.Checked) then begin
      SQLText := SQLText
             + '  and i.putin_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and i.f_branchcode = ''' + IntToStr(Integer(cmbbxToBranch.Items.Objects[cmbbxToBranch.ItemIndex])) + ''' '
             + '  and i.t_branchcode = ''' + IntToStr(Integer(cmbbxFromBranch.Items.Objects[cmbbxFromBranch.ItemIndex])) + ''' ';
    end else if (rbKind2.Checked) then begin
      SQLText := SQLText
             + '  and i.putout_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and i.f_branchcode = ''' + IntToStr(Integer(cmbbxFromBranch.Items.Objects[cmbbxFromBranch.ItemIndex])) + ''' '
             + '  and i.t_branchcode = ''' + IntToStr(Integer(cmbbxToBranch.Items.Objects[cmbbxToBranch.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + 'order by put_date, i.intra_no, i.kind ';
  with dm1.OraQuery6, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('put_date').AsString;
      Cells[2, i] := FieldByName('intra_no').AsString;
      Cells[3, i] := FieldByName('kind').AsString;
      Cells[4, i] := FieldByName('bizname').AsString;
      case FieldByName('buydiv_flag').Asinteger of
        1 : Cells[5, i] := '위탁';
        2 : Cells[5, i] := '매절';
        3 : Cells[5, i] := '현매';
      end;
      Floats[6, i] := FieldByName('goods_price').AsCurrency;
      Floats[7, i] := FieldByName('buy_rate').AsCurrency;
      Floats[8, i] := FieldByName('buy_cost').AsCurrency;
      Floats[9, i] := FieldByName('intra_ea').AsCurrency;
      Floats[10,i] := FieldByName('buy_money').AsCurrency;
      Next;
    end;
    EndUpdate;
    Cells[1,  RowCount-1] := '합     계';
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10,1, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 1;
  end;
end;

end.
