unit uBM396;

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
  TBM396 = class(TForm)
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
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label34: TLabel;
    edtFindPubName: TEdit;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    edtFindPubCode: TEdit;
    btnDetail: TLMDButton;
    Report396: TfrxReport;
    StringDS396: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure btnDetailClick(Sender: TObject);
    procedure grdDetailDblClickCell(Sender: TObject; ARow, ACol: Integer);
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
    PublicBranchCode, PublicPubCode, PublicPubName, PublicFromDate, PublicToDate : string;
  end;

var
  BM396: TBM396;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM397;

procedure TBM396.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..11] then Format.Format := '#,##0';
end;

procedure TBM396.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := True;
  if GridCol in [4..11] then ExportCellAsString := False;
end;

procedure TBM396.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM396.btnDetailClick(Sender: TObject);
begin
  grdDetail.OnDblClickCell(Sender, grdDetail.Row, grdDetail.Col);
end;

procedure TBM396.btnExcelClick(Sender: TObject);
begin
  if grdDetail.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail, AdvGridExcelIO1);
  grdDetail.SetFocus;
end;

procedure TBM396.btnFindClick(Sender: TObject);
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
  GridClear(grdDetail);
  try
    SQLText := 'select r.return_no, r.decision_date, z.name as bizname, p.pubcode, '
             + '  sum(decode(rd.buydiv_flag, ''1'', rd.return_ea, 0)) as return_ea1, '
             + '  sum(decode(rd.buydiv_flag, ''1'', rd.return_price, 0)) as return_money1, '
             + '  sum(decode(rd.buydiv_flag, ''2'', rd.return_ea, 0)) as return_ea2, '
             + '  sum(decode(rd.buydiv_flag, ''2'', rd.return_price, 0)) as return_money2, '
             + '  sum(decode(rd.buydiv_flag, ''3'', rd.return_ea, 0)) as return_ea3, '
             + '  sum(decode(rd.buydiv_flag, ''3'', rd.return_price, 0)) as return_money3 '
             + 'from return r, returnde rd, goods g, pub p, biz z '
             + 'where r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and r.decision_flag = ''1'' '
             + '  and p.pubcode = ''' + PublicPubCode + ''' '
             + '  and r.branchcode = rd.branchcode '
             + '  and r.return_no = rd.return_no '
             + '  and rd.goodscode = g.goodscode '
             + '  and g.pubcode = p.pubcode '
             + '  and r.bizcode = z.bizcode '
             + 'group by r.return_no, r.decision_date, z.name, p.pubcode '
             + 'order by r.decision_date, r.return_no ';
    with dm1.OraQuery8, grdDetail do begin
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
          Cells[1, i+1] := Copy(FieldByName('decision_date').AsString,1,4) + '-'
                         + Copy(FieldByName('decision_date').AsString,5,2) + '-'
                         + Copy(FieldByName('decision_date').AsString,7,2);
          Cells[2, i+1] := FieldByName('return_no').AsString;
          Cells[3, i+1] := FieldByName('bizname').AsString;
          Floats[4,i+1] := FieldByName('return_ea1').AsCurrency;
          Floats[5,i+1] := FieldByName('return_money1').AsCurrency;
          Floats[6,i+1] := FieldByName('return_ea2').AsCurrency;
          Floats[7,i+1] := FieldByName('return_money2').AsCurrency;
          Floats[8,i+1] := FieldByName('return_ea3').AsCurrency;
          Floats[9,i+1] := FieldByName('return_money3').AsCurrency;

          Floats[10,i+1] := Floats[4, i+1] + Floats[6, i+1] + Floats[8, i+1];
          Floats[11,i+1] := Floats[5, i+1] + Floats[7, i+1] + Floats[9, i+1];

          Cells[14,i+1] := FieldByName('return_no').AsString;
          Cells[15,i+1] := FieldByName('pubcode').AsString;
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
    grdDetail.Row := 2;
    grdDetail.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM396.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM396.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM396.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdDetail.HideColumns(12, 31);

  with grdDetail do begin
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
end;

procedure TBM396.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM396.FormShow(Sender: TObject);
var
  i , nIndex : integer;
begin
  if Length(Trim(PublicPubCode)) <> 0 then begin
    nIndex := 0;
    for i := 0 to cmbbxBranch.Items.Count-1 do begin
      if IntToStr(Integer(cmbbxBranch.Items.Objects[i])) = PublicBranchCode then nIndex := i;
    end;
    cmbbxBranch.ItemIndex := nIndex;
    edtFindPubName.Text := PublicPubName;
    edtFindPubCode.Text := PublicPubCode;
    dtpFromDate.Date := StrToDate(PublicFromDate);
    dtpToDate.Date := StrToDate(PublicToDate);
    btnFind.OnClick(Self);
  end else begin
    dtpFromDate.Date := Now();
    dtpToDate.Date := Now();
    edtFindPubName.Clear;
    edtFindPubCode.Clear;
    edtFindPubName.SetFocus;
  end;
end;

procedure TBM396.grdDetailDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdDetail.Row := ARow;
  BM397 := TBM397.Create(Self);
  try
    BM397.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM397.PublicPubCode := edtFindPubCode.Text;
    BM397.PublicPubName := edtFindPubName.Text;
    BM397.PublicDecisionDate := grdDetail.Cells[1, ARow];
    BM397.PublicReturnNo := grdDetail.Cells[14, ARow];
    BM397.ShowModal;
  finally
    BM397.Free;
  end;
end;

procedure TBM396.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0..2]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..11]) then HAlign := taRightJustify;
end;

end.
