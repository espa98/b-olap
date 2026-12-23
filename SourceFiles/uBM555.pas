unit uBM555;

interface

uses
  GUnit,tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass;

type
  TBM555 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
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
    cmbbxBranch: TComboBox;
    dtpToDate: TDateTimePicker;
    Label2: TLabel;
    Report555: TfrxReport;
    StringDS555: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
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
    procedure Report555GetValue(const VarName: string; var Value: Variant);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    sum_money1, sum_money2, sum_money3, sum_money4 : Currency;
    sum_cash, sum_card, sum_coupon, sum_exchange, sum_mileage : Currency;
  public
    { Public declarations }
  end;

var
  BM555: TBM555;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM555.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..14] then Format.Format := '#,##0';
end;

procedure TBM555.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..14] then ExportCellAsString := False;
end;

procedure TBM555.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM555.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM555.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  SQLText := 'select sale_date, '
           + '  sum(sale_money) as sale_money, '
           + '  sum(dc_money) as dc_money, '
           + '  sum(receive_money) as receive_money, '
           + '  sum(cash_money - cash_repay-return_money) as cash_money, '
           + '  sum(card_money - card_repay + easypay_money - easypay_repay) as card_money, '
           + '  sum(coupon_money - coupon_repay) as coupon_money, '
           + '  sum(exchange_money - exchange_repay) as exchange_money, '
           + '  sum(mileage_money - mileage_repay) as mileage_money, '
           + '  sum(coupon1_money - coupon1_repay) as coupon1_money, '
           + '  sum(coupon2_money - coupon2_repay) as coupon2_money '
           + 'from (select * from sale union all select * from tsale) '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + 'group by sale_date '
           + 'order by sale_date ';
  with dm1.OraQuery1, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0,  i+1] := Copy(fieldbyname('sale_date').asstring,1,4) + '-'
                        + Copy(fieldbyname('sale_date').asstring,5,2) + '-'
                        + Copy(fieldbyname('sale_date').asstring,7,2);
        Floats[1, i+1] := fieldbyname('sale_money').AsCurrency;
        Floats[2, i+1] := fieldbyname('sale_money').AsCurrency
                        - fieldbyname('dc_money').AsCurrency;
        Floats[3, i+1] := fieldbyname('dc_money').AsCurrency;
        Floats[4, i+1] := fieldbyname('cash_money').AsCurrency;
        Floats[5, i+1] := fieldbyname('card_money').AsCurrency;
        Floats[6, i+1] := fieldbyname('coupon_money').AsCurrency;
        Floats[7, i+1] := fieldbyname('exchange_money').AsCurrency;
        Floats[8, i+1] := fieldbyname('mileage_money').AsCurrency;
        Floats[9, i+1] := fieldbyname('coupon1_money').AsCurrency;
        Floats[10,i+1] := fieldbyname('coupon2_money').AsCurrency;
        //--Point
        {
        ssql := 'select sum(lay) lay_money from accumulation '
              + ' where branchcode = ''' + branchcode[cmbbx_branchchoose.itemindex] + ''' '
              + '   and pos_no = ''' + fieldbyname('pos_no').asstring + ''' '
              + '   and write_date = ''' + formatdatetime('yyyymmdd', dtpkr_saledate1.date) + ''' '
              + '   and save_or_use = ''0'' ';
        dm1.OraQuery2.data := dm1.ScktConnect.AppServer.ddbook_select1(ssql);
        if dm1.OraQuery2.recordcount = 0 then
          Floats[8, i] := 0
        else begin
          Floats[8, i] := dm1.OraQuery2.fieldbyname('lay_money').AsCurrency;
        end;
        }
        {
        Floats[9, i+1] := fieldbyname('cash_repay').AsCurrency;
        Floats[10,i+1] := fieldbyname('card_repay').AsCurrency;
        Floats[11,i+1] := fieldbyname('coupon_repay').AsCurrency;
        Floats[12,i+1] := fieldbyname('exchange_repay').AsCurrency;
        Floats[13,i+1] := fieldbyname('mileage_repay').AsCurrency;
        Floats[14,i+1] := fieldbyname('return_money').AsCurrency;
        }
        Next;
      end;
      EndUpdate;
      Cells[0, RowCount-1] := '합계';
      for i := 1 to 14 do begin
        Floats[i, RowCount-1] := ColumnSum(i, 2, RowCount-2);
      end;
      FloatingFooter.Invalidate();
      Row := 2;
      SetFocus;
    end else begin
      Screen.Cursor := crDefault;
      RowCount := 4;
      Application.MessageBox('자료가 없습니다.', ddinformation, mb_ok);
      dtpFromDate.SetFocus;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM555.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  sum_money1 := 0; sum_money2 := 0;
  sum_money3 := 0; sum_money4 := 0;
  sum_cash := 0; sum_card := 0; sum_coupon := 0;
  sum_exchange := 0; sum_mileage := 0;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 11, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i+1];
      StringArray[1, aIndex] := Cells[1, i+1];
      StringArray[2, aIndex] := Cells[2, i+1];
      StringArray[3, aIndex] := Cells[3, i+1];
      if Floats[1, i+1] >= 0 then begin
        StringArray[4, aIndex] := '';
        StringArray[5, aIndex] := Cells[4, i+1];
        StringArray[6, aIndex] := Cells[5, i+1];
        StringArray[7, aIndex] := Cells[6, i+1];
        StringArray[8, aIndex] := Cells[7, i+1];
        StringArray[9, aIndex] := Cells[8, i+1];
      end else begin
        StringArray[4, aIndex] := '환불';
        StringArray[5, aIndex] := Cells[9, i+1];
        StringArray[6, aIndex] := Cells[10,i+1];
        StringArray[7, aIndex] := Cells[11,i+1];
        StringArray[8, aIndex] := Cells[12,i+1];
        StringArray[9, aIndex] := Cells[13,i+1];
      end;
      StringArray[10,aIndex] := Cells[14, i+1];

      sum_money1 := sum_money1 + Floats[1, i+1];
      sum_money2 := sum_money2 + Floats[2, i+1];
      sum_money3 := sum_money3 + Floats[3, i+1];
      sum_cash := sum_cash + Floats[4, i+1] + Floats[9, i+1];
      sum_card := sum_card + Floats[5, i+1] + Floats[10, i+1];
      sum_coupon := sum_coupon + Floats[6, i+1] + Floats[11, i+1];
      sum_exchange := sum_exchange + Floats[7, i+1] + Floats[12, i+1];
      sum_mileage := sum_mileage + Floats[8, i+1] + Floats[13, i+1];
      sum_money4 := sum_money4 + Floats[14, i+1];
    end;

    StringDS555.RangeEnd := reCount;
    StringDS555.RangeEndCount := iRow;
    Report555.ShowReport;
    //--Report555.PrepareReport();
    //--Report555.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM555.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM555.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM555.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    for i := 0 to 3 do MergeCells(i, 0, 1, 2);
    MergeCells(4, 0, 7, 1);
    Cells[4, 1] := '현금';
    Cells[5, 1] := '카드';
    Cells[6, 1] := '상품권';
    Cells[7, 1] := '교환권';
    Cells[8, 1] := '마일리지';
    Cells[9, 1] := '기프트사용';
    Cells[10,1] := '모바일상품권';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM555.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM555.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  cmbbxBranch.SetFocus;
end;

procedure TBM555.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..14]) then HAlign := taRightJustify;
end;

procedure TBM555.Report555GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind') = 0 then  Value := '조회기간 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branch') = 0 then  Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'dates') = 0 then Value := StringArray[0][StringDS555.RecNo];
  if CompareText(VarName, 'salemoney') = 0 then Value := StringArray[1][StringDS555.RecNo];
  if CompareText(VarName, 'discount') = 0 then Value := StringArray[2][StringDS555.RecNo];
  if CompareText(VarName, 'dcmoney') = 0 then Value := StringArray[3][StringDS555.RecNo];
  if CompareText(VarName, 'gubun') = 0 then Value := StringArray[4][StringDS555.RecNo];
  if CompareText(VarName, 'cash') = 0 then Value := StringArray[5][StringDS555.RecNo];
  if CompareText(VarName, 'card') = 0 then Value := StringArray[6][StringDS555.RecNo];
  if CompareText(VarName, 'coupon') = 0 then Value := StringArray[7][StringDS555.RecNo];
  if CompareText(VarName, 'exchange') = 0 then Value := StringArray[8][StringDS555.RecNo];
  if CompareText(VarName, 'mileage') = 0 then Value := StringArray[9][StringDS555.RecNo];
  if CompareText(VarName, 'returnmoney') = 0 then Value := StringArray[10][StringDS555.RecNo];

  if CompareText(VarName, 'sum1') = 0 then Value := Add_Comma(CurrToStr(sum_money1));
  if CompareText(VarName, 'sum2') = 0 then Value := Add_Comma(CurrToStr(sum_money2));
  if CompareText(VarName, 'sum3') = 0 then Value := Add_Comma(CurrToStr(sum_money3));
  if CompareText(VarName, 'cashsum') = 0 then Value := Add_Comma(CurrToStr(sum_cash));
  if CompareText(VarName, 'cardsum') = 0 then Value := Add_Comma(CurrToStr(sum_card));
  if CompareText(VarName, 'couponsum') = 0 then Value := Add_Comma(CurrToStr(sum_coupon));
  if CompareText(VarName, 'exchangesum') = 0 then Value := Add_Comma(CurrToStr(sum_exchange));
  if CompareText(VarName, 'mileagesum') = 0 then Value := Add_Comma(CurrToStr(sum_mileage));
  if CompareText(VarName, 'sum4') = 0 then Value := Add_Comma(CurrToStr(sum_money4));
end;

end.
