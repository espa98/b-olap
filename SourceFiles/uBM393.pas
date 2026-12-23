unit uBM393;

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
  TBM393 = class(TForm)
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
    Label44: TLabel;
    dtpReturnDate: TDateTimePicker;
    Label34: TLabel;
    edtFindBizName: TEdit;
    cmbbxBranch: TComboBox;
    grdDetail2: TAdvStringGrid;
    Label8: TLabel;
    edtFindBizCode: TEdit;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    edtReturnNo: TEdit;
    Report393: TfrxReport;
    StringDS393: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
  public
    PublicBranchCode, PublicBizCode, PublicBizName, PublicReturnDate, PublicReturnNo : string;
    { Public declarations }
  end;

var
  BM393: TBM393;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM393.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [6..9] then Format.Format := '#,##0';
end;

procedure TBM393.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 3..5] then ExportCellAsString := True;
  if GridCol in [4, 6..9] then ExportCellAsString := False;
end;

procedure TBM393.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM393.btnExcelClick(Sender: TObject);
begin
  if grdDetail2.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail2, AdvGridExcelIO1);
  grdDetail2.SetFocus;
end;

procedure TBM393.btnFindClick(Sender: TObject);
var
  i : integer;
  xReturnDate : string;
begin
  xReturnDate := FormatDateTime('yyyymmdd', dtpReturnDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail2);
  try
    SQLText := 'select r.branchcode, r.return_no, r.goodscode, r.goods_index, r.price, '
           + '  r.buy_rate, r.return_cost, r.return_ea, r.return_price, r.buydiv_flag, '
           + '  g.name as goodsname, p.name as pubname, g.book_or_not '
           + 'from returnde r, goods g, pub p '
           + 'where r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and r.return_no = ''' + edtReturnNo.Text + ''' '
           + '  and g.pubcode = p.pubcode '
           + '  and r.goodscode = g.goodscode '
           + 'order by r.goods_index ';
    with dm1.OraQuery8, grdDetail2 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('반품자료가 없습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('goodsname').AsString;
          Cells[2, i] := FieldByName('pubname').AsString;
          case FieldByName('buydiv_flag').Asinteger of
            1 : Cells[3, i] := '위탁';
            2 : Cells[3, i] := '매절';
            3 : Cells[3, i] := '현매';
          end;
          Floats[4, i] := FieldByName('price').AsCurrency;
          Floats[5, i] := FieldByName('buy_rate').AsCurrency;
          Floats[6, i] := FieldByName('return_cost').AsCurrency;
          Floats[7, i] := FieldByName('return_ea').AsCurrency;
          Floats[8, i] := FieldByName('return_price').AsCurrency;
          Next;
        end;
        EndUpdate;
        Cells[0, RowCount-1] := '';
        Cells[1, RowCount-1] := '합     계';
        Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
        Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
        FloatingFooter.Invalidate;
        Application.ProcessMessages;
      end;
    end;
    Screen.Cursor := crDefault;
    grdDetail2.Row := 1;
    grdDetail2.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM393.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM393.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM393.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM393.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM393.FormShow(Sender: TObject);
var
  i , nIndex : integer;
begin
  if Length(Trim(PublicBizCode)) <> 0 then begin
    for i := 0 to cmbbxBranch.Items.Count-1 do begin
      if IntToStr(Integer(cmbbxBranch.Items.Objects[i])) = PublicBranchCode then nIndex := i;
    end;
    cmbbxBranch.ItemIndex := nIndex;
    edtFindBizName.Text := PublicBizName;
    edtFindBizCode.Text := PublicBizCode;
    dtpReturnDate.Date := StrToDateTime(PublicReturnDate);
    edtReturnNo.Text := PublicReturnNo;
    btnFind.OnClick(Self);
  end else begin
    edtFindBizName.Clear;
    edtFindBizCode.Clear;
    dtpReturnDate.Date := Now;
    edtReturnNo.Clear;
    edtFindBizName.SetFocus;
  end;
end;

procedure TBM393.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 3, 5]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..9]) then HAlign := taRightJustify;
end;

end.
