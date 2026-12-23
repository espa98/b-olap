unit uBM456;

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
  TBM456 = class(TForm)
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
  BM456: TBM456;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM456.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..9] then Format.Format := '#,##0';
  if GridCol in [10] then Format.Format := '#0.00';
end;

procedure TBM456.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..1] then ExportCellAsString := True;
  if GridCol in [2..10] then ExportCellAsString := False;
end;

procedure TBM456.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM456.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매출처별 매출현황');
  grdMain.SetFocus;
end;

procedure TBM456.btnFindClick(Sender: TObject);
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

  SQLText := 'select b.bizcode, b.name as bizname, '
           + '  sum(decode(de.carryin_flag,''0'',de.deli_ea,0)) deli_ea, '
           + '  sum(decode(de.carryin_flag,''1'',de.deli_ea,0)) return_ea, '
           + '  sum(decode(de.carryin_flag,''0'',de.deli_ea,0)) sale_ea1, '
           + '  sum(decode(de.carryin_flag,''1'',de.deli_ea,0)) sale_ea2, '
           + '  sum(decode(de.carryin_flag,''0'',de.price*de.deli_ea,0)) deli_money, '
           + '  sum(decode(de.carryin_flag,''1'',de.price*de.deli_ea,0)) return_money, '
           + '  sum(decode(de.carryin_flag,''0'',(de.price*de.deli_ea)-(de.offercost*de.deli_ea),0)) discount_money1, '
           + '  sum(decode(de.carryin_flag,''1'',(de.price*de.deli_ea)-(de.offercost*de.deli_ea),0)) discount_money2, '
           + '  sum(decode(de.carryin_flag,''0'',de.offercost*de.deli_ea,0)) sale_money1, '
           + '  sum(decode(de.carryin_flag,''1'',de.offercost*de.deli_ea,0)) sale_money2, '
           + '  sum(decode(de.carryin_flag,''0'',de.price*de.buyrate*de.deli_ea*0.01,0)) buy_money1, '
           + '  sum(decode(de.carryin_flag,''1'',de.price*de.buyrate*de.deli_ea*0.01,0)) buy_money2 ';
  if IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) = '200' then begin
    SQLText := SQLText
           + 'from delivery d, deliveryde de, biz b '
           + 'where de.branchcode = d.branchcode '
           + '  and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = d.bizcode) '
           + '  and d.state_flag in (''2'',''4'') '
           + '  and d.bizcode = b.bizcode '
           + '  and d.deli_no = de.deli_no ';
  end else begin
    SQLText := SQLText
           + 'from delivery d, deliveryde de, biz b '
           + 'where d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and de.branchcode = d.branchcode '
           + '  and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = d.bizcode) '
           + '  and d.state_flag in (''2'',''4'') '
           + '  and d.bizcode = b.bizcode '
           + '  and d.deli_no = de.deli_no ';
  end;
  SQLText := SQLText
           + 'group by b.name, b.bizcode '
           + 'order by b.name, b.bizcode';
  with grdMain, dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 2 to RecordCount+1 do begin
        Cells[0, i] := IntToStr(i-1);
        Cells[1, i] := FieldByName('bizname').AsString;
        Floats[2,i] := FieldByName('deli_ea').AsCurrency;
        Floats[3,i] := FieldByName('deli_money').AsCurrency;
        Floats[4,i] := FieldByName('return_ea').AsCurrency;
        Floats[5,i] := FieldByName('return_money').AsCurrency;
        Floats[6,i] := FieldByName('discount_money1').AsCurrency - FieldByName('discount_money2').AsCurrency;
        Floats[7,i] := FieldByName('sale_ea1').AsCurrency - FieldByName('sale_ea2').AsCurrency;
        Floats[8,i] := FieldByName('sale_money1').AsCurrency - FieldByName('sale_money2').AsCurrency;
        Floats[9,i] := FieldByName('buy_money1').AsCurrency - FieldByName('buy_money2').AsCurrency;
        if (Floats[8,i] = 0) or (Floats[9,i] = 0) then begin
          Cells[10,i] := '0';
        end else begin
          Cells[10,i] := FormatFloat('#,##0.00',((Floats[9,i] / Floats[8,i]) * 100));
        end;

        //--Cells[11,i] := fieldbyname('bizcode').Asstring;
        Next;
      end;
      EndUpdate;
      Cells[1, RowCount-1] := '합     계';
      for i := 2 to 9 do Floats[i, RowCount-1] := ColumnSum(i, 2, RowCount-2);
      if (Floats[8, RowCount-1] = 0) or (Floats[9, RowCount-1] = 0) then begin
        Cells[10, RowCount-1] := '0';
      end else begin
        Cells[10, RowCount-1] := FormatFloat('#,##0.00',((Floats[9, RowCount-1] / Floats[8, RowCount-1]) * 100));
      end;
      FloatingFooter.Invalidate;
      Row := 2;
      SetFocus;
    end else begin
      RowCount := 4;
      Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM456.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM456.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM456.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  //--grdMain.HideColumns(11, 16);

  with grdMain do begin
    for i := 0 to 1 do MergeCells(i, 0, 1, 2);
    MergeCells(2, 0, 2, 1);
    Cells[2,1] := '수량';
    Cells[3,1] := '금액';
    MergeCells(4, 0, 2, 1);
    Cells[4,1] := '수량';
    Cells[5,1] := '금액';
    MergeCells(6, 0, 1, 2);
    MergeCells(7, 0, 2, 1);
    Cells[7,1] := '수량';
    Cells[8,1] := '금액';
    for i := 9 to 10 do MergeCells(i, 0, 1, 2);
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

procedure TBM456.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM456.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  dtpFromDate.SetFocus;
end;

procedure TBM456.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 10]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..9]) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM456.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 1) and (ARow < grdMain.RowCount-1) and (ACol = 8) then ABrush.Color := clInfoBk;
end;

end.
