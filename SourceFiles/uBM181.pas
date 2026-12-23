unit uBM181;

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
  TBM181 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    DetailPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label4: TLabel;
    Label5: TLabel;
    Detail1Panel: TPanel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    edtBranchName: TEdit;
    edtPosNo: TEdit;
    edtPosIP: TEdit;
    edtLogo: TEdit;
    Label23: TLabel;
    cmbbxBranch: TComboBox;
    Label26: TLabel;
    Label27: TLabel;
    edtName: TEdit;
    Panel4: TPanel;
    btnRegist: TLMDButton;
    btnModify: TLMDButton;
    btnCancel: TLMDButton;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label35: TLabel;
    edtUserName: TEdit;
    Label33: TLabel;
    edtReadyMoney: TEdit;
    edtRegDate: TEdit;
    Label11: TLabel;
    Label7: TLabel;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    cmbbxPosUsage: TComboBox;
    cmbbxPrintUsage: TComboBox;
    Label3: TLabel;
    btnFind: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnModifyClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edtReadyMoneyKeyPress(Sender: TObject; var Key: Char);
    procedure edtPosNoExit(Sender: TObject);
  private
    { Private declarations }
    procedure InitDataFetch;
    procedure DetailDataFetch(iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM181: TBM181;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, uDataUnit;

procedure TBM181.btnCancelClick(Sender: TObject);
begin
  MainPanel.Enabled := True;

  if btnRegist.Tag = 1 then btnFind.OnClick(Self);
  if btnModify.Tag = 1 then DetailDataFetch(grdMain.Row);

  btnRegist.Enabled := True;
  btnModify.Enabled := True;
  btnClose.Enabled := True;

  btnRegist.Caption := '등록(F8)';
  btnModify.Caption := '수정(F9)';
  btnRegist.Tag := 0;
  btnModify.Tag := 0;

  DetailPanel.Enabled := False;
end;

procedure TBM181.btnModifyClick(Sender: TObject);
begin
  if btnModify.Tag = 0 then begin
    btnModify.Tag := 1;
    btnRegist.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnModify.Caption := '수정완료(F9)';
    DetailPanel.Enabled := True;
    edtName.SetFocus;
  end else if btnModify.Tag = 1 then begin
    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'update posip set '
               + ' name = ''' + edtName.Text + ''', '
               + ' ip = ''' + edtPosIP.Text + ''', '
               + ' use_flag = ''' + IntToStr(cmbbxPosUsage.ItemIndex) + ''', '
               + ' ready_money = ' + edtReadyMoney.Text + ', '
               + ' print_flag = ''' + IntToStr(cmbbxPrintUsage.ItemIndex) + ''', '
               + ' reg_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
               + ' emp_no = ''' + MainForm.UserCode + ''' '
               + 'where pos_no = ''' + grdMain.Cells[1, grdMain.Row] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('POS IP 정보를 수정하였습니다.', '확인', MB_OK);
      grdMain.Cells[2, grdMain.Row] := edtName.Text;
      grdMain.Floats[3,grdMain.Row] := StrToInt(edtReadyMoney.Text);
      btnCancel.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('POS IP 정보 수정에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM181.btnRegistClick(Sender: TObject);
var
  xUniNo : string;
  Fno, Hno : PChar;
begin
  if btnRegist.Tag = 0 then begin
    btnRegist.Tag := 1;
    btnModify.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnRegist.Caption := '등록완료(F8)';
    DetailPanel.Enabled := True;

    edtPosNo.Clear;
    edtName.Clear;
    edtPosIP.Clear;
    cmbbxPosUsage.ItemIndex := 0;
    cmbbxPrintUsage.ItemIndex := 0;
    edtReadyMoney.Text := '0';
    edtLogo.Clear;
    edtRegDate.Text := FormatDateTime('yyyy-mm-dd', Now());
    edtUserName.Text := MainForm.UserName;

    edtPosNo.SetFocus;
  end else if btnRegist.Tag = 1 then begin
    if Length(edtPosNo.Text) = 0 then begin
      Application.MessageBox('포스번호는 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;
    if Length(edtName.Text) = 0 then begin
      Application.MessageBox('포스명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;
    if Length(edtPosIP.Text) = 0 then begin
      Application.MessageBox('포스 IP는 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;

    SQLText := 'select max(uni_no) as max_unino from posip ';
    with dm1.OraQuery9 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if (RecordCount = 0) or (FieldByName('max_unino').AsString = '') then begin
        xUniNo := 'A0';
      end else begin
        Fno := PChar(Copy(FieldByName('max_unino').AsString, 1, 1));
        Hno := PChar(Copy(FieldByName('max_unino').AsString, 2, 1));
        if Ord(Hno^) in [48..56] then begin
          xUniNo := Fno^ + Chr(Ord(Hno^) + 1);
        end else begin
          xUniNo := Chr(Ord(Fno^) + 1) + '0';
        end;
      end;
    end;

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'insert into posip (pos_no, name, ip, use_flag, ready_money, '
               + ' print_flag, logoname, uni_no, reg_date, emp_no) '
               + 'values ('
               + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + edtPosNo.Text + ''', '
               + ' ''' + edtName.Text + ''', '
               + ' ''' + edtPosIP.Text + ''', '
               + ' ''' + IntToStr(cmbbxPosUsage.ItemIndex) + ''', '
               + ' '   + edtReadyMoney.Text + ', '
               + ' ''' + IntToStr(cmbbxPrintUsage.ItemIndex) + ''', '
               + ' ''' + edtLogo.Text + ''', '
               + ' ''' + xUniNo + ''', '
               + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
               + ' ''' + MainForm.UserCode + ''') ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('POS IP 정보가 등록되었습니다.', '확인', MB_OK);
      btnCancel.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('POS IP 정보 등록에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM181.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM181.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select * from posip '
             + 'where pos_no like ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + '%'' ';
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

procedure TBM181.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM181.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM181.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (btnRegist.Tag = 0) and (btnModify.Tag = 0) then begin
    CanClose := True;
  end else if btnRegist.Tag = 1 then begin
    Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end else if btnModify.Tag = 1 then begin
    Application.MessageBox('수정작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end;
end;

procedure TBM181.FormCreate(Sender: TObject);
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

procedure TBM181.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
    VK_F7 : btnCancelClick(Self);
    VK_F8 : btnRegistClick(Self);
    VK_F9 : btnModifyClick(Self);
  end;
end;

procedure TBM181.FormShow(Sender: TObject);
begin
  DetailPanel.Enabled := False;
  cmbbxBranch.SetFocus;
end;

procedure TBM181.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3]) then HAlign := taRightJustify;
end;

procedure TBM181.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM181.InitDataFetch;
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  with dm1.OraQuery1, grdMain do begin
    First;
    BeginUpdate;
    RowCount := RecordCount+1;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('pos_no').AsString;
      Cells[2, i] := FieldByName('name').AsString;
      Floats[3,i] := FieldByName('ready_money').AsInteger;
      Next;
    end;
    EndUpdate;
  end;
end;

procedure TBM181.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist, btnModify, btnCancel]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM181.DetailDataFetch(iRow: Integer);
begin
  with grdMain do begin
    try
      SQLText := 'select p.pos_no, p.name, p.ip, p.use_flag, p.ready_money, '
               + '  p.print_flag, p.logoname, p.uni_no, p.reg_date, p.emp_no, '
               + '  b.name as branchname, e.name as empname '
               + 'from posip p, branch b, employeemanage e '
               + 'where b.branchcode = substr(p.pos_no, 1, 3) '
               + '  and p.emp_no = e.emp_no(+) '
               + '  and p.pos_no = ''' + Cells[1, iRow] + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtBranchName.Text := FieldByName('branchname').AsString;
          edtPosNo.Text := Copy(FieldByName('pos_no').AsString, 4, 2);
          edtName.Text := FieldByName('name').AsString;
          edtPosIP.Text := FieldByName('ip').AsString;
          cmbbxPosUsage.ItemIndex := StrToInt(FieldByName('use_flag').AsString);
          cmbbxPrintUsage.ItemIndex := StrToInt(FieldByName('print_flag').AsString);
          edtReadyMoney.Text := FieldByName('ready_money').AsString;
          edtLogo.Text := FieldByName('logoname').AsString;
          edtRegDate.Text := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                           + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                           + Copy(FieldByName('reg_date').AsString,7,2);
          edtUserName.Text := FieldByName('empname').AsString;
        end else begin
          edtBranchName.Clear;
          edtPosNo.Clear;
          edtName.Clear;
          edtPosIP.Clear;
          cmbbxPosUsage.ItemIndex := 0;
          cmbbxPrintUsage.ItemIndex := 0;
          edtReadyMoney.Text := '0';
          edtLogo.Clear;
          edtRegDate.Clear;
          edtUserName.Clear;
        end;
      end;
    finally

    end;
  end;
  grdMain.SetFocus;
end;

procedure TBM181.edtPosNoExit(Sender: TObject);
var
  nPassCheck : integer;
begin
  nPassCheck := 0;

  if btnModify.Tag = 1 then begin
    try
      SQLText := 'select p.pos_no, p.name, p.ip, p.use_flag, p.ready_money, '
               + '  p.print_flag, p.logoname, p.uni_no, p.reg_date, p.emp_no, '
               + '  b.name as branchname, e.name as empname '
               + 'from posip p, branch b, employeemanage e '
               + 'where b.branchcode = substr(p.pos_no, 1, 3) '
               + '  and p.emp_no = e.emp_no(+) '
               + '  and p.pos_no = ''' + grdMain.Cells[1, grdMain.Row] + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if Copy(FieldByName('pos_no').AsString, 4, 2) = edtPosNo.Text then nPassCheck := 1;
      end;
    finally

    end;
  end;

  if nPassCheck = 0 then begin
    try
      SQLText := 'select p.pos_no, p.name, p.ip, p.use_flag, p.ready_money, '
               + '  p.print_flag, p.logoname, p.uni_no, p.reg_date, p.emp_no, '
               + '  b.name as branchname, e.name as empname '
               + 'from posip p, branch b, employeemanage e '
               + 'where b.branchcode = substr(p.pos_no, 1, 3) '
               + '  and p.emp_no = e.emp_no(+) '
               + '  and p.pos_no = ''' + Copy(grdMain.Cells[1, grdMain.Row],1,3) + edtPosNo.Text + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          Application.MessageBox('이미 등록된 포스번호 입니다.', '확인', MB_OK);
          edtPosNo.SetFocus;
        end;
      end;
    finally

    end;
  end;
end;

procedure TBM181.edtReadyMoneyKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if btnRegist.Tag = 1 then btnRegist.SetFocus;
    if btnModify.Tag = 1 then btnModify.SetFocus;
  end;
end;

end.
