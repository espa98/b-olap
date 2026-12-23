unit uBM454;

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
  TBM454 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    DetailPanel: TPanel;
    Label3: TLabel;
    grdDetail: TAdvStringGrid;
    Label4: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label9: TLabel;
    btnFind: TLMDButton;
    Label8: TLabel;
    cmbbxBranch: TComboBox;
    MainPanel: TPanel;
    Label2: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    grdMain: TAdvStringGrid;
    Splitter1: TSplitter;
    edtSpinYear: TSpinEdit;
    Label10: TLabel;
    Label11: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
    procedure DetailDataFetch(iRow : integer);
  public
    { Public declarations }
  end;

var
  BM454: TBM454;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM454.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..8] then Format.Format := '#,##0';
end;

procedure TBM454.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..8] then ExportCellAsString := False;
end;

procedure TBM454.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM454.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매출월보');
  grdMain.SetFocus;
end;

procedure TBM454.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := edtSpinYear.Text + '0101';
  xToDate := edtSpinYear.Text + '1231';

  GridClear(grdMain);
  GridClear(grdDetail);
  Screen.Cursor := crSQLWait;

  SQLText := 'select substr(dates,1,6) as dates, '
           + '  sum(out_cnt) out_cnt, sum(out_money) out_money, sum(in_cnt) in_cnt, '
           + '  sum(in_money) in_money, sum(bill_cnt) bill_cnt, sum(bill_money) bill_money, '
           + '  sum(fee_money) fee_money ';
  if IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) = '200' then begin
    SQLText := SQLText
           + 'from (select complete_date as dates, '
           + '        count(deli_no) as out_cnt, sum(out_totalmoney) as out_money, '
           + '        0 as in_cnt, 0 as in_money, 0 as bill_cnt, 0 as bill_money, 0 as fee_money '
           + '      from delivery '
           + '      where state_flag = ''2'' '
           + '        and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = delivery.bizcode) '
           + '      group by complete_date '
           + '     union all '
           + '      select complete_date as dates, '
           + '        0 as out_cnt, 0 as out_money, count(deli_no) as in_cnt, sum(in_totalmoney) as in_money, '
           + '        0 as bill_cnt, 0 as bill_money, 0 as fee_money '
           + '      from delivery '
           + '      where state_flag = ''4'' '
           + '        and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = delivery.bizcode) '
           + '      group by complete_date '
           + '     union all '
           + '      select bill_date as dates, '
           + '        0 as out_cnt, 0 as out_money, 0 as in_cnt, 0 as in_money, count(bill_date) bill_cnt, '
           + '        sum(cash_money+online_money+card_money+coupon_money+dc_money) as bill_money, '
           + '        sum(fee) as fee_money '
           + '      from bill '
           + '      where bill_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = bill.bizcode) '
           + '      group by bill_date '
           + '     ) ';
  end else begin
    SQLText := SQLText
           + 'from (select complete_date as dates, '
           + '        count(deli_no) as out_cnt, sum(out_totalmoney) as out_money, '
           + '        0 as in_cnt, 0 as in_money, 0 as bill_cnt, 0 as bill_money, 0 as fee_money '
           + '      from delivery '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and state_flag = ''2'' '
           + '        and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = delivery.bizcode) '
           + '      group by complete_date '
           + '     union all '
           + '      select complete_date as dates, '
           + '        0 as out_cnt, 0 as out_money, count(deli_no) as in_cnt, sum(in_totalmoney) as in_money, '
           + '        0 as bill_cnt, 0 as bill_money, 0 as fee_money '
           + '      from delivery '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and state_flag = ''4'' '
           + '        and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = delivery.bizcode) '
           + '      group by complete_date '
           + '     union all '
           + '      select bill_date as dates, '
           + '        0 as out_cnt, 0 as out_money, 0 as in_cnt, 0 as in_money, count(bill_date) bill_cnt, '
           + '        sum(cash_money+online_money+card_money+coupon_money+dc_money) as bill_money, '
           + '        sum(fee) as fee_money '
           + '      from bill '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bill_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = bill.bizcode) '
           + '      group by bill_date '
           + '     ) ';
  end;
  SQLText := SQLText
           + 'group by substr(dates,1,6) '
           + 'order by dates ';
  with grdMain, dm1.OraQuery5 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := Copy(FieldByName('dates').AsString,1,4) + '-'
                     + Copy(FieldByName('dates').AsString,5,2);
        Floats[1,i] := FieldByName('out_cnt').AsCurrency;
        Floats[2,i] := FieldByName('out_money').AsCurrency;
        Floats[3,i] := FieldByName('in_cnt').AsCurrency;
        Floats[4,i] := FieldByName('in_money').AsCurrency;
        Floats[5,i] := FieldByName('out_money').AsCurrency - FieldByName('in_money').AsCurrency;
        Floats[6,i] := FieldByName('bill_cnt').AsCurrency;
        Floats[7,i] := FieldByName('bill_money').AsCurrency;
        Floats[8,i] := FieldByName('fee_money').AsCurrency;

        Cells[10,i] := FieldByName('dates').AsString;
        Next;
      end;
      EndUpdate;
      Cells[0, RowCount-1] := '합 계';
      Floats[1,RowCount-1] := ColumnSum(1,1,RowCount-2);
      Floats[2,RowCount-1] := ColumnSum(2,1,RowCount-2);
      Floats[3,RowCount-1] := ColumnSum(3,1,RowCount-2);
      Floats[4,RowCount-1] := ColumnSum(4,1,RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5,1,RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6,1,RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7,1,RowCount-2);
      Floats[8,RowCount-1] := ColumnSum(8,1,RowCount-2);
      FloatingFooter.Invalidate;
      Row := 1;
      OnRowChanging(Sender, 0, 1, Allow);
      SetFocus;
    end else begin
      RowCount := 3;
      Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM454.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM454.DetailDataFetch(iRow: integer);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := grdMain.Cells[10, iRow] + '01';
  xToDate := grdMain.Cells[10, iRow] + '31';

  GridClear(grdDetail);

  SQLText := 'select dates, '
           + '  sum(out_cnt) out_cnt, sum(out_money) out_money, sum(in_cnt) in_cnt, '
           + '  sum(in_money) in_money, sum(bill_cnt) bill_cnt, sum(bill_money) bill_money, '
           + '  sum(fee_money) fee_money ';
  if IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) = '200' then begin
    SQLText := SQLText
           + 'from (select complete_date as dates, '
           + '        count(deli_no) as out_cnt, sum(out_totalmoney) as out_money, '
           + '        0 as in_cnt, 0 as in_money, 0 as bill_cnt, 0 as bill_money, 0 as fee_money '
           + '      from delivery '
           + '      where state_flag = ''2'' '
           + '        and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = delivery.bizcode) '
           + '      group by complete_date '
           + '     union all '
           + '      select complete_date as dates, '
           + '        0 as out_cnt, 0 as out_money, count(deli_no) as in_cnt, sum(in_totalmoney) as in_money, '
           + '        0 as bill_cnt, 0 as bill_money, 0 as fee_money '
           + '      from delivery '
           + '      where state_flag = ''4'' '
           + '        and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = delivery.bizcode) '
           + '      group by complete_date '
           + '     union all '
           + '      select bill_date as dates, '
           + '        0 as out_cnt, 0 as out_money, 0 as in_cnt, 0 as in_money, count(bill_date) bill_cnt, '
           + '        sum(cash_money+online_money+card_money+coupon_money+dc_money) as bill_money, '
           + '        sum(fee) as fee_money '
           + '      from bill '
           + '      where bill_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = bill.bizcode) '
           + '      group by bill_date '
           + '     ) ';
  end else begin
    SQLText := SQLText
           + 'from (select complete_date as dates, '
           + '        count(deli_no) as out_cnt, sum(out_totalmoney) as out_money, '
           + '        0 as in_cnt, 0 as in_money, 0 as bill_cnt, 0 as bill_money, 0 as fee_money '
           + '      from delivery '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and state_flag = ''2'' '
           + '        and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = delivery.bizcode) '
           + '      group by complete_date '
           + '     union all '
           + '      select complete_date as dates, '
           + '        0 as out_cnt, 0 as out_money, count(deli_no) as in_cnt, sum(in_totalmoney) as in_money, '
           + '        0 as bill_cnt, 0 as bill_money, 0 as fee_money '
           + '      from delivery '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and state_flag = ''4'' '
           + '        and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = delivery.bizcode) '
           + '      group by complete_date '
           + '     union all '
           + '      select bill_date as dates, '
           + '        0 as out_cnt, 0 as out_money, 0 as in_cnt, 0 as in_money, count(bill_date) bill_cnt, '
           + '        sum(cash_money+online_money+card_money+coupon_money+dc_money) as bill_money, '
           + '        sum(fee) as fee_money '
           + '      from bill '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bill_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = bill.bizcode) '
           + '      group by bill_date '
           + '     ) ';
  end;
  SQLText := SQLText
           + 'group by dates '
           + 'order by dates ';
  with grdDetail, dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := Copy(FieldByName('dates').AsString,1,4) + '-'
                     + Copy(FieldByName('dates').AsString,5,2) + '-'
                     + Copy(FieldByName('dates').AsString,7,2);
        Floats[1,i] := FieldByName('out_cnt').AsCurrency;
        Floats[2,i] := FieldByName('out_money').AsCurrency;
        Floats[3,i] := FieldByName('in_cnt').AsCurrency;
        Floats[4,i] := FieldByName('in_money').AsCurrency;
        Floats[5,i] := FieldByName('out_money').AsCurrency - FieldByName('in_money').AsCurrency;
        Floats[6,i] := FieldByName('bill_cnt').AsCurrency;
        Floats[7,i] := FieldByName('bill_money').AsCurrency;
        Floats[8,i] := FieldByName('fee_money').AsCurrency;
        Next;
      end;
      EndUpdate;
      Cells[0, RowCount-1] := '합 계';
      Floats[1,RowCount-1] := ColumnSum(1,1,RowCount-2);
      Floats[2,RowCount-1] := ColumnSum(2,1,RowCount-2);
      Floats[3,RowCount-1] := ColumnSum(3,1,RowCount-2);
      Floats[4,RowCount-1] := ColumnSum(4,1,RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5,1,RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6,1,RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7,1,RowCount-2);
      Floats[8,RowCount-1] := ColumnSum(8,1,RowCount-2);
      FloatingFooter.Invalidate;
      Row := 1;
    end else begin
      RowCount := 3;
    end;
  end;
end;

procedure TBM454.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM454.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(9, 11);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM454.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM454.FormShow(Sender: TObject);
begin
  edtSpinYear.Text := FormatDateTime('yyyy', Now());

  edtSpinYear.SetFocus;
end;

procedure TBM454.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0)then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..8]) then HAlign := taRightJustify;
end;

procedure TBM454.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..8]) then HAlign := taRightJustify;
end;

procedure TBM454.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[1, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

end.
