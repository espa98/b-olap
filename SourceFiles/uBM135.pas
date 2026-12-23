unit uBM135;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass,
  tmsAdvGridExcel;

type
  TBM135 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    cmbbxSelectKind: TComboBox;
    edtFindText: TEdit;
    Label26: TLabel;
    lblBranchName: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    btnPreview: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    Report135: TfrxReport;
    StringDS135: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    MainPanel: TLMDSimplePanel;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    cmbbxSelectBizKind: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure cmbbxSelectKindChange(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure cmbbxSelectKindKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report135GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM135: TBM135;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, uDataUnit;

procedure TBM135.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  //--if GridCol in [1..16] then Format.Format := '#,##0';
end;

procedure TBM135.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..12] then ExportCellAsString := True;
end;

procedure TBM135.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM135.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  grdMain.UnHideColumns(10, 11);
  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.HideColumns(10, 11);
  grdMain.SetFocus;
end;

procedure TBM135.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;
  edtFindText.Text := TrimMASK(edtFindText.Text);
  try
    SQLText := 'select b.bizcode, b.name, b.ceo, b.addr, b.biz_div, b.post, '
             + '  bd.tel1, bd.fax, bd.manager, bd.buy_rate, bd.limit_money, '
             + '  bd.guaranty_money, bd.bizstop_flag, bd.direct_flag, bd.purchase_flag '
             + 'from biz b, (select * from bizde where branchcode = ''' + MainForm.UserBranchCode + ''') bd '
             + 'where b.bizcode = bd.bizcode(+) ';
    case cmbbxSelectBizKind.ItemIndex of
      1 : SQLText := SQLText + ' and b.biz_div in (''1'',''3'') ';
      2 : SQLText := SQLText + ' and b.biz_div in (''2'',''3'') ';
      3 : SQLText := SQLText + ' and b.biz_div = ''3'' ';
    end;
    if cmbbxSelectKind.ItemIndex = 0 then begin
      SQLText := SQLText
               + '  and b.name like ''%' + edtFindText.Text + '%'' ';
    end else begin
      SQLText := SQLText
               + '  and b.bizcode >= ''' + Format('%5.5d', [StrToInt(edtFindText.Text)]) + ''' ';
    end;
    case cmbbxSelectKind.ItemIndex of
      0 : SQLText := SQLText + 'order by b.name ';
      1 : SQLText := SQLText + 'order by b.bizcode ';
    end;
    with dm1.OraQuery3, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('검색조건에 맞는 거래처가 존재하지 않습니다',ddcaution,mb_ok);
        edtFindText.SetFocus;
      end else begin
        RowCount := RecordCount+1;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('bizcode').AsString;
          Cells[2, i] := FieldByName('name').AsString;
          Cells[3, i] := FieldByName('ceo').AsString;
          Cells[4, i] := FieldByName('tel1').AsString;
          Cells[5, i] := FieldByName('fax').AsString;
          Cells[6, i] := FieldByName('manager').AsString;
          Cells[7, i] := FieldByName('buy_rate').AsString;
          case FieldByName('biz_div').AsInteger of
            1 : Cells[8, i] := '매입';
            2 : Cells[8, i] := '매출';
            3 : Cells[8, i] := '매입/매출';
          end;
          Cells[9, i] := '';
          if FieldByName('direct_flag').AsString = '1' then Cells[9, i] := Cells[9, i] + '직거래';
          if FieldByName('limit_money').AsInteger > 0 then begin
            if Length(Cells[9, i]) > 0 then Cells[9, i] := Cells[9, i] + ' , ';
            Cells[9, i] := Cells[9, i] + '한도';
          end;
          if FieldByName('purchase_flag').AsString = '1' then begin
            if Length(Cells[9, i]) > 0 then Cells[9, i] := Cells[9, i] + ' , ';
            Cells[9, i] := Cells[9, i] + '현매';
          end;
          if FieldByName('bizstop_flag').AsString = '1' then Cells[9, i] := '거래종료';
          Cells[10, i] := FieldByName('Addr').AsString;
          Cells[11, i] := Copy(FieldByName('Post').AsString,1,3) + '-' + Copy(FieldByName('Post').AsString,4,6);
          Next;
        end;
        EndUpdate;
        Row := 1;
        SetFocus;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM135.cmbbxSelectKindChange(Sender: TObject);
begin
  edtFindText.Clear;
end;

procedure TBM135.cmbbxSelectKindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM135.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM135.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(10, 11);
end;

procedure TBM135.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM135.FormShow(Sender: TObject);
begin
  lblBranchName.Caption := MainForm.UserBranchName;
  cmbbxSelectBizKind.ItemIndex := 0;
  cmbbxSelectKind.ItemIndex := 0;
  edtFindText.Clear;

  edtFindText.SetFocus;
end;

procedure TBM135.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(10, 11);
    if ACol in [1, 2] then SortSettings.Column := ACol;
    QSort;
    HideColumns(10, 11);
    AutoNumberCol(0);
  end;
end;

procedure TBM135.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 7, 8]) then HAlign := taCenter;
end;

procedure TBM135.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..11 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM135.Report135GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'branch') = 0 then  Value := '지점명 : ' + lblBranchName.Caption;
  if CompareText(VarName, 'kind1') = 0 then  Value := '구분 : ' + cmbbxSelectBizKind.Text;
  if Length(Trim(edtFindText.Text)) = 0 then begin
    if CompareText(VarName, 'kind2') = 0 then  Value := '거래처명 : 전체';
  end else begin
    if CompareText(VarName, 'kind2') = 0 then  Value := '거래처명 : ' + edtFindText.Text;
  end;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS135.RecNo];
  if CompareText(VarName, 'bizcode') = 0 then Value := StringArray[1][StringDS135.RecNo];
  if CompareText(VarName, 'bizname') = 0 then Value := StringArray[2][StringDS135.RecNo];
  if CompareText(VarName, 'ceo') = 0 then Value := StringArray[3][StringDS135.RecNo];
  if CompareText(VarName, 'tel1') = 0 then Value := StringArray[4][StringDS135.RecNo];
  if CompareText(VarName, 'fax') = 0 then Value := StringArray[5][StringDS135.RecNo];
  if CompareText(VarName, 'manager') = 0 then Value := StringArray[6][StringDS135.RecNo];
  if CompareText(VarName, 'rate') = 0 then Value := StringArray[7][StringDS135.RecNo];
  if CompareText(VarName, 'bizkind') = 0 then Value := StringArray[8][StringDS135.RecNo];
  if CompareText(VarName, 'memo') = 0 then Value := StringArray[9][StringDS135.RecNo];
end;

procedure TBM135.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM135.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[4, i];
      StringArray[5, aIndex] := Cells[5, i];
      StringArray[6, aIndex] := Cells[6, i];
      StringArray[7, aIndex] := Cells[7, i];
      StringArray[8, aIndex] := Cells[8, i];
      StringArray[9, aIndex] := Cells[9, i];
    end;
    StringDS135.RangeEnd := reCount;
    StringDS135.RangeEndCount := iRow;
    Report135.ShowReport;
    //--Report135.PrepareReport();
    //--Report135.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM135.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[4, i];
      StringArray[5, aIndex] := Cells[5, i];
      StringArray[6, aIndex] := Cells[6, i];
      StringArray[7, aIndex] := Cells[7, i];
      StringArray[8, aIndex] := Cells[8, i];
      StringArray[9, aIndex] := Cells[9, i];
    end;
    StringDS135.RangeEnd := reCount;
    StringDS135.RangeEndCount := iRow;
    //--Report135.ShowReport;
    Report135.PrepareReport();
    Report135.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

end.
