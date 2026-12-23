unit uBM661;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids,
  AdvObj, BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel, frxClass;

type
  TBM661 = class(TForm)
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
    Label2: TLabel;
    grdDetail: TAdvStringGrid;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    SaveDialog1: TSaveDialog;
    btnExcel: TLMDButton;
    cmbbxBranch: TComboBox;
    Label3: TLabel;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    cmbbxKind: TComboBox;
    btnDetail: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
      GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdDetailClickSort(Sender: TObject; ACol: Integer);
    procedure grdDetailGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure btnDetailClick(Sender: TObject);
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
  BM661: TBM661;
  SQLText: string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1, uPubFind1, uBM661_1;

procedure TBM661.AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
  GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..4] then ExportCellAsString := True;
  if GridCol in [5..6] then ExportCellAsString := False;
end;

procedure TBM661.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM661.btnDetailClick(Sender: TObject);
var
  ARow : integer;
begin
  ARow := grdDetail.Row;
  BM661_1 := TBM661_1.Create(Self);
  try
    BM661_1.PublicBranch := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM661_1.PublicBizCode := grdDetail.Cells[1, ARow];
    BM661_1.PublicBizName := grdDetail.Cells[2, ARow];
    BM661_1.PublicPubCode := grdDetail.Cells[3, ARow];
    BM661_1.PublicFromDate := DateTimeToStr(dtpFromDate.Date);
    BM661_1.PublicToDate := DateTimeToStr(dtpToDate.Date);
    BM661_1.PublicIndex := IntToStr(cmbbxKind.ItemIndex);
    BM661_1.ShowModal;
  finally
    BM661_1.Free;
  end;
end;

procedure TBM661.btnExcelClick(Sender: TObject);
begin
  if SaveDialog1.Execute then AdvGridExcelIO1.XLSExport(SaveDialog1.FileName);
  grdDetail.SetFocus;
end;

procedure TBM661.btnFindClick(Sender: TObject);
var
  i: Integer;
  xFromDate, xToDate: string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail);
  try
    SQLText := 'select b.name as bizname, p.name as pubname, p.pubcode, s.bizcode, '
             + '  sum(s.ea) as sale_ea, sum(s.sale_money) as sale_money '
             + 'from (select * from salede union all select * from tsalede) s, goods g, pub p, biz b '
             + 'where s.salediv_flag in (''1'',''2'') '
             + '  and s.goodscode = g.goodscode '
             + '  and s.bizcode = b.bizcode '
             + '  and g.pubcode = p.pubcode '
             + '  and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' '
             + 'group by b.name, s.bizcode, p.name, p.pubcode '
             + 'order by bizname, bizcode, p.name, p.pubcode ';
    with dm1.OraQuery8, grdDetail do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
        dtpFromDate.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount + 2;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('bizcode').AsString;
          Cells[2, i] := FieldByName('bizname').AsString;
          Cells[3, i] := FieldByName('pubcode').AsString;
          Cells[4, i] := FieldByName('pubname').AsString;
          Floats[5,i] := FieldByName('sale_ea').AsCurrency;
          Floats[6,i] := FieldByName('sale_money').AsCurrency;
          Next;
        end;
        EndUpdate;
        Cells[0,  RowCount-1] := '';
        Cells[1,  RowCount-1] := '합     계';
        Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
        Floats[6, RowCount-1] := ColumnSum(6, 1, RowCount-2);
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

procedure TBM661.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM661.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM661.FormCreate(Sender: TObject);
var
  i, nIndex: Integer;
begin
  nIndex := 0;
  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxBranch.Clear;
    for i := 0 to RecordCount - 1 do begin
      cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      if FieldByName('branchcode').AsString = MainForm.UserBranchCode then
        nIndex := i;
      Next;
    end;
    cmbbxBranch.ItemIndex := nIndex;
  end;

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

procedure TBM661.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5: btnFindClick(Self);
  end;
end;

procedure TBM661.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM661.grdDetailClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdDetail do begin
    SortSettings.Column := ACol;
    QSort;
    AutoNumberCol(0);
  end;
end;

procedure TBM661.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 3]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 6]) then HAlign := taRightJustify;
end;

procedure TBM661.grdDetailGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    1..4 : AStyle := ssAlphabetic;
    5..6 : AStyle := ssFinancial;
  end;
end;

end.
