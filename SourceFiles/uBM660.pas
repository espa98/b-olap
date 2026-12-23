unit uBM660;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, System.DateUtils,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids,
  AdvObj, BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel, frxClass,
  Vcl.Samples.Spin;

type
  TBM660 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    DetailPanel: TLMDSimplePanel;
    Label44: TLabel;
    Label34: TLabel;
    edtFindBizName: TEdit;
    grdDetail: TAdvStringGrid;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    cmbbxBranch: TComboBox;
    Label3: TLabel;
    cmbbxKind: TComboBox;
    edtSpinYear: TSpinEdit;
    Label7: TLabel;
    cmbbxMonth: TComboBox;
    Label9: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
      GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdDetailClickSort(Sender: TObject; ACol: Integer);
    procedure grdDetailGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray: array of array of string;
    SummaryArray: array of array of Currency;
    sum_ea, sum_money, tot_ea, tot_money: Currency;
    aPage: Integer;
  public
    { Public declarations }
  end;

var
  BM660: TBM660;
  SQLText: string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1, uPubFind1;

procedure TBM660.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [5..40] then Format.Format := '#,##0';
end;

procedure TBM660.AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
  GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..4] then ExportCellAsString := True;
  if GridCol in [5..40] then ExportCellAsString := False;
end;

procedure TBM660.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM660.btnExcelClick(Sender: TObject);
begin
  if grdDetail.Cells[1, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdDetail, AdvGridExcelIO1, '상품별/일자별 판매현황');
  grdDetail.SetFocus;
end;

procedure TBM660.btnFindClick(Sender: TObject);
var
  i, m : integer;
begin
  SQLText := 'select max(substr(sale_date,7,2)) as month_max '
           + 'from (select * from salede union all select * from tsalede) '
           + 'where sale_date like ''' + edtSpinYear.Text + cmbbxMonth.Text + '%'' ';
  with dm1.OraQuery3, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if (RecordCount <> 0) and (FieldByName('month_max').AsString <> '') then begin
      m := FieldByName('month_max').AsInteger;
      for i := 0 to m-1 do begin
        AddColumn;
        Cells[i+8, 0] := IntToStr(i+1) + '일';
        ColWidths[i+8] := 65;
      end;
    end;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail);
  try
    SQLText := 'select b.name as bizname, p.name as pubname, g.barcode, g.name as goodsname, s.dc_price, s.buy_rate, '
             + '   sum(s.sale_ea01) as sale_ea01, sum(s.sale_ea02) as sale_ea02, sum(s.sale_ea03) as sale_ea03, '
             + '   sum(s.sale_ea04) as sale_ea04, sum(s.sale_ea05) as sale_ea05, sum(s.sale_ea06) as sale_ea06, '
             + '   sum(s.sale_ea07) as sale_ea07, sum(s.sale_ea08) as sale_ea08, sum(s.sale_ea09) as sale_ea09, '
             + '   sum(s.sale_ea10) as sale_ea10, sum(s.sale_ea11) as sale_ea11, sum(s.sale_ea12) as sale_ea12, '
             + '   sum(s.sale_ea13) as sale_ea13, sum(s.sale_ea14) as sale_ea14, sum(s.sale_ea15) as sale_ea15, '
             + '   sum(s.sale_ea16) as sale_ea16, sum(s.sale_ea17) as sale_ea17, sum(s.sale_ea18) as sale_ea18, '
             + '   sum(s.sale_ea19) as sale_ea19, sum(s.sale_ea20) as sale_ea20, sum(s.sale_ea21) as sale_ea21, '
             + '   sum(s.sale_ea22) as sale_ea22, sum(s.sale_ea23) as sale_ea23, sum(s.sale_ea24) as sale_ea24, '
             + '   sum(s.sale_ea25) as sale_ea25, sum(s.sale_ea26) as sale_ea26, sum(s.sale_ea27) as sale_ea27, '
             + '   sum(s.sale_ea28) as sale_ea28, sum(s.sale_ea29) as sale_ea29, sum(s.sale_ea30) as sale_ea30, '
             + '   sum(s.sale_ea31) as sale_ea31 '
             + 'from goods g, pub p, biz b, '
             + '  (select branchcode, goodscode, bizcode, dc_price, buy_rate, '
             + '     decode(substr(sale_date,7,2), ''01'', ea, 0) as sale_ea01, '
             + '     decode(substr(sale_date,7,2), ''02'', ea, 0) as sale_ea02, '
             + '     decode(substr(sale_date,7,2), ''03'', ea, 0) as sale_ea03, '
             + '     decode(substr(sale_date,7,2), ''04'', ea, 0) as sale_ea04, '
             + '     decode(substr(sale_date,7,2), ''05'', ea, 0) as sale_ea05, '
             + '     decode(substr(sale_date,7,2), ''06'', ea, 0) as sale_ea06, '
             + '     decode(substr(sale_date,7,2), ''07'', ea, 0) as sale_ea07, '
             + '     decode(substr(sale_date,7,2), ''08'', ea, 0) as sale_ea08, '
             + '     decode(substr(sale_date,7,2), ''09'', ea, 0) as sale_ea09, '
             + '     decode(substr(sale_date,7,2), ''10'', ea, 0) as sale_ea10, '
             + '     decode(substr(sale_date,7,2), ''11'', ea, 0) as sale_ea11, '
             + '     decode(substr(sale_date,7,2), ''12'', ea, 0) as sale_ea12, '
             + '     decode(substr(sale_date,7,2), ''13'', ea, 0) as sale_ea13, '
             + '     decode(substr(sale_date,7,2), ''14'', ea, 0) as sale_ea14, '
             + '     decode(substr(sale_date,7,2), ''15'', ea, 0) as sale_ea15, '
             + '     decode(substr(sale_date,7,2), ''16'', ea, 0) as sale_ea16, '
             + '     decode(substr(sale_date,7,2), ''17'', ea, 0) as sale_ea17, '
             + '     decode(substr(sale_date,7,2), ''18'', ea, 0) as sale_ea18, '
             + '     decode(substr(sale_date,7,2), ''19'', ea, 0) as sale_ea19, '
             + '     decode(substr(sale_date,7,2), ''20'', ea, 0) as sale_ea20, '
             + '     decode(substr(sale_date,7,2), ''21'', ea, 0) as sale_ea21, '
             + '     decode(substr(sale_date,7,2), ''22'', ea, 0) as sale_ea22, '
             + '     decode(substr(sale_date,7,2), ''23'', ea, 0) as sale_ea23, '
             + '     decode(substr(sale_date,7,2), ''24'', ea, 0) as sale_ea24, '
             + '     decode(substr(sale_date,7,2), ''25'', ea, 0) as sale_ea25, '
             + '     decode(substr(sale_date,7,2), ''26'', ea, 0) as sale_ea26, '
             + '     decode(substr(sale_date,7,2), ''27'', ea, 0) as sale_ea27, '
             + '     decode(substr(sale_date,7,2), ''28'', ea, 0) as sale_ea28, '
             + '     decode(substr(sale_date,7,2), ''29'', ea, 0) as sale_ea29, '
             + '     decode(substr(sale_date,7,2), ''30'', ea, 0) as sale_ea30, '
             + '     decode(substr(sale_date,7,2), ''31'', ea, 0) as sale_ea31 '
             + '   from (select * from salede union all select * from tsalede) '
             + '   where salediv_flag in (''1'',''2'') '
             + '     and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '     and sale_date like ''' + edtSpinYear.Text + cmbbxMonth.Text + '%'' '
             + '  ) s '
             + 'where s.goodscode = g.goodscode '
             + '  and g.pubcode = p.pubcode '
             + '  and s.bizcode = b.bizcode '
             + '  and b.name like ''%' + edtFindBizName.Text + '%'' '
             + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' '
             + '  and g.book_or_not <> ''1'' '
             + 'group by b.name, p.name, g.barcode, g.name, s.dc_price, s.buy_rate '
             + 'order by bizname, pubname, goodsname, s.dc_price, s.buy_rate ';
    with dm1.OraQuery8, grdDetail do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount + 2;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('bizname').AsString;
          Cells[2, i] := FieldByName('pubname').AsString;
          Cells[3, i] := FieldByName('barcode').AsString;
          Cells[4, i] := FieldByName('goodsname').AsString;
          Floats[5,i] := FieldByName('dc_price').AsCurrency;
          Floats[6,i] := FieldByName('buy_rate').AsCurrency;
          Floats[7,i] := 0;

          Floats[8, i] := FieldByName('sale_ea01').AsCurrency;
          Floats[9, i] := FieldByName('sale_ea02').AsCurrency;
          Floats[10,i] := FieldByName('sale_ea03').AsCurrency;
          Floats[11,i] := FieldByName('sale_ea04').AsCurrency;
          Floats[12,i] := FieldByName('sale_ea05').AsCurrency;
          Floats[13,i] := FieldByName('sale_ea06').AsCurrency;
          Floats[14,i] := FieldByName('sale_ea07').AsCurrency;
          Floats[15,i] := FieldByName('sale_ea08').AsCurrency;
          Floats[16,i] := FieldByName('sale_ea09').AsCurrency;
          Floats[17,i] := FieldByName('sale_ea10').AsCurrency;
          Floats[18,i] := FieldByName('sale_ea11').AsCurrency;
          Floats[19,i] := FieldByName('sale_ea12').AsCurrency;
          Floats[20,i] := FieldByName('sale_ea13').AsCurrency;
          Floats[21,i] := FieldByName('sale_ea14').AsCurrency;
          Floats[22,i] := FieldByName('sale_ea15').AsCurrency;
          Floats[23,i] := FieldByName('sale_ea16').AsCurrency;
          Floats[24,i] := FieldByName('sale_ea17').AsCurrency;
          Floats[25,i] := FieldByName('sale_ea18').AsCurrency;
          Floats[26,i] := FieldByName('sale_ea19').AsCurrency;
          Floats[27,i] := FieldByName('sale_ea20').AsCurrency;
          Floats[28,i] := FieldByName('sale_ea21').AsCurrency;
          Floats[29,i] := FieldByName('sale_ea22').AsCurrency;
          Floats[30,i] := FieldByName('sale_ea23').AsCurrency;
          Floats[31,i] := FieldByName('sale_ea24').AsCurrency;
          Floats[32,i] := FieldByName('sale_ea25').AsCurrency;
          Floats[33,i] := FieldByName('sale_ea26').AsCurrency;
          Floats[34,i] := FieldByName('sale_ea27').AsCurrency;
          Floats[35,i] := FieldByName('sale_ea28').AsCurrency;
          Floats[36,i] := FieldByName('sale_ea29').AsCurrency;
          Floats[37,i] := FieldByName('sale_ea30').AsCurrency;
          Floats[38,i] := FieldByName('sale_ea31').AsCurrency;

          Floats[7, i] := RowSum(i, 7, ColCount-1);
          Next;
        end;
        EndUpdate;
        Cells[0,  RowCount-1] := '';
        Cells[3,  RowCount-1] := '합   계';
        for i := 7 to ColCount-1 do Floats[i, RowCount-1] := ColumnSum(i, 1, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdDetail.Row := 1;
    grdDetail.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM660.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM660.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM660.FormCreate(Sender: TObject);
var
  i, nIndex: Integer;
begin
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
    cmbbxKind.ItemIndex := 4;
  end;
end;

procedure TBM660.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5: btnFindClick(Self);
  end;
end;

procedure TBM660.FormShow(Sender: TObject);
begin
  edtSpinYear.Text := FormatDateTime('yyyy', Now());
  cmbbxMonth.ItemIndex := StrToInt(Copy(FormatDateTime('yyyymmdd',Now()),5,2))-1;
  cmbbxMonth.SetFocus;
end;

procedure TBM660.grdDetailClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdDetail do begin
    SortSettings.Column := ACol;
    QSort;
    AutoNumberCol(0);
  end;
end;

procedure TBM660.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3, 6]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 7..38]) then HAlign := taRightJustify;
end;

procedure TBM660.grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 0) and (ACol = 7) then AFont.Style := [fsBold];
end;

procedure TBM660.grdDetailGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    1..4  : AStyle := ssAlphabetic;
    5..38 : AStyle := ssFinancial;
  end;
end;

end.
