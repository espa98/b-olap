unit uBM992;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, Vcl.Samples.Spin,
  tmsAdvGridExcel;

type
  TBM992 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    cmbbxBranch: TComboBox;
    Label6: TLabel;
    edtSpinYear: TSpinEdit;
    Label7: TLabel;
    cmbbxKind: TComboBox;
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
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    xInputKind : string;
    ArrayGoodsCode : array of string;
    ArrayBizCode : array of string;
    iValue6, iValue7, iValue8, iValue9, iValue10 : Currency;
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM992: TBM992;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM992.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1, 2, 4..6, 8..10, 12..14, 16..18, 20] then Format.Format := '#,##0';
  if GridCol in [3, 7, 11, 15, 19] then Format.Format := '#0.00';
end;

procedure TBM992.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..20] then ExportCellAsString := False;
end;

procedure TBM992.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM992.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매출실적현황');
  grdMain.SetFocus;
end;

procedure TBM992.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  GridClear(grdMain);
  Screen.Cursor := crSQLWait;

  SQLText := 'select m_date, '
           + '  nvl(sum(plan_money1),0) as plan_money1, '
           + '  nvl(sum(plan_money2),0) as plan_money2, '
           + '  nvl(sum(plan_money3),0) as plan_money3, '
           + '  nvl(sum(plan_money4),0) as plan_money4, '
           + '  nvl(sum(sale_money1),0) as sale_money1, '
           + '  nvl(sum(sale_money2),0) as sale_money2, '
           + '  nvl(sum(sale_money3),0) as sale_money3, '
           + '  nvl(sum(sale_money4),0) as sale_money4, '
           + '  nvl(sum(sale_money5),0) as sale_money5, '
           + '  nvl(sum(sale_money6),0) as sale_money6, '
           + '  nvl(sum(sale_money7),0) as sale_money7, '
           + '  nvl(sum(sale_money8),0) as sale_money8 '
           + 'from (select month as m_date, '
           + '        nvl(decode(special_flag,''1'',plan_money),0) as plan_money1, '
           + '        nvl(decode(special_flag,''2'',plan_money),0) as plan_money2, '
           + '        nvl(decode(special_flag,''3'',plan_money),0) as plan_money3, '
           + '        nvl(decode(special_flag,''4'',plan_money),0) as plan_money4, '
           + '        0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money4, '
           + '        0 as sale_money5, 0 as sale_money6, 0 as sale_money7, 0 as sale_money8 '
           + '      from offer_plan '
           + '      where year = ''' + edtSpinYear.Text + ''' ';
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and kind_flag = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  if MainForm.UserLevel3 = 'N' then begin
    if cmbbxBranch.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '        and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end else begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end;
  SQLText := SQLText
           + '     union all '
           + '      select substr(s.sale_date,5,2) as m_date, '
           + '        0 as plan_money1, 0 as plan_money2, 0 as plan_money3, 0 as plan_money4, '
           + '        sum(s.sale_money) as sale_money1, '
           + '        sum(decode(vat_flag, ''D'', round(sale_money / 1.1), sale_money)) as sale_money2, '
           + '        0 as sale_money3, 0 as sale_money4, 0 as sale_money5, 0 as sale_money6, 0 as sale_money7, 0 as sale_money8 '
           + '      from (select * from salede union all select * from tsalede) s, goods g, branch bh '
           + '      where s.branchcode = bh.branchcode '
           + '        and s.goodscode = g.goodscode(+) '
           + '        and s.sale_date like ''' + edtSpinYear.Text  + '%'' '
           + '        and s.salediv_flag in (''1'',''2'') '
           + '        and bh.biz_kind = ''0'' ';
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  if MainForm.UserLevel3 = 'N' then begin
    if cmbbxBranch.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '        and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end else begin
    SQLText := SQLText
           + '        and s.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end;
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '      group by substr(s.sale_date,5,2) '
           + '     union all '
           + '      select substr(s.sale_date,5,2) as m_date, '
           + '        0 as plan_money1, 0 as plan_money2, 0 as plan_money3, 0 as plan_money4, '
           + '         0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money4, 0 as sale_money5, 0 as sale_money6, '
           + '        sum(s.sale_money) as sale_money7, '
           + '        sum(decode(vat_flag, ''D'', round(sale_money / 1.1), sale_money)) as sale_money8 '
           + '      from (select * from salede union all select * from tsalede) s, goods g, branch bh '
           + '      where s.branchcode = bh.branchcode '
           + '        and s.goodscode = g.goodscode(+) '
           + '        and s.sale_date like ''' + edtSpinYear.Text  + '%'' '
           + '        and s.salediv_flag in (''1'',''2'') '
           + '        and bh.biz_kind = ''1'' ';
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  if MainForm.UserLevel3 = 'N' then begin
    if cmbbxBranch.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '        and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end else begin
    SQLText := SQLText
           + '        and s.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end;
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '      group by substr(s.sale_date,5,2) '
           + '     union all '
           + '      select substr(d.complete_date,5,2) as m_date, '
           + '        0 as plan_money1, 0 as plan_money2, 0 as plan_money3, 0 as plan_money4, '
           + '        0 as sale_money1, 0 as sale_money2, '
           + '        nvl(sum(decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money)),0) as sale_money3, '
           + '        nvl(sum(decode(d.state_flag,''2'',de.vat_money,(-1)*de.vat_money)),0) as sale_money4, '
           + '        0 as sale_money5, 0 as sale_money6, 0 as sale_money7, 0 as sale_money8 '
           + '      from goods g, '
           + '        (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
           + '         from delivery d, biz b '
           + '         where d.bizcode = b.bizcode) d, '
           + '       (select branchcode, deli_no, goodscode, (offercost * deli_ea) as sale_money, '
           + '          decode(vat_flag, ''D'', round((offercost * deli_ea) / 1.1), (offercost * deli_ea))as vat_money '
           + '        from deliveryde) de '
           + '      where de.goodscode = g.goodscode(+) '
           + '        and d.branchcode = de.branchcode '
           + '        and d.deli_no = de.deli_no '
           + '        and d.state_flag in (''2'',''4'') '
           + '        and d.style_kind = ''0'' '
           + '        and d.complete_date like ''' + edtSpinYear.Text  + '%'' ';
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  if MainForm.UserLevel3 = 'N' then begin
    if cmbbxBranch.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '        and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end else begin
    SQLText := SQLText
           + '        and d.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end;
  SQLText := SQLText
           + '      group by substr(d.complete_date,5,2) '
           + '     union all '
           + '      select substr(d.complete_date,5,2) as m_date, '
           + '        0 as plan_money1, 0 as plan_money2, 0 as plan_money3, 0 as plan_money4, '
           + '        0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money4, '
           + '        nvl(sum(decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money)),0) as sale_money5, '
           + '        nvl(sum(decode(d.state_flag,''2'',de.vat_money,(-1)*de.vat_money)),0) as sale_money6, '
           + '        0 as sale_money7, 0 as sale_money8 '
           + '      from goods g, '
           + '        (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
           + '         from delivery d, biz b '
           + '         where d.bizcode = b.bizcode) d, '
           + '       (select branchcode, deli_no, goodscode, (offercost * deli_ea) as sale_money, '
           + '          decode(vat_flag, ''D'', round((offercost * deli_ea) / 1.1), (offercost * deli_ea))as vat_money '
           + '        from deliveryde) de '
           + '      where de.goodscode = g.goodscode(+) '
           + '        and d.branchcode = de.branchcode '
           + '        and d.deli_no = de.deli_no '
           + '        and d.state_flag in (''2'',''4'') '
           + '        and d.style_kind = ''1'' '
           + '        and d.complete_date like ''' + edtSpinYear.Text  + '%'' ';
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  if MainForm.UserLevel3 = 'N' then begin
    if cmbbxBranch.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '        and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end else begin
    SQLText := SQLText
           + '        and d.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end;
  SQLText := SQLText
           + '      group by substr(d.complete_date,5,2) '
           + '     union all '
           + '      select substr(d.complete_date,5,2) as m_date, '
           + '        0 as plan_money1, 0 as plan_money2, 0 as plan_money3, 0 as plan_money4, '
           + '        0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money4, 0 as sale_money5, 0 as sale_money6, '
           + '        nvl(sum(decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money)),0) as sale_money7, '
           + '        nvl(sum(decode(d.state_flag,''2'',de.vat_money,(-1)*de.vat_money)),0) as sale_money8 '
           + '      from goods g, '
           + '        (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
           + '         from delivery d, biz b '
           + '         where d.bizcode = b.bizcode) d, '
           + '       (select branchcode, deli_no, goodscode, (offercost * deli_ea) as sale_money, '
           + '          decode(vat_flag, ''D'', round((offercost * deli_ea) / 1.1), (offercost * deli_ea))as vat_money '
           + '        from deliveryde) de '
           + '      where de.goodscode = g.goodscode(+) '
           + '        and d.branchcode = de.branchcode '
           + '        and d.deli_no = de.deli_no '
           + '        and d.state_flag in (''2'',''4'') '
           + '        and d.style_kind = ''2'' '
           + '        and d.complete_date like ''' + edtSpinYear.Text  + '%'' ';
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  if MainForm.UserLevel3 = 'N' then begin
    if cmbbxBranch.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '        and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end else begin
    SQLText := SQLText
           + '        and d.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end;
  SQLText := SQLText
           + '      group by substr(d.complete_date,5,2) '
           + '     ) '
           + 'group by m_date '
           + 'order by m_date ';
  with dm1.OraQuery4, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Application.MessageBox('검색조건에 맞는 자료가 존재하지 않습니다',ddcaution,mb_ok);
      RowCount := 4;
    end else begin
      RowCount := RecordCount + 3;
      BeginUpdate;
      for i := 2 to RecordCount+1 do begin
        Cells[0, i] := FieldByName('m_date').AsString;

        Floats[1, i] := FieldByName('plan_money1').AsCurrency;
        Floats[2, i] := FieldByName('sale_money1').AsCurrency;
        if (Floats[1, i] = 0) or (Floats[2, i] = 0) then begin
          Cells[3, i] := '';
        end else begin
          Cells[3, i] := Format('%5.2f',[(Floats[2, i] / Floats[1, i]) * 100]);
        end;
        Floats[4, i] := FieldByName('sale_money2').AsCurrency;

        Floats[5, i] := FieldByName('plan_money2').AsCurrency;
        Floats[6, i] := FieldByName('sale_money3').AsCurrency;
        if (Floats[5, i] = 0) or (Floats[6, i] = 0) then begin
          Cells[7, i] := '';
        end else begin
          Cells[7, i] := Format('%5.2f',[(Floats[6, i] / Floats[5, i]) * 100]);
        end;
        Floats[8, i] := FieldByName('sale_money4').AsCurrency;

        Floats[9, i] := FieldByName('plan_money3').AsCurrency;
        Floats[10,i] := FieldByName('sale_money5').AsCurrency;
        if (Floats[9, i] = 0) or (Floats[10, i] = 0) then begin
          Cells[11, i] := '';
        end else begin
          Cells[11, i] := Format('%5.2f',[(Floats[10, i] / Floats[9, i]) * 100]);
        end;
        Floats[12, i] := FieldByName('sale_money6').AsCurrency;

        Floats[13, i] := FieldByName('plan_money4').AsCurrency;
        Floats[14, i] := FieldByName('sale_money7').AsCurrency;
        if (Floats[13, i] = 0) or (Floats[14, i] = 0) then begin
          Cells[15, i] := '';
        end else begin
          Cells[15, i] := Format('%5.2f',[(Floats[14, i] / Floats[13, i]) * 100]);
        end;
        Floats[16, i] := FieldByName('sale_money8').AsCurrency;

        Floats[17, i] := Floats[1, i] + Floats[5, i] + Floats[9, i] + Floats[13, i];
        Floats[18, i] := Floats[2, i] + Floats[6, i] + Floats[10, i] + Floats[14, i];
        if (Floats[17, i] = 0) or (Floats[18, i] = 0) then begin
          Cells[19, i] := '';
        end else begin
          Cells[19, i] := Format('%5.2f',[(Floats[18, i] / Floats[17, i]) * 100]);
        end;
        Floats[20, i] := Floats[4, i] + Floats[8, i] + Floats[12, i] + Floats[16, i];

        Next;
      end;
      EndUpdate;
      Cells[0,  RowCount-1] := '합계';
      Floats[1, RowCount-1] := ColumnSum(1, 2, RowCount-2);
      Floats[2, RowCount-1] := ColumnSum(2, 2, RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 2, RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 2, RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 2, RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
      Floats[10,RowCount-1] := ColumnSum(10,2, RowCount-2);
      Floats[12,RowCount-1] := ColumnSum(12,2, RowCount-2);
      Floats[13,RowCount-1] := ColumnSum(13,2, RowCount-2);
      Floats[14,RowCount-1] := ColumnSum(14,2, RowCount-2);
      Floats[16,RowCount-1] := ColumnSum(16,2, RowCount-2);
      Floats[17,RowCount-1] := ColumnSum(17,2, RowCount-2);
      Floats[18,RowCount-1] := ColumnSum(18,2, RowCount-2);
      Floats[20,RowCount-1] := ColumnSum(20,2, RowCount-2);

      if (Floats[1, RowCount-1] = 0) or (Floats[2, RowCount-1] = 0) then begin
        Cells[3, RowCount-1] := '';
      end else begin
        Cells[3, RowCount-1] := Format('%5.2f',[(Floats[2, RowCount-1] / Floats[1, RowCount-1]) * 100]);
      end;
      if (Floats[5, RowCount-1] = 0) or (Floats[6, RowCount-1] = 0) then begin
        Cells[7, RowCount-1] := '';
      end else begin
        Cells[7, RowCount-1] := Format('%5.2f',[(Floats[6, RowCount-1] / Floats[5, RowCount-1]) * 100]);
      end;
      if (Floats[9, RowCount-1] = 0) or (Floats[10, RowCount-1] = 0) then begin
        Cells[11, RowCount-1] := '';
      end else begin
        Cells[11, RowCount-1] := Format('%5.2f',[(Floats[10, RowCount-1] / Floats[9, RowCount-1]) * 100]);
      end;
      if (Floats[13, RowCount-1] = 0) or (Floats[14, RowCount-1] = 0) then begin
        Cells[15, RowCount-1] := '';
      end else begin
        Cells[15, RowCount-1] := Format('%5.2f',[(Floats[14, RowCount-1] / Floats[13, RowCount-1]) * 100]);
      end;
      if (Floats[17, RowCount-1] = 0) or (Floats[18, RowCount-1] = 0) then begin
        Cells[19, RowCount-1] := '';
      end else begin
        Cells[19, RowCount-1] := Format('%5.2f',[(Floats[18, RowCount-1] / Floats[17, RowCount-1]) * 100]);
      end;

      FloatingFooter.Invalidate;
      Row := 2;
      SetFocus;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM992.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM992.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM992.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    MergeCells(0,0,1,2);
    MergeCells(1,0,4,1);
    Cells[1, 1] := '계  획';
    ColWidths[1] := 100;
    Cells[2, 1] := '매출금액';
    Cells[3, 1] := '(%)';
    Cells[4, 1] := '순매출액';
    MergeCells(5,0,4,1);
    Cells[5, 1] := '계  획';
    Cells[6, 1] := '매출금액';
    Cells[7, 1] := '(%)';
    Cells[8, 1] := '순매출액';
    MergeCells(9,0,4,1);
    Cells[9, 1] := '계  획';
    Cells[10,1] := '매출금액';
    Cells[11,1] := '(%)';
    Cells[12,1] := '순매출액';
    MergeCells(13,0,4,1);
    Cells[13,1] := '계  획';
    Cells[14,1] := '매출금액';
    Cells[15,1] := '(%)';
    Cells[16,1] := '순매출액';
    MergeCells(17,0,4,1);
    Cells[17,1] := '계  획';
    Cells[18,1] := '매출금액';
    Cells[19,1] := '(%)';
    Cells[20,1] := '순매출액';

    for i := 1 to ColCount-1 do begin
      ColWidths[i] := 100;
      if i in [3, 7, 11, 15, 19] then ColWidths[i] := 45;
    end;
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
    cmbbxKind.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind.ItemIndex := 1;
  end;
end;

procedure TBM992.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM992.FormShow(Sender: TObject);
begin
  edtSpinYear.Text := FormatDateTime('yyyy', Now());

  cmbbxBranch.SetFocus;
end;

procedure TBM992.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 3, 7, 11, 15, 19]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1, 2, 4, 5, 6, 8, 9, 10, 12, 13, 14, 16, 17, 18, 20]) then HAlign := taRightJustify;
end;

procedure TBM992.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
