unit uBM652;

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
  TBM652 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdDetail: TAdvStringGrid;
    Label44: TLabel;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label34: TLabel;
    edtFindBizName: TEdit;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    grdDetail2: TAdvStringGrid;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edtFindBizCode: TEdit;
    Report652: TfrxReport;
    StringDS652: TfrxUserDataSet;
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
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetail2ClickSort(Sender: TObject; ACol: Integer);
    procedure grdDetail2GetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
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
    PublicBranchCode, PublicBizName, PublicBizCode, PublicFromDate, PublicToDate : string;
  end;

var
  BM652: TBM652;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM652.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..9] then Format.Format := '#,##0';
end;

procedure TBM652.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := True;
  if GridCol in [4..9] then ExportCellAsString := False;
end;

procedure TBM652.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM652.btnExcelClick(Sender: TObject);
begin
  if grdDetail2.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail2, AdvGridExcelIO1);
  grdDetail2.SetFocus;
end;

procedure TBM652.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('판매일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail2);
  GridClear(grdDetail);
  SQLText := 'select g.name as goodsname, p.name as pubname, g.writer, g.price, '
           + '  sum(s.sale_ea) as sale_ea, sum(s.sale_price) as sale_price, '
           + '  sum(s.sale_discount) as sale_discount, sum(s.sale_cost) as sale_cost, '
           + '  sum(s.sale_buy) as sale_buy '
           + 'from goods g, pub p, '
           + '    (select goodscode, sum(ea) as sale_ea, sum(ea * price) as sale_price, '
           + '       sum((ea * price)-(ea * dc_price)) as sale_discount, '
           + '       sum(ea * dc_price) as sale_cost, '
           + '       sum(trunc(ea * price * buy_rate * 0.01)) as sale_buy '
           + '     from (select * from salede union all select * from tsalede) '
           + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '       and salediv_flag in (''1'', ''2'') '
           + '       and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '     group by goodscode) s '
           + 'where g.pubcode = p.pubcode '
           + '  and s.goodscode = g.goodscode '
           + 'group by p.name, g.name, g.writer, g.price '
           + 'order by goodsname, pubname, writer ';
  with dm1.OraQuery5, grdDetail2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 4;
      Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
      edtFindBizName.SetFocus;
      Screen.Cursor := crDefault;
      Exit;
    end else begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i+1] := IntToStr(i);
        Cells[1, i+1] := FieldByName('pubname').AsString;
        Cells[2, i+1] := FieldByName('goodsname').AsString;
        Cells[3, i+1] := FieldByName('writer').AsString;
        Floats[4,i+1] := FieldByName('price').AsCurrency;
        Floats[5,i+1] := FieldByName('sale_ea').AsCurrency;
        Floats[6,i+1] := FieldByName('sale_price').AsCurrency;
        Floats[7,i+1] := FieldByName('sale_discount').AsCurrency;
        Floats[8,i+1] := FieldByName('sale_cost').AsCurrency;
        Floats[9,i+1] := FieldByName('sale_buy').AsCurrency;
        Next;
      end;
      EndUpdate;
      Cells[0, RowCount-1] := '';
      Cells[1, RowCount-1] := '합     계';
      Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
      Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
      Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-2);
      FloatingFooter.Invalidate;
      Application.ProcessMessages;
      Row := 2;
    end;
  end;

  SQLText := 'select g.pubcode, p.name as pubname, '
           + '  sum(s.sale_ea) as sale_ea, sum(s.sale_price) as sale_price, '
           + '  sum(s.sale_discount) as sale_discount, sum(s.sale_cost) as sale_cost, '
           + '  sum(s.sale_buy) as sale_buy '
           + 'from goods g, pub p, '
           + '    (select goodscode, sum(ea) as sale_ea, sum(ea * price) as sale_price, '
           + '       sum((ea * price)-(ea * dc_price)) as sale_discount, '
           + '       sum(ea * dc_price) as sale_cost, '
           + '       sum(ea * price * buy_rate * 0.01) as sale_buy '
           + '     from (select * from salede union all select * from tsalede) '
           + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '       and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '       and salediv_flag in (''1'', ''2'') '
           + '       and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '     group by goodscode) s '
           + 'where g.pubcode = p.pubcode '
           + '  and s.goodscode = g.goodscode '
           + 'group by p.name, g.pubcode '
           + 'order by pubname ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+3;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i+1] := IntToStr(i);
      Cells[1, i+1] := FieldByName('pubname').AsString;
      Cells[2, i+1] := FieldByName('pubcode').AsString;
      Floats[3,i+1] := FieldByName('sale_ea').AsCurrency;
      Floats[4,i+1] := FieldByName('sale_price').AsCurrency;
      Floats[5,i+1] := FieldByName('sale_discount').AsCurrency;
      Floats[6,i+1] := FieldByName('sale_cost').AsCurrency;
      Floats[7,i+1] := FieldByName('sale_buy').AsCurrency;
      Next;
    end;
    EndUpdate;
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합  계';
    Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-2);
    Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
    FloatingFooter.Invalidate;
    Application.ProcessMessages;
    Row := 2;
  end;
  Screen.Cursor := crDefault;
  grdDetail2.SetFocus;
end;

procedure TBM652.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM652.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM652.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdDetail.HideColumns(9, 30);

  with grdDetail do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0..2, 5..8]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(3, 0, 2, 1);
    Cells[3, 1] := '수량';
    Cells[4, 1] := '금액';
  end;
  with grdDetail2 do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0..4, 7..9]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(5, 0, 2, 1);
    Cells[5, 1] := '수량';
    Cells[6, 1] := '금액';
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

procedure TBM652.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM652.FormShow(Sender: TObject);
var
  i, nIndex : integer;
begin
  if Length(Trim(PublicBizCode)) <> 0 then begin
    nIndex := 0;
    for i := 0 to cmbbxBranch.Items.Count-1 do begin
      if IntToStr(Integer(cmbbxBranch.Items.Objects[i])) = PublicBranchCode then nIndex := i;
    end;
    cmbbxBranch.ItemIndex := nIndex;
    edtFindBizName.Text := PublicBizName;
    edtFindBizCode.Text := PublicBizCode;
    dtpFromDate.Date := StrToDate(PublicFromDate);
    dtpToDate.Date := StrToDate(PublicToDate);
    btnFind.OnClick(Self);
  end else begin
    dtpFromDate.Date := Now();
    dtpToDate.Date := Now();
    edtFindBizCode.Clear;
    edtFindBizName.SetFocus;
  end;
end;

procedure TBM652.grdDetail2ClickSort(Sender: TObject; ACol: Integer);
begin
  with grdDetail2 do begin
    SortSettings.Column := ACol;
    QSort;
    AutoNumberCol(0);
  end;
end;

procedure TBM652.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..9]) then HAlign := taRightJustify;
end;

procedure TBM652.grdDetail2GetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..3 : AStyle := ssAlphabetic;
    4..9 : AStyle := ssAlphaNumeric;
  end;
end;

procedure TBM652.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 2]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..7]) then HAlign := taRightJustify;
end;

end.
