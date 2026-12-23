unit uBM151;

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
  TBM151 = class(TForm)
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
    Label44: TLabel;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label34: TLabel;
    edtFindBizName: TEdit;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    grdDetail2: TAdvStringGrid;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    grdExcel: TAdvStringGrid;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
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
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
    procedure DetailDataFetch(iRow: Integer);
    procedure DetailDataFetch2(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM151: TBM151;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM151.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [2..5] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [2..7] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '2' then begin
    if GridCol in [4..11] then Format.Format := '#,##0';
  end;
end;

procedure TBM151.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [0, 1] then ExportCellAsString := True;
    if GridCol in [2..5] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [0, 1] then ExportCellAsString := True;
    if GridCol in [2..7] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '2' then begin
    if GridCol in [0..3] then ExportCellAsString := True;
    if GridCol in [4..11] then ExportCellAsString := False;
  end;
end;

procedure TBM151.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM151.btnExcelClick(Sender: TObject);
var
  i, n, k : integer;
begin
  GridClear(grdExcel);
  grdExcel.BeginUpdate;
  for i := 2 to grdMain.RowCount-2 do begin
    if i > 2 then grdExcel.AddRow;
    grdMain.Row := i;
    grdExcel.Cells[0, grdExcel.RowCount-1] := grdMain.Cells[0, i];
    grdExcel.Cells[1, grdExcel.RowCount-1] := grdMain.Cells[1, i];
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdMain.Cells[2, i];
    grdExcel.Cells[3, grdExcel.RowCount-1] := grdMain.Cells[3, i];
    grdExcel.Cells[4, grdExcel.RowCount-1] := grdMain.Cells[4, i];
    grdExcel.Cells[5, grdExcel.RowCount-1] := grdMain.Cells[5, i];
    grdExcel.Cells[12,grdExcel.RowCount-1] := '0';

    grdExcel.AddRow;
    grdExcel.Cells[1, grdExcel.RowCount-1] := 'NO';
    grdExcel.Cells[2, grdExcel.RowCount-1] := '출판사명';
    grdExcel.Cells[3, grdExcel.RowCount-1] := '판매수량';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '판매금액';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '할인금액';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '실판매액';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '매입가액';
    for n := 2 to grdDetail.RowCount-2 do begin
      grdExcel.AddRow;
      grdDetail.Row := n;
      grdExcel.Cells[1, grdExcel.RowCount-1] := grdDetail.Cells[0, n];
      grdExcel.Cells[2, grdExcel.RowCount-1] := grdDetail.Cells[1, n];
      grdExcel.Cells[3, grdExcel.RowCount-1] := grdDetail.Cells[2, n];
      grdExcel.Cells[4, grdExcel.RowCount-1] := grdDetail.Cells[3, n];
      grdExcel.Cells[5, grdExcel.RowCount-1] := grdDetail.Cells[4, n];
      grdExcel.Cells[6, grdExcel.RowCount-1] := grdDetail.Cells[5, n];
      grdExcel.Cells[7, grdExcel.RowCount-1] := grdDetail.Cells[6, n];
      grdExcel.Cells[12,grdExcel.RowCount-1] := '1';
      grdExcel.AddRow;
      grdExcel.Cells[2, grdExcel.RowCount-1] := 'NO';
      grdExcel.Cells[3, grdExcel.RowCount-1] := '도서명';
      grdExcel.Cells[4, grdExcel.RowCount-1] := '출판사명';
      grdExcel.Cells[5, grdExcel.RowCount-1] := '저자명';
      grdExcel.Cells[6, grdExcel.RowCount-1] := '정가';
      grdExcel.Cells[7, grdExcel.RowCount-1] := '판매수량';
      grdExcel.Cells[8, grdExcel.RowCount-1] := '판매금액';
      grdExcel.Cells[9, grdExcel.RowCount-1] := '할인금액';
      grdExcel.Cells[10,grdExcel.RowCount-1] := '실판매액';
      grdExcel.Cells[11,grdExcel.RowCount-1] := '매입가액';
      for k := 2 to grdDetail2.RowCount-2 do begin
        grdExcel.AddRow;
        grdDetail2.Row := k;
        grdExcel.Cells[2, grdExcel.RowCount-1] := grdDetail2.Cells[0, k];
        grdExcel.Cells[3, grdExcel.RowCount-1] := grdDetail2.Cells[1, k];
        grdExcel.Cells[4, grdExcel.RowCount-1] := grdDetail2.Cells[2, k];
        grdExcel.Cells[5, grdExcel.RowCount-1] := grdDetail2.Cells[3, k];
        grdExcel.Cells[6, grdExcel.RowCount-1] := grdDetail2.Cells[4, k];
        grdExcel.Cells[7, grdExcel.RowCount-1] := grdDetail2.Cells[5, k];
        grdExcel.Cells[8, grdExcel.RowCount-1] := grdDetail2.Cells[6, k];
        grdExcel.Cells[9, grdExcel.RowCount-1] := grdDetail2.Cells[7, k];
        grdExcel.Cells[10,grdExcel.RowCount-1] := grdDetail2.Cells[8, k];
        grdExcel.Cells[11,grdExcel.RowCount-1] := grdDetail2.Cells[9, k];
        grdExcel.Cells[12,grdExcel.RowCount-1] := '2';
      end;
    end;
  end;
  grdExcel.EndUpdate;

  grdExcel.HideColumn(12);
  ExcelExport1(grdExcel, AdvGridExcelIO1);
  grdExcel.UnHideColumn(12);
  grdMain.Row := 2;
  grdMain.SetFocus;
end;

procedure TBM151.btnFindClick(Sender: TObject);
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
  GridClear(grdDetail);
  GridClear(grdDetail2);
  try
    SQLText := 'select nvl(b.name,s.bizcode) as bizname, s.bizcode, '
             + '  sum(s.sale_ea) as sale_ea, sum(s.sale_price) as sale_price, '
             + '  sum(s.sale_discount) as sale_discount, sum(s.sale_cost) as sale_cost '
             + 'from biz b, '
             + '    (select bizcode, sum(ea) as sale_ea, sum(ea * price) as sale_price, '
             + '       sum((ea * price) - (ea * dc_price)) as sale_discount, '
             + '       sum(ea * dc_price) as sale_cost '
             + '     from (select * from salede union all select * from tsalede) '
             + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '       and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '       and salediv_flag in (''1'', ''2'') '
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
        RowCount := 4;
        Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+3;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := IntToStr(i);
          Cells[1, i+1] := FieldByName('bizname').AsString;
          Floats[2,i+1] := FieldByName('sale_ea').AsCurrency;
          Floats[3,i+1] := FieldByName('sale_price').AsCurrency;
          Floats[4,i+1] := FieldByName('sale_discount').AsCurrency;
          Floats[5,i+1] := FieldByName('sale_cost').AsCurrency;

          Cells[10,i+1] := FieldByName('bizcode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[2,RowCount-1] := ColumnSum(2, 2, RowCount-2);
        Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-2);
        Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
    Application.ProcessMessages;
    Screen.Cursor := crDefault;
    grdMain.Row := 2;
    grdMain.OnRowChanging(Sender, 0, 2, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM151.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM151.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM151.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(6, 10);
  grdDetail.HideColumns(7, 30);

  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0, 1, 4, 5]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(2, 0, 2, 1);
    Cells[2, 1] := '수량';
    Cells[3, 1] := '금액';
  end;
  with grdDetail do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0, 1, 4..6]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(2, 0, 2, 1);
    Cells[2, 1] := '수량';
    Cells[3, 1] := '금액';
  end;
  with grdDetail2 do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0..4, 7..9]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(5, 0, 2, 1);
    Cells[5, 1] := '수량';
    Cells[6, 1] := '금액';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM151.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM151.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindBizName.SetFocus;
end;

procedure TBM151.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..9]) then HAlign := taRightJustify;
end;

procedure TBM151.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..6]) then HAlign := taRightJustify;
end;

procedure TBM151.grdDetailRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdDetail.Cells[1, 2] = '' then Exit;
  DetailDataFetch2(NewRow);
end;

procedure TBM151.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..5]) then HAlign := taRightJustify;
end;

procedure TBM151.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 2] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM151.DetailDataFetch(iRow: Integer);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  lblMessage1.Caption := '매입처명 : ' + grdMain.Cells[1, iRow];

  GridClear(grdDetail);
  SQLText := 'select g.pubcode, p.name as pubname, '
           + '  sum(s.sale_ea) as sale_ea, sum(s.sale_price) as sale_price, '
           + '  sum(s.sale_discount) as sale_discount, sum(s.sale_cost) as sale_cost, '
           + '  sum(s.sale_buy) as sale_buy '
           + 'from goods g, pub p, '
           + '    (select goodscode, sum(ea) as sale_ea, sum(ea * price) as sale_price, '
           + '       sum((ea * price)-(ea * dc_price)) as sale_discount, '
           + '       sum(ea * dc_price) as sale_cost, '
           + '       sum(ea * price * buy_rate * 0.01) as sale_buy '
           + '     from (select * from salede union all select * from tsalede) '
           + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and bizcode = ''' + grdMain.Cells[10, iRow] + ''' '
           + '       and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '       and salediv_flag in (''1'', ''2'') '
           + '     group by goodscode) s '
           + 'where g.pubcode = p.pubcode '
           + '  and s.goodscode = g.goodscode '
           + 'group by p.name, g.pubcode '
           + 'order by pubname ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+3;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i+1] := IntToStr(i);
      Cells[1, i+1] := FieldByName('pubname').AsString;
      Floats[2,i+1] := FieldByName('sale_ea').AsCurrency;
      Floats[3,i+1] := FieldByName('sale_price').AsCurrency;
      Floats[4,i+1] := FieldByName('sale_discount').AsCurrency;
      Floats[5,i+1] := FieldByName('sale_cost').AsCurrency;
      Floats[6,i+1] := FieldByName('sale_buy').AsCurrency;

      Cells[11,i+1] := FieldByName('pubcode').AsString;
      Cells[12,i+1] := grdMain.Cells[10, iRow];
      Next;
    end;
    EndUpdate;
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합  계';
    Floats[2,RowCount-1] := ColumnSum(2, 2, RowCount-2);
    Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-2);
    Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
    FloatingFooter.Invalidate;
    Application.ProcessMessages;
    Row := 2;
    OnRowChanging(grdDetail, 0, 2, Allow);
  end;
end;

procedure TBM151.DetailDataFetch2(iRow: Integer);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  if Length(grdDetail.Cells[1, iRow]) = 0 then Exit;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  lblMessage2.Caption := '출판사명 : ' + grdDetail.Cells[1, iRow];

  GridClear(grdDetail2);
  SQLText := 'select g.name as goodsname, p.name as pubname, g.writer, g.price, '
           + '  sum(s.sale_ea) as sale_ea, sum(s.sale_price) as sale_price, '
           + '  sum(s.sale_discount) as sale_discount, sum(s.sale_cost) as sale_cost, '
           + '  sum(s.sale_buy) as sale_buy '
           + 'from goods g, pub p, '
           + '    (select goodscode, sum(ea) as sale_ea, sum(ea * price) as sale_price, '
           + '       sum((ea * price)-(ea * dc_price)) as sale_discount, '
           + '       sum(ea * dc_price) as sale_cost, '
           + '       sum(ea * price * buy_rate * 0.01) as sale_buy '
           + '     from (select * from salede union all select * from tsalede) '
           + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and bizcode = ''' + grdDetail.Cells[12, iRow] + ''' '
           + '       and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '       and salediv_flag in (''1'', ''2'') '
           + '     group by goodscode) s '
           + 'where g.pubcode = p.pubcode '
           + '  and s.goodscode = g.goodscode '
           + '  and p.pubcode = ''' + grdDetail.Cells[11, iRow] + ''' '
           + 'group by p.name, g.name, g.writer, g.price '
           + 'order by goodsname, pubname, writer ';
  with dm1.OraQuery5, grdDetail2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+3;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i+1] := IntToStr(i);
      Cells[1, i+1] := FieldByName('goodsname').AsString;
      Cells[2, i+1] := FieldByName('pubname').AsString;
      Cells[3, i+1] := FieldByName('writer').AsString;
      Floats[4,i+1] := FieldByName('price').AsCurrency;
      Floats[5,i+1] := FieldByName('sale_ea').AsCurrency;
      Floats[6,i+1] := FieldByName('sale_price').AsCurrency;
      Floats[7,i+1] := FieldByName('sale_discount').AsCurrency;
      Floats[8,i+1] := FieldByName('sale_cost').AsCurrency;
      Floats[9,i+1] := FieldByName('sale_buy').AsCurrency;
      Next;
    end;
    EndUpdate;
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합     계';
    Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
    Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-2);
    FloatingFooter.Invalidate;
    Application.ProcessMessages;
    Row := 2;
  end;
end;

end.
