unit uBM996;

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
  TBM996 = class(TForm)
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
    grdSummary: TAdvStringGrid;
    edtSpinYear: TSpinEdit;
    Label7: TLabel;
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
    xInputKind : string;
    ArrayGoodsCode : array of string;
    ArrayBizCode : array of string;
    iValue6, iValue7, iValue8, iValue9, iValue10 : Currency;
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM996: TBM996;
  SQLText, SQLText1, SQLText2, SQLText3, SQLText4 : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM996.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..33] then Format.Format := '#,##0';
end;

procedure TBM996.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1] then ExportCellAsString := True;
  if GridCol in [2..33] then ExportCellAsString := False;
end;

procedure TBM996.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM996.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[2, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport3(grdSummary, grdMain, AdvGridExcelIO1, '월별매출추이현황');
  grdMain.SetFocus;
end;

procedure TBM996.btnFindClick(Sender: TObject);
var
  xFromDate, xToDate, xJunFromDate, xJunToDate : string;
  tmpBranchcode : string;
  i, j, m, k, fr, tr : integer;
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

  btnFind.Enabled := False;

  grdMain.ColCount := 3;
  SQLText := 'select max(substr(sale_date,5,2)) as month_max '
           + 'from (select * from salede union all select * from tsalede) '
           + 'where sale_date like ''' + edtSpinYear.Text + '%'' ';
  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if (RecordCount <> 0) and (FieldByName('month_max').AsString <> '') then begin
      m := FieldByName('month_max').AsInteger;
      for i := 0 to m-1 do begin
        AddColumn;
        Cells[i+3, 0] := IntToStr(i+1) + '월';
        ColWidths[i+3] := 115;
      end;
    end;
  end;

  grdSummary.ColCount := grdMain.ColCount;
  for i := 0 to grdSummary.ColCount-1 do grdSummary.ColWidths[i] := grdMain.ColWidths[i];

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
              + '  sum(nvl(s.sale_money01,0)) as sale_money01, sum(nvl(s.sale_money02,0)) as sale_money02, sum(nvl(s.sale_money03,0)) as sale_money03, '
              + '  sum(nvl(s.sale_money04,0)) as sale_money04, sum(nvl(s.sale_money05,0)) as sale_money05, sum(nvl(s.sale_money06,0)) as sale_money06, '
              + '  sum(nvl(s.sale_money07,0)) as sale_money07, sum(nvl(s.sale_money08,0)) as sale_money08, sum(nvl(s.sale_money09,0)) as sale_money09, '
              + '  sum(nvl(s.sale_money10,0)) as sale_money10, sum(nvl(s.sale_money11,0)) as sale_money11, sum(nvl(s.sale_money12,0)) as sale_money12 '
              + 'from '
              + ' (select branchcode, g.book_or_not, '
              + '    decode(substr(sale_date,5,2), ''01'', sale_money, 0) as sale_money01, '
              + '    decode(substr(sale_date,5,2), ''02'', sale_money, 0) as sale_money02, '
              + '    decode(substr(sale_date,5,2), ''03'', sale_money, 0) as sale_money03, '
              + '    decode(substr(sale_date,5,2), ''04'', sale_money, 0) as sale_money04, '
              + '    decode(substr(sale_date,5,2), ''05'', sale_money, 0) as sale_money05, '
              + '    decode(substr(sale_date,5,2), ''06'', sale_money, 0) as sale_money06, '
              + '    decode(substr(sale_date,5,2), ''07'', sale_money, 0) as sale_money07, '
              + '    decode(substr(sale_date,5,2), ''08'', sale_money, 0) as sale_money08, '
              + '    decode(substr(sale_date,5,2), ''09'', sale_money, 0) as sale_money09, '
              + '    decode(substr(sale_date,5,2), ''10'', sale_money, 0) as sale_money10, '
              + '    decode(substr(sale_date,5,2), ''11'', sale_money, 0) as sale_money11, '
              + '    decode(substr(sale_date,5,2), ''12'', sale_money, 0) as sale_money12 '
              + '  from (select * from salede union all select * from tsalede) sd, goods g '
              + '  where sd.goodscode = g.goodscode(+) '
              + '    and sd.salediv_flag in (''1'',''2'') '
              + '    and sd.sale_date like ''' + edtSpinYear.Text + '%'' '
              + ' ) s, branch bh, (select * from branch_kind where kind in (''1'',''2'',''3'',''4'')) bk '
              + 'where bh.branchcode = s.branchcode(+) '
              + '  and bk.kind = s.book_or_not ';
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
              + '  and bh.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    SQLText1 := SQLText1
               + 'group by bh.branchcode, bh.nickname, bk.kind, bk.kindname ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText2 := 'select bh.branchcode, bh.nickname as branchname, bk.kind, bk.kindname, '
              + '  sum(nvl(s.sale_money01,0)) as sale_money01, sum(nvl(s.sale_money02,0)) as sale_money02, sum(nvl(s.sale_money03,0)) as sale_money03, '
              + '  sum(nvl(s.sale_money04,0)) as sale_money04, sum(nvl(s.sale_money05,0)) as sale_money05, sum(nvl(s.sale_money06,0)) as sale_money06, '
              + '  sum(nvl(s.sale_money07,0)) as sale_money07, sum(nvl(s.sale_money08,0)) as sale_money08, sum(nvl(s.sale_money09,0)) as sale_money09, '
              + '  sum(nvl(s.sale_money10,0)) as sale_money10, sum(nvl(s.sale_money11,0)) as sale_money11, sum(nvl(s.sale_money12,0)) as sale_money12 '
              + 'from branch bh, (select * from branch_kind where kind in (''1'',''2'',''3'',''4'')) bk, '
              + '  (select d.branchcode, g.book_or_not, '
              + '     decode(substr(d.complete_date,5,2), ''01'', sale_money, 0) as sale_money01, '
              + '     decode(substr(d.complete_date,5,2), ''02'', sale_money, 0) as sale_money02, '
              + '     decode(substr(d.complete_date,5,2), ''03'', sale_money, 0) as sale_money03, '
              + '     decode(substr(d.complete_date,5,2), ''04'', sale_money, 0) as sale_money04, '
              + '     decode(substr(d.complete_date,5,2), ''05'', sale_money, 0) as sale_money05, '
              + '     decode(substr(d.complete_date,5,2), ''06'', sale_money, 0) as sale_money06, '
              + '     decode(substr(d.complete_date,5,2), ''07'', sale_money, 0) as sale_money07, '
              + '     decode(substr(d.complete_date,5,2), ''08'', sale_money, 0) as sale_money08, '
              + '     decode(substr(d.complete_date,5,2), ''09'', sale_money, 0) as sale_money09, '
              + '     decode(substr(d.complete_date,5,2), ''10'', sale_money, 0) as sale_money10, '
              + '     decode(substr(d.complete_date,5,2), ''11'', sale_money, 0) as sale_money11, '
              + '     decode(substr(d.complete_date,5,2), ''12'', sale_money, 0) as sale_money12 '
              + '   from goods g, '
              + '     (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, de.goodscode, '
              + '        decode(d.state_flag,''2'',(de.offercost*de.deli_ea),(de.offercost*de.deli_ea)*(-1) ) as sale_money, '
              + '        decode(d.state_flag,''2'',trunc(de.price*de.deli_ea*de.buyrate*0.01),trunc(de.price*de.deli_ea*de.buyrate*0.01)*(-1)) as buy_money '
              + '      from delivery d, deliveryde de, biz b '
              + '      where d.bizcode = b.bizcode '
              + '        and d.branchcode = de.branchcode '
              + '        and d.deli_no = de.deli_no '
              + '        and d.state_flag in (''2'',''4'') '
              + '        and d.complete_date like ''' + edtSpinYear.Text + '%'' ';
    if (chkbxAllSelect.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style in (''0'',''1'',''2'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style in (''0'',''1'',''2'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style in (''0'',''1'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style in (''0'',''2'') ';
    end else if
      (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style in (''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style = ''0'' ';
    end else if (chkbxDv2Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style = ''1'' ';
    end else if (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style = ''2'' ';
    end;
    SQLText2 := SQLText2
              + '     ) d '
              + '   where d.goodscode = g.goodscode '
              + '  ) s '
              + 'where bh.branchcode = s.branchcode '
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
    SQLText2 := SQLText2
              + 'group by bh.branchcode, bh.nickname, bk.kind, bk.kindname ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText := 'select branchcode, branchname, kind, kindname, '
             + '  sum(sale_money01) as sale_money01, sum(sale_money02) as sale_money02, sum(sale_money03) as sale_money03, '
             + '  sum(sale_money04) as sale_money04, sum(sale_money05) as sale_money05, sum(sale_money06) as sale_money06, '
             + '  sum(sale_money07) as sale_money07, sum(sale_money08) as sale_money08, sum(sale_money09) as sale_money09, '
             + '  sum(sale_money10) as sale_money10, sum(sale_money11) as sale_money11, sum(sale_money12) as sale_money12 '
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
             + '  sum(sale_money01) as sale_money01, sum(sale_money02) as sale_money02, sum(sale_money03) as sale_money03, '
             + '  sum(sale_money04) as sale_money04, sum(sale_money05) as sale_money05, sum(sale_money06) as sale_money06, '
             + '  sum(sale_money07) as sale_money07, sum(sale_money08) as sale_money08, sum(sale_money09) as sale_money09, '
             + '  sum(sale_money10) as sale_money10, sum(sale_money11) as sale_money11, sum(sale_money12) as sale_money12 '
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
      RowCount := 2;
    end else begin
      i := 1;
      fr := 0;
      tr := 0;
      tmpBranchcode := '';
      RowCount := RecordCount + 1;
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

          for k := 2 to ColCount-1 do begin
            Floats[k, i] := ColumnSum(k, fr, tr);
            FontStyles[k, i] := FontStyles[k, i] + [fsBold];
          end;

          tmpBranchcode := fieldbyname('branchcode').asstring;
          Inc(i);
          Cells[0, i] := fieldbyname('branchname').asstring;
          fr := i;
        end;

        //--Cells[0, i] := FieldByName('branchname').AsString;
        Cells[1,i] := FieldByName('kindname').AsString;

        Floats[3, i] := FieldByName('sale_money01').AsCurrency;
        Floats[4, i] := FieldByName('sale_money02').AsCurrency;
        Floats[5, i] := FieldByName('sale_money03').AsCurrency;
        Floats[6, i] := FieldByName('sale_money04').AsCurrency;
        Floats[7, i] := FieldByName('sale_money05').AsCurrency;
        Floats[8, i] := FieldByName('sale_money06').AsCurrency;
        Floats[9, i] := FieldByName('sale_money07').AsCurrency;
        Floats[10,i] := FieldByName('sale_money08').AsCurrency;
        Floats[11,i] := FieldByName('sale_money09').AsCurrency;
        Floats[12,i] := FieldByName('sale_money10').AsCurrency;
        Floats[13,i] := FieldByName('sale_money11').AsCurrency;
        Floats[14,i] := FieldByName('sale_money12').AsCurrency;

        Floats[2, i] := RowSum(i, 3, ColCount-1);

        Inc(i);
        tr := i;
        Next;
      end;
      MergeCells(0, fr, 1, (tr-fr)+1);
      RowCount := RowCount+1;
      Cells[1, i]  := '소계';
      FontStyles[1, i] := FontStyles[7, i] + [fsBold];
      for k := 2 to ColCount-1 do begin
        Floats[k, i] := ColumnSum(k, fr, tr);
        FontStyles[k, i] := FontStyles[k, i] + [fsBold];
      end;
      EndUpdate;

      Row := 1;
      SetFocus;
    end;
  end;

  //--Summary
  if (chkbxAllSelect.Checked = True) or (chkbxPosSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText1 := 'select bk.kind, '
              + '  sum(nvl(s.sale_money01,0)) as sale_money01, sum(nvl(s.sale_money02,0)) as sale_money02, sum(nvl(s.sale_money03,0)) as sale_money03, '
              + '  sum(nvl(s.sale_money04,0)) as sale_money04, sum(nvl(s.sale_money05,0)) as sale_money05, sum(nvl(s.sale_money06,0)) as sale_money06, '
              + '  sum(nvl(s.sale_money07,0)) as sale_money07, sum(nvl(s.sale_money08,0)) as sale_money08, sum(nvl(s.sale_money09,0)) as sale_money09, '
              + '  sum(nvl(s.sale_money10,0)) as sale_money10, sum(nvl(s.sale_money11,0)) as sale_money11, sum(nvl(s.sale_money12,0)) as sale_money12 '
              + 'from '
              + ' (select sd.branchcode, g.book_or_not, '
              + '    decode(substr(sale_date,5,2), ''01'', sale_money, 0) as sale_money01, '
              + '    decode(substr(sale_date,5,2), ''02'', sale_money, 0) as sale_money02, '
              + '    decode(substr(sale_date,5,2), ''03'', sale_money, 0) as sale_money03, '
              + '    decode(substr(sale_date,5,2), ''04'', sale_money, 0) as sale_money04, '
              + '    decode(substr(sale_date,5,2), ''05'', sale_money, 0) as sale_money05, '
              + '    decode(substr(sale_date,5,2), ''06'', sale_money, 0) as sale_money06, '
              + '    decode(substr(sale_date,5,2), ''07'', sale_money, 0) as sale_money07, '
              + '    decode(substr(sale_date,5,2), ''08'', sale_money, 0) as sale_money08, '
              + '    decode(substr(sale_date,5,2), ''09'', sale_money, 0) as sale_money09, '
              + '    decode(substr(sale_date,5,2), ''10'', sale_money, 0) as sale_money10, '
              + '    decode(substr(sale_date,5,2), ''11'', sale_money, 0) as sale_money11, '
              + '    decode(substr(sale_date,5,2), ''12'', sale_money, 0) as sale_money12 '
              + '  from (select * from salede union all select * from tsalede) sd, goods g, branch bh '
              + '  where sd.branchcode = bh.branchcode '
              + '    and sd.goodscode = g.goodscode(+) '
              + '    and sd.salediv_flag in (''1'',''2'') '
              + '    and sd.sale_date like ''' + edtSpinYear.Text + '%'' ';
  if KindSelect = 'all' then begin
      SQLText1 := SQLText1
              + '    and bh.biz_kind in (''0'',''1'') ';
    end else if KindSelect = 'pos' then begin
      SQLText1 := SQLText1
              + '    and bh.biz_kind = ''0'' ';
    end else if KindSelect = 'online' then begin
            SQLText1 := SQLText1
              + '    and bh.biz_kind = ''1'' ';
    end;
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText1 := SQLText1
              + '    and sd.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText1 := SQLText1
              + '    and sd.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText1 := SQLText1
              + '    and sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    SQLText1 := SQLText1
              + ' ) s, (select * from branch_kind where kind in (''1'',''2'',''3'',''4'')) bk '
              + 'where bk.kind = s.book_or_not(+) '
              + 'group by bk.kind ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText2 := 'select bk.kind, '
              + '  sum(nvl(s.sale_money01,0)) as sale_money01, sum(nvl(s.sale_money02,0)) as sale_money02, sum(nvl(s.sale_money03,0)) as sale_money03, '
              + '  sum(nvl(s.sale_money04,0)) as sale_money04, sum(nvl(s.sale_money05,0)) as sale_money05, sum(nvl(s.sale_money06,0)) as sale_money06, '
              + '  sum(nvl(s.sale_money07,0)) as sale_money07, sum(nvl(s.sale_money08,0)) as sale_money08, sum(nvl(s.sale_money09,0)) as sale_money09, '
              + '  sum(nvl(s.sale_money10,0)) as sale_money10, sum(nvl(s.sale_money11,0)) as sale_money11, sum(nvl(s.sale_money12,0)) as sale_money12 '
              + 'from (select * from branch_kind where kind in (''1'',''2'',''3'',''4'')) bk, '
              + '  (select d.branchcode, g.book_or_not, '
              + '     decode(substr(d.complete_date,5,2), ''01'', sale_money, 0) as sale_money01, '
              + '     decode(substr(d.complete_date,5,2), ''02'', sale_money, 0) as sale_money02, '
              + '     decode(substr(d.complete_date,5,2), ''03'', sale_money, 0) as sale_money03, '
              + '     decode(substr(d.complete_date,5,2), ''04'', sale_money, 0) as sale_money04, '
              + '     decode(substr(d.complete_date,5,2), ''05'', sale_money, 0) as sale_money05, '
              + '     decode(substr(d.complete_date,5,2), ''06'', sale_money, 0) as sale_money06, '
              + '     decode(substr(d.complete_date,5,2), ''07'', sale_money, 0) as sale_money07, '
              + '     decode(substr(d.complete_date,5,2), ''08'', sale_money, 0) as sale_money08, '
              + '     decode(substr(d.complete_date,5,2), ''09'', sale_money, 0) as sale_money09, '
              + '     decode(substr(d.complete_date,5,2), ''10'', sale_money, 0) as sale_money10, '
              + '     decode(substr(d.complete_date,5,2), ''11'', sale_money, 0) as sale_money11, '
              + '     decode(substr(d.complete_date,5,2), ''12'', sale_money, 0) as sale_money12 '
              + '   from goods g, '
              + '     (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, de.goodscode, '
              + '        decode(d.state_flag,''2'',(de.offercost*de.deli_ea),(de.offercost*de.deli_ea)*(-1) ) as sale_money, '
              + '        decode(d.state_flag,''2'',trunc(de.price*de.deli_ea*de.buyrate*0.01),trunc(de.price*de.deli_ea*de.buyrate*0.01)*(-1)) as buy_money '
              + '      from delivery d, deliveryde de, biz b '
              + '      where d.bizcode = b.bizcode '
              + '        and d.branchcode = de.branchcode '
              + '        and d.deli_no = de.deli_no '
              + '        and d.state_flag in (''2'',''4'') '
              + '        and d.complete_date like ''' + edtSpinYear.Text + '%'' ';
    if (chkbxAllSelect.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style in (''0'',''1'',''2'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style in (''0'',''1'',''2'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style in (''0'',''1'') ';
    end else if
      (chkbxDv1Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style in (''0'',''2'') ';
    end else if
      (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style in (''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style = ''0'' ';
    end else if (chkbxDv2Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style = ''1'' ';
    end else if (chkbxDv3Select.Checked = True) then begin
        SQLText2 := SQLText2
              + '        and b.biz_style = ''2'' ';
    end;
    SQLText2 := SQLText2
              + '     ) d '
              + '   where d.goodscode = g.goodscode '
              + '  ) s '
              + 'where bk.kind = s.book_or_not(+) ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText2 := SQLText2
              + '  and s.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText2 := SQLText2
              + '   and s.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText2 := SQLText2
              + '   and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    SQLText2 := SQLText2
              + 'group by bk.kind ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText := 'select kind, '
             + '  sum(sale_money01) as sale_money01, sum(sale_money02) as sale_money02, sum(sale_money03) as sale_money03, '
             + '  sum(sale_money04) as sale_money04, sum(sale_money05) as sale_money05, sum(sale_money06) as sale_money06, '
             + '  sum(sale_money07) as sale_money07, sum(sale_money08) as sale_money08, sum(sale_money09) as sale_money09, '
             + '  sum(sale_money10) as sale_money10, sum(sale_money11) as sale_money11, sum(sale_money12) as sale_money12 '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) '
             + 'group by kind '
             + 'order by kind ';
  end else if (chkbxPosSelect.Checked = True) and
     (chkbxDv1Select.Checked = False) and (chkbxDv2Select.Checked = False) and (chkbxDv3Select.Checked = False) then begin
    SQLText := SQLText1 + 'order by bk.kind ';
  end else if (chkbxPosSelect.Checked = False) and
    ((chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True) or (chkbxDv3Select.Checked = True)) then begin
    SQLText := SQLText2 + 'order by bk.kind ';
  end else begin
    SQLText := 'select kind, '
             + '  sum(sale_money01) as sale_money01, sum(sale_money02) as sale_money02, sum(sale_money03) as sale_money03, '
             + '  sum(sale_money04) as sale_money04, sum(sale_money05) as sale_money05, sum(sale_money06) as sale_money06, '
             + '  sum(sale_money07) as sale_money07, sum(sale_money08) as sale_money08, sum(sale_money09) as sale_money09, '
             + '  sum(sale_money10) as sale_money10, sum(sale_money11) as sale_money11, sum(sale_money12) as sale_money12 '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) '
             + 'group by kind '
             + 'order by kind ';
  end;

  with dm1.OraQuery4, grdSummary do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 5;
    end else begin
      BeginUpdate;
      for i := 0 to 3 do begin
        Floats[3, i] := FieldByName('sale_money01').AsCurrency;
        Floats[4, i] := FieldByName('sale_money02').AsCurrency;
        Floats[5, i] := FieldByName('sale_money03').AsCurrency;
        Floats[6, i] := FieldByName('sale_money04').AsCurrency;
        Floats[7, i] := FieldByName('sale_money05').AsCurrency;
        Floats[8, i] := FieldByName('sale_money06').AsCurrency;
        Floats[9, i] := FieldByName('sale_money07').AsCurrency;
        Floats[10,i] := FieldByName('sale_money08').AsCurrency;
        Floats[11,i] := FieldByName('sale_money09').AsCurrency;
        Floats[12,i] := FieldByName('sale_money10').AsCurrency;
        Floats[13,i] := FieldByName('sale_money11').AsCurrency;
        Floats[14,i] := FieldByName('sale_money12').AsCurrency;

        Floats[2, i] := RowSum(i, 3, ColCount-1);
        Next;
      end;
      EndUpdate;

      for i := 2 to ColCount-1 do Floats[i, RowCount-1] := ColumnSum(i, 0, RowCount-2);
      FloatingFooter.Invalidate;
      Row := 4;
    end;
  end;

  btnFind.Enabled := True;
  Screen.Cursor := crDefault;
end;

procedure TBM996.chkbxAllSelectChange(Sender: TObject);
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

procedure TBM996.chkbxDv1SelectChange(Sender: TObject);
begin
  if chkbxDv1Select.Checked = True then begin
    chkbxDv1Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv1Select.Font.Color := clWhite;
  end;
end;

procedure TBM996.chkbxDv2SelectChange(Sender: TObject);
begin
  if chkbxDv2Select.Checked = True then begin
    chkbxDv2Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv2Select.Font.Color := clWhite;
  end;
end;

procedure TBM996.chkbxDv3SelectChange(Sender: TObject);
begin
  if chkbxDv3Select.Checked = True then begin
    chkbxDv3Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv3Select.Font.Color := clWhite;
  end;
end;

procedure TBM996.chkbxPOSSelectChange(Sender: TObject);
begin
  if chkbxPosSelect.Checked = True then begin
    chkbxPosSelect.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxPosSelect.Font.Color := clWhite;
  end;
end;

procedure TBM996.cmbbxBranchChange(Sender: TObject);
begin
  case StrToInt(Copy(IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])),1,1)) of
    2 : cmbbxKind3.ItemIndex := 1;
    3 : cmbbxKind3.ItemIndex := 2;
    4 : cmbbxKind3.ItemIndex := 3;
  else
        cmbbxKind3.ItemIndex := 0;
  end;
end;

procedure TBM996.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM996.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM996.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  for i := 0 to grdSummary.ColCount-1 do grdSummary.ColWidths[i] := grdMain.ColWidths[i];
  with grdSummary do begin
    MergeCells(0,0,1,5);
    Cells[1, 0] := '도서';
    Cells[1, 1] := '음반';
    Cells[1, 2] := '문구';
    Cells[1, 3] := '잡화';
    Cells[1, 4] := '계';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := 0;  //--nIndex;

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

  chkbxAllSelect.Checked := True;
  chkbxPosSelect.Checked := False;
  chkbxDv1Select.Checked := False;
  chkbxDv2Select.Checked := False;
  chkbxDv3Select.Checked := False;
end;

procedure TBM996.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM996.FormShow(Sender: TObject);
begin
  edtSpinYear.Text := FormatDateTime('yyyy', Now());
  edtSpinYear.SetFocus;
end;

procedure TBM996.grdMainColumnSize(Sender: TObject; ACol: Integer;
  var Allow: Boolean);
var
  i : integer;
begin
  for i := 0 to grdSummary.ColCount-1 do grdSummary.ColWidths[i] := grdMain.ColWidths[i];
end;

procedure TBM996.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1]) then HAlign := taCenter;
  if (ARow > 0) and (ACol > 1) then HAlign := taRightJustify;
end;

procedure TBM996.grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol in [0, 1]) then HAlign := taCenter;
  if (ACol > 1) then HAlign := taRightJustify;
end;

procedure TBM996.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
