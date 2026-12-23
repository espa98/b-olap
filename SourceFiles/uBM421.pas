unit uBM421;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox;

type
  TBM421 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    grdMain: TAdvStringGrid;
    Label2: TLabel;
    Label34: TLabel;
    edtFindBizName: TEdit;
    Label4: TLabel;
    dtpRegDate: TDateTimePicker;
    btnGoodsDelete: TLMDButton;
    btnRegist: TLMDButton;
    Label1: TLabel;
    edtFindBizCode: TEdit;
    Label3: TLabel;
    edtFindRate: TEdit;
    Label12: TLabel;
    memMemo: TMemo;
    Label5: TLabel;
    Label6: TLabel;
    grdDelete: TAdvStringGrid;
    edtFindDeliNo: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure dtpRegDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindRateKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainCanDeleteRow(Sender: TObject; ARow: Integer;
      var CanDelete: Boolean);
    procedure grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure btnGoodsDeleteClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
  private
    { Private declarations }
    procedure DataFetch;
    procedure UpdateSummary;
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
    OpenState : string;
  end;

var
  BM421: TBM421;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_0, GUnit_3, GUnit_4, uDataUnit, uBizFind2, uGoodsFind3;

procedure TBM421.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM421.btnGoodsDeleteClick(Sender: TObject);
var
  Allow : Boolean;
begin
  if Length(grdMain.Cells[1, 1]) = 0 then Exit;
  grdMain.OnCanDeleteRow(Self, grdMain.Row, Allow);
end;

procedure TBM421.btnRegistClick(Sender: TObject);
var
  i : integer;
  xBizCode, xBuyDiv : string;
  xDeli_Index, xBuyRate, xDeli_Ea : integer;
  xDupdown_Ea : Extended;
begin
  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    Application.MessageBox('매출처를 선택해 주세요.', '확인', MB_OK);
    edtFindBizName.SetFocus;
    Exit;
  end;
  if Length(Trim(edtFindRate.Text)) = 0 then begin
    Application.MessageBox('매출율이 0%로 지정되어 있습니다.', '확인', MB_OK);
    edtFindRate.SetFocus;
    Exit;
  end;

  for i := 1 to grdMain.RowCount-2 do begin
    if grdMain.Cells[7, i] = '0' then begin
      Application.MessageBox('반입수량이 0인 상품이 존재합니다.', '확인', MB_OK);
      grdMain.SelectRange(7, 7, i, i);
      Exit;
    end;
  end;

  dm1.OraSession1.StartTransaction;
  try
    with grdMain do begin
      SQLText := 'update delivery set '
               + '  in_totalmoney = ' + CurrToStr(Floats[8, RowCount-1]) + ', '
               + '  memo = ''' + memMemo.Text + ''' '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and deli_no = ''' + edtFindDeliNo.Text + '''';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      //--Delete
      for i := 1 to grdDelete.RowCount-1 do begin
        if Length(grdDelete.Cells[0, i]) = 0 then Continue;
        SQLText := 'delete from deliveryde '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and deli_no = ''' + edtFindDeliNo.Text + ''' '
                 + '  and org_index = ' + grdDelete.Cells[0, i] + ' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;

      for i := 1 to RowCount-2 do begin
        xDupdown_Ea := Floats[7, i] - Floats[18, i];

        SQLText := 'update deliveryde set '
                 + '  offerrate = ' + Cells[5, i] + ', '
                 + '  offercost = ' + FloatToStr(Floats[6, i]) + ', '
                 + '  deli_ea = deli_ea + ' + FloatToStr(xDupdown_Ea) + ' '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and deli_no = ''' + edtFindDeliNo.Text + ''' '
                 + '  and deli_index = ' + Cells[20, i];
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('반입서를 수정하였습니다.', '확인', MB_OK);
      DataFetch;
    end;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('반입서 수정에 실패했습니다.', '확인', MB_OK);
  end;
end;

procedure TBM421.DataFetch;
var
  i : integer;
begin
  SQLText := 'select branchcode, goodscode, deli_index, goodsname, pubcode, pubname, writer, '
           + '  sum(deli_ea) deli_ea, sum(summary_ea) summary_ea, sum(deli_ea*offercost) smoney, '
           + '  offercost, price, offerrate, force_flag '
           + 'from deliveryde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and deli_no = ''' + edtFindDeliNo.Text + ''' '
           + 'group by branchcode, goodscode, deli_index, goodsname, pubcode, pubname, writer, '
           + ' offercost, price, offerrate, force_flag '
           + 'order by deli_index ';
  with dm1.OraQuery4, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Application.MessageBox('해당 납품서에 등록 상품이 없습니다.',ddinformation,MB_OK);
      Exit;
    end;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Cells[3, i] := FieldByName('writer').AsString;
      Floats[4,i] := FieldByName('price').AsCurrency;
      Cells[5, i] := FieldByName('offerrate').AsString;
      Floats[6,i] := FieldByName('offercost').AsCurrency;
      Floats[7,i] := FieldByName('deli_ea').AsCurrency;
      Floats[8,i] := FieldByName('smoney').AsCurrency;

      Cells[11,i] := FieldByName('goodscode').AsString;
      Cells[12,i] := FieldByName('pubcode').AsString;
      Cells[13,i] := FieldByName('force_flag').AsString;
      Cells[14,i] := '0';
      Cells[15,i] := '0';

      Cells[16, i] := FieldByName('offerrate').AsString;
      Floats[17,i] := FieldByName('offercost').AsCurrency;
      Floats[18,i] := FieldByName('deli_ea').AsCurrency;
      Cells[20, i] := FieldByName('deli_index').AsString;
      Next;
    end;
    EndUpdate;
    UpdateSummary;
    SetFocus;
    SelectRange(7, 7, Row, Row);
  end;
end;

procedure TBM421.dtpRegDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender As TWinControl, True, True);
  end;
end;

procedure TBM421.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
end;

procedure TBM421.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtFindBizName.Text)) = 0  then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from biz where name Like ''' + Trim(edtFindBizName.Text) + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtFindBizName.Text := FieldByName('name').AsString;
        edtFindBizCode.Text := FieldByName('bizcode').AsString;
      end else begin
        BizFind2 := TBizFind2.Create(Self);
        try
          BizFind2.txtSelectName := edtFindBizName.Text;
          BizFind2.ShowModal;
        finally
          if BizFind2.ModalResult = mrOk then begin
            Self.edtFindBizName.Text := BizFind2.txtSelectName;
            Self.edtFindBizCode.Text := BizFind2.txtSelectCode;
          end else begin
            Self.edtFindBizName.Clear;
            Self.edtFindBizCode.Clear;
          end;
          BizFind2.Free;
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM421.edtFindRateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    grdMain.SetFocus;
  end;
end;

procedure TBM421.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM421.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  {
  with grdMain do begin
    if Length(Cells[1, 1]) = 0 then begin
      CanClose := True;
    end else begin
      Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
      CanClose := False;
    end;
  end;
  }
end;

procedure TBM421.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(9, 30);
end;

procedure TBM421.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F8 : btnRegistClick(Self);
    VK_F9 : btnCloseClick(Self);
  end;
end;

procedure TBM421.FormShow(Sender: TObject);
begin
  DataFetch;
end;

procedure TBM421.grdMainCanDeleteRow(Sender: TObject; ARow: Integer;
  var CanDelete: Boolean);
begin
  if (grdMain.Cells[9, 1] = '') and (grdMain.Cells[1, 1] = '') then begin
    CanDelete := False;
    Exit;
  end;

  if Application.MessageBox('해당 항목을 삭제 하시겠습니까?', '확인', MB_YESNO) = IDNO then begin
    CanDelete := False;
  end else begin
    CanDelete := True;

    grdMain.SelectRows(ARow, 1);
    with grdMain do begin
      if Trim(SelectedText()) <> '' then begin
        if grdMain.Cells[14, ARow] = '0' then begin
          if Length(grdDelete.Cells[0, 1]) <> 0 then grdDelete.AddRow;
          grdDelete.Cells[0, grdDelete.RowCount-1] := grdMain.Cells[20, ARow];
        end;
        ClearRows(ARow, 1);
        if RowCount > 3 then begin
          RemoveSelectedRows;
          AutoNumberCol(0);
        end;
      end;
    end;
    UpdateSummary;
    grdMain.SetFocus;
  end;
end;

procedure TBM421.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ACol in [5..7]) and ((ARow > 0) and (ARow <= grdMain.RowCount-1)) then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM421.grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  if ACol in [6..7] then begin
    if Value = '' then Value := '0';
  end;
  UpdateSummary;
end;

procedure TBM421.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [4..9]) then hAlign := taRightJustify;
end;

procedure TBM421.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol in [5..7]) and (ARow <> 0) and (ARow <> grdMain.RowCount-1) then begin
    ABrush.Color := clYellow;
    AFont.Color := clRed;
  end;
  if grdMain.Cells[13, ARow] = '1' then begin
    if (ARow <> 0) and (ARow <> grdMain.RowCount-1) then ABrush.Color := $0004DCFB;
  end;
end;

procedure TBM421.grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if ACol in [5..7] then AEditor := edPositiveNumeric;
end;

procedure TBM421.grdMainKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
    with grdMain do begin
      BeginUpdate;
      if Col = 6 then begin
        Cells[5, Row] := FormatFloat('##0.##',Floats[6, Row] / Floats[4, Row] * 100);
        Floats[8, Row] := Floats[6, Row] * Floats[7, Row];
      end else if Col = 7 then begin
        Floats[8, Row] := Floats[6, Row] * Floats[7, Row];
      end else if Col = 5 then begin
        Floats[6, Row] := Floats[4, Row] * Floats[5, Row] / 100;
        Floats[8, Row] := Floats[6, Row] * Floats[7, Row];
      end;
      EndUpdate;
      UpdateSummary;
    end;
  end;
end;

procedure TBM421.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM421.UpdateSummary;
begin
  with grdMain do begin
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합     계';
    Cells[2, RowCount-1] := '등록종수 = ' + FormatFloat('#,##0',RowCount-2) + ' 종';
    Cells[3, RowCount-1] := '';
    Cells[4, RowCount-1] := '';
    Cells[5, RowCount-1] := '';
    Cells[6, RowCount-1] := '';
    Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
    FloatingFooter.Invalidate;
  end;
end;

end.
