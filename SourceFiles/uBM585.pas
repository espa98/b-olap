unit uBM585;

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
  TBM585 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label52: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    dtpFromDate1: TDateTimePicker;
    dtpToDate1: TDateTimePicker;
    Label2: TLabel;
    cmbbxBranch: TComboBox;
    cmbbxKind: TComboBox;
    dtpFromDate2: TDateTimePicker;
    dtpToDate2: TDateTimePicker;
    Label4: TLabel;
    Label6: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    Label1: TLabel;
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
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM585: TBM585;
  SQLText, SQLText1, SQLText2 : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM585.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1, 2, 4, 5] then Format.Format := '#,##0';
  if GridCol in [7, 8] then Format.Format := '#0.00';
end;

procedure TBM585.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 3, 6, 9] then ExportCellAsString := True;
  if GridCol in [1, 2, 4, 5, 7, 8] then ExportCellAsString := False;
end;

procedure TBM585.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM585.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '위치분류별 매출분석현황');
  grdMain.SetFocus;
end;

procedure TBM585.btnFindClick(Sender: TObject);
var
  xFromDate1, xToDate1, xFromDate2, xToDate2 : string;

  tmpCate1_Code : string;
  i, k, from_row, to_row, LastDay : integer;
begin
  xFromDate1 := FormatDateTime('yyyymmdd', dtpFromDate1.Date);
  xToDate1 := FormatDateTime('yyyymmdd', dtpToDate1.Date);
  xFromDate2 := FormatDateTime('yyyymmdd', dtpFromDate2.Date);
  xToDate2 := FormatDateTime('yyyymmdd', dtpToDate2.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  if cmbbxKind.ItemIndex <> 2 then begin
    SQLText1 := 'select lb.stand_info, lb.locate_code, '
              + '  sum(s.sale_ea1) as sale_ea1, sum(s.sale_price1) as sale_price1, '
              + '  sum(s.sale_ea2) as sale_ea2, sum(s.sale_price2) as sale_price2 '
              + ' from (select branchcode, goodscode, '
              + '         sum(ea) as sale_ea1, sum(sale_money) as sale_price1, 0 as sale_ea2, 0 as sale_price2 '
              + '       from (select * from salede union all select * from tsalede) '
              + '       where sale_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
              + '         and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
              + '       group by branchcode, goodscode '
              + '      union all '
              + '       select branchcode, goodscode, '
              + '         0 as sale_ea1, 0 as sale_price1, sum(ea) as sale_ea2, sum(sale_money) as sale_price2 '
              + '       from (select * from salede union all select * from tsalede) '
              + '       where sale_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
              + '         and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
              + '       group by branchcode, goodscode) s, locate_goods lg, locate_base lb '
              + 'where lg.branchcode = lb.branchcode '
              + '  and lg.locate1_code = lb.locate_code '
              + '  and s.goodscode = lg.goodscode '
              + '  and s.branchcode = lg.branchcode '
              + ' group by lb.stand_info, lb.locate_code ';
  end;
  if cmbbxKind.ItemIndex <> 1 then begin
    SQLText2 := 'select lb.stand_info, lb.locate_code, '
              + '  sum(d.sale_ea1) as sale_ea1, sum(d.sale_price1) as sale_price1, '
              + '  sum(d.sale_ea2) as sale_ea2, sum(d.sale_price2) as sale_price2 '
              + 'from (select d.branchcode, de.goodscode, '
              + '         sum(decode(d.state_flag,''2'',de.deli_ea,(-1)*de.deli_ea)) as sale_ea1, '
              + '         sum(decode(d.state_flag,''2'',de.deli_ea*de.price,(-1)*de.deli_ea*de.price)) as sale_price1, '
              + '         0 as sale_ea2, 0 as sale_price2 '
              + '       from delivery d, deliveryde de '
              + '       where d.branchcode = de.branchcode '
              + '         and d.deli_no = de.deli_no '
              + '         and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
              + '	        and d.state_flag in (''2'',''4'') '
              + '         and d.complete_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
              + '       group by d.branchcode, de.goodscode '
              + '      union all '
              + '       select d.branchcode, de.goodscode, '
              + '         0 as sale_ea1, 0 as sale_price1, '
              + '         sum(decode(d.state_flag,''2'',de.deli_ea,(-1)*de.deli_ea)) as sale_ea2, '
              + '         sum(decode(d.state_flag,''2'',de.deli_ea*de.price,(-1)*de.deli_ea*de.price)) as sale_price2 '
              + '       from delivery d, deliveryde de '
              + '       where d.branchcode = de.branchcode '
              + '         and d.deli_no = de.deli_no '
              + '         and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
              + '	        and d.state_flag in (''2'',''4'') '
              + '         and d.complete_date between ''' + xFromDate2 + ''' and ''' + xToDate2 + ''' '
              + '       group by d.branchcode, de.goodscode '
              + '      ) d, locate_goods lg, locate_base lb '
              + 'where lg.branchcode = lb.branchcode '
              + '  and lg.locate1_code = lb.locate_code '
              + '  and d.goodscode = lg.goodscode '
              + '  and d.branchcode = lg.branchcode '
              + 'group by lb.stand_info, lb.locate_code ';
  end;
  case cmbbxKind.ItemIndex of
    0 : begin
        SQLText := 'select stand_info, locate_code, '
                 + '  sum(sale_ea1) as sale_ea1, sum(sale_price1) as sale_price1, '
                 + '  sum(sale_ea2) as sale_ea2, sum(sale_price2) as sale_price2 '
                 + 'from '
                 + ' ('
                 + SQLText1
                 + ' union All '
                 + SQLText2
                 + ') '
                 + 'group by stand_info, locate_code '
                 + 'order by locate_code, stand_info ';
         end;
       1 : SQLText := SQLText1 + 'order by locate_code, stand_info ';
    2..5 : SQLText := SQLText2 + 'order by locate_code, stand_info ';
  end;
  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i+1] := fieldbyname('stand_info').asstring;
        Floats[1,i+1] := fieldbyname('sale_ea1').AsCurrency;
        Floats[2,i+1] := fieldbyname('sale_ea2').AsCurrency;
        Cells[3, i+1] := '';
        if Floats[1, i+1] < Floats[2, i+1] then Cells[3, i+1] := '감소';
        Floats[4,i+1] := fieldbyname('sale_price1').AsCurrency;
        Floats[5,i+1] := fieldbyname('sale_price2').AsCurrency;
        Cells[6, i+1] := '';
        if Floats[4, i+1] < Floats[5, i+1] then Cells[6, i+1] := '감소';
        Floats[7,i+1] := 0;
        Floats[8,i+1] := 0;
        Cells[9, i+1] := '';
        Cells[11,i+1] := fieldbyname('locate_code').asstring;
        Cells[13,i+1] := '0';
        Next;
      end;
      EndUpdate;

      Cells[0, RowCount-1] := '합     계';
      Floats[1, RowCount-1] := ColumnSum(1, 2, RowCount-2);
      Floats[2, RowCount-1] := ColumnSum(2, 2, RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 2, RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);

      if Floats[4, RowCount-1] = 0 then
        Cells[7, RowCount-1] := '0'
      else begin
        Cells[7, RowCount-1] := FormatFloat('#,##0.00',((Floats[4, RowCount-1] / Floats[4, RowCount-1]) * 100));
      end;

      if Floats[5, RowCount-1] = 0 then
        Cells[8, RowCount-1] := '0'
      else begin
        Cells[8, RowCount-1] := FormatFloat('#,##0.00',((Floats[5, RowCount-1] / Floats[5, RowCount-1]) * 100));
      end;

      Cells[3, RowCount-1] := '';
      if Floats[1, RowCount-1] < Floats[2, RowCount-1] then Cells[3, RowCount-1] := '감소';
      Cells[6, RowCount-1] := '';
      if Floats[4, RowCount-1] < Floats[5, RowCount-1] then Cells[6, RowCount-1] := '감소';
      Cells[9, RowCount-1] := '';
      if Floats[7, RowCount-1] < Floats[8, RowCount-1] then Cells[9, RowCount-1] := '감소';

      for i := 2 to RowCount-2 do begin
        if Floats[4, RowCount-1] = 0 then
          Cells[7, i] := '0'
        else begin
          Cells[7, i] := FormatFloat('#,##0.00',((Floats[4, i] / Floats[4, RowCount-1]) * 100));
        end;
        if Floats[5, RowCount-1] = 0 then
          Cells[8, i] := '0'
        else begin
          Cells[8, i] := FormatFloat('#,##0.00',((Floats[5, i] / Floats[5, RowCount-1]) * 100));
        end;
        Cells[9, i] := '';
        if Floats[7, i] < Floats[8, i] then Cells[9, i] := '감소';
      end;
      FloatingFooter.Invalidate;
    end;
  end;
  grdMain.Row := 2;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM585.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM585.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM585.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    MergeCells(0, 0, 1, 2);
    MergeCells(1, 0, 3, 1);
    MergeCells(4, 0, 3, 1);
    MergeCells(7, 0, 3, 1);
    for i := 1 to 9 do begin
      if i mod 3 = 2 then Cells[i, 1] := '대비';
      if i mod 3 = 0 then Cells[i, 1] := '증감';
      if i mod 3 = 1 then Cells[i, 1] := '조회';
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

  cmbbxKind.ItemIndex := 1;
end;

procedure TBM585.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM585.FormShow(Sender: TObject);
begin
  dtpFromDate1.Date := Now();
  dtpToDate1.Date := Now();
  dtpFromDate2.Date := Now();
  dtpToDate2.Date := Now();
  dtpFromDate1.SetFocus;
end;

procedure TBM585.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..9]) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [3, 6..9]) then HAlign := taCenter;
  if (ARow = grdMain.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

end.
