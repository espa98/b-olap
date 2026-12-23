unit uBM395;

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
  TBM395 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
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
    Label34: TLabel;
    edtFindPubName: TEdit;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    btnDetail2: TLMDButton;
    btnDetail: TLMDButton;
    Report395: TfrxReport;
    StringDS395: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    cmbbxKind: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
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
  BM395: TBM395;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM396, uBM398;

procedure TBM395.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..11] then Format.Format := '#,##0';
end;

procedure TBM395.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := True;
  if GridCol in [4..11] then ExportCellAsString := False;
end;

procedure TBM395.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM395.btnDetail2Click(Sender: TObject);
var
  ARow : integer;
begin
  ARow := grdMain.Row;
  BM398 := TBM398.Create(Self);
  try
    BM398.PublicPubCode := grdMain.Cells[3, ARow];
    BM398.PublicPubName := grdMain.Cells[2, ARow];
    BM398.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM398.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM398.ShowModal;
  finally
    BM398.Free;
  end;
end;

procedure TBM395.btnDetailClick(Sender: TObject);
begin
  grdMain.OnDblClickCell(Sender, grdMain.Row, grdMain.Col);
end;

procedure TBM395.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM395.btnFindClick(Sender: TObject);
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
    SQLText := 'select b.nickname as branchname, b.branchcode, g.pubcode, g.pubname, '
             + '  sum(decode(r.buydiv_flag, ''1'', r.return_ea, 0)) as return_ea1, '
             + '  sum(decode(r.buydiv_flag, ''1'', r.return_price, 0)) as return_money1, '
             + '  sum(decode(r.buydiv_flag, ''2'', r.return_ea, 0)) as return_ea2, '
             + '  sum(decode(r.buydiv_flag, ''2'', r.return_price, 0)) as return_money2, '
             + '  sum(decode(r.buydiv_flag, ''3'', r.return_ea, 0)) as return_ea3, '
             + '  sum(decode(r.buydiv_flag, ''3'', r.return_price, 0)) as return_money3 '
             + 'from branch b, '
             + ' (select rd.branchcode, rd.goodscode, rd.buydiv_flag, rd.return_ea, rd.return_price '
             + '  from return r, returnde rd '
             + '  where r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '       and r.decision_flag = ''1'' ';
    if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
      SQLText := SQLText
             + '    and r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
    end;
    SQLText := SQLText
             + '    and r.branchcode = rd.branchcode '
             + '    and r.return_no = rd.return_no) r, '
             + ' (select g.goodscode, g.pubcode, p.name as pubname, g.book_or_not '
             + '  from goods g, pub p '
             + '  where g.pubcode = p.pubcode) g '
             + 'where r.branchcode = b.branchcode '
             + '  and r.goodscode = g.goodscode(+) ';
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
             //--+ '  and substr(r.goodscode,1,1) = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    if Length(Trim(edtFindPubName.Text)) <> 0 then begin
      SQLText := SQLText
             + '  and g.pubname like ''%' + edtFindPubName.Text + '%'' ';
    end;
    SQLText := SQLText
             + 'group by b.nickname, b.branchcode, g.pubcode, g.pubname '
             + 'order by pubname, g.pubcode, b.branchcode ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('반품자료가 없습니다.', '확인', MB_OK);
        edtFindPubName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+3;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := IntToStr(i);
          Cells[1, i+1] := FieldByName('branchname').AsString;
          Cells[2, i+1] := FieldByName('pubname').AsString;
          Cells[3, i+1] := FieldByName('pubcode').AsString;
          Floats[4,i+1] := FieldByName('return_ea1').AsCurrency;
          Floats[5,i+1] := FieldByName('return_money1').AsCurrency;
          Floats[6,i+1] := FieldByName('return_ea2').AsCurrency;
          Floats[7,i+1] := FieldByName('return_money2').AsCurrency;
          Floats[8,i+1] := FieldByName('return_ea3').AsCurrency;
          Floats[9,i+1] := FieldByName('return_money3').AsCurrency;

          Floats[10,i+1] := Floats[4, i+1] + Floats[6, i+1] + Floats[8, i+1];
          Floats[11,i+1] := Floats[5, i+1] + Floats[7, i+1] + Floats[9, i+1];

          Cells[14,i+1] := FieldByName('branchcode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[0, RowCount-1] := '';
        Cells[1, RowCount-1] := '합  계';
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

procedure TBM395.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM395.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM395.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(12, 15);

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
end;

procedure TBM395.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM395.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindPubName.SetFocus;
end;

procedure TBM395.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdMain.Row := ARow;
  BM396 := TBM396.Create(Self);
  try
    BM396.PublicBranchCode := grdMain.Cells[14, ARow];
    BM396.PublicPubCode := grdMain.Cells[3, ARow];
    BM396.PublicPubName := grdMain.Cells[2, ARow];
    BM396.PublicFromDate := FormatDateTime('yyyy-mm-dd', dtpFromDate.Date);
    BM396.PublicToDate := FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
    BM396.ShowModal;
  finally
    BM396.Free;
  end;
end;

procedure TBM395.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow in [0, 1] then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 3]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..11]) then HAlign := taRightJustify;
end;

end.
