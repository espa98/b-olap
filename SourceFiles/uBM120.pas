unit uBM120;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton;

type
  TBM120 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    Label1: TLabel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label2: TLabel;
    grdEmployee: TAdvStringGrid;
    cmbbxBranch: TComboBox;
    chkbxWorkFlag: TCheckBox;
    PageControl1: TPageControl;
    EmployeeTabSheet: TTabSheet;
    RightTabSheet: TTabSheet;
    DetailPanel1: TLMDSimplePanel;
    Label6: TLabel;
    edtName: TEdit;
    edtIDNo: TMaskEdit;
    edtPosition: TEdit;
    edtPost: TMaskEdit;
    sbtnPostFind: TSpeedButton;
    edtAddress: TEdit;
    edtTel: TEdit;
    edtCellPhone: TEdit;
    edtEmail: TEdit;
    edtID: TEdit;
    edtPassword: TEdit;
    DetailPanel2: TLMDSimplePanel;
    grdRight: TAdvStringGrid;
    Panel4: TPanel;
    btnManageFooter: TSpeedButton;
    btnRegist: TLMDButton;
    btnModify: TLMDButton;
    btnCancel: TLMDButton;
    btnClose: TLMDButton;
    Label3: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    edtBirthDay: TMaskEdit;
    chkbxSolarKind: TCheckBox;
    dtpJoinDate: TDateTimePicker;
    cmbbxWorkFlag: TComboBox;
    cmbbxSexKind: TComboBox;
    cmbbxDepart: TComboBox;
    Label20: TLabel;
    Label22: TLabel;
    chkbxWorkKind1: TCheckBox;
    chkbxWorkKind2: TCheckBox;
    chkbxWorkKind3: TCheckBox;
    chkbxWorkKind4: TCheckBox;
    chkbxWorkKind5: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdEmployeeGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdEmployeeRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure sbtnPostFindClick(Sender: TObject);
    procedure btnModifyClick(Sender: TObject);
    procedure edtNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnCancelClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cmbbxBranchChange(Sender: TObject);
    procedure dtpJoinDateUserInput(Sender: TObject; const UserString: string;
      var DateAndTime: TDateTime; var AllowChange: Boolean);
    procedure grdRightGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdRightCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdRightCheckBoxClick(Sender: TObject; ACol, ARow: Integer;
      State: Boolean);
    procedure grdRightClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure edtIDExit(Sender: TObject);
  private
    { Private declarations }
    nCheck : Integer;
    procedure InitDataFetch;
    procedure EmployeeDataFetch(iRow: Integer);
    procedure RightDataSet(xEmp_No: string; iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM120: TBM120;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, uPostFind, uDataUnit;

procedure TBM120.btnCancelClick(Sender: TObject);
begin
  nCheck := 0;
  MainPanel.Enabled := True;

  if btnRegist.Tag = 1 then InitDataFetch;
  if btnModify.Tag = 1 then EmployeeDataFetch(grdEmployee.Row);

  btnRegist.Enabled := True;
  btnModify.Enabled := True;
  btnClose.Enabled := True;

  btnRegist.Caption := '등록(F8)';
  btnModify.Caption := '수정(F9)';
  btnRegist.Tag := 0;
  btnModify.Tag := 0;

  DetailPanel1.Enabled := False;
  grdEmployee.SetFocus;
end;

procedure TBM120.btnModifyClick(Sender: TObject);
var
  i : Integer;
  xEmp_No, xSolarKind, xLeaveDate : string;
  xWorkKind1, xWorkKind2, xWorkKind3, xWorkKind4, xWorkKind5 : string;
begin
  if btnModify.Tag = 0 then begin
    nCheck := 1;
    btnModify.Tag := 1;
    btnRegist.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnModify.Caption := '수정완료(F9)';
    DetailPanel1.Enabled := True;
    if PageControl1.ActivePageIndex = 0 then begin
      edtName.SetFocus;
    end else begin
      grdRight.Invalidate;
      grdRight.SetFocus;
    end;
  end else if btnModify.Tag = 1 then begin
    if Length(edtName.Text) = 0 then begin
      Application.MessageBox('성명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;
    if Length(edtID.Text) = 0 then begin
      Application.MessageBox('아이디는 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;
    if Length(edtPassword.Text) = 0 then begin
      Application.MessageBox('비밀번호는 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;

    xEmp_No := grdEmployee.Cells[5, grdEmployee.Row];
    xSolarKind := '0';
    if chkbxSolarKind.Checked then xSolarKind := '1';

    xLeaveDate := '';
    xWorkKind1 := '1';
    if chkbxWorkKind1.Checked then xWorkKind1 := '0';
    xWorkKind2 := '1';
    if chkbxWorkKind2.Checked then xWorkKind2 := '0';
    xWorkKind3 := '1';
    if chkbxWorkKind3.Checked then xWorkKind3 := '0';
    xWorkKind4 := '1';
    if chkbxWorkKind4.Checked then xWorkKind4 := '0';
    xWorkKind5 := '1';
    if chkbxWorkKind5.Checked then xWorkKind5 := '0';

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'update employeemanage set '
               + ' name = ''' + edtName.Text + ''', '
               + ' id_no = ''' + edtIDNo.Text + ''', '
               + ' solar_flag = ''' + xSolarKind + ''', '
               + ' birthday = ''' + edtBirthDay.Text + ''', '
               + ' sex = ''' + IntToStr(cmbbxSexKind.ItemIndex) + ''', '
               + ' addr = ''' + edtAddress.Text + ''', '
               + ' post = ''' + edtPost.Text + ''', '
               + ' tel = ''' + edtTel.Text + ''', '
               + ' cellphone = ''' + edtCellPhone.Text + ''', '
               + ' email = ''' + edtEMail.Text + ''', '
               + ' id = ''' + edtID.Text + ''', '
               + ' password = ''' + edtPassword.Text + ''', '
               + ' join_date = ''' + FormatDateTime('yyyymmdd', dtpJoinDate.Date) + ''', '
               + ' branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
               + ' departcode = ''' + IntToStr(Integer(cmbbxDepart.Items.Objects[cmbbxDepart.ItemIndex])) + ''', '
               + ' position = ''' + edtPosition.Text + ''', '
               + ' work_flag = ''' + IntToStr(cmbbxWorkFlag.ItemIndex+1) + ''', '
               + ' leave_date = ''' + xLeaveDate + ''', '
               + ' manage_ck1 = ''' + xWorkKind1 + ''', '
               + ' manage_ck2 = ''' + xWorkKind2 + ''', '
               + ' manage_ck3 = ''' + xWorkKind3 + ''', '
               + ' manage_ck4 = ''' + xWorkKind4 + ''', '
               + ' manage_ck5 = ''' + xWorkKind5 + ''' '
               + 'where emp_no = ''' + xEmp_No + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;

      //--Right
      for i := 1 to grdRight.RowCount-1 do RightDataSet(xEmp_No, i);

      with grdEmployee do begin
        BeginUpdate;
        Cells[1, Row] := edtName.Text;
        Cells[2, Row] := cmbbxDepart.Items[cmbbxDepart.ItemIndex];
        Cells[3, Row] := edtPosition.Text;
        Cells[4, Row] := cmbbxWorkFlag.Items[cmbbxWorkFlag.ItemIndex];
        EndUpdate;
      end;
      Application.MessageBox('직원정보가 수정되었습니다.', '확인', MB_OK);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('직원정보 수정에 실패하였습니다.', '확인', MB_OK);
    end;
    //--EmployeeDataFetch(grdEmployee.Row);
    btnCancel.OnClick(Self);
  end;
end;

procedure TBM120.btnRegistClick(Sender: TObject);
var
  i : Integer;
  xEmp_No, xSolarKind, xLeaveDate : string;
  xWorkKind1, xWorkKind2, xWorkKind3, xWorkKind4, xWorkKind5 : string;
begin
  if btnRegist.Tag = 0 then begin
    nCheck := 1;
    btnRegist.Tag := 1;
    btnModify.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnRegist.Caption := '등록완료(F8)';
    DetailPanel1.Enabled := True;

    PageControl1.ActivePageIndex := 0;
    edtName.Clear;
    cmbbxSexKind.ItemIndex := 0;
    edtIDNo.Clear;
    edtBirthDay.Clear;
    chkbxSolarKind.Checked := False;
    edtPost.Clear;
    edtAddress.Clear;
    edtTel.Clear;
    edtCellPhone.Clear;
    edtEmail.Clear;
    edtID.Clear;
    edtPassword.Clear;
    dtpJoinDate.Date := Now();
    cmbbxDepart.ItemIndex := 0;
    edtPosition.Clear;
    cmbbxWorkFlag.ItemIndex := 0;
    xWorkKind1 := '1';
    xWorkKind2 := '2';
    xWorkKind3 := '3';
    xWorkKind4 := '4';
    xWorkKind5 := '5';
    chkbxWorkKind1.Checked := False;
    chkbxWorkKind2.Checked := False;
    chkbxWorkKind3.Checked := False;
    chkbxWorkKind4.Checked := False;
    chkbxWorkKind5.Checked := False;

    try
      SQLText := 'select p.prog_id, p.name, p.caption, r.emp_no, '
               + '  decode(r.access_flag,'''',''0'',access_flag) access_flag '
               + 'from programlist p, '
               + '  (select * from right where emp_no = '''') r '
               + 'where p.prog_id = r.prog_id(+) '
               + 'order by p.prog_id ';
      with dm1.OraQuery3, grdRight do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          First;
          BeginUpdate;
          RowCount := RecordCount + 1;
          for i := 1 to RecordCount do begin
            Cells[0, i] := FieldByName('prog_id').AsString;
            Cells[1, i] := FieldByName('caption').AsString;
            AddCheckBox(2, i, True, False);
            AddCheckBox(3, i, False, False);
            AddCheckBox(4, i, False, False);
            Next;
          end;
          EndUpdate;
        end else begin
          RowCount := 2;
        end;
        Row := 1;
      end;
    finally

    end;

    edtName.SetFocus;
  end else if btnRegist.Tag = 1 then begin
    if Length(edtName.Text) = 0 then begin
      Application.MessageBox('성명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;
    if Length(edtID.Text) = 0 then begin
      Application.MessageBox('아이디는 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;
    if Length(edtPassword.Text) = 0 then begin
      Application.MessageBox('비밀번호는 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;

    xLeaveDate := '';
    xWorkKind1 := '1';
    if chkbxWorkKind1.Checked then xWorkKind1 := '0';
    xWorkKind2 := '1';
    if chkbxWorkKind2.Checked then xWorkKind2 := '0';
    xWorkKind3 := '1';
    if chkbxWorkKind3.Checked then xWorkKind3 := '0';
    xWorkKind4 := '1';
    if chkbxWorkKind4.Checked then xWorkKind4 := '0';
    xWorkKind5 := '1';
    if chkbxWorkKind5.Checked then xWorkKind5 := '0';

    //--Employeemanage
    try
      SQLText := 'select max(emp_no) as maxcode from employeemanage '
               + 'where emp_no like ''' + FormatDateTime('yyyymmdd', Now()) + '%'' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (RecordCount = 0) or (FieldByname('MaxCode').AsString = '') then begin
          xEmp_No := FormatDateTime('yyyymmdd', Now()) + '001';
        end else begin
          xEmp_No := FormatDateTime('yyyymmdd', Now())
                   + Format('%3.3d', [StrToInt(Copy(FieldByname('MaxCode').AsString, 9, 3)) + 1]);
        end;

        xSolarKind := '0';
        if chkbxSolarKind.Checked then xSolarKind := '1';

        dm1.OraSession1.StartTransaction;
        try
          SQLText := 'insert into employeemanage (emp_no, name, id_no, solar_flag, birthday, '
                   + ' sex, addr, post, tel, cellphone, email, id, password, join_date, branchcode, '
                   + ' departcode, position, work_flag, leave_date, manage_ck1, manage_ck2, manage_ck3, '
                   + ' manage_ck4, manage_ck5) '
                   + 'values ('
                   + ' ''' + xEmp_No + ''', '
                   + ' ''' + edtName.Text + ''', '
                   + ' ''' + edtIDNo.Text + ''', '
                   + ' ''' + xSolarKind + ''', '
                   + ' ''' + edtBirthDay.Text + ''', '
                   + ' ''' + IntToStr(cmbbxSexKind.ItemIndex) + ''', '
                   + ' ''' + edtAddress.Text + ''', '
                   + ' ''' + edtPost.Text + ''', '
                   + ' ''' + edtTel.Text + ''', '
                   + ' ''' + edtCellPhone.Text + ''', '
                   + ' ''' + edtEMail.Text + ''', '
                   + ' ''' + edtID.Text + ''', '
                   + ' ''' + edtPassword.Text + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', dtpJoinDate.Date) + ''', '
                   + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                   + ' ''' + IntToStr(Integer(cmbbxDepart.Items.Objects[cmbbxDepart.ItemIndex])) + ''', '
                   + ' ''' + edtPosition.Text + ''', '
                   + ' ''' + IntToStr(cmbbxWorkFlag.ItemIndex+1) + ''', '
                   + ' ''' + xLeaveDate + ''', '
                   + ' ''' + xWorkKind1 + ''', '
                   + ' ''' + xWorkKind2 + ''', '
                   + ' ''' + xWorkKind3 + ''', '
                   + ' ''' + xWorkKind4 + ''', '
                   + ' ''' + xWorkKind5 + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
          dm1.OraSession1.Commit;

          //--Right
          for i := 1 to grdRight.RowCount-1 do RightDataSet(xEmp_No, i);

          Application.MessageBox('직원정보가 등록되었습니다.', '확인', MB_OK);
        except
          dm1.OraSession1.Rollback;
          Application.MessageBox('직원정보 등록에 실패하였습니다.', '확인', MB_OK);
        end;
      end;
    finally
      //--InitDataFetch;
      btnCancel.OnClick(Self);
    end;
  end;
end;

procedure TBM120.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM120.cmbbxBranchChange(Sender: TObject);
var
  i, nIndex : integer;
begin
  nIndex := 0;
  SQLText := 'select * from department '
           + 'where departcode like ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + '%'' '
           + 'order by departcode ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxDepart.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxDepart.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('departcode').AsInteger));
      Next;
    end;
    cmbbxDepart.ItemIndex := nIndex;
  end;
  InitDataFetch;
end;

procedure TBM120.dtpJoinDateUserInput(Sender: TObject; const UserString: string;
  var DateAndTime: TDateTime; var AllowChange: Boolean);
begin
  DateAndTime := StrToDateTime(UserString);
  AllowChange := True;
end;

procedure TBM120.edtIDExit(Sender: TObject);
var
  nPassCheck : integer;
begin
  nPassCheck := 0;

  if btnModify.Tag = 1 then begin
    try
      SQLText := 'select * from employeemanage where emp_no = ''' + grdEmployee.Cells[5, grdEmployee.Row] + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if FieldByName('ID').AsString = edtID.Text then nPassCheck := 1;
      end;
    finally

    end;
  end;

  if nPassCheck = 0 then begin
    try
      SQLText := 'select * from employeemanage where id = ''' + edtID.Text + ''' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          Application.MessageBox('이미 등록된 아이디(ID) 입니다.', '확인', MB_OK);
          edtID.SetFocus;
        end;
      end;
    finally

    end;
  end;
end;

procedure TBM120.edtNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key =#13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM120.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM120.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  nCheck := 0;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  nIndex := 0;
  SQLText := 'select * from department '
           + 'where departcode like ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + '%'' '
           + 'order by departcode ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxDepart.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxDepart.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('departcode').AsInteger));
      Next;
    end;
    cmbbxDepart.ItemIndex := nIndex;
    Params.Clear;
    Active := False;
  end;
end;

procedure TBM120.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F7 : btnCancelClick(Self);
    VK_F8 : btnRegistClick(Self);
    VK_F9 : btnModifyClick(Self);
  end;

end;

procedure TBM120.FormShow(Sender: TObject);
begin
  DetailPanel1.Enabled := False;
  PageControl1.ActivePageIndex := 0;
  InitDataFetch;
end;

procedure TBM120.grdEmployeeGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 4]) then HAlign := taCenter;
end;

procedure TBM120.grdEmployeeRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  EmployeeDataFetch(NewRow);
  grdEmployee.SetFocus;
end;

procedure TBM120.grdRightCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if nCheck = 1 then begin
    if ACol in [2..4] then begin
      CanEdit := True;
    end else begin
      CanEdit := False;
    end;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM120.grdRightCheckBoxClick(Sender: TObject; ACol, ARow: Integer;
  State: Boolean);
var
  Allow : Boolean;
begin
  with grdRight do begin
    GetCheckBoxState(ACol, ARow, Allow);
    if not Allow then begin
      SetCheckBoxState(ACol, ARow, True);
      Exit;
    end;

    case ACol of
      2 : begin
            SetCheckBoxState(3, ARow, False);
            SetCheckBoxState(4, ARow, False);
          end;
      3 : begin
            SetCheckBoxState(2, ARow, False);
            SetCheckBoxState(4, ARow, False);
          end;
      4 : begin
            SetCheckBoxState(2, ARow, False);
            SetCheckBoxState(3, ARow, False);
          end;
    end;
  end;
end;

procedure TBM120.grdRightClickCell(Sender: TObject; ARow, ACol: Integer);
var
  i : integer;
begin
  if nCheck = 1 then begin
    if (ARow = 0) and (ACol in [2..4]) then begin
      for i := 1 to grdRight.RowCount-1 do begin
        case ACol of
          2 : begin
                grdRight.SetCheckBoxState(2, i, True);
                grdRight.SetCheckBoxState(3, i, False);
                grdRight.SetCheckBoxState(4, i, False);
              end;
          3 : begin
                grdRight.SetCheckBoxState(2, i, False);
                grdRight.SetCheckBoxState(3, i, True);
                grdRight.SetCheckBoxState(4, i, False);
              end;
          4 : begin
                grdRight.SetCheckBoxState(2, i, False);
                grdRight.SetCheckBoxState(3, i, False);
                grdRight.SetCheckBoxState(4, i, True);
              end;
        end;
      end;
    end;
  end;
end;

procedure TBM120.grdRightGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2..4]) then HAlign := taCenter;
end;

procedure TBM120.InitDataFetch;
var
  i : integer;
  Allow : Boolean;
begin
  try
    SQLText := 'select e.emp_no, e.name, e.branchcode, e.departcode, e.work_flag, e.position, '
             + '  decode(e.work_flag,''1'', ''재직'', ''2'', ''휴직'', ''3'', ''퇴직'', ''4'', ''임시직'') as work_name, '
             + '  d.name as departname '
             + 'from employeemanage e, department d '
             + 'where e.departcode = d.departcode '
             + '  and e.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    if not chkbxWorkFlag.Checked then begin
      SQLText := SQLText
             + '  and e.work_flag in (''1'',''4'') ';
    end;
    SQLText := SQLText
             + 'order by e.name ';
    with dm1.OraQuery1, grdEmployee do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      GridClear(grdEmployee);
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('name').AsString;
          Cells[2, i] := FieldByName('departname').AsString;
          Cells[3, i] := FieldByName('position').AsString;
          Cells[4, i] := FieldByName('work_name').AsString;
          Cells[5, i] := FieldByName('emp_no').AsString;
          Next;
        end;
        EndUpdate;
      end else begin
        RowCount := 2;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    grdEmployee.OnRowChanging(grdEmployee, 0, 1, Allow);
  end;
end;

procedure TBM120.RightDataSet(xEmp_No: string; iRow: Integer);
var
  nKind : Integer;
  xAccess_Flag : string;
  Allow : Boolean;
begin
  try
    SQLText := 'select * from right '
             + 'where emp_no = ''' + xEmp_No + ''' '
             + '  and prog_id = ''' + grdRight.Cells[0, iRow] + ''' ';
    with dm1.OraQuery7 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        nKind := 1;
      end else begin
        nKind := 2;
      end;

      xAccess_Flag := '1';
      grdRight.GetCheckBoxState(2, iRow, Allow);
      if Allow then xAccess_Flag := '1';
      grdRight.GetCheckBoxState(3, iRow, Allow);
      if Allow then xAccess_Flag := '2';
      grdRight.GetCheckBoxState(4, iRow, Allow);
      if Allow then xAccess_Flag := '3';

      dm1.OraSession1.StartTransaction;
      try
        if nKind = 1 then begin
          SQLText := 'insert into right (emp_no, prog_id, access_flag) '
                   + 'values ('
                   + ' ''' + xEmp_No + ''', '
                   + ' ''' + grdRight.Cells[0, iRow] + ''', '
                   + ' ''' + xAccess_Flag + ''') ';
        end else if nKind = 2 then begin
          SQLText := 'update right set access_flag = ''' + xAccess_Flag + ''' '
                   + 'where emp_no = ''' + xEmp_No + ''' '
                   + '  and prog_id = ''' + grdRight.Cells[0, iRow] + ''' ';
        end;
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
        dm1.OraSession1.Commit;
      except
        dm1.OraSession1.Rollback;
        Application.MessageBox('권한정보 등록에 실패하였습니다.', '확인', MB_OK);
      end;
    end;
  finally

  end;
end;

procedure TBM120.sbtnPostFindClick(Sender: TObject);
begin
  PostFind := TPostFind.Create(Self);
  try
    PostFind.ShowModal;
  finally
    if PostFind.ModalResult = mrOK then begin
      Self.edtPost.Text := StringReplace(PostFind.txtPostCode,'-', '', [rfReplaceAll]);
      Self.edtAddress.Text := PostFind.txtAddress;
    end;
    PostFind.Free;
    edtAddress.SetFocus;
    edtAddress.SelStart := Length(edtAddress.Text);
  end;
end;

procedure TBM120.EmployeeDataFetch(iRow: Integer);
var
  i : integer;
begin
  try
    SQLText := 'select * from employeemanage where emp_no = ''' + grdEmployee.Cells[5, iRow] + ''' ';
    with dm1.OraQuery3 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtName.Text := FieldByName('name').AsString;
        cmbbxSexKind.ItemIndex := StrToInt(FieldByName('sex').AsString);
        edtIDNo.Text := FieldByName('id_no').AsString;
        edtBirthDay.Text := FieldByName('birthday').AsString;
        if FieldByName('solar_flag').AsString = '1' then begin
          chkbxSolarKind.Checked := True;
        end else begin
          chkbxSolarKind.Checked := False;
        end;
        edtPost.Text := FieldByName('post').AsString;
        edtAddress.Text := FieldByName('addr').AsString;
        edtTel.Text := FieldByName('tel').AsString;
        edtCellPhone.Text := FieldByName('cellphone').AsString;
        edtEmail.Text := FieldByName('email').AsString;
        edtID.Text := FieldByName('id').AsString;
        edtPassword.Text := TrimMASK(FieldByName('password').AsString);
        dtpJoinDate.Date := StrToDateTime(Copy(FieldByName('Join_Date').AsString,1,4) + '-'
                                        + Copy(FieldByName('Join_Date').AsString,5,2) + '-'
                                        + Copy(FieldByName('Join_Date').AsString,7,2));
        for i := 0 to cmbbxDepart.Items.Count-1 do begin
          if IntToStr(Integer(cmbbxDepart.Items.Objects[i])) = FieldByName('departcode').AsString then begin
            cmbbxDepart.ItemIndex := i;
            Break;
          end;
        end;
        edtPosition.Text := FieldByName('position').AsString;
        cmbbxWorkFlag.ItemIndex := StrtoInt(FieldByName('work_flag').AsString)-1;

        if FieldByName('manage_ck1').AsString = '0' then begin
          chkbxWorkKind1.Checked := True;
        end else begin
          chkbxWorkKind1.Checked := False;
        end;
        if FieldByName('manage_ck2').AsString = '0' then begin
          chkbxWorkKind2.Checked := True;
        end else begin
          chkbxWorkKind2.Checked := False;
        end;
        if FieldByName('manage_ck3').AsString = '0' then begin
          chkbxWorkKind3.Checked := True;
        end else begin
          chkbxWorkKind3.Checked := False;
        end;
        if FieldByName('manage_ck4').AsString = '0' then begin
          chkbxWorkKind4.Checked := True;
        end else begin
          chkbxWorkKind4.Checked := False;
        end;
        if FieldByName('manage_ck5').AsString = '0' then begin
          chkbxWorkKind5.Checked := True;
        end else begin
          chkbxWorkKind5.Checked := False;
        end;
      end;
    end;
  finally

  end;

  try
    SQLText := 'select p.prog_id, p.name, p.caption, r.emp_no, '
             + '  decode(r.access_flag,'''',''0'',access_flag) access_flag '
             + 'from programlist p, '
             + '  (select * from right where emp_no = ''' + grdEmployee.Cells[5, iRow] + ''') r '
             + 'where p.prog_id = r.prog_id(+) '
             + 'order by p.prog_id ';
    with dm1.OraQuery3, grdRight do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := FieldByName('prog_id').AsString;
          Cells[1, i] := FieldByName('caption').AsString;
          AddCheckBox(2, i, False, False);
          AddCheckBox(3, i, False, False);
          AddCheckBox(4, i, False, False);
          case FieldByName('access_flag').AsInteger of
            1 : SetCheckBoxState(2, i, True);
            2 : SetCheckBoxState(3, i, True);
            3 : SetCheckBoxState(4, i, True);
          else
            SetCheckBoxState(2, i, True);
          end;
          Next;
        end;
        EndUpdate;
      end else begin
        RowCount := 2;
      end;
      Row := 1;
      if PageControl1.ActivePageIndex = 1 then SetFocus;
    end;
  finally

  end;
end;

end.
