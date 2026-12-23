unit uBM461;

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
  TBM461 = class(TForm)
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
    Label34: TLabel;
    edtFindBizName: TEdit;
    chkbxZeroBiz: TCheckBox;
    chkbxOnlySale: TCheckBox;
    Label2: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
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
  public
    { Public declarations }
  end;

var
  BM461: TBM461;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM461.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..8] then Format.Format := '#,##0';
end;

procedure TBM461.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..1] then ExportCellAsString := True;
  if GridCol in [2..8] then ExportCellAsString := False;
end;

procedure TBM461.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM461.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '외상매출현황');
  grdMain.SetFocus;
end;

procedure TBM461.btnFindClick(Sender: TObject);
var
  i : integer;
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
           + '  sum(s.junk1+s.out_money1-s.in_money1-s.bill1) as jun_money, '
           + '  sum(s.bill1) as bill1, sum(s.out_money1) as out_money1, sum(s.in_money1) as in_money1, '
           + '  sum(s.out_money) as out_money, sum(s.in_money) as in_money, '
           + '  sum(s.bill2) as bill2, sum(s.bill3) as bill3, '
           + '  sum(s.junk1+s.out_money1-s.in_money1-s.bill1+s.out_money-s.in_money-s.bill2-s.bill3) as sum_money ';
  if IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) = '200' then begin
    SQLText := SQLText
           + 'from (select bizcode, money as junk1, 0 as out_money1, 0 as in_money1, '
           + '        0 as bill1, 0 as out_money, 0 as in_money, 0 as bill2, 0 as bill3 '
           + '      from delivery_jank '
           + '     union all '
           + '      select bizcode, 0 as junk1, sum(out_totalmoney) out_money1, sum(in_totalmoney) in_money1, '
           + '        0 as bill1, 0 as out_money, 0 as in_money, 0 as bill2, 0 as bill3 '
           + '      from delivery '
           + '      where complete_date < ''' + xFromDate + ''' '
           + '        and state_flag in (''2'',''4'') '
           + '      group by bizcode '
           + '     union all '
           + '      select bizcode, 0 as junk1, 0 as out_money1, 0 as in_money1, '
           + '        sum(cash_money+online_money+coupon_money+card_money+dc_money+fee) as bill1, '
           + '        0 as out_money, 0 as in_money, 0 as bill2, 0 as bill3 '
           + '      from bill '
           + '      where bill_date < ''' + xFromDate + ''' '
           + '      group by bizcode '
           + '     union all '
           + '      select bizcode, 0 as junk1, 0 as out_money1, 0 as in_money1, 0 as bill1, '
           + '        sum(out_totalmoney) as out_money, '
           + '        sum(in_totalmoney) as in_money, 0 as bill2, 0 as bill3 '
           + '      from delivery '
           + '      where state_flag in (''2'',''4'') '
           + '        and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      group by bizcode '
           + '     union all '
           + '      select bizcode, 0 as junk1, 0 as out_money1, 0 as in_money1, 0 as bill1, '
           + '        0 as out_money, 0 as in_money, '
           + '        sum(cash_money+online_money+coupon_money+card_money+dc_money) as bill2, '
           + '        sum(fee) as bill3 '
           + '      from bill '
           + '      where bill_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      group by bizcode) s, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b ';
  end else begin
    SQLText := SQLText
           + 'from (select bizcode, money as junk1, 0 as out_money1, 0 as in_money1, '
           + '        0 as bill1, 0 as out_money, 0 as in_money, 0 as bill2, 0 as bill3 '
           + '      from delivery_jank '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '     union all '
           + '      select bizcode, 0 as junk1, sum(out_totalmoney) out_money1, sum(in_totalmoney) in_money1, '
           + '        0 as bill1, 0 as out_money, 0 as in_money, 0 as bill2, 0 as bill3 '
           + '      from delivery '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and complete_date < ''' + xFromDate + ''' '
           + '        and state_flag in (''2'',''4'') '
           + '      group by bizcode '
           + '     union all '
           + '      select bizcode, 0 as junk1, 0 as out_money1, 0 as in_money1, '
           + '        sum(cash_money+online_money+coupon_money+card_money+dc_money+fee) as bill1, '
           + '        0 as out_money, 0 as in_money, 0 as bill2, 0 as bill3 '
           + '      from bill '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bill_date < ''' + xFromDate + ''' '
           + '      group by bizcode '
           + '     union all '
           + '      select bizcode, 0 as junk1, 0 as out_money1, 0 as in_money1, 0 as bill1, '
           + '        sum(out_totalmoney) as out_money, '
           + '        sum(in_totalmoney) as in_money, 0 as bill2, 0 as bill3 '
           + '      from delivery '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and state_flag in (''2'',''4'') '
           + '        and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      group by bizcode '
           + '     union all '
           + '      select bizcode, 0 as junk1, 0 as out_money1, 0 as in_money1, 0 as bill1, '
           + '        0 as out_money, 0 as in_money, '
           + '        sum(cash_money+online_money+coupon_money+card_money+dc_money) as bill2, '
           + '        sum(fee) as bill3 '
           + '      from bill '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bill_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      group by bizcode) s, (select * from biz where biz_div = ''2'' and biz_style <> ''2'') b ';
  end;
  SQLText := SQLText
           + 'where s.bizcode = b.bizcode ';
  if Length(Trim(edtFindBizName.Text)) <> 0 then begin
    SQLText := SQLText
           + '  and b.name like ''%' + edtFindBizName.Text + '%'' ';
  end;
  SQLText := SQLText
           + 'group by b.bizcode, b.name '
           + 'order by b.name ';
  with grdMain, dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := 2;
      BeginUpdate;
      i := 0;
      while not EOF do begin
        if (chkbxZeroBiz.Checked) and (FieldByName('sum_money').AsCurrency = 0) then begin
          Next;
          Continue;
        end;
        if (chkbxOnlySale.Checked) and
           ((FieldByName('out_money').AsCurrency = 0) and
            (FieldByName('in_money').AsCurrency = 0) and
            (FieldByName('bill2').AsCurrency = 0) and
            (FieldByName('bill3').AsCurrency = 0)) then begin
          Next;
          Continue;
        end;
        Inc(i);
        AddRow;
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('name').AsString;
        Floats[2,i] := FieldByName('jun_money').AsFloat;
        Floats[3,i] := FieldByName('out_money').AsFloat;
        Floats[4,i] := FieldByName('in_money').AsFloat;

        Floats[5,i] := FieldByName('out_money').AsFloat - FieldByName('in_money').AsFloat;

        Floats[6,i] := FieldByName('bill2').AsFloat;
        Floats[7,i] := FieldByName('bill3').AsFloat;
        Floats[8,i] := FieldByName('sum_money').AsFloat;
        //--Cells[9, i] := FieldByName('bizcode').AsString;
        Next;
      end;
      EndUpdate;
      Cells[1, RowCount-1] := '합     계';
      Floats[2,RowCount-1] := ColumnSum(2, 1, RowCount-2);
      Floats[3,RowCount-1] := ColumnSum(3, 1, RowCount-2);
      Floats[4,RowCount-1] := ColumnSum(4, 1, RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5, 1, RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6, 1, RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
      Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
      FloatingFooter.Invalidate;
      Row := 1;
      SetFocus;
    end else begin
      RowCount := 3;
      Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM461.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM461.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM461.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  //--grdMain.HideColumns(8, 16);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM461.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM461.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindBizName.Clear;

  dtpFromDate.SetFocus;
end;

procedure TBM461.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..8]) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM461.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 1) and (ARow < grdMain.RowCount-1) and (ACol = 7) then ABrush.Color := clInfoBk;
end;

end.
