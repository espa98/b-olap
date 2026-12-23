unit uBM392;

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
  TBM392 = class(TForm)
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
    edtFindBizName: TEdit;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    edtFindBizCode: TEdit;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnDetail: TLMDButton;
    Report392: TfrxReport;
    StringDS392: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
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
    PublicBranchCode, PublicBizCode, PublicBizName, PublicFromDate, PublicToDate : string;
    { Public declarations }
  end;

var
  BM392: TBM392;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM293, uBM393;

procedure TBM392.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [3..10] then Format.Format := '#,##0';
end;

procedure TBM392.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..2] then ExportCellAsString := True;
  if GridCol in [3..10] then ExportCellAsString := False;
end;

procedure TBM392.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM392.btnDetailClick(Sender: TObject);
begin
  grdDetail.OnDblClickCell(Self, grdDetail.Row, grdDetail.Col);
end;

procedure TBM392.btnExcelClick(Sender: TObject);
begin
  if grdDetail.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail, AdvGridExcelIO1);
  grdDetail.SetFocus;
end;

procedure TBM392.btnFindClick(Sender: TObject);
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
    SQLText := 'select * '
             + 'from return '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and bizcode = ''' + PublicBizCode + ''' '
             + '  and decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and decision_flag = ''1'' '
             + 'order by reg_date, return_no ';
    with dm1.OraQuery6, grdDetail do begin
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
          Cells[1, i+1] := Copy(FieldByName('decision_date').AsString,1,4) + '-'
                         + Copy(FieldByName('decision_date').AsString,5,2) + '-'
                         + Copy(FieldByName('decision_date').AsString,7,2);
          Cells[2, i+1] := Copy(FieldByName('return_no').AsString,1,8) + '-'
                         + Copy(FieldByName('return_no').AsString,9,4);
          Floats[3,i+1] := FieldByName('commit_ea').AsCurrency;
          Floats[4,i+1] := FieldByName('commit_tmoney').AsCurrency;
          Floats[5,i+1] := FieldByName('sellout_ea').AsCurrency;
          Floats[6,i+1] := FieldByName('sellout_tmoney').AsCurrency;
          Floats[7,i+1] := FieldByName('cashbuy_ea').AsCurrency;
          Floats[8,i+1] := FieldByName('cashbuy_tmoney').AsCurrency;

          Floats[9, i+1] := Floats[3, i+1] + Floats[5, i+1] + Floats[7, i+1];
          Floats[10,i+1] := Floats[4, i+1] + Floats[6, i+1] + Floats[8, i+1];

          Cells[11,i+1] := FieldByName('return_no').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '';
        Cells[1, RowCount-1] := '합  계';
        Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-2);
        Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
        Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
        Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-2);
        Floats[10,RowCount-1] := ColumnSum(10, 2, RowCount-2);
        FloatingFooter.Invalidate;
        Application.ProcessMessages;
      end;
    end;
    Screen.Cursor := crDefault;
    grdDetail.Row := 2;
    grdDetail.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM392.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM392.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM392.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdDetail.HideColumns(11, 31);

  with grdDetail do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0..2]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(3, 0, 2, 1);
    Cells[3, 1] := '수량';
    Cells[4, 1] := '금액';
    MergeCells(5, 0, 2, 1);
    Cells[5, 1] := '수량';
    Cells[6, 1] := '금액';
    MergeCells(7, 0, 2, 1);
    Cells[7, 1] := '수량';
    Cells[8, 1] := '금액';
    MergeCells(9, 0, 2, 1);
    Cells[9, 1] := '수량';
    Cells[10,1] := '금액';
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

procedure TBM392.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM392.FormShow(Sender: TObject);
var
  i , nIndex : integer;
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

procedure TBM392.grdDetailDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdDetail.Row := ARow;
  BM393 := TBM393.Create(Self);
  try
    BM393.PublicBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
    BM393.PublicBizCode := edtFindBizCode.Text;
    BM393.PublicBizName := edtFindBizName.Text;
    BM393.PublicReturnDate := grdDetail.Cells[1, ARow];
    BM393.PublicReturnNo := grdDetail.Cells[11, ARow];
    BM393.ShowModal;
  finally
    BM393.Free;
  end;
end;

procedure TBM392.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0..2]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..10]) then HAlign := taRightJustify;
end;

end.
