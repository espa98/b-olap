unit uPM112;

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
  TPM112 = class(TForm)
    CashAcceptPanel: TLMDSimplePanel;
    Label42: TLabel;
    Panel13: TPanel;
    btnCashAcceptAppendCancel: TButton;
    btnCashAcceptAppend: TButton;
    btnCashAcceptAppendMashine: TButton;
    Panel14: TPanel;
    Label45: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label60: TLabel;
    Label61: TLabel;
    Label62: TLabel;
    Label63: TLabel;
    edtCashCashMoney: TEdit;
    edtCashDivFlag: TEdit;
    edtCashSaleDate: TEdit;
    edtCashPreAcceptNo: TEdit;
    edtCashReason: TEdit;
    edtCashCardNo: TEdit;
    edtCashCardKind: TEdit;
    edtCashAcceptNo: TEdit;
    edtCashMessage: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnCashAcceptAppendMashineClick(Sender: TObject);
    procedure btnCashAcceptAppendCancelClick(Sender: TObject);
    procedure btnCashAcceptAppendClick(Sender: TObject);
    procedure edtCashDivFlagEnter(Sender: TObject);
    procedure edtCashDivFlagExit(Sender: TObject);
    procedure edtCashDivFlagKeyPress(Sender: TObject; var Key: Char);
    procedure edtCashSaleDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtCashPreAcceptNoKeyPress(Sender: TObject; var Key: Char);
    procedure edtCashReasonExit(Sender: TObject);
    procedure edtCashReasonKeyPress(Sender: TObject; var Key: Char);
    procedure edtCashCardNoEnter(Sender: TObject);
    procedure edtCashCardNoExit(Sender: TObject);
    procedure edtCashCardNoKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  PM112: TPM112;
  SQLText : string;

  Check_YesNo : string;

  i, nValue : integer;
  CreditCheck : string;
  xCancelType, xInputType, xTranType : Ansistring;

  CreditAuth : array [1..18] of PAnsiChar;
  CancelAuth : array [1..21] of PAnsiChar;
  SignAccept : array [1..7] of PAnsiChar;
  PinData : array [1..2] of PAnsiChar;
  xCardData : PAnsiChar;

implementation

{$R *.dfm}

uses uMainForm, uDataUnit;

{
function FDIK_Initialize(): integer; stdcall; external 'fdikpos43.dll';
function FDIK_ReadTerminalNumber(out_terminal_number : PAnsiChar): integer; stdcall; external 'fdikpos43.dll';
function FDIK_ReadTranSequenceNumber(out_sequence_number : PAnsiChar): integer; stdcall; external 'fdikpos43.dll';
function FDIK_CashReceiptAuth(in_terminal_id, in_sequence_number, in_pos_initial, in_temp_info, in_id_info,
                              in_id_input_type, in_tran_type, in_total_amount, in_service_amount, in_tax_amount,
                              out_print_flag, out_res_code, out_auth_number, out_auth_date, out_besiness_number,
                              out_res_msg, out_broad_msg : PAnsiChar): integer;
                              stdcall; external 'fdikpos43.dll';
function FDIK_CashReceiptCancelEx(in_terminal_id, in_sequence_number, in_pos_initial, in_temp_info, in_cancel_flag,
                              in_id_info, in_id_input_type, in_tran_type, in_total_amount, in_service_amount, in_tax_amount,
                              in_before_auth_number, in_before_auth_date, in_cancel_reason,
                              out_print_flag, out_res_code, out_auth_number, out_auth_date, out_besiness_number,
                              out_res_msg, out_broad_msg : PAnsiChar): integer;
                              stdcall; external 'fdikpos43.dll';
function FD_DisplayOption(option, x, y : integer): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
function FD_SignViewOption(option : integer): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
function FD_SetTPKData(key_index, tpk_date : PAnsiChar): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
function FD_PinPADService(pin_Kind, enc_opt, card_num, msg1, msg2 : PAnsiChar): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
function FD_GetPinData(pin_Data, enc_Index : PAnsiChar): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
}

procedure TPM112.btnCashAcceptAppendCancelClick(Sender: TObject);
begin
  if Check_YesNo = 'NO' then begin
    xCashInFlag := 'S';
    Close;
  end;
end;

procedure TPM112.btnCashAcceptAppendClick(Sender: TObject);
begin
  if Check_YesNo = 'YES' then ModalResult := mrOK;
end;

procedure TPM112.btnCashAcceptAppendMashineClick(Sender: TObject);
begin
  if Check_YesNo = 'NO' then begin
    xCashInFlag := 'K';
    Close;
  end;
end;

procedure TPM112.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TPM112.edtCashCardNoEnter(Sender: TObject);
begin
{
  edtCashCardNo.Clear;

  for i := 1 to 18 do CreditAuth[i] := AllocMem(1536);
  for i := 1 to 21 do CancelAuth[i] := AllocMem(1536);
  for i := 1 to 7 do SignAccept[i] := AllocMem(1536);
  for i := 1 to 2 do PinData[i] := AllocMem(50);

  nValue := FDIK_Initialize();
  //--nValue := FD_SetTPKData(szEncIndex, szPinData);
  nValue := FD_PinPADService('2', '0', '', '', '');
  nValue := FD_GetPinData(PinData[1], PinData[2]);
  if (nValue = 0) and (Length(Trim(PinData[1])) <> 0) then begin
    xInputType := 'K';
    edtCashCardNo.Text := PinData[1];
    Keybd_Event(VK_Return, 0, 0, 0);
  end else begin
    xInputType := 'S';
    edtCashCardNo.Text := PinData[1];
    edtCashCardNo.SetFocus;
  end;
  }
end;

procedure TPM112.edtCashCardNoExit(Sender: TObject);
var
  i, xStartNo : integer;
  xxCardNoCash, xxCashDivFlag, xxCashCashMoney,xxCashPreAcceptNo, xxCashSaleDate : AnsiString;
begin
{
  if Length(Trim(edtCashCardNo.Text)) = 0 then Exit;

  if Length(Trim(edtCashCardNo.Text)) >= 37 then begin  //--신용카드
    xStartNo := (Length(edtCashCardNo.Text) - 37) + 1;
    xCardNo := Copy(edtCashCardNo.Text, xStartNo, 37);
    edtCashCardNo.Text := Copy(xCardNo, 1, 16);
  end else if Length(Trim(edtCashCardNo.Text)) >= 21 then begin  //--OK CASHBAG
    xStartNo := (Length(edtCashCardNo.Text) - 21) + 1;
    xCardNo := Copy(edtCashCardNo.Text, xStartNo, 21);
    edtCashCardNo.Text := Copy(xCardNo, 1, 16);
  end else if Length(Trim(edtCashCardNo.Text)) >= 19 then begin  //--현금영수증카드
    xStartNo := (Length(edtCashCardNo.Text) - 19) + 1;
    xCardNo := Copy(edtCashCardNo.Text, xStartNo, 19);
    edtCashCardNo.Text := Copy(xCardNo, 1, 18);
  end else begin
    xInputType := 'K';
    xCardNo := Trim(edtCashCardNo.Text);
  end;
  xCardNoCash := xCardNo;

  xxCardNoCash := xCardNo;
  xxCashDivFlag := edtCashDivFlag.Text;
  xxCashCashMoney := Trim(Remove_Comma(edtCashCashMoney.Text));
  xxCashPreAcceptNo := Trim(edtCashPreAcceptNo.Text);
  xxCashSaleDate := Trim(edtCashSaleDate.Text);

  CopyMemory(PinData[1], PAnsiChar(xxCardNoCash), 50);
  nValue := FDIK_ReadTerminalNumber(SignAccept[1]);
  nValue := FDIK_ReadTranSequenceNumber(SignAccept[3]);

  CopyMemory(SignAccept[4], PAnsiChar(''), 16);
  CopyMemory(SignAccept[5], PAnsiChar(xxCashCashMoney), 16);
  CopyMemory(SignAccept[6], PAnsiChar(''), 16);
  CopyMemory(SignAccept[7], PAnsiChar(''), 16);

  if CardTrans_Flag = 0 then begin
    CreditCheck := '1';
  end else begin
    CreditCheck := '2';
  end;

  if CreditCheck = '1' then begin
    CreditAuth[1] := SignAccept[1];
    CreditAuth[2] := SignAccept[3];
    CopyMemory(CreditAuth[3], PAnsiChar('AlphaSoft'), 12);
    CopyMemory(CreditAuth[4], PAnsiChar(''), 8);
    xCancelType := '';
    CopyMemory(CreditAuth[5], PAnsiChar(xCancelType), 1);
    CopyMemory(CreditAuth[6], PAnsiChar(PinData[1]), 37);
    CopyMemory(CreditAuth[7], PAnsiChar(xInputType), 1);
    CopyMemory(CreditAuth[8], PAnsiChar(xxCashDivFlag), 2);
    CopyMemory(CreditAuth[9], PAnsiChar(xxCashCashMoney), 10);
    CopyMemory(CreditAuth[10], PAnsiChar(''), 10);
    CopyMemory(CreditAuth[11], PAnsiChar(''), 10);
  end else begin
    CancelAuth[1] := SignAccept[1];
    CancelAuth[2] := SignAccept[3];
    CopyMemory(CancelAuth[3], PAnsiChar('AlphaSoft'), 12);
    CopyMemory(CancelAuth[4], PAnsiChar(''), 8);
    xCancelType := '0';
    CopyMemory(CancelAuth[5], PAnsiChar(xCancelType), 1);
    CopyMemory(CancelAuth[6], PAnsiChar(PinData[1]), 37);
    CopyMemory(CancelAuth[7], PAnsiChar(xInputType), 1);
    CopyMemory(CancelAuth[8], PAnsiChar(xxCashDivFlag), 2);
    CopyMemory(CancelAuth[9], PAnsiChar(xxCashCashMoney), 10);
    CopyMemory(CancelAuth[10], PAnsiChar(''), 10);
    CopyMemory(CancelAuth[11], PAnsiChar(''), 10);

    CopyMemory(CancelAuth[19], PAnsiChar(xxCashPreAcceptNo), 12);
    CopyMemory(CancelAuth[20], PAnsiChar(xxCashSaleDate), 6);
    CopyMemory(CancelAuth[21], PAnsiChar(xReasonType), 1);
  end;
  try
    if CreditCheck = '1' then begin
      nValue := FDIK_CashReceiptAuth(CreditAuth[1], CreditAuth[2], CreditAuth[3], CreditAuth[4],
        CreditAuth[6], CreditAuth[7], CreditAuth[8], CreditAuth[9], CreditAuth[10], CreditAuth[11],
        CreditAuth[12], CreditAuth[13], CreditAuth[14], CreditAuth[15], CreditAuth[16], CreditAuth[17],
        CreditAuth[18]);
    end else begin
      nValue := FDIK_CashReceiptCancelEx(CancelAuth[1], CancelAuth[2], CancelAuth[3], CancelAuth[4],
        CancelAuth[5], CancelAuth[6], CancelAuth[7], CancelAuth[8], CancelAuth[9], CancelAuth[10],
        CancelAuth[11], CancelAuth[19], CancelAuth[20], CancelAuth[21],
        CancelAuth[12], CancelAuth[13], CancelAuth[14], CancelAuth[15], CancelAuth[16], CancelAuth[17],
        CancelAuth[18]);
    end;
  except
    On E : EAccessViolation do
  end;

  if nValue = 1 then begin  //--망취소
    ShowMessage('네트워크 이상. 다시 하세요.');
    for i := 1 to 18 do FreeMem(CreditAuth[i]);
    for i := 1 to 21 do FreeMem(CancelAuth[i]);
    for i := 1 to 2 do FreeMem(PinData[i]);
    edtCashCardNo.SetFocus;
  end else begin
    if CreditCheck = '1' then begin
      if (nValue = 0) and (CreditAuth[13] = '0000') then begin
        edtCashAcceptNo.Text := CreditAuth[14];
        edtCashMessage.Text := CreditAuth[17];
        //--edtCashCardKind.Text := xCardName;

        xAcceptNo := CreditAuth[14];
        xAcceptNoCash := xAcceptNo;
        xAcceptDate := CreditAuth[15];

        btnCashAcceptAppend.Enabled := True;
        btnCashAcceptAppendCancel.Enabled := False;
        btnCashAcceptAppendMashine.Enabled := False;

        Check_YesNo := 'YES';
      end else begin
        edtCashMessage.Text := CreditAuth[17];
        Check_YesNo := 'NO';
        for i := 1 to 18 do FreeMem(CreditAuth[i]);
        for i := 1 to 21 do FreeMem(CancelAuth[i]);
        for i := 1 to 2 do FreeMem(PinData[i]);
        edtCashCardNo.SetFocus;
      end;
    end else begin
      if (nValue = 0) and (CancelAuth[13] = '0000') then begin
        edtCashAcceptNo.Text := CancelAuth[14];
        edtCashMessage.Text := CancelAuth[17];
        //--edtCashCardKind.Text := xCardName;

        xAcceptNo := CancelAuth[14];
        xAcceptNoCash := xAcceptNo;
        xAcceptDate := CancelAuth[15];

        btnCashAcceptAppend.Enabled := True;
        btnCashAcceptAppendCancel.Enabled := False;
        btnCashAcceptAppendMashine.Enabled := False;

        Check_YesNo := 'YES';
      end else begin
        edtCashMessage.Text := CancelAuth[17];
        Check_YesNo := 'NO';
        for i := 1 to 18 do FreeMem(CreditAuth[i]);
        for i := 1 to 21 do FreeMem(CancelAuth[i]);
        for i := 1 to 2 do FreeMem(PinData[i]);
        edtCashCardNo.SetFocus;
      end;
    end;
  end;

  for i := 1 to 18 do FreeMem(CreditAuth[i]);
  for i := 1 to 21 do FreeMem(CancelAuth[i]);
  //--for i := 1 to 7 do FreeMem(SignAccept[i]);
  for i := 1 to 2 do FreeMem(PinData[i]);
  }
end;

procedure TPM112.edtCashCardNoKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtCashCardKind.SetFocus;
    edtCashCardKind.SelStart := 0;
  end;
end;

procedure TPM112.edtCashDivFlagEnter(Sender: TObject);
begin
  edtCashDivFlag.Clear;
end;

procedure TPM112.edtCashDivFlagExit(Sender: TObject);
begin
  if Trim(edtCashDivFlag.Text) = '' then edtCashDivFlag.Text := '00';
  edtCashDivFlag.Text := Format('%2.2d',[StrToInt(edtCashDivFlag.Text)]);
  xDivFlag := edtCashDivFlag.Text;
  if CardTrans_Flag = 0 then Check_YesNo := 'NO';
end;

procedure TPM112.edtCashDivFlagKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if CardTrans_Flag = 0 then begin
      edtCashCardNo.SetFocus;
    end else begin
      edtCashSaleDate.SetFocus;
    end;
  end;
end;

procedure TPM112.edtCashPreAcceptNoKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtCashReason.SetFocus;
  end;
end;

procedure TPM112.edtCashReasonExit(Sender: TObject);
begin
  if Trim(edtCashReason.Text) = '' then edtCashReason.Text := '1';
  xReasonType := edtCashReason.Text;
  Check_YesNo := 'NO';
end;

procedure TPM112.edtCashReasonKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtCashCardNo.SetFocus;
  end;
end;

procedure TPM112.edtCashSaleDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtCashPreAcceptNo.SetFocus;
  end;
end;

procedure TPM112.FormActivate(Sender: TObject);
begin
  if CardTrans_Flag = 1 then begin
    edtCashSaleDate.ReadOnly := False;
    edtCashSaleDate.Color := clWindow;
    edtCashPreAcceptNo.ReadOnly := False;
    edtCashPreAcceptNo.Color := clWindow;
    edtCashReason.ReadOnly := False;
    edtCashReason.Color := clWindow;
  end;

  Check_YesNo := 'NO';
  edtCashDivFlag.SetFocus;
end;

procedure TPM112.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TPM112.FormCreate(Sender: TObject);
begin
//
end;

procedure TPM112.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F7 : btnCashAcceptAppendMashine.OnClick(Self);
    VK_F8 : btnCashAcceptAppend.OnClick(Self);
    VK_F9 : btnCashAcceptAppendCancel.OnClick(Self);
  end;
end;

procedure TPM112.FormShow(Sender: TObject);
begin
//
end;

end.
