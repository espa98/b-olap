unit uBM811;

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
  TBM811 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnModify: TLMDButton;
    btnClose: TLMDButton;
    grdMain: TAdvStringGrid;
    Label2: TLabel;
    Label34: TLabel;
    btnFind: TLMDButton;
    Label4: TLabel;
    btnCancel: TLMDButton;
    cmbbxBranch: TComboBox;
    Label1: TLabel;
    Label5: TLabel;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label7: TLabel;
    btnDelayDelete: TLMDButton;
    Label3: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure btnModifyClick(Sender: TObject);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainComboChange(Sender: TObject; ACol, ARow,
      AItemIndex: Integer; ASelection: string);
    procedure btnCancelClick(Sender: TObject);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdMainEnter(Sender: TObject);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnDelayDeleteClick(Sender: TObject);
  private
    { Private declarations }
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM811: TBM811;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM811.btnCancelClick(Sender: TObject);
begin
  btnModify.Tag := 0;
  btnModify.Caption := '수정';
  btnCancel.Enabled := False;
  btnFind.OnClick(Self);
end;

procedure TBM811.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM811.btnDelayDeleteClick(Sender: TObject);
begin
  SQLText := 'select count(*) as r_cnt '
           + 'from request '
           + 'where req_date < ''' + FormatDateTime('yyyymmdd', Now()-3) + ''' '
           + '  and f_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and req_yn in (''1'',''2'') ';
  with dm1.OraQuery4 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if FieldByName('r_cnt').AsInteger > 0 then begin
      if Application.MessageBox(PChar('해당 지점으로 의뢰하신 도서중 3일 이상이 경과한 도서가 있습니다.'
        + Chr(13) + Chr(13) + '삭제 하시겠습니까?'), '확인', MB_YESNO) = IDYES then begin
        dm1.OraSession1.StartTransaction;
        try
          SQLText := 'delete from request '
                   + 'where req_date < ''' + FormatDateTime('yyyymmdd', Now()-3) + ''' '
                   + '  and f_branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                   + '  and req_yn in (''1'',''2'') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
          dm1.OraSession1.Commit;
          Application.MessageBox('의뢰목록 자료가 삭제되었습니다.', '확인', MB_OK);
          btnCancel.OnClick(Self);
        except
          dm1.OraSession1.Rollback;
          Application.MessageBox('의뢰목록 자료 삭제를 실패되었습니다.', '확인', MB_OK);
        end;
      end;
    end else begin
      Application.MessageBox('삭제 대상 자료가 없습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM811.btnFindClick(Sender: TObject);
var
  i: integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;

  GridClear(grdMain);

  SQLText := 'select r.req_date, r.goodscode, g.barcode, g.name as goodsname, p.name as pubname, '
           + '  g.writer, g.price, r.req_ea, r.req_yn, r.special_flag '
           + 'from request r, goods g, pub p '
           + 'where r.f_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and r.t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and r.req_yn in (1, 2) '
           + '  and r.req_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and r.goodscode = g.goodscode '
           + '  and g.pubcode = p.pubcode '
           + 'order by r.req_date, g.name ';
  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := Copy(FieldByName('req_date').AsString, 1, 4) + '-'
                     + Copy(FieldByName('req_date').AsString, 5, 2) + '-'
                     + Copy(FieldByName('req_date').AsString, 7, 2);
        Cells[2, i] := FieldByName('barcode').AsString;
        Cells[3, i] := FieldByName('goodsname').AsString;
        Cells[4, i] := FieldByName('pubname').AsString;
        Cells[5, i] := FieldByName('writer').AsString;
        Floats[6,i] := FieldByName('price').AsCurrency;
        Floats[7,i] := FieldByName('req_ea').asCurrency;
        if FieldByName('req_yn').AsString = '1' then begin
          Cells[8, i] := '대기';
        end else begin
          Cells[8, i] := '등록';
        end;
        AddButton(9, i, 32, 19, '삭제', haCenter, vaCenter);
        Cells[10, i] := FieldByName('goodscode').AsString;
        Cells[11, i] := FieldByName('req_date').AsString;
        Cells[12, i] := FieldByName('special_flag').AsString;
        Next;
      end;
      EndUpdate;
      Row := 1;
      SetFocus;
    end else begin
      RowCount := 2;
      Application.MessageBox('검색된 자료가 없습니다.', '확인', MB_OK);
      dtpFromDate.SetFocus;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM811.btnModifyClick(Sender: TObject);
var
  i : integer;
  xFlag : string;
begin
  if (grdMain.Cells[0, 1] = '') then begin
    grdMain.SetFocus;
    Exit;
  end;

  if btnModify.Caption = '수정' then begin
    btnModify.Tag := 1;
    btnModify.Caption := '수정확인';
    btnCancel.Enabled := True;
    grdMain.SetFocus;
  end else begin
    dm1.OraSession1.StartTransaction;
    try
      with grdMain do begin
        for i := 1 to RowCount-1 do begin

          if Cells[8, i] = '대기' then begin
            xFlag := '1';
          end else if Cells[8, i] = '등록' then begin
            xFlag := '2';
          end;

          SQLText := 'update request set '
                   + '  req_ea = ' + Remove_Comma(Cells[7, i]) + ', '
                   + '  req_yn = ''' + xFlag + ''' '
                   + 'where req_date = ''' + Cells[11, i] + ''' '
                   + '  and goodscode = ''' + Cells[10, i] + ''' '
                   + '  and special_flag = ''' + Cells[12, i] + ''' '
                   + '  and f_branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
        dm1.OraSession1.Commit;
        Application.MessageBox('의뢰목록이 수정되었습니다.', '확인', MB_OK);
        btnCancel.OnClick(Self);
      end;
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('의뢰목록 수정을 실패하였습니다..', '확인', MB_OK);
    end;
  end;
end;

procedure TBM811.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM811.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM811.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(10, 30);

  SQLText := 'select * from branch '
           + 'where branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + 'order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxBranch.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
    cmbbxBranch.ItemIndex := 0;
  end;
end;

procedure TBM811.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM811.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  cmbbxBranch.SetFocus;
end;

procedure TBM811.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM811.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  with grdMain do begin
    if Cells[0, 1] <> '' then begin
      if Application.MessageBox('해당 의뢰목록을 삭제하시겠습니까?', '확인', MB_YESNO) = ID_NO then begin
        grdMain.SetFocus;
        Exit;
      end;

      dm1.OraSession1.StartTransaction;
      try
        SQLText := 'delete from request '
                 + 'where req_date = ''' + Cells[11, ARow] + ''' '
                 + '  and goodscode = ''' + Cells[10, ARow] + ''' '
                 + '  and special_flag = ''' + Cells[12, ARow] + ''' '
                 + '  and f_branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
        dm1.OraSession1.Commit;
        Application.MessageBox('의뢰목록 자료가 삭제되었습니다.', '확인', MB_OK);
      except
        dm1.OraSession1.Rollback;
        Application.MessageBox('의뢰목록 자료 삭제를 실패하였습니다..', '확인', MB_OK);
      end;

      SelectRows(ARow, 1);
      if Trim(SelectedText()) <> '' then begin
        ClearRows(ARow, 1);
        if RowCount > 2 then begin
          RemoveSelectedRows;
          AutoNumberCol(0);
        end;
      end;
    end;
  end;
end;

procedure TBM811.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if btnModify.Tag = 1 then begin
    if (ACol in [7, 8]) and ((ARow > 0) and (ARow <= grdMain.RowCount-1)) then begin
      CanEdit := True;
    end else begin
      CanEdit := False;
    end;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM811.grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  if (ARow > 0) and (ACol = 7) then begin
    if (Value = '') or (Value = '0') then Value := '1';
    grdMain.BeginUpdate;
    grdMain.Floats[7, ARow] := StrToFloat(Value);
    grdMain.EndUpdate;
  end;
  if (ARow > 0) and (ACol = 8) then begin
    if (Value <> '대기') and (Value <> '등록') then Value := '대기';
    grdMain.BeginUpdate;
    grdMain.Cells[8, ARow] := Value;
    grdMain.EndUpdate;
  end;
end;

procedure TBM811.grdMainComboChange(Sender: TObject; ACol, ARow,
  AItemIndex: Integer; ASelection: string);
begin
  with grdMain do begin
    if ACol = 8 then begin
      if ComboBox.ItemIndex = 0 then begin
        Cells[ACol, ARow] := '대기'
      end else if ComboBox.ItemIndex = 1 then begin
        Cells[ACol, ARow] := '등록'
      end;
      Keybd_Event(VK_Return, 0, 0, 0);
    end;
  end;
end;

procedure TBM811.grdMainEnter(Sender: TObject);
begin
  grdMain.SelectRange(7, 7, grdMain.Row, grdMain.Row);
end;

procedure TBM811.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 2, 8]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [6, 7]) then hAlign := taRightJustify;
end;

procedure TBM811.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 0) and (ACol in [7, 8]) then ABrush.Color := clInfoBk;
end;

procedure TBM811.grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if (ARow > 0) and (ACol = 7) then AEditor := edFloat;
  if (ARow > 0) and (ACol = 8) then begin
    AEditor := edComboList;
    with grdMain do begin
      ClearComboString();
      Combobox.Items.Add('대기');
      Combobox.Items.Add('등록');
      Combobox.ItemIndex := 0;
    end;
  end;
end;

procedure TBM811.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnModify]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
