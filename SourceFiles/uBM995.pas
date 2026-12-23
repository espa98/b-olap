unit uBM995;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton, System.DateUtils,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, Vcl.Samples.Spin, CommCtrl,
  tmsAdvGridExcel, LMDButtonControl, LMDCustomCheckBox, LMDCheckBox;

type
  TBM995 = class(TForm)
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
    Label6: TLabel;
    dtpToDate1: TDateTimePicker;
    dtpJunDate1: TDateTimePicker;
    grdSummary: TAdvStringGrid;
    dtpToDate2: TDateTimePicker;
    dtpJunDate2: TDateTimePicker;
    Label2: TLabel;
    Label8: TLabel;
    Label4: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    cmbbxKind3: TComboBox;
    LMDSimplePanel1: TLMDSimplePanel;
    chkbxAllSelect: TLMDCheckBox;
    chkbxPOSSelect: TLMDCheckBox;
    chkbxDv1Select: TLMDCheckBox;
    chkbxDv2Select: TLMDCheckBox;
    chkbxDv3Select: TLMDCheckBox;
    cmbbxBranch: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainColumnSize(Sender: TObject; ACol: Integer;
      var Allow: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure chkbxAllSelectChange(Sender: TObject);
    procedure chkbxPOSSelectChange(Sender: TObject);
    procedure chkbxDv1SelectChange(Sender: TObject);
    procedure chkbxDv2SelectChange(Sender: TObject);
    procedure chkbxDv3SelectChange(Sender: TObject);
    procedure cmbbxBranchChange(Sender: TObject);
  private
    { Private declarations }
    SumArray : array of array of Currency;
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM995: TBM995;
  SQLText, SQLText1, SQLText2, SQLText3, SQLText4 : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM995.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2, 3, 5..8, 10, 12, 13] then Format.Format := '#,##0';
  if GridCol in [4, 9, 11, 14] then Format.Format := '#0.00';
end;

procedure TBM995.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1] then ExportCellAsString := True;
  if GridCol in [2..14] then ExportCellAsString := False;
end;

procedure TBM995.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM995.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport3(grdSummary, grdMain, AdvGridExcelIO1, '매출실적 월보');
  grdMain.SetFocus;
end;

procedure TBM995.btnFindClick(Sender: TObject);
var
  xFromDate, xToDate, xJunFromDate, xJunToDate : string;
  tmpBranchcode : string;
  i, j, k, fr, tr : integer;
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

  xFromDate := FormatDateTime('yyyymmdd', dtpToDate1.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate2.Date);
  xJunFromDate := FormatDateTime('yyyymmdd', dtpJunDate1.Date);
  xJunToDate := FormatDateTime('yyyymmdd', dtpJunDate2.Date);

  SetLength(SumArray, 8, 4);
  for i := 0 to 7 do begin
    for j := 0 to 3 do begin
      SumArray[i, j] := 0;
    end;
  end;

  grdMain.Cells[2, 0] := Copy(xFromDate,1,4) + '년 ' + Copy(xFromDate,5,2) + '월 ' + Copy(xFromDate,7,2) + '일 ~ '
                       + Copy(xToDate,1,4) + '년 ' + Copy(xToDate,5,2) + '월 ' + Copy(xToDate,7,2) + '일';
  grdMain.Cells[5, 0] := Copy(xJunFromDate,1,4) + '년 ' + Copy(xJunFromDate,5,2) + '월 ' + Copy(xJunFromDate,7,2) + '일 ~ '
                       + Copy(xJunToDate,1,4) + '년 ' + Copy(xJunToDate,5,2) + '월 ' + Copy(xJunToDate,7,2) + '일';

  grdMain.Cells[12, 1] := Copy(xFromDate,1,4) + '년';
  grdMain.Cells[13, 1] := Copy(xJunFromDate,1,4) + '년';

  GridClear(grdMain);
  for i := 2 to grdSummary.ColCount-1 do begin
    for j := 0 to grdSummary.RowCount-1 do begin
      grdSummary.Cells[i, j] := '';
    end;
  end;
  Screen.Cursor := crSQLWait;

  Application.ProcessMessages;

  if (chkbxAllSelect.Checked = True) or (chkbxPosSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText1 := 'select bh.branchcode, bh.nickname as branchname, bk.kind, bk.kindname, '
              + '  sum(s.sale_money1) as sale_money1, sum(s.sale_money2) as sale_money2, '
              + '  sum(s.sale_money3) as sale_money3, sum(s.sale_money33) as sale_money33,'
              + '  sum(s.sale_money4) as sale_money4, sum(s.sale_money44) as sale_money44, '
              + '  sum(s.sale_money5) as sale_money5, sum(s.sale_money6) as sale_money6, '
              + '  sum(s.sale_money7) as sale_money7 '
              + 'from ( '
              + ' select sd.branchcode, g.book_or_not, 0 as sale_money1, 0 as sale_money2, '
              + '   sd.sale_money as sale_money3, trunc(sd.price * sd.ea * sd.buy_rate * 0.01) as sale_money33, '
              + '   0 as sale_money4, 0 as sale_money44, 0 as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + ' from (select * from salede union all select * from tsalede) sd, goods g '
              + ' where sd.goodscode = g.goodscode '
              + '   and sd.salediv_flag in (''1'',''2'') '
              + '   and sd.sale_date between ''' + xJunFromDate + ''' and ''' + xJunToDate + ''' '
              + 'union all '
              + ' select sd.branchcode, g.book_or_not, 0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money33, '
              + '   sd.sale_money as sale_money4, trunc(sd.price * sd.ea * sd.buy_rate * 0.01) as sale_money44, '
              + '   0 as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + ' from (select * from salede union all select * from tsalede) sd, goods g '
              + ' where sd.goodscode = g.goodscode '
              + '   and sd.salediv_flag in (''1'',''2'') '
              + '   and sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
              + 'union all '
              + ' select branchcode, kind_flag as book_or_not, 0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money33, '
              + '   0 as sale_money4, 0 as sale_money44, plan_money as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + ' from offer_plan '
              + ' where year = ''' + Copy(xToDate,1,4) + ''' '
              + '   and special_flag = ''1'' '
              + 'union all '
              + ' select sd.branchcode, g.book_or_not, 0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money33, '
              + '   0 as sale_money4, 0 as sale_money44, 0 as sale_money5, sd.sale_money as sale_money6, 0 as sale_money7 '
              + ' from (select * from salede union all select * from tsalede) sd, goods g '
              + ' where sd.goodscode = g.goodscode '
              + '   and sd.salediv_flag in (''1'',''2'') '
              + '   and sd.sale_date like ''' + Copy(xJunToDate,1,4) + '%'' '
              + 'union all '
              + ' select sd.branchcode, g.book_or_not, 0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money33, '
              + '   0 as sale_money4, 0 as sale_money44, 0 as sale_money5, 0 as sale_money6, sd.sale_money as sale_money7 '
              + ' from (select * from salede union all select * from tsalede) sd, goods g '
              + ' where sd.goodscode = g.goodscode '
              + '   and sd.salediv_flag in (''1'',''2'') '
              + '  and sd.sale_date like ''' + Copy(xToDate,1,4) + '%'' '
              + ') s, branch bh, (select * from branch_kind where kind in (''1'',''2'',''3'',''4'')) bk '
              + 'where bh.branchcode = s.branchcode(+) '
              + '  and bk.kind = s.book_or_not ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText1 := SQLText1
              + '  and bh.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText1 := SQLText1
              + '  and bh.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText1 := SQLText1
              + '     and bh.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    if KindSelect = 'all' then begin
      SQLText1 := SQLText1
              + '  and bh.biz_kind in (''0'',''1'') ';
    end else if KindSelect = 'pos' then begin
      SQLText1 := SQLText1
              + '  and bh.biz_kind = ''0'' ';
    end else if KindSelect = 'online' then begin
            SQLText1 := SQLText1
              + '  and bh.biz_kind = ''1'' ';
    end;
    SQLText1 := SQLText1
              + 'group by bh.branchcode, bh.nickname, bk.kind, bk.kindname ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText2 := 'select bh.branchcode, bh.nickname as branchname, bk.kind, bk.kindname, '
              + '  sum(s.sale_money1) as sale_money1, sum(s.sale_money2) as sale_money2, '
              + '  sum(s.sale_money3) as sale_money3, sum(s.sale_money33) as sale_money33, '
              + '  sum(s.sale_money4) as sale_money4, sum(s.sale_money44) as sale_money44, '
              + '  sum(s.sale_money5) as sale_money5, sum(s.sale_money6) as sale_money6, '
              + '  sum(s.sale_money7) as sale_money7 '
              + 'from ( '
              + ' select d.branchcode, g.book_or_not, d.style_kind, 0 as sale_money1, 0 as sale_money2, '
              + '   decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money) as sale_money3, '
              + '   decode(d.state_flag,''2'',de.buy_money,(-1)*de.buy_money) as sale_money33, '
              + '   0 as sale_money4, 0 as sale_money44, '
              + '   0 as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + ' from goods g, '
              + '   (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '    from delivery d, biz b '
              + '    where d.bizcode = b.bizcode) d, '
              + '   (select branchcode, deli_no, goodscode, '
              + '     (offercost * deli_ea) as sale_money, trunc(price * deli_ea * buyrate * 0.01) as buy_money '
              + '    from deliveryde) de '
              + ' where d.branchcode = de.branchcode '
              + '   and d.deli_no = de.deli_no '
              + '   and de.goodscode = g.goodscode '
              + '   and d.state_flag in (''2'',''4'') '
              + '   and d.complete_date between ''' + xJunFromDate + ''' and ''' + xJunToDate + ''' '
              + 'union all '
              + ' select d.branchcode, g.book_or_not, d.style_kind, 0 as sale_money1, 0 as sale_money2, 0 as sale_money3, 0 as sale_money33, '
              + '   decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money) as sale_money4, '
              + '   decode(d.state_flag,''2'',de.buy_money,(-1)*de.buy_money) as sale_money44, '
              + '  0 as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + ' from goods g, '
              + '   (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '    from delivery d, biz b '
              + '    where d.bizcode = b.bizcode) d, '
              + '   (select branchcode, deli_no, goodscode, '
              + '     (offercost * deli_ea) as sale_money, trunc(price * deli_ea * buyrate * 0.01) as buy_money '
              + '    from deliveryde) de '
              + ' where d.branchcode = de.branchcode '
              + '   and d.deli_no = de.deli_no '
              + '   and de.goodscode = g.goodscode '
              + '   and d.state_flag in (''2'',''4'') '
              + '   and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
              + 'union all '
              + ' select branchcode, kind_flag as book_or_not, ''0'' as style_kind, 0 as sale_money1, 0 as sale_money2, '
              + '   0 as sale_money3, 0 as sale_money33, 0 as sale_money4, 0 as sale_money44, '
              + '   plan_money as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + ' from offer_plan '
              + ' where year = ''' + Copy(xToDate,1,4) + ''' '
              + '   and special_flag = ''2'' '
              + 'union all '
              + ' select d.branchcode, g.book_or_not, d.style_kind, 0 as sale_money1, 0 as sale_money2, '
              + '   0 as sale_money3, 0 as sale_money33, 0 as sale_money4, 0 as sale_money44, '
              + '   0 as sale_money5, decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money) as sale_money6, 0 as sale_money7 '
              + ' from goods g, '
              + '   (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '    from delivery d, biz b '
              + '    where d.bizcode = b.bizcode) d, '
              + '   (select branchcode, deli_no, goodscode, '
              + '     (offercost * deli_ea) as sale_money, trunc(price * deli_ea * buyrate * 0.01) as buy_money '
              + '    from deliveryde) de '
              + ' where d.branchcode = de.branchcode '
              + '   and d.deli_no = de.deli_no '
              + '   and de.goodscode = g.goodscode '
              + '   and d.state_flag in (''2'',''4'') '
              + '   and d.complete_date like ''' + Copy(xJunToDate,1,4) + '%'' '
              + 'union all '
              + ' select d.branchcode, g.book_or_not, d.style_kind, 0 as sale_money1, 0 as sale_money2, '
              + '   0 as sale_money3, 0 as sale_money33, 0 as sale_money4, 0 as sale_money44, '
              + '   0 as sale_money5, 0 as sale_money6, decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money) as sale_money7 '
              + ' from goods g, '
              + '   (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '    from delivery d, biz b '
              + '    where d.bizcode = b.bizcode) d, '
              + '   (select branchcode, deli_no, goodscode, '
              + '     (offercost * deli_ea) as sale_money, trunc(price * deli_ea * buyrate * 0.01) as buy_money '
              + '    from deliveryde) de '
              + ' where d.branchcode = de.branchcode '
              + '   and d.deli_no = de.deli_no '
              + '   and de.goodscode = g.goodscode '
              + '   and d.state_flag in (''2'',''4'') '
              + '   and d.complete_date like ''' + Copy(xToDate,1,4) + '%'' '
              + ') s, branch bh, (select * from branch_kind where kind in (''1'',''2'',''3'',''4'')) bk '
              + 'where bh.branchcode = s.branchcode(+) '
              + '  and bk.kind = s.book_or_not ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText2 := SQLText2
              + '  and bh.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText2 := SQLText2
              + '  and bh.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText2 := SQLText2
              + '  and bh.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    if (chkbxAllSelect.Checked = True) then begin
        SQLText2 := SQLText2
              + '  and s.style_kind in (''0'',''1'',''2'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '  and s.style_kind in (''0'',''1'',''2'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '  and s.style_kind in (''0'',''1'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '  and s.style_kind in (''0'',''2'') ';
    end else if
      (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '  and s.style_kind in (''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '  and s.style_kind = ''0'' ';
    end else if (chkbxDv2Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '  and s.style_kind = ''1'' ';
    end else if (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '  and s.style_kind = ''2'' ';
    end;
    SQLText2 := SQLText2
              + 'group by bh.branchcode, bh.nickname, bk.kind, bk.kindname ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText := 'select branchcode, branchname, kind, kindname, '
             + '  sum(sale_money1) as sale_money1, sum(sale_money2) as sale_money2, '
             + '  sum(sale_money3) as sale_money3, sum(sale_money33) as sale_money33, '
             + '  sum(sale_money4) as sale_money4, sum(sale_money44) as sale_money44, '
             + '  sum(sale_money5) as sale_money5, sum(sale_money6) as sale_money6, '
             + '  sum(sale_money7) as sale_money7 '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) '
             + 'group by branchcode, branchname, kind, kindname '
             + 'order by branchcode, kind ';
  end else if (chkbxPosSelect.Checked = True) and
     (chkbxDv1Select.Checked = False) and (chkbxDv2Select.Checked = False) then begin
    SQLText := SQLText1 + 'order by bh.branchcode, bk.kind ';
  end else if (chkbxPosSelect.Checked = False) and
    ((chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True)) then begin
    SQLText := SQLText2 + 'order by bh.branchcode, bk.kind ';
  end else begin
    SQLText := 'select branchcode, branchname, kind, kindname, '
             + '  sum(sale_money1) as sale_money1, sum(sale_money2) as sale_money2, '
             + '  sum(sale_money3) as sale_money3, sum(sale_money33) as sale_money33, '
             + '  sum(sale_money4) as sale_money4, sum(sale_money44) as sale_money44, '
             + '  sum(sale_money5) as sale_money5, sum(sale_money6) as sale_money6, '
             + '  sum(sale_money7) as sale_money7 '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) '
             + 'group by branchcode, branchname, kind, kindname '
             + 'order by branchcode, kind ';
  end;
  
  with dm1.OraQuery4, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Application.MessageBox('검색조건에 맞는 자료가 존재하지 않습니다',ddcaution,mb_ok);
      RowCount := 3;
    end else begin
      i := 2;
      fr := 0;
      tr := 0;
      tmpBranchcode := '';
      RowCount := RecordCount + 2;
      BeginUpdate;
      while not Eof do begin
        if tmpBranchcode = '' then begin
          Cells[0, i] := FieldByName('branchname').AsString;
          tmpBranchcode := fieldbyname('branchcode').asstring;
          fr := i;
          tr := 1;
        end;

        if tmpBranchcode <> fieldbyname('branchcode').asstring then begin
          MergeCells(0, fr, 1, (tr-fr)+1);
          RowCount := RowCount+1;
          Cells[1, i] := '소계';
          FontStyles[1, i] := FontStyles[1, i] + [fsBold];
          for k := 2 to 13 do begin
            if k in [4, 7, 9, 11] then Continue;
            Floats[k, i] := ColumnSum(k, fr, tr);
            FontStyles[k, i] := FontStyles[k, i] + [fsBold];
          end;
          if (Floats[2, i] = 0) or (Floats[3, i] = 0) then begin
            Cells[4, i] := '';
          end else begin
            Cells[4, i] := Format('%5.2f',[(Floats[3, i] / Floats[2, i]) * 100]);
          end;
          FontStyles[4, i] := FontStyles[4, i] + [fsBold];
          if (Floats[5, i] = 0) or (Floats[6, i] = 0) then begin
            Cells[7, i] := '';
          end else begin
            Cells[7, i] := Format('%5.2f',[(Floats[6, i] / Floats[5, i]) * 100]);
          end;
          FontStyles[7, i] := FontStyles[7, i] + [fsBold];
          if (Floats[2, i] = 0) or (Floats[5, i] = 0) then begin
            Cells[8, i] := '';
            Cells[9, i] := '';
          end else begin
            Floats[8,i] := Floats[2, i] - Floats[5, i];
            Cells[9, i] := Format('%5.2f',[((Floats[2, i] / Floats[5, i]) * 100) - 100]);
          end;
          FontStyles[8, i] := FontStyles[8, i] + [fsBold];
          FontStyles[9, i] := FontStyles[9, i] + [fsBold];

          if (Floats[10, i] = 0) or (Floats[12, i] = 0) then begin
            Cells[11, i] := '';
          end else begin
            Cells[11, i] := Format('%5.2f',[(Floats[12, i] / Floats[10, i]) * 100]);
          end;
          FontStyles[11, i] := FontStyles[11, i] + [fsBold];
          if (Floats[12, i] = 0) or (Floats[13, i] = 0) then begin
            Cells[14, i] := '';
          end else begin
            Cells[14, i] := Format('%5.2f',[(Floats[12, i] / Floats[13, i]) * 100]);
          end;
          FontStyles[14, i] := FontStyles[14, i] + [fsBold];

          tmpBranchcode := fieldbyname('branchcode').asstring;
          Inc(i);
          Cells[0, i] := fieldbyname('branchname').asstring;
          fr := i;
        end;

        //--Cells[0, i] := FieldByName('branchname').AsString;
        Cells[1,i] := FieldByName('kindname').AsString;

        Floats[2, i] := FieldByName('sale_money4').AsCurrency;
        Floats[3, i] := FieldByName('sale_money44').AsCurrency;
        if (Floats[2, i] = 0) or (Floats[3, i] = 0) then begin
          Cells[4, i] := '';
        end else begin
          Cells[4, i] := Format('%5.2f',[(Floats[3, i] / Floats[2, i]) * 100]);
        end;

        Floats[5, i] := FieldByName('sale_money3').AsCurrency;
        Floats[6, i] := FieldByName('sale_money33').AsCurrency;
        if (Floats[5, i] = 0) or (Floats[6, i] = 0) then begin
          Cells[7, i] := '';
        end else begin
          Cells[7, i] := Format('%5.2f',[(Floats[6, i] / Floats[5, i]) * 100]);
        end;

        if (Floats[2, i] = 0) or (Floats[5, i] = 0) then begin
          Cells[8, i] := '';
          Cells[9, i] := '';
        end else begin
          Floats[8,i] := Floats[2, i] - Floats[5, i];
          Cells[9, i] := Format('%5.2f',[((Floats[2, i] / Floats[5, i]) * 100) - 100]);
        end;

        Floats[10, i] := FieldByName('sale_money5').AsCurrency;
        Floats[12, i] := FieldByName('sale_money7').AsCurrency;
        Floats[13, i] := FieldByName('sale_money6').AsCurrency;
        if (Floats[10, i] = 0) or (Floats[12, i] = 0) then begin
          Cells[11, i] := '';
        end else begin
          Cells[11, i] := Format('%5.2f',[(Floats[12, i] / Floats[10, i]) * 100]);
        end;
        if (Floats[12, i] = 0) or (Floats[13, i] = 0) then begin
          Cells[14, i] := '';
        end else begin
          Cells[14, i] := Format('%5.2f',[(Floats[12, i] / Floats[13, i]) * 100]);
        end;

        Cells[18, i] := FieldByName('branchcode').AsString;
        Cells[19, i] := FieldByName('kind').AsString;

        k := FieldByName('kind').AsInteger - 1;
        SumArray[0, k] := SumArray[0, k] + FieldByName('sale_money4').AsCurrency;
        SumArray[1, k] := SumArray[1, k] + FieldByName('sale_money44').AsCurrency;
        SumArray[2, k] := SumArray[2, k] + FieldByName('sale_money3').AsCurrency;
        SumArray[3, k] := SumArray[3, k] + FieldByName('sale_money33').AsCurrency;
        SumArray[4, k] := SumArray[4, k] + FieldByName('sale_money5').AsCurrency;
        SumArray[5, k] := SumArray[5, k] + FieldByName('sale_money7').AsCurrency;
        SumArray[6, k] := SumArray[6, k] + FieldByName('sale_money6').AsCurrency;

        Inc(i);
        tr := i;
        Next;
      end;
      MergeCells(0, fr, 1, (tr-fr)+1);
      RowCount := RowCount+1;
      Cells[1, i]  := '소계';
      FontStyles[1, i] := FontStyles[1, i] + [fsBold];
      for k := 2 to 13 do begin
        if k in [4, 7, 9, 11] then Continue;
        Floats[k, i] := ColumnSum(k, fr, tr);
        FontStyles[k, i] := FontStyles[k, i] + [fsBold];
      end;
      if (Floats[2, i] = 0) or (Floats[3, i] = 0) then begin
        Cells[4, i] := '';
      end else begin
        Cells[4, i] := Format('%5.2f',[(Floats[3, i] / Floats[2, i]) * 100]);
      end;
      FontStyles[4, i] := FontStyles[4, i] + [fsBold];
      if (Floats[5, i] = 0) or (Floats[6, i] = 0) then begin
        Cells[7, i] := '';
      end else begin
        Cells[7, i] := Format('%5.2f',[(Floats[6, i] / Floats[5, i]) * 100]);
      end;
      FontStyles[7, i] := FontStyles[7, i] + [fsBold];
      if (Floats[2, i] = 0) or (Floats[5, i] = 0) then begin
        Cells[8, i] := '';
        Cells[9, i] := '';
      end else begin
        Floats[8,i] := Floats[2, i] - Floats[5, i];
        Cells[9, i] := Format('%5.2f',[((Floats[2, i] / Floats[5, i]) * 100) - 100]);
      end;
      FontStyles[8, i] := FontStyles[8, i] + [fsBold];
      FontStyles[9, i] := FontStyles[9, i] + [fsBold];

      if (Floats[10, i] = 0) or (Floats[12, i] = 0) then begin
        Cells[11, i] := '';
      end else begin
        Cells[11, i] := Format('%5.2f',[(Floats[12, i] / Floats[10, i]) * 100]);
      end;
      FontStyles[11, i] := FontStyles[11, i] + [fsBold];
      if (Floats[12, i] = 0) or (Floats[13, i] = 0) then begin
        Cells[14, i] := '';
      end else begin
        Cells[14, i] := Format('%5.2f',[(Floats[12, i] / Floats[13, i]) * 100]);
      end;
      FontStyles[14, i] := FontStyles[14, i] + [fsBold];
      EndUpdate;

      Row := 2;
      SetFocus;
    end;
  end;

  //--Summary
  with grdSummary do begin
    BeginUpdate;
    for k := 0 to 3 do begin
      Floats[2, k] := SumArray[0, k];
      Floats[3, k] := SumArray[1, k];
      if (Floats[2, k] = 0) or (Floats[3, k] = 0) then begin
        Cells[4, k] := '';
      end else begin
        Cells[4, k] := Format('%5.2f',[(Floats[3, k] / Floats[2, k]) * 100]);
      end;

      Floats[5, k] := SumArray[2, k];
      Floats[6, k] := SumArray[3, k];
      if (Floats[5, k] = 0) or (Floats[6, k] = 0) then begin
        Cells[7, k] := '';
      end else begin
        Cells[7, k] := Format('%5.2f',[(Floats[6, k] / Floats[5, k]) * 100]);
      end;

      if (Floats[2, k] = 0) or (Floats[5, k] = 0) then begin
        Cells[8, k] := '';
        Cells[9, k] := '';
      end else begin
        Floats[8,k] := Floats[2, k] - Floats[5, k];
        Cells[9, k] := Format('%5.2f',[((Floats[2, k] / Floats[5, k]) * 100) - 100]);
      end;

      Floats[10,k] := SumArray[4, k];
      Floats[12,k] := SumArray[5, k];
      Floats[13,k] := SumArray[6, k];
      if (Floats[10, k] = 0) or (Floats[12, k] = 0) then begin
        Cells[11, k] := '';
      end else begin
        Cells[11, k] := Format('%5.2f',[(Floats[12, k] / Floats[10, k]) * 100]);
      end;
      if (Floats[12, k] = 0) or (Floats[13, k] = 0) then begin
        Cells[14, k] := '';
      end else begin
        Cells[14, k] := Format('%5.2f',[(Floats[12, k] / Floats[13, k]) * 100]);
      end;

      Cells[19, k] := IntToStr(k+1);
    end;
    EndUpdate;

    Floats[2, RowCount-1] := ColumnSum(2, 0, RowCount-2);
    Floats[3, RowCount-1] := ColumnSum(3, 0, RowCount-2);
    Floats[5, RowCount-1] := ColumnSum(5, 0, RowCount-2);
    Floats[6, RowCount-1] := ColumnSum(6, 0, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10,0, RowCount-2);
    Floats[12,RowCount-1] := ColumnSum(12,0, RowCount-2);
    Floats[13,RowCount-1] := ColumnSum(13,0, RowCount-2);

    if (Floats[2, RowCount-1] = 0) or (Floats[3, RowCount-1] = 0) then begin
      Cells[4, RowCount-1] := '';
    end else begin
      Cells[4, RowCount-1] := Format('%5.2f',[(Floats[3, RowCount-1] / Floats[2, RowCount-1]) * 100]);
    end;

    if (Floats[5, RowCount-1] = 0) or (Floats[6, RowCount-1] = 0) then begin
      Cells[7, RowCount-1] := '';
    end else begin
      Cells[7, RowCount-1] := Format('%5.2f',[(Floats[6, RowCount-1] / Floats[5, RowCount-1]) * 100]);
    end;

    if (Floats[2, RowCount-1] = 0) or (Floats[5, RowCount-1] = 0) then begin
      Cells[8, RowCount-1] := '';
      Cells[9, RowCount-1] := '';
    end else begin
      Floats[8,RowCount-1] := Floats[2, RowCount-1] - Floats[5, RowCount-1];
      Cells[9, RowCount-1] := Format('%5.2f',[((Floats[2, RowCount-1] / Floats[5, RowCount-1]) * 100) - 100]);
    end;

    if (Floats[10, RowCount-1] = 0) or (Floats[12, RowCount-1] = 0) then begin
      Cells[11, RowCount-1] := '';
    end else begin
      Cells[11, RowCount-1] := Format('%5.2f',[(Floats[12, RowCount-1] / Floats[10, RowCount-1]) * 100]);
    end;
    if (Floats[12, RowCount-1] = 0) or (Floats[13, RowCount-1] = 0) then begin
      Cells[14, RowCount-1] := '';
    end else begin
      Cells[14, RowCount-1] := Format('%5.2f',[(Floats[12, RowCount-1] / Floats[13, RowCount-1]) * 100]);
    end;
    FloatingFooter.Invalidate;
    Row := 0;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM995.chkbxAllSelectChange(Sender: TObject);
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

procedure TBM995.chkbxDv1SelectChange(Sender: TObject);
begin
  if chkbxDv1Select.Checked = True then begin
    chkbxDv1Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv1Select.Font.Color := clWhite;
  end;
end;

procedure TBM995.chkbxDv2SelectChange(Sender: TObject);
begin
  if chkbxDv2Select.Checked = True then begin
    chkbxDv2Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv2Select.Font.Color := clWhite;
  end;
end;

procedure TBM995.chkbxDv3SelectChange(Sender: TObject);
begin
  if chkbxDv3Select.Checked = True then begin
    chkbxDv3Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv3Select.Font.Color := clWhite;
  end;
end;

procedure TBM995.chkbxPOSSelectChange(Sender: TObject);
begin
  if chkbxPosSelect.Checked = True then begin
    chkbxPosSelect.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxPosSelect.Font.Color := clWhite;
  end;
end;

procedure TBM995.cmbbxBranchChange(Sender: TObject);
begin
  case StrToInt(Copy(IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])),1,1)) of
    2 : cmbbxKind3.ItemIndex := 1;
    3 : cmbbxKind3.ItemIndex := 2;
    4 : cmbbxKind3.ItemIndex := 3;
  else
        cmbbxKind3.ItemIndex := 0;
  end;
end;

procedure TBM995.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM995.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM995.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    MergeCells(0,0,1,2);
    MergeCells(1,0,1,2);

    MergeCells(2,0,3,1);
    Cells[2, 1] := '매출금액';
    Cells[3, 1] := '매입원가';
    Cells[4, 1] := '(%)';
    MergeCells(5,0,3,1);
    Cells[5, 1] := '매출금액';
    Cells[6, 1] := '매입원가';
    Cells[7, 1] := '(%)';
    MergeCells(8,0,1,2);
    Cells[8, 1] := '증감액';
    MergeCells(9,0,1,2);
    Cells[9, 1] := '(%)';
    MergeCells(10,0,5,1);
    Cells[10,1] := '목표금액';
    Cells[11,1] := '달성율';
    Cells[12,1] := '2019년';
    Cells[13,1] := '2019년진행';
    Cells[14,1] := '진도율';
    for i := 2 to ColCount-1 do begin
      ColWidths[i] := 125;
      if i in [4, 7, 9, 11, 14] then ColWidths[i] := 65;
    end;
  end;

  grdSummary.ColCount := grdMain.ColCount;
  for i := 0 to grdSummary.ColCount-1 do grdSummary.ColWidths[i] := grdMain.ColWidths[i];
  with grdSummary do begin
    MergeCells(0,0,1,5);
    Cells[1, 0] := '도서';
    Cells[1, 1] := '음반';
    Cells[1, 2] := '문구';
    Cells[1, 3] := '잡화';
    Cells[1, 4] := '계';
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
    //==if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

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

procedure TBM995.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM995.FormShow(Sender: TObject);
var
  xFromDate, xToDate, xJunFromDate, xJunToDate : string;
begin
  dtpToDate1.Date := StartOfTheMonth(Now());
  dtpToDate2.Date := Now();
  dtpJunDate1.Date := IncYear(dtpToDate1.Date, -1);
  dtpJunDate2.Date := IncYear(dtpToDate2.Date, -1);

  xFromDate := FormatDateTime('yyyymmdd', dtpToDate1.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate2.Date);
  xJunFromDate := FormatDateTime('yyyymmdd', dtpJunDate1.Date);
  xJunToDate := FormatDateTime('yyyymmdd', dtpJunDate2.Date);

  grdMain.Cells[2, 0] := Copy(xFromDate,1,4) + '년 ' + Copy(xFromDate,5,2) + '월 ' + Copy(xFromDate,7,2) + '일 ~ '
                       + Copy(xToDate,1,4) + '년 ' + Copy(xToDate,5,2) + '월 ' + Copy(xToDate,7,2) + '일';
  grdMain.Cells[5, 0] := Copy(xJunFromDate,1,4) + '년 ' + Copy(xJunFromDate,5,2) + '월 ' + Copy(xJunFromDate,7,2) + '일 ~ '
                       + Copy(xJunToDate,1,4) + '년 ' + Copy(xJunToDate,5,2) + '월 ' + Copy(xJunToDate,7,2) + '일';

  grdMain.Cells[12,1] := Copy(xFromDate,1,4) + '년';
  grdMain.Cells[13,1] := Copy(xJunFromDate,1,4) + '년';

  dtpToDate1.SetFocus;
end;

procedure TBM995.grdMainColumnSize(Sender: TObject; ACol: Integer;
  var Allow: Boolean);
var
  i : integer;
begin
  for i := 0 to grdSummary.ColCount-1 do grdSummary.ColWidths[i] := grdMain.ColWidths[i];
end;

procedure TBM995.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol > 1)then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [0, 1, 4, 7, 9, 11, 14]) then HAlign := taCenter;
end;

procedure TBM995.grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol > 1)then HAlign := taRightJustify;
  if (ACol in [0, 1, 4, 7, 9, 11, 14]) then HAlign := taCenter;
end;

procedure TBM995.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
