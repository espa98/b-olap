unit uBM593;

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
  TBM593 = class(TForm)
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
    cmbbxKind3: TComboBox;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report581: TfrxReport;
    StringDS581: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    Label5: TLabel;
    grdSummary: TAdvStringGrid;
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
    procedure btnPreviewClick(Sender: TObject);
    procedure Report581GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainColumnSize(Sender: TObject; ACol: Integer;
      var Allow: Boolean);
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
  BM593: TBM593;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM593.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [3..13, 15, 16] then Format.Format := '#,##0';
  if GridCol in [14, 17] then Format.Format := '#0.00';
end;

procedure TBM593.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..2] then ExportCellAsString := True;
  if GridCol in [3..17] then ExportCellAsString := False;
end;

procedure TBM593.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM593.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport3(grdSummary, grdMain, AdvGridExcelIO1, '특판매출분석현황');
  grdMain.SetFocus;
end;

procedure TBM593.btnFindClick(Sender: TObject);
var
  i, j, m, k, fr, tr : integer;
  tmpBranchcode : string;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  grdSummary.ColCount := grdMain.ColCount;
  for i := 0 to grdSummary.ColCount-1 do grdSummary.ColWidths[i] := grdMain.ColWidths[i];

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  for i := 2 to grdSummary.ColCount-1 do begin
    for j := 0 to grdSummary.RowCount-1 do begin
      grdSummary.Cells[i, j] := '';
    end;
  end;

  SQLText := 'select branchcode, branchname, '
           + '  decode(biz_style,''0'',''특판매출'',''1'',''내부거래'',''2'',''인 터 넷'',''3'',''영 업 외'', ''일반매출'') as biz_stext, '
           + '  sum(commit_ea) as commit_ea, sum(commit_money) as commit_money, '
           + '  sum(sellout_ea) as sellout_ea, sum(sellout_money) as sellout_money, '
           + '  sum(cashbuy_ea) as cashbuy_ea, sum(cashbuy_money) as cashbuy_money, '
           + '  sum(discount_money) as discount_money, sum(sale_money) as sale_money, '
           + '  sum(buy_money) as buy_money, sum(vat_money) as vat_money, sum(vat_vat_money) as vat_vat_money, '
           + '  sum(buy_vat_money) as buy_vat_money '
           + 'from '
           + '( '
           + 'select de.branchcode, bh.nickname as branchname, b.biz_style, '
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
           + 'from branch bh, biz b, delivery d, '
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
           + '  and d.branchcode = bh.branchcode '
           + '  and d.bizcode = b.bizcode '
           + '  and d.state_flag in (''2'',''4'') '
           + '  and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '  and d.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxKind3.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '     and d.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
    end;
  end;
  SQLText := SQLText
           + 'group by de.branchcode, bh.nickname, b.biz_style '
           + ') '
           + 'group by branchcode, branchname, biz_style '
           + 'order by branchcode, branchname, biz_style ';
  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      i := 2;
      fr := 0;
      tr := 0;
      tmpBranchcode := '';
      RowCount := RecordCount+2;
      while not Eof do begin
        if tmpBranchcode = '' then begin
          Cells[0, i] := FieldByName('branchname').AsString;
          tmpBranchcode := fieldbyname('branchcode').asstring;
          fr := i;
          tr := 2;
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

        //--Cells[0,  i] := FieldByName('branchname').AsString;
        Cells[1,  i] := FieldByName('biz_stext').AsString;
        Floats[2, i] := FieldByName('commit_ea').AsCurrency;
        Floats[3, i] := FieldByName('commit_money').AsCurrency;
        Floats[4, i] := FieldByName('sellout_ea').AsCurrency + FieldByName('cashbuy_ea').AsCurrency;
        Floats[5, i] := FieldByName('sellout_money').AsCurrency + FieldByName('cashbuy_money').AsCurrency;
        Floats[6, i] := Floats[2, i] + Floats[4, i];
        Floats[7, i] := Floats[3, i] + Floats[5, i];
        Floats[8, i] := FieldByName('discount_money').AsCurrency;
        Floats[9, i] := FieldByName('sale_money').AsCurrency;

        Floats[10,i] := FieldByName('vat_vat_money').AsCurrency;
        Floats[11,i] := FieldByName('vat_money').AsCurrency;

        Floats[12,i] := FieldByName('buy_money').AsCurrency;
        if (Floats[9, i] = 0) or (Floats[12, i] = 0) then begin
          Cells[13, i] := '0';
        end else begin
          Cells[13, i] := FormatFloat('#,##0.00',((Floats[12, i] / Floats[9, i]) * 100));
        end;

        Floats[14,i] := FieldByName('buy_money').AsCurrency - FieldByName('buy_vat_money').AsCurrency;
        Floats[15,i] := FieldByName('buy_vat_money').AsCurrency;

        if (Floats[11, i] = 0) or (Floats[15, i] = 0) then begin
          Cells[16, i] := '0';
        end else begin
          Cells[16, i] := FormatFloat('#,##0.00',((Floats[16, i] / Floats[12, i]) * 100));
        end;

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

      SQLText := 'select biz_style, '
               + '  sum(commit_ea) as commit_ea, sum(commit_money) as commit_money, '
               + '  sum(sellout_ea) as sellout_ea, sum(sellout_money) as sellout_money, '
               + '  sum(cashbuy_ea) as cashbuy_ea, sum(cashbuy_money) as cashbuy_money, '
               + '  sum(discount_money) as discount_money, sum(sale_money) as sale_money, '
               + '  sum(buy_money) as buy_money, sum(vat_money) as vat_money, sum(vat_vat_money) as vat_vat_money, '
               + '  sum(buy_vat_money) as buy_vat_money '
               + 'from '
               + '( '
               + 'select b.biz_style, '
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
               + 'from biz b, delivery d, '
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
               + '  and d.state_flag in (''2'',''4'') '
               + '  and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
      if (MainForm.UserLevel3 <> 'N') then begin
        SQLText := SQLText
               + '  and d.branchcode = ''' + MainForm.UserBranchCode + ''' ';
      end else begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText := SQLText
               + '     and d.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end;
      SQLText := SQLText
               + 'group by b.biz_style '
               + ') '
               + 'group by biz_style '
               + 'order by biz_style ';
      with dm1.OraQuery4, grdSummary do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          RowCount := 5;
        end else begin
          BeginUpdate;
          for i := 0 to RecordCount-1 do begin
            Floats[2, i] := FieldByName('commit_ea').AsCurrency;
            Floats[3, i] := FieldByName('commit_money').AsCurrency;
            Floats[4, i] := FieldByName('sellout_ea').AsCurrency + FieldByName('cashbuy_ea').AsCurrency;
            Floats[5, i] := FieldByName('sellout_money').AsCurrency + FieldByName('cashbuy_money').AsCurrency;
            Floats[6, i] := Floats[2, i] + Floats[4, i];
            Floats[7, i] := Floats[3, i] + Floats[5, i];
            Floats[8, i] := FieldByName('discount_money').AsCurrency;
            Floats[9, i] := FieldByName('sale_money').AsCurrency;
            Floats[10,i] := FieldByName('vat_vat_money').AsCurrency;
            Floats[11,i] := FieldByName('vat_money').AsCurrency;
            Floats[12,i] := FieldByName('buy_money').AsCurrency;
            if (Floats[9, i] = 0) or (Floats[12, i] = 0) then begin
              Cells[13, i] := '0';
            end else begin
              Cells[13, i] := FormatFloat('#,##0.00',((Floats[12, i] / Floats[9, i]) * 100));
            end;
            Floats[14,i] := FieldByName('buy_money').AsCurrency - FieldByName('buy_vat_money').AsCurrency;
            Floats[15,i] := FieldByName('buy_vat_money').AsCurrency;
            if (Floats[11, i] = 0) or (Floats[15, i] = 0) then begin
              Cells[16, i] := '0';
            end else begin
              Cells[16, i] := FormatFloat('#,##0.00',((Floats[16, i] / Floats[12, i]) * 100));
            end;
            Next;
          end;
          EndUpdate;

          for i := 2 to ColCount-1 do Floats[i, RowCount-1] := ColumnSum(i, 0, RowCount-2);
          if (Floats[9, RowCount-1] = 0) or (Floats[12, RowCount-1] = 0) then begin
            Cells[13, RowCount-1] := '0';
          end else begin
            Cells[13, RowCount-1] := FormatFloat('#,##0.00',((Floats[12, RowCount-1] / Floats[9, RowCount-1]) * 100));
          end;
          if (Floats[11, RowCount-1] = 0) or (Floats[15, RowCount-1] = 0) then begin
            Cells[16, RowCount-1] := '0';
          end else begin
            Cells[16, RowCount-1] := FormatFloat('#,##0.00',((Floats[16, RowCount-1] / Floats[12, RowCount-1]) * 100));
          end;
          FloatingFooter.Invalidate;
          Row := 4;
        end;
      end;
    end else begin
      RowCount := 3;
    end;
  end;
  grdMain.Row := 2;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM593.btnPreviewClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 13, iRow);
    iSumRow := Round(iRow div 23) + 1;
    SetLength(SummaryArray, 10, iSumRow);

    aPage := 0;
    sea1 := 0; sea3 := 0; sea := 0;
    smoney1 := 0; smoney3 := 0; smoney := 0;
    sdiscount := 0; sdcmoney := 0; sbuymoney := 0;
    srate := 0;
    aSummary := 0;
    for i := 1 to iRow do begin
      xSummaryCheck := 'N';
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i+1];
      StringArray[1, aIndex] := Cells[1, i+1];
      StringArray[2, aIndex] := Cells[2, i+1];
      StringArray[3, aIndex] := Cells[3, i+1];
      StringArray[4, aIndex] := Cells[4, i+1];
      StringArray[5, aIndex] := Cells[5, i+1];
      StringArray[6, aIndex] := Cells[6, i+1];
      StringArray[7, aIndex] := Cells[7, i+1];
      StringArray[8, aIndex] := Cells[8, i+1];
      StringArray[9, aIndex] := Cells[9, i+1];
      StringArray[10,aIndex] := Cells[10,i+1];
      StringArray[11,aIndex] := Cells[11,i+1];
      StringArray[12,aIndex] := Cells[12,i+1];

      sea1 := sea1 + Floats[3, i+1];
      sea3 := sea3 + Floats[5, i+1];
      sea := sea + Floats[7, i+1];
      smoney1 := smoney1 + Floats[4, i+1];
      smoney3 := smoney3 + Floats[6, i+1];
      smoney := smoney + Floats[8, i+1];
      sdiscount := sdiscount + Floats[9, i+1];
      sdcmoney := sdcmoney + Floats[10, i+1];
      sbuymoney := sbuymoney + Floats[11, i+1];
      srate := srate + Floats[12, i+1];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := sea1;
        SummaryArray[1, aSummary] := smoney1;
        SummaryArray[2, aSummary] := sea3;
        SummaryArray[3, aSummary] := smoney3;
        SummaryArray[4, aSummary] := sea;
        SummaryArray[5, aSummary] := smoney;
        SummaryArray[6, aSummary] := sdiscount;
        SummaryArray[7, aSummary] := sdcmoney;
        SummaryArray[8, aSummary] := sbuymoney;
        SummaryArray[9, aSummary] := srate;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sea1;
      SummaryArray[1, aSummary] := sea3;
      SummaryArray[2, aSummary] := sea;
      SummaryArray[3, aSummary] := smoney1;
      SummaryArray[4, aSummary] := smoney3;
      SummaryArray[5, aSummary] := smoney;
      SummaryArray[6, aSummary] := sdiscount;
      SummaryArray[7, aSummary] := sdcmoney;
      SummaryArray[8, aSummary] := sbuymoney;
      SummaryArray[9, aSummary] := srate;
    end;

    StringDS581.RangeEnd := reCount;
    StringDS581.RangeEndCount := iRow;
    Report581.ShowReport;
    //--Report581.PrepareReport();
    //--Report581.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM593.btnPrintClick(Sender: TObject);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 13, iRow);
    iSumRow := Round(iRow div 23) + 1;
    SetLength(SummaryArray, 10, iSumRow);

    aPage := 0;
    sea1 := 0; sea3 := 0; sea := 0;
    smoney1 := 0; smoney3 := 0; smoney := 0;
    sdiscount := 0; sdcmoney := 0; sbuymoney := 0;
    srate := 0;
    aSummary := 0;
    for i := 1 to iRow do begin
      xSummaryCheck := 'N';
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i+1];
      StringArray[1, aIndex] := Cells[1, i+1];
      StringArray[2, aIndex] := Cells[2, i+1];
      StringArray[3, aIndex] := Cells[3, i+1];
      StringArray[4, aIndex] := Cells[4, i+1];
      StringArray[5, aIndex] := Cells[5, i+1];
      StringArray[6, aIndex] := Cells[6, i+1];
      StringArray[7, aIndex] := Cells[7, i+1];
      StringArray[8, aIndex] := Cells[8, i+1];
      StringArray[9, aIndex] := Cells[9, i+1];
      StringArray[10,aIndex] := Cells[10,i+1];
      StringArray[11,aIndex] := Cells[11,i+1];
      StringArray[12,aIndex] := Cells[12,i+1];

      sea1 := sea1 + Floats[3, i+1];
      sea3 := sea3 + Floats[5, i+1];
      sea := sea + Floats[7, i+1];
      smoney1 := smoney1 + Floats[4, i+1];
      smoney3 := smoney3 + Floats[6, i+1];
      smoney := smoney + Floats[8, i+1];
      sdiscount := sdiscount + Floats[9, i+1];
      sdcmoney := sdcmoney + Floats[10, i+1];
      sbuymoney := sbuymoney + Floats[11, i+1];
      srate := srate + Floats[12, i+1];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := sea1;
        SummaryArray[1, aSummary] := smoney1;
        SummaryArray[2, aSummary] := sea3;
        SummaryArray[3, aSummary] := smoney3;
        SummaryArray[4, aSummary] := sea;
        SummaryArray[5, aSummary] := smoney;
        SummaryArray[6, aSummary] := sdiscount;
        SummaryArray[7, aSummary] := sdcmoney;
        SummaryArray[8, aSummary] := sbuymoney;
        SummaryArray[9, aSummary] := srate;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sea1;
      SummaryArray[1, aSummary] := sea3;
      SummaryArray[2, aSummary] := sea;
      SummaryArray[3, aSummary] := smoney1;
      SummaryArray[4, aSummary] := smoney3;
      SummaryArray[5, aSummary] := smoney;
      SummaryArray[6, aSummary] := sdiscount;
      SummaryArray[7, aSummary] := sdcmoney;
      SummaryArray[8, aSummary] := sbuymoney;
      SummaryArray[9, aSummary] := srate;
    end;

    StringDS581.RangeEnd := reCount;
    StringDS581.RangeEndCount := iRow;
    //--Report581.ShowReport;
    Report581.PrepareReport();
    Report581.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM593.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM593.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM593.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  for i := 0 to grdSummary.ColCount-1 do grdSummary.ColWidths[i] := grdMain.ColWidths[i];
  with grdSummary do begin
    MergeCells(0, 0, 1, 5);
    Cells[1, 0] := '특판매출';
    Cells[1, 1] := '내부거래';
    Cells[1, 2] := '인 터 넷';
    Cells[1, 3] := '영 업 외';
    Cells[1, 4] := '합  계';
  end;

  with grdMain do begin
    for i := 0 to 1 do MergeCells(i, 0, 1, 2);
    MergeCells(2, 0, 2, 1);
    MergeCells(4, 0, 2, 1);
    MergeCells(6, 0, 2, 1);
    for i := 2 to 7 do begin
      if i mod 2 = 0 then Cells[i, 1] := '수량';
      if i mod 2 = 1 then Cells[i, 1] := '금액';
    end;
    for i := 8 to 16 do MergeCells(i, 0, 1, 2);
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
  end else begin
    cmbbxKind3.Visible := True;
    cmbbxKind3.Enabled := True;
  end;

  FFlag := False;
end;

procedure TBM593.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM593.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM593.grdMainColumnSize(Sender: TObject; ACol: Integer;
  var Allow: Boolean);
var
  i : integer;
begin
  for i := 0 to grdSummary.ColCount-1 do grdSummary.ColWidths[i] := grdMain.ColWidths[i];
end;

procedure TBM593.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow in [0, 1] then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..12, 14, 15]) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [0, 1, 13, 16]) then HAlign := taCenter;
end;

procedure TBM593.grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ACol in [2..12, 14, 15] then HAlign := taRightJustify;
  if ACol in [0, 1, 13, 16] then HAlign := taCenter;
end;

procedure TBM593.Report581GetValue(const VarName: string; var Value: Variant);
begin
  {
  if CompareText(VarName, 'kind0') = 0 then  Value := '조    건 : ' + cmbbxBranch.Text + '  ( ' + cmbbxKind2.Text + ' )';
  if CompareText(VarName, 'kind1') = 0 then  Value := '매입처명 : ' + edtFindText.Text;
  if CompareText(VarName, 'kind2') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS581.RecNo];
  if CompareText(VarName, 'name') = 0 then Value := StringArray[1][StringDS581.RecNo];
  if CompareText(VarName, 'code') = 0 then Value := StringArray[2][StringDS581.RecNo];
  if CompareText(VarName, 'ea1') = 0 then Value := StringArray[3][StringDS581.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[4][StringDS581.RecNo];
  if CompareText(VarName, 'ea3') = 0 then Value := StringArray[5][StringDS581.RecNo];
  if CompareText(VarName, 'money3') = 0 then Value := StringArray[6][StringDS581.RecNo];
  if CompareText(VarName, 'ea') = 0 then Value := StringArray[7][StringDS581.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[8][StringDS581.RecNo];
  if CompareText(VarName, 'discount') = 0 then Value := StringArray[9][StringDS581.RecNo];
  if CompareText(VarName, 'dcmoney') = 0 then Value := StringArray[10][StringDS581.RecNo];
  if CompareText(VarName, 'buymoney') = 0 then Value := StringArray[11][StringDS581.RecNo];
  if CompareText(VarName, 'rate') = 0 then Value := StringArray[12][StringDS581.RecNo];

  if CompareText(VarName, 'sea1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'sea3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'smoney3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'sea') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[4][aPage]));
  if CompareText(VarName, 'smoney') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[5][aPage]));
  if CompareText(VarName, 'sdiscount') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[6][aPage]));
  if CompareText(VarName, 'sdcmoney') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[7][aPage]));
  if CompareText(VarName, 'sbuymoney') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[8][aPage]));
  if CompareText(VarName, 'srate') = 0 then begin
    if SummaryArray[8][aPage] = 0 then begin
      Value := '0';
    end else begin
      Value := Format('%3.0f',[(SummaryArray[8][aPage] / SummaryArray[7][aPage]) * 100]);
    end;
    Inc(aPage);
  end;
  }
end;

end.
