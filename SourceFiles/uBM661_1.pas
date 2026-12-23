unit uBM661_1;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids,
  AdvObj, BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel, frxClass;

type
  TBM661_1 = class(TForm)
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
    Label2: TLabel;
    grdDetail: TAdvStringGrid;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    cmbbxBranch: TComboBox;
    Label3: TLabel;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    cmbbxKind: TComboBox;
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
    PublicBranch, PublicBizCode, PublicBizName, PublicPubCode : string;
    PublicFromDate, PublicToDate, PublicIndex : string;
    { Public declarations }
  end;

var
  BM661_1: TBM661_1;
  SQLText: string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1, uPubFind1;

procedure TBM661_1.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [5..8] then Format.Format := '#,##0';
end;

procedure TBM661_1.AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
  GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..4] then ExportCellAsString := True;
  if GridCol in [5..8] then ExportCellAsString := False;
end;

procedure TBM661_1.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM661_1.btnExcelClick(Sender: TObject);
begin
  if grdDetail.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail, AdvGridExcelIO1);
  grdDetail.SetFocus;
end;

procedure TBM661_1.btnFindClick(Sender: TObject);
var
  i: Integer;
  xFromDate, xToDate: string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail);
  try
    SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, g.pubcode, b.name as bizname, '
             + '  s.bizcode, s.dc_price, s.buy_rate,  sum(s.ea) as sale_ea, sum(s.sale_money) as sale_money '
             + 'from (select * from salede union all select * from tsalede) s, goods g, pub p, biz b '
             + 'where s.salediv_flag in (''1'',''2'') '
             + '  and s.goodscode = g.goodscode '
             + '  and g.pubcode = p.pubcode '
             + '  and s.bizcode = b.bizcode '
             + '  and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and b.bizcode = ''' + PublicBizCode + ''' '
             + '  and g.pubcode = ''' + PublicPubCode + ''' '
             + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' '
             + 'group by g.goodscode, g.barcode, g.name,  p.name, g.pubcode, b.name, s.bizcode, s.dc_price, s.buy_rate '
             + 'order by goodsname,  pubname, bizname, s.dc_price, s.buy_rate ';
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
          Cells[1, i] := FieldByName('barcode').AsString;
          Cells[2, i] := FieldByName('goodsname').AsString;
          Cells[3, i] := FieldByName('bizname').AsString;
          Cells[4, i] := FieldByName('pubname').AsString;
          Floats[5,i] := FieldByName('dc_price').AsCurrency;
          Floats[6,i] := FieldByName('buy_rate').AsCurrency;
          Floats[7,i] := FieldByName('sale_ea').AsCurrency;
          Floats[8,i] := FieldByName('sale_money').AsCurrency;
          Next;
        end;
        EndUpdate;
        Cells[0,  RowCount-1] := '';
        Cells[1,  RowCount-1] := '합     계';
        Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
        Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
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

procedure TBM661_1.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM661_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM661_1.FormCreate(Sender: TObject);
begin
  //--
end;

procedure TBM661_1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5: btnFindClick(Self);
  end;
end;

procedure TBM661_1.FormShow(Sender: TObject);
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
    cmbbxKind.ItemIndex := StrToInt(PublicIndex);
  end;

  dtpFromDate.Date := StrToDateTime(PublicFromDate);
  dtpToDate.Date := StrToDateTime(PublicToDate);
  edtFindBizName.Text := PublicBizName;
  btnFind.OnClick(Self);
end;

procedure TBM661_1.grdDetailClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdDetail do begin
    SortSettings.Column := ACol;
    QSort;
    AutoNumberCol(0);
  end;
end;

procedure TBM661_1.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 6]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 7, 8]) then HAlign := taRightJustify;
end;

procedure TBM661_1.grdDetailGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    1..4 : AStyle := ssAlphabetic;
    5..8 : AStyle := ssFinancial;
  end;
end;

end.
