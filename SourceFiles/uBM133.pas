unit uBM133;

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
  TBM133 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    DetailPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label4: TLabel;
    Label5: TLabel;
    Detail1Panel: TPanel;
    Label23: TLabel;
    cmbbxSelectKind: TComboBox;
    edtFindText: TEdit;
    btnFind: TButton;
    Label26: TLabel;
    lblBranchName: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    btnPrint: TLMDButton;
    Label1: TLabel;
    Detail2Panel: TPanel;
    Label22: TLabel;
    grdDetail1: TAdvStringGrid;
    TransPanel: TLMDSimplePanel;
    Label24: TLabel;
    MainBizCaption: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    edtDetailBizName1: TEdit;
    edtDetailTransName1: TEdit;
    Panel1: TPanel;
    btnTransModify: TButton;
    btnTransCancel: TButton;
    edtDetailBizCode1: TEdit;
    edtDetailTransCode1: TEdit;
    grdDetail2: TAdvStringGrid;
    TransBackPanel: TLMDSimplePanel;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    edtDetailBizName2: TEdit;
    edtDetailTransName2: TEdit;
    Panel2: TPanel;
    btnTransBackModify: TButton;
    btnTransBackCancel: TButton;
    edtDetailBizCode2: TEdit;
    edtDetailTransCode2: TEdit;
    cmbbxDetailBranch: TComboBox;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    ManagePanel: TLMDSimplePanel;
    Label10: TLabel;
    lblManageLabel: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label18: TLabel;
    edtMainTransCode: TEdit;
    edtmainTransName: TEdit;
    Panel3: TPanel;
    btnRegist: TButton;
    btnCancel: TButton;
    edtMainManager: TEdit;
    edtMainTel: TEdit;
    lblBizCount: TLabel;
    btnAddTrans: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnFindClick(Sender: TObject);
    procedure cmbbxSelectKindChange(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetail1ButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnTransCancelClick(Sender: TObject);
    procedure edtDetailTransName1Exit(Sender: TObject);
    procedure edtDetailTransName1KeyPress(Sender: TObject; var Key: Char);
    procedure btnTransModifyClick(Sender: TObject);
    procedure edtFindTextKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetail2ButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure cmbbxDetailBranchChange(Sender: TObject);
    procedure edtDetailTransName2Exit(Sender: TObject);
    procedure edtDetailTransName2KeyPress(Sender: TObject; var Key: Char);
    procedure btnTransBackCancelClick(Sender: TObject);
    procedure btnTransBackModifyClick(Sender: TObject);
    procedure btnAddTransClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
  private
    { Private declarations }
    nMainKind : integer;
    procedure InitDataFetch;
    procedure DetailDataFetch(nKind, iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM133: TBM133;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, uTransFind, uDataUnit;

procedure TBM133.btnAddTransClick(Sender: TObject);
begin
  MainPanel.Enabled := True;
  ManagePanel.Visible := True;
  lblManageLabel.Caption := '배 본 처 관 리 - 등 록';
  btnRegist.Caption := '등록';
  nMainKind := 1;
  edtMainTransCode.Clear;
  edtMainTransName.Clear;
  edtMainManager.Clear;
  edtMainTel.Clear;

  edtMainTransName.SetFocus;
end;

procedure TBM133.btnCancelClick(Sender: TObject);
begin
  ManagePanel.Visible := False;
  MainPanel.Enabled := True;
end;

procedure TBM133.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM133.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  edtFindText.Text := TrimMASK(edtFindText.Text);
  try
    SQLText := 'select * from trans '
             + 'where name like ''' + edtFindText.Text + '%'' '
             + 'order by name ';
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        InitDataFetch;
      end else begin
        grdMain.RowCount := 2;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    grdMain.OnRowChanging(grdMain, 0, 1, Allow);
  end;
end;

procedure TBM133.btnRegistClick(Sender: TObject);
var
  xRegDate, xModDate : string;
begin
  if Length(edtmainTransName.Text) = 0 then begin
    Application.MessageBox('배본처명은 필수 입력사항입니다.', '경고', MB_OK);
    Exit;
  end;

  if nMainKind = 1 then begin
    SQLText := 'select max(transcode) as maxcode from trans ';
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if (RecordCount = 0) or (FieldByname('MaxCode').AsString = '') then begin
        edtMainTransCode.Text := '001';
      end else begin
        edtMainTransCode.Text := Format('%3.3d', [StrToInt(FieldByname('MaxCode').AsString) + 1]);
      end;
    end;
    xRegDate := FormatDateTime('yyyymmdd', Now());
    xModDate := '';
  end else if nMainKind = 2 then begin
    xRegDate := '';
    xModDate := FormatDateTime('yyyymmdd', Now());
  end else if nMainKind = 3 then begin
    xRegDate := '';
    xModDate := '';
  end;

  dm1.OraSession1.StartTransaction;
  try
    if nMainKind = 1 then begin
      SQLText := 'insert into trans (transcode, name, tel, manager, reg_date, mod_date, emp_no) '
               + 'values ('
               + ' ''' + edtMainTransCode.Text + ''', '
               + ' ''' + edtMainTransName.Text + ''', '
               + ' ''' + edtMainTel.Text + ''', '
               + ' ''' + edtMainManager.Text + ''', '
               + ' ''' + xRegDate + ''', '
               + ' ''' + xModDate + ''', '
               + ' ''' + MainForm.UserCode + ''') ';
    end else if nMainKind = 2 then begin
      SQLText := 'update trans set '
               + ' name = ''' + edtMainTransName.Text + ''', '
               + ' tel = ''' + edtMainTel.Text + ''', '
               + ' manager = ''' + edtMainManager.Text + ''', '
               + ' mod_date = ''' + xModDate + ''', '
               + ' emp_no = ''' + MainForm.UserCode + ''' '
               + 'where transcode = ''' + edtMainTransCode.Text + ''' ';
    end else if nMainKind = 3 then begin
      SQLText := 'delete from trans where transcode = ''' + edtMainTransCode.Text + ''' ';
    end;
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    if nMainKind = 1 then begin
      edtFindText.Text := edtMainTransName.Text;
      Application.MessageBox('배본처 정보를 등록하였습니다.', '확인', MB_OK);
    end else if nMainKind = 2 then begin
      Application.MessageBox('배본처 정보를 수정하였습니다.', '확인', MB_OK);
    end else if nMainKind = 3 then begin
      Application.MessageBox('배본처 정보를 삭제하였습니다.', '확인', MB_OK);
    end;

  except
    dm1.OraSession1.Rollback;
    if nMainKind = 1 then begin
      Application.MessageBox('배본처 정보 등록에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 2 then begin
      Application.MessageBox('배본처 정보 수정에 실패하였습니다.', '확인', MB_OK);
    end else if nMainKind = 3 then begin
      Application.MessageBox('배본처 정보 삭제에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
  ManagePanel.Visible := False;
  MainPanel.Enabled := True;
  btnFind.OnClick(Self);
end;

procedure TBM133.btnTransCancelClick(Sender: TObject);
var
  Allow : Boolean;
begin
  TransPanel.Visible := False;
  MainPanel.Enabled := True;
  grdMain.OnRowChanging(grdMain, 0, grdMain.Row, Allow);
end;

procedure TBM133.btnTransBackModifyClick(Sender: TObject);
begin
  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'update bizde set '
             + 'transback = ''' + edtDetailTransCode2.Text + ''' '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxDetailBranch.Items.Objects[cmbbxDetailBranch.ItemIndex])) + ''' '
             + '  and bizcode = ''' + edtDetailBizCode2.Text + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('배송처 정보를 수정하였습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('배송처 정보 수정에 실패하였습니다.', '확인', MB_OK);
  end;
  btnTransBackCancel.OnClick(self);
end;

procedure TBM133.btnTransBackCancelClick(Sender: TObject);
var
  Allow : Boolean;
begin
  TransBackPanel.Visible := False;
  MainPanel.Enabled := True;
  grdMain.OnRowChanging(grdMain, 0, grdMain.Row, Allow);
end;

procedure TBM133.btnTransModifyClick(Sender: TObject);
begin
  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'update bizde set '
             + 'trans = ''' + edtDetailTransCode1.Text + ''' '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxDetailBranch.Items.Objects[cmbbxDetailBranch.ItemIndex])) + ''' '
             + '  and bizcode = ''' + edtDetailBizCode1.Text + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('배본처 정보를 수정하였습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('배본처 정보 수정에 실패하였습니다.', '확인', MB_OK);
  end;
  btnTransCancel.OnClick(self);
end;

procedure TBM133.cmbbxDetailBranchChange(Sender: TObject);
begin
  DetailDataFetch(2, grdMain.Row);
end;

procedure TBM133.cmbbxSelectKindChange(Sender: TObject);
begin
  edtFindText.Clear;
end;

procedure TBM133.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM133.FormCreate(Sender: TObject);
var
  i : integer;
begin
  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxDetailBranch.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxDetailBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
  end;
end;

procedure TBM133.FormShow(Sender: TObject);
begin
  lblBranchName.Caption := MainForm.UserBranchName;
  ManagePanel.Visible := False;
  TransPanel.Visible := False;
  TransBackPanel.Visible := False;
  cmbbxSelectKind.ItemIndex := 0;
  edtFindText.Clear;

  edtFindText.SetFocus;
end;

procedure TBM133.grdDetail1ButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 5) then begin
    MainPanel.Enabled := False;
    TransPanel.Visible := True;
    edtDetailBizCode1.Text := grdDetail1.Cells[1, ARow];
    edtDetailBizName1.Text := grdDetail1.Cells[2, ARow];
    edtDetailTransCode1.Clear;
    edtDetailTransName1.Clear;
  end;
  edtDetailTransName1.SetFocus;
end;

procedure TBM133.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 3, 4]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2]) then HAlign := taLeftJustify;
end;

procedure TBM133.grdDetail2ButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 5) then begin
    MainPanel.Enabled := False;
    TransBackPanel.Visible := True;
    edtDetailBizCode2.Text := grdDetail2.Cells[1, ARow];
    edtDetailBizname2.Text := grdDetail2.Cells[2, ARow];
    edtDetailTransCode2.Clear;
    edtDetailTransName2.Clear;
  end;
  edtDetailTransName2.SetFocus;
end;

procedure TBM133.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  isData : Boolean;
begin
  isData := True;
  if (ARow > 0) and (ACol = 6) then begin
    try
      SQLText := 'select * from bizde '
               + 'where exists (select * from trans '
               + '              where transcode = ''' + grdMain.Cells[1, ARow] + ''' '
               + '                and bizde.trans = transcode '
               + '              union all '
               + '              select * from trans '
               + '              where transcode = ''' + grdMain.Cells[1, ARow] + ''' '
               + '                and bizde.transback = transcode) ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (RecordCount > 0) then begin
          Application.MessageBox('해당 배본처에 거래처정보가 연결되어 있습니다.', '확인', MB_OK);
          isData := False;
        end;
      end;
    finally

    end;
  end;

  if isData then begin
    MainPanel.Enabled := True;
    ManagePanel.Visible := True;
    edtMainTransCode.Text := grdMain.Cells[1, ARow];
    edtMainTransName.Text := grdMain.Cells[2, ARow];
    edtMainManager.Text := grdMain.Cells[3, ARow];
    edtMainTel.Text := grdMain.Cells[4, ARow];

    if (ARow > 0) and (ACol = 5) then begin
      btnRegist.Caption := '수정';
      lblManageLabel.Caption := '배 본 처 관 리 - 수 정';
      nMainKind := 2;
      edtMainTransName.SetFocus;
    end else if (ARow > 0) and (ACol = 6) then begin
      btnRegist.Caption := '삭제';
      lblManageLabel.Caption := '배 본 처 관 리 - 삭 제';
      nMainKind := 3;
    end;
  end;
end;

procedure TBM133.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    if ACol in [1, 2] then SortSettings.Column := ACol;
    QSort;
    AutoNumberCol(0);
  end;
  grdMain.OnRowChanging(grdMain, 0, grdMain.Row, Allow);
end;

procedure TBM133.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 5, 6]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..4]) then HAlign := taLeftJustify;
end;

procedure TBM133.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..4 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM133.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  DetailDataFetch(1, NewRow);
  grdMain.SetFocus;
end;

procedure TBM133.InitDataFetch;
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  with dm1.OraQuery1, grdMain do begin
    First;
    BeginUpdate;
    RowCount := RecordCount + 1;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('transcode').AsString;
      Cells[2, i] := FieldByName('name').AsString;
      Cells[3, i] := FieldByName('manager').AsString;
      Cells[4, i] := FieldByName('tel').AsString;
      AddButton(5, i, 30, 19, '수정', haCenter, vaCenter);
      AddButton(6, i, 30, 19, '삭제', haCenter, vaCenter);
      Next;
    end;
    EndUpdate;
    lblBizCount.caption := '배본(송)처수 : ' + IntToStr(grdMain.RowCount-1) + '개';
  end;
end;

procedure TBM133.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdDetail1.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM133.DetailDataFetch(nKind, iRow: Integer);
var
  i, nIndex : integer;
  xBranchCode : string;
begin
  Screen.Cursor := crSQLWait;

  if nKind = 1 then begin
    nIndex := 0;
    for i := 0 to cmbbxDetailBranch.Items.Count-1 do begin
      if IntToStr(Integer(cmbbxDetailBranch.Items.Objects[i])) = MainForm.UserBranchCode then nIndex := i;
    end;
    cmbbxDetailBranch.ItemIndex := nIndex;
    xBranchCode := MainForm.UserBranchCode;
  end else begin
    xBranchCode := IntToStr(Integer(cmbbxDetailBranch.Items.Objects[cmbbxDetailBranch.ItemIndex]));
  end;

  GridClear(grdDetail1);
  try
    SQLText := 'select b.bizcode, b.name, bd.manager, bd.tel1, bd.tel2, bd.fax '
             + 'from bizde bd, biz b '
             + 'where bd.bizcode = b.bizcode '
             + '  and b.biz_div in (''1'',''3'') '
             + '  and bd.branchcode = ''' + xBranchCode + ''' '
             + '  and bd.trans = ''' + grdMain.Cells[1, iRow] + ''' ';
    with dm1.OraQuery5, grdDetail1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('bizcode').AsString;
          Cells[2, i] := FieldByName('name').AsString;
          Cells[3, i] := FieldByName('manager').AsString;
          Cells[4, i] := FieldByName('tel1').AsString;
          AddButton(5, i, 32, 19, '수정', haCenter, vaCenter);
          Next;
        end;
        EndUpdate;
      end else begin
        grdDetail1.RowCount := 2;
      end;
    end;
  finally

  end;

  GridClear(grdDetail2);
  try
    SQLText := 'select b.bizcode, b.name, bd.manager, bd.tel1, bd.tel2, bd.fax '
             + 'from bizde bd, biz b '
             + 'where bd.bizcode = b.bizcode '
             + '  and b.biz_div in (''1'',''3'') '
             + '  and bd.branchcode = ''' + xBranchCode + ''' '
             + '  and bd.transback = ''' + grdMain.Cells[1, iRow] + ''' ';
    with dm1.OraQuery6, grdDetail2 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('bizcode').AsString;
          Cells[2, i] := FieldByName('name').AsString;
          Cells[3, i] := FieldByName('manager').AsString;
          Cells[4, i] := FieldByName('tel1').AsString;
          AddButton(5, i, 32, 19, '수정', haCenter, vaCenter);
          Next;
        end;
        EndUpdate;
      end else begin
        grdDetail2.RowCount := 2;
      end;
    end;
  finally

  end;
  if nKind = 1 then begin
    grdMain.SetFocus;
  end else begin
    grdDetail1.SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM133.edtDetailTransName1Exit(Sender: TObject);
var
  nValue : integer;
begin
  nValue := 0;
  try
    SQLText := 'select * from trans '
             + 'where name like ''' + edtDetailTransName1.Text + '%'' '
             + 'order by name ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtDetailTransName1.Text := FieldByName('name').AsString;
        edtDetailTransCode1.Text := FieldByName('transcode').AsString;
        nValue := 1;
      end;
    end;
  finally

  end;

  if nValue = 0 then begin
    TransFind := TTransFind.Create(Self);
    try
      TransFind.txtTransName := Self.edtDetailTransName1.Text;
      TransFind.ShowModal;
    finally
      if TransFind.ModalResult = mrOK then begin
        Self.edtDetailTransName1.Text := TransFind.txtTransName;
        Self.edtDetailTransCode1.Text := TransFind.txtTransCode;
      end;
      TransFind.Free;
    end;
  end;
end;

procedure TBM133.edtDetailTransName1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnTransModify.SetFocus;
  end;
end;

procedure TBM133.edtDetailTransName2Exit(Sender: TObject);
var
  nValue : integer;
begin
  nValue := 0;
  try
    SQLText := 'select * from trans '
             + 'where name like ''' + edtDetailTransName2.Text + '%'' '
             + 'order by name ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtDetailTransName2.Text := FieldByName('name').AsString;
        edtDetailTransCode2.Text := FieldByName('transcode').AsString;
        nValue := 1;
      end;
    end;
  finally

  end;

  if nValue = 0 then begin
    TransFind := TTransFind.Create(Self);
    try
      TransFind.txtTransName := Self.edtDetailTransName2.Text;
      TransFind.ShowModal;
    finally
      if TransFind.ModalResult = mrOK then begin
        Self.edtDetailTransName2.Text := TransFind.txtTransName;
        Self.edtDetailTransCode2.Text := TransFind.txtTransCode;
      end;
      TransFind.Free;
    end;
  end;
end;

procedure TBM133.edtDetailTransName2KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnTransBackModify.SetFocus;
  end;
end;

procedure TBM133.edtFindTextKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

end.
