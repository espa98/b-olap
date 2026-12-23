unit uBM971;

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
  TBM971 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    grdMain: TAdvStringGrid;
    Label15: TLabel;
    edtFindGoodsName: TEdit;
    btnFind: TLMDButton;
    Label4: TLabel;
    Label6: TLabel;
    cmbbxBranch: TComboBox;
    Label52: TLabel;
    dtpFromDate: TDateTimePicker;
    Label7: TLabel;
    dtpToDate: TDateTimePicker;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report971: TfrxReport;
    StringDS971: TfrxUserDataSet;
    cmbbxKind: TComboBox;
    chkbxNotExists: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure Report971GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
    StringArray : array of array of string;
    procedure GridPrint(xKind : integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM971: TBM971;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM161, uBizFind1;

procedure TBM971.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [3..11] then Format.Format := '#,##0';
end;

procedure TBM971.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..2] then ExportCellAsString := True;
  if GridCol in [3..11] then ExportCellAsString := False;
end;

procedure TBM971.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM971.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM971.btnFindClick(Sender: TObject);
var
  i, k : integer;
  nCnt : Extended;
  Allow : Boolean;
  xLeftFromDate, xLeftToDate, xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  if xFromDate < '20180101' then xFromDate := '20180101';
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  xLeftFromDate := '20180101';
  xLeftToDate := FormatDateTime('yyyymmdd', dtpFromDate.Date-1);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  if Length(Trim(edtFindGoodsName.Text)) = 0 then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindGoodsName.SetFocus();
    Exit;
  end;

  GridClear(grdMain);

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select g.goodscode, g.name as goodsname, p.name as pubname, g.writer, g.price, '
             + '  nvl(sum(decode(s.kind, 11, s.stock_ea)),0) as jstock_ea, '
             + '  nvl(sum(decode(s.kind, 11, s.stock_money)),0) as jstock_money, '
             + '  nvl(sum(decode(s.kind, 21, s.stock_ea)),0) as buy_ea, '
             + '  nvl(sum(decode(s.kind, 21, s.stock_money)),0) as buy_money, '
             + '  nvl(sum(decode(s.kind, 22, s.stock_ea)),0) as return_ea, '
             + '  nvl(sum(decode(s.kind, 22, s.stock_money)),0) as return_money, '
             + '  nvl(sum(decode(s.kind, 23, s.stock_ea)),0) as sale_ea, '
             + '  nvl(sum(decode(s.kind, 23, s.stock_money)),0) as sale_money, '
             + '  nvl(sum(decode(s.kind, 24, s.stock_ea)),0) as delivery_ea1, '
             + '  nvl(sum(decode(s.kind, 24, s.stock_money)),0) as delivery_money1, '
             + '  nvl(sum(decode(s.kind, 25, s.stock_ea)),0) as delivery_ea2, '
             + '  nvl(sum(decode(s.kind, 25, s.stock_money)),0) as delivery_money2, '
             + '  nvl(sum(decode(s.kind, 26, s.stock_ea)),0) as intradein_ea, '
             + '  nvl(sum(decode(s.kind, 26, s.stock_money)),0) as intradein_money, '
             + '  nvl(sum(decode(s.kind, 27, s.stock_ea)),0) as intradeout_ea, '
             + '  nvl(sum(decode(s.kind, 27, s.stock_money)),0) as intradeout_money, '
             + '  nvl(sum(decode(s.kind, 28, s.stock_ea)),0) as gift_ea, '
             + '  nvl(sum(decode(s.kind, 28, s.stock_money)),0) as gift_money, '
             + '  nvl(sum(decode(s.kind, 29, s.stock_ea)),0) as differ_ea, '
             + '  nvl(sum(decode(s.kind, 29, s.stock_money)),0) as differ_money '
             + 'from (select goodscode, 11 as kind, bd.buy_ea as stock_ea, bd.buy_money as stock_money '
             + '      from buy b, buyde bd '
             + '      where b.branchcode = bd.branchcode '
             + '        and b.buy_no = bd.buy_no '
             + '        and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and b.reg_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '     union all '
             + '      select goodscode, 11 as kind, rd.return_ea * (-1) as stock_ea, rd.return_price * (-1) as stock_money '
             + '      from return r, returnde rd '
             + '      where r.branchcode = rd.branchcode '
             + '        and r.return_no = rd.return_no '
             + '        and r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and r.decision_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '        and r.decision_flag = ''1'' '
             + '     union all '
             + '      select goodscode, 11 as kind, ea * (-1) as stock_ea, trunc(ea*price*buy_rate*0.01) * (-1) as stock_money '
             + '      from (select * from salede union all select * from tsalede) '
             + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and salediv_flag in (''1'',''2'') '
             + '        and sale_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '    union all '
             + '      select goodscode, 11 as kind, dd.deli_ea * (-1) as stock_ea, trunc(dd.deli_ea*dd.price*dd.buyrate*0.01) * (-1) as stock_money '
             + '      from delivery d, deliveryde dd '
             + '      where d.branchcode = dd.branchcode '
             + '        and d.deli_no = dd.deli_no '
             + '        and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and d.complete_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '        and d.state_flag = ''2'' '
             + '     union all '
             + '      select goodscode, 11 as kind, dd.deli_ea as stock_ea, trunc(dd.deli_ea*dd.price*dd.buyrate*0.01) as stock_money '
             + '      from delivery d, deliveryde dd '
             + '      where d.branchcode = dd.branchcode '
             + '        and d.deli_no = dd.deli_no '
             + '        and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and d.complete_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '        and d.state_flag = ''4'' '
             + '     union all '
             + '      select goodscode, 11 as kind, id.intra_ea * (-1) as stock_ea, id.buy_money * (-1) as stock_money '
             + '      from intrade i, intradede id '
             + '      where i.intra_no = id.intra_no '
             + '        and i.t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and i.putin_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '        and i.flow_flag = ''4'' '
             + '     union all '
             + '      select goodscode, 11 as kind, id.intra_ea as stock_ea, id.buy_money as stock_money '
             + '      from intrade i, intradede id '
             + '      where i.intra_no = id.intra_no '
             + '        and i.f_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and i.putout_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '        and i.flow_flag = ''4'' '
             + '     union all '
             + '      select goodscode, 11 as kind, ea * (-1) as stock_ea, gift_money * (-1) as stock_money '
             + '      from gift '
             + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and substr(gift_no, 1, 8) between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '     union all '
             + '      select goodscode, 11 as kind, differ_ea as stock_ea, (differ_ea*price*buy_rate*0.01) as stock_money '
             + '      from stock_decision '
             + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and deci_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '     union all '
             + '      select goodscode, 21 as kind, bd.buy_ea as stock_ea, bd.buy_money as stock_money '
             + '      from buy b, buyde bd '
             + '      where b.branchcode = bd.branchcode '
             + '        and b.buy_no = bd.buy_no '
             + '        and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select goodscode, 22 as kind, rd.return_ea as stock_ea, rd.return_price as stock_money '
             + '      from return r, returnde rd '
             + '      where r.branchcode = rd.branchcode '
             + '        and r.return_no = rd.return_no '
             + '        and r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '        and r.decision_flag = ''1'' '
             + '     union all '
             + '      select goodscode, 23 as kind, ea as stock_ea, trunc(ea*price*buy_rate*0.01) as stock_money '
             + '      from (select * from salede union all select * from tsalede) '
             + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and salediv_flag in (''1'',''2'') '
             + '        and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select goodscode, 24 as kind, dd.deli_ea as stock_ea, trunc(dd.deli_ea*dd.price*dd.buyrate*0.01) as stock_money '
             + '      from delivery d, deliveryde dd '
             + '      where d.branchcode = dd.branchcode '
             + '        and d.deli_no = dd.deli_no '
             + '        and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '        and d.state_flag = ''2'' '
             + '     union all '
             + '      select goodscode, 25 as kind, dd.deli_ea as stock_ea, trunc(dd.deli_ea*dd.price*dd.buyrate*0.01) as stock_money '
             + '      from delivery d, deliveryde dd '
             + '      where d.branchcode = dd.branchcode '
             + '        and d.deli_no = dd.deli_no '
             + '        and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '        and d.state_flag = ''4'' '
             + '     union all '
             + '      select goodscode, 26 as kind, id.intra_ea as stock_ea, id.buy_money as stock_money '
             + '      from intrade i, intradede id '
             + '      where i.intra_no = id.intra_no '
             + '        and i.t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and i.putin_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '        and i.flow_flag = ''4'' '
             + '     union all '
             + '      select goodscode, 27 as kind, id.intra_ea as stock_ea, id.buy_money as stock_money '
             + '      from intrade i, intradede id '
             + '      where i.intra_no = id.intra_no '
             + '        and i.f_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and i.putout_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '        and i.flow_flag = ''4'' '
             + '     union all '
             + '      select goodscode, 28 as kind, ea as stock_ea, gift_money as stock_money '
             + '      from gift '
             + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and substr(gift_no, 1, 8) between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select goodscode, 29 as kind, differ_ea as stock_ea, (differ_ea*price*buy_rate*0.01) as stock_money '
             + '      from stock_decision '
             + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and deci_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     ) s, goods g, pub p '
             + 'where g.goodscode = s.goodscode '
             + '  and g.pubcode = p.pubcode '
             + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' '
             + '  and g.name like ''%' + edtFindGoodsName.Text + '%'' '
             {;
    if chkbxNotExists.Checked then begin
      SQLText := SQLText
             + '  and (s.jstock_ea+s.buy_ea+s.return_ea+s.sale_ea+s.delivery_ea1+s.delivery_ea2+s.intradein_ea+s.intradeout_ea+s.gift_ea+s.differ_ea) <> 0 ';
    end;
    SQLText := SQLText
    }
             + 'group by g.goodscode, g.name, p.name, g.writer, g.price '
             + 'order by goodsname, pubname, g.writer, g.price ';
    Screen.Cursor := crSQLWait;
    with dm1.OraQuery1, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        Rowcount := RecordCount*2 + 2;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i*2]    := IntToStr(i);

          Cells[1, i*2]    := FieldByName('goodsname').AsString;

          Floats[3, i*2]   := FieldByName('jstock_ea').AsCurrency;
          Floats[3, i*2+1] := FieldByName('jstock_money').AsCurrency;
          Floats[4, i*2]   := FieldByName('buy_ea').AsCurrency;
          Floats[4, i*2+1] := FieldByName('buy_money').AsCurrency;
          Floats[5, i*2]   := FieldByName('return_ea').AsCurrency;
          Floats[5, i*2+1] := FieldByName('return_money').AsCurrency;
          Floats[6, i*2]   := FieldByName('sale_ea').AsCurrency
                            + FieldByName('delivery_ea1').AsCurrency
                            - FieldByName('delivery_ea2').AsCurrency;
          Floats[6, i*2+1] := FieldByName('sale_money').AsCurrency
                            + FieldByName('delivery_money1').AsCurrency
                            - FieldByName('delivery_money2').AsCurrency;
          Floats[7, i*2]   := FieldByName('intradein_ea').AsCurrency;
          Floats[7, i*2+1] := FieldByName('intradein_money').AsCurrency;
          Floats[8, i*2]   := FieldByName('intradeout_ea').AsCurrency;
          Floats[8, i*2+1] := FieldByName('intradeout_money').AsCurrency;
          Floats[9, i*2]   := FieldByName('gift_ea').AsCurrency;
          Floats[9, i*2+1] := FieldByName('gift_money').AsCurrency;
          Floats[10,i*2]   := FieldByName('differ_ea').AsCurrency;
          Floats[10,i*2+1] := FieldByName('differ_money').AsCurrency;

          Floats[11,i*2]   := Floats[3, i*2] + Floats[4, i*2] - Floats[5, i*2] - Floats[6, i*2]
                            + Floats[7, i*2] - Floats[8, i*2] - Floats[9, i*2] + Floats[10, i*2];
          Floats[11,i*2+1] := Floats[3, i*2+1] + Floats[4, i*2+1] - Floats[5, i*2+1] - Floats[6, i*2+1]
                            + Floats[7, i*2+1] - Floats[8, i*2+1] - Floats[9, i*2+1] + Floats[10, i*2+1];

          Cells[20, i*2] := FieldByName('goodscode').AsString;
          Cells[20, i*2+1] := Cells[20, i*2];
          Cells[21, i*2] := FieldByName('goodsname').AsString;
          Cells[21, i*2+1] := Cells[21, i*2];
          Cells[22, i*2] := FieldByName('pubname').AsString;
          Cells[22, i*2+1] := Cells[22, i*2];
          Cells[23, i*2] := FieldByName('writer').AsString;
          Cells[23, i*2+1] := Cells[23, i*2];
          Cells[24, i*2] := FieldByName('price').AsString;
          Cells[24, i*2+1] := Cells[24, i*2];
          Next;
        end;
        EndUpdate;

        nCnt := (RowCount * 0.5) - 1;
        for i := 1 to Trunc(nCnt) do begin
          Cells[2, i*2] := '수량';
          Cells[2, i*2+1] := '금액';
          MergeCells(0,i*2,1,2);
          MergeCells(1,i*2,1,2);
          for k := 0 to ColCount do Colors[k, i*2+1]:= $00F0EBDF;
        end;

        Row := 2;
        SetFocus;
      end else begin
        Rowcount := 3;
        Screen.Cursor := crDefault;
        Application.MessageBox('조회하신 상품의 자료가 존재하지 않습니다.', '확인', MB_OK);
        edtFindGoodsName.SetFocus;
        Exit;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM971.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM971.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM971.edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM971.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM971.FormCreate(Sender: TObject);
var
  nCnt : Extended;
  i, nIndex, k : integer;
begin
  grdMain.HideColumns(12, 25);
  chkbxNotExists.Checked := True;

  with grdMain do begin
    for i := 0 to 1 do MergeCells(i,0,1,2);
    for i := 3 to 11 do MergeCells(i,0,1,2);
    Cells[2, 1] := '금액';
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

procedure TBM971.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM971.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindGoodsName.Clear;

  edtFindGoodsName.SetFocus;
end;

procedure TBM971.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 2]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..11]) then HAlign := taRightJustify;
end;

procedure TBM971.GridPrint(xKind: integer);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  with grdMain do begin
    iRow := (RowCount-Integer(FloatingFooter.Visible)-FixedRows) div 2 ;
    SetLength(StringArray, 20, iRow);
    aIndex := 0;
    for i := 1 to iRow do begin
      StringArray[0, aIndex] := Cells[0, i*2];
      StringArray[1, aIndex] := Cells[1, i*2];

      StringArray[2, aIndex] := Cells[3, i*2];
      StringArray[3, aIndex] := Cells[4, i*2];
      StringArray[4, aIndex] := Cells[5, i*2];
      StringArray[5, aIndex] := Cells[6, i*2];
      StringArray[6, aIndex] := Cells[7, i*2];
      StringArray[7, aIndex] := Cells[8, i*2];
      StringArray[8, aIndex] := Cells[9, i*2];
      StringArray[9, aIndex] := Cells[10,i*2];
      StringArray[10,aIndex] := Cells[11,i*2];

      StringArray[11,aIndex] := Cells[3, i*2+1];
      StringArray[12,aIndex] := Cells[4, i*2+1];
      StringArray[13,aIndex] := Cells[5, i*2+1];
      StringArray[14,aIndex] := Cells[6, i*2+1];
      StringArray[15,aIndex] := Cells[7, i*2+1];
      StringArray[16,aIndex] := Cells[8, i*2+1];
      StringArray[17,aIndex] := Cells[9, i*2+1];
      StringArray[18,aIndex] := Cells[10,i*2+1];
      StringArray[19,aIndex] := Cells[11,i*2+1];
      Inc(aIndex);
    end;

    StringDS971.RangeEnd := reCount;
    StringDS971.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report971.ShowReport;
    end else if xKind = 2 then begin
      Report971.PrepareReport();
      Report971.Print;
    end;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM971.Report971GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'title1') = 0 then Value := '도서별 재고추이현황';
  if CompareText(VarName, 'kind1') = 0 then Value := '';
  if CompareText(VarName, 'kind2') = 0 then Value := '조회일자 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branchname') = 0 then Value := cmbbxBranch.Text;
  if CompareText(VarName, 'printdate') = 0 then Value := HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS971.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[1][StringDS971.RecNo];

  if CompareText(VarName, 'stock0') = 0 then Value := StringArray[2][StringDS971.RecNo];
  if CompareText(VarName, 'stock1') = 0 then Value := StringArray[3][StringDS971.RecNo];
  if CompareText(VarName, 'stock2') = 0 then Value := StringArray[4][StringDS971.RecNo];
  if CompareText(VarName, 'stock3') = 0 then Value := StringArray[5][StringDS971.RecNo];
  if CompareText(VarName, 'stock4') = 0 then Value := StringArray[6][StringDS971.RecNo];
  if CompareText(VarName, 'stock5') = 0 then Value := StringArray[7][StringDS971.RecNo];
  if CompareText(VarName, 'stock6') = 0 then Value := StringArray[8][StringDS971.RecNo];
  if CompareText(VarName, 'stock7') = 0 then Value := StringArray[9][StringDS971.RecNo];
  if CompareText(VarName, 'stock8') = 0 then Value := StringArray[10][StringDS971.RecNo];

  if CompareText(VarName, 'money0') = 0 then Value := StringArray[11][StringDS971.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[12][StringDS971.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[13][StringDS971.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[14][StringDS971.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[15][StringDS971.RecNo];
  if CompareText(VarName, 'money5') = 0 then Value := StringArray[16][StringDS971.RecNo];
  if CompareText(VarName, 'money6') = 0 then Value := StringArray[17][StringDS971.RecNo];
  if CompareText(VarName, 'money7') = 0 then Value := StringArray[18][StringDS971.RecNo];
  if CompareText(VarName, 'money8') = 0 then Value := StringArray[19][StringDS971.RecNo];
end;

procedure TBM971.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
