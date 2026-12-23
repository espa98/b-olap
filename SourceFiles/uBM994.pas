unit uBM994;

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
  TBM994 = class(TForm)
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
    dtpToDate: TDateTimePicker;
    dtpJunDate: TDateTimePicker;
    grdSummary: TAdvStringGrid;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    cmbbxKind2: TComboBox;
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
    procedure grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainColumnSize(Sender: TObject; ACol: Integer;
      var Allow: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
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
  BM994: TBM994;
  SQLText, SQLText1, SQLText2 : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM994.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2, 3, 5..7, 9, 11, 12] then Format.Format := '#,##0';
  if GridCol in [4, 8, 10, 13] then Format.Format := '#0.00';
end;

procedure TBM994.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1] then ExportCellAsString := True;
  if GridCol in [2..13] then ExportCellAsString := False;
end;

procedure TBM994.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM994.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[2, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport3(grdSummary, grdMain, AdvGridExcelIO1, '매출실적 일보');
  grdMain.SetFocus;
end;

procedure TBM994.btnFindClick(Sender: TObject);
var
  xFromDate, xToDate, xJunFromDate, xJunToDate : string;
  nWeek : integer;
  xJunWeek, xToWeek : string;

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

  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);
  xFromDate := Copy(xToDate,1,6) + '01';
  dtpJunDate.Date := IncYear(dtpToDate.Date, -1);
  xJunToDate := FormatDateTime('yyyymmdd', dtpJunDate.Date);
  xJunFromDate := Copy(xJunToDate,1,6) + '01';

  SetLength(SumArray, 7, 4);
  for i := 0 to 6 do begin
    for j := 0 to 3 do begin
      SumArray[i, j] := 0;
    end;
  end;

  GridClear(grdMain);
  Screen.Cursor := crSQLWait;

  nWeek := DayOfTheWeek(dtpToDate.Date);
  case nweek of
    1 : xToWeek := '(월)';
    2 : xToWeek := '(화)';
    3 : xToWeek := '(수)';
    4 : xToWeek := '(목)';
    5 : xToWeek := '(금)';
    6 : xToWeek := '(토)';
    7 : xToWeek := '(일)';
  end;
  nWeek := DayOfTheWeek(dtpJunDate.Date);
  case nweek of
    1 : xJunWeek := '(월)';
    2 : xJunWeek := '(화)';
    3 : xJunWeek := '(수)';
    4 : xJunWeek := '(목)';
    5 : xJunWeek := '(금)';
    6 : xJunWeek := '(토)';
    7 : xJunWeek := '(일)';
  end;

  grdMain.Cells[2, 1] := Copy(xToDate,1,4) + '년 ' + Copy(xToDate,5,2) + '월 ' + Copy(xToDate,7,2) + '일 ' + xToWeek;
  grdMain.Cells[3, 1] := Copy(xJunToDate,1,4) + '년 ' + Copy(xJunToDate,5,2) + '월 ' + Copy(xJunToDate,7,2) + '일 ' + xJunWeek;

  grdMain.Cells[5, 1] := Copy(xToDate,1,4) + '년 ' + Copy(xToDate,5,2) + '월 ' + Copy(xFromDate,7,2) + '일 ~ '
                       + Copy(xToDate,7,2) + '일';
  grdMain.Cells[6, 1] := Copy(xJunToDate,1,4) + '년 ' + Copy(xJunToDate,5,2) + '월 ' + Copy(xJunFromDate,7,2) + '일 ~ '
                       + Copy(xJunToDate,7,2) + '일';

  grdMain.Cells[11,1] := Copy(xToDate,1,4) + '년 ' + Copy(xToDate,5,2) + '월';
  grdMain.Cells[12,1] := Copy(xJunToDate,1,4) + '년 ' + Copy(xJunToDate,5,2) + '월';

  for i := 2 to grdSummary.ColCount-1 do begin
    for j := 0 to grdSummary.RowCount-1 do begin
      grdSummary.Cells[i, j] := '';
    end;
  end;

  Application.ProcessMessages;

  if (chkbxAllSelect.Checked = True) or (chkbxPosSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText1 := 'select bh.branchcode, bh.nickname as branchname, bk.kind, bk.kindname, '
              + '  sum(s.sale_money1) as sale_money1, sum(s.sale_money2) as sale_money2, sum(s.sale_money3) as sale_money3, '
              + '  sum(s.sale_money4) as sale_money4, sum(s.sale_money5) as sale_money5, sum(s.sale_money6) as sale_money6, '
              + '  sum(s.sale_money7) as sale_money7 '
              + 'from ( '
              + ' select sd.branchcode, g.book_or_not, sd.sale_money as sale_money1, 0 as sale_money2,  0 as sale_money3, '
              + '   0 as sale_money4, 0 as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + ' from (select * from salede union all select * from tsalede) sd, goods g '
              + ' where sd.goodscode = g.goodscode '
              + '   and sd.salediv_flag in (''1'',''2'') '
              + '   and sd.sale_date = ''' + xJunToDate + ''' '
              + 'union all '
              + ' select sd.branchcode, g.book_or_not, 0 as sale_money1, sd.sale_money as sale_money2, 0 as sale_money3, '
              + '   0 as sale_money4, 0 as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + ' from (select * from salede union all select * from tsalede) sd, goods g '
              + ' where sd.goodscode = g.goodscode '
              + '   and sd.salediv_flag in (''1'',''2'') '
              + '   and sd.sale_date = ''' + xToDate + ''' '
              + 'union all '
              + ' select sd.branchcode, g.book_or_not, 0 as sale_money1, 0 as sale_money2, sd.sale_money as sale_money3, '
              + '   0 as sale_money4, 0 as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + ' from (select * from salede union all select * from tsalede) sd, goods g '
              + ' where sd.goodscode = g.goodscode '
              + '   and sd.salediv_flag in (''1'',''2'') '
              + '   and sd.sale_date between ''' + xJunFromDate + ''' and ''' + xJunToDate + ''' '
              + 'union all '
              + ' select sd.branchcode, g.book_or_not, 0 as sale_money1, 0 as sale_money2, 0 as sale_money3, '
              + '   sd.sale_money as sale_money4, 0 as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + ' from (select * from salede union all select * from tsalede) sd, goods g '
              + ' where sd.goodscode = g.goodscode '
              + '   and sd.salediv_flag in (''1'',''2'') '
              + '   and sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
              + 'union all '
              + ' select branchcode, kind_flag as book_or_not, 0 as sale_money1, 0 as sale_money2, 0 as sale_money3, '
              + '   0 as sale_money4, plan_money as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + ' from offer_plan '
              + ' where year||month = ''' + Copy(xToDate,1,6) + ''' '
              + '   and special_flag = ''1'' '
              + 'union all '
              + ' select sd.branchcode, g.book_or_not, 0 as sale_money1, 0 as sale_money2, 0 as sale_money3, '
              + '   0 as sale_money4, 0 as sale_money5, sd.sale_money as sale_money6, 0 as sale_money7 '
              + ' from (select * from salede union all select * from tsalede) sd, goods g '
              + ' where sd.goodscode = g.goodscode '
              + '   and sd.salediv_flag in (''1'',''2'') '
              + '   and sd.sale_date like ''' + Copy(xJunToDate,1,6) + '%'' '
              + 'union all '
              + ' select sd.branchcode, g.book_or_not, 0 as sale_money1, 0 as sale_money2, 0 as sale_money3, '
              + '   0 as sale_money4, 0 as sale_money5, 0 as sale_money6, sd.sale_money as sale_money7 '
              + ' from (select * from salede union all select * from tsalede) sd, goods g '
              + ' where sd.goodscode = g.goodscode '
              + '   and sd.salediv_flag in (''1'',''2'') '
              + '  and sd.sale_date like ''' + Copy(xToDate,1,6) + '%'' '
              + ') s, branch bh, (select * from branch_kind where kind in (''1'',''2'',''3'',''4'')) bk '
              + 'where bh.branchcode = s.branchcode(+) '
              + '  and bk.kind = s.book_or_not ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText1 := SQLText1
              + '     and bh.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText1 := SQLText1
              + '     and bh.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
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
              + '  sum(s.sale_money1) as sale_money1, sum(s.sale_money2) as sale_money2, sum(s.sale_money3) as sale_money3, '
              + '  sum(s.sale_money4) as sale_money4, sum(s.sale_money5) as sale_money5, sum(s.sale_money6) as sale_money6, '
              + '  sum(s.sale_money7) as sale_money7 '
              + 'from (select branchcode, book_or_not, style_kind, '
              + '        sale_money1, sale_money2, sale_money3, sale_money4, sale_money5, sale_money6, sale_money7 '
              + '      from (select d.branchcode, g.book_or_not, d.style_kind, '
              + '              decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money) as sale_money1, '
              + '              0 as sale_money2, 0 as sale_money3, 0 as sale_money4, 0 as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + '            from goods g, '
              + '              (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '               from delivery d, biz b '
              + '               where d.bizcode = b.bizcode) d, '
              + '              (select branchcode, deli_no, goodscode, (offercost * deli_ea) as sale_money from deliveryde) de '
              + '            where d.branchcode = de.branchcode '
              + '              and d.deli_no = de.deli_no '
              + '              and de.goodscode = g.goodscode '
              + '              and d.state_flag in (''2'',''4'') '
              + '              and d.complete_date = ''' + xJunToDate + ''' '
              + '           union all '
              + '            select d.branchcode, g.book_or_not, d.style_kind, 0 as sale_money1, '
              + '              decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money) as sale_money2, '
              + '              0 as sale_money3, 0 as sale_money4, 0 as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + '            from goods g, '
              + '              (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '               from delivery d, biz b '
              + '               where d.bizcode = b.bizcode) d, '
              + '              (select branchcode, deli_no, goodscode, (offercost * deli_ea) as sale_money  from deliveryde) de '
              + '               where d.branchcode = de.branchcode '
              + '                 and d.deli_no = de.deli_no '
              + '                 and de.goodscode = g.goodscode '
              + '                 and d.state_flag in (''2'',''4'') '
              + '                 and d.complete_date = ''' + xToDate + ''' '
              + '           union all '
              + '            select d.branchcode, g.book_or_not, d.style_kind, 0 as sale_money1, 0 as sale_money2, '
              + '              decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money) as sale_money3, '
              + '              0 as sale_money4, 0 as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + '            from goods g, '
              + '              (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '               from delivery d, biz b '
              + '               where d.bizcode = b.bizcode) d, '
              + '              (select branchcode, deli_no, goodscode, (offercost * deli_ea) as sale_money  from deliveryde) de '
              + '               where d.branchcode = de.branchcode '
              + '                 and d.deli_no = de.deli_no '
              + '                 and de.goodscode = g.goodscode '
              + '                 and d.state_flag in (''2'',''4'') '
              + '                 and d.complete_date between ''' + xJunFromDate + ''' and ''' + xJunToDate + ''' '
              + '           union all '
              + '            select d.branchcode, g.book_or_not, d.style_kind, 0 as sale_money1, 0 as sale_money2, 0 as sale_money3, '
              + '              decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money) as sale_money4, '
              + '              0 as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + '            from goods g, '
              + '              (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '               from delivery d, biz b '
              + '               where d.bizcode = b.bizcode) d, '
              + '              (select branchcode, deli_no, goodscode, (offercost * deli_ea) as sale_money  from deliveryde) de '
              + '            where d.branchcode = de.branchcode '
              + '              and d.deli_no = de.deli_no '
              + '              and de.goodscode = g.goodscode '
              + '              and d.state_flag in (''2'',''4'') '
              + '              and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
              + '           union all '
              + '            select branchcode, kind_flag as book_or_not, ''0'' as style_kind, 0 as sale_money1, 0 as sale_money2, '
              + '              0 as sale_money3, 0 as sale_money4, plan_money as sale_money5, 0 as sale_money6, 0 as sale_money7 '
              + '            from offer_plan '
              + '            where year||month = ''' + Copy(xToDate,1,6) + ''' '
              + '              and special_flag = ''2'' '
              + '           union all '
              + '            select d.branchcode, g.book_or_not, d.style_kind, 0 as sale_money1, 0 as sale_money2, 0 as sale_money3, '
              + '              0 as sale_money4, 0 as sale_money5, '
              + '              decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money) as sale_money6, 0 as sale_money7 '
              + '            from goods g, '
              + '              (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '               from delivery d, biz b '
              + '               where d.bizcode = b.bizcode) d, '
              + '              (select branchcode, deli_no, goodscode, (offercost * deli_ea) as sale_money  from deliveryde) de '
              + '            where d.branchcode = de.branchcode '
              + '              and d.deli_no = de.deli_no '
              + '              and de.goodscode = g.goodscode '
              + '              and d.state_flag in (''2'',''4'') '
              + '              and d.complete_date like ''' + Copy(xJunToDate,1,6) + '%'' '
              + '           union all '
              + '            select d.branchcode, g.book_or_not, d.style_kind, 0 as sale_money1, 0 as sale_money2, 0 as sale_money3, '
              + '              0 as sale_money4, 0 as sale_money5, 0 as sale_money6, '
              + '              decode(d.state_flag,''2'',de.sale_money,(-1)*de.sale_money) as sale_money7 '
              + '            from goods g, '
              + '              (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '               from delivery d, biz b '
              + '               where d.bizcode = b.bizcode) d, '
              + '              (select branchcode, deli_no, goodscode, (offercost * deli_ea) as sale_money  from deliveryde) de '
              + '            where d.branchcode = de.branchcode '
              + '              and d.deli_no = de.deli_no '
              + '              and de.goodscode = g.goodscode '
              + '              and d.state_flag in (''2'',''4'') '
              + '             and d.complete_date like ''' + Copy(xToDate,1,6) + '%'' '
              + '          ) '
              + '        ) s, branch bh, (select * from branch_kind where kind in (''1'',''2'',''3'',''4'')) bk '
              + '      where bh.branchcode = s.branchcode(+) '
              + '        and bk.kind = s.book_or_not ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText2 := SQLText2
              + '        and bh.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText2 := SQLText2
              + '        and bh.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText2 := SQLText2
              + '        and bh.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    if (chkbxAllSelect.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and s.style_kind in (''0'',''1'',''2'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and s.style_kind in (''0'',''1'',''2'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and s.style_kind in (''0'',''1'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and s.style_kind in (''0'',''2'') ';
    end else if
      (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and s.style_kind in (''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and s.style_kind = ''0'' ';
    end else if (chkbxDv2Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and s.style_kind = ''1'' ';
    end else if (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and s.style_kind = ''2'' ';
    end;

    SQLText2 := SQLText2
              + 'group by bh.branchcode, bh.nickname, bk.kind, bk.kindname ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText := 'select branchcode, branchname, kind, kindname, '
             + '  sum(sale_money1) as sale_money1, sum(sale_money2) as sale_money2, sum(sale_money3) as sale_money3, '
             + '  sum(sale_money4) as sale_money4, sum(sale_money5) as sale_money5, sum(sale_money6) as sale_money6, '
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
    SQLText := SQLText1
             + 'order by bh.branchcode, bk.kind ';
  end else if (chkbxPosSelect.Checked = False) and
    ((chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True)) then begin
    SQLText := SQLText2
             + 'order by bh.branchcode, bk.kind ';
  end else begin
    SQLText := 'select branchcode, branchname, kind, kindname, '
             + '  sum(sale_money1) as sale_money1, sum(sale_money2) as sale_money2, sum(sale_money3) as sale_money3, '
             + '  sum(sale_money4) as sale_money4, sum(sale_money5) as sale_money5, sum(sale_money6) as sale_money6, '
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
          for k := 2 to 12 do begin
            if k in [4, 7, 8, 10] then Continue;
            Floats[k, i] := ColumnSum(k, fr, tr);
            FontStyles[k, i] := FontStyles[k, i] + [fsBold];
          end;
          if (Floats[2, i] = 0) or (Floats[3, i] = 0) then begin
            Cells[4, i] := '';
          end else begin
            Cells[4, i] := Format('%5.2f',[((Floats[2, i] / Floats[3, i]) * 100) - 100]);
          end;
          FontStyles[4, i] := FontStyles[4, i] + [fsBold];
          if (Floats[5, i] = 0) or (Floats[6, i] = 0) then begin
            Cells[7, i] := '';
            Cells[8, i] := '';
          end else begin
            Floats[7,i] := Floats[5, i] - Floats[6, i];
            Cells[8, i] := Format('%5.2f',[((Floats[5, i] / Floats[6, i]) * 100) - 100]);
          end;
          FontStyles[7, i] := FontStyles[7, i] + [fsBold];
          FontStyles[8, i] := FontStyles[8, i] + [fsBold];
          if (Floats[9, i] = 0) or (Floats[11, i] = 0) then begin
            Cells[10, i] := '';
          end else begin
            Cells[10, i] := Format('%5.2f',[(Floats[11, i] / Floats[9, i]) * 100]);
          end;
          FontStyles[10, i] := FontStyles[10, i] + [fsBold];
          if (Floats[11, i] = 0) or (Floats[12, i] = 0) then begin
            Cells[13, i] := '';
          end else begin
            Cells[13, i] := Format('%5.2f',[(Floats[11, i] / Floats[12, i]) * 100]);
          end;
          FontStyles[13, i] := FontStyles[13, i] + [fsBold];
          tmpBranchcode := fieldbyname('branchcode').asstring;
          Inc(i);
          Cells[0, i] := fieldbyname('branchname').asstring;
          fr := i;
        end;

        //--Cells[0, i] := FieldByName('branchname').AsString;
        Cells[1,i] := FieldByName('kindname').AsString;

        Floats[2, i] := FieldByName('sale_money2').AsCurrency;
        Floats[3, i] := FieldByName('sale_money1').AsCurrency;
        if (Floats[2, i] = 0) or (Floats[3, i] = 0) then begin
          Cells[4, i] := '';
        end else begin
          Cells[4, i] := Format('%5.2f',[((Floats[2, i] / Floats[3, i]) * 100) - 100]);
        end;

        Floats[5, i] := FieldByName('sale_money4').AsCurrency;
        Floats[6, i] := FieldByName('sale_money3').AsCurrency;
        if (Floats[5, i] = 0) or (Floats[6, i] = 0) then begin
          Cells[7, i] := '';
          Cells[8, i] := '';
        end else begin
          Floats[7,i] := Floats[5, i] - Floats[6, i];
          Cells[8, i] := Format('%5.2f',[((Floats[5, i] / Floats[6, i]) * 100) - 100]);
        end;

        Floats[9, i] := FieldByName('sale_money5').AsCurrency;
        Floats[11,i] := FieldByName('sale_money7').AsCurrency;
        Floats[12,i] := FieldByName('sale_money6').AsCurrency;
        if (Floats[9, i] = 0) or (Floats[11, i] = 0) then begin
          Cells[10, i] := '';
        end else begin
          Cells[10, i] := Format('%5.2f',[(Floats[11, i] / Floats[9, i]) * 100]);
        end;
        if (Floats[11, i] = 0) or (Floats[12, i] = 0) then begin
          Cells[13, i] := '';
        end else begin
          Cells[13, i] := Format('%5.2f',[(Floats[11, i] / Floats[12, i]) * 100]);
        end;

        Cells[18, i] := FieldByName('branchcode').AsString;
        Cells[19, i] := FieldByName('kind').AsString;

        k := FieldByName('kind').AsInteger - 1;
        SumArray[0, k] := SumArray[0, k] + FieldByName('sale_money2').AsCurrency;
        SumArray[1, k] := SumArray[1, k] + FieldByName('sale_money1').AsCurrency;
        SumArray[2, k] := SumArray[2, k] + FieldByName('sale_money4').AsCurrency;
        SumArray[3, k] := SumArray[3, k] + FieldByName('sale_money3').AsCurrency;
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
      FontStyles[1, i] := FontStyles[7, i] + [fsBold];
      for k := 2 to 12 do begin
        if k in [4, 7, 8, 10] then Continue;
        Floats[k, i] := ColumnSum(k, fr, tr);
        FontStyles[k, i] := FontStyles[k, i] + [fsBold];
      end;
      if (Floats[2, i] = 0) or (Floats[3, i] = 0) then begin
        Cells[4, i] := '';
      end else begin
        Cells[4, i] := Format('%5.2f',[((Floats[2, i] / Floats[3, i]) * 100) - 100]);
      end;
      FontStyles[4, i] := FontStyles[4, i] + [fsBold];
      if (Floats[5, i] = 0) or (Floats[6, i] = 0) then begin
        Cells[7, i] := '';
        Cells[8, i] := '';
      end else begin
        Floats[7,i] := Floats[5, i] - Floats[6, i];
        Cells[8, i] := Format('%5.2f',[((Floats[5, i] / Floats[6, i]) * 100) - 100]);
      end;
      FontStyles[7, i] := FontStyles[7, i] + [fsBold];
      FontStyles[8, i] := FontStyles[8, i] + [fsBold];
      if (Floats[9, i] = 0) or (Floats[11, i] = 0) then begin
        Cells[10, i] := '';
      end else begin
        Cells[10, i] := Format('%5.2f',[(Floats[11, i] / Floats[9, i]) * 100]);
      end;
      FontStyles[10, i] := FontStyles[10, i] + [fsBold];
      if (Floats[11, i] = 0) or (Floats[12, i] = 0) then begin
        Cells[13, i] := '';
      end else begin
        Cells[13, i] := Format('%5.2f',[(Floats[11, i] / Floats[12, i]) * 100]);
      end;
      FontStyles[13, i] := FontStyles[13, i] + [fsBold];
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
        Cells[4, k] := Format('%5.2f',[((Floats[2, k] / Floats[3, k]) * 100) - 100]);
      end;

      Floats[5, k] := SumArray[2, k];
      Floats[6, k] := SumArray[3, k];
      if (Floats[5, k] = 0) or (Floats[6, k] = 0) then begin
        Cells[7, k] := '';
        Cells[8, k] := '';
      end else begin
        Floats[7,k] := Floats[5, k] - Floats[6, k];
        Cells[8, k] := Format('%5.2f',[((Floats[5, k] / Floats[6, k]) * 100) - 100]);
      end;

      Floats[9, k] := SumArray[4, k];
      Floats[11,k] := SumArray[5, k];
      Floats[12,k] := SumArray[6, k];
      if (Floats[9, k] = 0) or (Floats[11, k] = 0) then begin
        Cells[10, k] := '';
      end else begin
        Cells[10, k] := Format('%5.2f',[(Floats[11, k] / Floats[9, k]) * 100]);
      end;
      if (Floats[11, k] = 0) or (Floats[12, k] = 0) then begin
        Cells[13, k] := '';
      end else begin
        Cells[13, k] := Format('%5.2f',[(Floats[11, k] / Floats[12, k]) * 100]);
      end;

      Cells[19, k] := IntToStr(k+1);
    end;
    EndUpdate;

    Floats[2, RowCount-1] := ColumnSum(2, 0, RowCount-2);
    Floats[3, RowCount-1] := ColumnSum(3, 0, RowCount-2);
    Floats[5, RowCount-1] := ColumnSum(5, 0, RowCount-2);
    Floats[6, RowCount-1] := ColumnSum(6, 0, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 0, RowCount-2);
    Floats[11,RowCount-1] := ColumnSum(11,0, RowCount-2);
    Floats[12,RowCount-1] := ColumnSum(12,0, RowCount-2);

    if (Floats[2, RowCount-1] = 0) or (Floats[3, RowCount-1] = 0) then begin
      Cells[4, RowCount-1] := '';
    end else begin
      Cells[4, RowCount-1] := Format('%5.2f',[((Floats[2, RowCount-1] / Floats[3, RowCount-1]) * 100) - 100]);
    end;

    if (Floats[5, RowCount-1] = 0) or (Floats[6, RowCount-1] = 0) then begin
      Cells[7, RowCount-1] := '';
      Cells[8, RowCount-1] := '';
    end else begin
      Floats[7,RowCount-1] := Floats[5, RowCount-1] - Floats[6, RowCount-1];
      Cells[8, RowCount-1] := Format('%5.2f',[((Floats[5, RowCount-1] / Floats[6, RowCount-1]) * 100) - 100]);
    end;
    if (Floats[9, RowCount-1] = 0) or (Floats[11, RowCount-1] = 0) then begin
      Cells[10, RowCount-1] := '';
    end else begin
      Cells[10, RowCount-1] := Format('%5.2f',[(Floats[11, RowCount-1] / Floats[9, RowCount-1]) * 100]);
    end;
    if (Floats[11, RowCount-1] = 0) or (Floats[12, RowCount-1] = 0) then begin
      Cells[13, RowCount-1] := '';
    end else begin
      Cells[13, RowCount-1] := Format('%5.2f',[(Floats[11, RowCount-1] / Floats[12, RowCount-1]) * 100]);
    end;
    FloatingFooter.Invalidate;
    Row := 0;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM994.chkbxAllSelectChange(Sender: TObject);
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

procedure TBM994.chkbxDv1SelectChange(Sender: TObject);
begin
  if chkbxDv1Select.Checked = True then begin
    chkbxDv1Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv1Select.Font.Color := clWhite;
  end;
end;

procedure TBM994.chkbxDv2SelectChange(Sender: TObject);
begin
  if chkbxDv2Select.Checked = True then begin
    chkbxDv2Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv2Select.Font.Color := clWhite;
  end;
end;

procedure TBM994.chkbxDv3SelectChange(Sender: TObject);
begin
  if chkbxDv3Select.Checked = True then begin
    chkbxDv3Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv3Select.Font.Color := clWhite;
  end;
end;

procedure TBM994.chkbxPOSSelectChange(Sender: TObject);
begin
  if chkbxPosSelect.Checked = True then begin
    chkbxPosSelect.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxPosSelect.Font.Color := clWhite;
  end;
end;

procedure TBM994.cmbbxBranchChange(Sender: TObject);
begin
  case StrToInt(Copy(IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])),1,1)) of
    2 : cmbbxKind3.ItemIndex := 1;
    3 : cmbbxKind3.ItemIndex := 2;
    4 : cmbbxKind3.ItemIndex := 3;
  else
        cmbbxKind3.ItemIndex := 0;
  end;
end;

procedure TBM994.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM994.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM994.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    HideColumns(14, 19);

    MergeCells(0,0,1,2);
    MergeCells(1,0,1,2);

    MergeCells(2,0,3,1);
    Cells[2, 1] := '2019년';
    Cells[3, 1] := '2020년';
    Cells[4, 1] := '(%)';

    MergeCells(5,0,4,1);
    Cells[5, 1] := '2019년';
    Cells[6, 1] := '2020년';
    Cells[7, 1] := '증감액';
    Cells[8, 1] := '(%)';

    MergeCells(9,0,5,1);
    Cells[9, 1] := '목표금액';
    Cells[10,1] := '달성율';
    Cells[11,1] := '2019년';
    Cells[12,1] := '2019년진행';
    Cells[13,1] := '진도율';
  end;

  for i := 0 to grdSummary.ColCount-1 do grdSummary.ColWidths[i] := grdMain.ColWidths[i];
  with grdSummary do begin
    HideColumns(14, 19);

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

procedure TBM994.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM994.FormShow(Sender: TObject);
var
  xFromDate, xToDate, xJunFromDate, xJunToDate : string;
  nWeek : integer;
  xJunWeek, xToWeek : string;
begin
  dtpToDate.Date := Now();
  dtpJunDate.Date := IncYear(Now(), -1);

  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);
  xFromDate := Copy(xToDate,1,6) + '01';
  xJunToDate := FormatDateTime('yyyymmdd', dtpJunDate.Date);
  xJunFromDate := Copy(xJunToDate,1,6) + '01';

  nWeek := DayOfTheWeek(dtpToDate.Date);
  case nweek of
    1 : xToWeek := '(월)';
    2 : xToWeek := '(화)';
    3 : xToWeek := '(수)';
    4 : xToWeek := '(목)';
    5 : xToWeek := '(금)';
    6 : xToWeek := '(토)';
    7 : xToWeek := '(일)';
  end;
  nWeek := DayOfTheWeek(dtpJunDate.Date);
  case nweek of
    1 : xJunWeek := '(월)';
    2 : xJunWeek := '(화)';
    3 : xJunWeek := '(수)';
    4 : xJunWeek := '(목)';
    5 : xJunWeek := '(금)';
    6 : xJunWeek := '(토)';
    7 : xJunWeek := '(일)';
  end;
  grdMain.Cells[2, 1] := Copy(xToDate,1,4) + '년 ' + Copy(xToDate,5,2) + '월 ' + Copy(xToDate,7,2) + '일 ' + xToWeek;
  grdMain.Cells[3, 1] := Copy(xJunToDate,1,4) + '년 ' + Copy(xJunToDate,5,2) + '월 ' + Copy(xJunToDate,7,2) + '일 ' + xJunWeek;

  grdMain.Cells[5, 1] := Copy(xToDate,1,4) + '년 ' + Copy(xToDate,5,2) + '월 ' + Copy(xFromDate,7,2) + '일 ~ '
                       + Copy(xToDate,7,2) + '일';
  grdMain.Cells[6, 1] := Copy(xJunToDate,1,4) + '년 ' + Copy(xJunToDate,5,2) + '월 ' + Copy(xJunFromDate,7,2) + '일 ~ '
                       + Copy(xJunToDate,7,2) + '일';

  grdMain.Cells[11,1] := Copy(xToDate,1,4) + '년 ' + Copy(xToDate,5,2) + '월';
  grdMain.Cells[12,1] := Copy(xJunToDate,1,4) + '년 ' + Copy(xJunToDate,5,2) + '월';

  dtpToDate.SetFocus;
end;

procedure TBM994.grdMainColumnSize(Sender: TObject; ACol: Integer;
  var Allow: Boolean);
var
  i : integer;
begin
  for i := 0 to grdSummary.ColCount-1 do grdSummary.ColWidths[i] := grdMain.ColWidths[i];
end;

procedure TBM994.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 1, 4, 8, 10, 13]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2, 3, 5..7, 9, 11, 12]) then HAlign := taRightJustify;
end;

procedure TBM994.grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol in [0, 1]) then HAlign := taCenter;
  if (ACol in [0, 1, 4, 8, 10, 13]) then HAlign := taCenter;
  if (ACol in [2, 3, 5..7, 9, 11, 12]) then HAlign := taRightJustify;
end;

procedure TBM994.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
