unit uBM853;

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
  TBM853 = class(TForm)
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
  BM853: TBM853;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM853.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [4..5] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [6..10] then Format.Format := '#,##0';
  end;
end;

procedure TBM853.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [0..3, 6] then ExportCellAsString := True;
    if GridCol in [4, 5] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [1..5] then ExportCellAsString := True;
    if GridCol in [6..10] then ExportCellAsString := False;
  end;
end;

procedure TBM853.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM853.btnExcelClick(Sender: TObject);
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
    grdExcel.Cells[4, grdExcel.RowCount-1] := grdMain.Cells[4, i];
    grdExcel.Cells[5, grdExcel.RowCount-1] := grdMain.Cells[5, i];
    grdExcel.Cells[6, grdExcel.RowCount-1] := grdMain.Cells[6, i];
    grdExcel.Cells[12,grdExcel.RowCount-1] := '0';

    grdExcel.AddRow;
    grdExcel.Cells[1, grdExcel.RowCount-1] := 'NO';
    grdExcel.Cells[2, grdExcel.RowCount-1] := '도서명';
    grdExcel.Cells[3, grdExcel.RowCount-1] := '출판사명';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '매입처명';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '구분';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '정가';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '단가';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '수량';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '금액';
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
      grdExcel.Cells[12,grdExcel.RowCount-1] := '1';
    end;
  end;
  grdExcel.EndUpdate;
  grdExcel.HideColumn(12);
  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdExcel.UnHideColumn(12);
  grdMain.Row := 1;
  grdMain.SetFocus;
end;

procedure TBM853.btnFindClick(Sender: TObject);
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
    if (rbKind1.Checked) then begin
      SQLText := 'select kind, intra_no, putin_date as put_date, flow_flag, ';
    end else if (rbKind2.Checked) then begin
      SQLText := 'select kind, intra_no, putout_date as put_date, flow_flag, ';
    end;
    SQLText := SQLText
             + '  nvl(sum(intra_ea), 0) as intra_ea, '
             + '  nvl(sum(buy_money), 0) as intra_money '
             + 'from (select ''1'' as kind, i.t_branchcode, i.f_branchcode, i.putin_date, i.putout_date, '
             + '        i.intra_no, i.flow_flag, id.intra_ea, id.buy_money '
             + '      from intrade i, intradede id '
             + '      where i.intra_no = id.intra_no '
             //+ '        and i.flow_flag = ''4'' '
             + '        and i.did_print = ''1'' '
             + '     union all '
             + '      select ''2'' as kind, i.t_branchcode, i.f_branchcode, i.putin_date, i.putout_date, '
             + '        i.intra_no, i.flow_flag, id.intra_ea, id.buy_money '
             + '      from intrade2 i, intradede2 id '
             + '      where i.intra_no = id.intra_no '
             //+ '        and i.flow_flag = ''4'' '
             + '        and i.did_print = ''1'') ';
    if (rbKind1.Checked) then begin
      SQLText := SQLText
             + 'where putin_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and f_branchcode = ''' + IntToStr(Integer(cmbbxToBranch.Items.Objects[cmbbxToBranch.ItemIndex])) + ''' '
             + '  and t_branchcode = ''' + IntToStr(Integer(cmbbxFromBranch.Items.Objects[cmbbxFromBranch.ItemIndex])) + ''' '
             + 'group by kind, intra_no, putin_date, flow_flag ';
    end else if (rbKind2.Checked) then begin
      SQLText := SQLText
             + 'where putout_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and f_branchcode = ''' + IntToStr(Integer(cmbbxFromBranch.Items.Objects[cmbbxFromBranch.ItemIndex])) + ''' '
             + '  and t_branchcode = ''' + IntToStr(Integer(cmbbxToBranch.Items.Objects[cmbbxToBranch.ItemIndex])) + ''' '
             + 'group by kind, intra_no, putout_date, flow_flag ';
    end;
    SQLText := SQLText
             + 'order by put_date, kind, intra_no ';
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
          Cells[1, i] := Copy(FieldByName('put_date').AsString,1,4) + '-'
                       + Copy(FieldByName('put_date').AsString,5,2) + '-'
                       + Copy(FieldByName('put_date').AsString,7,2);
          Cells[2, i] := FieldByName('intra_no').AsString;
          if FieldByName('kind').AsString = '1' then begin
            Cells[3, i] := '일반';
          end else begin
            Cells[3, i] := '물류';
          end;
          Floats[4,i] := FieldByName('intra_ea').AsCurrency;
          Floats[5,i] := FieldByName('intra_money').AsCurrency;
          if FieldByName('flow_flag').AsString = '2' then begin
            Cells[6, i] := 'X';
          end else begin
            Cells[6, i] := 'O';
          end;

          Cells[8, i] := FieldByName('intra_no').AsString;
          Cells[9, i] := FieldByName('kind').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[4,RowCount-1] := ColumnSum(4, 1, RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5, 1, RowCount-2);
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

procedure TBM853.cmbbxFromBranchChange(Sender: TObject);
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

procedure TBM853.cmbbxFromBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM853.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM853.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(7, 10);

  rbKind1.Checked := True;
  rbKind2.Checked := False;

  with grdMain do begin
    Cells[1, 0] := '입고일자';
    Cells[4, 0] := '입고수량';
    Cells[5, 0] := '입고금액';
  end;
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

procedure TBM853.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM853.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
end;

procedure TBM853.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 4, 6]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 7..9]) then HAlign := taRightJustify;
end;

procedure TBM853.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[12, ARow] = '0' then begin
    if (ARow > 0) and (ACol in [0..3, 6]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [4, 5]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '1' then begin
    if (ARow > 0) and (ACol in [1, 5, 7]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [6, 8..10]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;
end;

procedure TBM853.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..3, 6]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 5]) then HAlign := taRightJustify;
end;

procedure TBM853.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM853.rbKind1Click(Sender: TObject);
begin
  with grdMain do begin
    Cells[1, 0] := '입고일자';
    Cells[4, 0] := '입고수량';
    Cells[5, 0] := '입고금액';
  end;
  with grdExcel do begin
    Cells[1, 0] := '입고일자';
    Cells[4, 0] := '입고수량';
    Cells[5, 0] := '입고금액';
  end;
  lblDirection.Caption := '<-';

  GridClear(grdMain);
  grdMain.RowCount := 3;
  GridClear(grdDetail);
  grdDetail.RowCount := 3;
end;

procedure TBM853.rbKind2Click(Sender: TObject);
begin
  with grdMain do begin
    Cells[1, 0] := '출고일자';
    Cells[4, 0] := '출고수량';
    Cells[5, 0] := '출고금액';
  end;
  with grdExcel do begin
    Cells[1, 0] := '출고일자';
    Cells[4, 0] := '출고수량';
    Cells[5, 0] := '출고금액';
  end;
  lblDirection.Caption := '->';

  GridClear(grdMain);
  grdMain.RowCount := 3;
  GridClear(grdDetail);
  grdDetail.RowCount := 3;
end;

procedure TBM853.DetailDataFetch(iRow: Integer);
var
  i : integer;
  kind : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  kind := grdMain.Cells[9, iRow];

  lblMessage1.Caption := '일자 : ' + grdMain.Cells[1, iRow] + '     '
                       + '전표번호 : ' + grdMain.Cells[2, iRow];

  GridClear(grdDetail);
  if Kind = '1' then begin
    SQLText := 'select id.goods_index, g.name as goodsname, p.name as pubname, b.name as bizname, '
             + '  g.writer, id.buydiv_flag, id.intra_ea, id.buy_money, id.buy_cost, id.buy_rate, id.goods_price '
             + 'from intrade i, intradede id, goods g, pub p, biz b ';
  end else if Kind = '2' then begin
    SQLText := 'select id.goods_index, g.name as goodsname, p.name as pubname, b.name as bizname, '
             + '  g.writer, id.buydiv_flag, id.intra_ea, id.buy_money, id.buy_cost, id.buy_rate, id.goods_price '
             + 'from intrade2 i, intradede2 id, goods g, pub p, biz b ';
  end;
  if (rbKind1.Checked) then begin
    SQLText := SQLText
             + 'where i.f_branchcode = ''' + IntToStr(Integer(cmbbxToBranch.Items.Objects[cmbbxToBranch.ItemIndex])) + ''' '
             + '  and i.t_branchcode = ''' + IntToStr(Integer(cmbbxFromBranch.Items.Objects[cmbbxFromBranch.ItemIndex])) + ''' ';
  end else if (rbKind2.Checked) then begin
    SQLText := SQLText
             + 'where i.f_branchcode = ''' + IntToStr(Integer(cmbbxFromBranch.Items.Objects[cmbbxFromBranch.ItemIndex])) + ''' '
             + '  and i.t_branchcode = ''' + IntToStr(Integer(cmbbxToBranch.Items.Objects[cmbbxToBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
             + '  and i.intra_no = id.intra_no '
             + '  and id.goodscode = g.goodscode '
             + '  and g.pubcode = p.pubcode '
             + '  and id.bizcode = b.bizcode '
             + '  and i.intra_no = ''' + grdMain.Cells[8, iRow] + ''' '
             + 'order by id.goods_index ';
  with dm1.OraQuery5, grdDetail do begin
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
      Cells[3, i] := FieldByName('bizname').AsString;
      case FieldByName('buydiv_flag').Asinteger of
        1 : Cells[4, i] := '위탁';
        2 : Cells[4, i] := '매절';
        3 : Cells[4, i] := '현매';
      end;
      Floats[5, i] := FieldByName('goods_price').AsCurrency;
      Floats[6, i] := FieldByName('buy_rate').AsCurrency;
      Floats[7, i] := FieldByName('buy_cost').AsCurrency;
      Floats[8, i] := FieldByName('intra_ea').AsCurrency;
      Floats[9, i] := FieldByName('buy_money').AsCurrency;
      Next;
    end;
    EndUpdate;
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합     계';
    Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9,RowCount-1] := ColumnSum(9, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 1;
  end;
end;

end.
