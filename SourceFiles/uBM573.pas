unit uBM573;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel;

type
  TBM573 = class(TForm)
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
    dtpToDate: TDateTimePicker;
    Label2: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    cmbbxKind3: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainIsFixedCell(Sender: TObject; ARow, ACol: Integer;
      var IsFixed: Boolean);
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
  BM573: TBM573;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM573.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..16] then Format.Format := '#,##0';
end;

procedure TBM573.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol = 0 then ExportCellAsString := True;
  if GridCol in [1..16] then ExportCellAsString := False;
end;

procedure TBM573.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM573.btnExcelClick(Sender: TObject);
begin
   if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM573.btnFindClick(Sender: TObject);
var
  xBranchCode, xFromDate, xToDate : string;
  xBranchString : string;
  i, j, k,  n, BranchCnt : integer;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;

  grdMain.BeginUpdate;
  SQLText := 'select br.branchcode, br.name, br.NickName '
           + 'from (select distinct branchcode '
           + '      from (select * from sale union all select * from tsale) '
           + '      where cancel_flag = ''0'' '
           + '        and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxKind3.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
    end;
  end;
  SQLText := SQLText
           + '     ) s, branch br '
           + 'where s.branchcode = br.branchcode '
           + 'order by br.branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    BranchCnt := RecordCount;
    grdMain.ColCount := (RecordCount * 2) + 3;
    xBranchString := '';
    for i := 1 to RecordCount do begin
      if Length(xBranchString) = 0 then begin
        xBranchString := xBranchString + '''' + FieldByName('Branchcode').AsString + '''';
      end else begin
        xBranchString := xBranchString + ',''' + FieldByName('Branchcode').AsString + '''';
      end;
      grdMain.Cells[i*2+1, 0] := FieldByName('NickName').AsString;
      Next;
    end;
    //--showmessage(xBranchString);
    grdMain.MergeCells(0, 0, 1, 2);
    grdMain.Cells[1, 0] := '합  계';
    grdMain.MergeCells(1, 0, 2, 1);
    grdMain.Cells[1, 1] := '도서';
    grdMain.ColWidths[1] := 120;
    grdMain.Cells[2, 1] := '도서외';
    grdMain.ColWidths[2] := 120;
    for i := 1 to RecordCount do begin
      grdMain.MergeCells(i*2+1, 0, 2, 1);
      grdMain.Cells[i*2+1, 1] := '도서';
      grdMain.ColWidths[i*2+1] := 110;
      grdMain.Cells[i*2+2, 1] := '도서외';
      grdMain.ColWidths[i*2+2] := 110;
      Next;
    end;

    for i := 5 to grdMain.RowCount-2 do begin
     for j := 1 to grdMain.ColCount-1 do begin
       if (j mod 2) = 1 then grdMain.MergeCells(j, i, 2, 1);
     end;
    end;
  end;

  for i := 1 to grdMain.ColCount-1 do begin
    for j := 2 to grdMain.RowCount-1 do grdMain.Floats[i, j] := 0;
  end;
  grdMain.EndUpdate;

  SQLText := 'select branchcode, sum(sale_count) as sale_count, '
           + '  sum(sale_money) as sale_money, sum(dc_money) as dc_money, '
           + '  sum(cash_count) as cash_count, sum(cash_money) as cash_money, '

           + '  sum(card_count) as card_count, sum(card_money) as card_money, '
           + '  sum(easypay_count) as easypay_count, sum(easypay_money) as easypay_money, '

           + '  sum(coupon_count) as coupon_count, sum(coupon_money) as coupon_money, '

           + '  sum(exchange_count) as exchange_count, sum(exchangerepay_count) as exchangerepay_count, '
           + '  sum(exchange_money) As exchange_money, sum(exchange_repay) As exchange_repay, '
           + '  sum(exchange2_count) as exchange2_count, sum(exchangerepay2_count) as exchangerepay2_count, '
           + '  sum(exchange2_money) As exchange2_money, sum(exchange2_repay) As exchange2_repay, '

           + '  sum(mileage_count) as mileage_count, sum(mileagerepay_count) as mileagerepay_count, '
           + '  sum(mileage_money) As mileage_money, sum(mileage_repay) As mileage_repay, '

           + '  sum(coupon1_count) as coupon1_count, sum(coupon1_money) as coupon1_money, '
           + '  sum(coupon2_count) as coupon2_count, sum(coupon2_money) as coupon2_money, '
           + '  sum(coupon3_count) as coupon3_count, sum(coupon3_money) as coupon3_money, '
           + '  sum(coupon4_count) as coupon4_count, sum(coupon4_money) as coupon4_money, '
           + '  sum(coupon5_count) as coupon5_count, sum(coupon5_money) as coupon5_money, '

           + '  sum(credit_count) as credit_count, sum(credit_money) As credit_money, '
           + '  sum(dc_count) As dc_count, sum(discount_money) As discount_money '
           + 'from (select branchcode, count(salecode) as sale_count, '
           + '         sum(sale_money) As sale_money, sum(dc_money) as dc_money, '
           + '         count(decode(cash_money,0,null,cash_money)) as cash_count, '
           + '         sum(cash_money - cash_repay - return_money) as cash_money, '

           + '         count(decode(card_money,0,null,card_money)) as card_count, '
           + '         sum(card_money - card_repay) As card_money, '
           + '         count(decode(easypay_money,0,null,easypay_money)) as easypay_count, '
           + '         sum(easypay_money - easypay_repay) As easypay_money, '

           + '         count(decode(coupon_money,0,null,coupon_money)) as coupon_count, '
           + '         sum(coupon_money - coupon_repay) As coupon_money, '

           + '         count(decode(exchange_money,0,null,exchange_money)) as exchange_count, '
           + '         count(decode(exchange_repay,0,null,exchange_repay)) as exchangerepay_count, '
           + '         sum(exchange_money) As exchange_money, sum(exchange_repay) as exchange_repay, '

           + '         count(decode(exchange2_money,0,null,exchange2_money)) as exchange2_count, '
           + '         count(decode(exchange2_repay,0,null,exchange2_repay)) as exchangerepay2_count, '
           + '         sum(exchange2_money) As exchange2_money, sum(exchange2_repay) as exchange2_repay, '

           + '         count(decode(mileage_money,0,null,mileage_money)) as mileage_count, '
           + '         count(decode(mileage_repay,0,null,mileage_repay)) as mileagerepay_count, '
           + '         sum(mileage_money) As mileage_money, sum(mileage_repay) as mileage_repay, '

           + '         count(decode(coupon1_money,0,null,coupon1_money)) as coupon1_count, '
           + '         sum(coupon1_money - coupon1_repay) As coupon1_money, '
           + '         count(decode(coupon2_money,0,null,coupon2_money)) as coupon2_count, '
           + '         sum(coupon2_money - coupon2_repay) As coupon2_money, '
           + '         count(decode(coupon3_money,0,null,coupon3_money)) as coupon3_count, '
           + '         sum(coupon3_money - coupon3_repay) As coupon3_money, '
           + '         count(decode(coupon4_money,0,null,coupon4_money)) as coupon4_count, '
           + '         sum(coupon4_money - coupon4_repay) As coupon4_money, '
           + '         count(decode(coupon5_money,0,null,coupon5_money)) as coupon5_count, '
           + '         sum(coupon5_money - coupon5_repay) As coupon5_money, '

           + '         count(decode(credit_money,0,null,credit_money)) as credit_count, '
           + '         sum(credit_money) As credit_money, '
           + '         count(decode(sale_money-dc_money,0,null,sale_money-dc_money)) As dc_count, '
           + '         sum(sale_money - dc_money) As discount_money '
           + '      from (select * from sale union all select * from tsale) '
           + '      where sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and cancel_flag = ''0'' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxKind3.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
    end;
  end;
  SQLText := SQLText
           + '      group by branchcode) '
           + 'group by branchcode '
           + 'order by branchcode ';
  with dm1.OraQuery1, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Screen.Cursor := crDefault;
      Exit;
    end;
    BeginUpdate;
    K := 1;
    for i := 1 to RecordCount do begin
      K := K + 2;
      //==Floats[K, 2] := Floats[K, 2] + FieldByName('sale_money').AsCurrency;
      //==Floats[K, 3] := Floats[K, 3] + FieldByName('discount_money').AsCurrency;
      //==Floats[K, 4] := Floats[K, 4] + FieldByName('dc_money').AsCurrency;
      Floats[K, 5] := Floats[K, 5] + FieldByName('cash_money').AsCurrency;
      Floats[K, 6] := Floats[K, 6] + FieldByName('card_money').AsCurrency;
      Floats[K, 7] := Floats[K, 7] + FieldByName('coupon_money').AsCurrency;
      Floats[K, 8] := Floats[K, 8] + FieldByName('coupon4_money').AsCurrency;
      Floats[K, 9] := Floats[K, 9] + FieldByName('coupon5_money').AsCurrency;

      Floats[K,11] := Floats[K,11] + FieldByName('exchange_money').AsCurrency;
      Floats[K,12] := Floats[K,12] + FieldByName('exchange_repay').AsCurrency;
      Floats[K,10] := Floats[K,11] - Floats[K,12];

      Floats[K,14] := Floats[K,14] + FieldByName('exchange2_money').AsCurrency;
      Floats[K,15] := Floats[K,15] + FieldByName('exchange2_repay').AsCurrency;
      Floats[K,13] := Floats[K,14] - Floats[K,15];

      Floats[K,17] := Floats[K,17] + FieldByName('mileage_money').AsCurrency;
      Floats[K,18] := Floats[K,18] + FieldByName('mileage_repay').AsCurrency;
      Floats[K,16] := Floats[K,17] - Floats[K,18];

      Floats[K,19] := Floats[K,19] + FieldByName('coupon1_money').AsCurrency;
      Floats[K,20] := Floats[K,20] + FieldByName('easypay_money').AsCurrency;
      Floats[K,21] := Floats[K,21] + FieldByName('coupon2_money').AsCurrency;
      Floats[K,22] := Floats[K,22] + FieldByName('credit_money').AsCurrency;
      Next;
    end;
    EndUpdate;
  end;

  SQLText := 'select branchcode, '
           + '  sum(sale_money1) as sale_money1, '
           + '  sum(sale_money2+sale_money3+sale_money4+sale_money5) as sale_money2, '
           + '  sum(dc_money1) as dc_money1, '
           + '  sum(dc_money2+dc_money3+dc_money4+dc_money5) as dc_money2 '
           + 'from '
           + ' (select s.branchcode, '
           + '    decode(g.book_or_not, ''1'', s.price*s.ea, 0) as sale_money1, '
           + '    decode(g.book_or_not, ''2'', s.price*s.ea, 0) as sale_money2, '
           + '    decode(g.book_or_not, ''3'', s.price*s.ea, 0) as sale_money3, '
           + '    decode(g.book_or_not, ''4'', s.price*s.ea, 0) as sale_money4, '
           + '    decode(g.book_or_not, ''5'', s.price*s.ea, 0) as sale_money5, '
           + '    decode(g.book_or_not, ''1'', s.dc_price*s.ea, 0) as dc_money1, '
           + '    decode(g.book_or_not, ''2'', s.dc_price*s.ea, 0) as dc_money2, '
           + '    decode(g.book_or_not, ''3'', s.dc_price*s.ea, 0) as dc_money3, '
           + '    decode(g.book_or_not, ''4'', s.dc_price*s.ea, 0) as dc_money4, '
           + '    decode(g.book_or_not, ''5'', s.dc_price*s.ea, 0) as dc_money5 '
           + '  from (select * from salede union all select * from tsalede) s, goods g '
           + '  where s.salediv_flag in (''1'',''2'') '
           + '    and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and s.goodscode = g.goodscode ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '    and s.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxKind3.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '    and s.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
    end;
  end;
  SQLText := SQLText
           + ' ) '
           + 'group by branchcode '
           + 'order by branchcode ';
  with dm1.OraQuery1, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Screen.Cursor := crDefault;
      Exit;
    end;
    BeginUpdate;
    K := 1;
    for i := 1 to RecordCount do begin
      K := K + 2;
      Floats[K, 2] := Floats[K, 2] + FieldByName('sale_money1').AsCurrency;
      Floats[K+1, 2] := Floats[K+1, 2] + FieldByName('sale_money2').AsCurrency;
      Floats[K, 3] := Floats[K, 3] + (FieldByName('sale_money1').AsCurrency - FieldByName('dc_money1').AsCurrency);
      Floats[K+1, 3] := Floats[K+1, 3] + (FieldByName('sale_money2').AsCurrency - FieldByName('dc_money2').AsCurrency);
      Floats[K, 4] := Floats[K, 4] + FieldByName('dc_money1').AsCurrency;
      Floats[K+1, 4] := Floats[K+1, 4] + FieldByName('dc_money2').AsCurrency;
      Next;
    end;
    EndUpdate;
  end;

  SQLText := 'select branchcode, sum(vat_money1) as vat_money1, sum(vat_money2) as vat_money2 '
           + 'from '
           + '( '
           + 'select branchcode, '
           + '  Trunc((vat_money1 - Round(vat_money1 / 1.1))) as vat_money1, '
           + '  Trunc((vat_money2+vat_money3+vat_money4+vat_money5) - Round((vat_money2+vat_money3+vat_money4+vat_money5) / 1.1)) as vat_money2 '
           + 'from ( '
           + '  select branchcode, '
           + '    decode(g.book_or_not, ''1'', s.sale_money, 0) as vat_money1, '
           + '    decode(g.book_or_not, ''2'', s.sale_money, 0) as vat_money2, '
           + '    decode(g.book_or_not, ''3'', s.sale_money, 0) as vat_money3, '
           + '    decode(g.book_or_not, ''4'', s.sale_money, 0) as vat_money4, '
           + '    decode(g.book_or_not, ''5'', s.sale_money, 0) as vat_money5 '
           + '  from (select * from salede union all select * from tsalede) s, goods g '
           + '  where s.salediv_flag in (''1'',''2'') '
           + '    and s.vat_flag = ''D'' '
           + '    and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and s.goodscode = g.goodscode ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '    and s.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxKind3.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '    and s.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
    end;
  end;
  SQLText := SQLText
           + '      ) '
           + ') '
           + 'group by branchcode '
           + 'order by branchcode ';
  with dm1.OraQuery1, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Screen.Cursor := crDefault;
      Exit;
    end;
    BeginUpdate;
    K := 1;
    for i := 1 to RecordCount do begin
      K := K + 2;
      Floats[K, 17] := Floats[K, 17] + FieldByName('vat_money1').AsCurrency;
      Floats[K+1, 17] := Floats[K+1, 17] + FieldByName('vat_money2').AsCurrency;
      Next;
    end;
    EndUpdate;
  end;

  //--Summary
  with grdMain do begin
    BeginUpdate;
    for i := 2 to RowCount-1 do begin
      if (i < 5) or (i = 17) then begin
        for n := 3 to ColCount-1 do begin
          if (n mod 2) = 0 then begin
            Floats[2, i] := Floats[2, i] + Floats[n, i];
          end else begin
            Floats[1, i] := Floats[1, i] + Floats[n, i];
          end;
        end;
      end else begin
        for n := 3 to ColCount-1 do begin
          if (n mod 2) = 0 then Floats[2, i] := Floats[2, i] + Floats[n, i];
        end;
      end;
    end;
    EndUpdate;
  end;

  grdMain.Row := 2;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM573.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM573.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM573.FormCreate(Sender: TObject);
var
  i : integer;
begin
  SQLText := 'select * from branch where branchcode = ''' + mainForm.UserBranchCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    grdMain.MergeCells(0, 0, 1, 2);
    grdMain.MergeCells(1, 0, 2, 1);
    grdMain.Cells[1, 0] := '합  계';
    grdMain.Cells[1, 1] := '도서';
    grdMain.ColWidths[1] := 120;
    grdMain.Cells[2, 1] := '도서외';
    grdMain.ColWidths[2] := 120;
    grdMain.Cells[3, 0] := FieldByName('NickName').AsString;
    grdMain.MergeCells(3, 0, 2, 1);
    grdMain.Cells[3, 1] := '도서';
    grdMain.ColWidths[3] := 110;
    grdMain.Cells[4, 1] := '도서외';
    grdMain.ColWidths[4] := 110;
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

procedure TBM573.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM573.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM573.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow in [0, 1] then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..grdMain.ColCount-1]) then HAlign := taRightJustify;
end;

procedure TBM573.grdMainIsFixedCell(Sender: TObject; ARow, ACol: Integer;
  var IsFixed: Boolean);
begin
  if ARow = 4 then IsFixed := True;
end;

end.
