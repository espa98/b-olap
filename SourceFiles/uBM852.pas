unit uBM852;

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
  TBM852 = class(TForm)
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
    cmbbxFromBranch: TComboBox;
    Label2: TLabel;
    grdDetail2: TAdvStringGrid;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    cmbbxToBranch: TComboBox;
    lblDirection: TLabel;
    GroupBox1: TGroupBox;
    rbKind1: TRadioButton;
    rbKind2: TRadioButton;
    Label10: TLabel;
    Label11: TLabel;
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
    procedure grdDetailRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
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
    procedure DetailDataFetch2(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM852: TBM852;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM852.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [2..3] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [5..10] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '2' then begin
    if GridCol in [6..10] then Format.Format := '#,##0';
  end;
end;

procedure TBM852.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [0, 1] then ExportCellAsString := True;
    if GridCol in [2, 3] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [1..4] then ExportCellAsString := True;
    if GridCol in [5..10] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '2' then begin
    if GridCol in [2..5] then ExportCellAsString := True;
    if GridCol in [6..10] then ExportCellAsString := False;
  end;
end;

procedure TBM852.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM852.btnExcelClick(Sender: TObject);
var
  i, n, k : integer;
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
    if rbKind1.Checked then begin
      grdExcel.Cells[2, grdExcel.RowCount-1] := '입고일자';
    end else begin
      grdExcel.Cells[2, grdExcel.RowCount-1] := '출고일자';
    end;
    grdExcel.Cells[3, grdExcel.RowCount-1] := '전표번호';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '구분';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '위탁수량';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '위탁금액';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '현매수량';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '현매금액';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '합계수량';
    grdExcel.Cells[10,grdExcel.RowCount-1] := '합계금액';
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
      grdExcel.Cells[8, grdExcel.RowCount-1] := grdDetail.Cells[7, n];
      grdExcel.Cells[9, grdExcel.RowCount-1] := grdDetail.Cells[8, n];
      grdExcel.Cells[10,grdExcel.RowCount-1] := grdDetail.Cells[9, n];
      grdExcel.Cells[12,grdExcel.RowCount-1] := '1';
      grdExcel.AddRow;
      grdExcel.Cells[2, grdExcel.RowCount-1] := 'NO';
      grdExcel.Cells[3, grdExcel.RowCount-1] := '도서명';
      grdExcel.Cells[4, grdExcel.RowCount-1] := '출판사명';
      grdExcel.Cells[5, grdExcel.RowCount-1] := '구분';
      grdExcel.Cells[6, grdExcel.RowCount-1] := '정가';
      grdExcel.Cells[7, grdExcel.RowCount-1] := '매입율';
      grdExcel.Cells[8, grdExcel.RowCount-1] := '단가액';
      grdExcel.Cells[9, grdExcel.RowCount-1] := '수량';
      grdExcel.Cells[10,grdExcel.RowCount-1] := '금액';
      for k := 1 to grdDetail2.RowCount-2 do begin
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
        grdExcel.Cells[12,grdExcel.RowCount-1] := '2';
      end;
    end;
  end;
  grdExcel.EndUpdate;
  grdExcel.HideColumn(12);
  ExcelExport1(grdExcel, AdvGridExcelIO1);
  grdExcel.UnHideColumn(12);
  grdMain.Row := 1;
  grdMain.SetFocus;
end;

procedure TBM852.btnFindClick(Sender: TObject);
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
    SQLText := 'select p.name as pubname, p.pubcode, '
             + '  nvl(sum(i.intra_ea), 0) as intra_ea, '
             + '  nvl(sum(i.buy_money), 0) as intra_money '
             + 'from (select i.t_branchcode, i.f_branchcode, i.putin_date, i.putout_date, '
             + '        id.goodscode, id.intra_ea, id.buy_money '
             + '      from intrade i, intradede id '
             + '      where i.intra_no = id.intra_no '
             + '        and i.flow_flag = ''4'' '
             + '        and i.did_print = ''1'' '
             + '     union all '
             + '      select i.t_branchcode, i.f_branchcode, i.putin_date, i.putout_date, '
             + '        id.goodscode, id.intra_ea, id.buy_money '
             + '      from intrade2 i, intradede2 id '
             + '      where i.intra_no = id.intra_no '
             + '        and i.flow_flag = ''4'' '
             + '        and i.did_print = ''1'') i, goods g, pub p '
             + 'where i.goodscode = g.goodscode '
             + '  and g.pubcode = p.pubcode ';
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
             + 'group by p.name, p.pubcode '
             + 'order by pubname, p.pubcode ';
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
          Cells[1, i] := FieldByName('pubname').AsString;
          Floats[2,i] := FieldByName('intra_ea').AsCurrency;
          Floats[3,i] := FieldByName('intra_money').AsCurrency;

          Cells[4, i] := FieldByName('pubcode').AsString;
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

procedure TBM852.cmbbxFromBranchChange(Sender: TObject);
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

procedure TBM852.cmbbxFromBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM852.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM852.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(4, 10);
  grdDetail.HideColumns(10, 31);

  rbKind1.Checked := True;
  rbKind2.Checked := False;

  with grdMain do begin
    Cells[2, 0] := '입고수량';
    Cells[3, 0] := '입고금액';
  end;
  lblDirection.Caption := '<-';

  with grdDetail do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0..3]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(4, 0, 2, 1);
    Cells[4, 1] := '수량';
    Cells[5, 1] := '금액';
    MergeCells(6, 0, 2, 1);
    Cells[6, 1] := '수량';
    Cells[7, 1] := '금액';
    MergeCells(8, 0, 2, 1);
    Cells[8, 1] := '수량';
    Cells[9, 1] := '금액';
  end;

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

procedure TBM852.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM852.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
end;

procedure TBM852.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 3, 5]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..8]) then HAlign := taRightJustify;
end;

procedure TBM852.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0..3]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..9]) then HAlign := taRightJustify;
end;

procedure TBM852.grdDetailRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdDetail.Cells[1, 2] = '' then Exit;
  DetailDataFetch2(NewRow);
end;

procedure TBM852.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[12, ARow] = '0' then begin
    if (ARow > 0) and (ACol in [2, 3]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '1' then begin
    if (ARow > 0) and (ACol in [1..4]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [5..10]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '2' then begin
    if (ARow > 0) and (ACol in [2, 5, 7]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [6, 8..10]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;
end;

procedure TBM852.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3]) then HAlign := taRightJustify;
end;

procedure TBM852.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM852.rbKind1Click(Sender: TObject);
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
  grdDetail.RowCount := 4;
  GridClear(grdDetail2);
  grdDetail2.RowCount := 3;
end;

procedure TBM852.rbKind2Click(Sender: TObject);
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
  grdDetail.RowCount := 4;
  GridClear(grdDetail2);
  grdDetail2.RowCount := 3;
end;

procedure TBM852.DetailDataFetch(iRow: Integer);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  lblMessage1.Caption := '출판사명 : ' + grdMain.Cells[1, iRow];

  GridClear(grdDetail);
  if (rbKind1.Checked) then begin
    SQLText := 'select i.putin_date as put_date, i.intra_no, i.kind, g.pubcode, ';
  end else if (rbKind2.Checked) then begin
    SQLText := 'select i.putout_date as put_date, i.intra_no, i.kind, g.pubcode, ';
  end;
  SQLText := SQLText
           + '  nvl(sum(decode(i.buydiv_flag, ''1'', i.intra_ea, null)), 0) as intra_co_ea, '
           + '  nvl(sum(decode(i.buydiv_flag, ''1'', i.buy_money, null)), 0) as intra_co_money, '
           + '  nvl(sum(decode(i.buydiv_flag, ''2'', i.intra_ea, null)), 0) as intra_se_ea, '
           + '  nvl(sum(decode(i.buydiv_flag, ''2'', i.buy_money, null)), 0) as intra_se_money, '
           + '  nvl(sum(decode(i.buydiv_flag, ''3'', i.intra_ea, null)), 0) as intra_ca_ea, '
           + '  nvl(sum(decode(i.buydiv_flag, ''3'', i.buy_money, null)), 0) as intra_ca_money '
           + 'from (select i.t_branchcode, i.f_branchcode, i.intra_no, i.putin_date, i.putout_date, '
           + '        id.goodscode, id.buydiv_flag, id.intra_ea, id.buy_money, ''1'' as kind '
           + '      from intrade i, intradede id '
           + '      where i.intra_no = id.intra_no '
           + '        and i.flow_flag = ''4'' '
           + '        and i.did_print = ''1'' '
           + '     union all '
           + '      select i.t_branchcode, i.f_branchcode, i.intra_no, i.putin_date, i.putout_date, '
           + '        id.goodscode, id.buydiv_flag, id.intra_ea, id.buy_money, ''2'' as kind '
           + '      from intrade2 i, intradede2 id '
           + '      where i.intra_no = id.intra_no '
           + '        and i.flow_flag = ''4'' '
           + '        and i.did_print = ''1'') i, goods g '
           + 'where i.goodscode = g.goodscode '
           + '  and g.pubcode = ''' + grdMain.Cells[4, iRow] + ''' ';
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
  if (rbKind1.Checked) then begin
    SQLText := SQLText
           + 'group by i.putin_date, i.intra_no, i.buydiv_flag, i.kind, g.pubcode ';
  end else if (rbKind2.Checked) then begin
    SQLText := SQLText
           + 'group by i.putout_date, i.intra_no, i.buydiv_flag, i.kind, g.pubcode ';
  end;
  SQLText := SQLText
           + 'order by put_date ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+3;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i+1] := IntToStr(i);
      Cells[1, i+1] := Copy(FieldByName('put_date').AsString,1,4) + '-'
                     + Copy(FieldByName('put_date').AsString,5,2) + '-'
                     + Copy(FieldByName('put_date').AsString,7,2);
      Cells[2, i+1] := FieldByName('intra_no').AsString;
      if FieldByName('kind').AsString = '1' then begin
        Cells[3, i+1] := '일반';
      end else begin
        Cells[3, i+1] := '물류';
      end;
      Floats[4,i+1] := FieldByName('intra_co_ea').AsCurrency;
      Floats[5,i+1] := FieldByName('intra_co_money').AsCurrency;
      Floats[6,i+1] := FieldByName('intra_ca_ea').AsCurrency;
      Floats[7,i+1] := FieldByName('intra_ca_money').AsCurrency;
      Floats[8,i+1] := Floats[4, i+1] + Floats[6, i+1];
      Floats[9,i+1] := Floats[5, i+1] + Floats[7, i+1];

      Cells[11,i+1] := FieldByName('intra_no').AsString;
      Cells[12,i+1] := FieldByName('kind').AsString;
      Cells[13,i+1] := FieldByName('pubcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1, RowCount-1] := '';
    Cells[1, RowCount-1] := '합  계';
    Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
    Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 2;
    OnRowChanging(grdDetail, 0, 2, Allow);
  end;
end;

procedure TBM852.DetailDataFetch2(iRow: Integer);
var
  i : integer;
  kind : string;
begin
  if Length(grdDetail.Cells[1, iRow]) = 0 then Exit;

  kind := grdDetail.Cells[12, iRow];

  lblMessage2.Caption := '일자 : ' + grdDetail.Cells[1, iRow] + '     '
                       + '전표번호 : ' + grdDetail.Cells[2, iRow];

  GridClear(grdDetail2);
  if Kind = '1' then begin
    SQLText := 'select id.goods_index, g.name as goodsname, p.name as pubname, g.writer, '
             + '  id.buydiv_flag, id.intra_ea, id.buy_money, id.buy_cost, id.buy_rate, id.goods_price '
             + 'from intrade i, intradede id, goods g, pub p ';
  end else if Kind = '2' then begin
    SQLText := 'select id.goods_index, g.name as goodsname, p.name as pubname, g.writer, '
             + '  id.buydiv_flag, id.intra_ea, id.buy_money, id.buy_cost, id.buy_rate, id.goods_price '
             + 'from intrade2 i, intradede2 id, goods g, pub p ';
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
             + '  and g.pubcode = ''' + grdDetail.Cells[13, iRow] + ''' '
             + '  and i.intra_no = ''' + grdDetail.Cells[2, iRow] + ''' '
             + 'order by id.goods_index ';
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
      case FieldByName('buydiv_flag').Asinteger of
        1 : Cells[3, i] := '위탁';
        2 : Cells[3, i] := '매절';
        3 : Cells[3, i] := '현매';
      end;
      Floats[4, i] := FieldByName('goods_price').AsCurrency;
      Floats[5, i] := FieldByName('buy_rate').AsCurrency;
      Floats[6, i] := FieldByName('buy_cost').AsCurrency;
      Floats[7, i] := FieldByName('intra_ea').AsCurrency;
      Floats[8, i] := FieldByName('buy_money').AsCurrency;
      Next;
    end;
    EndUpdate;
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합     계';
    Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 1;
  end;
end;

end.
