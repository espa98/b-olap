unit uBM993;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, Vcl.Samples.Spin, CommCtrl,
  tmsAdvGridExcel, LMDButtonControl, LMDCustomCheckBox, LMDCheckBox;

type
  TBM993 = class(TForm)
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
    cmbbxKind: TComboBox;
    Label2: TLabel;
    edtSpinYear1: TSpinEdit;
    Label7: TLabel;
    edtSpinYear2: TSpinEdit;
    Label4: TLabel;
    cmbbxMonth1: TComboBox;
    cmbbxMonth2: TComboBox;
    Label8: TLabel;
    Label9: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    cmbbxKind3: TComboBox;
    LMDSimplePanel1: TLMDSimplePanel;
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
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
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
    xInputKind : string;
    ArrayGoodsCode : array of string;
    ArrayBizCode : array of string;
    iValue6, iValue7, iValue8, iValue9, iValue10 : Currency;
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM993: TBM993;
  SQLText, SQLText1, SQLText2, SQLText3, SQLText4 : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM993.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1, 3, 4, 6, 7, 9, 11, 13, 15] then Format.Format := '#,##0';
  if GridCol in [2, 5, 8, 10, 12, 14, 16] then Format.Format := '#0.00';
end;

procedure TBM993.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..16] then ExportCellAsString := False;
end;

procedure TBM993.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM993.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매출실적 대비 월별현황');
  grdMain.SetFocus;
end;

procedure TBM993.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate1, xToDate1, xFromDate2, xToDate2 : string;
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

  grdMain.Cells[3, 1] := edtSpinYear1.Text + '년';
  grdMain.Cells[4, 1] := edtSpinYear2.Text + '년';
  grdMain.Cells[6, 1] := edtSpinYear1.Text + '년';
  grdMain.Cells[7, 1] := edtSpinYear2.Text + '년';
  grdMain.Cells[9, 1] := edtSpinYear1.Text + '년';
  grdMain.Cells[11,1] := edtSpinYear2.Text + '년';
  grdMain.Cells[13,1] := edtSpinYear1.Text + '년';
  grdMain.Cells[15,1] := edtSpinYear2.Text + '년';

  xFromDate1 := edtSpinYear1.Text + cmbbxMonth1.Text + '01';
  xToDate1 := edtSpinYear1.Text + cmbbxMonth2.Text + '31';
  xFromDate2 := edtSpinYear2.Text + cmbbxMonth1.Text + '01';
  xToDate2 := edtSpinYear2.Text + cmbbxMonth2.Text + '31';

  GridClear(grdMain);
  Screen.Cursor := crSQLWait;

  if (chkbxAllSelect.Checked = True) or (chkbxPosSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText1 := 'select m_date, '
              + '  sum(plan_money) as plan_money, '
              + '  sum(sale_money1) as sale_money1, sum(sale_money2) as sale_money2, '
              + '  sum(sale_money3) as sale_money3, sum(sale_money4) as sale_money4, '
              + '  sum(sale_money5) as sale_money5, sum(sale_money6) as sale_money6, '
              + '  sum(sale_money7) as sale_money7, sum(sale_money8) as sale_money8 '
              + 'from ('
              + ' select month as m_date, plan_money, '
              + '   0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money4, '
              + '   0 as sale_money5, 0 as sale_money6, 0 as sale_money7, 0 as sale_money8 '
              + ' from offer_plan '
              + ' where year||month between ''' + Copy(xFromDate1,1,6) + ''' and ''' + Copy(xToDate1,1,6) + ''' '
              + '   and special_flag = ''1'' ';
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText1 := SQLText1
              + '   and kind_flag = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText1 := SQLText1
              + '   and branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText1 := SQLText1
              + '   and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText1 := SQLText1
              + '   and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    SQLText1 := SQLText1
              + 'union all '
              + ' select substr(sd.sale_date,5,2) as m_date, 0 as plan_money, '
              + '   nvl(sum(sd.sale_money),0) as sale_money1, 0 as sale_money2, '
              + '   nvl(sum(sd.vat_money),0) as sale_money3, 0 as sale_money4, '
              + '   nvl(sum(sd.buy_money),0) as sale_money5, 0 as sale_money6, '
              + '   nvl(sum(sd.buy_vat_money),0) as sale_money7, 0 as sale_money8 '
              + ' from goods g, '
              + ' (select branchcode, sale_date, goodscode, salediv_flag, '
              + '    sale_money, '
              + '    trunc(price * ea * buy_rate * 0.01) as buy_money, '
              + '    decode(vat_flag, ''D'', round(sale_money / 1.1), sale_money) as vat_money, '
              + '    decode(vat_flag, ''D'', round((price * buy_rate * ea * 0.01) / 1.1), (price * buy_rate * ea * 0.01)) as buy_vat_money '
              + '  from (select * from salede union all select * from tsalede) '
              + ' ) sd, branch bh '
              + ' where sd.branchcode = bh.branchcode '
              + '   and sd.goodscode = g.goodscode(+) '
              + '   and sd.salediv_flag in (''1'',''2'') '
              + '   and sd.sale_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' ';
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
              + '   and sd.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText1 := SQLText1
              + '   and sd.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText1 := SQLText1
              + '   and sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText1 := SQLText1
              + '   and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    SQLText1 := SQLText1
              + ' group by substr(sd.sale_date,5,2) '
              + 'union all '
              + ' select substr(sd.sale_date,5,2) as m_date, 0 as plan_money, '
              + '   0 as sale_money1, nvl(sum(sd.sale_money),0) as sale_money2, '
              + '   0 as sale_money3, nvl(sum(sd.vat_money),0) as sale_money4, '
              + '   0 as sale_money5, nvl(sum(sd.buy_money),0) as sale_money6, '
              + '   0 as sale_money7, nvl(sum(sd.buy_vat_money),0) as sale_money8 '
              + ' from goods g, '
              + ' (select branchcode, sale_date, goodscode, salediv_flag, '
              + '    sale_money, '
              + '    trunc(price * ea * buy_rate * 0.01) as buy_money, '
              + '    decode(vat_flag, ''D'', round(sale_money / 1.1), sale_money) as vat_money, '
              + '    decode(vat_flag, ''D'', round((price * buy_rate * ea * 0.01) / 1.1), (price * buy_rate * ea * 0.01)) as buy_vat_money '
              + '  from (select * from salede union all select * from tsalede) '
              + ' ) sd, branch bh '
              + ' where sd.branchcode = bh.branchcode '
              + '   and sd.goodscode = g.goodscode(+) '
              + '   and sd.salediv_flag in (''1'',''2'') '
              + '   and sd.sale_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' ';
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
              + '   and sd.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText1 := SQLText1
              + '   and sd.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText1 := SQLText1
              + '   and sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText1 := SQLText1
              + '   and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    SQLText1 := SQLText1
              + ' group by substr(sd.sale_date,5,2) '
              + ') '
              + 'group by m_date ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText2 := 'select m_date, '
              + '  sum(plan_money) as plan_money, '
              + '  sum(sale_money1) as sale_money1, sum(sale_money2) as sale_money2, '
              + '  sum(sale_money3) as sale_money3, sum(sale_money4) as sale_money4, '
              + '  sum(sale_money5) as sale_money5, sum(sale_money6) as sale_money6, '
              + '  sum(sale_money7) as sale_money7, sum(sale_money8) as sale_money8 '
              + 'from ('
              + ' select month as m_date, plan_money, '
              + '   0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money4, '
              + '   0 as sale_money5, 0 as sale_money6, 0 as sale_money7, 0 as sale_money8 '
              + ' from offer_plan '
              + ' where year||month between ''' + Copy(xFromDate1,1,6) + ''' and ''' + copy(xToDate1,1,6) + ''' '
              + '   and special_flag = ''2'' ';
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText2 := SQLText2
              + '   and kind_flag = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText2 := SQLText2
              + '   and branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText2 := SQLText2
              + '   and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText2 := SQLText2
              + '   and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    SQLText2 := SQLText2
              + 'union all '
              + ' select substr(d.complete_date,5,2) as m_date, 0 as plan_money, '
              + '   nvl(sum(decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money)),0) as sale_money1, 0 as sale_money2, '
              + '   nvl(sum(decode(d.state_flag,''2'',de.vat_money,(-1)*de.vat_money)),0) as sale_money3, 0 as sale_money4, '
              + '   nvl(sum(decode(d.state_flag,''2'',de.buy_money,(-1)*de.buy_money)),0) as sale_money5, 0 as sale_money6, '
              + '   nvl(sum(decode(d.state_flag,''2'',de.buy_vat_money,(-1)*de.buy_vat_money)),0) as sale_money7, 0 as sale_money8 '
              + ' from goods g, '
              + '  (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '   from delivery d, biz b '
              + '   where d.bizcode = b.bizcode) d, '
              + '  (select branchcode, deli_no, goodscode, '
              + '     (offercost * deli_ea) as sale_money, '
              + '     trunc(price * deli_ea * buyrate * 0.01) as buy_money, '
              + '     decode(vat_flag, ''D'', round((offercost * deli_ea) / 1.1), (offercost * deli_ea))as vat_money, '
              + '     decode(vat_flag, ''D'', round((price * buyrate * deli_ea * 0.01) / 1.1), (price * buyrate * deli_ea * 0.01)) as buy_vat_money '
              + '   from deliveryde) de '
              + ' where d.branchcode = de.branchcode '
              + '   and d.deli_no = de.deli_no '
              + '   and d.state_flag in (''2'',''4'') '
              + '   and d.complete_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
              + '   and de.goodscode = g.goodscode(+) ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText2 := SQLText2
              + '   and d.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText2 := SQLText2
              + '   and d.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText2 := SQLText2
              + '   and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText2 := SQLText2
              + '   and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;

    if (chkbxAllSelect.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind in (''0'',''1'',''2'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind in (''0'',''1'',''2'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind in (''0'',''1'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind in (''0'',''2'') ';
    end else if
      (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind in (''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind = ''0'' ';
    end else if (chkbxDv2Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind = ''1'' ';
    end else if (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind = ''2'' ';
    end;

    SQLText2 := SQLText2
              + ' group by substr(d.complete_date,5,2) '
              + 'union all '
              + ' select substr(d.complete_date,5,2) as m_date, 0 as plan_money, '
              + '   0 as sale_money1, nvl(sum(decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money)),0) as sale_money2, '
              + '   0 as sale_money3, nvl(sum(decode(d.state_flag,''2'',de.vat_money,(-1)*de.vat_money)),0) as sale_money4, '
              + '   0 as sale_money5, nvl(sum(decode(d.state_flag,''2'',de.buy_money,(-1)*de.buy_money)),0) as sale_money6, '
              + '   0 as sale_money7, nvl(sum(decode(d.state_flag,''2'',de.buy_vat_money,(-1)*de.buy_vat_money)),0) as sale_money8 '
              + ' from goods g, '
              + '  (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '   from delivery d, biz b '
              + '   where d.bizcode = b.bizcode) d, '
              + '  (select branchcode, deli_no, goodscode, '
              + '     (offercost * deli_ea) as sale_money, '
              + '     trunc(price * deli_ea * buyrate * 0.01) as buy_money, '
              + '     decode(vat_flag, ''D'', round((offercost * deli_ea) / 1.1), (offercost * deli_ea))as vat_money, '
              + '     decode(vat_flag, ''D'', round((price * buyrate * deli_ea * 0.01) / 1.1), (price * buyrate * deli_ea * 0.01)) as buy_vat_money '
              + '   from deliveryde) de '
              + ' where d.branchcode = de.branchcode '
              + '   and d.deli_no = de.deli_no '
              + '   and d.state_flag in (''2'',''4'') '
              + '   and d.complete_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
              + '   and de.goodscode = g.goodscode(+) ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText2 := SQLText2
              + '   and d.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText2 := SQLText2
              + '   and d.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText2 := SQLText2
              + '   and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText2 := SQLText2
              + '   and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    if (chkbxAllSelect.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind in (''0'',''1'',''2'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind in (''0'',''1'',''2'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind in (''0'',''1'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind in (''0'',''2'') ';
    end else if
      (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind in (''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind = ''0'' ';
    end else if (chkbxDv2Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind = ''1'' ';
    end else if (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '   and d.style_kind = ''2'' ';
    end;
    SQLText2 := SQLText2
              + ' group by substr(d.complete_date,5,2) '
              + ') '
              + 'group by m_date ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText := 'select m_date, '
             + '  sum(plan_money) as plan_money, '
             + '  sum(sale_money1) as sale_money1, sum(sale_money2) as sale_money2, '
             + '  sum(sale_money3) as sale_money3, sum(sale_money4) as sale_money4, '
             + '  sum(sale_money5) as sale_money5, sum(sale_money6) as sale_money6, '
             + '  sum(sale_money7) as sale_money7, sum(sale_money8) as sale_money8 '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) '
             + 'group by m_date '
             + 'order by m_date ';
  end else if (chkbxPosSelect.Checked = True) and
     (chkbxDv1Select.Checked = False) and (chkbxDv2Select.Checked = False) then begin
    SQLText := SQLText1 + 'order by m_date ';
  end else if (chkbxPosSelect.Checked = False) and
    ((chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True)) then begin
    SQLText := SQLText2 + 'order by m_date ';
  end else begin
    SQLText := 'select m_date, '
             + '  sum(plan_money) as plan_money, '
             + '  sum(sale_money1) as sale_money1, sum(sale_money2) as sale_money2, '
             + '  sum(sale_money3) as sale_money3, sum(sale_money4) as sale_money4, '
             + '  sum(sale_money5) as sale_money5, sum(sale_money6) as sale_money6, '
             + '  sum(sale_money7) as sale_money7, sum(sale_money8) as sale_money8 '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) '
             + 'group by m_date '
             + 'order by m_date ';
  end;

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
        Floats[1,i] := FieldByName('plan_money').AsCurrency;

        Floats[3, i] := FieldByName('sale_money1').AsCurrency;
        Floats[4, i] := FieldByName('sale_money2').AsCurrency;

        if (Floats[1, i] = 0) or (Floats[3, i] = 0) then begin
          Cells[2, i] := '';
        end else begin
          Cells[2, i] := Format('%5.2f',[(Floats[3, i] / Floats[1, i]) * 100]);
        end;

        if (Floats[3, i] = 0) or (Floats[4, i] = 0) then begin
          Cells[5, i] := '';
        end else begin
          Cells[5, i] := Format('%5.2f',[((Floats[3, i] / Floats[4, i]) * 100) - 100]);
        end;

        Floats[6, i] := FieldByName('sale_money3').AsCurrency;
        Floats[7, i] := FieldByName('sale_money4').AsCurrency;
        if (Floats[6, i] = 0) or (Floats[7, i] = 0) then begin
          Cells[8, i] := '';
        end else begin
          Cells[8, i] := Format('%5.2f',[((Floats[6, i] / Floats[7, i]) * 100) - 100]);
        end;

        Floats[9,  i] := FieldByName('sale_money1').AsCurrency - FieldByName('sale_money5').AsCurrency;
        if (Floats[3, i] = 0) or (Floats[9, i] = 0) then begin
          Cells[10, i] := '';
        end else begin
          Cells[10, i] := Format('%5.2f',[(Floats[9, i] / Floats[3, i]) * 100]);
        end;
        Floats[11, i] := FieldByName('sale_money2').AsCurrency - FieldByName('sale_money6').AsCurrency;
        if (Floats[4, i] = 0) or (Floats[11, i] = 0) then begin
          Cells[12, i] := '';
        end else begin
          Cells[12, i] := Format('%5.2f',[(Floats[11, i] / Floats[4, i]) * 100]);
        end;

        Floats[13, i] := FieldByName('sale_money3').AsCurrency - FieldByName('sale_money7').AsCurrency;
        if (Floats[6, i] = 0) or (Floats[13, i] = 0) then begin
          Cells[14, i] := '';
        end else begin
          Cells[14, i] := Format('%5.2f',[(Floats[13, i] / Floats[6, i]) * 100]);
        end;
        Floats[15, i] := FieldByName('sale_money4').AsCurrency - FieldByName('sale_money8').AsCurrency;
        if (Floats[7, i] = 0) or (Floats[15, i] = 0) then begin
          Cells[16, i] := '';
        end else begin
          Cells[16, i] := Format('%5.2f',[(Floats[15, i] / Floats[7, i]) * 100]);
        end;
        Next;
      end;
      EndUpdate;
      Cells[0,  RowCount-1] := '';
      Cells[1,  RowCount-1] := '합  계';
      Cells[2,  RowCount-1] := '';
      Floats[1, RowCount-1] := ColumnSum(1, 2, RowCount-2);
      Floats[3, RowCount-1] := ColumnSum(3, 2, RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 2, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 2, RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
      Floats[11,RowCount-1] := ColumnSum(11,2, RowCount-2);
      Floats[13,RowCount-1] := ColumnSum(13,2, RowCount-2);
      Floats[15,RowCount-1] := ColumnSum(15,2, RowCount-2);

      if (Floats[1, RowCount-1] = 0) or (Floats[3, RowCount-1] = 0) then begin
        Cells[2, RowCount-1] := '';
      end else begin
        Cells[2, RowCount-1] := Format('%5.2f',[((Floats[3, RowCount-1] / Floats[1, RowCount-1]) * 100) - 100]);
      end;

      if (Floats[3, RowCount-1] = 0) or (Floats[4, RowCount-1] = 0) then begin
        Cells[5, RowCount-1] := '';
      end else begin
        Cells[5, RowCount-1] := Format('%5.2f',[((Floats[3, RowCount-1] / Floats[4, RowCount-1]) * 100) - 100]);
      end;
      if (Floats[6, RowCount-1] = 0) or (Floats[7, RowCount-1] = 0) then begin
        Cells[8, RowCount-1] := '';
      end else begin
        Cells[8, RowCount-1] := Format('%5.2f',[((Floats[6, RowCount-1] / Floats[7, RowCount-1]) * 100) - 100]);
      end;

      if (Floats[3, RowCount-1] = 0) or (Floats[9, RowCount-1] = 0) then begin
        Cells[10, RowCount-1] := '';
      end else begin
        Cells[10, RowCount-1] := Format('%5.2f',[(Floats[9, RowCount-1] / Floats[3, RowCount-1]) * 100]);
      end;
      if (Floats[4, RowCount-1] = 0) or (Floats[11, RowCount-1] = 0) then begin
        Cells[12, RowCount-1] := '';
      end else begin
        Cells[12, RowCount-1] := Format('%5.2f',[(Floats[11, RowCount-1] / Floats[4, RowCount-1]) * 100]);
      end;

      if (Floats[6, RowCount-1] = 0) or (Floats[13, RowCount-1] = 0) then begin
        Cells[14, RowCount-1] := '';
      end else begin
        Cells[14, RowCount-1] := Format('%5.2f',[(Floats[13, RowCount-1] / Floats[6, RowCount-1]) * 100]);
      end;
      if (Floats[7, RowCount-1] = 0) or (Floats[15, RowCount-1] = 0) then begin
        Cells[16, RowCount-1] := '';
      end else begin
        Cells[16, RowCount-1] := Format('%5.2f',[(Floats[15, RowCount-1] / Floats[7, RowCount-1]) * 100]);
      end;

      FloatingFooter.Invalidate;
      Row := 2;
      SetFocus;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM993.chkbxAllSelectChange(Sender: TObject);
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

procedure TBM993.chkbxDv1SelectChange(Sender: TObject);
begin
  if chkbxDv1Select.Checked = True then begin
    chkbxDv1Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv1Select.Font.Color := clWhite;
  end;
end;

procedure TBM993.chkbxDv2SelectChange(Sender: TObject);
begin
  if chkbxDv2Select.Checked = True then begin
    chkbxDv2Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv2Select.Font.Color := clWhite;
  end;
end;

procedure TBM993.chkbxDv3SelectChange(Sender: TObject);
begin
  if chkbxDv3Select.Checked = True then begin
    chkbxDv3Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv3Select.Font.Color := clWhite;
  end;
end;

procedure TBM993.chkbxPOSSelectChange(Sender: TObject);
begin
  if chkbxPosSelect.Checked = True then begin
    chkbxPosSelect.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxPosSelect.Font.Color := clWhite;
  end;
end;

procedure TBM993.cmbbxBranchChange(Sender: TObject);
begin
  case StrToInt(Copy(IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])),1,1)) of
    2 : cmbbxKind3.ItemIndex := 1;
    3 : cmbbxKind3.ItemIndex := 2;
    4 : cmbbxKind3.ItemIndex := 3;
  else
        cmbbxKind3.ItemIndex := 0;
  end;
end;

procedure TBM993.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM993.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM993.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    MergeCells(0,0,1,2);
    MergeCells(1,0,1,2);
    MergeCells(2,0,1,2);
    MergeCells(3,0,3,1);
    Cells[3, 1] := '조회년도';
    Cells[4, 1] := '대비년도';
    Cells[5, 1] := '(%)';
    MergeCells(6,0,3,1);
    Cells[6, 1] := '조회년도';
    Cells[7, 1] := '대비년도';
    Cells[8, 1] := '(%)';
    MergeCells(9,0,4,1);
    Cells[9, 1] := '조회년도';
    Cells[10,1] := '(%)';
    Cells[11,1] := '대비년도';
    Cells[12,1] := '(%)';
    MergeCells(13,0,4,1);
    Cells[13,1] := '조회년도';
    Cells[14,1] := '(%)';
    Cells[15,1] := '대비년도';
    Cells[16,1] := '(%)';

    for i := 1 to ColCount-1 do begin
      ColWidths[i] := 105;
      if i in [5, 8, 10, 12, 14, 16] then ColWidths[i] := 55;
    end;
  end;

  chkbxAllSelect.Checked := True;
  chkbxPosSelect.Checked := False;
  chkbxDv1Select.Checked := False;
  chkbxDv2Select.Checked := False;
  chkbxDv3Select.Checked := False;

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
end;

procedure TBM993.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM993.FormShow(Sender: TObject);
var
  d : TDateTime;
  x : string;
begin
  edtSpinYear1.Text := FormatDateTime('yyyy', Now());
  edtSpinYear2.value := edtSpinYear1.Value-1;
  cmbbxMonth1.ItemIndex := 0;
  d := IncMonth(Now(),-1);
  x := Copy(FormatDateTime('yyyymmdd',d),5,2);
  cmbbxMonth2.ItemIndex := StrToInt(x)-1;

  grdMain.Cells[3, 1] := edtSpinYear1.Text + '년';
  grdMain.Cells[4, 1] := edtSpinYear2.Text + '년';
  grdMain.Cells[6, 1] := edtSpinYear1.Text + '년';
  grdMain.Cells[7, 1] := edtSpinYear2.Text + '년';
  grdMain.Cells[9, 1] := edtSpinYear1.Text + '년';
  grdMain.Cells[11,1] := edtSpinYear2.Text + '년';
  grdMain.Cells[13,1] := edtSpinYear1.Text + '년';
  grdMain.Cells[15,1] := edtSpinYear2.Text + '년';

  //SendMessage(DateTimePicker3.Handle, DTM_SETFORMAT, 0, LongInt(Pchar('yyyy-MM')));
  cmbbxBranch.SetFocus;
end;

procedure TBM993.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 2, 5, 8, 10, 12, 14, 16]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1, 3, 4, 6, 7, 9, 11, 13, 15]) then HAlign := taRightJustify;
end;

procedure TBM993.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
