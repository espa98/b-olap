unit uBM451;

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
  TBM451 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    DetailPanel: TPanel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    Label4: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    dtpFromDate: TDateTimePicker;
    Label35: TLabel;
    dtpToDate: TDateTimePicker;
    Label9: TLabel;
    btnFind: TLMDButton;
    Label8: TLabel;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
  private
    { Private declarations }
    tmpLabel : string;
  public
    { Public declarations }
  end;

var
  BM451: TBM451;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM451.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..9] then Format.Format := '#,##0';
  if GridCol in [10] then Format.Format := '#0.00';
end;

procedure TBM451.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..1] then ExportCellAsString := True;
  if GridCol in [2..10] then ExportCellAsString := False;
end;

procedure TBM451.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM451.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '기간별 매출현황(특판)');
  grdMain.SetFocus;
end;

procedure TBM451.btnFindClick(Sender: TObject);
var
  i, n : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  GridClear(grdMain);
  Screen.Cursor := crSQLWait;

  SQLText := 'select b.bizcode, b.name, '
           + '  nvl(pmoney1,0) + nvl(pmoney2,0) - nvl(pmoney3,0) as pmoney, '
           + '  nvl(omoney,0) as omoney, nvl(imoney,0) as imoney, nvl(money1,0) as money1, '
           + '  nvl(money2,0) as money2, nvl(smoney,0) as smoney ';
  if IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) = '200' then begin
    SQLText := SQLText
           + 'from (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b, '
           + '    (select bizcode, money as pmoney1 from delivery_jank) p1, '
           + '    (select bizcode, sum(out_totalmoney-in_totalmoney) as pmoney2 '
           + '     from delivery '
           + '     where complete_date < ''' + xFromDate + ''' '
           + '       and state_flag in (''2'',''4'') '
           + '     group by bizcode) p2, '
           + '    (select bizcode, sum(cash_money+online_money+coupon_money+card_money+dc_money+fee) as pmoney3 '
           + '     from bill '
           + '     where bill_date < ''' + xFromDate + ''' '
           + '     group by bizcode) p3, '
           + '    (select bizcode, sum(out_totalmoney) as omoney, sum(in_totalmoney) as imoney '
           + '     from delivery '
           + '     where complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '       and state_flag in (''2'',''4'') '
           + '     group by bizcode) p4, '
           + '    (select bizcode, sum(cash_money+online_money+coupon_money+card_money+dc_money) as money1, '
           + '       sum(fee) as money2 '
           + '     from bill '
           + '     where bill_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '     group by bizcode) p5, '
           + '    (select d.bizcode, nvl(sum(decode(d.state_flag,''2'',de.deli_ea * de.price * de.buyrate * 0.01,(-1) * de.deli_ea * de.price * de.buyrate * 0.01)),0) as smoney '
           + '     from deliveryde de, '
           + '         (select bizcode, deli_no, state_flag '
           + '          from delivery '
           + '          where complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '            and state_flag in (''2'',''4'') ) d '
           + '     where de.deli_no = d.deli_no '
           + '     group by d.bizcode) p6 ';
  end else begin
    SQLText := SQLText
           + 'from (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b, '
           + '    (select bizcode, money as pmoney1 '
           + '     from delivery_jank '
           + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''') p1, '
           + '    (select bizcode, sum(out_totalmoney-in_totalmoney) as pmoney2 '
           + '     from delivery '
           + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and complete_date < ''' + xFromDate + ''' '
           + '       and state_flag in (''2'',''4'') '
           + '     group by bizcode) p2, '
           + '    (select bizcode, sum(cash_money+online_money+coupon_money+card_money+dc_money+fee) as pmoney3 '
           + '     from bill '
           + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and bill_date < ''' + xFromDate + ''' '
           + '     group by bizcode) p3, '
           + '    (select bizcode, sum(out_totalmoney) as omoney, sum(in_totalmoney) as imoney '
           + '     from delivery '
           + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '       and state_flag in (''2'',''4'') '
           + '     group by bizcode) p4, '
           + '    (select bizcode, sum(cash_money+online_money+coupon_money+card_money+dc_money) as money1, '
           + '       sum(fee) as money2 '
           + '     from bill '
           + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and bill_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '     group by bizcode) p5, '
           + '    (select d.bizcode, nvl(sum(decode(d.state_flag,''2'',de.deli_ea * de.price * de.buyrate * 0.01,(-1) * de.deli_ea * de.price * de.buyrate * 0.01)),0) as smoney '
           + '     from deliveryde de, '
           + '         (select bizcode, deli_no, state_flag '
           + '          from delivery '
           + '          where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '            and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '            and state_flag in (''2'',''4'') ) d '
           + '     where de.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and de.deli_no = d.deli_no '
           + '     group by d.bizcode) p6 ';
  end;
  SQLText := SQLText
           + '	where b.biz_div in (''2'',''3'') '
           + '   and b.bizcode = p1.bizcode(+) '
           + '   and b.bizcode = p2.bizcode(+) '
           + '   and b.bizcode = p3.bizcode(+) '
           + '   and b.bizcode = p4.bizcode(+) '
           + '   and b.bizcode = p5.bizcode(+) '
           + '   and b.bizcode = p6.bizcode(+) '
           + ' order by b.name ';
  try
    with dm1.OraQuery3, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount < 0 then begin
        Application.MessageBox('조회 데이터가 없습니다.', '확인', MB_OK);
        Screen.Cursor := crDefault;
        RowCount := 3;
        Exit;
      end;
      RowCount := RecordCount+2;
      n := 0;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        if (FieldByName('pmoney').AsFloat = 0) and (FieldByName('omoney').AsFloat = 0) and
           (FieldByName('imoney').AsFloat = 0) and (FieldByName('money1').AsFloat = 0) and
           (FieldByName('money2').AsFloat = 0) then begin
          RowCount := RowCount-1;
          Next;
          Continue;
        end;
        Inc(n);
        Cells[0,  n] := IntToStr(n);
        Cells[1,  n] := FieldByName('name').AsString;
        Floats[2, n] := FieldByName('pmoney').AsFloat;
        Floats[3, n] := FieldByName('omoney').AsFloat;
        Floats[4, n] := FieldByName('imoney').AsFloat;
        Floats[5, n] := FieldByName('omoney').AsFloat - FieldByName('imoney').AsFloat;

        Floats[6, n] := FieldByName('money1').AsFloat;
        Floats[7, n] := FieldByName('money2').AsFloat;
        Floats[8, n] := Floats[2,n]+Floats[5,n]-Floats[6,n]-Floats[7,n];
        Floats[9, n] := FieldByName('smoney').AsFloat;

        if (Floats[5, n] = 0) or (Floats[9, n] = 0) then begin
          Cells[10, n] := '0';
        end else begin
          Cells[10, n] := FormatFloat('#,##0.00',((Floats[9, n] / Floats[5, n]) * 100));
        end;
        Cells[11,n] := FieldByName('bizcode').AsString;
        Next;
      end;
      EndUpdate;
      Cells[1,RowCount-1] := '합     계';
      Floats[2,RowCount-1] := ColumnSum(2, 1, RowCount-2);
      Floats[3,RowCount-1] := ColumnSum(3, 1, RowCount-2);
      Floats[4,RowCount-1] := ColumnSum(4, 1, RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5, 1, RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6, 1, RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
      Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
      Floats[9,RowCount-1] := ColumnSum(9, 1, RowCount-2);
      if (Floats[5, RowCount-1] = 0) or (Floats[9, RowCount-1] = 0) then begin
        Cells[10,RowCount-1] := '0';
      end else begin
        Cells[10, RowCount-1] := FormatFloat('#,##0.00',((Floats[9, RowCount-1] / Floats[5, RowCount-1]) * 100));
      end;
      FloatingFooter.Invalidate;
    end;
  finally
    grdMain.Row := 1;
    grdMain.SetFocus;
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM451.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM451.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM451.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(11, 11);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM451.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM451.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  dtpFromDate.SetFocus;
end;

procedure TBM451.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 10]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..9]) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM451.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 0) and (ARow < grdMain.RowCount-1) and (ACol in [5, 8]) then ABrush.Color := $00F0D9BB;
end;

end.
