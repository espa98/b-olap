unit uBM972;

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
  TBM972 = class(TForm)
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
    edtFindBizName: TEdit;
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
    Report972: TfrxReport;
    StringDS972: TfrxUserDataSet;
    cmbbxKind: TComboBox;
    grdSummary: TAdvStringGrid;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure Report972GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
    StringArray : array of array of string;
    SumEa1, SumEa2, SumEa3, SumEa4, SumEa5, SumEa6, SumEa7, SumEa8, SumEa9 : Extended;
    SumMoney1, SumMoney2, SumMoney3, SumMoney4, SumMoney5, SumMoney6, SumMoney7, SumMoney8, SumMoney9 : Extended;
    procedure GridPrint(xKind : integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM972: TBM972;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM161, uBizFind1;

procedure TBM972.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..11] then Format.Format := '#,##0';
end;

procedure TBM972.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..1] then ExportCellAsString := True;
  if GridCol in [2..11] then ExportCellAsString := False;
end;

procedure TBM972.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM972.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport3(grdSummary, grdMain, AdvGridExcelIO1,'');
  grdMain.SetFocus;
end;

procedure TBM972.btnFindClick(Sender: TObject);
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
  {
  if Length(Trim(edtFindBizName.Text)) = 0 then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindBizName.SetFocus();
    Exit;
  end;
  }
  SumEa1 := 0; SumEa2 := 0; SumEa3 := 0; SumEa4 := 0; SumEa5 := 0;
  SumEa6 := 0; SumEa7 := 0; SumEa8 := 0; SumEa9 := 0;
  SumMoney1 := 0; SumMoney2 := 0; SumMoney3 := 0;
  SumMoney4 := 0; SumMoney5 := 0; SumMoney6 := 0;
  SumMoney7 := 0; SumMoney8 := 0; SumMoney9 := 0;

  GridClear(grdMain);
  for k := 0 to 1 do begin
    for i := 3 to 11 do grdSummary.Floats[k, i] := 0;
  end;

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select z.bizcode, z.name as bizname, '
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
             + 'from (select b.bizcode, 11 as kind, bd.buy_ea as stock_ea, bd.buy_money as stock_money '
             + '      from buy b, buyde bd '
             + '      where b.branchcode = bd.branchcode '
             + '        and b.buy_no = bd.buy_no '
             + '        and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and b.reg_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '     union all '
             + '      select r.bizcode, 11 as kind, rd.return_ea * (-1) as stock_ea, rd.return_price * (-1) as stock_money '
             + '      from return r, returnde rd '
             + '      where r.branchcode = rd.branchcode '
             + '        and r.return_no = rd.return_no '
             + '        and r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and r.decision_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '        and r.decision_flag = ''1'' '
             + '     union all '
             + '      select bizcode, 11 as kind, ea * (-1) as stock_ea, trunc(ea*price*buy_rate*0.01) * (-1) as stock_money '
             + '      from (select * from salede union all select * from tsalede) '
             + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and salediv_flag in (''1'',''2'') '
             + '        and sale_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '    union all '
             + '      select dd.bizcode, 11 as kind, dd.deli_ea * (-1) as stock_ea, trunc(dd.deli_ea*dd.price*dd.buyrate*0.01) * (-1) as stock_money '
             + '      from delivery d, deliveryde dd '
             + '      where d.branchcode = dd.branchcode '
             + '        and d.deli_no = dd.deli_no '
             + '        and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and d.complete_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '        and d.state_flag = ''2'' '
             + '     union all '
             + '      select dd.bizcode, 11 as kind, dd.deli_ea as stock_ea, trunc(dd.deli_ea*dd.price*dd.buyrate*0.01) as stock_money '
             + '      from delivery d, deliveryde dd '
             + '      where d.branchcode = dd.branchcode '
             + '        and d.deli_no = dd.deli_no '
             + '        and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and d.complete_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '        and d.state_flag = ''4'' '
             + '     union all '
             + '      select id.bizcode, 11 as kind, id.intra_ea * (-1) as stock_ea, id.buy_money * (-1) as stock_money '
             + '      from intrade i, intradede id '
             + '      where i.intra_no = id.intra_no '
             + '        and i.t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and i.putin_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '        and i.flow_flag = ''4'' '
             + '     union all '
             + '      select id.bizcode, 11 as kind, id.intra_ea as stock_ea, id.buy_money as stock_money '
             + '      from intrade i, intradede id '
             + '      where i.intra_no = id.intra_no '
             + '        and i.f_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and i.putout_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '        and i.flow_flag = ''4'' '
             + '     union all '
             + '      select bizcode, 11 as kind, ea * (-1) as stock_ea, gift_money * (-1) as stock_money '
             + '      from gift '
             + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and substr(gift_no, 1, 8) between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '     union all '
             + '      select bizcode, 11 as kind, differ_ea as stock_ea, (differ_ea*price*buy_rate*0.01) as stock_money '
             + '      from stock_decision '
             + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and deci_date between ''' + xLeftFromDate + ''' and ''' + xLeftToDate + ''' '
             + '     union all '
             + '      select b.bizcode, 21 as kind, bd.buy_ea as stock_ea, bd.buy_money as stock_money '
             + '      from buy b, buyde bd '
             + '      where b.branchcode = bd.branchcode '
             + '        and b.buy_no = bd.buy_no '
             + '        and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select r.bizcode, 22 as kind, rd.return_ea as stock_ea, rd.return_price as stock_money '
             + '      from return r, returnde rd '
             + '      where r.branchcode = rd.branchcode '
             + '        and r.return_no = rd.return_no '
             + '        and r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '        and r.decision_flag = ''1'' '
             + '     union all '
             + '      select bizcode, 23 as kind, ea as stock_ea, trunc(ea*price*buy_rate*0.01) as stock_money '
             + '      from (select * from salede union all select * from tsalede) '
             + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and salediv_flag in (''1'',''2'') '
             + '        and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select dd.bizcode, 24 as kind, dd.deli_ea as stock_ea, trunc(dd.deli_ea*dd.price*dd.buyrate*0.01) as stock_money '
             + '      from delivery d, deliveryde dd '
             + '      where d.branchcode = dd.branchcode '
             + '        and d.deli_no = dd.deli_no '
             + '        and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '        and d.state_flag = ''2'' '
             + '     union all '
             + '      select dd.bizcode, 25 as kind, dd.deli_ea as stock_ea, trunc(dd.deli_ea*dd.price*dd.buyrate*0.01) as stock_money '
             + '      from delivery d, deliveryde dd '
             + '      where d.branchcode = dd.branchcode '
             + '        and d.deli_no = dd.deli_no '
             + '        and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '        and d.state_flag = ''4'' '
             + '     union all '
             + '      select id.bizcode, 26 as kind, id.intra_ea as stock_ea, id.buy_money as stock_money '
             + '      from intrade i, intradede id '
             + '      where i.intra_no = id.intra_no '
             + '        and i.t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and i.putin_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '        and i.flow_flag = ''4'' '
             + '     union all '
             + '      select id.bizcode, 27 as kind, id.intra_ea as stock_ea, id.buy_money as stock_money '
             + '      from intrade i, intradede id '
             + '      where i.intra_no = id.intra_no '
             + '        and i.f_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and i.putout_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '        and i.flow_flag = ''4'' '
             + '     union all '
             + '      select bizcode, 28 as kind, ea as stock_ea, gift_money as stock_money '
             + '      from gift '
             + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and substr(gift_no, 1, 8) between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select bizcode, 29 as kind, differ_ea as stock_ea, (differ_ea*price*buy_rate*0.01) as stock_money '
             + '      from stock_decision '
             + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and deci_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     ) s, '
             + '     (select * from biz '
             + '      where bizcode <> ''00000'' ';
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '        and biz_kind = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
      end;
    SQLText := SQLText
             + '     ) z '
             + 'where s.bizcode = z.bizcode '
             + '  and z.name like ''%' + edtFindBizName.Text + '%'' '
             + 'group by z.bizcode, z.name '
             + 'order by bizname, z.bizcode ';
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

          Cells[1, i*2]    := FieldByName('Bizname').AsString;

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

          Cells[20, i*2] := FieldByName('bizcode').AsString;
          Cells[20, i*2+1] := Cells[20, i*2];
          Cells[21, i*2] := FieldByName('bizname').AsString;
          Cells[21, i*2+1] := Cells[21, i*2];

          SumEa1 := SumEa1 + FieldByName('jstock_ea').AsCurrency;
          SumEa2 := SumEa2 + FieldByName('buy_ea').AsCurrency;
          SumEa3 := SumEa3 + FieldByName('return_ea').AsCurrency;
          SumEa4 := SumEa4 + FieldByName('sale_ea').AsCurrency + FieldByName('delivery_ea1').AsCurrency - FieldByName('delivery_ea2').AsCurrency;
          SumEa5 := SumEa5 + FieldByName('intradein_ea').AsCurrency;
          SumEa6 := SumEa6 + FieldByName('intradeout_ea').AsCurrency;
          SumEa7 := SumEa7 + FieldByName('gift_ea').AsCurrency;
          SumEa8 := SumEa8 + FieldByName('differ_ea').AsCurrency;
          SumEa9  := SumEa1 + SumEa2 - SumEa3 - SumEa4 + SumEa5 - SumEa6 - SumEa7 + SumEa8;

          SumMoney1 := SumMoney1 + FieldByName('jstock_money').AsCurrency;
          SumMoney2 := SumMoney2 + FieldByName('buy_money').AsCurrency;
          SumMoney3 := SumMoney3 + FieldByName('return_money').AsCurrency;
          SumMoney4 := SumMoney4 + FieldByName('sale_money').AsCurrency + FieldByName('delivery_money1').AsCurrency - FieldByName('delivery_money2').AsCurrency;
          SumMoney5 := SumMoney5 + FieldByName('intradein_money').AsCurrency;
          SumMoney6 := SumMoney6 + FieldByName('intradeout_money').AsCurrency;
          SumMoney7 := SumMoney7 + FieldByName('gift_money').AsCurrency;
          SumMoney8 := SumMoney8 + FieldByName('differ_money').AsCurrency;
          SumMoney9 := SumMoney1 + SumMoney2 - SumMoney3 - SumMoney4 + SumMoney5 - SumMoney6 - SumMoney7 + SumMoney8;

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

        with grdSummary do begin
          BeginUpdate;
          Floats[3, 0] := SumEa1;
          Floats[4, 0] := SumEa2;
          Floats[5, 0] := SumEa3;
          Floats[6, 0] := SumEa4;
          Floats[7, 0] := SumEa5;
          Floats[8, 0] := SumEa6;
          Floats[9, 0] := SumEa7;
          Floats[10,0] := SumEa8;
          Floats[11,0] := SumEa9;
          Floats[3, 1] := SumMoney1;
          Floats[4, 1] := SumMoney2;
          Floats[5, 1] := SumMoney3;
          Floats[6, 1] := SumMoney4;
          Floats[7, 1] := SumMoney5;
          Floats[8, 1] := SumMoney6;
          Floats[9, 1] := SumMoney7;
          Floats[10,1] := SumMoney8;
          Floats[11,1] := SumMoney9;
          EndUpdate
        end;

        Row := 2;
        SetFocus;
      end else begin
        Rowcount := 3;
        Screen.Cursor := crDefault;
        Application.MessageBox('조회하신 매입처의 자료가 존재하지 않습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM972.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM972.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM972.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM972.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM972.FormCreate(Sender: TObject);
var
  nCnt : Extended;
  i, nIndex, k : integer;
begin
  grdMain.HideColumns(12, 25);
  grdSummary.HideColumns(12, 25);

  with grdMain do begin
    for i := 0 to 1 do MergeCells(i,0,1,2);
    for i := 3 to 11 do MergeCells(i,0,1,2);
    Cells[2, 1] := '금액';
  end;

  for i := 0 to grdSummary.ColCount-1 do grdSummary.ColWidths[i] := grdMain.ColWidths[i];

  with grdSummary do begin
    for i := 0 to 1 do MergeCells(i,0,1,2);
    Cells[1, 0] := '합     계';
    Cells[2, 0] := '수량';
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

procedure TBM972.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM972.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindBizName.Clear;

  edtFindBizName.SetFocus;
end;

procedure TBM972.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 2]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..11]) then HAlign := taRightJustify;
end;

procedure TBM972.grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol in [0..2]) then HAlign := taCenter;
  if (ACol in [3..11]) then HAlign := taRightJustify;
end;

procedure TBM972.GridPrint(xKind: integer);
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

    StringDS972.RangeEnd := reCount;
    StringDS972.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report972.ShowReport;
    end else if xKind = 2 then begin
      Report972.PrepareReport();
      Report972.Print;
    end;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM972.Report972GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'title1') = 0 then Value := '출판사별 재고추이현황';
  if CompareText(VarName, 'kind1') = 0 then Value := '';
  if CompareText(VarName, 'kind2') = 0 then Value := '조회일자 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branchname') = 0 then Value := cmbbxBranch.Text;
  if CompareText(VarName, 'printdate') = 0 then Value := HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS972.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[1][StringDS972.RecNo];

  if CompareText(VarName, 'stock0') = 0 then Value := StringArray[2][StringDS972.RecNo];
  if CompareText(VarName, 'stock1') = 0 then Value := StringArray[3][StringDS972.RecNo];
  if CompareText(VarName, 'stock2') = 0 then Value := StringArray[4][StringDS972.RecNo];
  if CompareText(VarName, 'stock3') = 0 then Value := StringArray[5][StringDS972.RecNo];
  if CompareText(VarName, 'stock4') = 0 then Value := StringArray[6][StringDS972.RecNo];
  if CompareText(VarName, 'stock5') = 0 then Value := StringArray[7][StringDS972.RecNo];
  if CompareText(VarName, 'stock6') = 0 then Value := StringArray[8][StringDS972.RecNo];
  if CompareText(VarName, 'stock7') = 0 then Value := StringArray[9][StringDS972.RecNo];
  if CompareText(VarName, 'stock8') = 0 then Value := StringArray[10][StringDS972.RecNo];

  if CompareText(VarName, 'money0') = 0 then Value := StringArray[11][StringDS972.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[12][StringDS972.RecNo];
  if CompareText(VarName, 'money2') = 0 then Value := StringArray[13][StringDS972.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[14][StringDS972.RecNo];
  if CompareText(VarName, 'money4') = 0 then Value := StringArray[15][StringDS972.RecNo];
  if CompareText(VarName, 'money5') = 0 then Value := StringArray[16][StringDS972.RecNo];
  if CompareText(VarName, 'money6') = 0 then Value := StringArray[17][StringDS972.RecNo];
  if CompareText(VarName, 'money7') = 0 then Value := StringArray[18][StringDS972.RecNo];
  if CompareText(VarName, 'money8') = 0 then Value := StringArray[19][StringDS972.RecNo];
end;

procedure TBM972.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
