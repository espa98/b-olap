unit uBM150;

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
  TBM150 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    DetailPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label4: TLabel;
    Label5: TLabel;
    Label23: TLabel;
    Panel4: TPanel;
    btnRegist: TLMDButton;
    btnModify: TLMDButton;
    btnCancel: TLMDButton;
    btnClose: TLMDButton;
    Label1: TLabel;
    grdMain: TAdvStringGrid;
    Label2: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    grpbxKind1: TGroupBox;
    rbKind9: TRadioButton;
    rbKind2: TRadioButton;
    rbKind1: TRadioButton;
    edtFindName: TEdit;
    edtFindNumber: TEdit;
    GroupBox1: TGroupBox;
    Label35: TLabel;
    chkbxRegDate: TCheckBox;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    GroupBox2: TGroupBox;
    chkbxRegBranch: TCheckBox;
    combxRegBranch: TComboBox;
    Label52: TLabel;
    edtFindPhone: TEdit;
    btnFind: TLMDButton;
    Label6: TLabel;
    edtBranchName: TEdit;
    Label8: TLabel;
    edtMemNumber: TEdit;
    Label9: TLabel;
    edtMemName: TEdit;
    Label11: TLabel;
    Label29: TLabel;
    edtMemPost: TMaskEdit;
    btnPostFind: TSpeedButton;
    Label28: TLabel;
    edtMemId: TEdit;
    Label12: TLabel;
    edtMemTel: TEdit;
    edtMemEmailAddress: TEdit;
    Label14: TLabel;
    edtMemPoint: TEdit;
    Label16: TLabel;
    Label30: TLabel;
    edtMemHp: TEdit;
    Label27: TLabel;
    edtMemAddress1: TEdit;
    Label3: TLabel;
    edtOfficePart: TEdit;
    Label21: TLabel;
    edtOfficePhone: TEdit;
    Label36: TLabel;
    edtOfficeAddress: TEdit;
    Label20: TLabel;
    edtMemEmailId: TEdit;
    Label41: TLabel;
    Label24: TLabel;
    Label39: TLabel;
    Label38: TLabel;
    Label7: TLabel;
    Label10: TLabel;
    cmbbxEmailKind: TComboBox;
    edtMemAddress2: TEdit;
    edtOfficeName: TEdit;
    GroupBox3: TGroupBox;
    rbMemKind0: TRadioButton;
    rbMemKind1: TRadioButton;
    GroupBox6: TGroupBox;
    rbDmFlagHome: TRadioButton;
    rbDmFlagOffice: TRadioButton;
    GroupBox5: TGroupBox;
    rbCardFlagYes: TRadioButton;
    rbCardFlagNo: TRadioButton;
    GroupBox7: TGroupBox;
    rbMailSendYes: TRadioButton;
    rbMailSendNo: TRadioButton;
    GroupBox4: TGroupBox;
    rbSmsSendYes: TRadioButton;
    rbSmsSendNo: TRadioButton;
    edtMemBirth: TEdit;
    GroupBox8: TGroupBox;
    rbMemSolar0: TRadioButton;
    rbMemSolar1: TRadioButton;
    edtMemRegDate: TEdit;
    edtEmpNo: TEdit;
    edtMemIdNo: TEdit;
    Label13: TLabel;
    Label15: TLabel;
    Label17: TLabel;
    edtMemBirthYear: TEdit;
    edtMemBirthMonth: TEdit;
    edtMemBirthDay: TEdit;
    GroupBox9: TGroupBox;
    rbMemGender0: TRadioButton;
    rbMemGender1: TRadioButton;
    Label18: TLabel;
    Label19: TLabel;
    PopupMenu1: TPopupMenu;
    mnuMemPoint: TMenuItem;
    mnuMemSale: TMenuItem;
    N4: TMenuItem;
    mnuMemCardChange: TMenuItem;
    PointAppendPanel: TLMDSimplePanel;
    Label22: TLabel;
    lblManage11Label: TLabel;
    Label25: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    edtAppendMemNumber: TEdit;
    edtAppendMemName: TEdit;
    Panel3: TPanel;
    btnRegistAppend: TButton;
    btnCancelAppend: TButton;
    Label37: TLabel;
    edtAppendReceipNumber: TEdit;
    Label40: TLabel;
    edtAppendPointMoney: TEdit;
    Label42: TLabel;
    SaleChangePanel: TLMDSimplePanel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    edtChangeAfterMemNumber: TEdit;
    edtChangeAfterMemName: TEdit;
    Panel1: TPanel;
    btnChangeRegist: TButton;
    btnChangeCancel: TButton;
    edtChangeBeforeMemNumber: TEdit;
    edtChangeBeforeMemName: TEdit;
    Label50: TLabel;
    Label51: TLabel;
    lstbxFindMemNumber: TListBox;
    NewCardPublishPanel: TLMDSimplePanel;
    Label53: TLabel;
    Label77: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    Label61: TLabel;
    edtNewCardBeforeMemNumber: TEdit;
    edtNewCardBeforeMemName: TEdit;
    Panel2: TPanel;
    btnNewCardRegister: TButton;
    btnNewCardCancel: TButton;
    edtNewCardAfterMemNumber: TEdit;
    edtNewCardAfterMemName: TEdit;
    ListBox1: TListBox;
    Label54: TLabel;
    btnFindCancel: TLMDButton;
    btnPointAppend: TLMDButton;
    btnSaleChange: TLMDButton;
    btnNewCard: TLMDButton;
    btnRegistTemp: TLMDButton;
    rbKind0: TRadioButton;
    rbMemKind2: TRadioButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnPostFindClick(Sender: TObject);
    procedure btnModifyClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure edtFindNameKeyPress(Sender: TObject; var Key: Char);
    procedure chkbxRegDateClick(Sender: TObject);
    procedure chkbxRegBranchClick(Sender: TObject);
    procedure cmbbxEmailKindKeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxEmailKindChange(Sender: TObject);
    procedure edtMemBirthMonthExit(Sender: TObject);
    procedure edtMemBirthDayExit(Sender: TObject);
    procedure edtMemPointExit(Sender: TObject);
    procedure edtMemNumberExit(Sender: TObject);
    procedure mnuMemPointClick(Sender: TObject);
    procedure mnuMemSaleClick(Sender: TObject);
    procedure mnuMemCardChangeClick(Sender: TObject);
    procedure btnCancelAppendClick(Sender: TObject);
    procedure btnRegistAppendClick(Sender: TObject);
    procedure edtAppendPointMoneyExit(Sender: TObject);
    procedure btnChangeCancelClick(Sender: TObject);
    procedure btnChangeRegistClick(Sender: TObject);
    procedure edtChangeBeforeMemNumberKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lstbxFindMemNumberKeyPress(Sender: TObject; var Key: Char);
    procedure edtChangeBeforeMemNumberChange(Sender: TObject);
    procedure edtNewCardAfterMemNumberExit(Sender: TObject);
    procedure btnNewCardCancelClick(Sender: TObject);
    procedure btnNewCardRegisterClick(Sender: TObject);
    procedure btnFindCancelClick(Sender: TObject);
    procedure btnPointAppendClick(Sender: TObject);
    procedure btnSaleChangeClick(Sender: TObject);
    procedure btnNewCardClick(Sender: TObject);
    procedure btnRegistTempClick(Sender: TObject);
    procedure grdMainCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
  private
    { Private declarations }
    nInsertCheck : integer;
    procedure InitDataFetch;
    procedure DetailDataFetch(iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM150: TBM150;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM150_1, uPostFind;

procedure TBM150.btnCancelClick(Sender: TObject);
begin
  MainPanel.Enabled := True;

  btnRegist.Enabled := True;
  btnModify.Enabled := True;
  btnClose.Enabled := True;

  if btnRegist.Tag = 1 then btnFind.OnClick(Self);
  if btnModify.Tag = 1 then DetailDataFetch(grdMain.Row);

  btnRegist.Caption := '등록(F8)';
  btnModify.Caption := '수정(F9)';
  btnRegist.Tag := 0;
  btnModify.Tag := 0;

  DetailPanel.Enabled := False;
  grdMain.SetFocus;
end;

procedure TBM150.btnChangeCancelClick(Sender: TObject);
begin
  SaleChangePanel.Visible := False;
  MainPanel.Enabled := True;
  grdMain.SetFocus;
end;

procedure TBM150.btnChangeRegistClick(Sender: TObject);
begin
  if Application.MessageBox('판매내역을 변경하시겠습니까?', '경고', MB_OkCancel) = IDCancel then Exit;

  Screen.Cursor := crSQLWait;
  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'update sale set '
             + '  mem_no = ''' + edtChangeAfterMemNumber.Text + ''' '
             + 'where mem_no = ''' + edtChangeBeforeMemNumber.Text + ''' ';
     with dm1.OraQuery10 do begin
       Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update tsale set '
             + '  mem_no = ''' + edtChangeAfterMemNumber.Text + ''' '
             + 'where mem_no = ''' + edtChangeBeforeMemNumber.Text + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update accumulation set '
             + '  mem_no = ''' + edtChangeAfterMemNumber.Text + ''' '
             + 'where mem_no = ''' + edtChangeBeforeMemNumber.Text + ''' ';
     with dm1.OraQuery10 do begin
       Close;
       SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update taccumulation set '
             + '  mem_no = ''' + edtChangeAfterMemNumber.Text + ''' '
              + 'where mem_no = ''' + edtChangeBeforeMemNumber.Text + ''' ';
     with dm1.OraQuery10 do begin
       Close;
       SQL.Clear;
       SQL.Text := SQLText;
       ExecSQL;
     end;

    dm1.OraSession1.Commit;
    Application.MessageBox('판매내역을 변경하였습니다.', '확인', MB_OK);
    btnChangeCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('판매내역 변경을 실패하였습니다.', ddconfirm, MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM150.btnModifyClick(Sender: TObject);
var
  iRow : Integer;
  xSolarFlag, xDmFlag, xMailSend, xSmsSend, xCardFlag, xGenderFlag, xDiv : string;
begin
  iRow := grdMain.Row;
  if btnModify.Tag = 0 then begin
    btnModify.Tag := 1;
    btnRegist.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnModify.Caption := '수정완료(F9)';
    DetailPanel.Enabled := True;
    edtMemName.SetFocus;
  end else if btnModify.Tag = 1 then begin
    if Length(Trim(edtMemName.Text)) = 0 then begin
      Application.MessageBox('성명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;

    xSolarFlag := '0';
    if rbMemSolar1.Checked then xSolarFlag := '1';

    xDmFlag := '0';
    if rbDmFlagOffice.Checked then xDmFlag := '1';

    xMailSend := '0';
    if rbMailSendNo.Checked then xMailSend := '1';

    xSmsSend := '0';
    if rbSmsSendNo.Checked then xSmsSend := '1';

    xCardFlag := '0';
    if rbCardFlagNo.Checked then xCardFlag := '1';

    xGenderFlag := '0';
    if rbMemGender1.Checked then xGenderFlag := '1';

    xDiv := '0';
    if rbMemKind1.Checked then xDiv := '1';

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'update membermanage set '
               + ' name = ''' + Trim(edtMemName.Text) + ''', '
               + ' id_no = ''' + StringReplace(Trim(edtMemIdNo.Text),'-','',[rfReplaceAll]) + ''', '
               + ' birth = ''' + Trim(edtMemBirthYear.Text) + Trim(edtMemBirthMonth.Text) + Trim(edtMemBirthDay.Text) + ''', '
               + ' solar_flag = ''' + xSolarFlag + ''', '
               + ' email = ''' + Trim(edtMemEmailId.Text) + '@' + Trim(edtMemEmailAddress.Text) + ''', '
               + ' tel = ''' + Trim(edtMemTel.Text) + ''', '
               + ' hp = ''' + Trim(edtMemHp.Text) + ''', '
               + ' post = ''' + TrimMASK(edtMemPost.Text) + ''', '
               + ' addr = ''' + Trim(edtMemAddress1.Text) + ''', '
               + ' office_name = ''' + Trim(edtOfficeName.Text) + ''', '
               + ' office_part = ''' + Trim(edtOfficePart.Text) + ''', '
               + ' office_tel = ''' + Trim(edtOfficePhone.Text) + ''', '
               + ' office_addr = ''' + Trim(edtOfficeAddress.Text) + ''', '
               + ' dm_flag = ''' + xDmFlag + ''', '
               + ' mail_send = ''' + xMailSend + ''', '
               + ' sms_send = ''' + xSmsSend + ''', '
               + ' card_flag = ''' + xCardFlag + ''', '
               + ' gender = ''' + xGenderFlag + ''', '
               + ' div = ''' + xDiv + ''', '
               + ' emp_no = ''' + MainForm.UserCode + ''' '
               + 'where mem_no = ''' + edtMemNumber.Text + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      dm1.OraSession1.Commit;
      Application.MessageBox('회원정보가 수정되었습니다.', '확인', MB_OK);

      with grdMain do begin
        BeginUpdate;
        Cells[1, iRow] := Trim(edtMemName.Text);
        Cells[3, iRow] := Trim(edtMemTel.Text);
        Cells[4, iRow] := Trim(edtMemHp.Text);
        Cells[5, iRow] := Trim(edtMemBirthYear.Text) + '-'
                        + Trim(edtMemBirthMonth.Text) + '-'
                        + Trim(edtMemBirthDay.Text);
        //--Hide Column
        Cells[10,iRow] := Trim(edtMemName.Text);
        Cells[11,iRow] := Trim(edtMemIdNo.Text);
        Cells[12,iRow] := xSolarFlag;
        Cells[13,iRow] := Trim(edtMemBirthYear.Text) + Trim(edtMemBirthMonth.Text) + Trim(edtMemBirthDay.Text);
        Cells[14,iRow] := Trim(edtMemEmailId.Text) + '@' + Trim(edtMemEmailAddress.Text);
        Cells[15,iRow] := Trim(edtMemAddress1.Text);
        Cells[16,iRow] := TrimMASK(edtMemPost.Text);
        Cells[17,iRow] := Trim(edtMemTel.Text);
        Cells[18,iRow] := Trim(edtMemHp.Text);
        //--Cells[19,iRow] := FieldByName('office_post').AsString;
        Cells[20,iRow] := Trim(edtOfficeAddress.Text);
        Cells[21,iRow] := Trim(edtOfficePhone.Text);
        Cells[24,iRow] := xDiv;
        Cells[25,iRow] := Trim(edtOfficeName.Text);
        Cells[26,iRow] := Trim(edtOfficePart.Text);
        Cells[27,iRow] := xDmFlag;
        Cells[28,iRow] := xGenderFlag;
        Cells[30,iRow] := xCardFlag;
        Cells[33,iRow] := MainForm.UserCode;
        Cells[34,iRow] := xMailSend;
        Cells[35,iRow] := xSmsSend;
        EndUpdate;
      end;
      btnCancel.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('회원정보 수정에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM150.btnNewCardCancelClick(Sender: TObject);
begin
  NewCardPublishPanel.Visible := False;
  MainPanel.Enabled := True;
  grdMain.SetFocus;
end;

procedure TBM150.btnNewCardClick(Sender: TObject);
begin
  MainPanel.Enabled := False;

  NewCardPublishPanel.Top := 204;
  NewCardPublishPanel.Left := 487;
  NewCardPublishPanel.Visible := True;
  edtNewCardBeforeMemNumber.Text := grdMain.Cells[2, grdMain.Row];
  edtNewCardBeforeMemName.Text := grdMain.Cells[1, grdMain.Row];
  edtNewCardAfterMemNumber.Clear;
  edtNewCardAfterMemName.Clear;

  edtNewCardAfterMemNumber.SetFocus;
end;

procedure TBM150.btnNewCardRegisterClick(Sender: TObject);
begin
  if Length(Trim(edtNewCardAfterMemNumber.Text)) <> 11 then begin
    Application.MessageBox('회원번호를 확인하시고 등록하세요.', '확인', MB_OK);
    edtNewCardAfterMemNumber.SetFocus;
  end;

  if Application.MessageBox('회원카드를 재발급하시겠습니까?', '경고', MB_OkCancel) = IDCancel then Exit;

  Screen.Cursor := crSQLWait;
  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'update membermanage set '
             + '  mem_no = ''' + edtNewCardAfterMemNumber.Text + ''' '
             + 'where mem_no = ''' + edtNewCardBeforeMemNumber.Text + ''' ';
     with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update sale set '
             + '  mem_no = ''' + edtNewCardAfterMemNumber.Text + ''' '
              + 'where mem_no = ''' + edtNewCardBeforeMemNumber.Text + ''' ';
    with dm1.OraQuery10 do begin
       Close;
       SQL.Clear;
       SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update tsale set '
             + '  mem_no = ''' + edtNewCardAfterMemNumber.Text + ''' '
             + 'where mem_no = ''' + edtNewCardBeforeMemNumber.Text + ''' ';
    with dm1.OraQuery10 do begin
       Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update accumulation set '
             + '  mem_no = ''' + edtNewCardAfterMemNumber.Text + ''' '
             + 'where mem_no = ''' + edtNewCardBeforeMemNumber.Text + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update taccumulation set '
             + '  mem_no = ''' + edtNewCardAfterMemNumber.Text + ''' '
              + 'where mem_no = ''' + edtNewCardBeforeMemNumber.Text + ''' ';
     with dm1.OraQuery10 do begin
       Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    dm1.OraSession1.Commit;
    SQLText := 'select * from membermanage where mem_no = ''' + edtNewCardAfterMemNumber.Text + ''' ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
       Open;
      BeginUpdate;
      Cells[2, Row] := FieldByName('mem_no').AsString;
      EndUpdate;
      edtMemNumber.Text := FieldByName('mem_no').AsString;
    end;
    Application.MessageBox('회원카드를 재발급하였습니다.', '확인', MB_OK);
    btnNewCardCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('회원카드 재발급을 실패하였습니다.', ddconfirm, MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM150.btnRegistAppendClick(Sender: TObject);
var
  xOrderCode, xWriteTime : string;
begin
  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'update membermanage set '
             + '  point = point + ' + Remove_Comma(edtAppendPointMoney.Text) + ' '
             + 'where mem_no = ''' + edtAppendMemNumber.Text + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'select max(to_number(order_no)) order_no '
             + ' from accumulation '
             + ' where write_date = ''' + FormatDateTime('YYYYMMDD', Now()) + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if FieldByName('order_no').asString = '' then begin
        xOrderCode := '1';
      end else begin
        xOrderCode := IntToStr(FieldByName('order_no').asInteger + 1);
      end;
    end;

    xWriteTime := Copy(FormatDateTime('yyyymmddhhmmss', Now()), 9, 6);

    SQLText := 'insert into accumulation (mem_no, write_date, order_no, '
             + '  save_or_use, branchcode, lay, pos_no, salecode, emp_no, write_time ) '
             + ' values ( '
             + ' ''' + edtAppendMemNumber.Text + ''', '
             + ' ''' + FormatDateTime('YYYYMMDD', Now()) + ''', '
             + ' ''' + xOrderCode + ''', '
             + ' ''2'', '
             + ' ''' + MainForm.UserBranchCode + ''', '
             + ' '   + Remove_Comma(edtAppendPointMoney.Text) + ', '
             + ' ''' + edtAppendReceipNumber.Text + ''', '
             + ' ''' + FormatDateTime('YYYYMMDD', Now()) + ''', '
             + ' ''' + MainForm.UserCode + ''', '
             + ' ''' + xWriteTime + ''') ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('적립금을 추가하였습니다.', '확인', MB_OK);
    SQLText := 'select * from membermanage where mem_no = ''' + edtAppendMemNumber.Text + ''' ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      BeginUpdate;
      Cells[22, Row] := FieldByName('point').AsString;
      EndUpdate;
      edtMemPoint.Text := Add_Comma(FieldByName('point').AsString);
    end;
    btnCancelAppend.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('적립금 추가에 실패하였습니다.', '확인', MB_OK);
  end;
end;

procedure TBM150.btnRegistClick(Sender: TObject);
var
  i : Integer;
  xOrderNo : string;
  xSolarFlag, xDmFlag, xMailSend, xSmsSend, xCardFlag, xGenderFlag, xDiv : string;
begin
  if btnRegist.Tag = 0 then begin
    btnRegist.Tag := 1;
    btnModify.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnRegist.Caption := '등록완료(F8)';
    DetailPanel.Enabled := True;

    rbMemKind0.Checked := True;
    edtMemNumber.ReadOnly := False;
    edtMemNumber.Clear;
    edtMemName.Clear;
    edtMemPoint.ReadOnly := False;
    edtMemPoint.Clear;
    edtMemId.Clear;
    edtMemIdNo.Clear;
    edtMemTel.Clear;
    edtMemHp.Clear;
    edtMemEmailId.Clear;
    edtMemEmailAddress.Clear;
    cmbbxEmailKind.ItemIndex := 0;
    edtMemPost.Clear;
    edtMemAddress1.Clear;
    edtMemAddress2.Clear;
    edtMemBirthYear.Clear;
    edtMemBirthMonth.Clear;
    edtMemBirthDay.Clear;
    edtMemBirth.Clear;
    rbMemSolar0.Checked := True;
    rbMemGender0.Checked := True;
    edtOfficeName.Clear;
    edtOfficePart.Clear;
    edtOfficePhone.Clear;
    edtOfficeAddress.Clear;
    rbDmFlagHome.Checked := True;
    rbMailSendYes.Checked := True;
    rbSmsSendYes.Checked := True;
    rbCardFlagYes.Checked := True;
    edtMemRegDate.Text := FormatDateTime('yyyy-mm-dd', Now());
    edtEmpNo.Text := MainForm.UserCode;

    edtMemNumber.SetFocus;
  end else if btnRegist.Tag = 1 then begin
    if Length(edtMemNumber.Text) = 0 then begin
      Application.MessageBox('회원번호는 필수 입력사항입니다.', '경고', MB_OK);
      edtMemNumber.SetFocus;
      Exit;
    end;
    if Length(edtMemName.Text) = 0 then begin
      Application.MessageBox('회원성명은 필수 입력사항입니다.', '경고', MB_OK);
      edtMemName.SetFocus;
      Exit;
    end;

    xSolarFlag := '0';
    if rbMemSolar1.Checked then xSolarFlag := '1';

    xDmFlag := '0';
    if rbDmFlagOffice.Checked then xDmFlag := '1';

    xMailSend := '0';
    if rbMailSendNo.Checked then xMailSend := '1';

    xSmsSend := '0';
    if rbSmsSendNo.Checked then xSmsSend := '1';

    xCardFlag := '0';
    if rbCardFlagNo.Checked then xCardFlag := '1';

    xGenderFlag := '0';
    if rbMemGender1.Checked then xGenderFlag := '1';

    xDiv := '0';
    if rbMemKind1.Checked then xDiv := '1';

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'insert into membermanage (mem_no, name, id, id_no, solar_flag, birth, email, '
               + '  addr, post, tel, hp, office_post, office_addr, office_tel, point, reg_date, div, '
               + '  office_name, office_part, dm_flag, gender, branchcode, card_flag, emp_no, mail_send, '
               + '  sms_send) '
               + 'values ('
               + ' ''' + edtMemNumber.Text + ''', '
               + ' ''' + edtMemName.Text + ''', '
               + ' ''' + edtMemId.Text + ''', '
               + ' ''' + edtMemIdNo.Text + ''', '
               + ' ''' + xSolarFlag + ''', '
               + ' ''' + Trim(edtMemBirthYear.Text) + Trim(edtMemBirthMonth.Text) + Trim(edtMemBirthDay.Text) + ''', '
               + ' ''' + Trim(edtMemEmailId.Text) + '@' + Trim(edtMemEmailAddress.Text) + ''', '
               + ' ''' + edtMemAddress1.Text + ''', '
               + ' ''' + StringReplace(edtMemPost.Text,'-','',[rfReplaceAll]) + ''', '
               + ' ''' + edtMemTel.Text + ''', '
               + ' ''' + edtMemHp.Text + ''', '
               + ' '''', '  //--edtOfficePost.Text
               + ' ''' + edtOfficeAddress.Text + ''', '
               + ' ''' + edtOfficePhone.Text + ''', '
               + ' '   + Remove_Comma(edtMemPoint.Text) + ', '
               + ' ''' + StringReplace(edtMemRegDate.Text,'-','',[rfReplaceAll]) + ''', '
               + ' ''' + xDiv + ''', '
               + ' ''' + edtOfficeName.Text + ''', '
               + ' ''' + edtOfficePart.Text + ''', '
               + ' ''' + xDmFlag + ''', '
               + ' ''' + xGenderFlag + ''', '
               + ' ''' + MainForm.UserBranchCode + ''', '
               + ' ''' + xCardFlag + ''', '
               + ' ''' + MainForm.UserCode + ''', '
               + ' ''' + xMailSend + ''', '
               + ' ''' + xSmsSend + ''') ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      //--Accumulation
      if (Length(Trim(edtMemPoint.Text)) <> 0) and (Trim(edtMemPoint.Text) <> '0') then begin
        SQLText := 'select max(to_number(order_no)) order_no '
                 + 'from accumulation '
                 + 'where write_date = ''' + FormatDateTime('YYYYMMDD',Now()) + '''';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if fieldbyname('order_no').asstring = '' then
            xOrderNo := '1'
          else begin
            xOrderNo := IntToStr(FieldByName('order_no').asInteger + 1);
          end;
        end;

        SQLText := 'insert into accumulation (mem_no, write_date, order_no, '
                 + '  save_or_use, branchcode, lay, pos_no, salecode, emp_no, write_time) '
                 + ' values ( '
                 + ' ''' + edtMemNumber.Text + ''', '
                 + ' ''' + FormatDateTime('YYYYMMDD',Now()) + ''', '
                 + ' ''' + xOrderNo + ''', '
                 + ' ''2'', '
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' '   + Remove_Comma(edtMemPoint.Text) + ', '
                 + ' '''', '
                 + ' '''', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''' + Copy(FormatDateTime('yyyymmddhhmmss', Now()), 9, 6) + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;

      dm1.OraSession1.Commit;
      Application.MessageBox('회원정보가 등록되었습니다.', '확인', MB_OK);
      edtMemNumber.ReadOnly := True;
      edtMemPoint.ReadOnly := True;
      edtFindName.Text := edtMemName.Text;
      btnCancel.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('회원정보 등록에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM150.btnRegistTempClick(Sender: TObject);
var
  i : Integer;
  xOrderNo : string;
  xSolarFlag, xDmFlag, xMailSend, xSmsSend, xCardFlag, xGenderFlag, xDiv : string;
begin
  if btnRegistTemp.Tag = 0 then begin
    btnRegistTemp.Tag := 1;
    btnRegist.Enabled := False;
    btnModify.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnRegistTemp.Caption := '임시등록완료';
    DetailPanel.Enabled := True;

    rbMemKind0.Checked := True;
    edtMemNumber.ReadOnly := False;
    edtMemNumber.Clear;
    edtMemName.Clear;
    edtMemPoint.Clear;
    edtMemId.Clear;
    edtMemIdNo.Clear;
    edtMemTel.Clear;
    edtMemHp.Clear;
    edtMemEmailId.Clear;
    edtMemEmailAddress.Clear;
    cmbbxEmailKind.ItemIndex := 0;
    edtMemPost.Clear;
    edtMemAddress1.Clear;
    edtMemAddress2.Clear;
    edtMemBirthYear.Clear;
    edtMemBirthMonth.Clear;
    edtMemBirthDay.Clear;
    edtMemBirth.Clear;
    rbMemSolar0.Checked := True;
    rbMemGender0.Checked := True;
    edtOfficeName.Clear;
    edtOfficePart.Clear;
    edtOfficePhone.Clear;
    edtOfficeAddress.Clear;
    rbDmFlagHome.Checked := True;
    rbMailSendYes.Checked := True;
    rbSmsSendYes.Checked := True;
    rbCardFlagYes.Checked := True;
    edtMemRegDate.Text := FormatDateTime('yyyy-mm-dd', Now());
    edtEmpNo.Text := MainForm.UserCode;

    edtMemNumber.SetFocus;
  end else if btnRegistTemp.Tag = 1 then begin
    if Length(edtMemNumber.Text) = 0 then begin
      Application.MessageBox('회원번호는 필수 입력사항입니다.', '경고', MB_OK);
      edtMemNumber.SetFocus;
      Exit;
    end;
    if Length(edtMemName.Text) = 0 then begin
      Application.MessageBox('회원성명은 필수 입력사항입니다.', '경고', MB_OK);
      edtMemName.SetFocus;
      Exit;
    end;

    xSolarFlag := '0';
    if rbMemSolar1.Checked then xSolarFlag := '1';

    xDmFlag := '0';
    if rbDmFlagOffice.Checked then xDmFlag := '1';

    xMailSend := '0';
    if rbMailSendNo.Checked then xMailSend := '1';

    xSmsSend := '0';
    if rbSmsSendNo.Checked then xSmsSend := '1';

    xCardFlag := '0';
    if rbCardFlagNo.Checked then xCardFlag := '1';

    xGenderFlag := '0';
    if rbMemGender1.Checked then xGenderFlag := '1';

    xDiv := '0';
    if rbMemKind1.Checked then xDiv := '1';

    dm1.OraSession1.StartTransaction;
    try
      {
      SQLText := 'insert into membermanage (mem_no, name, id, id_no, solar_flag, birth, email, '
               + '  addr, post, tel, hp, office_post, office_addr, office_tel, point, reg_date, div, '
               + '  office_name, office_part, dm_flag, gender, branchcode, card_flag, emp_no, mail_send, '
               + '  sms_send) '
               + 'values ('
               + ' ''' + edtMemNumber.Text + ''', '
               + ' ''' + edtMemName.Text + ''', '
               + ' ''' + edtMemId.Text + ''', '
               + ' ''' + edtMemIdNo.Text + ''', '
               + ' ''' + xSolarFlag + ''', '
               + ' ''' + Trim(edtMemBirthYear.Text) + Trim(edtMemBirthMonth.Text) + Trim(edtMemBirthDay.Text) + ''', '
               + ' ''' + Trim(edtMemEmailId.Text) + '@' + Trim(edtMemEmailAddress.Text) + ''', '
               + ' ''' + edtMemAddress1.Text + ''', '
               + ' ''' + StringReplace(edtMemPost.Text,'-','',[rfReplaceAll]) + ''', '
               + ' ''' + edtMemTel.Text + ''', '
               + ' ''' + edtMemHp.Text + ''', '
               + ' '''', '  //--edtOfficePost.Text
               + ' ''' + edtOfficeAddress.Text + ''', '
               + ' ''' + edtOfficePhone.Text + ''', '
               + ' '   + Remove_Comma(edtMemPoint.Text) + ', '
               + ' ''' + StringReplace(edtMemRegDate.Text,'-','',[rfReplaceAll]) + ''', '
               + ' ''' + xDiv + ''', '
               + ' ''' + edtOfficeName.Text + ''', '
               + ' ''' + edtOfficePart.Text + ''', '
               + ' ''' + xDmFlag + ''', '
               + ' ''' + xGenderFlag + ''', '
               + ' ''' + MainForm.UserBranchCode + ''', '
               + ' ''' + xCardFlag + ''', '
               + ' ''' + MainForm.UserCode + ''', '
               + ' ''' + xMailSend + ''', '
               + ' ''' + xSmsSend + ''') ';
      }
      SQLText := 'insert into membermanage (mem_no, name, div) '
               + 'values ('
               + ' ''' + edtMemNumber.Text + ''', '
               + ' ''' + edtMemName.Text + ''', '
               + ' ''' + xDiv + ''') ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      dm1.OraSession1.Commit;
      Application.MessageBox('회원정보가 임시등록되었습니다.', '확인', MB_OK);
      edtMemNumber.ReadOnly := True;
      edtMemPoint.ReadOnly := True;
      edtFindName.Text := edtMemName.Text;

      MainPanel.Enabled := True;

      btnRegist.Enabled := True;
      btnModify.Enabled := True;
      btnClose.Enabled := True;

      btnRegistTemp.Tag := 0;

      DetailPanel.Enabled := False;
      grdMain.SetFocus;
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('회원정보 등록에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM150.btnSaleChangeClick(Sender: TObject);
begin
  MainPanel.Enabled := False;

  SaleChangePanel.Top := 204;
  SaleChangePanel.Left := 487;
  SaleChangePanel.Visible := True;
  edtChangeAfterMemNumber.Text := grdMain.Cells[2, grdMain.Row];
  edtChangeAfterMemName.Text := grdMain.Cells[1, grdMain.Row];
  edtChangeBeforeMemNumber.Clear;
  edtChangeBeforeMemName.Clear;

  edtChangeBeforeMemNumber.SetFocus;
end;

procedure TBM150.btnCancelAppendClick(Sender: TObject);
begin
  PointAppendPanel.Visible := False;
  MainPanel.Enabled := True;
  grdMain.SetFocus;
end;

procedure TBM150.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM150.btnFindCancelClick(Sender: TObject);
begin
  edtFindName.Clear;
  edtFindNumber.Clear;
  edtFindPhone.Clear;
  GridClear(grdMain);
  grdMain.RowCount := 2;

  rbMemKind0.Checked := True;
  edtMemNumber.Clear;
  edtMemName.Clear;
  edtMemPoint.Clear;
  edtMemId.Clear;
  edtMemIdNo.Clear;
  edtMemTel.Clear;
  edtMemHp.Clear;
  edtMemEmailId.Clear;
  edtMemEmailAddress.Clear;
  cmbbxEmailKind.ItemIndex := 0;
  edtMemPost.Clear;
  edtMemAddress1.Clear;
  edtMemAddress2.Clear;
  edtMemBirthYear.Clear;
  edtMemBirthMonth.Clear;
  edtMemBirthDay.Clear;
  edtMemBirth.Clear;
  rbMemSolar0.Checked := True;
  rbMemGender0.Checked := True;
  edtOfficeName.Clear;
  edtOfficePart.Clear;
  edtOfficePhone.Clear;
  edtOfficeAddress.Clear;
  rbDmFlagHome.Checked := True;
  rbMailSendYes.Checked := True;
  rbSmsSendYes.Checked := True;
  rbCardFlagYes.Checked := True;
  edtMemRegDate.Text := FormatDateTime('yyyy-mm-dd', Now());
  edtEmpNo.Text := MainForm.UserCode;

  edtFindName.SetFocus;
end;

procedure TBM150.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
begin
  if (Length(Trim(edtFindName.Text)) = 0) and (Length(Trim(edtFindNumber.Text)) = 0) and
     (Length(Trim(edtFindPhone.Text)) = 0) and
     (not chkbxRegDate.Checked) and (not chkbxRegBranch.Checked) then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindName.SetFocus();
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select * '
             + 'from membermanage ';
    if rbKind9.Checked then begin
      SQLText := SQLText + 'where div in (''0'',''1'',''2'') ';
    end;
    if rbKind2.Checked then begin
      SQLText := SQLText + 'where div = ''2'' ';
    end;
    if rbKind1.Checked then begin
      SQLText := SQLText + 'where div = ''1'' ';
    end;
    if rbKind0.Checked then begin
      SQLText := SQLText + 'where div = ''0'' ';
    end;

    if Length(Trim(edtFindName.Text)) <> 0 then begin
      SQLText := SQLText + ' and name like ''%' + Trim(edtFindName.Text) + '%'' ';
    end;
    if Length(Trim(edtFindNumber.Text)) <> 0 then begin
      SQLText := SQLText + ' and mem_no like ''' + Trim(edtFindNumber.Text) + '%'' ';
    end;
    if Length(Trim(edtFindPhone.Text)) <> 0 then begin
      SQLText := SQLText + ' and (tel like ''%' + Trim(edtFindPhone.Text) + '%'' or hp like ''%' + Trim(edtFindPhone.Text) + '%'') ';
    end;
    if chkbxRegDate.Checked then begin
      SQLText := SQLtext
               + ' and reg_date between ''' + FormatDateTime('yyyymmdd', dtpFromDate.Date) + ''' and ''' + FormatDateTime('yyyymmdd', dtpToDate.Date) + ''' ';
    end;
    if chkbxRegBranch.Checked then begin
      SQLText := SQLtext
               + ' and branchcode = ''' + IntToStr(Integer(combxRegBranch.Items.Objects[combxRegBranch.ItemIndex])) + ''' ';
    end;
    if (Length(Trim(edtFindName.Text)) = 0) and (Length(Trim(edtFindNumber.Text)) <> 0) then begin
      SQLText := SQLText + 'order by mem_no ';
    end else begin
      SQLText := SQLText + 'order by name ';
    end;
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        InitDataFetch;
      end else begin
        grdMain.RowCount := 3;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    grdMain.OnRowChanging(grdMain, 0, 1, Allow);
  end;
end;

procedure TBM150.chkbxRegBranchClick(Sender: TObject);
begin
  if chkbxRegBranch.Checked then begin
    combxRegBranch.Enabled := True;
  end else begin
    combxRegBranch.ItemIndex := 0;
    combxRegBranch.Enabled := False;
  end;
end;

procedure TBM150.chkbxRegDateClick(Sender: TObject);
begin
  if chkbxRegDate.Checked then begin
    dtpFromDate.Enabled := True;
    dtpToDate.Enabled := True;
    dtpFromDate.Date := Now()-20;
    dtpToDate.Date := Now();
  end else begin
    dtpFromDate.Enabled := False;
    dtpToDate.Enabled := False;
  end;
end;

procedure TBM150.cmbbxEmailKindChange(Sender: TObject);
begin
  if cmbbxEmailKind.ItemIndex = 0 then begin
      edtMemEmailAddress.Clear;
    end else begin
      edtMemEmailAddress.Text := cmbbxEmailKind.Text;
    end;
  edtMemEmailAddress.SetFocus;
end;

procedure TBM150.cmbbxEmailKindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if cmbbxEmailKind.ItemIndex = 0 then begin
      edtMemEmailAddress.Clear;
    end else begin
      edtMemEmailAddress.Text := cmbbxEmailKind.Text;
    end;
    edtMemEmailAddress.SetFocus;
  end;
end;

procedure TBM150.edtMemBirthDayExit(Sender: TObject);
begin
  edtMemBirthDay.Text := Format('%2.2d', [StrToInt(edtMemBirthDay.Text)]);
end;

procedure TBM150.edtMemBirthMonthExit(Sender: TObject);
begin
  edtMemBirthMonth.Text := Format('%2.2d', [StrToInt(edtMemBirthMonth.Text)]);
end;

procedure TBM150.edtMemNumberExit(Sender: TObject);
begin
  if not edtMemNumber.Modified then Exit;

  if btnRegist.Tag = 1 then begin
    if Length(Trim(edtMemNumber.Text)) <> 11 then begin
      Application.MessageBox('회원번호 확인하시고 다시 입력하세요.', '경고', MB_OK);
      edtMemNumber.SetFocus;
      Exit;
    end;

    SQLText := 'select * from membermanage where mem_no = ''' + Trim(edtMemNumber.Text) + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        Application.MessageBox('이미 등록된 회원번호입니다.', '경고', MB_OK);
        edtMemNumber.SetFocus;
      end;
    end;
  end;
end;

procedure TBM150.edtMemPointExit(Sender: TObject);
begin
  if Length(Trim(edtMemPoint.Text)) = 0 then edtMemPoint.Text := '0';
  edtMemPoint.Text := Add_Comma(Remove_Comma(edtMemPoint.Text));
end;

procedure TBM150.edtNewCardAfterMemNumberExit(Sender: TObject);
begin
  SQLText := 'select * from membermanage where mem_no = ''' + Trim(edtNewCardAfterMemNumber.Text) + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      Application.MessageBox('변경할 수 없는 회원번호입니다.', '경고', MB_OK);
      edtNewCardAfterMemNumber.SetFocus;
    end;
  end;
end;

procedure TBM150.edtAppendPointMoneyExit(Sender: TObject);
begin
  edtAppendPointMoney.Text := Add_Comma(edtAppendPointMoney.Text);
end;

procedure TBM150.edtChangeBeforeMemNumberChange(Sender: TObject);
begin
  if not edtChangeBeforeMemNumber.Modified then exit;

  if not lstbxFindMemNumber.Visible then begin
    lstbxFindMemNumber.Visible := True;
    lstbxFindMemNumber.Left := edtChangeBeforeMemNumber.Left - 70;
    lstbxFindMemNumber.Top := edtChangeBeforeMemNumber.Top + edtChangeBeforeMemNumber.Height;
    lstbxFindMemNumber.Height := 60;
    lstbxFindMemNumber.Width := edtChangeBeforeMemNumber.Width + 70;
  end;

  SQLText := 'select mem_no, name '
           + 'from membermanage '
           + 'where mem_no like ''' + edtChangeBeforeMemNumber.Text + '%'' '
           + '  and rownum < 11 '
           + 'order by mem_no ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxFindMemNumber.Clear;
    while not EOF do begin
      lstbxFindMemNumber.Items.Add(fieldbyname('mem_no').asstring + ' -> ' +fieldbyname('name').asstring);
      Next;
    end;
  end;
end;

procedure TBM150.edtChangeBeforeMemNumberKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxFindMemNumber.Visible = True then begin
                lstbxFindMemNumber.ItemIndex := 0;
                lstbxFindMemNumber.SetFocus;
              end;
  end;
end;

procedure TBM150.edtFindNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Sender = edtMemName then begin
      if btnRegist.Tag = 1 then begin
        edtMemPoint.SetFocus;
      end else if btnModify.Tag = 1 then begin
        edtMemIdNo.SetFocus;
      end else begin
        SelectNext(Sender as TWinControl, True, True);
      end;
      Exit;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM150.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM150.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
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

procedure TBM150.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(7, 39);
  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    combxRegBranch.Clear;
    for i := 0 to RecordCount-1 do begin
      combxRegBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
  end;
end;

procedure TBM150.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
    VK_F7 : btnCancelClick(Self);
    VK_F8 : btnRegistClick(Self);
    VK_F9 : btnModifyClick(Self);
    //--VK_F10 : btnPointAppendClick(Self);
  end;
end;

procedure TBM150.FormShow(Sender: TObject);
begin
  DetailPanel.Enabled := False;

  rbKind9.Checked := True;
  rbKind2.Checked := False;
  rbKind1.Checked := False;
  rbKind0.Checked := False;
  chkbxRegDate.Checked := False;
  chkbxRegBranch.Checked := False;

  edtFindName.SetFocus;
end;

procedure TBM150.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM150.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  grdMain.Row := ARow;
  if (ARow > 0) and (ACol = 6) then begin
    try
      BM150_1 := TBM150_1.Create(Application);
      BM150_1.edtFindMemNumber.Text := grdMain.Cells[2, ARow];
      BM150_1.edtFindMemName.Text := grdMain.Cells[1, ARow];
      BM150_1.ShowModal;
    finally
      BM150_1.Free;
    end;
    grdMain.SetFocus;
  end;
end;

procedure TBM150.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..5] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM150.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(7, 39);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(7, 39);
    AutoNumberCol(0);
    OnRowChanging(Sender, 0, grdMain.Row, Allow);
  end;
end;

procedure TBM150.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..5]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1]) then HAlign := taLeftJustify;
end;

procedure TBM150.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..5 : AStyle := ssAlphabetic;
    6..39 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM150.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM150.InitDataFetch;
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  with dm1.OraQuery1, grdMain do begin
    First;
    BeginUpdate;
    RowCount := RecordCount + 2;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('name').AsString;
      Cells[2, i] := FieldByName('mem_no').AsString;
      Cells[3, i] := FieldByName('tel').AsString;
      Cells[4, i] := FieldByName('hp').AsString;
      Cells[5, i] := Copy(FieldByName('birth').AsString, 1, 4) + '-'
                   + Copy(FieldByName('birth').AsString, 5, 2) + '-'
                   + Copy(FieldByName('birth').AsString, 7, 2);
      AddButton(6, i, 32, 19, '...', haCenter, vaCenter);
      //--Hide Column
      Cells[7, i] := FieldByName('mem_no').AsString;
      Cells[8, i] := FieldByName('id').AsString;
      Cells[9, i] := FieldByName('pwd').AsString;
      Cells[10,i] := FieldByName('name').AsString;
      Cells[11,i] := FieldByName('id_no').AsString;
      Cells[12,i] := FieldByName('solar_flag').AsString;
      Cells[13,i] := FieldByName('birth').AsString;
      Cells[14,i] := FieldByName('email').AsString;
      Cells[15,i] := FieldByName('addr').AsString;
      Cells[16,i] := FieldByName('post').AsString;
      Cells[17,i] := FieldByName('tel').AsString;
      Cells[18,i] := FieldByName('hp').AsString;
      Cells[19,i] := FieldByName('office_post').AsString;
      Cells[20,i] := FieldByName('office_addr').AsString;
      Cells[21,i] := FieldByName('office_tel').AsString;
      Cells[22,i] := FieldByName('point').AsString;
      Cells[23,i] := FieldByName('reg_date').AsString;
      Cells[24,i] := FieldByName('div').AsString;
      Cells[25,i] := FieldByName('office_name').AsString;
      Cells[26,i] := FieldByName('office_part').AsString;
      Cells[27,i] := FieldByName('dm_flag').AsString;
      Cells[28,i] := FieldByName('gender').AsString;
      Cells[29,i] := FieldByName('branchcode').AsString;
      Cells[30,i] := FieldByName('card_flag').AsString;
      Cells[31,i] := StringReplace(FieldByName('memo').AsString, #10#10, #13, [rfReplaceAll]);
      Cells[32,i] := FieldByName('mailling').AsString;
      Cells[33,i] := FieldByName('emp_no').AsString;
      Cells[34,i] := FieldByName('mail_send').AsString;
      Cells[35,i] := FieldByName('sms_send').AsString;
      Cells[36,i] := '';
      Cells[37,i] := '';
      Cells[38,i] := '';
      Cells[39,i] := '';
      Next;
    end;
    EndUpdate;
    for i := 0 to 6 do Cells[i, RowCount-1] := '';
    Cells[1, RowCount-1] := '회원수 :';
    Cells[2, RowCount-1] := Add_Comma(IntToStr(RecordCount)) + ' 명';
    FloatingFooter.Invalidate;
  end;
end;

procedure TBM150.lstbxFindMemNumberKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    edtChangeBeforeMemNumber.Text := Copy(lstbxFindMemNumber.Items.Strings[lstbxFindMemNumber.ItemIndex], 1, 11);
    SQLText := 'select mem_no, name from membermanage where mem_no = ''' + edtChangeBeforeMemNumber.Text + ''' ';
    with dm1.OraQuery9 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtChangeBeforeMemName.Text := FieldByName('name').AsString;
      end else begin
        edtChangeBeforeMemName.Clear;
      end;
    end;
    lstbxFindMemNumber.Visible := False;
    edtChangeBeforeMemNumber.SetFocus;
  end;
end;

procedure TBM150.mnuMemCardChangeClick(Sender: TObject);
begin
  with NewCardPublishPanel do begin
    if (grdMain.Row > 0) and (grdMain.Row < grdMain.RowCount) then begin
      MainPanel.Enabled := False;
      NewCardPublishPanel.Visible := True;
      NewCardPublishPanel.Top := 225;
      NewCardPublishPanel.Left := 35;
      edtNewCardBeforeMemNumber.Text := grdMain.Cells[2, grdMain.Row];
      edtNewCardBeforeMemName.Text := grdMain.Cells[1, grdMain.Row];
    end;
    edtNewCardAfterMemNumber.SetFocus;
  end;
end;

procedure TBM150.mnuMemPointClick(Sender: TObject);
begin
  with PointAppendPanel do begin
    if (grdMain.Row > 0) and (grdMain.Row < grdMain.RowCount) then begin
      MainPanel.Enabled := False;
      PointAppendPanel.Visible := True;
      PointAppendPanel.Top := 180;
      PointAppendPanel.Left := 545;
      edtAppendMemNumber.Text := grdMain.Cells[2, grdMain.Row];
      edtAppendMemName.Text := grdMain.Cells[1, grdMain.Row];
    end;
    edtAppendReceipNumber.SetFocus;
  end;
end;

procedure TBM150.mnuMemSaleClick(Sender: TObject);
begin
  with SaleChangePanel do begin
    if (grdMain.Row > 0) and (grdMain.Row < grdMain.RowCount) then begin
      MainPanel.Enabled := False;
      SaleChangePanel.Visible := True;
      SaleChangePanel.Top := 225;
      SaleChangePanel.Left := 35;
      edtChangeAfterMemNumber.Text := grdMain.Cells[2, grdMain.Row];
      edtChangeAfterMemName.Text := grdMain.Cells[1, grdMain.Row];
    end;
    edtChangeBeforeMemNumber.SetFocus;
  end;
end;

procedure TBM150.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist, btnModify, btnCancel]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM150.btnPointAppendClick(Sender: TObject);
begin
  MainPanel.Enabled := False;

  PointAppendPanel.Top := 204;
  PointAppendPanel.Left := 487;
  PointAppendPanel.Visible := True;
  edtAppendMemNumber.Text := grdMain.Cells[2, grdMain.Row];
  edtAppendMemName.Text := grdMain.Cells[1, grdMain.Row];
  edtAppendReceipNumber.Clear;
  edtAppendPointMoney.Clear;

  edtAppendReceipNumber.SetFocus;
end;

procedure TBM150.btnPostFindClick(Sender: TObject);
begin
  PostFind := TPostFind.Create(Self);
  try
    PostFind.ShowModal;
  finally
    if PostFind.ModalResult = mrOK then begin
      Self.edtMemPost.Text := StringReplace(PostFind.txtPostCode,'-', '', [rfReplaceAll]);
      Self.edtMemAddress1.Text := PostFind.txtAddress;
    end;
    PostFind.Free;
    edtMemAddress1.SetFocus;
    edtMemAddress1.SelStart := Length(edtMemAddress1.Text);
  end;
end;

procedure TBM150.DetailDataFetch(iRow: Integer);
var
  i, n : integer;
begin
  with grdMain do begin
    SQLText := 'select * from branch where branchcode = ''' + Cells[29, iRow] + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtBranchName.Text := FieldByName('name').AsString;
      end else begin
        edtBranchName.Text := '';
      end;
    end;
    if Cells[24, iRow] = '2' then begin
      rbMemKind2.Checked := True;
    end else if Cells[24, iRow] = '1' then begin
      rbMemKind1.Checked := True;
    end else begin
      rbMemKind0.Checked := True;
    end;
    edtMemNumber.Text := Cells[2, iRow];
    edtMemName.Text := Cells[1, iRow];
    edtMemPoint.Text := Add_Comma(Cells[22, iRow]);
    edtMemId.Text := Cells[8, iRow];
    edtMemIdNo.Text := Copy(Cells[11, iRow], 1, 6) + '-' + '*******';
    edtMemTel.Text := Cells[17, iRow];
    edtMemHp.Text := Cells[18, iRow];
    for i := 1 to Length(Trim(Cells[14, iRow])) do begin
      if Copy(Trim(Cells[14, iRow]), i, 1) = '@' then n := i;
    end;
    edtMemEmailId.Text := Copy(Cells[14, iRow], 1, n-1);
    edtMemEmailAddress.Text := Copy(Cells[14, iRow], n+1, Length(Trim(Cells[14, iRow])));
    edtMemPost.Text := Cells[16, iRow];
    edtMemAddress1.Text := Cells[15, iRow];
    edtMemAddress2.Text := Cells[15, iRow];
    edtMemBirthYear.Text := Copy(Cells[13, iRow], 1, 4);
    edtMemBirthMonth.Text := Copy(Cells[13, iRow], 5, 2);
    edtMemBirthDay.Text := Copy(Cells[13, iRow], 7, 2);
    if Cells[12, iRow] = '0' then begin
      rbMemSolar0.Checked := True;
    end else begin
      rbMemSolar1.Checked := True;
    end;
    if Cells[28, iRow] = '0' then begin
      rbMemGender0.Checked := True;
    end else begin
      rbMemGender1.Checked := True;
    end;

    edtOfficeName.Text := Cells[25, iRow];
    edtOfficePart.Text := Cells[26, iRow];
    edtOfficePhone.Text := Cells[21, iRow];
    //--Cells[19,i] := FieldByName('office_post').AsString;
    edtOfficeAddress.Text := Cells[20, iRow];



    if Cells[27, iRow] = '0' then begin
      rbDmFlagHome.Checked := True;
    end else begin
      rbDmFlagOffice.Checked := True;
    end;
    if Cells[34, iRow] = '0' then begin
      rbMailSendYes.Checked := True;
    end else begin
      rbMailSendNo.Checked := True;
    end;
    if Cells[35, iRow] = '0' then begin
      rbSmsSendYes.Checked := True;
    end else begin
      rbSmsSendNo.Checked := True;
    end;
    if Cells[30, iRow] = '0' then begin
      rbCardFlagYes.Checked := True;
    end else begin
      rbCardFlagNo.Checked := True;
    end;
    edtMemRegDate.Text := Copy(Cells[23, iRow], 1, 4) + '-'
                        + Copy(Cells[23, iRow], 5, 2) + '-'
                        + Copy(Cells[23, iRow], 7, 2);

    edtMemBirth.Text := Cells[13, iRow];
    //--Cells[31,i] := StringReplace(FieldByName('memo').AsString, #10#10, #13, [rfReplaceAll]);
    edtEmpNo.Text := Cells[33, iRow];
  end;
  grdMain.SetFocus;
end;

end.
