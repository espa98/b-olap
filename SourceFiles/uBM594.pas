unit uBM594;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel, frxClass;

type
  TBM594 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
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
    Label2: TLabel;
    cmbbxBranch: TComboBox;
    cmbbxKind3: TComboBox;
    Label4: TLabel;
    edtFindText: TEdit;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report581: TfrxReport;
    StringDS581: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    Label5: TLabel;
    cmbbxKind2: TComboBox;
    cmbbxKind1: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure cmbbxBranchChange(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    FFlag: boolean;
    StringArray : array of array of string;
    sea1, sea3, sea : Currency;
    smoney1, smoney3, smoney : Currency;
    sdiscount, sdcmoney, sbuymoney, srate : Currency;
    SummaryArray : array of array of Currency;
    aPage : integer;
  public
    { Public declarations }
  end;

var
  BM594: TBM594;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM594.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [3..13, 15, 16] then Format.Format := '#,##0';
  if GridCol in [14, 17] then Format.Format := '#0.00';
end;

procedure TBM594.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..2] then ExportCellAsString := True;
  if GridCol in [3..17] then ExportCellAsString := False;
end;

procedure TBM594.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM594.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매출처별 매출분석현황');
  grdMain.SetFocus;
end;

procedure TBM594.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  SQLText := 'select bizcode, name, '
           + '  decode(biz_style,''0'',''특판매출'',''1'',''내부거래'',''2'',''인 터 넷'',''3'',''영 업 외'', ''일반매출'') as biz_stext, '
           + '  sum(commit_ea) as commit_ea, sum(commit_money) as commit_money, '
           + '  sum(sellout_ea) as sellout_ea, sum(sellout_money) as sellout_money, '
           + '  sum(cashbuy_ea) as cashbuy_ea, sum(cashbuy_money) as cashbuy_money, '
           + '  sum(discount_money) as discount_money, sum(sale_money) as sale_money, '
           + '  sum(buy_money) as buy_money, sum(vat_money) as vat_money, sum(vat_vat_money) as vat_vat_money, '
           + '  sum(buy_vat_money) as buy_vat_money '
           + 'from '
           + '( '
           + 'select d.bizcode, b.name, b.biz_style, '
           + '  nvl(sum(decode(d.state_flag,''2'',de.commit_ea,(-1)*de.commit_ea)),0) as commit_ea, '
           + '  nvl(sum(decode(d.state_flag,''2'',de.commit_money,(-1)*de.commit_money)),0) as commit_money, '
           + '  nvl(sum(decode(d.state_flag,''2'',de.sellout_ea,(-1)*de.sellout_ea)),0) as sellout_ea, '
           + '  nvl(sum(decode(d.state_flag,''2'',de.sellout_money,(-1)*de.sellout_money)),0) as sellout_money, '
           + '  nvl(sum(decode(d.state_flag,''2'',de.cashbuy_ea,(-1)*de.cashbuy_ea)),0) as cashbuy_ea, '
           + '  nvl(sum(decode(d.state_flag,''2'',de.cashbuy_money,(-1)*de.cashbuy_money)),0) as cashbuy_money, '
           + '  nvl(sum(decode(d.state_flag,''2'',de.dc_money,(-1)*de.dc_money)),0) as discount_money, '
           + '  nvl(sum(decode(d.state_flag,''2'',de.sale_cost,(-1)*de.sale_cost)),0) as sale_money, '
           + '  nvl(sum(decode(d.state_flag,''2'',de.buy_money,(-1)*de.buy_money)),0) as buy_money, '
           + '  nvl(sum(decode(d.state_flag,''2'',de.vat_money,(-1)*de.vat_money)),0) as vat_money, '
           + '  nvl(sum(decode(d.state_flag,''2'',de.vat_vat_money,(-1)*de.vat_vat_money)),0) as vat_vat_money, '
           + '  nvl(sum(decode(d.state_flag,''2'',de.buy_vat_money,(-1)*de.buy_vat_money)),0) as buy_vat_money '
           + 'from biz b, delivery d, goods g, '
           + '  (select branchcode, deli_no, deli_index, goodscode, price, offercost, deli_ea, bizcode, buyrate, buydiv_flag, vat_flag, '
           + '     (price * deli_ea) as sale_money, '
           + '     (price * deli_ea) - (offercost * deli_ea) as dc_money, '
           + '     (offercost * deli_ea) as sale_cost, '
           + '     trunc(price * deli_ea * buyrate * 0.01) as buy_money, '
           + '     decode(vat_flag, ''D'', trunc((offercost * deli_ea) / 1.1), (offercost * deli_ea))as vat_money, '
           + '     decode(vat_flag, ''D'', (offercost * deli_ea) - trunc((offercost * deli_ea) / 1.1), 0)as vat_vat_money, '
           + '     decode(vat_flag, ''D'', trunc((price * buyrate * deli_ea * 0.01) / 1.1), trunc(price * buyrate * deli_ea * 0.01)) as buy_vat_money, '
           + '     nvl(decode(buydiv_flag, ''1'', deli_ea), 0) as commit_ea, nvl(decode(buydiv_flag, ''1'', deli_ea * price), 0) as commit_money, '
           + '     nvl(decode(buydiv_flag, ''2'', deli_ea), 0) as sellout_ea, nvl(decode(buydiv_flag, ''2'', deli_ea * price), 0) as sellout_money, '
           + '     nvl(decode(buydiv_flag, ''3'', deli_ea), 0) as cashbuy_ea, nvl(decode(buydiv_flag, ''3'', deli_ea * price), 0) as cashbuy_money '
           + '   from deliveryde) de '
           + 'where d.branchcode = de.branchcode '
           + '  and d.deli_no = de.deli_no '
           + '  and d.bizcode = b.bizcode '
           + '  and de.goodscode = g.goodscode '
           + '  and d.state_flag in (''2'',''4'') '
           + '  and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '  and d.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '  and d.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '  and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  if cmbbxKind1.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
  end;
  if Length(Trim(edtFindText.Text)) <> 0 then begin
    SQLText := SQLText
           + '  and b.name like ''%' + edtFindText.Text + '%'' ';
  end;
  SQLText := SQLText
           + 'group by d.bizcode, b.name, b.biz_style '
           + ') '
           + 'group by bizcode, name, biz_style '
           + 'order by name, bizcode, biz_style ';
  //--showmessage(SQLText);
  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 2 to RecordCount+1 do begin
        Cells[0,  i] := inttostr(i-1);
        Cells[1,  i] := FieldByName('name').AsString;
        Cells[2,  i] := FieldByName('biz_stext').AsString;
        Floats[3, i] := FieldByName('commit_ea').AsCurrency;
        Floats[4, i] := FieldByName('commit_money').AsCurrency;
        Floats[5, i] := FieldByName('sellout_ea').AsCurrency + FieldByName('cashbuy_ea').AsCurrency;
        Floats[6, i] := FieldByName('sellout_money').AsCurrency + FieldByName('cashbuy_money').AsCurrency;
        Floats[7, i] := Floats[3, i] + Floats[5, i];
        Floats[8, i] := Floats[4, i] + Floats[6, i];
        Floats[9, i] := FieldByName('discount_money').AsCurrency;
        Floats[10,i] := FieldByName('sale_money').AsCurrency;

        //--Floats[11,i] := FieldByName('sale_money').AsCurrency - FieldByName('vat_money').AsCurrency;
        Floats[11,i] := FieldByName('vat_vat_money').AsCurrency;
        Floats[12,i] := FieldByName('vat_money').AsCurrency;

        Floats[13,i] := FieldByName('buy_money').AsCurrency;
        if (Floats[10, i] = 0) or (Floats[13, i] = 0) then begin
          Cells[14, i] := '0';
        end else begin
          Cells[14, i] := FormatFloat('#,##0.00',((Floats[13, i] / Floats[10, i]) * 100));
        end;

        Floats[15,i] := FieldByName('buy_money').AsCurrency - FieldByName('buy_vat_money').AsCurrency;
        Floats[16,i] := FieldByName('buy_vat_money').AsCurrency;

        if (Floats[12, i] = 0) or (Floats[16, i] = 0) then begin
          Cells[17, i] := '0';
        end else begin
          Cells[17, i] := FormatFloat('#,##0.00',((Floats[16, i] / Floats[12, i]) * 100));
        end;

        Next;
      end;
      EndUpdate;
      Cells[0,  RowCount-1] := '합계';
      Cells[1,  RowCount-1] := '총 ' + CurrToStr(RowCount-3) +' 건';
      Floats[3, RowCount-1] := ColumnSum(3, 2, RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 2, RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 2, RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 2, RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
      Floats[10,RowCount-1] := ColumnSum(10,2, RowCount-2);
      Floats[11,RowCount-1] := ColumnSum(11,2, RowCount-2);
      Floats[12,RowCount-1] := ColumnSum(12,2, RowCount-2);
      Floats[13,RowCount-1] := ColumnSum(13,2, RowCount-2);
      Floats[15,RowCount-1] := ColumnSum(15,2, RowCount-2);
      Floats[16,RowCount-1] := ColumnSum(16,2, RowCount-2);

      if (Floats[10, RowCount-1] = 0) or (Floats[13, RowCount-1] = 0) then begin
        Cells[14, RowCount-1] := '0';
      end else begin
        Cells[14, RowCount-1] := FormatFloat('#,##0.00',((Floats[13, RowCount-1] / Floats[10, RowCount-1]) * 100));
      end;

      if (Floats[12, RowCount-1] = 0) or (Floats[16, RowCount-1] = 0) then begin
        Cells[17, RowCount-1] := '0';
      end else begin
        Cells[17, RowCount-1] := FormatFloat('#,##0.00',((Floats[16, RowCount-1] / Floats[12, RowCount-1]) * 100));
      end;

      FloatingFooter.Invalidate;
    end else begin
      RowCount := 4;
    end;
  end;
  grdMain.Row := 2;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM594.cmbbxBranchChange(Sender: TObject);
begin
  case StrToInt(Copy(IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])),1,1)) of
    2 : cmbbxKind3.ItemIndex := 1;
    3 : cmbbxKind3.ItemIndex := 2;
    4 : cmbbxKind3.ItemIndex := 3;
  else
        cmbbxKind3.ItemIndex := 0;
  end;
end;

procedure TBM594.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM594.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM594.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    for i := 0 to 2 do MergeCells(i, 0, 1, 2);
    MergeCells(3, 0, 2, 1);
    MergeCells(5, 0, 2, 1);
    MergeCells(7, 0, 2, 1);
    for i := 3 to 8 do begin
      if i mod 2 = 1 then Cells[i, 1] := '수량';
      if i mod 2 = 0 then Cells[i, 1] := '금액';
    end;
    for i := 9 to 17 do MergeCells(i, 0, 1, 2);
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind1.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind1.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind1.ItemIndex := 0;
  end;
  {
  SQLText := 'select * from branch_depart order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind2.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind2.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    //--cmbbxKind2.ItemIndex := 0;
  end;
  cmbbxKind2.ItemIndex := 0;
  }

  SQLText := 'select * from branch_branch order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind3.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind3.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind3.ItemIndex := 0;
  end;
  if (MainForm.UserLevel3 <> 'N') then begin
    cmbbxKind3.Visible := False;
    cmbbxKind3.Enabled := False;
  end else begin
    cmbbxKind3.Visible := True;
    cmbbxKind3.Enabled := True;
  end;

  FFlag := False;
end;

procedure TBM594.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM594.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindText.Clear;
  dtpFromDate.SetFocus;
end;

procedure TBM594.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow in [0, 1] then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..13, 15, 16]) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [0, 2, 14, 17]) then HAlign := taCenter;
  if (ARow > 1) and (ARow = grdMain.RowCount-1) and (ACol in [1, 14, 17]) then HAlign := taCenter;
end;

end.
