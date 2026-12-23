unit uPM110;

interface

uses
  GUnit_2, CPort,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, IdBaseComponent,
  IdComponent, IdRawBase, IdRawClient, IdIcmpClient, IniFiles, LMDBaseControl,
  LMDBaseGraphicControl, LMDBaseGraphicButton, LMDCustomSpeedButton,
  LMDSpeedButton, DDButtonUnit;

type
  TPM110 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    DetailPanel: TLMDSimplePanel;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    Label1: TLabel;
    grdMain: TAdvStringGrid;
    GoodsFindPanel: TLMDSimplePanel;
    Label77: TLabel;
    Panel2: TPanel;
    btnGoodsFindAppend: TButton;
    btnGoodsFindAppendCancel: TButton;
    Timer1: TTimer;
    lblNowDateTime: TLabel;
    lblPosName: TLabel;
    lblEmpName: TLabel;
    lblSaleDiv: TLabel;
    lblDiscount: TLabel;
    lblMemberName: TLabel;
    edtTotalMoney: TEdit;
    edtTotalQuty: TEdit;
    edtTotalRQuty: TEdit;
    edtInValue: TEdit;
    btnFind: TLMDButton;
    btnGoodsSearch: TLMDButton;
    btnMemberSearch: TLMDButton;
    btnReceiptSearch: TLMDButton;
    btnCarryIn: TLMDButton;
    btnSaleCancel: TLMDButton;
    btnTempSale: TLMDButton;
    btnCalculation: TLMDButton;
    Panel4: TPanel;
    Label56: TLabel;
    edtGoodsFindGoodsName: TEdit;
    Label57: TLabel;
    edtGoodsFindGoodsCode: TEdit;
    Label58: TLabel;
    edtGoodsFindPubName: TEdit;
    Label59: TLabel;
    edtGoodsFindWriter: TEdit;
    btnGoodsFindFind: TLMDButton;
    Label53: TLabel;
    MemberFindPanel: TLMDSimplePanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Panel5: TPanel;
    btnMemberSelect: TButton;
    btnMemberSelectCancel: TButton;
    Panel6: TPanel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    edtMemberFindNo: TEdit;
    edtMemberFindTel: TEdit;
    edtMemberFindName: TEdit;
    btnMemberFindFind: TLMDButton;
    grdMemberList: TAdvStringGrid;
    ReceiptFindPanel: TLMDSimplePanel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Panel7: TPanel;
    btnReceiptAppend: TButton;
    btnReceiptAppendCancel: TButton;
    Panel8: TPanel;
    Label18: TLabel;
    edtReceiptNo: TEdit;
    btnReceiptFind: TLMDButton;
    grdSaleList: TAdvStringGrid;
    Label24: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    grdSaledeList: TAdvStringGrid;
    btnReceiptPrint: TButton;
    edtSignPadValue: TEdit;
    btnSaleAllCancel: TLMDButton;
    btnSaleDelay: TLMDButton;
    grdMainMember: TAdvStringGrid;
    chkbxMemberSaleDisplay: TCheckBox;
    lblMemberPoint: TLabel;
    btnSaleQuty: TLMDButton;
    btnSaleDiscount: TLMDButton;
    btnPriceChange: TLMDButton;
    btnSaleAllDiscount: TLMDButton;
    btnSaleAllQuty: TLMDButton;
    TempGoodsPanel: TLMDSimplePanel;
    Label65: TLabel;
    Label66: TLabel;
    Label67: TLabel;
    Label69: TLabel;
    Label71: TLabel;
    Label75: TLabel;
    edtTempGoodsName: TEdit;
    Panel1: TPanel;
    btnTempAppend: TButton;
    btnTempAppendCancel: TButton;
    edtTempSaleQuty: TEdit;
    edtTempSalePrice: TEdit;
    GroupBox1: TGroupBox;
    rbKind1: TRadioButton;
    rbKind2: TRadioButton;
    Label4: TLabel;
    Label13: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    CalculatePanel: TPanel;
    lblTotalSale: TLabel;
    edtTotalSale: TEdit;
    lblReceiveMoney: TLabel;
    lblPriceDiscount: TLabel;
    lblCreditMoney: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    edtReceiveMoney: TEdit;
    edtPriceDiscount: TEdit;
    edtCreditMoney: TEdit;
    edtUseMileage: TEdit;
    edtTodayMileage: TEdit;
    Label30: TLabel;
    edtCashMoney: TEdit;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    edtCardMoney: TEdit;
    edtCouponMoney: TEdit;
    edtExchangeMoney: TEdit;
    edtMileageMoney: TEdit;
    edtChangeMoney: TEdit;
    edtExchangePubMoney: TEdit;
    btnExchangePubMoney: TLMDButton;
    btnRegistCancel: TLMDButton;
    btnRegist: TLMDButton;
    btnPriceDiscount: TLMDButton;
    btnMileageMoney: TLMDButton;
    btnExchangeMoney: TLMDButton;
    btnCouponMoney: TLMDButton;
    btnCardMoney: TLMDButton;
    btnCashMoney: TLMDButton;
    btnCreditMoney: TLMDButton;
    lblTotalPrice: TLabel;
    edtTotalPrice: TEdit;
    lblCounterLabel: TLabel;
    btnGoodsFindFind2: TLMDButton;
    btnGoodsFindFind3: TLMDButton;
    btnSignPadPhone: TLMDButton;
    Label21: TLabel;
    Label22: TLabel;
    cmbbxReceptBranch: TComboBox;
    cmbbxReceptPos: TComboBox;
    SaleDeplayPanel: TLMDSimplePanel;
    Label25: TLabel;
    Label39: TLabel;
    Panel3: TPanel;
    btnDelayAppendCancel: TButton;
    btnDelayAppend: TButton;
    Panel9: TPanel;
    Label47: TLabel;
    btnDelayFind: TLMDButton;
    cmbbxDelayPosNo: TComboBox;
    Panel10: TPanel;
    Label43: TLabel;
    Label41: TLabel;
    grdMainDelay: TAdvStringGrid;
    Panel11: TPanel;
    grdDetailDelay: TAdvStringGrid;
    Label44: TLabel;
    Label48: TLabel;
    btnDelayAllDelete: TButton;
    btnDelayDelete: TButton;
    UnionGoodsPanel: TLMDSimplePanel;
    Label29: TLabel;
    btnUnionGoods: TLMDButton;
    Panel15: TPanel;
    btnUnionGoodsFind: TLMDButton;
    btnUnionPrevious: TBitBtn;
    btnUnionNext: TBitBtn;
    grdGoodsFind: TAdvStringGrid;
    btnGoodsFindAppendContinue: TButton;
    btnReceiptAppendCard: TButton;
    btnEtcMenu: TLMDSpeedButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    btnMemberAppend: TButton;
    MemberAppendPanel: TLMDSimplePanel;
    Label40: TLabel;
    Label42: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label50: TLabel;
    edtMemberAppendMemberNo: TEdit;
    Panel12: TPanel;
    btnMemberAppendRegist: TButton;
    btnMemberAppendRegistCancel: TButton;
    edtMemberAppendMemberName: TEdit;
    btnUnionGoods1: TDDButton;
    btnUnionGoods2: TDDButton;
    btnUnionGoods3: TDDButton;
    btnUnionGoods4: TDDButton;
    btnUnionGoods5: TDDButton;
    btnUnionGoods6: TDDButton;
    btnUnionGoods7: TDDButton;
    Label2: TLabel;
    ComPort1: TComPort;
    ComPort2: TComPort;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure btnGoodsFindAppendCancelClick(Sender: TObject);
    procedure edtInValueKeyPress(Sender: TObject; var Key: Char);
    procedure Timer1Timer(Sender: TObject);
    procedure btnGoodsFindFindClick(Sender: TObject);
    procedure btnGoodsSearchClick(Sender: TObject);
    procedure btnGoodsFindAppendClick(Sender: TObject);
    procedure grdGoodsFindKeyPress(Sender: TObject; var Key: Char);
    procedure btnReceiptFindClick(Sender: TObject);
    procedure btnReceiptSearchClick(Sender: TObject);
    procedure btnReceiptAppendCancelClick(Sender: TObject);
    procedure grdSaleListRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnMemberSelectCancelClick(Sender: TObject);
    procedure btnMemberFindFindClick(Sender: TObject);
    procedure btnMemberSearchClick(Sender: TObject);
    procedure edtGoodsFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnMemberSelectClick(Sender: TObject);
    procedure btnReceiptAppendClick(Sender: TObject);
    procedure grdGoodsFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdGoodsFindDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdMemberListGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMemberListKeyPress(Sender: TObject; var Key: Char);
    procedure grdSaleListGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdSaledeListGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnCarryInClick(Sender: TObject);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnSaleCancelClick(Sender: TObject);
    procedure chkbxMemberSaleDisplayClick(Sender: TObject);
    procedure grdMainMemberGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnSaleQutyClick(Sender: TObject);
    procedure btnPriceChangeClick(Sender: TObject);
    procedure btnSaleAllDiscountClick(Sender: TObject);
    procedure btnSaleDiscountClick(Sender: TObject);
    procedure btnSaleAllQutyClick(Sender: TObject);
    procedure btnTempSaleClick(Sender: TObject);
    procedure btnTempAppendCanclClick(Sender: TObject);
    procedure btnTempAppendClick(Sender: TObject);
    procedure btnCalculationClick(Sender: TObject);
    procedure btnRegistCancelClick(Sender: TObject);
    procedure edtCashMoneyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtCashMoneyKeyPress(Sender: TObject; var Key: Char);
    procedure edtCashMoneyExit(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure btnGoodsFindFind2Click(Sender: TObject);
    procedure btnGoodsFindFind3Click(Sender: TObject);
    procedure btnSignPadPhoneClick(Sender: TObject);
    procedure cmbbxReceptBranchChange(Sender: TObject);
    procedure btnSaleAllCancelClick(Sender: TObject);
    procedure btnSaleDelayClick(Sender: TObject);
    procedure btnDelayAppendCancelClick(Sender: TObject);
    procedure btnDelayFindClick(Sender: TObject);
    procedure grdMainDelayRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnDelayAppendClick(Sender: TObject);
    procedure grdDetailDelayGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnDelayAllDeleteClick(Sender: TObject);
    procedure btnDelayDeleteClick(Sender: TObject);
    procedure btnUnionGoodsClick(Sender: TObject);
    procedure btnUnionGoodsFindClick(Sender: TObject);
    procedure edtTempGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtTempSalePriceExit(Sender: TObject);
    procedure edtTempSaleQutyExit(Sender: TObject);
    procedure btnUnionGoods1Click(Sender: TObject);
    procedure btnUnionGoods2Click(Sender: TObject);
    procedure btnUnionGoods3Click(Sender: TObject);
    procedure btnUnionGoods4Click(Sender: TObject);
    procedure btnUnionGoods5Click(Sender: TObject);
    procedure btnUnionGoods6Click(Sender: TObject);
    procedure btnUnionGoods7Click(Sender: TObject);
    procedure btnUnionNextClick(Sender: TObject);
    procedure btnUnionPreviousClick(Sender: TObject);
    procedure btnGoodsFindAppendContinueClick(Sender: TObject);
    procedure grdMemberListClickSort(Sender: TObject; ACol: Integer);
    procedure grdMemberListGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure grdMemberListDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure edtReceiptNoEnter(Sender: TObject);
    procedure btnReceiptAppendCardClick(Sender: TObject);
    procedure grdMainDelayGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtMemberFindNoKeyPress(Sender: TObject; var Key: Char);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure btnMemberAppendClick(Sender: TObject);
    procedure btnMemberAppendRegistCancelClick(Sender: TObject);
    procedure btnMemberAppendRegistClick(Sender: TObject);
    procedure edtReceiptNoKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    PosIni : TiniFile;
    UnionLast, UnionPage : integer;
    UnionCode : array of string;

    procedure WMSCANCODE(var message: TMessage); message WM_SCANCODE;

    procedure InitDataFetch;
    procedure ServerTime;
    procedure Sum(iRow : integer);
    procedure SpecialDataFetch(xGoodsCode: string);
    procedure GoodsFindDataFetch(xKind: string);
    procedure TotalReceiveCompute;

    procedure ComputeCalulation;
    procedure PosPrintReceipt;

    procedure PosPrint_MSettlementHeader;
    procedure PosPrint_MSettlement;
    procedure PosPrint_TSettlement;
    procedure PosPrint_SettlementFooter;
    //procedure sync_sale;

  public
    { Public declarations }
  end;

const
  //--OCX Component Constants
  OPOS_SUCCESS          =  0;
  PTR_S_RECEIPT         =  2;
  PTR_TP_TRANSACTION    = 11;
  PTR_TP_NORMAL         = 12;
  PTR_BM_CENTER         = -2;
  PTR_BM_Left           = -1;
  PTR_BC_TEXT_BELOW     = -13;
  PTR_BC_CENTER         = -2;
  PTR_BCS_UPCA          = 101;
  PTR_BCS_EAN13         = 104;
  PTR_BCS_Code93        = 109;
  PTR_BCS_Code39        = 108;
  PTR_BCS_Code128       = 110;
  PTR_BM_ASIS           = -11;
  PTR_SUE_COVER_OPEN    = 11;
  PTR_SUE_COVER_OK      = 12;

  PTR_SUE_JRN_EMPTY     = 21;
  PTR_SUE_JRN_NEAREMPTY = 22;
  PTR_SUE_JRN_PAPEROK   = 23;

  PTR_SUE_REC_EMPTY     = 24;
  PTR_SUE_REC_NEAREMPTY = 25;
  PTR_SUE_REC_PAPEROK   = 26;

  PTR_SUE_SLP_EMPTY     = 27;
  PTR_SUE_SLP_NEAREMPTY = 28;
  PTR_SUE_SLP_PAPEROK   = 29;

  PTR_SUE_IDLE          = 1001;

  CASH_SUE_DRAWERCLOSED = 0;
  CASH_SUE_DRAWEROPEN   = 1;

  SELECTIONCOLOR1 = $00E4D7C5;   //--1.하늘   판매
  SELECTIONCOLOR2 = $00BEAF9A;   //--2.파랑
  SELECTIONCOLOR3 = $00CDDDC8;   //--3.연두   판매취소
  SELECTIONCOLOR4 = $009AB993;   //--4.녹색
  SELECTIONCOLOR5 = $00C2DAD8;   //--5.주황   반입
  SELECTIONCOLOR6 = $0095BBB9;   //--6.빨강

  BUTTONBEGINCOLOR = $00A89688;
  BUTTONENDCOLOR   = $00644329;

var
  PM110: TPM110;
  SQLText, NowDate : string;
  ShowModalResult, i, iRow, nExitFlag : integer;
  pnl_WLocation, pnl_HLocation : integer;
  SaleOrRepay_Flag : Extended;
  SaleCode, Code_Flag, sBuffer, Receipt_No, LineCtrl, JungKind : string;
  PresentCode, Present_Date, Present_Time, PresentTime : string;
  InMoney, Tmoney, PointTotalMoney : extended;
  RF, PF : TextFile;
  ckCash, ckCard, ckCoupon, ckExchange, ckMileage : Extended;
  xCashCardMoney, xCreditCardMoney : Extended;

  //--Phone SignPad Call
  nValue : integer;
  PinData : array [1..2] of PAnsiChar;

  implementation

{$R *.dfm}

uses uMainForm, uDataUnit, uPM111, uPM112, uPM113;

function SetServer(xIP: string; nPor: integer): integer; stdcall; external 'AuthComm.dll';

{
function FDIK_ExternalDeviceLogon(in_device_num, in_dev_code, in_dev_productnum, in_hardware_version,
                          in_soft_version, in_sam_info,
                          out_res_code, out_dis_msg1, out_dis_msg2, out_notice1, out_notice2,
                          out_notice3, out_notice4 : PAnsiChar): integer; stdcall; external 'fdikpos43.dll';
function FD_GetExDeviceLogonInfo() : integer; stdcall; external 'POS4SignPAD_Ctl.dll' name 'FD_GetExDeviceLogonInfo';
function FD_GetExDevProductNum(data : PAnsiChar) : integer; stdcall; external 'POS4SignPAD_Ctl.dll' name 'FD_GetExDevProductNum';
function FD_GetExDevHWVer(data : PAnsiChar) : integer; stdcall; external 'POS4SignPAD_Ctl.dll' name 'FD_GetExDevHWVer';
function FD_GetExDevSWVer(data : PAnsiChar) : integer; stdcall; external 'POS4SignPAD_Ctl.dll' name 'FD_GetExDevSWVer';
function FD_GetExDevSAMInfo(data : PAnsiChar) : integer; stdcall; external 'POS4SignPAD_Ctl.dll' name 'FD_GetExDevSAMInfo';

function FDIK_ExternalDeviceLogonTN(in_terminal_no, in_device_num, in_dev_code, in_dev_productnum, in_hardware_version,
                                    in_soft_version, in_sam_info,
                                    out_res_code, out_dis_msg1, out_dis_msg2, out_notice1, out_notice2,
                                    out_notice3, out_notice4 : PAnsiChar) : integer; stdcall; external 'fdikpos43.dll';

function FDIK_Initialize(): integer; stdcall; external 'fdikpos43.dll';
function FD_PinPADService(pin_Kind, enc_opt, card_num, msg1, msg2 : PAnsiChar): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
function FD_DisplayOption(option, x, y : integer): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
function FD_GetPinData(pin_Data, enc_Index : PAnsiChar): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
function FD_SetKeyboardCommand(ui_option, ok_value : integer; ok_str : AnsiString; cancel_value : integer;
                               cancel_st : AnsiString): Integer; stdcall; external 'POS4SignPAD_Ctl.dll';
}

procedure TPM110.btnGoodsFindAppendCancelClick(Sender: TObject);
begin
  GoodsFindPanel.Visible := False;
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  DetailPanel.Enabled := True;
  BottomPanel.Enabled := True;
  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnGoodsFindAppendClick(Sender: TObject);
begin
  GoodsFindPanel.Visible := False;
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  DetailPanel.Enabled := True;
  BottomPanel.Enabled := True;

  edtInValue.Text := grdGoodsFind.Cells[9, grdGoodsFind.Row];
  btnFind.OnClick(Self);
end;

procedure TPM110.btnCarryInClick(Sender: TObject);
var
  n, k : integer;
begin
  if grdMain.Cells[0, 1] = '' then begin
    Application.MessageBox('반입할 도서를 등록하시기 바랍니다.', '확인', MB_OK);
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;
  if grdMain.Cells[19, grdMain.Row] = '5' then begin
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  with grdMain do begin
    case Ints[8, Row] of
      1 : begin
           Ints[8, Row] := 2;
           //--SelectionColor := SELECTIONCOLOR6;
          end;
      2 : begin
           Ints[8, Row] := 1;
           SelectionColor := SELECTIONCOLOR2;
          end;
      3 : begin
           Application.MessageBox('선택한 도서는 임시판매상태입니다.', '확인', MB_OK);
           edtInValue.Clear;
           edtInValue.SetFocus;
           Exit;
          end;
      4 : begin
           Application.MessageBox('선택한 도서는 판매취소상태입니다.', '확인', MB_OK);
           edtInValue.Clear;
           edtInValue.SetFocus;
           Exit;
          end;
    end;
    Floats[4, Row] := Floats[4, Row] * (-1);
    Floats[5, Row] := Floats[3, Row] * Floats[4, Row];

    //--Special Adding
    SQLText := 'select goodscode, from_date, to_date, price, event_price, event_rate '
             + 'from event_special '
             + 'where branchcode = ''' + branchcode + ''' '
             + '  and goodscode = ''' + Cells[16, Row] + ''' ';
    with dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
    end;
    if dm1.OraQuery4.RecordCount = 1 then begin
      if (NowDate >= dm1.OraQuery4.fieldbyname('from_date').asstring) and
         (NowDate <= dm1.OraQuery4.fieldbyname('to_date').asstring) then begin
        SQLText := 'select * '
                 + 'from event_specialde '
                 + 'where branchcode = ''' + branchcode + ''' '
                 + '  and goodscode = ''' + dm1.OraQuery4.fieldbyname('goodscode').asstring + ''' ';
        with dm1.OraQuery5 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        for n := 1 to dm1.OraQuery5.RecordCount do begin
          for k := 1 to RowCount-1 do begin
            if Cells[19, k] = '1' then Continue;
            if Cells[16, k] = dm1.OraQuery5.fieldbyname('goodscode1').asstring then begin
              case Ints[8, k] of
                1 : Ints[8, 2] := 2;
                2 : Ints[8, 2] := 1;
              end;
              Floats[4, k] := Floats[4, k] * (-1);
              Floats[5, k] := Floats[3, k] * Floats[4, k];
            end;
          end;
          dm1.OraQuery5.Next;
        end;
      end;
    end;
    Sum(Row);
  end;
  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnDelayAllDeleteClick(Sender: TObject);
begin
  if grdMainDelay.Cells[0, 1] = '' then begin
    Application.MessageBox('삭제할 보류내역이 존재하지 않습니다.', '확인', MB_OK);
    Exit;
  end;

  if Application.MessageBox('판매보류내역을 모두 삭제하시겠습니까?', '확인', MB_OKCANCEL) = IDCANCEL then Exit;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'delete from salereserve '
             + ' where branchcode = ''' + grdMainDelay.Cells[2, grdMainDelay.Row] + ''' '
             + '   and pos_no = ''' + grdMainDelay.Cells[3, grdMainDelay.Row] + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('판매보류 자료를 모두 삭제하였습니다.', '확인', MB_OK);
  finally
    dm1.OraSession1.Rollback;
    Application.MessageBox('판매보류 자료 삭제를 실패하였습니다.', '확인', MB_OK);
  end;

  btnDelayFind.OnClick(Self);
end;

procedure TPM110.btnDelayAppendCancelClick(Sender: TObject);
begin
  SaleDeplayPanel.Visible := False;
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  DetailPanel.Enabled := True;
  BottomPanel.Enabled := True;
  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnDelayAppendClick(Sender: TObject);
begin
  SQLText := 'select * from salereserve '
           + ' where branchcode = ''' + grdMainDelay.Cells[2, grdMainDelay.Row] + ''' '
           + '   and pos_no = ''' + grdMainDelay.Cells[3, grdMainDelay.Row] + ''' '
           + '   and reservecode = ''' + grdMainDelay.Cells[4, grdMainDelay.Row] + ''' '
           + 'order by salereserve_index ';
  with dm1.OraQuery2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;
  with dm1.OraQuery2, grdMain do begin
    RowCount := RecordCount+1;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0,  i] := fieldbyname('goodsname').asstring;
      Floats[1, i] := fieldbyname('price').ascurrency;
      Cells[2,  i] := fieldbyname('buy_rate').asstring;
      Floats[3, i] := fieldbyname('dc_price').ascurrency;
      Floats[4, i] := fieldbyname('ea').ascurrency;
      Floats[5, i] := fieldbyname('sale_money').ascurrency;
      //--Cells[6,  i] := fieldbyname('book_or_not').asstring;
      Cells[6,  i] := '';
      if fieldbyname('book_or_not').asstring = '1' then Cells[6, i] := '*';
      Cells[7,  i] := fieldbyname('mileage_rate').asstring;
      Ints[8,   i] := fieldbyname('salediv_flag').asinteger;
      Floats[9, i] := fieldbyname('goods_price').ascurrency;
      Floats[10,i] := fieldbyname('salediscount').ascurrency;
      Ints[11,  i] := fieldbyname('event_flag').asinteger;
      Cells[12, i] := fieldbyname('pubcode').asstring;
      Cells[13, i] := fieldbyname('cate1_code').asstring;
      Cells[14, i] := fieldbyname('oncate1_code').asstring;
      Cells[15, i] := fieldbyname('oncate2_code').asstring;
      Cells[16, i] := fieldbyname('goodscode').asstring;
      Cells[17, i] := fieldbyname('bizcode').asstring;
      Cells[18, i] := fieldbyname('oncate3_code').asstring;
      Cells[19, i] := fieldbyname('special_flag').asstring;

      mem_no := fieldbyname('mem_no').asstring;

      iRow := i;
      Next;
    end;
    if Length(mem_no) = 11 then begin
      SQLText := 'select * from membermanage where mem_no = ''' + mem_no + ''' ';
      with dm1.OraQuery3 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          mem_no := fieldbyname('mem_no').asstring;
          mem_name := fieldbyname('name').asstring;
          if Length(fieldbyname('div').asstring) = 0 then begin
            mem_flag := 0;
          end else begin
            mem_flag := fieldbyname('div').asinteger;
          end;
          mem_milage := fieldbyname('point').ascurrency;
          mem_totalbuy := fieldbyname('total_buy').ascurrency;
          mem_monbuy := fieldbyname('mon_buy').ascurrency;
          mem_lastdate := fieldbyname('last_date').asstring;
        end;
      end;
    end;
    if mem_flag = 1 then begin
      mem_point := 10;
      lblSaleDiv.Caption  := '우수회원';
      lblDiscount.Caption := '(90 %)';
      lblMemberName.Caption := '회원명 : ' + mem_name;
      lblMemberPoint.Caption := '(적립: ' + Add_Comma(CurrToStr(mem_milage)) + '점)';
    end else if mem_flag = 0 then begin
      mem_point := 5;
      lblSaleDiv.caption  := '일반회원';
      lblDiscount.Caption := '(95 %)';
      lblMemberName.Caption := '회원명 : ' + mem_name;
      lblMemberPoint.Caption := '(적립: ' + Add_Comma(CurrToStr(mem_milage)) + '점)';
    end else begin
      mem_point := 0;
      lblSaleDiv.caption := '정상판매';
      lblDiscount.Caption := '( ' + FloatToStr(SaleDiscount) + ' % )';
      lblMemberName.Caption := '';
      lblMemberPoint.Caption := '';
    end;
    EndUpdate;
    Sum(iRow);
  end;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'delete from salereserve '
             + 'where branchcode = ''' + grdMainDelay.Cells[2, grdMainDelay.Row] + ''' '
             + '  and pos_no = ''' + grdMainDelay.Cells[3, grdMainDelay.Row] + ''' '
             + '  and reservecode = ''' + grdMainDelay.Cells[4, grdMainDelay.Row] + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
  finally
    dm1.OraSession1.Rollback;
  end;

  btnDelayAppendCancel.OnClick(Self);
end;

procedure TPM110.btnDelayDeleteClick(Sender: TObject);
begin
  if grdMainDelay.Cells[0, 1] = '' then begin
    Application.MessageBox('삭제할 보류내역이 존재하지 않습니다.', '확인', MB_OK);
    Exit;
  end;

  if Application.MessageBox('판매보류내역을 삭제하시겠습니까?', '확인', MB_OKCANCEL) = IDCANCEL then Exit;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'delete from salereserve '
             + 'where branchcode = ''' + grdMainDelay.Cells[2, grdMainDelay.Row] + ''' '
             + '  and pos_no = ''' + grdMainDelay.Cells[3, grdMainDelay.Row] + ''' '
             + '  and reservecode = ''' + grdMainDelay.Cells[4, grdMainDelay.Row] + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('판매보류 자료를 삭제하였습니다.', '확인', MB_OK);
  finally
    dm1.OraSession1.Rollback;
    Application.MessageBox('판매보류 자료 삭제를 실패하였습니다.', '확인', MB_OK);
  end;

  btnDelayFind.OnClick(Self);
end;

procedure TPM110.btnDelayFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  GridClear(grdMainDelay);
  GridClear(grdDetailDelay);
  SQLText := 'select distinct reservecode, branchcode, pos_no, reserve_time '
           + 'from salereserve '
           + 'where branchcode = ''' + branchcode + ''' '
           + '  and pos_no = ''' + IntToStr(Integer(cmbbxDelayPosNo.Items.Objects[cmbbxDelayPosNo.ItemIndex])) + ''' '
           + 'order by reservecode desc ';
  with dm1.OraQuery7, grdMainDelay do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 2;
      grdDetailDelay.RowCount := 2;
      Application.MessageBox('저장된 보류 내역이 없습니다.', '확인', MB_OK);
      Exit;
    end else begin
      RowCount := RecordCount + 1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := Copy(fieldbyname('reservecode').asstring, 3, 6) + '-' +
                       Copy(fieldbyname('reservecode').asstring, 9, 4);
        Cells[1, i] := Copy(fieldbyname('reserve_time').asstring, 1, 4) + '-'
                     + Copy(fieldbyname('reserve_time').asstring, 5, 2) + '-'
                     + Copy(fieldbyname('reserve_time').asstring, 7, 2) + ' '
                     + Copy(fieldbyname('reserve_time').asstring, 9, 2) + ':'
                     + Copy(fieldbyname('reserve_time').asstring, 11, 2);
        Cells[2, i] := fieldbyname('branchcode').asstring;
        Cells[3, i] := fieldbyname('pos_no').asstring;
        Cells[4, i] := fieldbyname('reservecode').asstring;
        Next;
      end;
      EndUpdate;
      SetFocus;
      OnRowChanging(Sender, 0, 1, Allow);
    end;
  end;
end;

procedure TPM110.btnFindClick(Sender: TObject);
var
  i, n, k : integer;
  ExistCheck, NowDate : string;
  xBuyRate, xBizCode : string;
begin
  if dm1.OraSession1.Connected = False then dm1.OraSession1.connected := True;

  PresentCode := edtInValue.Text;

  PresentCode := Code_Divergence(PresentCode);
  Code_Flag := Copy(PresentCode, 1, 1);
  PresentCode := Copy(PresentCode,2,Length(PresentCode)-1);
  if Code_Flag = 'E' then begin
    Application.MessageBox('해당도서에 대한 정보가 존재하지 않습니다.', '확인', MB_OK);
    edtInValue.Text := '';
    edtInValue.SetFocus;
    Exit;
  end;

  //--goodsrate include
  if Code_Flag = 'M' then begin
    SQLText := 'select g.name as goodsname, g.barcode, g.goodscode, g.pubcode, p.name as pubname, g.book_or_not, '
             + '  g.cate1_code, g.cate2_code, g.oncate1_code, g.oncate2_code, g.oncate3_code, g.price, p.name as pubname '
             + 'from goods g, pub p '
             + 'where g.pubcode = p.pubcode '
             + '  and g.goodscode in ' + PresentCode;
  end else if Code_Flag = 'N' then begin
    SQLText := 'select g.name as goodsname, g.barcode, g.goodscode, g.pubcode, p.name as pubname, g.book_or_not, '
             + '  g.cate1_code, g.cate2_code, g.oncate1_code, g.oncate2_code, g.oncate3_code, g.price, p.name as pubname '
             + 'from goods g, pub p '
             + 'where g.pubcode = p.pubcode '
             + '  and g.barcode = ''' + PresentCode + ''' ';
  end else begin
    SQLText := 'select g.name as goodsname, g.barcode, g.goodscode, g.pubcode, p.name as pubname, g.book_or_not, '
             + '  g.cate1_code, g.cate2_code, g.oncate1_code, g.oncate2_code, g.oncate3_code, g.price, p.name as pubname '
             + 'from goods g, pub p '
             + 'where g.pubcode = p.pubcode ';
    if (Code_Flag = 'B') or (Code_Flag = 'G') then begin
      SQLText := SQLText
             + '  and g.goodscode = ''' + PresentCode + ''' ';
    end else begin
      SQLText := SQLText
             + '  and g.barcode = ''' + PresentCode + ''' ';
    end;
  end;
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;
  if dm1.OraQuery1.RecordCount < 1 then begin
    Application.MessageBox('해당도서에 대한 정보가 존재하지 않습니다.', '확인', MB_OK);
    edtInValue.Text := '';
    edtInValue.SetFocus;
    Exit;
  end;

  NowDate := FormatDateTime('yyyymmdd',Now());

  if dm1.OraQuery1.RecordCount = 1 then begin //-- Single Goods

    with dm1.OraQuery1, grdMain do begin
      if fieldbyname('price').asinteger <> 0 then begin
        for i := 1 to RowCount-1 do begin
          if Cells[19, i] = '5' then Continue;
          if Cells[16, i] = fieldbyname('goodscode').asstring then begin
            SelectRows(i, 1);
            Floats[4, i] := (abs(Floats[4, i]) / Floats[4, i]) * (abs(Floats[4, i]) + 1);
            Floats[5, i] := Floats[3, i] * Floats[4, i];

            //--Special Adding
            SQLText := 'select goodscode, from_date, to_date, price, event_price, event_rate '
                     + 'from event_special '
                     + 'where branchcode = ''' + branchcode + ''' '
                     + '  and goodscode = ''' + fieldbyname('goodscode').asstring + ''' ';
            with dm1.OraQuery4 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
            end;
            if dm1.OraQuery4.RecordCount = 1 then begin
              if (NowDate >= dm1.OraQuery4.fieldbyname('from_date').asstring) and
                 (NowDate <= dm1.OraQuery4.fieldbyname('to_date').asstring) then begin
                SQLText := 'select * '
                         + 'from event_specialde '
                         + 'where branchcode = ''' + branchcode + ''' '
                         + '  and goodscode = ''' + dm1.OraQuery4.fieldbyname('goodscode').asstring + ''' ';
                with dm1.OraQuery5 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                end;
                for n := 1 to dm1.OraQuery5.RecordCount do begin
                  for k := 1 to RowCount-1 do begin
                    if Cells[19, k] = '1' then Continue;
                    if Cells[16, k] = dm1.OraQuery5.fieldbyname('goodscode1').asstring then begin
                      Floats[4, k] := (abs(Floats[4, k]) / Floats[4, k]) * (abs(Floats[4, k]) + 1);
                      Floats[5, K] := Floats[3, k] * Floats[4, k];
                    end;
                  end;
                  dm1.OraQuery5.Next;
                end;
              end;
            end;
            Sum(i);
            edtInValue.Text := '';
            edtInValue.SetFocus;
            Exit;
          end;
        end;
      end;
      if Cells[0, 1] = '' then begin
        iRow := RowCount-1;
      end else begin
        iRow := RowCount;
      end;
      RowCount := iRow+1;

      SQLText := 'select wcost_or_rprice, event_price '
               + ' from goodsrate '
               + ' where branchcode = ''' + branchcode + ''' '
               + '   and goodscode = ''' + fieldbyname('goodscode').asstring + ''' ';
      with dm1.OraQuery2 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;

      SQLText := 'select bd.buy_rate, bd.bizcode '
               + 'from bizde bd, main_biz mb '
               + 'where bd.bizcode = mb.bizcode '
               + '  and bd.branchcode = ''' + branchcode + ''' '
               + '  and mb.branchcode = bd.branchcode '
               + '  and mb.pubcode = ''' + fieldbyname('pubcode').asstring + ''' ';
      with dm1.OraQuery3 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          xBuyRate := '70';
          case StrToInt(branchcode) of
            201 : xBizCode := '30001';
            202 : xBizCode := '33311';
            203 : xBizCode := '33994';
            204 : xBizCode := '30001';
            205 : xBizCode := '33311';
            206 : xBizCode := '30001';
            207 : xBizCode := '33311';
            208 : xBizCode := '30001';
            209 : xBizCode := '33311';
            210 : xBizCode := '33132';
          else
                  xBizCode := '30001';
          end;
        end else begin
          xBuyRate := fieldbyname('buy_rate').asstring;
          xBizCode := fieldbyname('bizcode').asstring;
        end;
      end;

      //--stock & stock_summary check
      SQLText := 'select * from stock '
               + 'where branchcode = ''' + branchcode + ''' '
               + '  and goodscode = ''' + fieldbyname('goodscode').asstring + ''' ';
      with dm1.OraQuery3 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          dm1.OraSession1.StartTransaction;
          try
            SQLText := 'insert into stock (branchcode, goodscode, bizcode, buydiv_flag, buy_rate, commit_ea) '
                     + 'values ('
                     + ' ''' + branchcode + ''', '
                     + ' ''' + dm1.OraQuery1.fieldbyname('goodscode').asstring + ''', '
                     + ' ''' + xBizCode + ''', '
                     + ' ''1'', '
                     + ' 70, 0) ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
            dm1.OraSession1.Commit;
          except
            dm1.OraSession1.Rollback;
          end;
        end;
      end;
      SQLText := 'select * from stock_summary '
               + 'where branchcode = ''' + branchcode + ''' '
               + '  and goodscode = ''' + fieldbyname('goodscode').asstring + ''' ';
      with dm1.OraQuery3 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          dm1.OraSession1.StartTransaction;
          try
            SQLText := 'insert into stock_summary (branchcode, goodscode, sum1_ea, sum2_ea) '
                     + 'values ('
                     + ' ''' + branchcode + ''', '
                     + ' ''' + dm1.OraQuery1.fieldbyname('goodscode').asstring + ''', '
                     + ' 0, 0)';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
            dm1.OraSession1.Commit;
          except
            dm1.OraSession1.Rollback;
          end;
        end;
      end;
      //--stock & stock_summary check end

      BeginUpdate;
      Cells[0, iRow] := Align_GoodsName(fieldbyname('goodsname').asstring,35);
      Floats[1,iRow] := fieldbyname('price').ascurrency;
      if (dm1.OraQuery2.RecordCount = 0) or
         (dm1.OraQuery2.fieldbyname('wcost_or_rprice').ascurrency = 0) then begin
        Floats[2,iRow] := 0; //--Encode_BuyRate(dm.OraQuery3.fieldbyname('buy_rate').asinteger);
        Floats[3,iRow] := Floats[1,iRow] * SaleDiscount / 100;
      end else begin
        Floats[3,iRow] := dm1.OraQuery2.fieldbyname('wcost_or_rprice').ascurrency;
        Floats[2,iRow] := 100 - (Floats[3, iRow] / Floats[1, iRow] * 100);
      end;
      Ints[11, iRow] := 0;

      //--event_kind
      SQLText := 'select * from event_kind '
               + 'where branchcode = ''' + branchcode + ''' '
               + '  and book_or_not = ''' + fieldbyname('book_or_not').asstring + ''' '
               + '  and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' '
               + '  and oncate2_code = ' + fieldbyname('oncate2_code').asstring + ' '
               + '  and oncate3_code = ' + fieldbyname('oncate3_code').asstring + ' ';
      with dm1.OraQuery2 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      if dm1.OraQuery2.RecordCount = 1 then begin
        if (NowDate >= dm1.OraQuery2.fieldbyname('from_date').asstring) and
           (NowDate <= dm1.OraQuery2.fieldbyname('to_date').asstring) then begin
          Floats[2,iRow] := dm1.OraQuery2.fieldbyname('event_rate').ascurrency;
          Floats[3,iRow] := Floats[1, iRow] * (100 - Floats[2, iRow]) * 0.01;
          Ints[11, iRow] := 1;
        end;
      end;
      //--event
      SQLText := 'select from_date, to_date, price, event_price, event_rate '
               + 'from event '
               + 'where branchcode = ''' + branchcode + ''' '
               + '  and goodscode = ''' + fieldbyname('goodscode').asstring + ''' ';
      with dm1.OraQuery2 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      if dm1.OraQuery2.RecordCount = 1 then begin
        if (NowDate >= dm1.OraQuery2.fieldbyname('from_date').asstring) and
           (NowDate <= dm1.OraQuery2.fieldbyname('to_date').asstring) then begin
          Floats[2,iRow] := dm1.OraQuery2.fieldbyname('event_rate').ascurrency;
          Floats[3,iRow] := dm1.OraQuery2.fieldbyname('event_price').ascurrency;
          Ints[11, iRow] := 1;
        end;
      end;
      Floats[4, iRow] := DefaultSaleCount;
      Floats[5, iRow] := Floats[3,iRow] * Floats[4,iRow];
      Cells[6,  iRow] := '';
      if fieldbyname('book_or_not').asstring = '1' then Cells[6, iRow] := '*';
      Cells[7,  iRow] := '0';
      Ints[8,   iRow] := 1;
      Floats[9, iRow] := fieldbyname('price').ascurrency;
      Floats[10,iRow] := SaleDiscount;
      Cells[12, iRow] := fieldbyname('pubcode').asstring;
      Cells[13, iRow] := fieldbyname('cate1_code').asstring;
      Ints[14,  iRow] := fieldbyname('oncate1_code').asinteger;
      Ints[15,  iRow] := fieldbyname('oncate2_code').asinteger;
      Cells[16, iRow] := fieldbyname('goodscode').asstring;
      Cells[17, iRow] := xBizCode;
      Ints[18,  iRow] := fieldbyname('oncate3_code').asinteger;
      Cells[19, iRow] := '1';  //--event_special_flag 1:normal 5:special_event

      //--Event_Special
      SQLText := 'select goodscode, name, from_date, to_date, price, event_price, event_rate '
               + 'from event_special '
               + 'where branchcode = ''' + branchcode + ''' '
               + '  and goodscode = ''' + fieldbyname('goodscode').asstring + ''' ';
      with dm1.OraQuery4 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      if dm1.OraQuery4.RecordCount = 1 then begin
        if (NowDate >= dm1.OraQuery4.fieldbyname('from_date').asstring) and
           (NowDate <= dm1.OraQuery4.fieldbyname('to_date').asstring) then begin
          Cells[0, iRow] := Align_GoodsName(dm1.OraQuery4.fieldbyname('name').asstring,35);
          Floats[1,iRow] := dm1.OraQuery4.fieldbyname('price').ascurrency;
          Floats[2,iRow] := dm1.OraQuery4.fieldbyname('event_rate').ascurrency;
          Floats[3,iRow] := dm1.OraQuery4.fieldbyname('event_price').ascurrency;
          Floats[5, iRow] := Floats[3,iRow] * Floats[4,iRow];
          Ints[11, iRow] := 1;

          SQLText := 'select * '
                   + 'from event_specialde '
                   + 'where branchcode = ''' + branchcode + ''' '
                   + '  and goodscode = ''' + dm1.OraQuery4.fieldbyname('goodscode').asstring + ''' ';
          with dm1.OraQuery5 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
          end;
          for n := 1 to dm1.OraQuery5.RecordCount do begin
            SpecialDataFetch(dm1.OraQuery5.fieldbyname('goodscode1').asstring);
            dm1.OraQuery5.Next;
          end;
        end;
      end;

      EndUpdate;
      Sum(iRow);
      SelectRows(RowCount-1, 1);

      edtInValue.Text := '';
      edtInValue.SetFocus;
    end;
  end;

  if dm1.OraQuery1.RecordCount > 1 then begin //-- Many Goods
    TopPanel.Enabled := False;
    MainPanel.Enabled := False;
    DetailPanel.Enabled := False;
    BottomPanel.Enabled := False;
    GoodsFindPanel.Top := 108;
    GoodsFindPanel.Left := 108;
    GoodsFindPanel.Visible := True;
    GoodsFindPanel.BringToFront;

    edtGoodsFindGoodsName.Clear;
    edtGoodsFindPubName.Clear;
    edtGoodsFindGoodsCode.Clear;
    edtGoodsFindWriter.Clear;

    ExistCheck := 'n';
    Search_Flag := 1;
    if Code_flag = 'M' then Search_flag := 2;
    if Code_flag = 'N' then begin
      edtGoodsFindGoodsCode.Text := Presentcode;
      btnGoodsFindFind.OnClick(Self);
      grdGoodsFind.SetFocus;
    end;
  end;
end;

procedure TPM110.edtCashMoneyExit(Sender: TObject);
begin
  if (Sender = edtCashMoney) then edtCashMoney.Text := Add_Comma(Remove_Comma(edtCashMoney.Text));
  if (Sender = edtCardMoney) then edtCardMoney.Text := Add_Comma(Remove_Comma(edtCardMoney.Text));
  if (Sender = edtCouponMoney) then edtCouponMoney.Text := Add_Comma(Remove_Comma(edtCouponMoney.Text));
  if (Sender = edtExchangeMoney) then edtExchangeMoney.Text := Add_Comma(Remove_Comma(edtExchangeMoney.Text));
  if (Sender = edtMileageMoney) then edtMileageMoney.Text := Add_Comma(Remove_Comma(edtMileageMoney.Text));
end;

procedure TPM110.edtCashMoneyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN : begin
                edtCashMoney.Text := Add_Comma(FloatToStr(ckCash));
                edtCardMoney.Text := Add_Comma(FloatToStr(ckCard));
                edtCouponMoney.Text := Add_Comma(FloatToStr(ckCoupon));
                edtExchangeMoney.Text := Add_Comma(FloatToStr(ckExchange));
                edtMileageMoney.Text := Add_Comma(FloatToStr(ckMileage));
                if Length(Trim(edtPriceDiscount.Text)) = 0 then edtPriceDiscount.Text := '0';

                Key := VK_Tab;
                InMoney := StrToFloat(Remove_Comma(edtTotalSale.Text)) - ckCash - ckCard - ckCoupon
                         - ckExchange - ckMileage - StrToFloat(Remove_Comma(edtPriceDiscount.Text))
                         - credit_SaleMoney;
                if InMoney <= 0 then InMoney := 0;
                if (Sender = edtCashMoney) and (ckCard = 0) then edtCardMoney.Text := Add_Comma(FloatToStr(InMoney));
                if (Sender = edtCardMoney) and (ckCoupon = 0) then edtCouponMoney.Text := Add_Comma(FloatToStr(InMoney));
                if (Sender = edtCouponMoney) and (ckExchange = 0) then edtExchangeMoney.Text := Add_Comma(FloatToStr(InMoney));
                if (Sender = edtExchangeMoney) and (ckMileage = 0) then edtMileageMoney.Text := Add_Comma(FloatToStr(InMoney));
                if (Sender = edtMileageMoney) and (ckMileage = 0) then edtMileageMoney.Text := Add_Comma(FloatToStr(InMoney));

                if Sender = edtCashMoney then edtCardMoney.SetFocus;
                if Sender = edtCardMoney then edtCouponMoney.SetFocus;
                if Sender = edtCouponMoney then edtExchangeMoney.SetFocus;
                if Sender = edtExchangeMoney then edtMileageMoney.SetFocus;
                if Sender = edtMileageMoney then edtMileageMoney.SetFocus;
              end;
    VK_UP : begin
              edtCashMoney.Text := Add_Comma(FloatToStr(ckCash));
              edtCardMoney.Text := Add_Comma(FloatToStr(ckCard));
              edtCouponMoney.Text := Add_Comma(FloatToStr(ckCoupon));
              edtExchangeMoney.Text := Add_Comma(FloatToStr(ckExchange));
              edtMileageMoney.Text := Add_Comma(FloatToStr(ckMileage));
              if Length(Trim(edtPriceDiscount.Text)) = 0 then edtPriceDiscount.Text := '0';
              Key := VK_Tab;
              InMoney := StrToFloat(Remove_Comma(edtTotalSale.Text)) - ckCash - ckCard - ckCoupon
                         - ckExchange - ckMileage - StrToFloat(Remove_Comma(edtPriceDiscount.Text))
                         - credit_SaleMoney;
              if InMoney <= 0 then InMoney := 0;
              if (Sender = edtCashMoney) and (ckCash = 0) then edtCashMoney.Text := Add_Comma(FloatToStr(InMoney));
              if (Sender = edtCardMoney) and (ckCash = 0) then edtCashMoney.Text := Add_Comma(FloatToStr(InMoney));
              if (Sender = edtCouponMoney) and (ckCard = 0) then edtCardMoney.Text := Add_Comma(FloatToStr(InMoney));
              if (Sender = edtExchangeMoney) and (ckCoupon = 0) then edtCouponMoney.Text := Add_Comma(FloatToStr(InMoney));
              if (Sender = edtMileageMoney) and (ckExchange = 0) then edtExchangeMoney.Text := Add_Comma(FloatToStr(InMoney));

              if Sender = edtCashMoney then edtCashMoney.SetFocus;
              if Sender = edtCardMoney then edtCashMoney.SetFocus;
              if Sender = edtCouponMoney then edtCardMoney.SetFocus;
              if Sender = edtExchangeMoney then edtCouponMoney.SetFocus;
              if Sender = edtMileageMoney then edtExchangeMoney.SetFocus;
            end;
    VK_F1  : begin
               Key := VK_Tab;
               btnCashMoney.OnClick(Sender);
             end;
    VK_F2  : begin
               Key := VK_Tab;
               btnCardMoney.OnClick(Sender);
             end;
    VK_F3  : begin
               Key := VK_Tab;
               btnCouponMoney.OnClick(Sender);
             end;
    VK_F4  : begin
               Key := VK_Tab;
               btnExchangeMoney.OnClick(Sender);
             end;
    VK_F5  : begin
               Key := VK_Tab;
               btnMileageMoney.OnClick(Sender);
             end;
    VK_F6  : begin
               Key := VK_Tab;
               btnPriceDiscount.OnClick(Sender);
             end;
    VK_F7  : begin
               Key := VK_Tab;
               btnCreditMoney.OnClick(Sender);
             end;
    VK_F8  : begin
               if StrToFloat(Remove_Comma(edtChangeMoney.Text)) < 0 then begin
                 Keybd_Event(VK_Return, 0, 0, 0);
               end else begin
                 Key := VK_Tab;
                 btnRegist.OnClick(Sender);
               end;
             end;
    VK_F9  : begin
               Key := VK_Tab;
               btnRegistCancel.OnClick(Sender);
             end;
    VK_F10 : begin
               Key := VK_Tab;
               btnExchangePubMoney.OnClick(Sender);
             end;
  end;
end;

procedure TPM110.edtCashMoneyKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    xCashInFlag := 'S';
    ckCash := StrToFloat(Remove_Comma(edtCashMoney.Text));
    ckCard := StrToFloat(Remove_Comma(edtCardMoney.Text));
    ckCoupon := StrToFloat(Remove_Comma(edtCouponMoney.Text));
    ckExchange := StrToFloat(Remove_Comma(edtExchangeMoney.Text));
    ckMileage := StrToFloat(Remove_Comma(edtMileageMoney.Text));
    Exchange_PubMoney := StrToFloat(Remove_Comma(edtExchangePubMoney.Text));

    TotalReceiveCompute;

    if SaleOrRepay_Flag = 1 then begin
      InMoney := StrToFloat(Remove_Comma(edtTotalSale.Text)) - ckCash - ckCard - ckCoupon
               - ckExchange - ckMileage - StrToFloat(Remove_Comma(edtPriceDiscount.Text))
               - credit_SaleMoney;
    end else begin
      InMoney := StrToFloat(Remove_Comma(edtTotalSale.Text))
               - ckCash - ckCard - ckCoupon - ckExchange - ckMileage;
    end;

    if InMoney <= 0 then InMoney := 0;
    if (Sender = edtCashMoney) and (ckCard = 0) then edtCardMoney.Text := Add_Comma(FloatToStr(InMoney));
    if (Sender = edtCardMoney) and (ckCoupon = 0) then edtCouponMoney.Text := Add_Comma(FloatToStr(InMoney));
    if (Sender = edtCouponMoney) and (ckExchange = 0) then edtExchangeMoney.Text := Add_Comma(FloatToStr(InMoney));
    if (Sender = edtExchangeMoney) and (ckMileage = 0) then edtMileageMoney.Text := Add_Comma(FloatToStr(InMoney));
    if (Sender = edtMileageMoney) and (ckMileage = 0) then edtMileageMoney.Text := Add_Comma(FloatToStr(InMoney));

    if Sender = edtCashMoney then edtCardMoney.SetFocus;
    if Sender = edtCardMoney then edtCouponMoney.SetFocus;
    if Sender = edtCouponMoney then edtExchangeMoney.SetFocus;
    if Sender = edtExchangeMoney then edtMileageMoney.SetFocus;
    if Sender = edtMileageMoney then edtMileageMoney.SetFocus;
  end;
end;

procedure TPM110.edtGoodsFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
 if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TPM110.edtInValueKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnFind.OnClick(Self);
  end;
end;

procedure TPM110.edtMemberFindNoKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtMemberFindNo.Text)) = 11 then begin
    if Key = Char(VK_RETURN) then btnMemberFindFind.OnClick(Sender);
  end else begin
    if Key = #13 then begin
      Key := #0;
      SelectNext(Sender As TWinControl, True, True);
    end;
  end;
end;

procedure TPM110.edtReceiptNoEnter(Sender: TObject);
begin
  edtReceiptNo.Clear;
end;

procedure TPM110.edtReceiptNoKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    //--SelectNext(Sender as TWinControl, True, True);
    btnReceiptFind.OnClick(Self);
  end;
end;

procedure TPM110.edtTempGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TPM110.edtTempSalePriceExit(Sender: TObject);
begin
  if Length(Trim(edtTempSalePrice.Text)) = 0 then edtTempSalePrice.Text := '0';
  edtTempSalePrice.Text := Add_Comma(edtTempSalePrice.Text);
end;

procedure TPM110.edtTempSaleQutyExit(Sender: TObject);
begin
  if Length(Trim(edtTempSaleQuty.Text)) = 0 then edtTempSaleQuty.Text := '0';
  edtTempSaleQuty.Text := Add_Comma(edtTempSaleQuty.Text);
end;

procedure TPM110.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TPM110.FormCreate(Sender: TObject);
var
  i, nValue : integer;
  xLogon : array [1..13] of PAnsiChar;
  xToDate : string;
begin
  //--ini file search
  PosIni := TiniFile.Create(ExtractFilePath(ParamStr(0))+'POS.ini');
  IPaddress := PosIni.ReadString('POS_SECURE','IPAddress','201.0.0.111');  //--POS IP Address;
  //--IPaddress := PosIni.ReadString('POS_SECURE','IPAddress','192.168.10.111');  //--POS IP Address;
  xSerialPort1 := PosIni.ReadString('POS_SECURE','SerialPort1','');
  xSerialPort2 := PosIni.ReadString('POS_SECURE','SerialPort2','');
  xDeviceModel := PosIni.ReadString('POS_SECURE','DeviceModel','');
  PosIni.Free;
  //--ini file search end

  if (UpperCase(xSerialPort1) = 'YES') then begin  //--BarCode Scanner
    try
      if ComPort1.Connected then ComPort1.Close;
      ComPort1.Port := 'COM' + xSerialPort1;
      ComPort1.BaudRate := brCustom;
      Comport1.CustomBaudRate := 9600;
      Comport1.DataBits := dbEight;
      Comport1.FlowControl.ControlDTR := dtrEnable;
      Comport1.FlowControl.ControlRTS := rtsEnable;
      Comport1.Parity.Bits := prNone;
      ComPort1.Open;
    except
      ComPort1.Close;
    end;
  end;
  if (UpperCase(xSerialPort2) = 'YES') then begin  //--Customer Display
    try
      if ComPort2.Connected then ComPort1.Close;
      ComPort2.Port := 'COM' + xSerialPort2;
      ComPort2.BaudRate := brCustom;
      ComPort2.CustomBaudRate := 9600;
      ComPort2.DataBits := dbEight;
      ComPort2.FlowControl.ControlDTR := dtrEnable;
      ComPort2.FlowControl.ControlRTS := rtsEnable;
      ComPort2.Parity.Bits := prNone;
      ComPort2.Open;
    except
      ComPort2.Close;
    end;
  end;

  {
  if xDeviceModel = 'SP-603' then begin  //--FDIK Device Logon (SP-603 Model)
    try
      for i := 1 to 13 do xLogon[i] := AllocMem(1024);
      CopyMemory(xLogon[1], PChar(''), 10);
      CopyMemory(xLogon[2], PChar(''), 5);
      CopyMemory(xLogon[3], PChar(''), 10);
      CopyMemory(xLogon[4], PChar(''), 6);
      CopyMemory(xLogon[5], PChar(''), 6);
      CopyMemory(xLogon[6], PChar(''), 152);

      nValue := FD_GetExDeviceLogonInfo();
      if nValue = 0 then begin
        FD_GetExDevProductNum(xLogon[3]);
        FD_GetExDevHWVer(xLogon[4]);
        FD_GetExDevSWVer(xLogon[5]);
        FD_GetExDevSAMInfo(xLogon[6]);

        nValue := FDIK_ExternalDeviceLogon(xLogon[1], xLogon[2], xLogon[3], xLogon[4], xLogon[5],
          xLogon[6], xLogon[7], xLogon[8], xLogon[9], xLogon[10], xLogon[11], xLogon[12], xLogon[13]);
        if nValue = 0 then begin
          if xLogon[7] <> '0000' then begin
            ShowMessage(PAnsiChar(xLogon[8]));
          end;
        end else  if nValue = -1000 then begin  //--호스트 거절
          ShowMessage(PAnsiChar(xLogon[8]));
        end else begin
          ShowMessage('Device Logon Error');
        end;
      end else begin
        ShowMessage('Device Logon Error [' + IntToStr(nValue) + ']');
      end;
    finally
      for i := 1 to 13 do FreeMem(xLogon[i]);
    end;
  end;
  }

  grdMain.HideColumns(8, 39);
  grdGoodsFind.HideColumns(9, 9);
  grdSaleList.HideColumns(7, 12);
  grdSaledeList.HideColumns(7, 9);
  grdMainDelay.HideColumns(2, 20);
  grdDetailDelay.HideColumns(3, 30);
  grdMemberList.HideColumns(8, 15);

  if dm1.OraSession1.Connected = False then dm1.OraSession1.Connected := True;

  SQLText := 'select em.emp_no, em.name, em.id, em.branchcode, em.departcode, '
           + '  b.ceo, b.name as b_name, b.biz_no, b.short_addr, b.tel, '
           + '  b.pos_hd1, b.pos_hd2, b.pos_ft1, b.pos_ft2, b.pos_ft3, '
           + '  p.pos_no, p.name as posname, p.ready_money, p.print_flag, '
           + '  p.logoname, p.uni_no '
           + ' from employeemanage em, branch b, '
           + '     (select pos_no, name, ready_money, print_flag, logoname, uni_no '
           + '      from posip '
           + '      where ip = ''' + IPaddress + ''') p '
           + ' where em.work_flag in (''1'',''4'') '
           + '   and b.branchcode = em.branchcode '
           + '   and em.branchcode = substr(p.pos_no, 1, 3) '
           + '   and em.emp_no = ''' + MainForm.UserCode + ''' ';
  try
    with dm1.OraQuery7 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        posip_pos_no := fieldbyname('pos_no').asstring;
        posip_name := fieldbyname('posname').asstring;
        posip_ready_money := fieldbyname('ready_money').ascurrency;
        posip_print_flag := fieldbyname('print_flag').asinteger;
        posip_logoname := fieldbyname('logoname').asstring;
        posip_uni_no := fieldbyname('uni_no').asstring;

        //--emp_no := fieldbyname('emp_no').asstring;
        emp_name := fieldbyname('name').asstring;
        emp_id := fieldbyname('id').asstring;
        departcode := fieldbyname('departcode').asstring;
        branchcode := fieldbyname('branchcode').asstring;

        branch_name := fieldbyname('b_name').asstring;
        branch_ceo := fieldbyname('ceo').asstring;
        branch_shortaddr := fieldbyname('short_addr').asstring;
        branch_tel := fieldbyname('tel').asstring;
        branch_bizno := fieldbyname('biz_no').asstring;
        branch_hd1 := fieldbyname('pos_hd1').asstring;
        branch_hd2 := fieldbyname('pos_hd2').asstring;
        branch_ft1 := fieldbyname('pos_ft1').asstring;
        branch_ft2 := fieldbyname('pos_ft2').asstring;
        branch_ft3 := fieldbyname('pos_ft3').asstring;
      end else begin
        Application.MessageBox('사용자의 컴퓨터에 포스정보가 없습니다.' + #13 + #13 +
                               '조회는 하실 수 있으나 판매는 할 수 없습니다.', '확인', MB_OK);
        posip_pos_no := '';
        posip_name := '';
        posip_ready_money := 0;
        posip_print_flag := 0;
        posip_logoname := '';
        posip_uni_no := '';

        //--emp_no := '';
        emp_name := '';
        emp_id := '';
        departcode := '';
        branchcode := '';

        branch_name := '';
        branch_ceo := '';
        branch_shortaddr := '';
        branch_tel := '';
        branch_bizno := '';
        branch_hd1 := '';
        branch_hd2 := '';
        branch_ft1 := '';
        branch_ft2 := '';
        branch_ft3 := '';
      end;
    end;
  except
    Application.MessageBox('서버에서 예외상황이 발생하였습니다.' + #13 + #13 +
                           '전산관리자에게 문의하시기 바랍니다.', '확인', MB_OK);
  end;

  ServerTime;  //-- Pos & Server Time 동기화

  SaleDiscount := 100;
  DefaultSaleCount := 1;
  Card_No := '';
  xKeyInFlag := 'S';
  xCashInFlag := 'S';
  Timer1.Enabled := True;
  exchange_pubmoney := 0;
  credit_salemoney := 0;

  lblPosName.Caption := 'POS번호 : ' + posip_pos_no;
  lblEmpName.Caption := '담당자 : ' + emp_name;
  lblSaleDiv.Caption := '정상판매';
  lblDiscount.Caption := '(' + FloatToStr(SaleDiscount) + ' %)';
  lblMemberName.Caption := '';
  lblMemberPoint.Caption := '';

  //--Ready Money Check
  xToDate := FormatDateTime('yyyymmdd', Now());
  SQLText := 'select settle_date, pre_money '
           + 'from settlement '
           + 'where branchcode = ''' + branchcode + ''' '
           + '  and pos_no = ''' + posip_pos_no + ''' '
           + '  and settle_date = ''' + xToDate + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      PM111 := TPM111.Create(Self);
      try
        PM111.edtReadyMoney.Text := Add_Comma(FloatToStr(posip_ready_money));
        PM111.ShowModal;
      finally
        PM111.Free;
      end;
    end;
  end;
end;

procedure TPM110.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  xRow : Integer;
begin
  if BottomPanel.Enabled then begin
    case Key of
      VK_F1  : begin
                 Key := VK_Tab;
                 btnGoodsSearch.OnClick(Self);
               end;
      VK_F2  : begin
                 Key := VK_Tab;
                 btnMemberSearch.OnClick(Self);
               end;
      VK_F3  : begin
                 Key := VK_Tab;
                 btnReceiptSearch.OnClick(Self);
               end;
      VK_F4  : begin
                 Key := VK_Tab;
                 btnCarryIn.OnClick(Self);
               end;
      VK_F5  : begin
                 Key := VK_Tab;
                 btnSaleCancel.OnClick(Self);
               end;
      VK_F6  : begin
                 Key := VK_Tab;
                 btnTempSale.OnClick(Self);
               end;
      VK_F7  : begin
                 Key := VK_Tab;
                 //--btnSaleAllQuty.OnClick(Self);
                 btnUnionGoods.OnClick(Self);
               end;
      VK_F8  : begin
                 Key := VK_Tab;
                 btnCalculation.OnClick(Self);
               end;
      VK_F9  : begin
                 Key := VK_Tab;
                 btnSaleQuty.OnClick(Self);
               end;
      VK_F10 : begin
                 Key := VK_Tab;
                 btnSaleDiscount.OnClick(Self);
               end;
      VK_F11 : begin
                 Key := VK_Tab;
                 btnPriceChange.OnClick(Self);
               end;
      VK_F12 : begin
                 Key := VK_Tab;
                 btnSaleAllDiscount.OnClick(Self);
               end;
      VK_DELETE  : begin
                 Key := VK_Tab;
                 btnSaleAllCancel.OnClick(Self);
               end;
      VK_INSERT  : begin
                 Key := VK_Tab;
                 btnSaleDelay.OnClick(Self);
               end;
    end;
  end;
  if DetailPanel.Enabled then begin
    case Key of
      VK_UP : begin
              Key := VK_Tab;
              xRow := grdMain.Row;
              grdMain.RowSelect[xRow] := False;
              xRow := xRow-1;
              if xRow < 1 then xRow := 1;
              grdMain.Row := xRow;
              grdMain.RowSelect[xRow] := True;
              edtInValue.SetFocus;
            end;
    VK_DOWN : begin
                Key := VK_Tab;
                xRow := grdMain.Row;
                grdMain.RowSelect[xRow] := False;
                xRow := xRow+1;
                if xRow > grdMain.RowCount-1 then xRow := grdMain.RowCount-1;
                grdMain.Row := xRow;
                grdMain.RowSelect[xRow] := True;
                edtInValue.SetFocus;
              end;
    end;
  end;
  if not (BottomPanel.Enabled) and (GoodsFindPanel.Visible) then begin
    case Key of
      VK_F5  : btnGoodsFindFind.OnClick(Self);
      VK_F6  : btnGoodsFindFind2.OnClick(Self);
      VK_F7  : btnGoodsFindFind3.OnClick(Self);
      VK_F8  : btnGoodsFindAppend.OnClick(Self);
      VK_F9  : begin
                 Key := VK_Tab;
                 btnGoodsFindAppendCancel.OnClick(Self);
               end;
      VK_F10 : begin
                 Key := VK_Tab;
                 btnGoodsFindAppendContinue.OnClick(Self);
               end;
    end;
  end;
  if not (BottomPanel.Enabled) and (MemberFindPanel.Visible) and not (MemberAppendPanel.Visible) then begin
    case Key of
      VK_F4 : btnSignPadPhone.OnClick(Self);
      VK_F5 : btnMemberFindFind.OnClick(Self);
      VK_F7 : btnMemberAppend.OnClick(Self);
      VK_F8 : btnMemberSelect.OnClick(Self);
      VK_F9 : btnMemberSelectCancel.OnClick(Self);
    end;
  end;
  if not (BottomPanel.Enabled) and not (MemberFindPanel.Enabled) and (MemberAppendPanel.Visible) then begin
    case Key of
      VK_F8 : btnMemberAppendRegist.OnClick(Self);
      VK_F9 : btnMemberAppendRegistCancel.OnClick(Self);
    end;
  end;
  if not (BottomPanel.Enabled) and (ReceiptFindPanel.Visible) then begin
    case Key of
      VK_F5 : btnReceiptFind.OnClick(Self);
      VK_F7 : btnReceiptAppend.OnClick(Self);
      VK_F8 : btnReceiptPrint.OnClick(Self);
      VK_F9 : btnReceiptAppendCancel.OnClick(Self);
      VK_F10 : btnReceiptAppendCard.OnClick(Self);
    end;
  end;
  if not (BottomPanel.Enabled) and (TempGoodsPanel.Visible) then begin
    case Key of
      VK_F8 : btnTempAppend.OnClick(Self);
      VK_F9 : btnTempAppendCancel.OnClick(Self);
    end;
  end;
  if not (BottomPanel.Enabled) and (SaleDeplayPanel.Visible) then begin
    case Key of
      VK_F5 : btnDelayFind.OnClick(Self);
      VK_F8 : btnDelayAppend.OnClick(Self);
      VK_F9 : btnDelayAppendCancel.OnClick(Self);
    end;
  end;
end;

procedure TPM110.FormShow(Sender: TObject);
begin
  //InitDataFetch;
  edtInValue.SetFocus;
end;

procedure TPM110.GoodsFindDataFetch(xKind: string);
var
  barcode, code_flag, NowDate : string;
  i : integer;
  xEventRate : Currency;
begin
  NowDate := FormatDateTime('yyyymmdd',Now());

  GridClear(grdGoodsFind);
  Screen.Cursor := crSQLWait;

  SQLText := 'select g.name as goodsname, g.barcode, g.goodscode, g.writer, '
           + '  g.pubcode, g.cate1_code, g.oncate1_code, g.oncate2_code, g.oncate3_code, '
           + '  g.book_or_not, g.pub_date, p.name as pubname, g.price, '
           + '  nvl(r.wcost_or_rprice, g.price) as wcost_or_rprice, '
           + '  nvl(r.event_price, 0) as event_price, '
           + '  nvl(s.stock_ea, 0) as stock_ea '
           + 'from goods g, pub p, '
           + ' (select * from goodsrate where branchcode = ''' + MainForm.UserBranchCode + ''') r, '
           + ' (select goodscode, sum(commit_ea+cashbuy_ea+return_ea+deli_ea) as stock_ea '
           + '  from stock '
           + '  where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  group by goodscode) s '
           + 'where g.goodscode = r.goodscode(+) '
           + '  and g.goodscode = s.goodscode(+) '
           + '  and g.pubcode = p.pubcode ';
  if Length(Trim(edtGoodsFindGoodsName.Text)) <> 0 then begin
    if xKind = '1' then begin
      SQLText := SQLText
           + '  and g.name like ''' + edtGoodsFindGoodsName.Text + '%'' ';
    end else if xKind = '2' then begin
      SQLText := SQLText
           + '  and g.name like ''%' + edtGoodsFindGoodsName.Text + '%'' ';
    end else if xKind = '3' then begin
      SQLText := SQLText
           + '  and g.name like ''%' + edtGoodsFindGoodsName.Text + '%'' '
           + '  and g.book_or_not = ''0'' '
           + '  and g.oncate1_code = ''21'' ';
    end;
  end;

  if Length(Trim(edtGoodsFindPubName.Text)) <> 0 then begin
    SQLText := SQLText
           + '  and p.name like ''' + edtGoodsFindPubName.Text + '%'' ';
  end;

  if Length(Trim(edtGoodsFindWriter.Text)) <> 0 then begin
    SQLText := SQLText
           + '  and g.writer like ''' + edtGoodsFindWriter.Text + '%'' ';
  end;

  if Length(Trim(edtGoodsFindGoodsCode.Text)) <> 0 then begin
    if Search_Flag = 2 then begin
      SQLText := SQLText
           + '  and g.goodscode in ' + edtGoodsFindGoodsCode.Text + ' ';
      edtGoodsFindGoodsCode.Text := '';
    end else begin
      barcode := Code_Divergence(edtGoodsFindGoodsCode.Text);
      code_flag := Copy(barcode, 1, 1);
      barcode := Copy(barcode, 2, Length(barcode)-1);
      if code_flag = 'E' then begin
        Application.MessageBox('정확한 도서코드를 입력하시기 바랍니다.', '확인', MB_OK);
        edtGoodsFindGoodsCode.SetFocus;
        Exit;
      end;
      if (code_flag = 'B') or (code_flag = 'G') then begin
        SQLText := SQLText + ' and g.goodscode = ''' + barcode + ''' ';
      end else begin
        SQLText := SQLText + ' and g.barcode = ''' + barcode + ''' ';
      end;
    end;
  end;

  with dm1.OraQuery7, grdGoodsFind do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Screen.Cursor := crDefault;
      Application.MessageBox('해당 상품이 존재하지 않습니다.', '확인', MB_OK);
      grdGoodsFind.RowCount := 2;
      edtGoodsFindGoodsName.SetFocus;
      Exit;
    end;
    RowCount := RecordCount+1;
    BeginUpdate;
    for i := 1 to RecordCount do begin

      SQLText := 'select bd.buy_rate, bd.bizcode '
            + ' from bizde bd, main_biz mb '
            + ' where bd.bizcode = mb.bizcode '
            + '   and bd.branchcode = ''' + branchcode + ''' '
            + '   and mb.branchcode = bd.branchcode '
            + '   and mb.pubcode = ''' + fieldbyname('pubcode').asstring + ''' ';
      with dm1.OraQuery9 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;

      Cells[0, i] := FieldByName('goodsname').AsString;
      Cells[1, i] := FieldByName('barcode').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Cells[3, i] := FieldByName('writer').AsString;
      Floats[4,i] := FieldByName('price').AsCurrency;

      xEventRate := 0;
      Floats[5,i] := FieldByName('wcost_or_rprice').AsCurrency;
      //--event_kind
      SQLText := 'select * from event_kind '
               + 'where branchcode = ''' + branchcode + ''' '
               + '  and book_or_not = ''' + fieldbyname('book_or_not').asstring + ''' '
               + '  and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' '
               + '  and oncate2_code = ' + fieldbyname('oncate2_code').asstring + ' '
               + '  and oncate3_code = ' + fieldbyname('oncate3_code').asstring + ' ';
      with dm1.OraQuery2 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      if dm1.OraQuery2.RecordCount = 1 then begin
        if (NowDate >= dm1.OraQuery2.fieldbyname('from_date').asstring) and
           (NowDate <= dm1.OraQuery2.fieldbyname('to_date').asstring) then begin
          xEventRate := dm1.OraQuery2.fieldbyname('event_rate').ascurrency;
        end;
      end;
      //--event
      SQLText := 'select from_date, to_date, price, event_price, event_rate '
               + 'from event '
               + 'where branchcode = ''' + branchcode + ''' '
               + '  and goodscode = ''' + fieldbyname('goodscode').asstring + ''' ';
      with dm1.OraQuery2 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      if dm1.OraQuery2.RecordCount = 1 then begin
        if (NowDate >= dm1.OraQuery2.fieldbyname('from_date').asstring) and
           (NowDate <= dm1.OraQuery2.fieldbyname('to_date').asstring) then begin
          xEventRate := dm1.OraQuery2.fieldbyname('event_rate').ascurrency;
        end;
      end;
      if xEventRate <> 0 then Floats[5,i] := Floats[4,i] * (100 - xEventRate) * 0.01;

      Floats[6,i] := FieldByName('stock_ea').AsCurrency;
      Cells[7, i] := Encode_BuyRate(dm1.OraQuery9.FieldByName('buy_rate').AsInteger);
      Cells[8, i] := '';
      if FieldByName('book_or_not').AsString = '1' then Cells[8, i] := '*';

      Cells[9, i] := FieldByName('goodscode').AsString;
      Next;
    end;
    EndUpdate;
    Row := 1;
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TPM110.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TPM110.grdDetailDelayGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 2]) then HAlign := taRightJustify;
end;

procedure TPM110.grdGoodsFindDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnGoodsFindAppend.OnClick(Self);
end;

procedure TPM110.grdGoodsFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 5]) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol in [1, 6, 7]) then HAlign := taCenter;
end;

procedure TPM110.grdGoodsFindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnGoodsFindAppend.OnClick(Self);
  end;
end;

procedure TPM110.grdMainDelayGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1]) then HAlign := taCenter;
end;

procedure TPM110.grdMainDelayRowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
var
  i : integer;
begin
  //--GridClear(grdDetailDelay);
  SQLText := 'select * from salereserve '
           + 'where branchcode = ''' + grdMainDelay.Cells[2, NewRow] + ''' '
           + '  and pos_no = ''' + grdMainDelay.Cells[3, NewRow] + ''' '
           + '  and reservecode = ''' + grdMainDelay.Cells[4, NewRow] + ''' '
           + 'order by salereserve_index ';
  with dm1.OraQuery8, grdDetailDelay do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    Rowcount := RecordCount+1;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i]  := fieldbyname('goodsname').asstring;
      Floats[1, i] := fieldbyname('ea').ascurrency;
      Floats[2, i] := fieldbyname('sale_money').ascurrency;
      Next;
    end;
    EndUpdate;
  end;
end;

procedure TPM110.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 3..5]) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol in [2, 6, 7]) then HAlign := taCenter;
end;

procedure TPM110.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  with grdMain do begin
    if Cells[19, aRow] = '5' then Exit;

    case Ints[8, aRow] of
      1 : begin
           aFont.Color := clNavy; //--clActiveCaption;
           aFont.Style := [fsbold];
           aBrush.Color := SELECTIONCOLOR1;
          end;
      2 : begin
           aFont.Color := clMaroon;
           aFont.Style := [fsbold];
           aBrush.Color := SELECTIONCOLOR5;
          end;
      3 : begin
           aFont.Color := clNavy;
           aFont.Style := [fsbold];
           aBrush.Color := SELECTIONCOLOR1;
          end;
      4 : begin
           aFont.Color := clInactiveCaption;
           aFont.Style := [fsStrikeOut];
           aBrush.Color := SELECTIONCOLOR3;
          end;
    else  begin
           aFont.Color := clBlack;
           aFont.Style := [fsbold];
           //--aBrush.Color := SELECTIONCOLOR1;
          end;
    end;
  end;
end;

procedure TPM110.grdMainMemberGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol = 1) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 2) then HAlign := taRightJustify;
end;

procedure TPM110.grdMemberListClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMemberList do begin
    if ACol in [0, 1, 3..5] then begin
      SortSettings.Column := ACol;
      QSort;
      Row := 1;
      SetFocus;
    end;
  end;
end;

procedure TPM110.grdMemberListDblClickCell(Sender: TObject; ARow,
  ACol: Integer);
begin
  btnMemberSelect.OnClick(Self);
end;

procedure TPM110.grdMemberListGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 4..6]) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 7) then HAlign := taRightJustify;
end;

procedure TPM110.grdMemberListGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0 : AStyle := ssAlphabetic;
    1 : AStyle := ssAlphaNumeric;
    2 : AStyle := ssAlphabetic;
    3 : AStyle := ssDate;
    4 : AStyle := ssAlphabetic;
    5 : AStyle := ssAlphabetic;
    6 : AStyle := ssAlphabetic;
    7 : AStyle := ssAlphaNumeric;
  end;
end;

procedure TPM110.grdMemberListKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnMemberSelect.OnClick(Self);
  end;
end;

procedure TPM110.grdSaledeListGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 6]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 3..5]) then HAlign := taRightJustify;
end;

procedure TPM110.grdSaleListGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0..2]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3..5]) then HAlign := taRightJustify;
end;

procedure TPM110.grdSaleListRowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
var
  i : integer;
begin
  GridClear(grdSaledeList);
  SQLText := 'select * from salede '
           + 'where branchcode = ''' + grdSaleList.Cells[10, NewRow] + ''' '
           + '  and pos_no = ''' + grdSaleList.Cells[8, NewRow] + ''' '
           + '  and salecode = ''' + grdSaleList.Cells[7, NewRow] + ''' '
           + 'order by salede_index ';
  with grdSaledeList, dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount + 2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := Align_GoodsName(fieldbyname('goodsname').asstring,35);
      Floats[1,i] := fieldbyname('price').ascurrency;
      Floats[2,i] := 0;
      Floats[3,i] := fieldbyname('dc_price').ascurrency;
      Floats[4,i] := fieldbyname('ea').ascurrency;
      Floats[5,i] := fieldbyname('sale_money').ascurrency;
      if (Floats[1, i] <> 0) and (Floats[3, i] <> 0) then begin
        Floats[2,i] := 100 - (Floats[3, i] / floats[1, i] * 100);
      end;
      case fieldbyname('salediv_flag').asinteger of
        1 : Cells[6, i] := '';
        2 : Cells[6, i] := '반품';
        3 : Cells[6, i] := '임시';
        4 : Cells[6, i] := '취소';
      end;
      Cells[8, i] := fieldbyname('salediv_flag').asstring;
      Next;
    end;
    EndUpdate;
    Cells[0, RowCount-1] := '합     계';
    Floats[4,RowCount-1] := ColumnSum(4, 1, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 1, RowCount-2);
    FloatingFooter.Invalidate;
    EndUpdate;
  end;
end;

procedure TPM110.InitDataFetch;
begin
  if dm1.OraSession1.Connected = False then dm1.OraSession1.Connected := True;

  SQLText := 'select em.emp_no, em.name, em.id, em.branchcode, em.departcode, '
           + '  b.ceo, b.name as b_name, b.biz_no, b.short_addr, b.tel, '
           + '  b.pos_hd1, b.pos_hd2, b.pos_ft1, b.pos_ft2, b.pos_ft3, '
           + '  p.pos_no, p.name as posname, p.ready_money, p.print_flag, '
           + '  p.logoname, p.uni_no '
           + ' from employeemanage em, branch b, '
           + '     (select pos_no, name, ready_money, print_flag, logoname, uni_no '
           + '      from posip '
           + '      where ip = ''' + IPaddress + ''') p '
           + ' where em.work_flag in (''1'',''4'') '
           + '   and b.branchcode = em.branchcode '
           + '   and em.branchcode = substr(p.pos_no, 1, 3) '
           + '   and em.emp_no = ''' + MainForm.UserCode + ''' ';
  try
    with dm1.OraQuery7 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        posip_pos_no := fieldbyname('pos_no').asstring;
        posip_name := fieldbyname('posname').asstring;
        posip_ready_money := fieldbyname('ready_money').ascurrency;
        posip_print_flag := fieldbyname('print_flag').asinteger;
        posip_logoname := fieldbyname('logoname').asstring;
        posip_uni_no := fieldbyname('uni_no').asstring;

        //--emp_no := fieldbyname('emp_no').asstring;
        emp_name := fieldbyname('name').asstring;
        emp_id := fieldbyname('id').asstring;
        departcode := fieldbyname('departcode').asstring;
        branchcode := fieldbyname('branchcode').asstring;

        branch_name := fieldbyname('b_name').asstring;
        branch_ceo := fieldbyname('ceo').asstring;
        branch_shortaddr := fieldbyname('short_addr').asstring;
        branch_tel := fieldbyname('tel').asstring;
        branch_bizno := fieldbyname('biz_no').asstring;
        branch_hd1 := fieldbyname('pos_hd1').asstring;
        branch_hd2 := fieldbyname('pos_hd2').asstring;
        branch_ft1 := fieldbyname('pos_ft1').asstring;
        branch_ft2 := fieldbyname('pos_ft2').asstring;
        branch_ft3 := fieldbyname('pos_ft3').asstring;
      end else begin
        Application.MessageBox('사용자의 컴퓨터에 포스정보가 없습니다.' + #13 + #13 +
                               '조회는 하실 수 있으나 판매는 할 수 없습니다.', '확인', MB_OK);
        posip_pos_no := '';
        posip_name := '';
        posip_ready_money := 0;
        posip_print_flag := 0;
        posip_logoname := '';
        posip_uni_no := '';

        //--emp_no := '';
        emp_name := '';
        emp_id := '';
        departcode := '';
        branchcode := '';

        branch_name := '';
        branch_ceo := '';
        branch_shortaddr := '';
        branch_tel := '';
        branch_bizno := '';
        branch_hd1 := '';
        branch_hd2 := '';
        branch_ft1 := '';
        branch_ft2 := '';
        branch_ft3 := '';
      end;
    end;
  except
    Application.MessageBox('서버에서 예외상황이 발생하였습니다.' + #13 + #13 +
                           '전산관리자에게 문의하시기 바랍니다.', '확인', MB_OK);
  end;

  ServerTime;  //-- Pos & Server Time 동기화
  {
  //--Ready Money Check
  xToDate := FormatDateTime('yyyymmdd', Now());
  SQLText := 'select settle_date, pre_money '
           + 'from settlement '
           + 'where branchcode = ''' + branchcode + ''' '
           + '  and pos_no = ''' + posip_pos_no + ''' '
           + '  and settle_date = ''' + xToDate + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      try
        PM111.edtReadyMoney.Text := Add_Comma(FloatToStr(posip_ready_money));
        ShowModalResult := PM111.ShowModal;
      finally
        PM111.Free;
      end;
    end;
  end;
  }
  SaleDiscount := 100;
  DefaultSaleCount := 1;
  Card_No := '';
  xKeyInFlag := 'S';
  xCashInFlag := 'S';
  Timer1.Enabled := True;
  exchange_pubmoney := 0;
  credit_salemoney := 0;

  lblPosName.Caption := 'POS번호 : ' + posip_pos_no;
  lblEmpName.Caption := '담당자 : ' + emp_name;
  lblSaleDiv.Caption := '정상판매';
  lblDiscount.Caption := '(' + FloatToStr(SaleDiscount) + ' %)';
  lblMemberName.Caption := '';
  lblMemberPoint.Caption := '';
end;

procedure TPM110.N1Click(Sender: TObject);
begin
  if posip_print_flag = 1 then begin
    Application.MessageBox('프린터 사용 불가로 설정되어 있습니다.', '확인', MB_OK);
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  if dm1.OraSession1.connected = False then dm1.OraSession1.connected := True;
  //--Sync_Sale;

  JungKind := 'Part';
  //--AssignFile(PF,'LPT1');
  AssignFile(PF,'C:\NowonText.txt');
  Rewrite(PF);

  PosPrint_MSettlementHeader;
  PosPrint_MSettlement;
  PosPrint_SettlementFooter;
  CloseFile(PF);
  sBuffer := '';

  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.N2Click(Sender: TObject);
begin
  if posip_print_flag = 1 then begin
    Application.MessageBox('프린터 사용 불가로 설정되어 있습니다.', '확인', MB_OK);
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  if dm1.OraSession1.connected = False then dm1.OraSession1.connected := True;
  //--Sync_Sale;

  JungKind := 'All';
  //--AssignFile(PF,'LPT1');
  AssignFile(PF,'C:\NowonText.txt');
  Rewrite(PF);
  PosPrint_MSettlementHeader;
  PosPrint_MSettlement;
  PosPrint_SettlementFooter;
  CloseFile(PF);
  sBuffer := '';

  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.N3Click(Sender: TObject);
begin
  if posip_print_flag = 1 then begin
    Application.MessageBox('프린터 사용 불가로 설정되어 있습니다.', '확인', MB_OK);
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  if dm1.OraSession1.connected = False then dm1.OraSession1.connected := True;
  //--Sync_Sale;

  //--AssignFile(PF,'LPT1');
  AssignFile(PF,'C:\NowonText.txt');
  Rewrite(PF);
  PosPrint_TSettlement;
  CloseFile(PF);
  sBuffer := '';

  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.N5Click(Sender: TObject);
begin
  AssignFile(PF,'LPT1');
  Rewrite(PF);
  sBuffer := Chr(27) + 'p' + Chr(00);
  WriteLn(PF, sBuffer);
  CloseFile(PF);
  sBuffer := '';

  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.PosPrintReceipt;
var
  Present : string;
  i, j : integer;
  SaleQuty, Money : Extended;
  xGoodsTotalMoney, xBooksTotalMoney, xTotalMoney, xVatMoney : Extended;
begin
  Present := FormatDateTime('yyyymmddhhnnss', Now());
  xSaleDate := Present;
  Present := Copy(Present,1,4) + '-' + Copy(Present,5,2) + '-' + Copy(Present,7,2) + ' '
           + Copy(Present,9,2) + ':' + Copy(Present,11,2) + ':' + Copy(Present,13,2);
  LineCtrl := Chr(27);

  //--AssignFile(PF,'LPT1');
  AssignFile(PF,'C:\NowonTest.txt');
  Rewrite(PF);

  if (branchcode = '201') or (branchcode = '206') or (branchcode = '208') then begin
    sBuffer := Chr(27) + 'p' + Chr(00);  //--CashBox Open;
    WriteLn(PF, sBuffer);
  end;

  //--Large chr(27)+'!'+chr(41)
  //--small chr(27)+'@'

  //-- 신용카드명세서 출력
  if (xDSCKind = 'N') and (xKeyInFlag = 'S') then begin
    if not ((StrToFloat(Remove_Comma(edtCardMoney.Text)) = 0)) then begin
      sBuffer := '';
      sBuffer := '   상    호 : ' + branch_name;
      WriteLn(PF, sBuffer);
      sBuffer := '   대 표 자 : ' + branch_ceo;
      WriteLn(PF, sBuffer);
      sBuffer := '   전화번호 : '+ branch_tel;
      WriteLn(PF, sBuffer);
      sBuffer := '   주    소 : '+  branch_shortaddr;
      WriteLn(PF, sBuffer);
      sBuffer := '   사업번호 : ' + copy(branch_bizno,1,3)+'-'+copy(branch_bizno,4,2)+'-'+copy(branch_bizno,6,5);
      WriteLn(PF, sBuffer);

      WriteLn(PF, LineCtrl);

      sBuffer := posip_pos_no + '  ';
      sBuffer := sBuffer + '담당자:' + trim(emp_name);
      for i := 1 to 7 - Length((emp_name)) do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + Present;
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 40 do sBuffer := sBuffer + '-';
      WriteLn(PF, sBuffer);
      sBuffer := '         [ 신 용 구 매 전 표 ]';
      WriteLn(PF, sBuffer);
      sBuffer := '';
      for i := 1 to 40 do sBuffer := sBuffer + '-';
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 1 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '단말기번호 : ';
      sBuffer := sBuffer + xTerminal;
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 3 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '거래일자 : ';
      sBuffer := sBuffer + Copy(xSaleDate,3,2) + '.';
      sBuffer := sBuffer + Copy(xSaleDate,5,2) + '.';
      sBuffer := sBuffer + Copy(xSaleDate,7,2) + ' ';
      sBuffer := sBuffer + Copy(xSaleDate,9,2) +':';
      sBuffer := sBuffer + Copy(xSaleDate,11,2) +':';
      sBuffer := sBuffer + Copy(xSaleDate,13,2);
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 3 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '카드번호 : ';
      sBuffer := sBuffer + Copy(xCardNo,1,4) + '-';
      sBuffer := sBuffer + Copy(xCardNo,5,4) + '-';
      sBuffer := sBuffer + Copy(xCardNo,9,4) + '-';
      sBuffer := sBuffer + Copy(xCardNo,13,4) + ' (';
      sBuffer := sBuffer + Copy(xCardNo,18,2) + '/';
      sBuffer := sBuffer + Copy(xCardNo,20,2) + ')';
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 3 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '카 드 명 : ';
      sBuffer := sBuffer + Trim(xCardName);
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 1 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '가맹점번호 : ';
      sBuffer := sBuffer + xStoreNo;
      WriteLn(PF, sBuffer);

      sBuffer := '';
      if SaleOrRepay_Flag = 1 then begin
        for i := 1 to 3 do sBuffer := sBuffer + ' ';
        sBuffer := sBuffer + '승인번호 : ';
      end else begin
        for i := 1 to 1 do sBuffer := sBuffer + ' ';
        sBuffer := sBuffer + '원승인번호 : ';
      end;
      sBuffer := sBuffer + xAcceptNo;
      WriteLn(PF, sBuffer);

      sBuffer := '';
      if SaleOrRepay_Flag = 1 then begin
        for i := 1 to 3 do sBuffer := sBuffer + ' ';
        sBuffer := sBuffer + '승인일자 : ';
      end else begin
        for i := 1 to 1 do sBuffer := sBuffer + ' ';
        sBuffer := sBuffer + '원승인일자 : ';
      end;
      sBuffer := sBuffer + Copy(xAcceptDate,1,2)+'.'+Copy(xAcceptDate,3,2)+'.'+Copy(xAcceptDate,5,2);
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 3 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '매입처명 : ';
      sBuffer := sBuffer + xInputCode + ' ' + Trim(xInputName);
      if Trim(xNotice) <> '' then sBuffer := sBuffer + ' (' + Trim(xNotice) + ')';
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 3 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '거래금액 : ';
      if SaleOrRepay_Flag = 1 then begin
        sBuffer := sBuffer + edtCardMoney.Text + '원';
      end else begin
        sBuffer := sBuffer + '-' + edtCardMoney.Text + '원';
      end;

      //--과세, 부가세 표기

      if xPayTerm = '00' then begin
        sBuffer := sBuffer + '  (일시불)';
      end else begin
        sBuffer := sBuffer + '  (' + xPayTerm + '개월)';
      end;
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 3 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '전표번호 : ';
      sBuffer := sBuffer + Trim(xPrintNo);
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 3 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '승인결과 : ';
      if SaleOrRepay_Flag = 1 then begin
        sBuffer := sBuffer + '승인';
      end else begin
        sBuffer := sBuffer + '취소승인';
      end;
      WriteLn(PF, sBuffer);

      WriteLn(PF, LineCtrl);

      sBuffer := '';
      for i := 1 to 10 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '----- 서    명 -----';
      WriteLn(PF, sBuffer);

      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);

      sBuffer := '';
      for i := 1 to 40 do sBuffer := sBuffer + '-';
      WriteLn(PF, sBuffer);

      WriteLn(PF, LineCtrl);

      sBuffer := '';
      for i := 1 to 6 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '*';
      for i := 1 to 12 do sBuffer := sBuffer + ' ' + Copy(Receipt_No,i,1);
      sBuffer := sBuffer + ' *';
      WriteLn(PF, sBuffer);

      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);

      sBuffer := Chr(27) + 'i';  //--Cutting
      WriteLn(PF, sBuffer);
    end;
  end;

  //--영수증 출력
  sBuffer := '';
  for i := 1 to (40 - Length(branch_name)) div 2 do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + branch_name;
  WriteLn(PF, sBuffer);

  sBuffer := copy(branch_bizno,1,3)+'-'+copy(branch_bizno,4,2)+'-'+copy(branch_bizno,6,5);
  for i := 1 to 22 - Length(branch_ceo) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + '  ' + branch_ceo;
  WriteLn(PF, sBuffer);

  sBuffer := Trim(branch_shortaddr);
  for i := 1 to 30 - (Length(Trim(branch_shortaddr))+Length(Trim(branch_tel))) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + 'TEL.'+ Trim(branch_tel);
  WriteLn(PF, sBuffer);

  if (branch_hd1 <> '') or (branch_hd2 <> '') then begin
    WriteLn(PF, LineCtrl);
    if branch_hd1 <> '' then WriteLn(PF, branch_hd1);
    if branch_hd2 <> '' then WriteLn(PF, branch_hd2);
  end;

  WriteLn(PF, LineCtrl);
  sBuffer := posip_pos_no + ' ';
  sBuffer := sBuffer + '담당자:' + trim(emp_name);
  for i := 1 to 5 - Length((emp_name)) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + Present;
  WriteLn(PF, sBuffer);

  sBuffer := '';
  for i := 1 to 40 do sBuffer := sBuffer + '=';
  WriteLn(PF, sBuffer);
  sBuffer := '  상 품 명  |  판매가 |수량|  금    액';
  WriteLn(PF, sBuffer);
  sBuffer := '';
  for i := 1 to 40 do sBuffer := sBuffer + '-';
  WriteLn(PF, sBuffer);

  SaleQuty := 0;
  xGoodsTotalMoney := 0;
  xBooksTotalMoney := 0;
  with grdMain do begin
    for i := 1 to RowCount-1 do begin
      if Ints[8, i] = 4 then Continue;
      sBuffer := Copy(Parsing_goodsname(Cells[0,i]),1,40);
      if Cells[6, i] = '*' then sBuffer := '#' + sBuffer;
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for j := 1 to 12 - Length(Cells[1, i]) do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + Cells[1, i] + ' ';
      for j := 1 to 9 - Length(Cells[3, i]) do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + Cells[3, i] + ' ';
      for j := 1 to 4 - Length(Cells[4, i]) do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + Cells[4, i] + ' ';
      for j := 1 to 12 - Length(Add_Comma(FloatToStr(Floats[5, i]))) do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + Add_Comma(FloatToStr(Floats[5, i]));
      WriteLn(PF, sBuffer);
      SaleQuty := SaleQuty + Floats[4, i];
      if Cells[6, i] = '*' then begin
        xGoodsTotalMoney := xGoodsTotalMoney + Floats[5, i];
      end else begin
        xBooksTotalMoney := xBooksTotalMoney + Floats[5, i];
      end;
    end;
  end;
  sBuffer := '';
  for i := 1 to 40 do sBuffer := sBuffer + '=';
  WriteLn(PF, sBuffer);

  sBuffer := '     (# 표시상품은 과세 품목입니다)     ';
  WriteLn(PF, sBuffer);

  if SaleOrRepay_Flag = 1 then begin
    sBuffer := '';
    for i := 1 to 11 do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + '합    계: ';
    for i := 1 to 4 - Length(CurrToStr(SaleQuty)) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + CurrToStr(SaleQuty);
    for i := 1 to 12 - Length(edtTotalSale.Text) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + edtTotalSale.Text + ' 원';
    WriteLn(PF, sBuffer);
  end else begin
    sBuffer := '';
    for i := 1 to 11 do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + '환불금액: ';
    for i := 1 to 16 - Length(edtTotalSale.Text) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + edtTotalSale.Text + ' 원';
    WriteLn(PF, sBuffer);
  end;

  if xGoodsTotalMoney > 0 then begin
    xTotalMoney := Round(xGoodsTotalMoney / 1.1);
    xVatMoney := xGoodsTotalMoney - xTotalMoney;

    sBuffer := '';
    for i := 1 to 11 do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + '  과세액: ';
    for i := 1 to 4 do sBuffer := sBuffer + ' ';
    for i := 1 to 12 - Length(Add_Comma(FloatToStr(xTotalMoney))) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + Add_Comma(FloatToStr(xTotalMoney)) + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '';
    for i := 1 to 11 do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + '  부가세: ';
    for i := 1 to 4 do sBuffer := sBuffer + ' ';
    for i := 1 to 12 - Length(Add_Comma(FloatToStr(xVatMoney))) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + Add_Comma(FloatToStr(xVatMoney)) + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '';
    for i := 1 to 11 do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + '  면세세: ';
    for i := 1 to 4 do sBuffer := sBuffer + ' ';
    for i := 1 to 12 - Length(Add_Comma(FloatToStr(xBooksTotalMoney))) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + Add_Comma(FloatToStr(xBooksTotalMoney)) + ' 원';
    WriteLn(PF, sBuffer);
  end;

  sBuffer := '';
  for i := 1 to 40 do sBuffer := sBuffer + '=';
  WriteLn(PF, sBuffer);

  if StrToFloat(Remove_Comma(edtCashMoney.Text)) <> 0 then begin
    sBuffer := '';
    for i := 1 to 11 do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + '현    금: ';
    for i := 1 to 16 - Length(edtCashMoney.Text) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + edtCashMoney.Text + ' 원';
    WriteLn(PF, sBuffer);
  end;
  if StrToFloat(Remove_Comma(edtCardMoney.Text)) <> 0 then begin
    sBuffer := '';
    for i := 1 to 11 do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + '카    드: ';
    for i := 1 to 16 - Length(edtCardMoney.Text) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + edtCardMoney.Text + ' 원';
    WriteLn(PF, sBuffer);
  end;
  if StrToFloat(Remove_Comma(edtCouponMoney.Text)) <> 0 then begin
    sBuffer := '';
    for i := 1 to 11 do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + '상 품 권: ';
    for i := 1 to 16 - Length(edtCouponMoney.Text) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + edtCouponMoney.Text + ' 원';
    WriteLn(PF, sBuffer);
  end;
  if StrToFloat(Remove_Comma(edtExchangeMoney.Text)) <> 0 then begin
    sBuffer := '';
    for i := 1 to 11 do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + '교 환 권: ';
    for i := 1 to 16 - Length(edtExchangeMoney.Text) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + edtExchangeMoney.Text + ' 원';
    WriteLn(PF, sBuffer);
  end;
  if StrToFloat(Remove_Comma(edtMileageMoney.Text)) <> 0 then begin
    sBuffer := '';
    for i := 1 to 9 do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + '적립금사용: ';
    for i := 1 to 16 - Length(edtMileageMoney.Text) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + edtMileageMoney.Text + ' 원';
    WriteLn(PF, sBuffer);
  end;
  if StrToFloat(Remove_Comma(edtPriceDiscount.Text)) <> 0 then begin
    sBuffer := '';
    for i := 1 to 11 do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + '할인금액: ';
    for i := 1 to 16 - Length(edtPriceDiscount.Text) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + edtPriceDiscount.Text + ' 원';
    WriteLn(PF, sBuffer);
  end;

  if SaleOrRepay_Flag = 1 then begin
    if Credit_SaleMoney <> 0 then begin
      sBuffer := '';
      for i := 1 to 11 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '외상판매: ';
      for i := 1 to 16 - Length(Add_Comma(FloatToStr(Credit_SaleMoney))) do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + Add_Comma(FloatToStr(Credit_SaleMoney)) + ' 원';
      WriteLn(PF, sBuffer);
    end;

    if (StrToFloat(Remove_Comma(edtChangeMoney.Text)) <> 0) or (StrToFloat(Remove_Comma(edtExchangePubMoney.Text)) <> 0) then begin
      sBuffer := '';
      for i := 1 to 40 do sBuffer := sBuffer + '=';
      WriteLn(PF, sBuffer);
    end;

    if StrToFloat(Remove_Comma(edtChangeMoney.Text)) <> 0 then begin
      sBuffer := '';
      for i := 1 to 11 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '거스름돈: ';
      for i := 1 to 16 - Length(edtChangeMoney.Text) do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + edtChangeMoney.Text + ' 원';
      WriteLn(PF, sBuffer);
    end;

    if StrToFloat(Remove_Comma(edtExchangePubMoney.Text)) <> 0 then begin
      sBuffer := '';
      for i := 1 to 4 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '교환권 발행금액: ';
      for i := 1 to 16 - Length(edtExchangePubMoney.Text) do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + edtExchangePubMoney.Text + ' 원';
      WriteLn(PF, sBuffer);
    end;
  end;

  if SaleOrRepay_Flag = 1 then begin
    Money := StrToFloat(Remove_Comma(edtCashMoney.Text))
           + StrToFloat(Remove_Comma(edtCouponMoney.Text))
           - StrToFloat(Remove_Comma(edtChangeMoney.Text));
  end else begin
    Money := StrToFloat(Remove_Comma(edtCashMoney.Text))
           + StrToFloat(Remove_Comma(edtCouponMoney.Text));
  end;

  if xCashInFlag = 'S' then begin  //--Cash Receipt Accept
    Money := StrToFloat(Remove_Comma(edtCashMoney.Text))
           + StrToFloat(Remove_Comma(edtCouponMoney.Text))
           - StrToFloat(Remove_Comma(edtChangeMoney.Text))
           - StrToFloat(Remove_Comma(edtExchangePubMoney.Text));
    if Money >= 1 then begin
      sBuffer := '';
      for i := 1 to 40 do sBuffer := sBuffer + '=';
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 5 do sBuffer := sBuffer + ' ';
      if SaleOrRepay_Flag = 1 then begin
        if xDivFlag = '01' then begin
          sBuffer := sBuffer + '거래유형 :  현금(지출증빙)';
        end else begin
          sBuffer := sBuffer + '거래유형 :  현금(소득공제)';
        end;
      end else begin
        if xDivFlag = '01' then begin
          sBuffer := sBuffer + '거래유형 :  현금(지출증빙) 취소';
        end else begin
          sBuffer := sBuffer + '거래유형 :  현금(소득공제) 취소';
        end;
      end;
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 5 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '인식번호 :  ';
      if Length(Trim(xCardNoCash)) = 37 then begin
        sBuffer := sBuffer + Copy(xCardNoCash,1,4) + '-';
        sBuffer := sBuffer + Copy(xCardNoCash,5,4) + '-';
        sBuffer := sBuffer + Copy(xCardNoCash,9,4) + '-';
        sBuffer := sBuffer + '****';
      end else if Length(Trim(xCardNoCash)) = 21 then begin
        sBuffer := sBuffer + Copy(xCardNoCash,1,4) + '-';
        sBuffer := sBuffer + Copy(xCardNoCash,5,4) + '-';
        sBuffer := sBuffer + Copy(xCardNoCash,9,4) + '-';
        sBuffer := sBuffer + '****';
      end else if Length(Trim(xCardNoCash)) = 19 then begin
        sBuffer := sBuffer + Copy(xCardNoCash,1,4) + '-';
        sBuffer := sBuffer + Copy(xCardNoCash,5,4) + '-';
        sBuffer := sBuffer + Copy(xCardNoCash,9,4) + '-';
        sBuffer := sBuffer + '******';
      end else if Length(Trim(xCardNoCash)) = 11 then begin
        sBuffer := sBuffer + Copy(xCardNoCash,1,3);
        sBuffer := sBuffer + Copy(xCardNoCash,4,4);
        sBuffer := sBuffer + '****';
      end else if Length(Trim(xCardNoCash)) = 10 then begin
        sBuffer := sBuffer + Copy(xCardNoCash,1,3);
        sBuffer := sBuffer + Copy(xCardNoCash,4,3);
        sBuffer := sBuffer + '****';
      end else begin
        sBuffer := sBuffer + Copy(xCardNoCash,1,7);
        sBuffer := sBuffer + '******';
      end;
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 5 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '승인일자 :  ';
      sBuffer := sBuffer + Copy(xAcceptDate,1,2)+'.'+Copy(xAcceptDate,3,2)+'.'+Copy(xAcceptDate,5,2);
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 5 do sBuffer := sBuffer + ' ';
      if SaleOrRepay_Flag = 1 then begin
        sBuffer := sBuffer + '승인번호 :  ';
      end else begin
        sBuffer := sBuffer + '원승인번호 :  ';
      end;
      sBuffer := sBuffer + xAcceptNoCash;
      WriteLn(PF, sBuffer);

      if SaleOrRepay_Flag = 1 then begin
        //--
      end else begin
        sBuffer := '';
        for i := 1 to 5 do sBuffer := sBuffer + ' ';
        sBuffer := sBuffer + '취소사유 :  ';
        if Trim(xReasonType) = '1' then begin
          sBuffer := sBuffer + '1.거래 취소';
        end else if Trim(xReasonType) = '2' then begin
          sBuffer := sBuffer + '2.오류 승인';
        end else if Trim(xReasonType) = '3' then begin
          sBuffer := sBuffer + '3.기타';
        end else begin
          sBuffer := sBuffer + ' ';
        end;
        WriteLn(PF, sBuffer);
      end;

      sBuffer := '';
      for i := 1 to 5 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + 'T.126      http://현금영수증.kr';
      WriteLn(PF, sBuffer);
    end;
  end;

  if xKeyInFlag = 'S' then begin    //--Credit Card Accept
    if StrToFloat(Remove_Comma(edtCardMoney.Text)) <> 0 then begin
      sBuffer := '';
      for i := 1 to 40 do sBuffer := sBuffer + '=';
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 5 do sBuffer := sBuffer + ' ';
      if SaleOrRepay_Flag = 1 then begin
        sBuffer := sBuffer + '거래유형 :  신용구매';
      end else begin
        sBuffer := sBuffer + '거래유형 :  신용구매취소';
      end;
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 5 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '카드번호 :  ';
      sBuffer := sBuffer + Copy(xCardNo,1,4) + '-';
      sBuffer := sBuffer + Copy(xCardNo,5,4) + '-';
      sBuffer := sBuffer + Copy(xCardNo,9,4) + '-';
      sBuffer := sBuffer + '****';
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 5 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '카드종류 :  ';
      sBuffer := sBuffer + Trim(xCardName);
      WriteLn(PF, sBuffer);

      if SaleOrRepay_Flag = 1 then begin
        //--
      end else begin
        sBuffer := '';
        for i := 1 to 5 do sBuffer := sBuffer + ' ';
        sBuffer := sBuffer + '거래일자 :  ';
        sBuffer := sBuffer + Copy(xSaleDate,3,2)+'.'+Copy(xSaleDate,5,2)+'.'+Copy(xSaleDate,7,2);
        WriteLn(PF, sBuffer);
      end;

      sBuffer := '';
      for i := 1 to 5 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '거래구분 :  ';
      if xPayTerm = '00' then begin
        sBuffer := sBuffer + '일시불';
      end else begin
        sBuffer := sBuffer + xPayTerm + '개월';
      end;
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 5 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '승인일자 :  ';
      sBuffer := sBuffer + Copy(xAcceptDate,1,2)+'.'+Copy(xAcceptDate,3,2)+'.'+Copy(xAcceptDate,5,2);
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 5 do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + '승인번호 :  ';
      sBuffer := sBuffer + xAcceptNo;
      WriteLn(PF, sBuffer);

      sBuffer := '';
      for i := 1 to 5 do sBuffer := sBuffer + ' ';
      if SaleOrRepay_Flag = 1 then begin
        sBuffer := sBuffer + '청구금액 :  ';
      end else begin
        sBuffer := sBuffer + '취소금액 :  ';
      end;
      sBuffer := sBuffer + edtCardMoney.Text + '원';
      WriteLn(PF, sBuffer);
    end;
  end;

  if Length(mem_no) = 11 then begin  //--point
    sBuffer := '';
    for i := 1 to 40 do sBuffer := sBuffer + '=';
    WriteLn(PF, sBuffer);
    sBuffer := '';
    sBuffer := sBuffer + '회원성명: ' + trim(mem_name);

    for i := length(sBuffer) to 18 do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + '회원번호: ' + trim(mem_no);
    WriteLn(PF, sBuffer);

    sBuffer := '';
    sBuffer := sBuffer + '누적적립:';
    for i := 1 to 8 - Length(edtUseMileage.Text) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + edtUseMileage.Text + '점  ';

    sBuffer := sBuffer + '금회적립:';
    if SaleOrRepay_Flag = 1 then begin
      for i := 1 to 8 - Length(edtTodayMileage.Text) do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + edtTodayMileage.Text + '점';
    end else begin
      Money := (-1) * StrToFloat(Remove_Comma(edtTodayMileage.Text));
      for i := 1 to 8 - Length(Add_Comma(FloatToStr(Money))) do sBuffer := sBuffer + ' ';
      sBuffer := sBuffer + Add_Comma(FloatToStr(Money)) + '점';
    end;
    WriteLn(PF, sBuffer);


    sBuffer := '';
    sBuffer := sBuffer + '적립사용:';
    for i := 1 to 8 - Length(edtMileageMoney.Text) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + edtMileageMoney.Text + '점  ';

    sBuffer := sBuffer + '최종적립:';
    if SaleOrRepay_Flag = 1 then begin
      Money := StrToFloat(Remove_Comma(edtUseMileage.Text))
             + StrToFloat(Remove_Comma(edtTodayMileage.Text))
             - StrToFloat(Remove_Comma(edtMileageMoney.Text));
    end else begin
      Money := StrToFloat(Remove_Comma(edtUseMileage.Text))
             - StrToFloat(Remove_Comma(edtTodayMileage.Text))
             + StrToFloat(Remove_Comma(edtMileageMoney.Text));
    end;
    for i := 1 to 8 - Length(Add_Comma(FloatToStr(Money))) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + Add_Comma(FloatToStr(Money)) + '점';
    WriteLn(PF, sBuffer);
  end;

  WriteLn(PF, LineCtrl);

  sBuffer := '';
  for i := 1 to 6 do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + '*';
  for i := 1 to 12 do sBuffer := sBuffer + ' ' + Copy(Receipt_No,i,1);
  sBuffer := sBuffer + ' *';
  WriteLn(PF, sBuffer);

  if (branch_ft1 <> '') or (branch_ft2 <> '') or (branch_ft3 <> '') then begin
    WriteLn(PF, LineCtrl);
    if branch_ft1 <> '' then WriteLn(PF, branch_ft1);
    if branch_ft2 <> '' then WriteLn(PF, branch_ft2);
    if branch_ft3 <> '' then WriteLn(PF, branch_ft3);
  end;
  WriteLn(PF, LineCtrl);
  WriteLn(PF, LineCtrl);
  WriteLn(PF, LineCtrl);
  WriteLn(PF, LineCtrl);
  WriteLn(PF, LineCtrl);
  WriteLn(PF, LineCtrl);

  sBuffer := Chr(27) + 'i';
  WriteLn(PF, sBuffer);

  //--교환권발행 출력
  if SaleOrRepay_Flag = 1 then begin
    if StrToFloat(Remove_Comma(edtExchangePubMoney.Text)) <> 0 then begin
      sBuffer := '';
      for i := 1 to 13 do sBuffer := sBuffer + '=';
      sBuffer := sBuffer + '< 교  환  권 >';
      for i := 1 to 13 do sBuffer := sBuffer + '=';
      WriteLn(PF, sBuffer);
      WriteLn(PF, LineCtrl);
      sBuffer := '       일  자 : ';
      sBuffer := sBuffer + copy(Present,1,4) + '년 ' + copy(Present,6,2) + '월 ' + copy(Present,9,2) + '일';
      WriteLn(PF, sBuffer);
      WriteLn(PF, LineCtrl);
      sBuffer := '       일  금 : ';
      sBuffer := sBuffer + edtExchangePubMoney.Text + ' 원정';
      WriteLn(PF, sBuffer);
      WriteLn(PF, LineCtrl);
      sBuffer := '금액에 해당하는 도서로 교환해 드립니다.';
      WriteLn(PF, sBuffer);
      WriteLn(PF, LineCtrl);
      sBuffer := '';
      for i := 1 to 13 do sBuffer := sBuffer + ' ';
      if (branchcode = '201') or (branchcode = '206') or (branchcode = '208') then begin
        sBuffer := sBuffer + '(주)노원문고';
      end else if branchcode = '202' then begin
        sBuffer := sBuffer + '(주)연신내문고';
      end else if branchcode = '210' then begin
        sBuffer := sBuffer + '(주)펜피아';
      end;
      WriteLn(PF, sBuffer);

      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);

      sBuffer := Chr(27) + 'i';
      WriteLn(PF, sBuffer);
    end;
  end else begin
    if StrToFloat(Remove_Comma(edtExchangeMoney.Text)) <> 0 then begin
      sBuffer := '';
      for i := 1 to 13 do sBuffer := sBuffer + '=';
      sBuffer := sBuffer + '< 교  환  권 >';
      for i := 1 to 13 do sBuffer := sBuffer + '=';
      WriteLn(PF, sBuffer);
      WriteLn(PF, LineCtrl);
      sBuffer := '       일  자 : ';
      sBuffer := sBuffer + copy(Present,1,4) + '년 ' + copy(Present,6,2) + '월 ' + copy(Present,9,2) + '일';
      WriteLn(PF, sBuffer);
      WriteLn(PF, LineCtrl);
      sBuffer := '       일  금 : ';
      sBuffer := sBuffer + edtExchangeMoney.Text + ' 원정';
      WriteLn(PF, sBuffer);
      WriteLn(PF, LineCtrl);
      sBuffer := '금액에 해당하는 도서로 교환해 드립니다.';
      WriteLn(PF, sBuffer);
      WriteLn(PF, LineCtrl);
      sBuffer := '';
      for i := 1 to 13 do sBuffer := sBuffer + ' ';
      if (branchcode = '201') or (branchcode = '206') or (branchcode = '208') then begin
        sBuffer := sBuffer + '(주)노원문고';
      end else if branchcode = '202' then begin
        sBuffer := sBuffer + '(주)연신내문고';
      end else if branchcode = '210' then begin
        sBuffer := sBuffer + '(주)펜피아';
      end;
      WriteLn(PF, sBuffer);

      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);
      WriteLn(PF, LineCtrl);

      sBuffer := Chr(27) + 'i';
      WriteLn(PF, sBuffer);
    end;
  end;

  CloseFile(PF);
  sBuffer := '';
end;

procedure TPM110.PosPrint_MSettlement;
var
  i : integer;
  linectrl, money, count : string;
begin
  presenttime := FormatDateTime('yyyymmddhhnnss', Now());
  linectrl := Chr(27);

  SQLText := 'select min(sale_time) as min_time, max(sale_time) max_time, '
           + '  sum(sale_money) as sale_money, sum(dc_money) as dc_money, '
           + '  sum(sale_money - dc_money) as discount_money, '
           + '  count(decode(cash_money,0,null,cash_money)) as cash_count, '
           + '  sum(cash_money - return_money - cash_repay) as cash_money, '
           + '  count(decode(card_money,0,null,card_money)) as card_count, '
           + '  sum(card_money - card_repay) as card_money, '
           + '  count(decode(coupon_money,0,null,coupon_money)) as coupon_count, '
           + '  sum(coupon_money - coupon_repay) as coupon_money, '
           + '  count(decode(exchange_money,0,null,exchange_money)) as exchange_count, '
           + '  sum(exchange_money - exchange_repay) as exchange_exchange, '
           + '  sum(exchange_money) as exchange_money, '
           + '  sum(exchange_repay) as exchange_repay, '
           + '  count(decode(mileage_money,0,null,mileage_money)) as mileage_count, '
           + '  sum(mileage_money - mileage_repay) as mileage_mileage, '
           + '  sum(mileage_money) as mileage_money, '
           + '  sum(mileage_repay) as mileage_repay, '
           + '  count(decode(credit_money,0,null,credit_money)) as credit_count, '
           + '  sum(credit_money) as credit_money '
           + 'from sale '
           + 'where branchcode = ''' + branchcode + ''' '
           + '  and sale_date = ''' + copy(presenttime, 1, 8) + ''' '
           + '  and cancel_flag = ''0'' ';
  if JungKind = 'Part' then begin
    SQLText := SQLText
           + '  and pos_no = ''' + posip_pos_no + ''' ';
  end;

  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;

    sBuffer := '';
    for i := 1 to 40 do sBuffer := sBuffer + '=';
    WriteLn(PF, sBuffer);

    sBuffer := '항      목';
    for i := 1 to 18 do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + '금        액';
    WriteLn(PF, sBuffer);
    sBuffer := '';
    for i := 1 to 40 do sBuffer := sBuffer + '=';
    WriteLn(PF, sBuffer);

    sBuffer := '매출금액: ';
    money := add_comma(fieldbyname('sale_money').asstring);
    for i := 1 to 27 - Length(money)do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '할인금액: ';
    money := add_comma(fieldbyname('discount_money').asstring);
    for i := 1 to 27 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '실매출액: ';
    money := add_comma(fieldbyname('dc_money').asstring);
    for i := 1 to 27 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '';
    for i := 1 to 12 do sBuffer := sBuffer + '-';
    sBuffer := sBuffer + '대  체  현  황';
    for i := 1 to 36 - Length(sBuffer) do sBuffer := sBuffer + '-';
    WriteLn(PF, sBuffer);

    sBuffer := '신용카드: ';
    count := add_comma(fieldbyname('card_count').asstring);
    for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + count + ' 건';
    for i := 1 to 6 do sBuffer := sBuffer + ' ';
    money := add_comma(fieldbyname('card_money').asstring);
    for i := 1 to 12 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '상 품 권: ';
    count := add_comma(fieldbyname('coupon_count').asstring);
    for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + count + ' 건';
    for i := 1 to 6 do sBuffer := sBuffer + ' ';
    money := add_comma(fieldbyname('coupon_money').asstring);
    for i := 1 to 12 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '교 환 권: ';
    count := add_comma(fieldbyname('exchange_count').asstring);
    for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + count + ' 건';
    for i := 1 to 6 do sBuffer := sBuffer + ' ';
    money := add_comma(fieldbyname('exchange_exchange').asstring);
    for i := 1 to 12 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);
    sBuffer := '    회수: ';
    money := add_comma(fieldbyname('exchange_money').asstring);
    for i := 1 to 17 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);
    sBuffer := '    발행: ';
    money := add_comma(fieldbyname('exchange_repay').asstring);
    for i := 1 to 17 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '적 립 금: ';
    count := add_comma(fieldbyname('mileage_count').asstring);
    for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + count + ' 건';
    for i := 1 to 6 do sBuffer := sBuffer + ' ';
    money := add_comma(fieldbyname('mileage_mileage').asstring);
    for i := 1 to 12 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);
    sBuffer := '    회수: ';
    money := add_comma(fieldbyname('mileage_money').asstring);
    for i := 1 to 17 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);
    sBuffer := '    발행: ';
    money := add_comma(fieldbyname('mileage_repay').asstring);
    for i := 1 to 17 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '외상매출: ';
    count := add_comma(fieldbyname('credit_count').asstring);
    for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + count + ' 건';
    for i := 1 to 6 do sBuffer := sBuffer + ' ';
    money := add_comma(fieldbyname('credit_money').asstring);
    for i := 1 to 12 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '';
    for i := 1 to 40 do sBuffer := sBuffer + '-';
    WriteLn(PF, sBuffer);

    sBuffer := '대 체 계: ';
    money := add_comma(floattostr(fieldbyname('card_money').ascurrency
                                + fieldbyname('coupon_money').ascurrency
                                + fieldbyname('exchange_exchange').ascurrency
                                + fieldbyname('mileage_mileage').ascurrency
                                + fieldbyname('credit_money').ascurrency));
    for i := 1 to 27 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '';
    for i := 1 to 12 do sBuffer := sBuffer + '-';
    sBuffer := sBuffer + '현  금  현  황';
    for i := 1 to 36 - Length(sBuffer) do sBuffer := sBuffer + '-';
    WriteLn(PF, sBuffer);

    sBuffer := '현금매출: ';
    money := add_comma(fieldbyname('cash_money').asstring);
    for i := 1 to 27 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '외상수금: ';
    //--money := add_comma(fieldbyname('credit_inbankmoney').asstring);
    money := '';
    for i := 1 to 27 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '';
    for i := 1 to 40 do sBuffer := sBuffer + '-';
    WriteLn(PF, sBuffer);

    sBuffer := '현 금 계: ';
    money := add_comma(floattostr(fieldbyname('cash_money').ascurrency));
    for i := 1 to 27 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '';
    for i := 1 to 40 do sBuffer := sBuffer + '-';
    WriteLn(PF, sBuffer);

    SQLText := 'select sum(pre_money) as pre_money, sum(minbank_money) as minbank_money '
             + 'from settlement '
             + 'where branchcode = ''' + branchcode + ''' '
             + '  and settle_date = ''' + copy(presenttime, 1, 8) + ''' ';
    if JungKind = 'Part' then begin
      SQLText := SQLText
             + '  and pos_no = ''' + posip_pos_no + ''' ';
    end;
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
    end;

    sBuffer := '준 비 금: ';
    money := add_comma(dm1.OraQuery8.fieldbyname('pre_money').asstring);
    for i := 1 to 27 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '중간입금: ';
    money := add_comma(dm1.OraQuery8.fieldbyname('minbank_money').asstring);
    for i := 1 to 27 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '';
    for i := 1 to 40 do sBuffer := sBuffer + '-';
    WriteLn(PF, sBuffer);

    sBuffer := '현금잔액: ';
    money := add_comma(floattostr(fieldbyname('cash_money').ascurrency
                                + dm1.OraQuery8.fieldbyname('pre_money').ascurrency
                                - dm1.OraQuery8.fieldbyname('minbank_money').ascurrency));
    for i := 1 to 27 - Length(money) do sBuffer := sBuffer + ' ';
    sBuffer := sBuffer + money + ' 원';
    WriteLn(PF, sBuffer);

    sBuffer := '';
    for i := 1 to 40 do sBuffer := sBuffer + '=';
    WriteLn(PF, sBuffer);
  end;
end;

procedure TPM110.PosPrint_MSettlementHeader;
begin
  presenttime := FormatDateTime('yyyymmddhhnnss', Now());
  presenttime := copy(presenttime,1,4) + '-' + copy(presenttime,5,2) + '-' + copy(presenttime,7,2) + ' '
               + copy(presenttime,9,2) + ':' + copy(presenttime,11,2) + ':' + copy(presenttime,13,2);
  linectrl := Chr(27);

  sBuffer := '***********매장별 정산점검 현황*********';
  WriteLn(PF, sBuffer);

  if JungKind = 'All' then begin
    sBuffer := 'POS:' + copy(posip_pos_no,1,3) + '  ';
    sBuffer := sBuffer + '  담당:전체   ';
  end else begin
    sBuffer := 'POS:' + posip_pos_no + ' ';
    sBuffer := sBuffer + '담당:' + trim(emp_name) + '   ';
  end;
  sBuffer := sBuffer + presenttime;
  WriteLn(PF, sBuffer);
end;

procedure TPM110.PosPrint_SettlementFooter;
var
  linectrl : string;
begin
  linectrl := Chr(27);

  WriteLn(PF, LineCtrl);
  WriteLn(PF, LineCtrl);
  WriteLn(PF, LineCtrl);
  WriteLn(PF, LineCtrl);
  WriteLn(PF, LineCtrl);
  WriteLn(PF, LineCtrl);

  sBuffer := Chr(27) + 'i';
  WriteLn(PF, sBuffer);
end;

procedure TPM110.PosPrint_TSettlement;
var
  i : integer;
  linectrl, presenttime, money, count : string;
  moneysum, countsum : extended;
begin
  presenttime := FormatDateTime('yyyymmddhhnnss', Now());
  linectrl := Chr(27);

  SQLText := 'select '
           + '  decode(substr(sale_time, 1, 2), ''00'''
           + ', substr(sale_time,1,2),''01'''
           + ', substr(sale_time,1,2),''02'''
           + ', substr(sale_time,1,2),''03'''
           + ', substr(sale_time,1,2),''04'''
           + ', substr(sale_time,1,2),''05'''
           + ', substr(sale_time,1,2),''06'''
           + ', substr(sale_time,1,2),''07'''
           + ', substr(sale_time,1,2),''08'''
           + ', substr(sale_time,1,2),''09'''
           + ', substr(sale_time,1,2),''10'''
           + ', substr(sale_time,1,2),''11'''
           + ', substr(sale_time,1,2),''12'''
           + ', substr(sale_time,1,2),''13'''
           + ', substr(sale_time,1,2),''14'''
           + ', substr(sale_time,1,2),''15'''
           + ', substr(sale_time,1,2),''16'''
           + ', substr(sale_time,1,2),''17'''
           + ', substr(sale_time,1,2),''18'''
           + ', substr(sale_time,1,2),''19'''
           + ', substr(sale_time,1,2),''20'''
           + ', substr(sale_time,1,2),''21'''
           + ', substr(sale_time,1,2),''22'''
           + ', substr(sale_time,1,2),''23'') as timesum'
           + ', sum(sale_money) as sale_money '
           + ', sum(dc_money) as dc_money '
           + ', count(*) as salecount  '
           + ', pos_no '
           + 'from sale '
           + 'where branchcode = ''' + branchcode + ''' '
           + '  and pos_no = ''' + posip_pos_no + ''' '
           + '  and sale_date = ''' + copy(presenttime, 1, 8) + ''' '
           + 'group by decode(substr(sale_time, 1, 2), ''00'''
           + '  , substr(sale_time,1,2),''01'''
           + '  , substr(sale_time,1,2),''02'''
           + '  , substr(sale_time,1,2),''03'''
           + '  , substr(sale_time,1,2),''04'''
           + '  , substr(sale_time,1,2),''05'''
           + '  , substr(sale_time,1,2),''06'''
           + '  , substr(sale_time,1,2),''07'''
           + '  , substr(sale_time,1,2),''08'''
           + '  , substr(sale_time,1,2),''09'''
           + '  , substr(sale_time,1,2),''10'''
           + '  , substr(sale_time,1,2),''11'''
           + '  , substr(sale_time,1,2),''12'''
           + '  , substr(sale_time,1,2),''13'''
           + '  , substr(sale_time,1,2),''14'''
           + '  , substr(sale_time,1,2),''15'''
           + '  , substr(sale_time,1,2),''16'''
           + '  , substr(sale_time,1,2),''17'''
           + '  , substr(sale_time,1,2),''18'''
           + '  , substr(sale_time,1,2),''19'''
           + '  , substr(sale_time,1,2),''20'''
           + '  , substr(sale_time,1,2),''21'''
           + '  , substr(sale_time,1,2),''22'''
           + '  , substr(sale_time,1,2),''23'')'
           + '  , pos_no '
           + 'order by timesum ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Application.MessageBox('판매 내역이 존재하지 않습니다.', '확인', MB_OK);
      edtInValue.Clear;
      edtInValue.SetFocus;
      Exit;
    end;
  end;

  PresentTime := copy(PresentTime,1,4) + '-' + copy(PresentTime,5,2) + '-' + copy(PresentTime,7,2) + ' '
               + copy(PresentTime,9,2) + ':' + copy(PresentTime,11,2) + ':' + copy(PresentTime,13,2);

  sBuffer := '***********POS별 시간대별 현황**********';
  WriteLn(PF, sBuffer);

  sBuffer := 'POS:' + posip_pos_no + ' ';
  sBuffer := sBuffer + '담당자:' + trim(emp_name) + ' ';
  sBuffer := sBuffer + presenttime;
  WriteLn(PF, sBuffer);

  sBuffer := '';
  for i := 1 to 40 do sBuffer := sBuffer + '=';
  WriteLn(PF, sBuffer);
  sBuffer := '   시   간   대   ';
  sBuffer := sBuffer + ' 판매건수 ';
  sBuffer := sBuffer + ' 판 매 금 액 ';
  WriteLn(PF, sBuffer);
  sBuffer := '';
  for i := 1 to 40 do sBuffer := sBuffer + '=';
  WriteLn(PF, sBuffer);

  sBuffer := ' 업무 개시전 판매 ';
  moneysum := 0;
  countsum := 0;
  while (dm1.OraQuery7.fieldbyname('timesum').asinteger) < 10 do begin
    moneysum := moneysum + dm1.OraQuery7.fieldbyname('dc_money').ascurrency;
    countsum := countsum + dm1.OraQuery7.fieldbyname('salecount').ascurrency;
    dm1.OraQuery7.next;
    if dm1.OraQuery7.Eof then break;
  end;
  count := add_comma(floattostr(countsum));
  money := add_comma(floattostr(moneysum));
  for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + count + ' 건';
  for i := 1 to 10 - Length(money) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + money + ' 원';
  WriteLn(PF, sBuffer);

  sBuffer := ' AM 10:00 ~ 11:00 ';
  if dm1.OraQuery7.fieldbyname('timesum').asinteger = 10 then begin
    money := add_comma(dm1.OraQuery7.fieldbyname('dc_money').asstring);
    count := add_comma(dm1.OraQuery7.fieldbyname('salecount').asstring);
    dm1.OraQuery7.next;
  end else begin
    money := '0';
    count := '0';
  end;
  for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + count + ' 건';
  for i := 1 to 10 - Length(money) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + money + ' 원';
  WriteLn(PF, sBuffer);

  sBuffer := '    11:00 ~ 12:00 ';
  if dm1.OraQuery7.fieldbyname('timesum').asinteger = 11 then begin
    money := add_comma(dm1.OraQuery7.fieldbyname('dc_money').asstring);
    count := add_comma(dm1.OraQuery7.fieldbyname('salecount').asstring);
    dm1.OraQuery7.next;
  end else begin
    money := '0';
    count := '0';
  end;
  for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + count + ' 건';
  for i := 1 to 10 - Length(money) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + money + ' 원';
  WriteLn(PF, sBuffer);

  sBuffer := ' PM 12:00 ~ 01:00 ';
  if dm1.OraQuery7.fieldbyname('timesum').asinteger = 12 then begin
    money := add_comma(dm1.OraQuery7.fieldbyname('dc_money').asstring);
    count := add_comma(dm1.OraQuery7.fieldbyname('salecount').asstring);
    dm1.OraQuery7.next;
  end else begin
    money := '0';
    count := '0';
  end;
  for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + count + ' 건';
  for i := 1 to 10 - Length(money) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + money + ' 원';
  WriteLn(PF, sBuffer);

  sBuffer := '    01:00 ~ 02:00 ';
  if dm1.OraQuery7.fieldbyname('timesum').asinteger = 13 then begin
    money := add_comma(dm1.OraQuery7.fieldbyname('dc_money').asstring);
    count := add_comma(dm1.OraQuery7.fieldbyname('salecount').asstring);
    dm1.OraQuery7.next;
  end else begin
    money := '0';
    count := '0';
  end;
  for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + count + ' 건';
  for i := 1 to 10 - Length(money) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + money + ' 원';
  WriteLn(PF, sBuffer);

  sBuffer := '    02:00 ~ 03:00 ';
  if dm1.OraQuery7.fieldbyname('timesum').asinteger = 14 then begin
    money := add_comma(dm1.OraQuery7.fieldbyname('dc_money').asstring);
    count := add_comma(dm1.OraQuery7.fieldbyname('salecount').asstring);
    dm1.OraQuery7.next;
  end else begin
    money := '0';
    count := '0';
  end;
  for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + count + ' 건';
  for i := 1 to 10 - Length(money) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + money + ' 원';
  WriteLn(PF, sBuffer);

  sBuffer := '    03:00 ~ 04:00 ';
  if dm1.OraQuery7.fieldbyname('timesum').asinteger = 15 then begin
    money := add_comma(dm1.OraQuery7.fieldbyname('dc_money').asstring);
    count := add_comma(dm1.OraQuery7.fieldbyname('salecount').asstring);
    dm1.OraQuery7.next;
  end else begin
    money := '0';
    count := '0';
  end;
  for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + count + ' 건';
  for i := 1 to 10 - Length(money) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + money + ' 원';
  WriteLn(PF, sBuffer);

  sBuffer := '    04:00 ~ 05:00 ';
  if dm1.OraQuery7.fieldbyname('timesum').asinteger = 16 then begin
    money := add_comma(dm1.OraQuery7.fieldbyname('dc_money').asstring);
    count := add_comma(dm1.OraQuery7.fieldbyname('salecount').asstring);
    dm1.OraQuery7.next;
  end else begin
    money := '0';
    count := '0';
  end;
  for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + count + ' 건';
  for i := 1 to 10 - Length(money) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + money + ' 원';
  WriteLn(PF, sBuffer);

  sBuffer := '    05:00 ~ 06:00 ';
  if dm1.OraQuery7.fieldbyname('timesum').asinteger = 17 then begin
    money := add_comma(dm1.OraQuery7.fieldbyname('dc_money').asstring);
    count := add_comma(dm1.OraQuery7.fieldbyname('salecount').asstring);
    dm1.OraQuery7.next;
  end else begin
    money := '0';
    count := '0';
  end;
  for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + count + ' 건';
  for i := 1 to 10 - Length(money) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + money + ' 원';
  WriteLn(PF, sBuffer);

  sBuffer := '    06:00 ~ 07:00 ';
  if dm1.OraQuery7.fieldbyname('timesum').asinteger = 18 then begin
    money := add_comma(dm1.OraQuery7.fieldbyname('dc_money').asstring);
    count := add_comma(dm1.OraQuery7.fieldbyname('salecount').asstring);
    dm1.OraQuery7.next;
  end else begin
    money := '0';
    count := '0';
  end;
  for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + count + ' 건';
  for i := 1 to 10 - Length(money) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + money + ' 원';
  WriteLn(PF, sBuffer);

  sBuffer := '    07:00 ~ 08:00 ';
  if dm1.OraQuery7.fieldbyname('timesum').asinteger = 19 then begin
    money := add_comma(dm1.OraQuery7.fieldbyname('dc_money').asstring);
    count := add_comma(dm1.OraQuery7.fieldbyname('salecount').asstring);
    dm1.OraQuery7.next;
  end else begin
    money := '0';
    count := '0';
  end;
  for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + count + ' 건';
  for i := 1 to 10 - Length(money) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + money + ' 원';
  WriteLn(PF, sBuffer);

  sBuffer := '    08:00 ~ 09:00 ';
  if dm1.OraQuery7.fieldbyname('timesum').asinteger = 20 then begin
    money := add_comma(dm1.OraQuery7.fieldbyname('dc_money').asstring);
    count := add_comma(dm1.OraQuery7.fieldbyname('salecount').asstring);
    dm1.OraQuery7.next;
  end else begin
    money := '0';
    count := '0';
  end;
  for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + count + ' 건';
  for i := 1 to 10 - Length(money) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + money + ' 원';
  WriteLn(PF, sBuffer);

  sBuffer := '    09:00 ~ 10:00 ';
  if dm1.OraQuery7.fieldbyname('timesum').asinteger = 21 then begin
    money := add_comma(dm1.OraQuery7.fieldbyname('dc_money').asstring);
    count := add_comma(dm1.OraQuery7.fieldbyname('salecount').asstring);
    dm1.OraQuery7.next;
  end else begin
    money := '0';
    count := '0';
  end;
  for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + count + ' 건';
  for i := 1 to 10 - Length(money) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + money + ' 원';
  WriteLn(PF, sBuffer);

  sBuffer := ' 업무마감 후 판매 ';
  moneysum := 0;
  countsum := 0;
  while (dm1.OraQuery7.fieldbyname('timesum').asinteger > 22) do begin
    moneysum := moneysum + dm1.OraQuery7.fieldbyname('dc_money').ascurrency;
    countsum := countsum + dm1.OraQuery7.fieldbyname('salecount').ascurrency;
    dm1.OraQuery7.next;
    if dm1.OraQuery7.Eof then break;
  end;
  money := add_comma(floattostr(moneysum));
  count := add_comma(floattostr(countsum));
  for i := 1 to 6 - Length(count) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + count + ' 건';
  for i := 1 to 10 - Length(money) do sBuffer := sBuffer + ' ';
  sBuffer := sBuffer + money + ' 원';
  WriteLn(PF, sBuffer);

  sBuffer := '';
  for i := 1 to 40 do sBuffer := sBuffer + '=';
  WriteLn(PF, sBuffer);
end;

procedure TPM110.btnCalculationClick(Sender: TObject);
var
  ssql, NowDate, check_flag : string;
  i, dc_mileage, sum_mileage : integer;
  TotalPrice, TotalSale, TotalPoint : extended;
begin
  btnUnionGoods.Tag := 0;
  if UnionGoodsPanel.Visible then UnionGoodsPanel.Visible := False;

  if grdMain.Cells[0, 1] = '' then begin
    Application.MessageBox('등록된 상품이 없습니다', '확인', MB_OK);
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  if StrToFloat(Remove_Comma(edtTotalMoney.Text)) = 0 then begin
    if Application.MessageBox('판매금액이 ''0''원 입니다. '+#13+#13+'계산을 하시겠습니까?', '확인', MB_OKCANCEL) = IDCANCEL then begin
      edtInValue.Clear;
      edtInValue.SetFocus;
      Exit;
    end;
  end;

  TopPanel.Enabled := False;
  MainPanel.Enabled := False;
  BottomPanel.Enabled := False;

  edtTotalPrice.Text := '0';
  edtTotalSale.Text := '0';
  edtReceiveMoney.Text := '0';
  edtPriceDiscount.Text := '0';
  edtCreditMoney.Text := '0';
  edtUseMileage.Text := '0';
  edtTodayMileage.Text := '0';

  edtCashMoney.Text := '0';
  edtCardMoney.Text := '0';
  edtCouponMoney.Text := '0';
  edtExchangeMoney.Text := '0';
  edtMileageMoney.Text := '0';
  edtChangeMoney.Text := '0';
  edtExchangePubMoney.Text := '0';

  ckCash := 0;
  ckCard := 0;
  ckCoupon := 0;
  ckExchange := 0;
  ckMileage := 0;
  credit_SaleMoney := 0;

  TotalPrice := 0;
  TotalSale := 0;
  TotalPoint := 0;
  PointTotalMoney := 0;

  with grdMain do begin
    for i := 1 to RowCount-1 do begin
      if Ints[8, i] = 4 then Continue;
      if Cells[19, i] = '5' then Continue;

      TotalPrice := TotalPrice + Floats[1, i] * Floats[4, i];
      TotalSale  := TotalSale  + Floats[3, i] * Floats[4, i];

      if Length(mem_no) = 11 then begin
        TotalPoint := Trunc(Floats[3, i] * Floats[4, i] * Floats[7, i] * 0.01);
        PointTotalMoney := PointTotalMoney + TotalPoint;
      end;
    end;
  end;

  if TotalSale >= 0 then begin
    SaleOrRepay_Flag := 1;

    lblCounterLabel.Caption := '판 매 계 산';
    edtCashMoney.Font.Color := clBlack;
    edtCardMoney.Font.Color := clBlack;
    edtCouponMoney.Font.Color := clBlack;
    edtExchangeMoney.Font.Color := clBlack;
    edtMileageMoney.Font.Color := clBlack;

    edtTotalPrice.Text := Add_Comma(FloatToStr(TotalPrice));
    edtTotalSale.Text := Add_Comma(FloatToStr(TotalSale));
    edtChangeMoney.Text := Add_Comma(FloatToStr(TotalSale * (-1)));

    edtUseMileage.Text := '0';
    edtTodayMileage.Text := '0';
    if Length(mem_no) = 11 then begin
      edtUseMileage.Text := Add_Comma(FloatToStr(mem_milage));
      edtTodayMileage.Text := Add_Comma(FloatToStr(PointTotalMoney));
    end;
    edtCashMoney.Text := edtTotalSale.Text;
    edtCashMoney.SetFocus;
  end else if totalsale < 0 then begin
    SaleOrRepay_Flag := 2;

    lblCounterLabel.Caption := '환 불 계 산';
    edtCashMoney.Font.Color := clMaroon;
    edtCardMoney.Font.Color := clMaroon;
    edtCouponMoney.Font.Color := clMaroon;
    edtExchangeMoney.Font.Color := clMaroon;
    edtMileageMoney.Font.Color := clMaroon;

    lblTotalSale.Caption := '환불금액';
    lblReceiveMoney.Caption := '';
    lblPriceDiscount.Caption := '';
    lblCreditMoney.Caption := '';

    edtTotalPrice.Text := Add_Comma(FloatToStr(TotalPrice * (-1)));
    edtTotalSale.Text := Add_Comma(FloatToStr(TotalSale * (-1)));
    PointTotalMoney := PointTotalMoney * (-1);

    edtUseMileage.Text := '0';
    edtTodayMileage.Text := '0';
    if Length(mem_no) = 11 then begin
      edtUseMileage.Text := Add_Comma(FloatToStr(mem_milage));
      edtTodayMileage.Text := Add_Comma(FloatToStr(PointTotalMoney));
    end;

    if (StrToFloat(Remove_Comma(edtUseMileage.Text)) - StrToFloat(Remove_Comma(edtTodayMileage.Text))) < 0 then begin
      Application.MessageBox(PChar('해당 고객의 적립금을 확인하세요.'+#13#13+
                                   '누적 적립금 : ' + edtUseMileage.Text + ' 원' + #13#13 +
                                   '차감 적립금 : ' + edtTodayMileage.Text + ' 원'), '확인', MB_OK);
    end;

    edtCashMoney.Text := edtTotalSale.Text;
    edtCashMoney.SetFocus;
  end;
end;

procedure TPM110.btnTempAppendCanclClick(Sender: TObject);
begin
  TempGoodsPanel.Visible := False;
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  DetailPanel.Enabled := True;
  BottomPanel.Enabled := True;

  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnTempAppendClick(Sender: TObject);
begin
  with grdMain do begin
    if Cells[0, 1] = '' then begin
      iRow := Rowcount-1;
    end else begin
      iRow := RowCount;
    end;
    RowCount := iRow + 1;
    BeginUpdate;
    Cells[0,  iRow] := Align_GoodsName(edtTempGoodsName.Text,35);
    Floats[1, iRow] := StrToFloat(Remove_Comma(edtTempSalePrice.Text));
    Floats[2, iRow] := 0;
    Floats[3, iRow] := StrToFloat(Remove_Comma(edtTempSalePrice.Text)) * SaleDiscount / 100;
    Floats[4, iRow] := StrToFloat(Remove_Comma(edtTempSaleQuty.Text));
    Floats[5, iRow] := Floats[3, iRow] * Floats[4, iRow];
    Cells[6,  iRow] := '';
    if rbKind2.Checked then Cells[6,  iRow] := '*';
    Cells[7,  iRow] := '0';
    Ints[8,   iRow] := 3;
    Floats[9, iRow] := StrToFloat(Remove_Comma(edtTempSalePrice.Text));
    Floats[10,iRow] := SaleDiscount;
    Ints[11,  iRow] := 0;
    Cells[12, iRow] := '';
    Cells[13, iRow] := '';
    Cells[14, iRow] := '';
    Cells[15, iRow] := '';
    Cells[16, iRow] := '';
    Cells[17, iRow] := '';
    Cells[18, iRow] := '';
    Cells[19, iRow] := '1';
    EndUpdate;
    SelectRows(iRow, 1);
  end;
  Sum(iRow);
  btnTempAppendCancel.OnClick(Self);
end;

procedure TPM110.btnTempSaleClick(Sender: TObject);
begin
  TopPanel.Enabled := False;
  MainPanel.Enabled := False;
  DetailPanel.Enabled := False;
  BottomPanel.Enabled := False;
  //--TempGoodsPanel.Top := 151;
  //--TempGoodsPanel.Left := 212;
  TempGoodsPanel.Top := MainPanel.Top + 130;
  if MainPanel.Width > TempGoodsPanel.Width then begin
    TempGoodsPanel.Left := (MainPanel.Width - TempGoodsPanel.Width) div 2;
  end else begin
    TempGoodsPanel.Left := (MainPanel.Width + DetailPanel.Width - TempGoodsPanel.Width) div 2;
  end;
  TempGoodsPanel.Visible := True;

  if (MainForm.UserBranchCode = '203') or (MainForm.UserBranchCode = '210') then begin
    rbKind1.Checked := False;
    rbKind2.Checked := True;
  end else begin
    rbKind1.Checked := True;
    rbKind2.Checked := False;
  end;
  edtTempGoodsName.Clear;
  edtTempSalePrice.Clear;
  edtTempSaleQuty.Clear;
  edtTempGoodsName.SetFocus;
end;

procedure TPM110.btnUnionGoods1Click(Sender: TObject);
begin
  if btnUnionGoods1.Caption = '' then Exit;

  edtInValue.Text := UnionCode[btnUnionGoods1.Tag];
  btnFind.OnClick(Self);
end;

procedure TPM110.btnUnionGoods2Click(Sender: TObject);
begin
  if btnUnionGoods2.Caption = '' then Exit;

  edtInValue.Text := UnionCode[btnUnionGoods2.Tag];
  btnFind.OnClick(Self);
end;

procedure TPM110.btnUnionGoods3Click(Sender: TObject);
begin
  if btnUnionGoods3.Caption = '' then Exit;

  edtInValue.Text := UnionCode[btnUnionGoods3.Tag];
  btnFind.OnClick(Self);
end;

procedure TPM110.btnUnionGoods4Click(Sender: TObject);
begin
  if btnUnionGoods4.Caption = '' then Exit;

  edtInValue.Text := UnionCode[btnUnionGoods4.Tag];
  btnFind.OnClick(Self);
end;

procedure TPM110.btnUnionGoods5Click(Sender: TObject);
begin
  if btnUnionGoods5.Caption = '' then Exit;

  edtInValue.Text := UnionCode[btnUnionGoods5.Tag];
  btnFind.OnClick(Self);
end;

procedure TPM110.btnUnionGoods6Click(Sender: TObject);
begin
  if btnUnionGoods6.Caption = '' then Exit;

  edtInValue.Text := UnionCode[btnUnionGoods6.Tag];
  btnFind.OnClick(Self);
end;

procedure TPM110.btnUnionGoods7Click(Sender: TObject);
begin
  if btnUnionGoods7.Caption = '' then Exit;

  edtInValue.Text := UnionCode[btnUnionGoods7.Tag];
  btnFind.OnClick(Self);
end;

procedure TPM110.btnUnionGoodsClick(Sender: TObject);
begin
  if btnUnionGoods.Tag = 0 then begin
    btnUnionGoods.Tag := 1;
    UnionGoodsPanel.Top := 195;
    //--UnionGoodsPanel.Left := 649;
    UnionGoodsPanel.Left := DetailPanel.Left + 3;
    UnionGoodsPanel.Visible := True;

    btnUnionGoodsFind.OnClick(Self);
  end else begin
    btnUnionGoods.Tag := 0;
    UnionGoodsPanel.Visible := False;
  end;
  edtInValue.Clear;
  edtInValue.SetFocus;
  {
  if btnUnionGoods.Tag = 0 then begin
    btnUnionGoods.Tag := 1;
    PM111 := TPM111.Create(Application);
    try
      PM111.Show;
    finally
      Self.edtInValue.SetFocus;
    end;
  end else begin
    PM111.Close;
    btnUnionGoods.Tag := 0;
  end;
  }
end;

procedure TPM110.btnUnionGoodsFindClick(Sender: TObject);
var
  i, n : integer;
begin
  UnionPage := 0;
  SQLText := 'select * from event_uniongoods';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    UnionLast := RecordCount div 7;
  end;

  SetLength(UnionCode, 7);
  for i := 1 to 7 do UnionCode[i mod 7] := '';

  SQLText := 'select * from event_uniongoods order by name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then Exit;
    n := 0;
    for i := 1 to RecordCount do begin
      case i mod 7 of
       1 : btnUnionGoods1.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       2 : btnUnionGoods2.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       3 : btnUnionGoods3.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       4 : btnUnionGoods4.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       5 : btnUnionGoods5.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       6 : btnUnionGoods6.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       0 : btnUnionGoods7.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
      end;
      UnionCode[i mod 7] := FieldByName('goodscode').AsString;
      Inc(n);
      if n = 7 then Break;
      Next;
    end;
  end;
end;

procedure TPM110.btnUnionNextClick(Sender: TObject);
var
  i, n : integer;
begin
  UnionPage := UnionPage + 1;
  if UnionPage > UnionLast then begin
    UnionPage := UnionPage - 1;
    Exit;
  end;

  SQLText := 'select * from event_uniongoods order by name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then Exit;
    n := 0;
    btnUnionGoods1.Caption := '';
    btnUnionGoods2.Caption := '';
    btnUnionGoods3.Caption := '';
    btnUnionGoods4.Caption := '';
    btnUnionGoods5.Caption := '';
    btnUnionGoods6.Caption := '';
    btnUnionGoods7.Caption := '';
    SetLength(UnionCode, 7);
    for i := 1 to 7 do UnionCode[i mod 7] := '';

    for i := 1 to RecordCount do begin
      if i <= UnionPage * 7 then begin
        Next;
        Continue;
      end;

      case i mod 7 of
       1 : btnUnionGoods1.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       2 : btnUnionGoods2.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       3 : btnUnionGoods3.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       4 : btnUnionGoods4.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       5 : btnUnionGoods5.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       6 : btnUnionGoods6.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       0 : btnUnionGoods7.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
      end;
      UnionCode[i mod 7] := FieldByName('goodscode').AsString;
      Inc(n);
      if n = 7 then Break;
      Next;
    end;
  end;
  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnUnionPreviousClick(Sender: TObject);
var
  i, n : integer;
begin
  UnionPage := UnionPage - 1;
  if UnionPage < 0 then begin
    UnionPage := UnionPage + 1;
    Exit;
  end;

  SQLText := 'select * from event_uniongoods order by name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then Exit;
    n := 0;
    btnUnionGoods1.Caption := '';
    btnUnionGoods2.Caption := '';
    btnUnionGoods3.Caption := '';
    btnUnionGoods4.Caption := '';
    btnUnionGoods5.Caption := '';
    btnUnionGoods6.Caption := '';
    btnUnionGoods7.Caption := '';
    SetLength(UnionCode, 7);
    for i := 1 to 7 do UnionCode[i mod 7] := '';

    for i := 1 to RecordCount do begin
      if i <= UnionPage * 7 then begin
        Next;
        Continue;
      end;

      case i mod 7 of
       1 : btnUnionGoods1.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       2 : btnUnionGoods2.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       3 : btnUnionGoods3.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       4 : btnUnionGoods4.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       5 : btnUnionGoods5.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       6 : btnUnionGoods6.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
       0 : btnUnionGoods7.Caption := FieldByName('name').AsString + #13 + Add_Comma(FieldByName('price').AsString) + '원';
      end;
      UnionCode[i mod 7] := FieldByName('goodscode').AsString;
      Inc(n);
      if n = 7 then Break;
      Next;
    end;
  end;
end;

procedure TPM110.btnGoodsFindAppendContinueClick(Sender: TObject);
var
  i, n, k : integer;
  ExistCheck, NowDate : string;
begin
  {
  GoodsFindPanel.Visible := False;
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  DetailPanel.Enabled := True;
  BottomPanel.Enabled := True;
  }
  //--edtInValue.Text := grdGoodsFind.Cells[9, grdGoodsFind.Row];
  //--btnFind.OnClick(Self);

  if dm1.OraSession1.Connected = False then dm1.OraSession1.connected := True;

  PresentCode := grdGoodsFind.Cells[9, grdGoodsFind.Row];

  PresentCode := Code_Divergence(PresentCode);
  Code_Flag := Copy(PresentCode, 1, 1);
  PresentCode := Copy(PresentCode,2,Length(PresentCode)-1);
  if Code_Flag = 'E' then begin
    Application.MessageBox('해당도서에 대한 정보가 존재하지 않습니다.', '확인', MB_OK);
    edtInValue.Text := '';
    edtInValue.SetFocus;
    Exit;
  end;

  //--goodsrate include
  if Code_Flag = 'M' then begin
    SQLText := 'select g.name as goodsname, g.barcode, g.goodscode, g.pubcode, p.name as pubname, g.book_or_not, '
             + '  g.cate1_code, g.cate2_code, g.oncate1_code, g.oncate2_code, g.oncate3_code, g.price, p.name as pubname '
             + 'from goods g, pub p '
             + 'where g.pubcode = p.pubcode '
             + '  and g.goodscode in ' + PresentCode;
  end else if Code_Flag = 'N' then begin
    SQLText := 'select g.name as goodsname, g.barcode, g.goodscode, g.pubcode, p.name as pubname, g.book_or_not, '
             + '  g.cate1_code, g.cate2_code, g.oncate1_code, g.oncate2_code, g.oncate3_code, g.price, p.name as pubname '
             + 'from goods g, pub p '
             + 'where g.pubcode = p.pubcode '
             + '  and g.barcode = ''' + PresentCode + ''' ';
  end else begin
    SQLText := 'select g.name as goodsname, g.barcode, g.goodscode, g.pubcode, p.name as pubname, g.book_or_not, '
             + '  g.cate1_code, g.cate2_code, g.oncate1_code, g.oncate2_code, g.oncate3_code, g.price, p.name as pubname '
             + 'from goods g, pub p '
             + 'where g.pubcode = p.pubcode ';
    if (Code_Flag = 'B') or (Code_Flag = 'G') then begin
      SQLText := SQLText
             + '  and g.goodscode = ''' + PresentCode + ''' ';
    end else begin
      SQLText := SQLText
             + '  and g.barcode = ''' + PresentCode + ''' ';
    end;
  end;
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;

  NowDate := FormatDateTime('yyyymmdd',Now());

  if dm1.OraQuery1.RecordCount = 1 then begin

    with dm1.OraQuery1, grdMain do begin
      if fieldbyname('price').asinteger <> 0 then begin
        for i := 1 to RowCount-1 do begin
          if Cells[19, i] = '5' then Continue;
          if Cells[16, i] = fieldbyname('goodscode').asstring then begin
            SelectRows(i, 1);
            Floats[4, i] := (abs(Floats[4, i]) / Floats[4, i]) * (abs(Floats[4, i]) + 1);
            Floats[5, i] := Floats[3, i] * Floats[4, i];

            //--Special Adding
            SQLText := 'select goodscode, from_date, to_date, price, event_price, event_rate '
                     + 'from event_special '
                     + 'where branchcode = ''' + branchcode + ''' '
                     + '  and goodscode = ''' + fieldbyname('goodscode').asstring + ''' ';
            with dm1.OraQuery4 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
            end;
            if dm1.OraQuery4.RecordCount = 1 then begin
              if (NowDate >= dm1.OraQuery4.fieldbyname('from_date').asstring) and
                 (NowDate <= dm1.OraQuery4.fieldbyname('to_date').asstring) then begin
                SQLText := 'select * '
                         + 'from event_specialde '
                         + 'where branchcode = ''' + branchcode + ''' '
                         + '  and goodscode = ''' + dm1.OraQuery4.fieldbyname('goodscode').asstring + ''' ';
                with dm1.OraQuery5 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                end;
                for n := 1 to dm1.OraQuery5.RecordCount do begin
                  for k := 1 to RowCount-1 do begin
                    if Cells[19, k] = '1' then Continue;
                    if Cells[16, k] = dm1.OraQuery5.fieldbyname('goodscode1').asstring then begin
                      Floats[4, k] := (abs(Floats[4, k]) / Floats[4, k]) * (abs(Floats[4, k]) + 1);
                      Floats[5, K] := Floats[3, k] * Floats[4, k];
                    end;
                  end;
                  dm1.OraQuery5.Next;
                end;
              end;
            end;
            Sum(i);
            Exit;
          end;
        end;
      end;

      if Cells[0, 1] = '' then begin
        iRow := RowCount-1;
      end else begin
        iRow := RowCount;
      end;
      RowCount := iRow+1;

      SQLText := 'select wcost_or_rprice, event_price '
               + ' from goodsrate '
               + ' where branchcode = ''' + branchcode + ''' '
               + '   and goodscode = ''' + fieldbyname('goodscode').asstring + ''' ';
      with dm1.OraQuery2 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;

      SQLText := 'select bd.buy_rate, bd.bizcode '
               + ' from bizde bd, main_biz mb '
               + ' where bd.bizcode = mb.bizcode '
               + '   and bd.branchcode = ''' + branchcode + ''' '
               + '   and mb.branchcode = bd.branchcode '
               + '   and mb.pubcode = ''' + fieldbyname('pubcode').asstring + ''' ';
      with dm1.OraQuery3 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;

      BeginUpdate;
      Cells[0, iRow] := Align_GoodsName(fieldbyname('goodsname').asstring,35);
      Floats[1,iRow] := fieldbyname('price').ascurrency;
      if (dm1.OraQuery2.RecordCount = 0) or
         (dm1.OraQuery2.fieldbyname('wcost_or_rprice').ascurrency = 0) then begin
        Floats[2,iRow] := 0; //--Encode_BuyRate(dm.OraQuery3.fieldbyname('buy_rate').asinteger);
        Floats[3,iRow] := Floats[1,iRow] * SaleDiscount / 100;
      end else begin
        Floats[3,iRow] := dm1.OraQuery2.fieldbyname('wcost_or_rprice').ascurrency;
        Floats[2,iRow] := 100 - (Floats[3, iRow] / Floats[1, iRow] * 100);
      end;
      Ints[11, iRow] := 0;

      //--event_kind
      SQLText := 'select * from event_kind '
               + 'where branchcode = ''' + branchcode + ''' '
               + '  and book_or_not = ''' + fieldbyname('book_or_not').asstring + ''' '
               + '  and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' '
               + '  and oncate2_code = ' + fieldbyname('oncate2_code').asstring + ' '
               + '  and oncate3_code = ' + fieldbyname('oncate3_code').asstring + ' ';
      with dm1.OraQuery2 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      if dm1.OraQuery2.RecordCount = 1 then begin
        if (NowDate >= dm1.OraQuery2.fieldbyname('from_date').asstring) and
           (NowDate <= dm1.OraQuery2.fieldbyname('to_date').asstring) then begin
          Floats[2,iRow] := dm1.OraQuery2.fieldbyname('event_rate').ascurrency;
          Floats[3,iRow] := Floats[1, iRow] * (100 - Floats[2, iRow]) * 0.01;
          Ints[11, iRow] := 1;
        end;
      end;
      //--event
      SQLText := 'select from_date, to_date, price, event_price, event_rate '
               + 'from event '
               + 'where branchcode = ''' + branchcode + ''' '
               + '  and goodscode = ''' + fieldbyname('goodscode').asstring + ''' ';
      with dm1.OraQuery2 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      if dm1.OraQuery2.RecordCount = 1 then begin
        if (NowDate >= dm1.OraQuery2.fieldbyname('from_date').asstring) and
           (NowDate <= dm1.OraQuery2.fieldbyname('to_date').asstring) then begin
          Floats[2,iRow] := dm1.OraQuery2.fieldbyname('event_rate').ascurrency;
          Floats[3,iRow] := dm1.OraQuery2.fieldbyname('event_price').ascurrency;
          Ints[11, iRow] := 1;
        end;
      end;
      Floats[4, iRow] := DefaultSaleCount;
      Floats[5, iRow] := Floats[3,iRow] * Floats[4,iRow];
      Cells[6,  iRow] := '';
      if fieldbyname('book_or_not').asstring = '1' then Cells[6, iRow] := '*';
      Cells[7,  iRow] := '0';

      Ints[8,   iRow] := 1;
      Floats[9, iRow] := fieldbyname('price').ascurrency;
      Floats[10,iRow] := SaleDiscount;
      Cells[12, iRow] := fieldbyname('pubcode').asstring;
      Cells[13, iRow] := fieldbyname('cate1_code').asstring;
      Ints[14,  iRow] := fieldbyname('oncate1_code').asinteger;
      Ints[15,  iRow] := fieldbyname('oncate2_code').asinteger;
      Cells[16, iRow] := fieldbyname('goodscode').asstring;
      Cells[17, iRow] := dm1.OraQuery3.fieldbyname('bizcode').asstring;
      Ints[18,  iRow] := fieldbyname('oncate3_code').asinteger;
      Cells[19, iRow] := '1';  //--event_special_flag 1:normal 5:special_event

      //--Event_Special
      SQLText := 'select goodscode, name, from_date, to_date, price, event_price, event_rate '
               + 'from event_special '
               + 'where branchcode = ''' + branchcode + ''' '
               + '  and goodscode = ''' + fieldbyname('goodscode').asstring + ''' ';
      with dm1.OraQuery4 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      if dm1.OraQuery4.RecordCount = 1 then begin
        if (NowDate >= dm1.OraQuery4.fieldbyname('from_date').asstring) and
           (NowDate <= dm1.OraQuery4.fieldbyname('to_date').asstring) then begin
          Cells[0, iRow] := Align_GoodsName(dm1.OraQuery4.fieldbyname('name').asstring,35);
          Floats[1,iRow] := dm1.OraQuery4.fieldbyname('price').ascurrency;
          Floats[2,iRow] := dm1.OraQuery4.fieldbyname('event_rate').ascurrency;
          Floats[3,iRow] := dm1.OraQuery4.fieldbyname('event_price').ascurrency;
          Floats[5, iRow] := Floats[3,iRow] * Floats[4,iRow];
          Ints[11, iRow] := 1;

          SQLText := 'select * '
                   + 'from event_specialde '
                   + 'where branchcode = ''' + branchcode + ''' '
                   + '  and goodscode = ''' + dm1.OraQuery4.fieldbyname('goodscode').asstring + ''' ';
          with dm1.OraQuery5 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
          end;
          for n := 1 to dm1.OraQuery5.RecordCount do begin
            SpecialDataFetch(dm1.OraQuery5.fieldbyname('goodscode1').asstring);
            dm1.OraQuery5.Next;
          end;
        end;
      end;

      EndUpdate;
      Sum(iRow);
      SelectRows(RowCount-1, 1);
    end;
  end;
end;

procedure TPM110.btnGoodsSearchClick(Sender: TObject);
begin
  TopPanel.Enabled := False;
  MainPanel.Enabled := False;
  DetailPanel.Enabled := False;
  BottomPanel.Enabled := False;
  //--GoodsFindPanel.Top := 108;
  //--GoodsFindPanel.Left := 108;
  GoodsFindPanel.Top := MainPanel.Top + 30;
  if MainPanel.Width > GoodsFindPanel.Width then begin
    GoodsFindPanel.Left := (MainPanel.Width - GoodsFindPanel.Width) div 2;
  end else begin
    GoodsFindPanel.Left := (MainPanel.Width + DetailPanel.Width - GoodsFindPanel.Width) div 2;
  end;
  GoodsFindPanel.Visible := True;
  GoodsFindPanel.BringToFront;

  edtGoodsFindGoodsName.Clear;
  edtGoodsFindPubName.Clear;
  edtGoodsFindGoodsCode.Clear;
  edtGoodsFindWriter.Clear;
  GridClear(grdGoodsFind);
  grdGoodsFind.RowCount := 2;

  edtGoodsFindGoodsName.SetFocus;
end;

procedure TPM110.btnMemberSearchClick(Sender: TObject);
begin
  TopPanel.Enabled := False;
  MainPanel.Enabled := False;
  DetailPanel.Enabled := False;
  BottomPanel.Enabled := False;
  //--MemberFindPanel.Top := 84;
  //--MemberFindPanel.Left := 151;
  MemberFindPanel.Top := MainPanel.Top + 30;
  if MainPanel.Width > MemberFindPanel.Width then begin
    MemberFindPanel.Left := (MainPanel.Width - MemberFindPanel.Width) div 2;
  end else begin
    MemberFindPanel.Left := (MainPanel.Width + DetailPanel.Width - MemberFindPanel.Width) div 2;
  end;
  MemberFindPanel.Visible := True;

  edtMemberFindNo.Clear;
  edtMemberFindName.Clear;
  edtMemberFindTel.Clear;

  GridClear(grdMemberList);
  grdMemberList.RowCount := 2;

  edtMemberFindName.SetFocus;

  if xDeviceModel <> '' then btnSignPadPhone.OnClick(Self);
end;

procedure TPM110.btnPriceChangeClick(Sender: TObject);
var
  n, k : integer;
begin
  if (Length(Trim(edtInValue.Text)) = 0) or (StrToInt(edtInValue.Text) = 0) then begin
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;
  if grdMain.Cells[0, 1] = '' then begin
    Application.MessageBox('상품이 등록되지 않았습니다.', '확인', MB_OK);
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;
  if grdMain.Cells[19, grdMain.Row] = '5' then begin
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  with grdMain do begin
    if Ints[11, Row] = 1 then Exit;
    Floats[1, Row] := StrToFloat(edtInValue.Text);
    Floats[3, Row] := Round(Floats[1, Row] * Floats[10, Row] / 1000) * 10;
    Floats[5, Row] := Floats[3, Row] * Floats[4, Row];
    Sum(Row);
  end;
  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnReceiptSearchClick(Sender: TObject);
var
  i, n : integer;
begin
  TopPanel.Enabled := False;
  MainPanel.Enabled := False;
  DetailPanel.Enabled := False;
  BottomPanel.Enabled := False;
  //--ReceiptFindPanel.Top := 84;
  //--ReceiptFindPanel.Left := 151;
  ReceiptFindPanel.Top := MainPanel.Top + 30;
  if MainPanel.Width > ReceiptFindPanel.Width then begin
    ReceiptFindPanel.Left := (MainPanel.Width - ReceiptFindPanel.Width) div 2;
  end else begin
    ReceiptFindPanel.Left := (MainPanel.Width + DetailPanel.Width - ReceiptFindPanel.Width) div 2;
  end;
  ReceiptFindPanel.Visible := True;

  edtReceiptNo.Clear;
  GridClear(grdSaleList);
  grdSaleList.RowCount := 2;
  GridClear(grdSaledeList);
  grdSaledeList.RowCount := 3;

  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxReceptBranch.Clear;
    n := 0;
    if RecordCount > 0 then begin
      for i := 0 to RecordCount-1 do begin
        cmbbxReceptBranch.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('branchcode').AsInteger));
        if FieldByName('branchcode').AsString = MainForm.UserBranchCode then n := i;
        Next;
      end;
    end;
  end;
  cmbbxReceptBranch.ItemIndex := n;

  SQLText := 'select * from posip '
           + 'where pos_no like ''' + IntToStr(Integer(cmbbxReceptBranch.Items.Objects[cmbbxReceptBranch.ItemIndex])) + '%'' '
           + 'order by pos_no ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxReceptPos.Clear;
    n := 0;
    if RecordCount > 0 then begin
      cmbbxReceptPos.Items.AddObject('포스전체', TObject(0));
      for i := 1 to RecordCount do begin
        cmbbxReceptPos.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('pos_no').AsInteger));
        //--if FieldByName('branchcode').AsString = MainForm.UserBranchCode then n := i;
        Next;
      end;
    end;
  end;
  cmbbxReceptPos.ItemIndex := 0;

  edtReceiptNo.SetFocus;
end;

procedure TPM110.btnRegistCancelClick(Sender: TObject);
var
  TotalMoney, TotalEa, TotalRea : extended;
begin
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  BottomPanel.Enabled := True;

  lblTotalSale.Caption := '받을금액';
  lblReceiveMoney.Caption := '받은금액';
  lblPriceDiscount.Caption := '금액할인';
  lblCreditMoney.Caption := '외상금액';

  edtTotalMoney.Clear;
  edtTotalQuty.Clear;
  edtTotalRQuty.Clear;

  edtTotalPrice.Clear;
  edtTotalSale.Clear;
  edtReceiveMoney.Clear;
  edtPriceDiscount.Clear;
  edtCreditMoney.Clear;
  edtUseMileage.Clear;
  edtTodayMileage.Clear;

  edtCashMoney.Clear;
  edtCardMoney.Clear;
  edtCouponMoney.Clear;
  edtExchangeMoney.Clear;
  edtMileageMoney.Clear;
  edtChangeMoney.Clear;
  edtExchangePubMoney.Clear;

  Exchange_PubMoney := 0;
  Credit_SaleMoney := 0;
  Credit_Name := '';
  Credit_Tel := '';
  Credit_Memo := '';
  Credit_ExpectedDate := '';
  btnPriceDiscount.Enabled := True;

  if grdMain.Cells[0, 1] <> '' then begin
    TotalMoney := 0;
    TotalEa := 0;
    TotalRea := 0;
    with grdMain do begin
      for i := 1 to RowCount-1 do begin
        if Cells[19, i] = '5' then Continue;
        case Ints[8, i] of
          1, 3 : begin
               TotalMoney := TotalMoney  + Floats[5, i];
               TotalEa := TotalEa + Floats[4, i];
              end;
          2 : begin
               TotalMoney := TotalMoney + Floats[5, i];
               TotalRea := TotalRea + Floats[4, i];
              end;
        end;
      end;
      edtTotalMoney.Text := Add_Comma(FloatToStr(TotalMoney));
      edtTotalQuty.Text := Add_Comma(FloatToStr(TotalEa));
      edtTotalRQuty.Text := add_comma(FloatToStr(TotalRea));
    end;
  end;

  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnRegistClick(Sender: TObject);
var
  xMoney : Extended;
begin
  if SaleOrRepay_Flag = 1 then begin
    CardTrans_Flag := 0;
    if StrToFloat(Remove_Comma(edtChangeMoney.Text)) < 0 then begin
      Application.MessageBox('받은금액이 부족합니다. '+#13+#13+'확인 하시기 바랍니다.', '확인', MB_OK);
      Exit;
    end;
    if StrToFloat(Remove_Comma(edtUseMileage.Text)) < StrToFloat(Remove_Comma(edtMileageMoney.Text)) then begin
      Application.MessageBox('적립금 사용금액이 더 큽니다. '+#13+#13+'확인 하시기 바랍니다.', '확인', MB_OK);
      Exit;
    end;
  end else begin
    CardTrans_Flag := 1;
    xMoney := StrToFloat(Remove_Comma(edtTotalSale.Text))
            - StrToFloat(Remove_Comma(edtCashMoney.Text))
            - StrToFloat(Remove_Comma(edtCardMoney.Text))
            - StrToFloat(Remove_Comma(edtCouponMoney.Text))
            - StrToFloat(Remove_Comma(edtExchangeMoney.Text))
            - StrToFloat(Remove_Comma(edtMileageMoney.Text));
    if xMoney <> 0 then begin
      Application.MessageBox('환불금액이 일치하지 않습니다.', '확인', MB_OK);
      Exit;
    end;
  end;

  //--Cash Receipt Accept
  xCashCardMoney := StrToFloat(Remove_Comma(edtCashMoney.Text))
                  + StrToFloat(Remove_Comma(edtCouponMoney.Text))
                  - StrToFloat(Remove_Comma(edtChangeMoney.Text))
                  - StrToFloat(Remove_Comma(edtExchangePubMoney.Text));
  if (xCashCardMoney >= 1) and (xCashInFlag = 'S') then begin
    nExitFlag := -1;
    PM112 := TPM112.Create(Self);
    try
      PM112.edtCashCashMoney.Text := Add_Comma(FloatToStr(xCashCardMoney));
      ShowModalResult := PM112.ShowModal;
    finally
      if ShowModalResult = mrOk then nExitFlag := 0;
      PM112.Free;
    end;
    if (xCashInFlag = 'S') and (nExitFlag = -1) then  Exit;
  end;

  //--Credit Card Accept
  xCreditCardMoney := StrToFloat(Remove_Comma(edtCardMoney.Text));
  if (xCreditCardMoney <> 0) and (xKeyInFlag = 'S') then begin
    nExitFlag := -1;
    PM113 := TPM113.Create(Self);
    try
      PM113.edtCardCardMoney.Text := Add_Comma(FloatToStr(xCreditCardMoney));
      ShowModalResult := PM113.ShowModal;
    finally
      if ShowModalResult = mrOk then nExitFlag := 0;
      PM113.Free;
    end;
    if (xKeyInFlag = 'S') and (nExitFlag = -1) then Exit;
  end;

  ComputeCalulation;
end;

procedure TPM110.btnSaleAllCancelClick(Sender: TObject);
var
  i : integer;
  Cancel_SaleMoney : Extended;
begin
  ServerTime;

  if grdMain.Cells[0, 1] = '' then begin
    Application.MessageBox('취소할 상품이 등록되지 않았습니다.', '확인', MB_OK);
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  if Application.MessageBox('등록된 상품에 대하여 '+#13+#13+'전체취소를 하시겠습니까?', '확인', MB_OKCANCEL) = IDCANCEL then begin
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  NowDate := FormatDateTime('yyyymmddhhnnss', Now());
  Present_Date := Copy(NowDate, 1, 8);
  Present_Time := Copy(NowDate, 9, 6);

  Cancel_SaleMoney := 0;

  if dm1.OraSession1.connected = False then dm1.OraSession1.connected := True;

  SQLText := 'select max(salecode) as MaxCode '
           + 'from sale '
           + ' where branchcode = ''' + branchcode + ''' '
           + '   and pos_no =  ''' + posip_pos_no + ''' '
           + '   and sale_date = ''' + present_date + '''';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    SaleCode := MakingCode(fieldbyname('MaxCode').asstring, '');
  end;

  dm1.OraSession1.StartTransaction;
  try
    Insert_Sale(branchcode,      //--지점코드
                posip_pos_no,    //--포스번호
                salecode,        //--판매일련번호
                present_date,    //--판매일자
                present_time,    //--판매시각
                0,               //--SALE_MONEY
                0,               //--DC_MOMEY
                0,               //--RECEIVE_MONEY
                0,               //--CASH_MONEY
                0,               //--COUPON_MONEY
                0,               //--EXCHANGE_MONEY
                0,               //--CARD_MONEY
                0,               //--CASH_REPAY
                0,               //--EXCHANGE_REPAY
                0,               //--CARD_REPAY
                0,               //--CREDIT_MONEY
                MainForm.UserCode, //--EMP_NO
                0,               //--RETURN_MONEY
                '',              //--MEM_NO
                '1',             //--CANCEL_FLAG
                 '',              //--CARD_NO
                0,               //--DC_CASH
                0,               //--COUPON_REPAY
                0,               //--MILEAGE_MONEY
                0);              //--MILEAGE_REPAY

    Cancel_SaleMoney := 0;
    with grdMain do begin
      for i := 1 to RowCount-1 do begin
        Cancel_Salemoney := Cancel_SaleMoney + Floats[5, i];
        Insert_SaleDe(branchcode,                     //--branchcode
                      posip_pos_no,                   //--pos_no
                      salecode,                       //--salecode
                      present_date,                   //--sale_date
                      i,                              //--salede_index
                      Cells[16, i],                   //--goodscode
                      '4',                            //--salediv_flag
                      parsing_goodsname(Cells[0, i]), //--goodsname
                      Floats[4, i],                   //--EA
                      Floats[1, i],                   //--Price
                      Floats[3, i],                   //--DC_Price
                      Floats[9, i],                   //--goods_price
                      0,                              //--Sale_Money
                      '0');                           //--event_flag
      end;
    end;
    dm1.OraSession1.Commit;
  except
    dm1.OraSession1.RollBack;
  end;

  //--Settlement
  Update_Settlement(branchcode,                   //--branchcode
                    posip_pos_no,                 //--pos_no
                    present_date,                 //--settle_date
                    0,                            //--cash_salemoney
                    0,                            //--cash_repay
                    0,                            //--card_salemoney
                    0,                            //--card_repay
                    0,                            //--coupon_salemoney
                    0,                            //--coupon_repay
                    0,                            //--exchange_salemoney
                    0,                            //--exchange_pubmoney
                    0,                            //--mileage_salemoney
                    0,                            //--mileage_repay
                    0,                            //--credit_salemoney
                    0,                            //--credit_carryin_money
                    0,                            //--credit_inbankmoney
                    0,                            //--total_salemoney
                    0,                            //--dc_salemoney
                    0,                            //--return_money
                    0,                            //--discount_money
                    cancel_salemoney,             //--cancel_salemoney
                    MainForm.UserCode);           //--emp_no

  if dm1.OraSession1.connected = False then dm1.OraSession1.connected := True;
  //--Sync_Sale;
  //--Sync_Settlement;

  GridClear(grdMain);
  grdMain.RowCount := 2;

  saleorrepay_flag := 1;

  edtTotalMoney.Text := '0';
  edtTotalQuty.Text := '0';
  edtTotalRQuty.Text := '0';

  SaleDiscount := 100;
  lblSaleDiv.Caption := '정상판매';
  lblDiscount.Caption := '(' + FloatToStr(SaleDiscount) + ' %)';
  lblMemberName.Caption := '';
  lblMemberPoint.Caption := '';

  Exchange_pubmoney := 0;
  Credit_salemoney := 0;
  Card_no := '';
  mem_no := '';
  mem_flag := -1;
  mem_name := '';
  mem_point := 0;
  xKeyInFlag := 'S';
  xCashInFlag := 'S';

  btnRegistCancel.OnClick(Self);

  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnSaleAllDiscountClick(Sender: TObject);
var
  i : integer;
begin
  if (Length(Trim(edtInValue.Text)) = 0) or (StrToInt(edtInValue.Text) = 0)
     or (StrToInt(edtInValue.Text) > 100) then begin
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  if grdMain.Cells[0, 1] = '' then begin
    Application.MessageBox('상품이 등록되지 않았습니다.', '확인', MB_OK);
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  SaleDiscount := 100 - StrToInt(edtInValue.Text);
  if SaleDiscount = 0 then begin
    lblSaleDiv.Caption  := '정상판매';
    SaleDiscount := 100;
    lblDiscount.Caption := '(' + FloatToStr(SaleDiscount) + ' %)';
  end else begin
    lblSaleDiv.Caption  := '할인판매';
    lblDiscount.Caption := '(' + FloatToStr(SaleDiscount) + ' %)';
  end;

  with grdMain do begin
    for i := 1 to RowCount-1 do begin
      if Cells[19, i] = '5' then Continue;
      if (SaleDiscount = 0) or (SaleDiscount = 100) then begin
        Floats[2, i] := 0;
        Floats[3, i] := Floats[1, i];
        Ints[11,  i] := 0;
      end else begin
        Floats[2, i] := StrToFloat(edtInValue.Text);
        Floats[3, i] := Round(Floats[1, i] * SaleDiscount / 1000) * 10;
        Ints[11,  i] := 1;
      end;
      Floats[5,  i] := Floats[3, i] * Floats[4, i];
      Floats[10, i] := SaleDiscount;
    end;
    Sum(RowCount-1);
  end;

  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnSaleAllQutyClick(Sender: TObject);
var
  i : integer;
begin
  if (Length(Trim(edtInValue.Text)) = 0) or (StrToInt(edtInValue.Text) = 0) then begin
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;
  if grdMain.Cells[0, 1] = '' then begin
    Application.MessageBox('상품이 등록되지 않았습니다.', '확인', MB_OK);
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  with grdMain do begin
    for i := 1 to RowCount-1 do begin
      Floats[4, i] := StrToInt(edtInValue.Text) * (abs(Floats[4, i]) / Floats[4, i]);
      Floats[5, i] := Floats[3, i] * Floats[4, i];
    end;
    Sum(i);
  end;

  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnSaleCancelClick(Sender: TObject);
var
  n, k : integer;
begin
  if grdMain.Cells[0, 1] = '' then begin
    Application.MessageBox('등록된 상품이 존재하지 않습니다.', '확인', MB_OK);
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;
  if grdMain.Cells[19, grdMain.Row] = '5' then begin
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  with grdMain do begin
    case Ints[8, Row] of
      1 : begin
           Ints[8, Row] := 4;
           //--SelectionColor := SELECTIONCOLOR4;
          end;
      2 : begin
           Application.MessageBox('선택한 도서는 반입된 상태입니다.', '확인', MB_OK);
          end;
      3 : begin
           Ints[8, Row] := 4;
           //--SelectionColor := SELECTIONCOLOR4;
          end;
      4 : begin
           if Cells[1, Row] <> '0' then Ints[8, Row] := 1;
           if Cells[1, Row] = '0' then Ints[8, Row] := 3;
           //--SelectionColor := SELECTIONCOLOR2;
          end;
    end;

    //--Special Adding
    SQLText := 'select goodscode, from_date, to_date, price, event_price, event_rate '
             + 'from event_special '
             + 'where branchcode = ''' + branchcode + ''' '
             + '  and goodscode = ''' + Cells[16, Row] + ''' ';
    with dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
    end;
    if dm1.OraQuery4.RecordCount = 1 then begin
      if (NowDate >= dm1.OraQuery4.fieldbyname('from_date').asstring) and
         (NowDate <= dm1.OraQuery4.fieldbyname('to_date').asstring) then begin
        SQLText := 'select * '
                 + 'from event_specialde '
                 + 'where branchcode = ''' + branchcode + ''' '
                 + '  and goodscode = ''' + dm1.OraQuery4.fieldbyname('goodscode').asstring + ''' ';
        with dm1.OraQuery5 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        for n := 1 to dm1.OraQuery5.RecordCount do begin
          for k := 1 to RowCount-1 do begin
            if Cells[19, k] = '1' then Continue;
            if Cells[16, k] = dm1.OraQuery5.fieldbyname('goodscode1').asstring then begin
              case Ints[8, k] of
                1 : Ints[8, k] := 4;
                3 : Ints[8, k] := 4;
                4 : Ints[8, k] := 1;
              end;
              case Ints[8, k] of
                1, 3 : Font.Style := [];
                   4 : Font.Style := [fsStrikeOut];
              end;
            end;
          end;
          dm1.OraQuery5.Next;
        end;
      end;
    end;
    Sum(Row);
  end;
  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnSaleDelayClick(Sender: TObject);
var
  i, n : integer;
  ReserveCode, ReserveTime : string;
begin
  ServerTime;

  NowDate := FormatDateTime('yyyymmddhhnnss', Now());

  ReserveCode := '';
  if grdMain.Cells[1, 1] = '' then begin  //--보류해제
    TopPanel.Enabled := False;
    MainPanel.Enabled := False;
    DetailPanel.Enabled := False;
    BottomPanel.Enabled := False;
    SaleDeplayPanel.Top := 84;
    SaleDeplayPanel.Left := 151;
    SaleDeplayPanel.Visible := True;

    GridClear(grdMainDelay);
    grdMainDelay.RowCount := 2;
    GridClear(grdDetailDelay);
    grdDetailDelay.RowCount := 2;

    SQLText := 'select * from posip '
             + 'where pos_no like ''' + branchcode + '%'' '
             + 'order by pos_no ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxDelayPosNo.Clear;
      n := 0;
      if RecordCount > 0 then begin
        for i := 0 to RecordCount-1 do begin
          cmbbxDelayPosNo.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('pos_no').AsInteger));
          if FieldByName('pos_no').AsString = posip_pos_no then n := i;
          Next;
        end;
      end;
    end;
    cmbbxDelayPosNo.ItemIndex := n;

    btnDelayFind.OnClick(Self);
  end else begin  //--보류저장
    SQLText := 'select max(reservecode) as MaxNo '
             + 'from salereserve '
             + 'where branchcode = ''' + branchcode + ''' '
             + '  and pos_no = ''' + posip_pos_no + '''';
    with dm1.OraQuery2 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
    end;

    ReserveCode := MakingCode(dm1.OraQuery2.fieldbyname('MaxNo').asstring, '');
    ReserveTime := FormatDateTime('yyyymmddhhnnss', Now());

    dm1.OraSession1.StartTransaction;
    try
      with grdMain do begin
        for i := 1 to RowCount-1 do begin
          SQLText := 'insert into salereserve (branchcode, pos_no, reservecode, '
                   + '  salereserve_index, goodsname, price, buy_rate, dc_price, ea, '
                   + '  sale_money, book_or_not, mileage_rate, salediv_flag, goods_price, '
                   + '  salediscount, event_flag, pubcode, cate1_code, oncate1_code, oncate2_code, '
                   + '  goodscode, bizcode, oncate3_code, special_flag, reserve_time, mem_no, emp_no) '
                   + 'values ('
                   + ' ''' + branchcode + ''', '
                   + ' ''' + posip_pos_no + ''', '
                   + ' ''' + ReserveCode + ''', '
                   + ' '   + IntToStr(i) + ', '
                   + ' ''' + StringReplace(Cells[0, i], '''', '''''', [rfReplaceAll]) + ''', '
                   + ' '   + FloatToStr(Floats[1, i]) + ', '
                   + ' '   + FloatToStr(Floats[2, i]) + ', '
                   + ' '   + FloatToStr(Floats[3, i]) + ', '
                   + ' '   + FloatToStr(Floats[4, i]) + ', '
                   + ' '   + FloatToStr(Floats[5, i]) + ', '
                   + ' ''' + Cells[6, i] + ''', '  //--book_or_not
                   + ' '   + FloatToStr(Floats[7, i]) + ', '
                   + ' ''' + Cells[8, i] + ''', '
                   + ' '   + FloatToStr(Floats[9, i]) + ', '
                   + ' '   + FloatToStr(Floats[10,i]) + ', '
                   + ' ''' + Cells[11, i] + ''', '
                   + ' ''' + Cells[12, i] + ''', '
                   + ' ''' + Cells[13, i] + ''', '
                   + ' '   + Cells[14, i] + ', '
                   + ' '   + Cells[15, i] + ', '
                   + ' ''' + Cells[16, i] + ''', '
                   + ' ''' + Cells[17, i] + ''', '
                   + ' '   + Cells[18, i] + ', '
                   + ' ''' + Cells[19, i] + ''', '
                   + ' ''' + ReserveTime + ''', '
                   + ' ''' + mem_no + ''', '
                   + ' ''' + MainForm.UserCode + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('판매 보류내역이 저장되었습니다.', '확인', MB_OK);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('판매 보류내역이 저장되지 않았습니다.', '확인', MB_OK);
      edtInValue.Clear;
      edtInValue.SetFocus;
      Exit;
    end;

    GridClear(grdMain);
    grdMain.RowCount := 2;

    saleorrepay_flag := 1;

    edtTotalMoney.Text := '0';
    edtTotalQuty.Text := '0';
    edtTotalRQuty.Text := '0';

    SaleDiscount := 100;
    lblSaleDiv.Caption := '정상판매';
    lblDiscount.Caption := '(' + FloatToStr(SaleDiscount) + ' %)';
    lblMemberName.Caption := '';
    lblMemberPoint.Caption := '';

    Exchange_pubmoney := 0;
    Credit_salemoney := 0;
    Card_no := '';
    mem_no := '';
    mem_flag := -1;
    mem_name := '';
    mem_point := 0;
    xKeyInFlag := 'S';
    xCashInFlag := 'S';

    btnRegistCancel.OnClick(Self);

    edtInValue.Clear;
    edtInValue.SetFocus;
  end;
end;

procedure TPM110.btnSaleDiscountClick(Sender: TObject);
var
  New_SaleDiscount : extended;
  n, k :integer;
begin
  if (Length(Trim(edtInValue.Text)) = 0) or (StrToInt(edtInValue.Text) = 0)
     or (StrToInt(edtInValue.Text) > 100) then begin
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  if grdMain.Cells[0, 1] = '' then begin
    Application.MessageBox('상품이 등록되지 않았습니다.', '확인', MB_OK);
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  with grdMain do begin
    New_SaleDiscount := 100 - StrToInt(edtInValue.Text);
    if New_SaleDiscount = 0 then begin
      Floats[2, Row] := 0;
      Floats[3, Row] := Floats[1, Row];
      Ints[11,  Row] := 0;
    end else begin
      Floats[2, Row] := StrToFloat(edtInValue.Text);
      Floats[3, Row] := Round(Floats[1, Row] * New_SaleDiscount / 1000) * 10;
      Ints[11,  Row] := 1;
    end;
    Floats[5, Row] := Floats[3, Row] * Floats[4, Row];
    Floats[10,Row] := New_SaleDiscount;
    if New_SaleDiscount = 0 then Floats[10,Row] := 100;
    Sum(Row);
  end;
  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnSaleQutyClick(Sender: TObject);
var
  n, k : integer;
begin
  if (Length(Trim(edtInValue.Text)) = 0) or (StrToInt(edtInValue.Text) = 0) then begin
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;
  if grdMain.Cells[0, 1] = '' then begin
    Application.MessageBox('상품이 등록되지 않았습니다.', '확인', MB_OK);
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;
  if grdMain.Cells[19, grdMain.Row] = '5' then begin
    edtInValue.Clear;
    edtInValue.SetFocus;
    Exit;
  end;

  with grdMain do begin
    Floats[4, Row] := StrToInt(edtInValue.Text) * (abs(Floats[4, Row]) / Floats[4, Row]);
    Floats[5, Row] := Floats[3, Row] * Floats[4, Row];

    //--Special Adding
    SQLText := 'select goodscode, from_date, to_date, price, event_price, event_rate '
             + 'from event_special '
             + 'where branchcode = ''' + branchcode + ''' '
             + '  and goodscode = ''' + Cells[16, Row] + ''' ';
    with dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
    end;
    if dm1.OraQuery4.RecordCount = 1 then begin
      if (NowDate >= dm1.OraQuery4.fieldbyname('from_date').asstring) and
         (NowDate <= dm1.OraQuery4.fieldbyname('to_date').asstring) then begin
        SQLText := 'select * '
                 + 'from event_specialde '
                 + 'where branchcode = ''' + branchcode + ''' '
                 + '  and goodscode = ''' + dm1.OraQuery4.fieldbyname('goodscode').asstring + ''' ';
        with dm1.OraQuery5 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        for n := 1 to dm1.OraQuery5.RecordCount do begin
          for k := 1 to RowCount-1 do begin
            if Cells[19, k] = '1' then Continue;
            if Cells[16, k] = dm1.OraQuery5.fieldbyname('goodscode1').asstring then begin
              Floats[4, k] := StrToInt(edtInValue.Text) * (abs(Floats[4, k]) / Floats[4, k]);
              Floats[5, k] := Floats[3, k] * Floats[4, k];
            end;
          end;
          dm1.OraQuery5.Next;
        end;
      end;
    end;
    Sum(Row);
  end;

  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnSignPadPhoneClick(Sender: TObject);
var
  i : integer;
begin
{
  for i := 1 to 2 do PinData[i] := AllocMem(50);

  nValue := FDIK_Initialize();
  nValue := FD_SetKeyboardCommand(2, 119, '등록(F8)', 13, '취소(Enter)');
  nValue := FD_PinPADService('2', '0', '', '전화번호를', '입력하세요');
  if nValue = 0 then begin
    nValue := FD_GetPinData(PinData[1], PinData[2]);
    edtSignPadValue.Text := '';
    if (nValue = 0) and (Length(Trim(PinData[1])) <> 0) then begin
      edtSignPadValue.Text := PinData[1];
      btnMemberFindFind.OnClick(Self);
    end else begin
      edtSignPadValue.Text := '';
      edtMemberFindName.setfocus;
    end;
  end else begin
    edtSignPadValue.Text := '';
    edtMemberFindName.setfocus;
  end;

  for i := 1 to 2 do FreeMem(PinData[i]);
  }
end;

procedure TPM110.chkbxMemberSaleDisplayClick(Sender: TObject);
var
  i : integer;
begin
  if chkbxMemberSaleDisplay.Checked then begin
    GridClear(grdMainMember);
    SQLText := 'select b.name, s.sale_date, s.dc_money '
             + 'from (select * from sale where mem_no = ''' + mem_no + ''') s, branch b '
             + 'where s.branchcode = b.branchcode '
//             + '  and s.mem_no = ''' + mem_no + ''' '
             + '  and s.sale_date between ''' + FormatDateTime('yyyymmdd', Now()-900) + ''' and ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
             + 'order by s.sale_date desc ';
    with dm1.OraQuery8, grdMainMember do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 2;
      end else begin
        Rowcount := RecordCount+1;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := fieldbyname('name').asstring;
          Cells[1, i] := Copy(fieldbyname('sale_date').asstring, 1, 4) + '-'
                       + Copy(fieldbyname('sale_date').asstring, 5, 2) + '-'
                       + Copy(fieldbyname('sale_date').asstring, 7, 2);
          Floats[2, i] := fieldbyname('dc_money').AsCurrency;
          Next;
        end;
        EndUpdate;
      end;
    end;
  end else begin
    GridClear(grdMainMember);
    grdMainMember.RowCount := 2;
  end;
  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.cmbbxReceptBranchChange(Sender: TObject);
var
  i, n : integer;
begin
  SQLText := 'select * from posip '
           + 'where pos_no like ''' + IntToStr(Integer(cmbbxReceptBranch.Items.Objects[cmbbxReceptBranch.ItemIndex])) + '%'' '
           + 'order by pos_no ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxReceptPos.Clear;
    n := 0;
    if RecordCount > 0 then begin
      cmbbxReceptPos.Items.AddObject('포스전체', TObject(0));
      for i := 1 to RecordCount do begin
        cmbbxReceptPos.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('pos_no').AsInteger));
        //--if FieldByName('branchcode').AsString = MainForm.UserBranchCode then n := i;
        Next;
      end;
    end;
  end;
  cmbbxReceptPos.ItemIndex := 0;
end;

procedure TPM110.ComputeCalulation;
var
  i, j : integer;
  CreditCode, OrderCode : string;
  xMoney : Extended;
begin
  ServerTime;
  NowDate := FormatDateTime('yyyymmddhhnnss', Now());
  Present_Date := Copy(NowDate, 1, 8);
  Present_Time := Copy(NowDate, 9, 6);

  if dm1.OraSession1.connected = False then dm1.OraSession1.connected := True;

  SQLText := 'select Max(salecode) as MaxCode '
           + ' from sale '
           + ' where branchcode = ''' + branchcode + ''' '
           + '   and pos_no = ''' + posip_pos_no + ''' '
           + '   and sale_date = ''' + present_date + '''';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    SaleCode := MakingCode(fieldbyname('MaxCode').asstring, '');
  end;

  dm1.OraSession1.StartTransaction;
  try
    //--Sale(De)
    if SaleOrRepay_Flag = 1 then begin
      Insert_Sale(branchcode,                                           //--지점코드
                  posip_pos_no,                                         //--포스번호
                  salecode,                                             //--판매일련번호
                  present_date,                                         //--판매일자
                  present_time,                                         //--판매시각
                  StrToFloat(Remove_Comma(edtTotalPrice.Text)),         //--SALE_MONEY
                  StrToFloat(Remove_Comma(edtTotalSale.text)) - StrToFloat(Remove_Comma(edtPriceDiscount.Text)), //--DC_MOMEY
                  StrToFloat(Remove_Comma(edtReceiveMoney.Text)),       //--RECEIVE_MONEY
                  StrToFloat(Remove_Comma(edtCashMoney.Text)),          //--CASH_MONEY
                  StrToFloat(Remove_Comma(edtCouponMoney.Text)),        //--COUPON_MONEY
                  StrToFloat(Remove_Comma(edtExchangeMoney.Text)),      //--EXCHANGE_MONEY
                  StrToFloat(Remove_Comma(edtCardMoney.Text)),          //--CARD_MONEY
                  0,                                                    //--CASH_REPAY
                  exchange_pubmoney,                                    //--EXCHANGE_REPAY
                  0,                                                    //--CARD_REPAY
                  credit_salemoney,                                     //--CREDIT_MONEY
                  MainForm.UserCode,                                    //--EMP_NO
                  StrToFloat(Remove_Comma(edtChangeMoney.Text)),        //--RETURN_MONEY
                  mem_no,                                               //--MEM_NO
                  '0',                                                  //--CANCEL_FLAG
                  card_no,                                              //--CARD_NO
                  StrToFloat(Remove_Comma(edtPriceDiscount.Text)),      //--DC_CASH
                  0,                                                    //--COUPON_REPAY
                  StrToFloat(Remove_Comma(edtMileageMoney.Text)),       //--MILEAGE_MONEY
                  0);                                                   //--MILEAGE_REPAY
      with grdMain do begin
        for i := 1 to RowCount-1 do begin
          if Ints[8, i] = 4 then Floats[5, i] := 0;
          Insert_SaleDe(branchcode,                     //--branchcode
                        posip_pos_no,                   //--pos_no
                        salecode,                       //--salecode
                        present_date,                   //--sale_date
                        i,                              //--salede_index
                        Cells[16, i],                   //--goodscode
                        IntToStr(Ints[8, i]),           //--salediv_flag
                        parsing_goodsname(Cells[0, i]), //--goodsname
                        Floats[4, i],                   //--ea
                        Floats[1, i],                   //--price
                        Floats[3, i],                   //--dc_price
                        Floats[9, i],                   //--goods_price
                        Floats[5, i],                   //--sale_money
                        IntToStr(ints[11, i]));         //--event_flag
        end;
      end;
    end else begin
      Insert_Sale(branchcode,                                           //--지점코드
                  posip_pos_no,                                         //--포스번호
                  salecode,                                             //--판매일련번호
                  present_date,                                         //--판매일자
                  present_time,                                         //--판매시각
                  (-1)*StrToFloat(Remove_Comma(edtTotalPrice.Text)),   //--SALE_MONEY
                  (-1)*StrToFloat(Remove_Comma(edtTotalSale.Text)),    //--DC_MOMEY
                  0,                                                    //--RECEIVE_MONEY
                  0,                                                    //--CASH_MONEY
                  0,                                                    //--COUPON_MONEY
                  0,                                                    //--EXCHANGE_MONEY
                  0,                                                    //--CARD_MONEY
                  StrToFloat(Remove_Comma(edtCashMoney.Text)),          //--CASH_REPAY
                  StrToFloat(Remove_Comma(edtExchangeMoney.Text)),      //--EXCHANGE_REPAY
                  StrToFloat(Remove_Comma(edtCardMoney.Text)),          //--CARD_REPAY
                  0,                                                    //--CREDIT_MONEY
                  MainForm.UserCode,                                    //--EMP_NO
                  0,                                                    //--RETURN_MONEY
                  mem_no,                                               //--MEM_NO
                  '0',                                                  //--CANCEL_FLAG
                  card_no,                                              //--CARD_NO
                  0,                                                    //--DC_CASH
                  StrToFloat(Remove_Comma(edtCouponMoney.Text)),        //--COUPON_REPAY
                  0,                                                    //--MILEAGE_MONEY
                  StrToFloat(Remove_Comma(edtMileageMoney.Text)));      //--MILEAGE_REPAY
      with grdMain do begin
        for i := 1 to RowCount-1 do begin
          if Ints[8, i] = 4 then Floats[5, i] := 0;
          Insert_SaleDe(branchcode,                     //--branchcode
                        posip_pos_no,                   //--pos_no
                        salecode,                       //--salecode
                        present_date,                   //--sale_date
                        i,                              //--salede_index
                        Cells[16,i],                    //--goodscode
                        IntToStr(Ints[8, i]),           //--salediv_flag
                        parsing_goodsname(Cells[0, i]), //--goodsname
                        Floats[4, i],                   //--ea
                        Floats[1, i],                   //--price
                        Floats[3, i],                   //--dc_price
                        Floats[9, i],                   //--goods_price
                        Floats[5, i],                   //--sale_money
                        IntToStr(ints[11, i]));         //--event_flag
        end;
      end;
    end;

    //--Credit
    if SaleOrRepay_Flag = 1 then begin
      if Credit_SaleMoney <> 0 then begin
        SQLText := 'select Max(CreditCode) as MaxCode from credit '
                 + 'where branchcode = ''' + branchcode + ''' '
                 + '  and creditcode like ''' + present_date + '%''';
        with dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          CreditCode := MakingCode(fieldbyname('MaxCode').asstring, '');
        end;

        Insert_Credit(branchcode,                 //--branchcode
                      creditcode,                 //--creditcode
                      credit_name,                //--name
                      credit_tel,                 //--tel
                      credit_salemoney,           //--credit_money
                      Copy(credit_expecteddate, 1, 8),  //--expected_date
                      credit_memo,                //--memo
                      '1',                        //--credit_flag
                      MainForm.UserCode,          //--emp_no
                      posip_pos_no,               //--pos_no
                      salecode,                   //--salecode
                      MainForm.UserCode,          //--mod_empno
                      present_date,               //--mod_date
                      credit_salemoney,           //--rest_money
                      StrToFloat(Remove_Comma(edtCashMoney.Text)),         //--cash_money
                      StrToFloat(Remove_Comma(edtCouponMoney.Text)),       //--coupon_money
                      StrToFloat(Remove_Comma(edtExchangeMoney.Text)),     //--exchange_money
                      StrToFloat(Remove_Comma(edtCardMoney.Text)),         //--card_money
                      0,                          //--carryin_money
                      0);                         //--return_money
        j := 1;
        with grdMain do begin
          for i := 1 to RowCount-1 do begin
            if Ints[8, i] = 4 then Continue;
            Insert_CreditDe(creditcode,                //--creditcode
                            branchcode,                //--branchcode
                            j,                         //--goods_index
                            Cells[16, i],              //--goodscode
                            parsing_goodsname(cells[0, i]), //--name
                            Floats[4, i],               //--ea
                            Floats[1, i],               //--price
                            Floats[3, i],               //--dc_price
                            Floats[5, i],               //--salemoney
                            Ints[8, i]);                //--salediv_flag
            inc(j);
          end;
        end;
      end;
    end;

    //--MemberManage
    if SaleOrRepay_Flag = 1 then begin
      if Length(mem_no) = 11 then begin
        if StrToFloat(Remove_Comma(edtTodayMileage.Text)) > 0 then begin  //--Point Plus
          SQLText := 'update membermanage set '
                   + '  point = point + ' + Remove_Comma(edtTodayMileage.Text) + ' '
                   + 'where mem_no = ''' + mem_no + ''' ';
          with dm1.OraQuery4 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;

          SQLText := 'select max(to_number(order_no)) order_no from accumulation '
                   + ' where write_date = ''' + present_date + ''' ';
          with dm1.OraQuery4 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if fieldbyname('order_no').asstring = '' then begin
              OrderCode := '1';
            end else begin
              OrderCode := IntToStr(fieldbyname('order_no').asinteger+1);
            end;
          end;
          SQLText := 'insert into accumulation (mem_no, write_date, order_no, '
                   + '  save_or_use, branchcode, lay, pos_no, salecode) '
                   + ' values ( '
                   + ' ''' + mem_no + ''', '
                   + ' ''' + present_date + ''', '
                   + ' ''' + OrderCode + ''', '
                   + ' ''0'', '
                   + ' ''' + branchcode + ''', '
                   + ' '   + Remove_Comma(edtTodayMileage.Text) + ', '
                   + ' ''' + posip_pos_no + ''', '
                   + ' ''' + salecode + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
        if StrToFloat(Remove_Comma(edtMileageMoney.Text)) > 0 then begin  //--Point Use
          SQLText := 'update membermanage set '
                   + '  point = point - ' + Remove_Comma(edtMileageMoney.Text) + ' '
                   + 'where mem_no = ''' + mem_no + ''' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;

          SQLText := 'select max(to_number(order_no)) order_no from accumulation '
                   + ' where write_date = ''' + present_date + ''' ';
          with dm1.OraQuery4 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if fieldbyname('order_no').asstring = '' then begin
              OrderCode := '1';
            end else begin
              OrderCode := IntToStr(fieldbyname('order_no').asinteger+1);
            end;
          end;
          SQLText := 'insert into accumulation (mem_no, write_date, order_no, '
                   + '  save_or_use, branchcode, lay, pos_no, salecode) '
                   + ' values ( '
                   + ' ''' + mem_no + ''', '
                   + ' ''' + present_date + ''', '
                   + ' ''' + OrderCode + ''', '
                   + ' ''1'', '
                   + ' ''' + branchcode + ''', '
                   + ' '   + Remove_Comma(edtMileageMoney.Text) + ', '
                   + ' ''' + posip_pos_no + ''', '
                   + ' ''' + salecode + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;
    end else begin
      if Length(mem_no) = 11 then begin
        if StrToFloat(Remove_Comma(edtTodayMileage.Text)) > 0 then begin  //--Point Plus
          SQLText := 'update membermanage set '
                   + '  point = point - ' + Remove_Comma(edtTodayMileage.Text) + ' '
                   + 'where mem_no = ''' + mem_no + ''' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;

          SQLText := 'select max(to_number(order_no)) order_no '
                   + 'from accumulation '
                   + 'where write_date = ''' + present_date + '''';
          with dm1.OraQuery4 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if fieldbyname('order_no').asstring = '' then
              ordercode := '1'
            else begin
              ordercode := inttostr(fieldbyname('order_no').asinteger+1);
            end;
          end;
          SQLText := 'insert into accumulation (mem_no, write_date, order_no, '
                   + '  save_or_use, branchcode, lay, pos_no, salecode ) '
                   + ' values ( '
                   + ' ''' + mem_no + ''', '
                   + ' ''' + present_date + ''', '
                   + ' ''' + ordercode + ''', '
                   + ' ''0'', '
                   + ' ''' + branchcode + ''', '
                   + FloatToStr((-1) * StrToFloat(Remove_Comma(edtTodayMileage.Text))) + ', '
                   + ' ''' + posip_pos_no + ''', '
                   + ' ''' + salecode + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;

        if StrToFloat(Remove_Comma(edtMileageMoney.Text)) > 0 then begin  //--Point Use
          SQLText := 'update membermanage set '
                   + '  point = point + ' + Remove_Comma(edtMileageMoney.Text) + ' '
                   + 'where mem_no = ''' + mem_no + '''';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;

          SQLText := 'select max(to_number(order_no)) order_no '
                   + 'from accumulation '
                   + 'where write_date = ''' + present_date + '''';
          with dm1.OraQuery4 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if fieldbyname('order_no').asstring = '' then
              ordercode := '1'
            else begin
              ordercode := inttostr(fieldbyname('order_no').asinteger+1);
            end;
          end;
          SQLText := 'insert into accumulation (mem_no, write_date, order_no, '
                   + '  save_or_use, branchcode, lay, pos_no, salecode ) '
                   + ' values ( '
                   + ' ''' + mem_no + ''', '
                   + ' ''' + present_date + ''', '
                   + ' ''' + ordercode + ''', '
                   + ' ''1'', '
                   + ' ''' + branchcode + ''', '
                   + FloatToStr((-1) * StrToFloat(Remove_Comma(edtMileageMoney.Text))) + ', '
                   + ' ''' + posip_pos_no + ''', '
                   + ' ''' + salecode + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Receipt_No := posip_uni_no + Copy(SaleCode, 3, 10);
  except
    dm1.OraSession1.RollBack;
    //--TempSale(De)
    if dm1.OraSession1.connected = False then dm1.OraSession1.connected := True;
    dm1.OraSession1.StartTransaction;
    try
      if SaleOrRepay_Flag = 1 then begin
        SQLText := 'select max(salecode) from tempsale '
                 + ' where branchcode = ''' + branchcode + ''' '
                 + '   and pos_no = ''' + posip_pos_no + ''' '
                 + '   and sale_date = ''' + present_date + '''';
        with dm1.OraQuery1 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        SaleCode := MakingCode(dm1.OraQuery1.fieldbyname('Max(SaleCode)').asstring, '');

        Insert_TempSale
                     (branchcode,                                           //--지점코드
                      posip_pos_no,                                         //--포스번호
                      salecode,                                             //--판매일련번호
                      present_date,                                         //--판매일자
                      present_time,                                         //--판매시각
                      StrToFloat(Remove_Comma(edtTotalPrice.Text)),         //--SALE_MONEY
                      StrToFloat(Remove_Comma(edtTotalSale.Text)) - StrToFloat(Remove_Comma(edtPriceDiscount.Text)), //--DC_MOMEY
                      StrToFloat(Remove_Comma(edtReceiveMoney.Text)),       //--RECEIVE_MONEY
                      StrToFloat(Remove_Comma(edtCashMoney.Text)),          //--CASH_MONEY
                      StrToFloat(Remove_Comma(edtCouponMoney.Text)),        //--COUPON_MONEY
                      StrToFloat(Remove_Comma(edtExchangeMoney.Text)),      //--EXCHANGE_MONEY
                      StrToFloat(Remove_Comma(edtCardMoney.Text)),          //--CARD_MONEY
                      0,                                                    //--CASH_REPAY
                      exchange_pubmoney,                                    //--EXCHANGE_REPAY
                      0,                                                    //--CARD_REPAY
                      credit_salemoney,                                     //--CREDIT_MONEY
                      MainForm.UserCode,                                    //--EMP_NO
                      StrToFloat(Remove_Comma(edtChangeMoney.Text)),        //--RETURN_MONEY
                      mem_no,                                               //--MEM_NO
                      '0',                                                  //--CANCEL_FLAG
                      card_no,                                              //--CARD_NO
                      StrToFloat(Remove_Comma(edtPriceDiscount.Text)),      //--DC_CASH
                      0,                                                    //--COUPON_REPAY
                      StrToFloat(Remove_Comma(edtMileageMoney.Text)),       //--MILEAGE_MONEY
                      0);                                                   //--MILEAGE_REPAY
        with grdMain do begin
          for i := 1 to RowCount-1 do begin
            if Ints[8, i] = 4 then Floats[5, i] := 0;
            Insert_TempSaleDe
                         (branchcode,                     //--branchcode
                          posip_pos_no,                   //--pos_no
                          salecode,                       //--salecode
                          present_date,                   //--sale_date
                          i,                              //--salede_index
                          Cells[16, i],                    //--goodscode
                          IntToStr(ints[8, i]),           //--salediv_flag
                          parsing_goodsname(cells[0, i]), //--goodsname
                          Floats[4, i],                   //--ea
                          Floats[1, i],                   //--price
                          Floats[3, i],                   //--dc_price
                          Floats[9, i],                   //--goods_price
                          Floats[5, i],                   //--sale_money
                          IntToStr(ints[11, i]));         //--event_flag

          end;
        end;
      end else begin
        SQLText := 'select max(salecode) from tempsale '
                 + ' where branchcode = ''' + branchcode + ''' '
                 + '   and pos_no = ''' + posip_pos_no + ''' '
                 + '   and sale_date = ''' + present_date + '''';
        with dm1.OraQuery1 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        SaleCode := MakingCode(dm1.OraQuery1.fieldbyname('Max(SaleCode)').asstring, '');

        Insert_TempSale
                 (branchcode,                                          //--지점코드
                  posip_pos_no,                                        //--포스번호
                  salecode,                                            //--판매일련번호
                  present_date,                                        //--판매일자
                  present_time,                                        //--판매시각
                  (-1)*StrToFloat(Remove_Comma(edtTotalPrice.Text)),   //--SALE_MONEY
                  (-1)*StrToFloat(Remove_Comma(edtTotalSale.Text)),    //--DC_MOMEY
                  0,                                                   //--RECEIVE_MONEY
                  0,                                                   //--CASH_MONEY
                  0,                                                   //--COUPON_MONEY
                  0,                                                   //--EXCHANGE_MONEY
                  0,                                                   //--CARD_MONEY
                  StrToFloat(Remove_Comma(edtCashMoney.Text)),         //--CASH_REPAY
                  StrToFloat(Remove_Comma(edtExchangeMoney.Text)),     //--EXCHANGE_REPAY
                  StrToFloat(Remove_Comma(edtCardMoney.Text)),         //--CARD_REPAY
                  0,                                                   //--CREDIT_MONEY
                  MainForm.UserCode,                                   //--EMP_NO
                  0,                                                   //--RETURN_MONEY
                  mem_no,                                              //--MEM_NO
                  '0',                                                 //--CANCEL_FLAG
                  card_no,                                             //--CARD_NO
                  0,                                                   //--DC_CASH
                  StrToFloat(Remove_Comma(edtCouponMoney.Text)),       //--COUPON_REPAY
                  0,                                                   //--MILEAGE_MONEY
                  StrToFloat(Remove_Comma(edtMileageMoney.Text)));     //--MILEAGE_REPAY
        with grdMain do begin
          for i := 1 to RowCount-1 do begin
            if Ints[8, i] = 4 then Floats[5, i] := 0;
            Insert_TempSaleDe
                       (branchcode,                     //--branchcode
                        posip_pos_no,                   //--pos_no
                        salecode,                       //--salecode
                        present_date,                   //--sale_date
                        i,                              //--salede_index
                        Cells[16, i],                   //--goodscode
                        IntToStr(Ints[8, i]),           //--salediv_flag
                        parsing_goodsname(Cells[0, i]), //--goodsname
                        Floats[4, i],                   //--ea
                        Floats[1, i],                   //--price
                        Floats[3, i],                   //--dc_price
                        Floats[9, i],                   //--goods_price
                        Floats[5, i],                   //--sale_money
                        IntToStr(ints[11, i]));         //--event_flag
          end;
        end;
      end;
      dm1.OraSession1.Commit;
    except
      dm1.OraSession1.Rollback;
    end;
    receipt_no := '000000000000';
  end;

  //--Settlement
  if SaleOrRepay_Flag = 1 then begin
    Update_Settlement(branchcode,                                          //--branchcode
                    posip_pos_no,                                          //--pos_no
                    present_date,                                          //--settle_date
                    StrToFloat(Remove_Comma(edtCashMoney.Text)),           //--cash_salemoney
                    0,                                                     //--cash_repay
                    StrToFloat(Remove_Comma(edtCashMoney.Text)),           //--card_salemoney
                    0,                                                     //--card_repay
                    StrToFloat(Remove_Comma(edtCouponMoney.Text)),         //--coupon_salemoney
                    0,                                                     //--coupon_repay
                    StrToFloat(Remove_Comma(edtExchangeMoney.Text)),       //--exchange_salemoney
                    exchange_pubmoney,                                     //--exchange_pubmoney
                    StrToFloat(Remove_Comma(edtMileageMoney.Text)),        //--mileage_salemoney
                    0,                                                     //--mileage_repay
                    credit_salemoney,                                      //--credit_salemoney
                    0,                                                     //--credit_carryin_money
                    0,                                                     //--credit_inbankmoney
                    StrToFloat(Remove_Comma(edtTotalPrice.Text)),          //--total_salemoney
                    StrToFloat(Remove_Comma(edtTotalSale.Text)),           //--dc_salemoney
                    StrToFloat(Remove_Comma(edtChangeMoney.Text)),         //--return_money
                    StrToFloat(Remove_Comma(edtPriceDiscount.Text)),       //--discount_money
                    0,                                                     //--cancel_salemoney
                    MainForm.UserCode);                                    //--emp_no
  end else begin
    Update_Settlement(branchcode,                                          //--branchcode
                    posip_pos_no,                                          //--pos_no
                    present_date,                                          //--settle_date
                    0,                                                     //--cash_salemoney
                    StrToFloat(Remove_Comma(edtCashMoney.Text)),           //--cash_repay
                    0,                                                     //--card_salemoney
                    StrToFloat(Remove_Comma(edtCardMoney.Text)),           //--card_repay
                    0,                                                     //--coupon_salemoney
                    StrToFloat(Remove_Comma(edtCouponMoney.Text)),         //--coupon_repay
                    0,                                                     //--exchange_salemoney
                    StrToFloat(Remove_Comma(edtExchangeMoney.Text)),       //--exchange_pubmoney
                    0,                                                     //--mileage_salemoney
                    StrToFloat(Remove_Comma(edtMileageMoney.Text)),        //--mileage_repay
                    0,                                                     //--credit_salemoney
                    0,                                                     //--credit_carryin_money
                    0,                                                     //--credit_inbankmoney
                    (-1) * StrToFloat(Remove_Comma(edtTotalPrice.Text)),   //--total_salemoney
                    (-1) * StrToFloat(Remove_Comma(edtTotalSale.Text)),    //--dc_salemoney
                    0,                                                     //--return_money
                    0,                                                     //--discount_money
                    0,                                                     //--cancel_salemoney
                    MainForm.UserCode);                                    //--emp_no
  end;
  if posip_print_flag = 0 then begin
    PosPrintReceipt;
    //--posprint_barcode(receipt_no);
  end;

  if dm1.OraSession1.connected = False then dm1.OraSession1.connected := True;
  //--Sync_Sale;
  //--Sync_Settlement;

  GridClear(grdMain);
  with grdMain do begin
    RowCount := 2;
    SelectionColor := SELECTIONCOLOR1;
  end;

  SaleOrRepay_flag := 1;

  SaleDiscount := 100;
  lblSaleDiv.Caption := '정상판매';
  lblDiscount.Caption := '(' + FloatToStr(SaleDiscount) + ' %)';
  lblMemberName.Caption := '';
  lblMemberPoint.Caption := '';

  Exchange_PubMoney := 0;
  Credit_SaleMoney := 0;
  Card_No := '';
  mem_no := '';
  mem_flag := -1;
  mem_name := '';
  mem_point := 0;
  mem_milage := 0;
  xKeyInFlag := 'S';
  xCashInFlag := 'S';

  btnRegistCancel.OnClick(Self);
end;

procedure TPM110.btnGoodsFindFind2Click(Sender: TObject);
var
  xKind : string;
begin
  if (edtGoodsFindGoodsName.Text = '') and (edtGoodsFindPubName.Text = '') and
     (edtGoodsFindWriter.Text = '') and (edtGoodsFindGoodsCode.Text = '') then begin
    Application.MessageBox('검색어를 입력하시기 바랍니다.', '확인', MB_OK);
    edtGoodsFindGoodsName.SetFocus;
    Exit;
  end;

  xKind := '2';
  GoodsFindDataFetch(xKind);
end;

procedure TPM110.btnGoodsFindFind3Click(Sender: TObject);
var
  xKind : string;
begin
  if (edtGoodsFindGoodsName.Text = '') and (edtGoodsFindPubName.Text = '') and
     (edtGoodsFindWriter.Text = '') and (edtGoodsFindGoodsCode.Text = '') then begin
    Application.MessageBox('검색어를 입력하시기 바랍니다.', '확인', MB_OK);
    edtGoodsFindGoodsName.SetFocus;
    Exit;
  end;

  xKind := '3';
  GoodsFindDataFetch(xKind);
end;

procedure TPM110.btnGoodsFindFindClick(Sender: TObject);
var
  xKind : string;
begin
  if (edtGoodsFindGoodsName.Text = '') and (edtGoodsFindPubName.Text = '') and
     (edtGoodsFindWriter.Text = '') and (edtGoodsFindGoodsCode.Text = '') then begin
    Application.MessageBox('검색어를 입력하시기 바랍니다.', '확인', MB_OK);
    edtGoodsFindGoodsName.SetFocus;
    Exit;
  end;

  xKind := '1';
  GoodsFindDataFetch(xKind);
end;

procedure TPM110.btnMemberSelectCancelClick(Sender: TObject);
begin
  MemberFindPanel.Visible := False;
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  DetailPanel.Enabled := True;
  BottomPanel.Enabled := True;

  mem_no := '';
  mem_name := '';
  mem_flag := -1;
  mem_point := 0;
  mem_milage := 0;
  mem_totalbuy := 0;
  mem_monbuy := 0;
  mem_lastdate := '';

  lblSaleDiv.Caption  := '정상판매';
  lblDiscount.Caption := '(' + FloatToStr(SaleDiscount) + ' %)';
  lblMemberName.Caption := '';
  lblMemberPoint.Caption := '';

  GridClear(grdMainMember);
  grdMainMember.RowCount := 2;

  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnMemberSelectClick(Sender: TObject);
var
  i : integer;
begin
  MemberFindPanel.Visible := False;
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  DetailPanel.Enabled := True;
  BottomPanel.Enabled := True;
  chkbxMemberSaleDisplay.Checked := False;

  xKeyInFlag := 'S';
  xCashInFlag := 'S';

  mem_no := '';
  mem_name := '';
  mem_flag := -1;
  mem_point := 0;
  mem_milage := 0;
  mem_totalbuy := 0;
  mem_monbuy := 0;
  mem_lastdate := '';

  lblSaleDiv.Caption  := '정상판매';
  lblDiscount.Caption := '(' + FloatToStr(SaleDiscount) + ' %)';
  lblMemberName.Caption := '';
  lblMemberPoint.Caption := '';

  with grdMemberList do begin
    mem_no := Cells[1, Row];
    mem_name := Cells[0, Row];
    mem_flag := Ints[9, Row];
    mem_milage := Floats[7, Row];
    mem_totalbuy := Floats[8, Row];
    mem_monbuy := Floats[11, Row];
    mem_lastdate := Cells[12, Row];
  end;

  if mem_flag = 1 then begin
    mem_point := 10;
    lblSaleDiv.Caption  := '우수회원';
    lblDiscount.Caption := '(90 %)';
    lblMemberName.Caption := '회원명 : ' + mem_name;
    lblMemberPoint.Caption := '(적립: ' + Add_Comma(CurrToStr(mem_milage)) + '점)';
  end else if mem_flag = 0 then begin
    mem_point := 5;
    lblSaleDiv.caption  := '일반회원';
    lblDiscount.Caption := '(95 %)';
    lblMemberName.Caption := '회원명 : ' + mem_name;
    lblMemberPoint.Caption := '(적립: ' + Add_Comma(CurrToStr(mem_milage)) + '점)';
  end else begin
    mem_point := 0;
    lblSaleDiv.caption := '정상판매';
    lblDiscount.Caption := '( ' + FloatToStr(SaleDiscount) + ' % )';
    lblMemberName.Caption := '';
    lblMemberPoint.Caption := '';
  end;

  if chkbxMemberSaleDisplay.Checked then begin
    GridClear(grdMainMember);
    SQLText := 'select b.name, s.sale_date, s.dc_money '
             + 'from sale s, branch b '
             + 'where s.branchcode = b.branchcode '
             + '  and s.mem_no = ''' + mem_no + ''' '
             + '  and s.sale_date between ''' + FormatDateTime('yyyymmdd', Now()-90) + ''' and ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
             + 'order by s.sale_date desc ';
    with dm1.OraQuery8, grdMainMember do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 2;
      end else begin
        Rowcount := RecordCount+1;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := fieldbyname('name').asstring;
          Cells[1, i] := Copy(fieldbyname('sale_date').asstring, 1, 4) + '-'
                       + Copy(fieldbyname('sale_date').asstring, 5, 2) + '-'
                       + Copy(fieldbyname('sale_date').asstring, 7, 2);
          Floats[2, i] := fieldbyname('dc_money').AsCurrency;
          Next;
        end;
        EndUpdate;
      end;
    end;
  end;
  Sum(i);
  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnMemberAppendClick(Sender: TObject);
begin
  MemberFindPanel.Enabled := False;

  //--MemberAppendPanel.Top := 260;
  //--MemberAppendPanel.Left := 320;
  MemberAppendPanel.Top := MemberFindPanel.Top + 150;
  MemberAppendPanel.Left := MemberFindPanel.Left + (MemberFindPanel.Width - MemberAppendPanel.Width) div 2;
  MemberAppendPanel.Visible := True;

  edtMemberAppendMemberNo.Clear;
  edtMemberAppendMemberName.Clear;

  edtMemberAppendMemberNo.SetFocus;
end;

procedure TPM110.btnMemberAppendRegistCancelClick(Sender: TObject);
begin
  MemberAppendPanel.Visible := False;
  MemberFindPanel.Enabled := True;
  edtMemberFindNo.SetFocus;
end;

procedure TPM110.btnMemberAppendRegistClick(Sender: TObject);
var
  xDiv : string;
begin
  if Length(edtMemberAppendMemberNo.Text) = 0 then begin
    Application.MessageBox('회원번호는 필수 입력사항입니다.', '확인', MB_OK);
    edtMemberAppendMemberNo.SetFocus;
    Exit;
  end;
  if Length(edtMemberAppendMemberName.Text) = 0 then begin
    Application.MessageBox('회원성명은 필수 입력사항입니다.', '확인', MB_OK);
    edtMemberAppendMemberName.SetFocus;
    Exit;
  end;

  xDiv := '0';

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'insert into membermanage (mem_no, name, div) '
             + 'values ('
             + ' ''' + edtMemberAppendMemberNo.Text + ''', '
             + ' ''' + edtMemberAppendMemberName.Text + ''', '
             + ' ''' + xDiv + ''') ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    dm1.OraSession1.Commit;

    MemberAppendPanel.Visible := False;
    MemberFindPanel.Enabled := True;
    edtMemberFindNo.Text := edtMemberAppendMemberNo.Text;
    btnMemberFindFind.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('회원정보 등록에 실패하였습니다.', '확인', MB_OK);
  end;
end;

procedure TPM110.btnMemberFindFindClick(Sender: TObject);
var
  i : integer;
begin
  edtMemberFindNo.Text := StringReplace(edtMemberFindNo.Text, '*', '', [rfReplaceAll]);

  SQLText := 'select name, id, birth, tel, hp, total_buy, mon_buy, '
           + '  point, u_date, mem_no, div, last_date '
           + 'from membermanage ';
  if (Length(edtMemberFindName.Text) <> 0) and (Length(edtMemberFindTel.Text) <> 0) then begin
    SQLText := SQLText
           + 'where name like ''' + edtMemberFindName.Text + '%'' '
           + '  and (tel like ''%' + edtMemberFindTel.Text + ''' '
           + '   or  hp like ''%' + edtMemberFindTel.Text + ''') ';
  end else begin
    if Length(edtMemberFindName.text) <> 0 then begin
      SQLText := SQLText
           + 'where name like ''' + edtMemberFindName.Text + '%'' ';
    end else if Length(edtMemberFindNo.Text) <> 0 then begin
      if Length(edtMemberFindNo.Text) = 11 then begin
        SQLText := SQLText
           + 'where mem_no = ''' + edtMemberFindNo.Text + ''' ';
      end else begin
        SQLText := SQLText
           + 'where mem_oldno = ''' + edtMemberFindNo.Text + ''' ';
      end;
    end else if Length(edtSignPadValue.Text) <> 0 then begin
      SQLText := SQLText
           + 'where replace(tel,''-'','''') = ''' + Trim(edtSignPadValue.Text) + ''' '
           + '   or replace(hp,''-'','''') = ''' + Trim(edtSignPadValue.Text) + ''' ';
    end else begin
      SQLText := SQLText
           + 'where replace(tel,''-'','''') like ''%' + Trim(edtMemberFindTel.Text) + ''' '
           + '   or replace(hp,''-'','''') like ''%' + Trim(edtMemberFindTel.Text) + ''' ';
    end;
  end;
  SQLText := SQLText + 'order by birth, name, id, div ';
  with dm1.OraQuery8, grdMemberList do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Application.MessageBox('회원정보가 존재하지 않습니다.', '확인', MB_OK);
      edtMemberFindName.Clear;
      edtMemberFindNo.Clear;
      edtMemberFindTel.Clear;
      edtMemberFindName.SetFocus;
      Exit;
    end;
    Rowcount := RecordCount+1;

    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := fieldbyname('name').asstring;
      Cells[1, i] := fieldbyname('mem_no').asstring;
      Cells[2, i] := fieldbyname('id').asstring;
      if Length(fieldbyname('birth').asstring) = 0 then begin
        Cells[3, i] := '';
      end else begin
        Cells[3, i] := Copy(fieldbyname('birth').asstring, 1, 4) + '-'
                     + Copy(fieldbyname('birth').asstring, 5, 2) + '-'
                     + Copy(fieldbyname('birth').asstring, 7, 2);
      end;
      Cells[4, i] := fieldbyname('tel').asstring;
      Cells[5, i] := fieldbyname('hp').asstring;
      if Length(fieldbyname('div').asstring) = 0 then begin
        Cells[6, i] := '일반회원';
      end else begin
        if fieldbyname('div').asinteger = 0 then begin
          Cells[6, i] := '일반회원';
        end else begin
          Cells[6, i] := 'VIP회원';
        end;
      end;
      Floats[7, i] := fieldbyname('point').ascurrency;
      Floats[8, i] := fieldbyname('total_buy').ascurrency;
      if Length(fieldbyname('div').asstring) = 0 then begin
        Ints[9, i] := 0;
      end else begin
        Ints[9, i] := fieldbyname('div').asinteger;
      end;
      Floats[10,i] := fieldbyname('mon_buy').ascurrency;
      Cells[11, i] := fieldbyname('last_date').asstring;
      Next;
    end;
    EndUpdate;
  end;
  grdMemberList.SetFocus;
end;

procedure TPM110.btnReceiptAppendCancelClick(Sender: TObject);
begin
  ReceiptFindPanel.Visible := False;
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  DetailPanel.Enabled := True;
  BottomPanel.Enabled := True;
  edtInValue.Clear;
  edtInValue.SetFocus;
end;

procedure TPM110.btnReceiptAppendCardClick(Sender: TObject);
var
  i, iRow : integer;
  xSaleCode, xPosNo, xMemNo : string;
begin
  ReceiptFindPanel.Visible := False;
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  DetailPanel.Enabled := True;
  BottomPanel.Enabled := True;

  xSaleCode := grdSaleList.Cells[7, grdSaleList.Row];
  xPosNo := grdSaleList.Cells[8, grdSaleList.Row];
  xMemNo := grdSaleList.Cells[9, grdSaleList.Row];

  xKeyInFlag := 'S';
  xCashInFlag := 'S';

  lblSaleDiv.Caption  := '정상판매';
  lblDiscount.Caption := '( ' + FloatToStr(SaleDiscount) + ' % )';
  lblMemberName.Caption := '';
  lblMemberPoint.Caption := '';

  GridClear(grdMain);
  SQLText := 'select * from salede '
           + 'where branchcode = ''' + branchcode + ''' '
           + '  and pos_no = ''' + xPosNo + ''' '
           + '  and salecode = ''' + xSaleCode + ''' '
           + 'order by salede_index ';
  with grdMain, dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount + 1;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0,  i] := Align_GoodsName(fieldbyname('goodsname').asstring,35);
      Floats[1, i] := fieldbyname('price').ascurrency;
      Floats[2, i] := 0;
      Floats[3, i] := fieldbyname('dc_price').ascurrency;
      Floats[4, i] := (-1) * fieldbyname('ea').ascurrency;
      Floats[5, i] := Floats[3, i] * Floats[4, i];  //--fieldbyname('sale_money').ascurrency;
      if (Floats[1, i] <> 0) and (Floats[3, i] <> 0) then begin
        Floats[2,i] := 100 - (Floats[3, i] / floats[1, i] * 100);
      end;
      Cells[8,  i] := '2'; //--fieldbyname('salediv_flag').asstring;
      Floats[9, i] := fieldbyname('goods_price').ascurrency;
      Floats[10,i] := Floats[2, i];
      if Floats[2, i] = 0 then Floats[10,i] := 100;
      Ints[11,  i] := fieldbyname('event_flag').asinteger;

      SQLText := 'select * from goods where goodscode = ''' + fieldbyname('goodscode').asstring + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      Cells[12, i] := dm1.OraQuery8.fieldbyname('pubcode').asstring;
      Cells[13, i] := dm1.OraQuery8.fieldbyname('cate1_code').asstring;
      Cells[14, i] := dm1.OraQuery8.fieldbyname('oncate1_code').asstring;
      Cells[15, i] := dm1.OraQuery8.fieldbyname('oncate2_code').asstring;
      Cells[16, i] := dm1.OraQuery8.fieldbyname('goodscode').asstring;
      Cells[18, i] := dm1.OraQuery8.fieldbyname('oncate3_code').asstring;

      SQLText := 'select bd.buy_rate, bd.bizcode '
               + ' from bizde bd, main_biz mb '
               + ' where bd.bizcode = mb.bizcode '
               + '   and bd.branchcode = ''' + branchcode + ''' '
               + '   and mb.branchcode = bd.branchcode '
               + '   and mb.pubcode = ''' + dm1.OraQuery8.fieldbyname('pubcode').asstring + ''' ';
      with dm1.OraQuery9 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      Cells[17, i] := dm1.OraQuery9.fieldbyname('bizcode').asstring;

      Cells[19, i] := '1';  //--event_special_flag 1:normal 5:special_event
      if (fieldbyname('sale_money').AsCurrency = 0) and (fieldbyname('dc_price').AsCurrency = 0) then begin
        Cells[19, i] := '5';
      end;

      iRow := i;
      Next;
    end;
    EndUpdate;
    SelectRows(1, 1);
    Sum(iRow);

    if xMemNo <> '' then begin
      SQLText := 'select * from membermanage where mem_no = ''' + xMemNo + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          mem_no := fieldbyname('mem_no').asstring;
          mem_name := fieldbyname('name').asstring;
          mem_flag := fieldbyname('div').asinteger;
          mem_milage := fieldbyname('point').ascurrency;
          mem_totalbuy := fieldbyname('total_buy').ascurrency;
          mem_monbuy := fieldbyname('mon_buy').ascurrency;
          mem_lastdate := fieldbyname('last_date').asstring;
        end else begin
          mem_no := '';
          mem_name := '';
          mem_flag := -1;
          mem_point := 0;
          mem_milage := 0;
          mem_totalbuy := 0;
          mem_monbuy := 0;
          mem_lastdate := '';
        end;
      end;
    end;
    if mem_flag = 1 then begin
      mem_point := 10;
      lblSaleDiv.Caption  := '우수회원';
      lblDiscount.Caption := '(90 %)';
      lblMemberName.Caption := '회원명 : ' + mem_name;
      lblMemberPoint.Caption := '(적립: ' + Add_Comma(CurrToStr(mem_milage)) + '점)';
    end else if mem_flag = 0 then begin
      mem_point := 5;
      lblSaleDiv.caption  := '일반회원';
      lblDiscount.Caption := '(95 %)';
      lblMemberName.Caption := '회원명 : ' + mem_name;
      lblMemberPoint.Caption := '(적립: ' + Add_Comma(CurrToStr(mem_milage)) + '점)';
    end else begin
      mem_point := 0;
      lblSaleDiv.caption := '정상판매';
      lblDiscount.Caption := '( ' + FloatToStr(SaleDiscount) + ' % )';
      lblMemberName.Caption := '';
      lblMemberPoint.Caption := '';
    end;
    edtInValue.Clear;
    edtInValue.SetFocus;
  end;
end;

procedure TPM110.btnReceiptAppendClick(Sender: TObject);
var
  i, iRow : integer;
  xSaleCode, xPosNo, xMemNo : string;
begin
  ReceiptFindPanel.Visible := False;
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  DetailPanel.Enabled := True;
  BottomPanel.Enabled := True;

  xSaleCode := grdSaleList.Cells[7, grdSaleList.Row];
  xPosNo := grdSaleList.Cells[8, grdSaleList.Row];
  xMemNo := grdSaleList.Cells[9, grdSaleList.Row];

  xKeyInFlag := 'S';
  xCashInFlag := 'S';

  lblSaleDiv.Caption  := '정상판매';
  lblDiscount.Caption := '( ' + FloatToStr(SaleDiscount) + ' % )';
  lblMemberName.Caption := '';
  lblMemberPoint.Caption := '';

  GridClear(grdMain);
  SQLText := 'select * from salede '
           + 'where branchcode = ''' + branchcode + ''' '
           + '  and pos_no = ''' + xPosNo + ''' '
           + '  and salecode = ''' + xSaleCode + ''' '
           + 'order by salede_index ';
  with grdMain, dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount + 1;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0,  i] := Align_GoodsName(fieldbyname('goodsname').asstring,35);
      Floats[1, i] := fieldbyname('price').ascurrency;
      Floats[2, i] := 0;
      Floats[3, i] := fieldbyname('dc_price').ascurrency;
      Floats[4, i] := fieldbyname('ea').ascurrency;
      Floats[5, i] := Floats[3, i] * Floats[4, i];  //--fieldbyname('sale_money').ascurrency;
      if (Floats[1, i] <> 0) and (Floats[3, i] <> 0) then begin
        Floats[2,i] := 100 - (Floats[3, i] / floats[1, i] * 100);
      end;

      Cells[8,  i] := fieldbyname('salediv_flag').asstring;
      Floats[9, i] := fieldbyname('goods_price').ascurrency;
      Floats[10,i] := Floats[2, i];
      if Floats[2, i] = 0 then Floats[10,i] := 100;
      Ints[11, i] := fieldbyname('event_flag').asinteger;

      SQLText := 'select * from goods where goodscode = ''' + fieldbyname('goodscode').asstring + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      Cells[12,i] := dm1.OraQuery8.fieldbyname('pubcode').asstring;
      Cells[13,i] := dm1.OraQuery8.fieldbyname('cate1_code').asstring;
      Cells[14,i] := dm1.OraQuery8.fieldbyname('oncate1_code').asstring;
      Cells[15,i] := dm1.OraQuery8.fieldbyname('oncate2_code').asstring;
      Cells[16,i] := dm1.OraQuery8.fieldbyname('goodscode').asstring;
      Cells[18,i] := dm1.OraQuery8.fieldbyname('oncate3_code').asstring;

      SQLText := 'select bd.buy_rate, bd.bizcode '
               + ' from bizde bd, main_biz mb '
               + ' where bd.bizcode = mb.bizcode '
               + '   and bd.branchcode = ''' + branchcode + ''' '
               + '   and mb.branchcode = bd.branchcode '
               + '   and mb.pubcode = ''' + dm1.OraQuery8.fieldbyname('pubcode').asstring + ''' ';
      with dm1.OraQuery9 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      Cells[17, i] := dm1.OraQuery9.fieldbyname('bizcode').asstring;

      Cells[19, i] := '1';  //--event_special_flag 1:normal 5:special_event
      if (fieldbyname('sale_money').AsCurrency = 0) and (fieldbyname('dc_price').AsCurrency = 0) then begin
        Cells[19, i] := '5';
      end;

      iRow := i;
      Next;
    end;
    EndUpdate;
    SelectRows(1, 1);
    Sum(iRow);

    if xMemNo <> '' then begin
      SQLText := 'select * from membermanage where mem_no = ''' + xMemNo + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          mem_no := fieldbyname('mem_no').asstring;
          mem_name := fieldbyname('name').asstring;
          mem_flag := fieldbyname('div').asinteger;
          mem_milage := fieldbyname('point').ascurrency;
          mem_totalbuy := fieldbyname('total_buy').ascurrency;
          mem_monbuy := fieldbyname('mon_buy').ascurrency;
          mem_lastdate := fieldbyname('last_date').asstring;
        end else begin
          mem_no := '';
          mem_name := '';
          mem_flag := -1;
          mem_point := 0;
          mem_milage := 0;
          mem_totalbuy := 0;
          mem_monbuy := 0;
          mem_lastdate := '';
        end;
      end;
    end;
    if mem_flag = 1 then begin
      mem_point := 10;
      lblSaleDiv.Caption  := '우수회원';
      lblDiscount.Caption := '(90 %)';
      lblMemberName.Caption := '회원명 : ' + mem_name;
      lblMemberPoint.Caption := '(적립: ' + Add_Comma(CurrToStr(mem_milage)) + '점)';
    end else if mem_flag = 0 then begin
      mem_point := 5;
      lblSaleDiv.caption  := '일반회원';
      lblDiscount.Caption := '(95 %)';
      lblMemberName.Caption := '회원명 : ' + mem_name;
      lblMemberPoint.Caption := '(적립: ' + Add_Comma(CurrToStr(mem_milage)) + '점)';
    end else begin
      mem_point := 0;
      lblSaleDiv.caption := '정상판매';
      lblDiscount.Caption := '( ' + FloatToStr(SaleDiscount) + ' % )';
      lblMemberName.Caption := '';
      lblMemberPoint.Caption := '';
    end;
    edtInValue.Clear;
    edtInValue.SetFocus;
  end;
end;

procedure TPM110.btnReceiptFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xDate, xPosNo, xSaleCode, xSaleDate : string;
begin
  xDate := FormatDateTime('yyyymmdd', Now());

  SQLText := 'select * from posip where uni_no = ''' + Copy(edtReceiptNo.Text,1,2) + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      xPosNo := FieldByName('pos_no').AsString;
    end else begin
      xPosNo := '';
    end;
  end;

  if Length(edtReceiptNo.Text) = 12 then begin
    xSaleCode := '20' + Copy(edtReceiptNo.Text,3,10);
    xSaleDate := '20' + Copy(edtReceiptNo.Text,3,6);
  end else if Length(edtReceiptNo.Text) = 8 then begin
    xDate := edtReceiptNo.Text;
  end;

  SQLText := 'select s.branchcode, s.salecode, s.sale_time, s.pos_no, s.sale_money, '
           + '  s.dc_money, s.mem_no, nvl(m.name,'''') as name '
           + 'from sale s, membermanage m '
           + 'where s.branchcode = ''' + IntToStr(Integer(cmbbxReceptBranch.Items.Objects[cmbbxReceptBranch.ItemIndex])) + ''' ';
  if cmbbxReceptPos.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '  and s.pos_no = ''' + IntToStr(Integer(cmbbxReceptPos.Items.Objects[cmbbxReceptPos.ItemIndex])) + ''' ';
  end else begin
    if Length(Trim(xPosNo)) = 5 then begin
      SQLText := SQLText
           + '  and s.pos_no = ''' + xPosNo + ''' ';
    end;
  end;
  if Length(edtReceiptNo.Text) = 12 then begin
    SQLText := SQLText
           + '  and s.salecode = ''' + xSaleCode + ''' '
           + '  and s.sale_date = ''' + xSaleDate + ''' '
           + '  and s.mem_no = m.mem_no(+) ';
  end else begin
    SQLText := SQLText
           + '  and s.sale_date = ''' + xDate + ''' '
           + '  and s.mem_no = m.mem_no(+) ';
  end;
  SQLText := SQLText
           + 'order by s.sale_time, s.pos_no, s.salecode ';
  with dm1.OraQuery8, grdSaleList do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    GridClear(grdSaleList);
    RowCount := 2;
    if RecordCount = 0 then begin
      Application.MessageBox('판매자료가 존재하지 않습니다. ' + #13 + #13 + '다시 확인하시기 바랍니다.', '확인', MB_OK);
      edtReceiptNo.Clear;
      edtReceiptNo.SetFocus;
      Exit;
    end;
    RowCount := RecordCount+1;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := copy(fieldbyname('salecode').asstring,1,8) + '-'
                   + copy(fieldbyname('salecode').asstring,9,4);
      Cells[1, i] := copy(fieldbyname('sale_time').asstring,1,2) + ':'
                   + copy(fieldbyname('sale_time').asstring,3,2) + ':'
                   + copy(fieldbyname('sale_time').asstring,5,2);
      Cells[2, i] := copy(fieldbyname('pos_no').asstring,4,2);
      Floats[3,i] := 0; //--fieldbyname('ea').ascurrency;
      Floats[4,i] := fieldbyname('sale_money').ascurrency;
      Floats[5,i] := fieldbyname('dc_money').ascurrency;
      Cells[6, i] := fieldbyname('name').asstring;

      Cells[7, i] := fieldbyname('salecode').asstring;
      Cells[8, i] := fieldbyname('pos_no').asstring;
      Cells[9, i] := fieldbyname('mem_no').asstring;
      Cells[10,i] := fieldbyname('branchcode').asstring;
      Next;
    end;
    EndUpdate;
    Row := RowCount-1;
    OnRowChanging(Sender, 0, Row, Allow);
    SetFocus;
  end;
end;

procedure TPM110.ServerTime;
var
  NowDate : string;
  SystemTime : TSystemTime;
begin
  SQLText := 'select to_char(sysdate, ''yyyymmddhh24miss'') as nowdate from dual';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    NowDate := fieldbyname('nowdate').asstring;
  end;
  SystemTime.wYear := StrToInt(Copy(NowDate, 1, 4));
  SystemTime.wMonth := StrToInt(Copy(NowDate, 5, 2));
  SystemTime.wDay := StrToInt(Copy(NowDate, 7, 2));
  SystemTime.wHour := StrToInt(Copy(NowDate, 9, 2));
  SystemTime.wMinute := StrToInt(Copy(NowDate, 11, 2));
  SystemTime.wSecond := StrToInt(Copy(NowDate, 13, 2));
  SetLocalTime(SystemTime);
end;

procedure TPM110.SpecialDataFetch(xGoodsCode: string);
var
  NowDate : string;
begin
  if dm1.OraSession1.Connected = False then dm1.OraSession1.connected := True;

  SQLText := 'select g.name as goodsname, g.barcode, g.goodscode, g.pubcode, p.name as pubname, g.book_or_not, '
           + '  g.cate1_code, g.cate2_code, g.oncate1_code, g.oncate2_code, g.oncate3_code, g.price, p.name as pubname '
           + 'from goods g, pub p '
           + 'where g.pubcode = p.pubcode '
           + '  and g.goodscode = ''' + xGoodsCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then Exit;
  end;

  NowDate := FormatDateTime('yyyymmdd',Now());

  if dm1.OraQuery6.RecordCount = 1 then begin
    with dm1.OraQuery6, grdMain do begin
      if Cells[0, 1] = '' then begin
        iRow := RowCount-1;
      end else begin
        iRow := RowCount;
      end;
      RowCount := iRow+1;

      SQLText := 'select bd.buy_rate, bd.bizcode '
               + ' from bizde bd, main_biz mb '
               + ' where bd.bizcode = mb.bizcode '
               + '   and bd.branchcode = ''' + branchcode + ''' '
               + '   and mb.branchcode = bd.branchcode '
               + '   and mb.pubcode = ''' + fieldbyname('pubcode').asstring + ''' ';
      with dm1.OraQuery3 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;

      BeginUpdate;
      Cells[0,  iRow] := Align_GoodsName(fieldbyname('goodsname').asstring,35);
      Floats[1, iRow] := fieldbyname('price').ascurrency;
      Floats[2, iRow] := 0;
      Floats[3, iRow] := 0;  //--Floats[1,iRow] * SaleDiscount / 100;
      Floats[4, iRow] := DefaultSaleCount;
      Floats[5, iRow] := Floats[3,iRow] * Floats[4,iRow];
      Cells[6,  iRow] := '';
      if fieldbyname('book_or_not').asstring = '1' then Cells[6, iRow] := '*';
      Cells[7,  iRow] := '';
      Ints[8,   iRow] := 1;
      Floats[9, iRow] := fieldbyname('price').ascurrency;
      Floats[10,iRow] := SaleDiscount;
      Ints[11,  iRow] := 1;
      Cells[12, iRow] := fieldbyname('pubcode').asstring;
      Cells[13, iRow] := fieldbyname('cate1_code').asstring;
      Ints[14,  iRow] := fieldbyname('oncate1_code').asinteger;
      Ints[15,  iRow] := fieldbyname('oncate2_code').asinteger;
      Cells[16, iRow] := fieldbyname('goodscode').asstring;
      Cells[17, iRow] := dm1.OraQuery3.fieldbyname('bizcode').asstring;
      Ints[18,  iRow] := fieldbyname('oncate3_code').asinteger;
      Cells[19, iRow] := '5';  //--event_special_flag 1:normal 5:special_event
      EndUpdate;
    end;
  end;
end;

procedure TPM110.Sum(iRow: integer);
var
  i, dc_mileage, sum_mileage : integer;
  TotalMoney, TotalEa, TotalRea, xMileage : extended;
  check_flag, xBookOrNot : string;
begin
  if grdMain.Cells[0, 1] = '' then Exit;

  with grdMain do begin
    TotalMoney := 0;
    TotalEa := 0;
    TotalRea := 0;

    for i := 1 to RowCount-1 do begin
      if Cells[19, i] = '5' then Continue;

      case Ints[8, i] of
        1, 3 : begin
             TotalMoney := TotalMoney  + Floats[5, i];
             TotalEa := TotalEa + Floats[4, i];
            end;
        2 : begin
             TotalMoney := TotalMoney + Floats[5, i];
             TotalRea := TotalRea + Floats[4, i];
            end;
      end;

      edtTotalMoney.Text := Add_Comma(FloatToStr(TotalMoney));
      edtTotalQuty.Text := Add_Comma(FloatToStr(TotalEa));
      edtTotalRQuty.Text := add_comma(FloatToStr(TotalRea));

      xMileage := 0;

      BeginUpdate;
      Cells[6, i] := '';
      xBookOrNot := '0';
      SQLText := 'select * from goods where goodscode = ''' + Cells[16, i] + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          if fieldbyname('book_or_not').asstring = '1' then begin
            Cells[6, i] := '*';
            xBookOrNot := '1';
          end;
        end;
      end;
      EndUpdate;

      NowDate := FormatDateTime('yyyymmdd',(Now));
      {
      //--event_mileagekind
      SQLText := 'select * from event_mileagekind '
               + 'where branchcode = ''' + branchcode + ''' '
               + '  and book_or_not = ''' + dm1.OraQuery8.FieldByName('book_or_not').AsString + ''' '
               + '  and oncate1_code = ' + Cells[14, i] + ' '
               + '  and oncate2_code = ' + Cells[15, i] + ' '
               + '  and oncate3_code = ' + Cells[18, i] + ' ';
      with dm1.OraQuery4 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      if dm1.OraQuery4.RecordCount = 1 then begin
        if (NowDate >= dm1.OraQuery4.fieldbyname('from_date').asstring) and
           (NowDate <= dm1.OraQuery4.fieldbyname('to_date').asstring) then begin
          xMileage := dm1.OraQuery4.fieldbyname('event_rate').asinteger;
        end;
      end;

      //--event_mileagegoods
      SQLText := 'select * from event_mileagegoods '
               + ' where branchcode = ''' + branchcode + ''' '
               + '   and goodscode = ''' + Cells[16, i] + ''' ';
      with dm1.OraQuery4 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      if dm1.OraQuery4.RecordCount = 1 then begin
        if (NowDate >= dm1.OraQuery4.fieldbyname('from_date').asstring) and
           (NowDate <= dm1.OraQuery4.fieldbyname('to_date').asstring) then begin
          xMileage := dm1.OraQuery4.fieldbyname('event_rate').asinteger;
        end;
      end;
      BeginUpdate;
      Cells[7, i] := FloatToStr(xMileage);
      EndUpdate;
      }

      if Length(mem_no) = 11 then begin
        check_flag := '0';
        sum_mileage := 0;
        dc_mileage := 0;

        //--통합할 경우 book_or_not 검토해야 함
        if (Cells[6, i] = '') then begin
          //--event_mileagekind
          NowDate := FormatDateTime('yyyymmdd',(Now));
          SQLText := 'select * from event_mileagekind '
                   + 'where branchcode = ''' + branchcode + ''' '
                   + '  and book_or_not = ''' + xBookOrNot + ''' '
                   + '  and oncate1_code = ' + Cells[14, i] + ' '
                   + '  and oncate2_code = ' + Cells[15, i] + ' '
                   + '  and oncate3_code = ' + Cells[18, i] + ' ';
          with dm1.OraQuery4 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount = 1 then begin
              if (NowDate >= fieldbyname('from_date').asstring) and
                 (NowDate <= fieldbyname('to_date').asstring) then begin
                check_flag := '1';
                dc_mileage := fieldbyname('event_rate').asinteger;
              end;
            end;
          end;

          //--event_mileagegoods
          SQLText := 'select * from event_mileagegoods '
                   + ' where branchcode = ''' + branchcode + ''' '
                   + '   and goodscode = ''' + Cells[16, i] + ''' ';
          with dm1.OraQuery4 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount = 1 then begin
              if (NowDate >= fieldbyname('from_date').asstring) and
                 (NowDate <= fieldbyname('to_date').asstring) then begin
                check_flag := '2';
                dc_mileage := fieldbyname('event_rate').asinteger;
              end;
            end;
          end;

          if check_flag = '2' then begin
            xMileage := dc_mileage;
            BeginUpdate;
            Cells[7, i] := FloatToStr(xMileage);
            EndUpdate;
          end else if check_flag = '1' then begin
            if ints[11, i] = 0 then  begin
              xMileage := sum_mileage + StrToInt(FloatToStr(dc_mileage));
              if Floats[2, i] <= 10 then begin  //--Discount 10% Limit
                //--if not ((Ints[14,i] = 15) and (Ints[15,i] = 3)) and 2014.04.11 pre
                if not ((Ints[14,i] = 15) and (Ints[15,i] = 3)) and
                   not ((Ints[14,i] = 20) and (Ints[15,i] = 2)) and
                   (Ints[14,i] <> 21) then begin
                  BeginUpdate;
                  Cells[7, i] := FloatToStr(xMileage);
                  EndUpdate;
                end;
              end;
            end else begin  //--event
              if (Ints[14,i] = 2) and (Floats[2, i] <= 10) then begin  //--참고서
                xMileage := sum_mileage + StrToInt(FloatToStr(dc_mileage));
              end else begin
                xMileage := 0;
              end;
              BeginUpdate;
              Cells[7, i] := FloatToStr(xMileage);
              EndUpdate;
            end;
          end else if check_flag = '0' then begin  //--mileage list not exist
            if branchcode = '202' then begin
              if ints[11, i] <> 1 then  begin
                xMileage := sum_mileage + StrToInt(FloatToStr(mem_point));  //--10%, 5% mileage assign
                if Floats[2, i] <= 10 then begin  //--Discount 10% Limit
                  if (Ints[14,i] <> 1) and (Ints[14,i] <> 20) and (Ints[14,i] <> 21) then begin
                    xMileage := 10;
                  end;
                end;
              end else begin  //--Event
                xMileage := 0;
              end;
              BeginUpdate;
              Cells[7, i] := FloatToStr(xMileage);
              EndUpdate;
            end else begin
              if ints[11, i] = 0 then  begin
                xMileage := sum_mileage + StrToInt(FloatToStr(mem_point));
                if Floats[2, i] <= 10 then begin  //--Discount 10% Limit
                  if (Ints[14,i] <> 1) and (Ints[14,i] <> 21) and
                     not ((Ints[14,i] = 15) and (Ints[15,i] = 3)) and
                     not ((Ints[14,i] = 20) and (Ints[15,i] = 2)) then begin
                    BeginUpdate;
                    Cells[7, i] := FloatToStr(xMileage);
                    EndUpdate;
                  end;
                end;
              end else if (ints[11, i] = 1) and (floats[2, i] = 5) then  begin
                xMileage := sum_mileage + StrToInt(FloatToStr(mem_point));
                if Floats[2, i] <= 10 then begin  //--Discount 10% Limit
                  if (Ints[14,i] <> 1) and (Ints[14,i] <> 21) and
                     not ((Ints[14,i] = 15) and (Ints[15,i] = 3)) and
                     not ((Ints[14,i] = 20) and (Ints[15,i] = 2)) then begin
                    BeginUpdate;
                    Cells[7, i] := FloatToStr(xMileage);
                    EndUpdate;
                  end;
                end;
              end else begin  //--event
                if (Ints[14,i] = 2) and (Floats[2, i] <= 10) then begin  //--참고서
                  xMileage := sum_mileage + StrToInt(FloatToStr(dc_mileage));
                end else begin
                  xMileage := 0;
                end;
                BeginUpdate;
                Cells[7, i] := FloatToStr(xMileage);
                EndUpdate;
              end;
            end;
          end;
        end else if (Cells[6, i] = '*') then begin
          if ints[11, i] <> 1 then begin
            //--Mileage Event
            SQLText := 'select * from salemileage '
                     + 'where branchcode = ''' + branchcode + ''' '
                     + '  and goodscode =  ''' + cells[6, i] + ''' '
                     + '  and event_flag =  ''0'' ';
            with dm1.OraQuery4 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount <> 0 then begin
                if (NowDate >= fieldbyname('from_date').asstring) and
                   (NowDate <= fieldbyname('to_date').asstring) then begin
                  xMileage := fieldbyname('sale_mileage').asinteger;
                end;
              end;
            end;

            if xMileage <> 0 then begin
              BeginUpdate;
              Cells[7, i] := FloatToStr(xMileage);
              EndUpdate;
            end else begin
              if (branchcode = '203') or (branchcode = '209')  then begin
                if (Ints[14,i] <> 5) and (Ints[14,i] <> 6) and
                   (Ints[14,i] <> 10) and
                   not ((Ints[14,i] = 1) and (Ints[15,i] = 16)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 1)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 2)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 8) and (Ints[18,i] = 1)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 16)) and
                   not ((Ints[14,i] = 3) and (Ints[15,i] = 25)) and
                   not ((Ints[14,i] = 4) and (Ints[15,i] = 3)) and
                   not ((Ints[14,i] = 4) and (Ints[15,i] = 11)) and
                   not ((Ints[14,i] = 7) and (Ints[15,i] = 4) and (Ints[18,i] = 10)) and
                   not ((Ints[14,i] = 7) and (Ints[15,i] = 15)) then begin
                  if Floats[2,i] <= 10 then begin
                    BeginUpdate;
                    Cells[7, i] := '5';
                    EndUpdate;
                  end;
                end;
              end;
              if branchcode = '205' then begin
                if Ints[14,i] = 20 then begin //--음반
                  if Floats[2,i] <= 20 then begin
                    BeginUpdate;
                    Cells[7, i] := '5';
                    EndUpdate;
                  end;
                end else begin
                  if (Ints[14,i] <> 5) and (Ints[14,i] <> 6) and (Ints[14,i] <> 8) and
                   (Ints[14,i] <> 10) and (Ints[14,i] <> 12) and (Ints[14,i] <> 14) and
                   (Ints[14,i] <> 23) and
                   not ((Ints[14,i] = 1) and (Ints[15,i] = 16)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 1)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 8)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 16)) and
                   not ((Ints[14,i] = 3) and (Ints[15,i] = 25)) and
                   not ((Ints[14,i] = 4) and (Ints[15,i] = 3)) and
                   not ((Ints[14,i] = 4) and (Ints[15,i] = 11)) and
                   not ((Ints[14,i] = 7) and (Ints[15,i] = 15)) then begin
                    if Floats[2,i] <= 10 then begin
                      BeginUpdate;
                      Cells[7, i] := '5';
                      EndUpdate;
                    end;
                  end;
                end;
              end;
              if branchcode = '207' then begin
                if ((Ints[14,i] = 4) and (Ints[15,i] = 12) and (Ints[18,i] = 6)) or
                   ((Ints[14,i] = 4) and (Ints[15,i] = 13) and (Ints[18,i] = 24)) then begin
                  if Floats[2,i] <= 10 then begin
                    BeginUpdate;
                    Cells[7, i] := '5';
                    EndUpdate;
                  end;
                end else
                if (Ints[14,i] <> 5) and (Ints[14,i] <> 6) and
                   not ((Ints[14,i] = 1) and (Ints[15,i] = 16)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 1)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 2)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 8) and (Ints[18,i] = 1)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 16)) and
                   not ((Ints[14,i] = 3) and (Ints[15,i] = 1)) and
                   not ((Ints[14,i] = 3) and (Ints[15,i] = 8) and (Ints[18,i] = 5)) and
                   not ((Ints[14,i] = 3) and (Ints[15,i] = 25)) and
                   not ((Ints[14,i] = 4) and (Ints[15,i] = 11)) and
                   not ((Ints[14,i] = 4) and (Ints[15,i] = 12)) and
                   not ((Ints[14,i] = 23) and (Ints[15,i] = 1) and (Ints[18,i] = 1)) then begin
                  if Floats[2,i] <= 10 then begin
                    BeginUpdate;
                    Cells[7, i] := '5';
                    EndUpdate;
                  end;
                end;
              end;
              if branchcode = '210' then begin
                if (Ints[14,i] <> 5) and (Ints[14,i] <> 6) and
                   (Ints[14,i] <> 8) and (Ints[14,i] <> 10) and
                   not ((Ints[14,i] = 1) and (Ints[15,i] = 16)) and
                   not ((Ints[14,i] = 1) and (Ints[15,i] = 18)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 1)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 2)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 8) and (Ints[18,i] = 1)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 16)) and
                   not ((Ints[14,i] = 2) and (Ints[15,i] = 17)) and
                   not ((Ints[14,i] = 3) and (Ints[15,i] = 1)) and
                   not ((Ints[14,i] = 3) and (Ints[15,i] = 2) and (Ints[18,i] = 28)) and
                   not ((Ints[14,i] = 3) and (Ints[15,i] = 2) and (Ints[18,i] = 29)) and
                   not ((Ints[14,i] = 3) and (Ints[15,i] = 2) and (Ints[18,i] = 30)) and
                   not ((Ints[14,i] = 3) and (Ints[15,i] = 2) and (Ints[18,i] = 31)) and
                   not ((Ints[14,i] = 3) and (Ints[15,i] = 25)) and
                   not ((Ints[14,i] = 4) and (Ints[15,i] = 11)) then begin
                  if Floats[2,i] <= 15 then begin
                    BeginUpdate;
                    Cells[7, i] := '3';
                    EndUpdate;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;

procedure TPM110.Timer1Timer(Sender: TObject);
var
  NowDate : string;
begin
  NowDate := FormatDateTime('yyyymmddhhnnss',Now());
  lblNowDateTime.Caption := Copy(NowDate, 1, 4) + '-' + Copy(NowDate, 5, 2) + '-' + Copy(NowDate, 7, 2) + ' '
                          + Copy(NowDate, 9, 2) + ':' + Copy(NowDate, 11, 2) + ':' + Copy(NowDate, 13, 2);
end;

procedure TPM110.TotalReceiveCompute;
begin
  if Mem_No <> '' then begin
    if (branchcode = '201') or (branchcode = '206') or (branchcode = '208') then begin
      edtTodayMileage.Text := Add_Comma(FloatToStr(PointTotalMoney - (StrToFloat(Remove_Comma(edtMileageMoney.Text)) * mem_point * 0.01)));
    end else if branchcode = '202' then begin
      edtTodayMileage.Text := Add_Comma(FloatToStr(PointTotalMoney - (StrToFloat(Remove_Comma(edtMileageMoney.Text)) * 0.10)));
    end;
  end;
  if StrToFloat(Remove_Comma(edtTodayMileage.Text)) < 0 then edtTodayMileage.Text := '0';

  if SaleOrRepay_Flag = 1 then begin
    edtReceiveMoney.Text := Add_Comma(FloatToStr(
                            StrToFloat(Remove_Comma(edtCashMoney.Text))
                          + StrToFloat(Remove_Comma(edtCardMoney.Text))
                          + StrToFloat(Remove_Comma(edtCouponMoney.Text))
                          + StrToFloat(Remove_Comma(edtExchangeMoney.Text))
                          + StrToFloat(Remove_Comma(edtMileageMoney.Text))
                          + credit_SaleMoney));

    if StrToFloat(Remove_Comma(edtExchangeMoney.Text)) > StrToFloat(Remove_Comma(edtTotalSale.Text)) then begin
      edtExchangePubMoney.Text := Add_Comma(FloatToStr(
                                  StrToFloat(Remove_Comma(edtExchangeMoney.Text))
                                - StrToFloat(Remove_Comma(edtTotalSale.Text))));
    end;

    edtChangeMoney.Text := Add_Comma(FloatToStr(
                           (StrToFloat(Remove_Comma(edtReceiveMoney.Text))
                         +  StrToFloat(Remove_Comma(edtPriceDiscount.Text)))
                         - StrToFloat(Remove_Comma(edtTotalSale.Text))
                         - StrToFloat(Remove_Comma(edtExchangePubMoney.Text))
                         ));

    if StrToFloat(Remove_Comma(edtPriceDiscount.Text)) = 0 then begin
      if StrToFloat(Remove_Comma(edtChangeMoney.Text)) >= 0 then begin
        btnPriceDiscount.Enabled := False;
      end else begin
        btnPriceDiscount.Enabled := True;
      end;
    end;
  end;
end;

procedure TPM110.WMSCANCODE(var message: TMessage);
begin
  if not (BottomPanel.Enabled) and (MemberFindPanel.Visible) then begin
    edtMemberFindNo.Clear;
    edtMemberFindNo.Text := PString(Message.WParam)^;
    DisposeStr(PAnsiString(Message.WParam));
    btnMemberFindFind.OnClick(Self);
  end else begin
    PresentCode := '';
    PresentCode := PString(Message.WParam)^;
    DisposeStr(PAnsiString(Message.WParam));
    btnFind.OnClick(Self);
  end;
end;

end.

