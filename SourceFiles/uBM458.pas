unit uBM458;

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
  TBM458 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    DetailPanel: TPanel;
    Label3: TLabel;
    grdDetail: TAdvStringGrid;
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
    edtFindGoodsName: TEdit;
    MainPanel: TPanel;
    Label2: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    grdMain: TAdvStringGrid;
    Splitter1: TSplitter;
    Label10: TLabel;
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
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
  private
    { Private declarations }
    procedure DetailDataFetch(iRow : integer);
  public
    { Public declarations }
  end;

var
  BM458: TBM458;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM458.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..8] then Format.Format := '#,##0';
  if GridCol in [9] then Format.Format := '#0.00';
end;

procedure TBM458.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..1] then ExportCellAsString := True;
  if GridCol in [2..9] then ExportCellAsString := False;
end;

procedure TBM458.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM458.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '상품별 매출현황');
  grdMain.SetFocus;
end;

procedure TBM458.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
  CodeFlag : TCodeFlag;
  GoodsNameText, TrimMaskString1, TrimMaskString2 : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;
  {
  if Length(Trim(edtFindGoodsName.Text)) = 0 then begin
    Application.MessageBox('상품명을 확인하세요.', '확인', MB_OK);
    edtFindGoodsName.SetFocus;
    Exit;
  end;
  }
  GridClear(grdMain);
  GridClear(grdDetail);
  Screen.Cursor := crSQLWait;

  SQLText := 'select de.goodsname, de.goodscode, de.pubname, de.price, sum(de.deli_ea) as deli_ea '
           + 'from delivery d, deliveryde de ';
  if IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) = '200' then begin
    SQLText := SQLText
           + 'where d.branchcode = de.branchcode '
           + '  and d.deli_no = de.deli_no '
           + '  and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and de.goodsname like ''%' + StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]) + '%'' ';
  end else begin
    SQLText := SQLText
           + 'where d.branchcode = de.branchcode '
           + '  and d.deli_no = de.deli_no '
           + '  and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = d.bizcode) '
           + '  and de.goodsname like ''%' + StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]) + '%'' ';
  end;
  SQLText := SQLText
           + 'group by de.goodsname, de.goodscode, de.pubname, de.price '
           + 'order by de.goodsname, de.pubname, de.price desc ';
  with grdMain, dm1.OraQuery5 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('goodsname').AsString;
        Cells[2, i] := FieldByName('pubname').AsString;
        Floats[3,i] := FieldByName('price').AsFloat;
        Floats[4,i] := FieldByName('deli_ea').AsFloat;
        Cells[10,i] := FieldByName('goodscode').AsString;
        Next;
      end;
      EndUpdate;
      Row := 1;
      OnRowChanging(Sender, 0, 1, Allow);
      SetFocus;
    end else begin
      RowCount := 2;
      Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM458.DetailDataFetch(iRow: integer);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  GridClear(grdDetail);

  SQLText := 'select to_date(d.complete_date,''yyyy-mm-dd'') as complete_date, d.bizcode, b.name, '
           + '  de.price, de.offerrate, de.offercost, '
           + '  decode(d.state_flag,''2'',de.deli_ea,0) deli_ea, '
           + '  decode(d.state_flag,''4'',de.deli_ea,0) return_ea, '
           + '  decode(d.state_flag,''2'',de.offercost*de.deli_ea,0) deli_money, '
           + '  decode(d.state_flag,''4'',de.offercost*de.deli_ea,0) return_money '
           + 'from delivery d, deliveryde de, biz b ';
  if IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) = '200' then begin
    SQLText := SQLText
           + 'where de.branchcode = d.branchcode '
           + '  and d.deli_no = de.deli_no '
           + '  and d.state_flag in (''2'',''4'') '
           + '  and de.goodscode = ''' + grdMain.Cells[10, iRow] + ''' '
           + '  and d.bizcode = b.bizcode '
           + '  and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = d.bizcode) ';
  end else begin
    SQLText := SQLText
           + 'where d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and de.branchcode = d.branchcode '
           + '  and d.deli_no = de.deli_no '
           + '  and d.state_flag in (''2'',''4'') '
           + '  and de.goodscode = ''' + grdMain.Cells[10, iRow] + ''' '
           + '  and d.bizcode = b.bizcode '
           + '  and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and exists (select bizcode from biz where biz_style <> ''2'' and bizcode = d.bizcode) ';
  end;
  SQLText := SQLText
           + 'order by complete_date, b.name ';
  with grdDetail, dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Dates[1, i] := FieldByName('complete_date').AsDateTime;
        Cells[2, i] := FieldByName('name').AsString;
        Floats[3,i] := FieldByName('price').AsCurrency;
        Floats[4,i] := FieldByName('offerrate').AsCurrency;
        Floats[5,i] := FieldByName('offercost').AsCurrency;
        Floats[6,i] := FieldByName('deli_ea').AsCurrency;
        Floats[7,i] := FieldByName('deli_money').AsCurrency;
        Floats[8,i] := FieldByName('return_ea').AsCurrency;
        Floats[9,i] := FieldByName('return_money').AsCurrency;
        Next;
      end;
      EndUpdate;
      Cells[0, RowCount-1] := '';
      Cells[1, RowCount-1] := '합    계';
      Floats[6,RowCount-1] := ColumnSum(6, 1,RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7, 1,RowCount-2);
      Floats[8,RowCount-1] := ColumnSum(8, 1,RowCount-2);
      Floats[9,RowCount-1] := ColumnSum(9, 1,RowCount-2);
      FloatingFooter.Invalidate;
      Row := 1;
    end else begin
      RowCount := 3;
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM458.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM458.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM458.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(5, 11);
  grdDetail.HideColumns(10, 16);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM458.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM458.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindGoodsName.Clear;

  dtpFromDate.SetFocus;
end;

procedure TBM458.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 4]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3, 5..9]) then HAlign := taRightJustify;
  if (ARow = grdDetail.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM458.grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 0) and (ARow < grdDetail.RowCount-1) and (ACol = 6) then ABrush.Color := clInfoBk;
end;

procedure TBM458.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3, 4]) then HAlign := taRightJustify;
end;

procedure TBM458.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[1, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

end.
