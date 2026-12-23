unit uBM391;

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
  TBM391 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label34: TLabel;
    edtFindBizName: TEdit;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    edtFindBizCode: TEdit;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnDetail2: TLMDButton;
    btnDetail: TLMDButton;
    Report391: TfrxReport;
    StringDS391: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    cmbbxKind1: TComboBox;
    cmbbxKind: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure btnDetailClick(Sender: TObject);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnDetail2Click(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM391: TBM391;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM392, uBM394;

procedure TBM391.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..11] then Format.Format := '#,##0';
end;

procedure TBM391.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := True;
  if GridCol in [4..11] then ExportCellAsString := False;
end;

procedure TBM391.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM391.btnDetail2Click(Sender: TObject);
var
  ARow : integer;
begin
  ARow := grdMain.Row;
  BM394 := TBM394.Create(Self);
  try
    BM394.PublicBizCode := grdMain.Cells[3, ARow];
    BM394.PublicBizName := grdMain.Cells[2, ARow];
    BM394.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM394.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM394.ShowModal;
  finally
    BM394.Free;
  end;
end;

procedure TBM391.btnDetailClick(Sender: TObject);
begin
  grdMain.OnDblClickCell(Self, grdMain.Row, grdMain.Col);
end;

procedure TBM391.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM391.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('반품일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select b.branchcode, b.nickname as branchname, r.bizcode, z.name as bizname, '
             + '  sum(r.commit_ea) as commit_ea, sum(r.commit_tmoney) as commit_money, '
             + '  sum(r.sellout_ea) as sellout_ea, sum(r.sellout_tmoney) as sellout_money, '
             + '  sum(r.cashbuy_ea) as cashbuy_ea, sum(r.cashbuy_tmoney) as cashbuy_money, '
             + '  sum(r.commit_ea+r.sellout_ea+r.cashbuy_ea) as return_ea, '
             + '  sum(r.commit_tmoney+r.sellout_tmoney+r.cashbuy_tmoney) as return_money '
             + 'from return r, '
             + ' (select * from biz ';
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '  where biz_kind = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + ' ) z , branch b ';
    if cmbbxKind1.ItemIndex = 0 then begin
        SQLText := SQLText
             + 'where r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    end else begin
        SQLText := SQLText
             + 'where r.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    end;
    SQLText := SQLText
             + '  and r.decision_flag = ''1'' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText := SQLText
             + '  and r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
    if Length(Trim(edtFindBizCode.Text)) <> 0 then begin
        SQLText := SQLText
             + '  and z.bizcode = ''' + edtFindBizCode.Text + ''' ';
    end else begin
      if Length(Trim(edtFindBizName.Text)) <> 0 then begin
        SQLText := SQLText
             + '  and z.name like ''%' + edtFindBizName.Text + '%'' ';
      end;
    end;
    SQLText := SQLText
             + '  and r.bizcode = z.bizcode '
             + '  and r.branchcode = b.branchcode '
             + 'group by b.branchcode, b.nickname, r.bizcode, z.name '
             + 'order by bizname, r.bizcode, b.branchcode ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('반품자료가 없습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+3;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := IntToStr(i);
          Cells[1, i+1] := FieldByName('branchname').AsString;
          Cells[2, i+1] := FieldByName('bizname').AsString;
          Cells[3, i+1] := FieldByName('bizcode').AsString;
          Floats[4,i+1] := FieldByName('commit_ea').AsCurrency;
          Floats[5,i+1] := FieldByName('commit_money').AsCurrency;
          Floats[6,i+1] := FieldByName('sellout_ea').AsCurrency;
          Floats[7,i+1] := FieldByName('sellout_money').AsCurrency;
          Floats[8,i+1] := FieldByName('cashbuy_ea').AsCurrency;
          Floats[9,i+1] := FieldByName('cashbuy_money').AsCurrency;

          Floats[10,i+1] := FieldByName('return_ea').AsCurrency;
          Floats[11,i+1] := FieldByName('return_money').AsCurrency;

          Cells[15, i+1] := FieldByName('branchcode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[2, RowCount-1] := '합      계';
        Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
        Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
        Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-2);
        Floats[10,RowCount-1] := ColumnSum(10, 2, RowCount-2);
        Floats[11,RowCount-1] := ColumnSum(11, 2, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdMain.Row := 2;
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM391.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM391.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM391.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(12, 31);
  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0..3]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(4, 0, 2, 1);
    Cells[4, 1] := '수량';
    Cells[5, 1] := '금액';
    MergeCells(6, 0, 2, 1);
    Cells[6, 1] := '수량';
    Cells[7, 1] := '금액';
    MergeCells(8, 0, 2, 1);
    Cells[8, 1] := '수량';
    Cells[9, 1] := '금액';
    MergeCells(10, 0, 2, 1);
    Cells[10, 1] := '수량';
    Cells[11, 1] := '금액';
  end;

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
    cmbbxKind.ItemIndex := 0;
  end;

  cmbbxKind1.ItemIndex := 0;
end;

procedure TBM391.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM391.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindBizCode.Clear;
  edtFindBizName.SetFocus;
end;

procedure TBM391.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdMain.Row := ARow;
  BM392 := TBM392.Create(Self);
  try
    BM392.PublicBranchCode := grdMain.Cells[15, ARow];
    BM392.PublicBizCode := grdMain.Cells[3, ARow];
    BM392.PublicBizName := grdMain.Cells[2, ARow];
    BM392.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM392.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM392.ShowModal;
  finally
    BM392.Free;
  end;
end;

procedure TBM391.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow in [0, 1] then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 3]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..11]) then HAlign := taRightJustify;
end;

end.
