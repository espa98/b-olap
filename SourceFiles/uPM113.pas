unit uPM113;

interface

uses
  GUnit_2,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox;

type
  TPM113 = class(TForm)
    CardAcceptPanel: TLMDSimplePanel;
    Label64: TLabel;
    Panel16: TPanel;
    btnCardAcceptAppendCancel: TButton;
    btnCardAcceptAppend: TButton;
    btnCardAcceptAppendMashine: TButton;
    Panel17: TPanel;
    Label68: TLabel;
    Label70: TLabel;
    Label72: TLabel;
    Label73: TLabel;
    Label76: TLabel;
    Label78: TLabel;
    Label79: TLabel;
    Label80: TLabel;
    Label81: TLabel;
    edtCardCardMoney: TEdit;
    edtCardMonth: TEdit;
    edtCardSaleDate: TEdit;
    edtCardPreAcceptNo: TEdit;
    edtCardCardNo: TEdit;
    edtCardCardKind: TEdit;
    edtCardAcceptNo: TEdit;
    edtCardMessage: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure edtCardMonthEnter(Sender: TObject);
    procedure edtCardMonthExit(Sender: TObject);
    procedure edtCardMonthKeyPress(Sender: TObject; var Key: Char);
    procedure edtCardSaleDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtCardPreAcceptNoKeyPress(Sender: TObject; var Key: Char);
    procedure edtCardCardNoEnter(Sender: TObject);
    procedure edtCardCardNoExit(Sender: TObject);
    procedure edtCardCardNoKeyPress(Sender: TObject; var Key: Char);
    procedure btnCardAcceptAppendClick(Sender: TObject);
    procedure btnCardAcceptAppendCancelClick(Sender: TObject);
    procedure btnCardAcceptAppendMashineClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  PM113: TPM113;
  SQLText : string;
  Check_YesNo : string;

implementation

{$R *.dfm}

uses uMainForm, uDataUnit;

{
function FDIK_Initialize(): integer; stdcall; external 'fdikpos43.dll';
function FDIK_ReadTerminalNumber(out_terminal_number : PAnsiChar): integer; stdcall; external 'fdikpos43.dll';
function FDIK_ReadTranSequenceNumber(out_sequence_number : PAnsiChar): integer; stdcall; external 'fdikpos43.dll';
function FDIK_CreditAuth_Simple(in_terminal_id, in_sequence_number, in_pos_initial, in_temp_info, in_credit_info,
                                in_credit_input_type, in_install_period, in_total_amount, in_service_amount,
                                in_tax_amount, in_ocb_card_info, in_ocb_input_type, in_sign_comp_method, in_sign_mac,
                                in_sign_data,
                                out_print_flag, out_res_code, out_auth_number, out_auth_date, out_member_number,
                                out_ddc_flag, out_ddc_number, out_res_msg, out_card_name, out_issuer_code, out_issuer_name,
                                out_acquirer_code, out_acquirer_name, out_gift_cash, out_notice, out_ocb_res_code, out_customer_name,
                                out_add_point, out_save_point, out_usable_point, out_broad_msg : PAnsiChar): integer;
                                stdcall; external 'fdikpos43.dll';
function FDIK_CreditCancel_Simple(in_terminal_id, in_sequence_number, in_pos_initial, in_temp_info, in_cancel_type,
                                in_credit_info, in_credit_input_type, in_install_period, in_total_amount, in_service_amount,
                                in_tax_amount, in_before_auth_number, in_before_auth_date, in_ocb_card_info, in_ocb_input_type,
                                in_sign_comp_method, in_sign_mac, in_sign_data,
                                out_print_flag, out_res_code, out_auth_number, out_auth_date, out_member_number,
                                out_ddc_flag, out_ddc_number, out_res_msg, out_card_name, out_issuer_code, out_issuer_name,
                                out_acquirer_code, out_acquirer_name, out_gift_cash, out_notice, out_ocb_res_code, out_customer_name,
                                out_add_point, out_save_point, out_usable_point, out_broad_msg : PAnsiChar): integer;
                                stdcall; external 'fdikpos43.dll';
function FD_DisplayOption(option, x, y : integer): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
function FD_SignViewOption(option : integer): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
function FD_SetKeyboardCommand(ui_option, ok_value : integer; ok_str : AnsiString; cancel_value : integer;
                               cancel_st : AnsiString): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
function FD_SignPADService(cat_id, card_num, tran_num, msg1, msg2, msg3, msg4 : PAnsiChar): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
function FD_GetSignPADInfoData(lcd_type, def_func, model_no, sw_version, compress_method : PAnsiChar): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
function FD_GetSignData(sign_file, sign_data, sign_size, hash_data : PAnsiChar): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
}

procedure TPM113.btnCardAcceptAppendCancelClick(Sender: TObject);
begin
  if Check_YesNo = 'NO' then begin
    xKeyInFlag := 'S';
    Close;
  end;
end;

procedure TPM113.btnCardAcceptAppendClick(Sender: TObject);
begin
  if Check_YesNo = 'YES' then ModalResult := mrOK;
end;

procedure TPM113.btnCardAcceptAppendMashineClick(Sender: TObject);
begin
  if Check_YesNo = 'NO' then begin
    xKeyInFlag := 'K';
    Close;
  end;
end;

procedure TPM113.edtCardCardNoEnter(Sender: TObject);
begin
  edtCardCardNo.Clear;
  Check_YesNo := 'NO';
end;

procedure TPM113.edtCardCardNoExit(Sender: TObject);
var
  i, nValue, xStartNo : integer;
  CreditAuth : array [1..39] of PAnsiChar;
  SignAccept : array [1..7] of PAnsiChar;
  SignInfo : array [1..5] of PAnsiChar;
  SignData : array [1..4] of PAnsiChar;
  msg1, msg2, msg3 : AnsiString;
  xInputType, xCancelType, SignCheck : AnsiString;
  xxCardNoCard, xxCardMonth, xxCardCardMoney, xxCardPreAcceptNo, xxCardSaleDate : AnsiString;
begin
  if Length(edtCardCardNo.Text) < 37 then Exit;

  xMoney := '';
  xVatMoney := '';

  xxCardMonth := edtCardMonth.Text;
  xxCardCardMoney := Remove_Comma(edtCardCardMoney.Text);
  xxCardPreAcceptNo := edtCardPreAcceptNo.Text;
  xxCardSaleDate := edtCardSaleDate.Text;

  SignCheck := 'N';
  xStartNo := (Length(edtCardCardNo.Text) - 37) + 1;
  xCardNo := Copy(edtCardCardNo.Text, xStartNo, 37);
  xxCardNoCard := Copy(edtCardCardNo.Text, xStartNo, 37);
  edtCardCardNo.Text := Copy(xCardNo, 1, 16);

  for i := 1 to 39 do CreditAuth[i] := AllocMem(1536);
  for i := 1 to 7 do SignAccept[i] := AllocMem(1536);
  for i := 1 to 5 do SignInfo[i] := AllocMem(1536);
  for i := 1 to 4 do SignData[i] := AllocMem(1536);

  xInputType := 'S';
  xCancelType := '0';
  {
  nValue := FDIK_Initialize();
  nValue := FD_DisplayOption(0, 0, 0);
  if nValue = 0 then begin
    nValue := FD_SignViewOption(1);
    if nValue = 0 then begin
      nValue := FD_SetKeyboardCommand(1, 119, '입력(F8)', 120, '종료(F9)');
      if nValue = 0 then begin
        nValue := FDIK_ReadTerminalNumber(SignAccept[1]);
        CopyMemory(SignAccept[2], PAnsiChar(Copy(xxCardNoCard,1,16)), 16);
        nValue := FDIK_ReadTranSequenceNumber(SignAccept[3]);
        if CardTrans_Flag = 0 then begin
          msg1 := '신용승인';
        end else if CardTrans_Flag = 1 then begin
          msg1 := '승인취소';
        end;
        CopyMemory(SignAccept[4], PAnsiChar(msg1), 16);
        msg2 := '서명하세요.';
        CopyMemory(SignAccept[5], PAnsiChar(msg2), 16);
        msg3 := edtCardCardMoney.Text + '원';
        CopyMemory(SignAccept[6], PAnsiChar(msg3), 16);
        CopyMemory(SignAccept[7], PAnsiChar(''), 16);
        nValue := FD_SignPADService(SignAccept[1], SignAccept[2], SignAccept[3],
                                    SignAccept[4], SignAccept[5], SignAccept[6], SignAccept[7]);
        if nValue = 1 then begin
          nValue := FD_GetSignPADInfoData(SignInfo[1], SignInfo[2], SignInfo[3], SignInfo[4], SignInfo[5]);
          nValue := FD_GetSignData(SignData[1], SignData[2], SignData[3], SignData[4]);
          SignCheck := 'Y';
        end else begin
          SignCheck := 'N';
          edtCardMessage.Text := '사인을 취소하였습니다.';
        end;
      end else begin
        SignCheck := 'N';
        edtCardMessage.Text := '사인을 취소하였습니다.';
      end;
    end;
  end;

  if SignCheck = 'Y' then begin
    CreditAuth[1] := SignAccept[1];
    CreditAuth[2] := SignAccept[3];
    CopyMemory(CreditAuth[3], PAnsiChar('AlphaSoft'), 12);
    CopyMemory(CreditAuth[4], PAnsiChar(''), 8);
    if CardTrans_Flag = 1 then begin
      CopyMemory(CreditAuth[5], PAnsiChar(xCancelType), 1);
    end;
    CopyMemory(CreditAuth[6], PAnsiChar(xxCardNoCard), 37);
    CopyMemory(CreditAuth[7], PAnsiChar(xInputType), 1);
    if xxCardMonth = '00' then xxCardMonth := '';
    CopyMemory(CreditAuth[8], PAnsiChar(xxCardMonth), 2);
    CopyMemory(CreditAuth[9], PAnsiChar(xxCardCardMoney), 10);
    CopyMemory(CreditAuth[10], PAnsiChar(''), 10);
    CopyMemory(CreditAuth[11], PAnsiChar(''), 10);

    if CardTrans_Flag = 1 then begin
      CopyMemory(CreditAuth[12], PAnsiChar(xxCardPreAcceptNo), 12);
      CopyMemory(CreditAuth[13], PAnsiChar(xxCardSaleDate), 6);
    end;
    CopyMemory(CreditAuth[14], PAnsiChar(''), 37);
    CopyMemory(CreditAuth[15], PAnsiChar(''), 1);
    CopyMemory(CreditAuth[16], PAnsiChar(SignInfo[5]), 2);
    CopyMemory(CreditAuth[17], PAnsiChar(SignData[4]), 32);
    CopyMemory(CreditAuth[18], PAnsiChar(SignData[2]), 1536);

    try
      if CardTrans_Flag = 0 then begin
        nValue := FDIK_CreditAuth_Simple(CreditAuth[1], CreditAuth[2], CreditAuth[3], CreditAuth[4],
          CreditAuth[6], CreditAuth[7], CreditAuth[8], CreditAuth[9], CreditAuth[10], CreditAuth[11],
          CreditAuth[14], CreditAuth[15], CreditAuth[16], CreditAuth[17], CreditAuth[18], CreditAuth[19],
          CreditAuth[20], CreditAuth[21], CreditAuth[22], CreditAuth[23], CreditAuth[24], CreditAuth[25],
          CreditAuth[26], CreditAuth[27], CreditAuth[28], CreditAuth[29], CreditAuth[30], CreditAuth[31],
          CreditAuth[32], CreditAuth[33], CreditAuth[34], CreditAuth[35], CreditAuth[36], CreditAuth[37],
          CreditAuth[38], CreditAuth[39]);
      end else if CardTrans_Flag = 1 then begin
        nValue := FDIK_CreditCancel_Simple(CreditAuth[1], CreditAuth[2], CreditAuth[3], CreditAuth[4],
          CreditAuth[5], CreditAuth[6], CreditAuth[7], CreditAuth[8], CreditAuth[9], CreditAuth[10],
          CreditAuth[11], CreditAuth[12], CreditAuth[13], CreditAuth[14], CreditAuth[15], CreditAuth[16],
          CreditAuth[17], CreditAuth[18], CreditAuth[19], CreditAuth[20], CreditAuth[21], CreditAuth[22],
          CreditAuth[23], CreditAuth[24], CreditAuth[25], CreditAuth[26], CreditAuth[27], CreditAuth[28],
          CreditAuth[29], CreditAuth[30], CreditAuth[31], CreditAuth[32], CreditAuth[33], CreditAuth[34],
          CreditAuth[35], CreditAuth[36], CreditAuth[37], CreditAuth[38], CreditAuth[39]);
      end;
    except
      On E : EAccessViolation do
    end;

    if nValue = 1 then begin  //--망취소
      edtCardMessage.Text := '네트워크 이상. 다시 승인하세요.';
      for i := 1 to 39 do FreeMem(CreditAuth[i]);
      for i := 1 to 5 do FreeMem(SignInfo[i]);
      for i := 1 to 4 do FreeMem(SignData[i]);
      edtCardCardNo.SetFocus;
    end else begin
      if (nValue = 0) and (CreditAuth[20] = '0000') then begin
        edtCardCardKind.Text := CreditAuth[27];
        edtCardAcceptNo.Text := CreditAuth[21];
        edtCardMessage.Text:= CreditAuth[26];

        btnCardAcceptAppend.Enabled := True;
        btnCardAcceptAppendCancel.Enabled := False;
        btnCardAcceptAppendMashine.Enabled := False;

        Check_YesNo := 'YES';
        edtCardMessage.SetFocus;

        xTerminal := CreditAuth[1];
        xCardName := CreditAuth[27];
        xStoreNo := CreditAuth[23];
        xAcceptNo := CreditAuth[21];
        xAcceptDate := CreditAuth[22];
        xInputCode := CreditAuth[30];
        xInputName := CreditAuth[31];
        xPubCode := CreditAuth[28];
        xPubName := CreditAuth[29];
        xDSCKind := 'Y';
        xPrintNo := '';
        if CreditAuth[24] = 'D' then begin
          xDSCKind := 'N';
          xPrintNo := CreditAuth[25];
        end;
        Check_YesNo := 'YES';
      end else begin
        edtCardMessage.Text:= CreditAuth[26];
        Check_YesNo := 'NO';
        edtCardCardNo.SetFocus;
      end;
    end;
  end else begin
    Check_YesNo := 'NO';
    for i := 1 to 39 do FreeMem(CreditAuth[i]);
    for i := 1 to 5 do FreeMem(SignInfo[i]);
    for i := 1 to 4 do FreeMem(SignData[i]);
    edtCardCardNo.SetFocus;
  end;

  for i := 1 to 39 do FreeMem(CreditAuth[i]);
  //--for i := 1 to 7 do FreeMem(SignAccept[i]);
  for i := 1 to 5 do FreeMem(SignInfo[i]);
  for i := 1 to 4 do FreeMem(SignData[i]);
  }
end;

procedure TPM113.edtCardCardNoKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtCardCardKind.SetFocus;
    edtCardCardKind.SelStart := 0;
  end;
end;

procedure TPM113.edtCardMonthEnter(Sender: TObject);
begin
  edtCardMonth.Clear;
end;

procedure TPM113.edtCardMonthExit(Sender: TObject);
begin
  if Trim(edtCardMonth.Text) = '' then edtCardMonth.Text := '00';
  edtCardMonth.Text := Format('%2.2d',[StrToInt(edtCardMonth.Text)]);
  xPayTerm := Trim(edtCardMonth.Text);
  Check_YesNo := 'NO';
end;

procedure TPM113.edtCardMonthKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if CardTrans_Flag = 0 then begin
      edtCardCardNo.SetFocus;
    end else begin
      edtCardSaleDate.SetFocus;
    end;
  end;
end;

procedure TPM113.edtCardPreAcceptNoKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtCardCardNo.SetFocus;
  end;
end;

procedure TPM113.edtCardSaleDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Length(edtCardSaleDate.Text) = 8 then edtCardSaleDate.Text := Copy(edtCardSaleDate.Text, 3,6);
    edtCardPreAcceptNo.SetFocus;
  end;
end;

procedure TPM113.FormActivate(Sender: TObject);
begin
  if CardTrans_Flag = 1 then begin
    edtCardSaleDate.ReadOnly := False;
    edtCardSaleDate.Color := clWindow;
    edtCardPreAcceptNo.ReadOnly := False;
    edtCardPreAcceptNo.Color := clWindow;
  end;

  Check_YesNo := 'NO';
  edtCardMonth.SetFocus;
end;

procedure TPM113.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TPM113.FormCreate(Sender: TObject);
begin
//
end;

procedure TPM113.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F7 : btnCardAcceptAppendMashine.OnClick(Self);
    VK_F8 : btnCardAcceptAppend.OnClick(Self);
    VK_F9 : btnCardAcceptAppendCancel.OnClick(Self);
  end;
end;

procedure TPM113.FormShow(Sender: TObject);
begin
//
end;

end.
