unit uBM591;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass, LMDButtonControl, LMDCustomCheckBox, LMDCheckBox;

type
  TBM591 = class(TForm)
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
    Label5: TLabel;
    cmbbxKind1: TComboBox;
    Kind2Panel: TLMDSimplePanel;
    chkbxAllSelect: TLMDCheckBox;
    chkbxPOSSelect: TLMDCheckBox;
    chkbxDv1Select: TLMDCheckBox;
    chkbxDv2Select: TLMDCheckBox;
    chkbxDv3Select: TLMDCheckBox;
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
    procedure chkbxAllSelectChange(Sender: TObject);
    procedure chkbxPOSSelectChange(Sender: TObject);
    procedure chkbxDv1SelectChange(Sender: TObject);
    procedure chkbxDv2SelectChange(Sender: TObject);
    procedure chkbxDv3SelectChange(Sender: TObject);
  private
    { Private declarations }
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
  BM591: TBM591;
  SQLText, SQLText1, SQLText2, SQLText3, SQLText4 : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM591.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [3..9] then Format.Format := '#,##0';
end;

procedure TBM591.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..2] then ExportCellAsString := True;
  if GridCol in [3..9] then ExportCellAsString := False;
end;

procedure TBM591.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM591.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매입처별 매출분석현황(2)');
  grdMain.SetFocus;
end;

procedure TBM591.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
  KindSelect : string;
begin
  if (chkbxPosSelect.Checked = False) and (chkbxDv1Select.Checked = False) and
     (chkbxDv2Select.Checked = False) and (chkbxDv3Select.Checked = False) then begin
    chkbxAllSelect.Checked := True;
  end;
  if (chkbxAllSelect.Checked = True) or ((chkbxPosSelect.Checked = True) and (chkbxDv3Select.Checked = True)) then begin
    KindSelect := 'all';
  end else if (chkbxPosSelect.Checked = True) and (chkbxDv3Select.Checked = False) then begin
    KindSelect := 'pos';
  end else if (chkbxPosSelect.Checked = False) and (chkbxDv3Select.Checked = True) then begin
    KindSelect := 'online';
  end;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  if (chkbxAllSelect.Checked = True) or (chkbxPosSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText1 := 'select sd.bizcode, nvl(b.name,sd.bizcode) as name, '
              + '  nvl(sum(sd.price_money),0) as price_money, '
              + '  nvl(sum(sd.dc_money),0) as discount_money, '
              + '  nvl(sum(sd.sale_money),0) as sale_money, '
              + '  nvl(sum(sd.sale_f_money),0) as sale_f_money, '
              + '  nvl(sum(sd.sale_d_money),0) as sale_d_money, '
              + '  nvl(sum(sd.vat_money),0) as vat_money '
              + 'from biz b, '
              + '  (select sd.branchcode, sd.pos_no, sd.salecode, sd.salede_index, sd.goodscode, sd.price, sd.dc_price, sd.bizcode, sd.buy_rate, sd.vat_flag, '
              + '     (sd.price * sd.ea) as price_money, '
              + '     sd.sale_money, '
              + '     (sd.price * sd.ea) - (sd.dc_price * sd.ea) as dc_money, '
              + '     decode(sd.vat_flag, ''F'', sd.sale_money,0) as sale_f_money, '
              + '     decode(sd.vat_flag, ''D'', sd.sale_money,0) as sale_d_money, '
              + '     decode(sd.vat_flag, ''D'', trunc(sd.sale_money / 1.1),0) as vat_money '
              + '   from (select * from salede union all select * from tsalede) sd, goods g, branch bh '
              + '   where sd.branchcode = bh.branchcode '
              + '     and sd.goodscode = g.goodscode(+) '
              + '     and sd.salediv_flag in (''1'',''2'') '
              + '     and sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' ';
    if KindSelect = 'all' then begin
      SQLText1 := SQLText1
              + '     and bh.biz_kind in (''0'',''1'') ';
    end else if KindSelect = 'pos' then begin
      SQLText1 := SQLText1
              + '     and bh.biz_kind = ''0'' ';
    end else if KindSelect = 'online' then begin
      SQLText1 := SQLText1
              + '     and bh.biz_kind = ''1'' ';
    end;
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText1 := SQLText1
              + '     and sd.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText1 := SQLText1
              + '     and sd.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText1 := SQLText1
              + '     and sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText1 := SQLText1
              + '     and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    SQLText1 := SQLText1
              + '  ) sd '
              + 'where sd.bizcode = b.bizcode(+) ';
    if Length(Trim(edtFindText.Text)) <> 0 then begin
      SQLText1 := SQLText1
              + '  and b.name like ''%' + edtFindText.Text + '%'' ';
    end;
    SQLText1 := SQLText1
              + 'group by sd.bizcode, b.name ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText2 := 'select bizcode, name, '
              + '  sum(price_money) as price_money, sum(discount_money) as discount_money, '
              + '  sum(sale_money) as sale_money, sum(sale_f_money) as sale_f_money, '
              + '  sum(sale_d_money) as sale_d_money, sum(vat_money) as vat_money '
              + 'from '
              + '( '
              + 'select de.bizcode, nvl(b.name,de.bizcode) as name, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.price_money,(-1)*de.price_money)),0) as price_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.dc_money,(-1)*de.dc_money)),0) as discount_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money)),0) as sale_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.sale_f_money,(-1)*de.sale_f_money)),0) as sale_f_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.sale_d_money,(-1)*de.sale_d_money)),0) as sale_d_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.vat_money,(-1)*de.vat_money)),0) as vat_money '
              + 'from biz b, goods g, '
              + '  (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '   from delivery d, biz b '
              + '   where d.bizcode = b.bizcode) d, '
              + '  (select branchcode, deli_no, deli_index, goodscode, price, offercost, deli_ea, bizcode, buyrate, buydiv_flag, vat_flag, '
              + '     (price * deli_ea) as price_money, '
              + '     (price * deli_ea) - (offercost * deli_ea) as dc_money, '
              + '     (offercost * deli_ea) as sale_money, '
              + '     decode(vat_flag, ''F'', (offercost * deli_ea),0)as sale_f_money, '
              + '     decode(vat_flag, ''D'', (offercost * deli_ea),0)as sale_d_money, '
              + '     decode(vat_flag, ''D'', trunc((offercost * deli_ea) / 1.1),0)as vat_money '
              + '   from deliveryde) de '
              + 'where d.branchcode = de.branchcode '
              + '  and d.deli_no = de.deli_no '
              + '  and d.state_flag in (''2'',''4'') '
              + '  and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText2 := SQLText2
              + '     and d.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText2 := SQLText2
              + '     and d.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText2 := SQLText2
              + '     and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    SQLText2 := SQLText2
              + '  and de.bizcode = b.bizcode(+) '
              + '  and de.goodscode = g.goodscode ';
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText2 := SQLText2
              + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    if Length(Trim(edtFindText.Text)) <> 0 then begin
      SQLText2 := SQLText2
              + '  and b.name like ''%' + edtFindText.Text + '%'' ';
    end;
    if (chkbxAllSelect.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''0'',''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''0'',''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''0'',''1'') ';
    end else if (chkbxDv1Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''0'',''2'') ';
    end else if (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind = ''0'' ';
    end else if (chkbxDv2Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind = ''1'' ';
    end else if (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind = ''2'' ';
    end;
    SQLText2 := SQLText2
              + 'group by de.bizcode, b.name '
              + ') '
              + 'group by bizcode, name ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText := 'select bizcode, name, '
             + '  sum(price_money) as price_money, sum(discount_money) as discount_money, sum(sale_money) as sale_money, '
             + '  sum(sale_f_money) as sale_f_money, sum(sale_d_money) as sale_d_money, sum(vat_money) as vat_money '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) '
             + 'group by bizcode, name '
             + 'order by name, bizcode ';
  end else if (chkbxPosSelect.Checked = True) and
     (chkbxDv1Select.Checked = False) and (chkbxDv2Select.Checked = False) then begin
    SQLText := SQLText1 + 'order by name, bizcode ';
  end else if (chkbxPosSelect.Checked = False) and
    ((chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True)) then begin
    SQLText := SQLText2 + 'order by name, bizcode ';
  end else begin
    SQLText := 'select bizcode, name, '
             + '  sum(price_money) as price_money, sum(discount_money) as discount_money, sum(sale_money) as sale_money, '
             + '  sum(sale_f_money) as sale_f_money, sum(sale_d_money) as sale_d_money, sum(vat_money) as vat_money '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) '
             + 'group by bizcode, name '
             + 'order by name, bizcode ';
  end;

  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 2 to RecordCount+1 do begin
        Cells[0, i] := inttostr(i-1);
        Cells[1, i] := FieldByName('name').AsString;
        Cells[2, i] := FieldByName('bizcode').AsString;
        Floats[3,i] := FieldByName('price_money').AsCurrency;
        Floats[4,i] := FieldByName('discount_money').AsCurrency;
        Floats[5,i] := FieldByName('sale_money').AsCurrency;
        Floats[6,i] := FieldByName('sale_f_money').AsCurrency;
        Floats[7,i] := FieldByName('sale_d_money').AsCurrency;
        Floats[8,i] := FieldByName('vat_money').AsCurrency;
        Floats[9,i] := FieldByName('sale_d_money').AsCurrency - FieldByName('vat_money').AsCurrency;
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
      FloatingFooter.Invalidate;
    end else begin
      MessageBox(Handle, '검색된 자료가 없습니다!!', '확인', MB_OK+MB_ICONERROR);
      RowCount := 4;
    end;
  end;
  grdMain.Row := 2;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM591.chkbxAllSelectChange(Sender: TObject);
begin
  if chkbxAllSelect.Checked = True then begin
    chkbxAllSelect.Font.Color := clYellow;
    chkbxPosSelect.Checked := False;
    chkbxDv1Select.Checked := False;
    chkbxDv2Select.Checked := False;
    chkbxDv3Select.Checked := False;
  end else begin
    chkbxAllSelect.Font.Color := clWhite;
    if (chkbxPosSelect.Checked = False) and (chkbxDv1Select.Checked = False) and
       (chkbxDv2Select.Checked = False) and (chkbxDv3Select.Checked = False) then begin
      chkbxAllSelect.Checked := True;
      chkbxAllSelect.Font.Color := clYellow;
    end;
  end;
end;

procedure TBM591.chkbxDv1SelectChange(Sender: TObject);
begin
  if chkbxDv1Select.Checked = True then begin
    chkbxDv1Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv1Select.Font.Color := clWhite;
  end;
end;

procedure TBM591.chkbxDv2SelectChange(Sender: TObject);
begin
  if chkbxDv2Select.Checked = True then begin
    chkbxDv2Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv2Select.Font.Color := clWhite;
  end;
end;

procedure TBM591.chkbxDv3SelectChange(Sender: TObject);
begin
  if chkbxDv3Select.Checked = True then begin
    chkbxDv3Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv3Select.Font.Color := clWhite;
  end;
end;

procedure TBM591.chkbxPOSSelectChange(Sender: TObject);
begin
  if chkbxPosSelect.Checked = True then begin
    chkbxPosSelect.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxPosSelect.Font.Color := clWhite;
  end;
end;

procedure TBM591.cmbbxBranchChange(Sender: TObject);
begin
  case StrToInt(Copy(IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])),1,1)) of
    2 : cmbbxKind3.ItemIndex := 1;
    3 : cmbbxKind3.ItemIndex := 2;
    4 : cmbbxKind3.ItemIndex := 3;
  else
        cmbbxKind3.ItemIndex := 0;
  end;
end;

procedure TBM591.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM591.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM591.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    for i := 0 to 6 do MergeCells(i, 0, 1, 2);
    MergeCells(7, 0, 3, 1);
    Cells[7, 1] := '과세금액';
    Cells[8, 1] := '공급가액';
    Cells[9, 1] := '부가세액';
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
    Label2.Left := Label2.Left - 90;
    Label4.Left := Label4.Left - 90;
    Label52.Left := Label52.Left - 90;
    dtpFromDate.Left := dtpFromDate.Left - 90;
    dtpToDate.Left := dtpToDate.Left - 90;
    edtFindText.Left := edtFindText.Left - 90;
    Kind2Panel.Left := Kind2Panel.Left - 90;
  end else begin
    cmbbxKind3.Visible := True;
    cmbbxKind3.Enabled := True;
  end;

  chkbxAllSelect.Checked := True;
  chkbxPosSelect.Checked := False;
  chkbxDv1Select.Checked := False;
  chkbxDv2Select.Checked := False;
  chkbxDv3Select.Checked := False;
end;

procedure TBM591.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM591.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindText.Clear;
  dtpFromDate.SetFocus;
end;

procedure TBM591.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow in [0, 1] then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..9]) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [0, 2]) then HAlign := taCenter;
  if (ARow > 1) and (ARow = grdMain.RowCount-1) and (ACol in [0..2]) then HAlign := taCenter;
end;

end.
