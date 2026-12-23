unit uBM130;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB, Vcl.Imaging.Jpeg,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass,
  tmsAdvGridExcel, CurrEdit;

type
  TBM130 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    edtFindText: TEdit;
    Panel4: TPanel;
    btnRegist: TLMDButton;
    btnModify: TLMDButton;
    btnCancel: TLMDButton;
    btnClose: TLMDButton;
    btnPreview: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    LMDSimplePanel2: TLMDSimplePanel;
    LMDSimplePanel3: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    chkbxFormCalled: TCheckBox;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    Detail1Panel: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    btnPostFind: TSpeedButton;
    Label29: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    gbBankInfo: TGroupBox;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    edtAccountNo: TEdit;
    edtMaster: TEdit;
    edtBankName: TEdit;
    cmbbxBizKind: TComboBox;
    edtBizCode: TEdit;
    edtName: TEdit;
    edtAddress: TEdit;
    edtCategory: TEdit;
    edtItem: TEdit;
    edtBuyRate1: TEdit;
    edtAvgRate: TEdit;
    edtBizNo: TMaskEdit;
    edtPost: TMaskEdit;
    edtCeo: TEdit;
    edtIdNo: TMaskEdit;
    chkbxPayBank: TCheckBox;
    Detail2Panel: TPanel;
    Label22: TLabel;
    Label3: TLabel;
    Label17: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label41: TLabel;
    Label45: TLabel;
    Label44: TLabel;
    Label47: TLabel;
    edtDetailBranchName: TEdit;
    edtDetailManager: TEdit;
    edtDetailTransName: TEdit;
    edtDetailTransBackName: TEdit;
    edtDetailEmail: TEdit;
    edtDetailTel1: TEdit;
    edtDetailTel2: TEdit;
    edtDetailFax: TEdit;
    edtDetailBuyRate: TEdit;
    cmbbxDetailSendWay: TComboBox;
    cmbbxDetailOrderBranch: TComboBox;
    chkbxDetailTel1All: TCheckBox;
    chkbxDetailFaxAll: TCheckBox;
    chkbxDetailTel2All: TCheckBox;
    edtDetailTransCode: TEdit;
    edtDetailTransBackCode: TEdit;
    chkbxDirect: TCheckBox;
    chkbxBizStop: TCheckBox;
    grdDetail: TAdvStringGrid;
    Report130: TfrxReport;
    StringDS130: TfrxUserDataSet;
    btnPrint: TLMDButton;
    grdExcel: TAdvStringGrid;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Label40: TLabel;
    cmbbxKindCategory: TComboBox;
    edtAddress2: TEdit;
    Label38: TLabel;
    edtPassword: TEdit;
    Label42: TLabel;
    Label46: TLabel;
    Label50: TLabel;
    edtTel1_No: TEdit;
    edtTel2_No: TEdit;
    edtFax_No: TEdit;
    Label51: TLabel;
    cmbbxBuyDiv: TComboBox;
    Label52: TLabel;
    cmbbxMeetDiv: TComboBox;
    Label53: TLabel;
    edtGuarantyMoney: TCurrencyEdit;
    Label54: TLabel;
    Label55: TLabel;
    edtBankName1: TEdit;
    edtAccountNo1: TEdit;
    Label56: TLabel;
    cmbbxMainDiv: TComboBox;
    Label57: TLabel;
    cmbbxNoteDiv: TComboBox;
    Label58: TLabel;
    cmbbxPayBillKind: TComboBox;
    Label59: TLabel;
    cmbbxPayDiv: TComboBox;
    Label60: TLabel;
    edtLimitMoney: TCurrencyEdit;
    Label61: TLabel;
    cmbbxPayBillDate: TComboBox;
    Label62: TLabel;
    cmbbxSaleDiv: TComboBox;
    Label15: TLabel;
    edtTaxEmail: TEdit;
    Label16: TLabel;
    cmbbxSaleState: TComboBox;
    edtDetailMemo: TMemo;
    Label18: TLabel;
    cmbbxBizStyle: TComboBox;
    chkbxReturn: TCheckBox;
    Label27: TLabel;
    edtOfferRate: TEdit;
    Label26: TLabel;
    Label28: TLabel;
    dtpScmFromDate: TDateTimePicker;
    dtpScmToDate: TDateTimePicker;
    Label30: TLabel;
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
    procedure chkbxFormCalledClick(Sender: TObject);
    procedure edtDetailTransNameExit(Sender: TObject);
    procedure edtDetailTransBackNameExit(Sender: TObject);
    procedure chkbxPayBankKeyPress(Sender: TObject; var Key: Char);
    procedure edtBuyRate1Exit(Sender: TObject);
    procedure edtDetailBuyRateExit(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edtNameExit(Sender: TObject);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report130GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure edtFindTextEnter(Sender: TObject);
    procedure edtFindTextKeyPress(Sender: TObject; var Key: Char);
    procedure edtPasswordExit(Sender: TObject);
    procedure edtTel1_NoExit(Sender: TObject);
    procedure edtTel2_NoExit(Sender: TObject);
    procedure edtFax_NoExit(Sender: TObject);
    procedure chkbxPayBankClick(Sender: TObject);
    procedure cmbbxPayDivChange(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    nInsertCheck : integer;
    NewBizCode : string;
    StringArray : array of array of string;
    procedure InitDataFetch;
    procedure ModifyDataFetch;
    procedure DetailDataFetch(iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
    OpenState : string;
  end;

var
  BM130: TBM130;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, uPostFind, uBM130_1, uTransFind, uBM130_2, uDataUnit;

procedure TBM130.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [10, 11] then Format.Format := '#,##0';
end;

procedure TBM130.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..9, 12..23] then ExportCellAsString := True;
  if GridCol in [10, 11] then ExportCellAsString := False;
end;

procedure TBM130.btnCancelClick(Sender: TObject);
begin
  MainPanel.Enabled := True;

  if btnRegist.Tag = 1 then begin
    if nInsertCheck = 0 then begin
      DetailDataFetch(grdMain.Row);
    end else begin
      //--InitDataFetch;
      //cmbbxSelectKind.ItemIndex := 0;
      edtFindText.Text := edtName.Text;
      btnFind.OnClick(Self);
    end;
  end;
  if btnModify.Tag = 1 then DetailDataFetch(grdMain.Row);

  btnRegist.Enabled := True;
  btnModify.Enabled := True;
  btnClose.Enabled := True;

  btnRegist.Caption := '등록(F8)';
  btnModify.Caption := '수정(F9)';
  btnRegist.Tag := 0;
  btnModify.Tag := 0;

  chkbxDetailTel1All.Checked := False;
  chkbxDetailTel2All.Checked := False;
  chkbxDetailFaxAll.Checked := False;

  chkbxDetailTel1All.Enabled := True;
  chkbxDetailTel2All.Enabled := True;
  chkbxDetailFaxAll.Enabled := True;

  DetailPanel.Enabled := False;
end;

procedure TBM130.btnModifyClick(Sender: TObject);
var
  i, ARow : Integer;
  xPassword, xModDate, xScmFromDate, xScmToDate : string;
  xBizStop, xDirect, xReturn, xPurchase : string;
begin
  //--if MainForm.UserCode <> '20191008002' then begin
  //--  Application.MessageBox('거래처수정은 본점에 문의하세요.', '확인', MB_OK);
  //--  Exit;
  //--end;

  ARow := grdMain.Row;

  if btnModify.Tag = 0 then begin
    btnModify.Tag := 1;
    btnRegist.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;
    btnModify.Caption := '수정완료(F9)';
    DetailPanel.Enabled := True;

    edtBizNo.SetFocus;
  end else if btnModify.Tag = 1 then begin
    if Length(edtName.Text) = 0 then begin
      Application.MessageBox('거래처명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;

    dm1.OraSession1.StartTransaction;
    try
      xModDate := FormatDateTime('yyyymmdd', Now());
      if Trim(edtPassword.Text) = '' then edtPassword.Text := edtName.Text;

      //--Biz
      SQLText := 'update biz set '
               + '  biz_div = ''1'', '  //--매입거래처
               + '  Password = ''' + edtPassword.Text + ''', '
               + '  name = ''' + edtName.Text + ''', '
               + '  ceo = ''' + edtCeo.Text + ''', '
               + '  biz_no = ''' + edtBizNo.Text + ''', '
               + '  id_no = ''' + edtIdNo.Text + ''', '
               + '  category = ''' + edtCategory.Text + ''', '
               + '  item = ''' + edtItem.Text + ''', '
               + '  tel1_no = ''' + edtTel1_No.Text + ''', '
               + '  tel2_no = ''' + edtTel2_No.Text + ''', '
               + '  fax_no = ''' + edtFax_No.Text + ''', '
               + '  post = ''' + edtPost.Text + ''', '
               + '  addr = ''' + edtAddress.Text + ''', '
               + '  addr_detail = ''' + edtAddress2.Text + ''', '
               + '  buy_div = ''' + IntToStr(cmbbxBuyDiv.ItemIndex) + ''', '  //--거래구분 0=일반  1=사입
               + '  meet_div = ''' + IntToStr(cmbbxMeetDiv.ItemIndex) + ''', '  //--계약서여부  0=미계약  1=계약
               + '  gruaranty_money = ' + FloatToStr(edtGuarantyMoney.Value) + ', '
               + '  biz_kind = ''' + IntToStr(cmbbxBizKind.ItemIndex+1) + ''', '  //--거래구분  1=도서  2=음반  3=문구  4=잡화  5=기타
               + '  main_div = ''' + IntToStr(cmbbxMainDiv.ItemIndex) + ''', '  //--거래구분 0=위탁/현매  1=현매
               + '  note_div = ''' + IntToStr(cmbbxNoteDiv.ItemIndex) + ''', '    //--어음발행여부  0=어음발행  1=어음발행안함
               + '  note_date = ''0'', '    //--어음기일  0.업음  1=30일  2=40일  3=60일  4=70일  5=100일
               + '  paybill_kind = ''' + IntToStr(cmbbxPayBillKind.ItemIndex) + ''', '  //--결제유형  0=어음  1=현금
               + '  pay_div = ''' + IntToStr(cmbbxPayDiv.ItemIndex+1) + ''', '  //--지불유형  1=공간  2=판매금액  3=한도금액  4=한도(%)  5=월말지불  6=잔고(%)  7=현매
               + '  limit_money = ' + FloatToStr(edtLimitMoney.Value) + ', '
               + '  paybill_date = ''' + IntToStr(cmbbxPayBillDate.ItemIndex) + ''', '  //--지불마감일  0=말일  1=25일
               + '  sale_div = ''' + IntToStr(cmbbxSaleDiv.ItemIndex) + ''', '  //--매입구분  0=일반  1=판매분
               + '  buy_rate = ' + edtBuyRate1.Text + ', '
               + '  sale_state = ''' + IntToStr(cmbbxSaleState.ItemIndex) + ''', '  //--거래상태 0=거래  1=보류  2=불가
               + '  tax_email = ''' + Trim(edtTaxEmail.Text) + ''', '
               + '  mod_date = ''' + xModDate + ''', '
               + '  emp_no = ''' + MainForm.UserCode + ''' '
               + 'where bizcode = ''' + edtBizCode.Text + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      //--Bank
      if chkbxPayBank.Checked then begin
        SQLText := 'select * from bank where bizcode = ''' + edtBizCode.Text + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 0 then begin
            xModDate := '';
            SQLText := 'insert into bank (BizCode, Account_No, Name, Master, Account_No1, Name1, Master1,'
                     + '  Reg_Date, Mod_Date, Emp_no) '
                     + 'values ('
                     + ' ''' + edtBizCode.Text + ''', '
                     + ' ''' + edtAccountNo.Text + ''', '
                     + ' ''' + edtBankName.Text + ''', '
                     + ' ''' + edtMaster.Text + ''', '
                     + ' ''' + edtAccountNo1.Text + ''', '
                     + ' ''' + edtBankName1.Text + ''', '
                     + ' ''' + edtMaster.Text + ''', '
                     + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                     + ' ''' + xModDate + ''', '
                     + ' ''' + MainForm.UserCode + ''') ';
          end else begin
            xModDate := FormatDateTime('yyyymmdd', Now());
            SQLText := 'update bank set '
                     + '  Account_No = ''' + edtAccountNo.Text + ''', '
                     + '  Name = ''' + edtBankName.Text + ''', '
                     + '  Master = ''' + edtMaster.Text + ''', '
                     + '  Account_No1 = ''' + edtAccountNo1.Text + ''', '
                     + '  Name1 = ''' + edtBankName1.Text + ''', '
                     + '  Master1 = ''' + edtMaster.Text + ''', '
                     + '  Mod_Date = ''' + xModDate + ''', '
                     + '  Emp_no = ''' + MainForm.UserCode + ''' '
                     + 'where bizcode = ''' + edtBizCode.Text + ''' ';
          end;
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end else begin
        SQLText := 'delete from bank '
                 + 'where bizcode = ''' + edtBizCode.Text + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;

      //--BizDe
      xDirect := '0';
      if chkbxDirect.Checked then xDirect := '1';
      xPurchase := '0';
      xBizStop := '0';
      if chkbxBizStop.Checked then xBizStop := '1';
      xReturn := '0';
      if chkbxReturn.Checked then xReturn := '1';
      if edtDetailBuyRate.Text = '' then edtDetailBuyRate.Text := '0';

      SQLText := 'select * from bizde '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and bizcode = ''' + edtBizCode.Text + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          xModDate := '';
          SQLText := 'insert into bizde (branchcode, bizcode, manager, tel1, tel2, fax, trans, transback, '
                   + '  buy_rate, avg_rate, offer_rate, limit_money, guaranty_money, '
                   + '  direct_Flag, purchase_flag, bizstop_flag, sendway_flag, '
                   + '  biz_div, buy_div, pay_div, sale_div, pay_kind, main_div, biz_scm, return_div, '
                   + '  locale_code, divbiz_code, email, tax_email, memo, order_branch, '
                   + '  emp_no, reg_date, mod_date, scm_fromdate, scm_todate) '
                   + 'values ('
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + edtBizCode.Text + ''', '
                   + ' ''' + edtDetailManager.Text + ''', '
                   + ' ''' + edtDetailTel1.Text + ''', '
                   + ' ''' + edtDetailTel2.Text + ''', '
                   + ' ''' + edtDetailFax.Text + ''', '
                   + ' ''' + edtDetailTransCode.Text + ''', '
                   + ' ''' + edtDetailTransBackCode.Text + ''', '
                   + '   ' + edtDetailBuyRate.Text + ', '
                   + ' 0, '
                   + ' 0, '  //--offer_rate : 잔고(%) 로 사용
                   + '   ' + FloatToStr(edtLimitMoney.Value) + ', '
                   + '   ' + FloatToStr(edtGuarantyMoney.Value) + ', '
                   + ' ''' + xDirect + ''', '
                   + ' ''' + xPurchase + ''', '
                   + ' ''' + xBizStop + ''', '
                   + ' ''' + IntToStr(cmbbxDetailSendWay.ItemIndex) + ''', '  //--주문방법  0=팩스주문  1=메일주문
                   + ' ''1'', '
                   + ' ''1'', '
                   + ' ''1'', '
                   + ' ''1'', '
                   + ' ''1'', '
                   + ' ''' + IntToStr(cmbbxMainDiv.ItemIndex) + ''', '  //--거래구분 0=위탁/현매  1=현매
                   + ' ''Y'', '
                   + ' ''' + xReturn + ''', '
                   + ' ''001'', '
                   + ' ''01'', '
                   + ' ''' + edtDetailEmail.Text + ''', '
                   + ' ''' + edtTaxEmail.Text + ''', '
                   + ' ''' + StringReplace(edtDetailMemo.Text,'''','''''',[rfReplaceAll]) + ''', '
                   + ' ''' + IntToStr(Integer(cmbbxDetailOrderBranch.Items.Objects[cmbbxDetailOrderBranch.ItemIndex])) + ''', '
                   + ' ''' + MainForm.UserCode + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                   + ' ''' + xModDate + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', dtpScmFromDate.Date) + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', dtpScmToDate.Date) + ''') ';
        end else begin
          xModDate := FormatDateTime('yyyymmdd', Now());
          xScmFromDate := FormatDateTime('yyyymmdd', dtpScmFromDate.Date);
          xScmToDate := FormatDateTime('yyyymmdd', dtpScmToDate.Date);

          SQLText := 'update bizde set '
                   + '  Manager = ''' + edtDetailManager.Text + ''', '
                   + '  Tel1 = ''' + edtDetailTel1.Text + ''', '
                   + '  Tel2 = ''' + edtDetailTel2.Text + ''', '
                   + '  Fax = ''' + edtDetailFax.Text + ''', '
                   + '  Trans = ''' + edtDetailTransCode.Text + ''', '
                   + '  TransBack = ''' + edtDetailTransBackCode.Text + ''', '
                   + '  Main_Div = ''' + IntToStr(cmbbxMainDiv.ItemIndex) + ''', '  //--거래구분 0=위탁/현매  1=현매
                   + '  Buy_Rate = ' + edtDetailBuyRate.Text + ', '
                   + '  Direct_Flag = ''' + xDirect + ''', '
                   + '  BizStop_Flag = ''' + xBizStop + ''', '
                   + '  SendWay_Flag = ''' + IntToStr(cmbbxDetailSendWay.ItemIndex) + ''', '
                   + '  Return_Div = ''' + xReturn + ''', '
                   + '  Email = ''' + edtDetailEmail.Text + ''', '
                   + '  Memo = ''' + StringReplace(edtDetailMemo.Text,'''','''''',[rfReplaceAll]) + ''', '
                   + '  Order_Branch = ''' + IntToStr(Integer(cmbbxDetailOrderBranch.Items.Objects[cmbbxDetailOrderBranch.ItemIndex])) + ''', '
                   + '  Mod_Date = ''' + xModDate + ''', '
                   + '  Emp_no = ''' + MainForm.UserCode + ''', '
                   + '  Scm_FromDate = ''' + xScmFromDate + ''', '
                   + '  Scm_ToDate = ''' + xScmToDate + ''' '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and bizcode = ''' + edtBizCode.Text + ''' ';
        end;
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;

      //--Tel1, Tel2, Fax All Check
      if chkbxDetailTel1All.Checked then begin
        SQLText := 'update bizde set tel1 = ''' + edtDetailTel1.Text + ''' '
                 + 'where bizcode = ''' + edtBizCode.Text + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;

      if chkbxDetailTel2All.Checked then begin
        SQLText := 'update bizde set tel2 = ''' + edtDetailTel2.Text + ''' '
                 + 'where bizcode = ''' + edtBizCode.Text + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;

     if chkbxDetailFaxAll.Checked then begin
        SQLText := 'update bizde set fax = ''' + edtDetailFax.Text + ''' '
                 + 'where bizcode = ''' + edtBizCode.Text + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('거래처정보가 수정되었습니다.', '확인', MB_OK);
      btnCancel.OnClick(Self);
      ModifyDataFetch;
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('거래처정보 수정에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM130.btnRegistClick(Sender: TObject);
var
  i : Integer;
  xPassword, xModDate : string;
  xBizStop, xDirect, xPurchase, xReturn : string;
begin
  if MainForm.UserCode <> '20191008002' then begin
    Application.MessageBox('거래처등록은 본점에 문의하세요.', '확인', MB_OK);
    Exit;
  end;

  if btnRegist.Tag = 0 then begin
    nInsertCheck := 0;
    btnRegist.Tag := 1;
    btnModify.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnRegist.Caption := '등록완료(F8)';
    DetailPanel.Enabled := True;
    //--Biz
    edtBizNo.Clear;
    edtPassword.Clear;
    edtCeo.Clear;
    edtIdNo.Clear;
    edtCategory.Clear;
    edtItem.Clear;
    edtTel1_No.Clear;
    edtTel2_No.Clear;
    edtFax_No.Clear;
    edtPost.Clear;
    edtAddress.Clear;
    edtAddress2.Clear;

    cmbbxBuyDiv.ItemIndex := 0;
    cmbbxMeetDiv.ItemIndex := 0;
    edtGuarantyMoney.Value := 0;

    edtBizCode.Clear;
    SQLText := 'select max(bizcode) as maxcode from biz ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if (RecordCount = 0) or (FieldByname('MaxCode').AsString = '') then begin
        edtBizCode.Text := '00001';
      end else begin
        edtBizCode.Text := Format('%5.5d', [StrToInt(FieldByname('MaxCode').AsString) + 1]);
      end;
    end;

    edtName.Clear;
    cmbbxBizKind.ItemIndex := 0;
    cmbbxMainDiv.ItemIndex := 0;
    cmbbxNoteDiv.ItemIndex := 0;
    cmbbxPayBillKind.ItemIndex := 0;
    cmbbxPayDiv.ItemIndex := 0;
    edtLimitMoney.Value := 0;
    cmbbxPayBillDate.ItemIndex := 1;
    cmbbxSaleDiv.ItemIndex := 0;

    edtBuyRate1.Text := '0';
    edtAvgRate.Text := '0';

    cmbbxSaleState.ItemIndex := 0;
    edtTaxEmail.Clear;
    cmbbxBizStyle.ItemIndex := 0;

    //--Bank
    chkbxPayBank.Checked := False;
    edtBankName.Clear;
    edtMaster.Clear;
    edtAccountNo.Clear;
    edtBankName1.Clear;
    edtAccountNo1.Clear;

    gbBankInfo.Enabled := False;
    edtBankName.Color := $00CCCCCC;
    edtMaster.Color := $00CCCCCC;
    edtAccountNo.Color := $00CCCCCC;
    edtBankName1.Color := $00CCCCCC;
    edtAccountNo1.Color := $00CCCCCC;

    //--BizDe
    edtDetailBranchName.Text := MainForm.UserBranchName;
    edtDetailManager.Clear;

    chkbxDirect.Checked := False;
    chkbxBizStop.Checked := False;
    chkbxReturn.Checked := False;

    edtDetailTel1.Clear;
    edtDetailTel2.Clear;
    edtDetailFax.Clear;
    chkbxDetailTel1All.Enabled := False;
    chkbxDetailTel2All.Enabled := False;
    chkbxDetailFaxAll.Enabled := False;

    edtDetailBuyRate.Text := '0';
    cmbbxDetailSendWay.ItemIndex := 0;

    edtDetailEmail.Text := '';

    dtpScmFromDate.Date := Now();
    dtpScmToDate.Date := Now();

    edtDetailTransName.Clear;
    edtDetailTransCode.Clear;
    edtDetailTransBackName.Clear;
    edtDetailTransBackCode.Clear;

    for i := 0 to cmbbxDetailOrderBranch.Items.Count-1 do begin
      if IntToStr(Integer(cmbbxDetailOrderBranch.Items.Objects[i])) = MainForm.UserBranchCode then begin
        cmbbxDetailOrderBranch.ItemIndex := i;
      end;
    end;

    edtDetailMemo.Clear;

    edtBizNo.SetFocus;
  end else if btnRegist.Tag = 1 then begin
    if Length(edtPassword.Text) = 0 then begin
      Application.MessageBox('사업장명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;
    if Length(edtName.Text) = 0 then begin
      Application.MessageBox('거래처명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;

    //--Same BizName Insert Error
    SQLText := 'select * from biz where name = ''' + edtName.Text + ''' ';
    with dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        Application.MessageBox('동일한 거래처명이 존재합니다.', '경고', MB_OK);
        Exit;
      end;
    end;

    nInsertCheck := 1;

    dm1.OraSession1.StartTransaction;
    try
      //--NewBizCode Create
      SQLText := 'select max(bizcode) as maxcode from biz ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (RecordCount = 0) or (FieldByname('MaxCode').AsString = '') then begin
          NewBizCode := '00001';
        end else begin
          NewBizCode := Format('%5.5d', [StrToInt(FieldByname('MaxCode').AsString) + 1]);
        end;
      end;
      edtBizCode.Text := NewBizCode;

      xModDate := '';

      try
        //--Biz
        SQLText := 'insert into biz (bizcode, biz_div, Password, name, ceo, biz_no, id_no, '
                 + ' category, item, tel1_no, tel2_no, fax_no, post, addr, addr_detail, buy_div, '
                 + ' meet_div, gruaranty_money, biz_kind, main_div, note_div, note_date, paybill_kind, '
                 + ' pay_div, limit_money, paybill_date, sale_div, buy_rate, sale_state, tax_email, '
                 + ' reg_date, mod_date, emp_no) '
                 + ' values ('
                 + ' ''' + edtBizCode.Text + ''', '
                 + ' ''1'', '
                 + ' ''' + edtPassword.Text + ''', '
                 + ' ''' + edtName.Text + ''', '
                 + ' ''' + edtCeo.Text + ''', '
                 + ' ''' + edtBizNo.Text + ''', '
                 + ' ''' + edtIdNo.Text + ''', '
                 + ' ''' + edtCategory.Text + ''', '
                 + ' ''' + edtItem.Text + ''', '
                 + ' ''' + edtTel1_No.Text + ''', '
                 + ' ''' + edtTel2_No.Text + ''', '
                 + ' ''' + edtFax_No.Text + ''', '
                 + ' ''' + edtPost.Text + ''', '
                 + ' ''' + edtAddress.Text + ''', '
                 + ' ''' + edtAddress2.Text + ''', '
                 + ' ''' + IntToStr(cmbbxBuyDiv.ItemIndex) + ''', '       //--거래구분 0=일반  1=사입
                 + ' ''' + IntToStr(cmbbxMeetDiv.ItemIndex) + ''', '      //--계약서여부  0=미계약  1=계약
                 + '   ' + FloatToStr(edtGuarantyMoney.Value) + ', '
                 + ' ''' + IntToStr(cmbbxBizKind.ItemIndex+1) + ''', '    //--거래구분  1=도서  2=음반  3=문구  4=잡화  5=기타
                 + ' ''' + IntToStr(cmbbxMainDiv.ItemIndex) + ''', '      //--거래구분 0=위탁/현매  1=현매
                 + ' ''' + IntToStr(cmbbxNoteDiv.ItemIndex) + ''', '      //--어음발행여부  0=어음발행  1=어음발행안함
                 + ' ''0'', '                                             //--어음기일  0.업음  1=30일  2=40일  3=60일  4=70일  5=100일
                 + ' ''' + IntToStr(cmbbxPayBillKind.ItemIndex) + ''', '  //--결제유형  0=어음  1=현금
                 + ' ''' + IntToStr(cmbbxPayDiv.ItemIndex+1) + ''', '     //--지불유형  1=공간  2=판매금액  3=한도금액  4=한도(%)  5=월말지불  6=잔고(%)  7=현매
                 + '   ' + FloatToStr(edtLimitMoney.Value) + ', '
                 + ' ''' + IntToStr(cmbbxPayBillDate.ItemIndex) + ''', '  //--지불마감일  0=말일  1=25일
                 + ' ''' + IntToStr(cmbbxSaleDiv.ItemIndex) + ''', '      //--매입구분  0=일반  1=판매분
                 + ' '   + edtBuyRate1.Text + ', '
                 + ' ''' + IntToStr(cmbbxSaleState.ItemIndex) + ''', '    //--거래상태 0=거래  1=보류  2=불가
                 + ' ''' + Trim(edtTaxEmail.Text) + ''', '
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + ' ''' + xModDate + ''', '
                 + ' ''' + MainForm.UserCode + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--Bank
        if (chkbxPayBank.Checked) then begin
          SQLText := 'insert into bank (BizCode, Account_No, Name, Master, Account_No1, Name1, Reg_Date, Mod_Date, Emp_no) '
                   + 'values ('
                   + ' ''' + NewBizCode + ''', '
                   + ' ''' + edtAccountNo.Text + ''', '
                   + ' ''' + edtBankName.Text + ''', '
                   + ' ''' + edtMaster.Text + ''', '
                   + ' ''' + edtAccountNo1.Text + ''', '
                   + ' ''' + edtBankName1.Text + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                   + ' ''' + xModDate + ''', '
                   + ' ''' + MainForm.UserCode + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;

        //--BizDe
        xDirect := '0';
        if chkbxDirect.Checked then xDirect := '1';
        xPurchase := '0';
        xBizStop := '0';
        if chkbxBizStop.Checked then xBizStop := '1';
        xReturn := '0';
        if chkbxReturn.Checked then xReturn := '1';

        xModDate := '';
        SQLText := 'insert into bizde (branchcode, bizcode, manager, tel1, tel2, fax, trans, transback, '
                 + '  buy_rate, avg_rate, offer_rate, limit_money, guaranty_money, '
                 + '  direct_Flag, purchase_flag, bizstop_flag, sendway_flag, '
                 + '  biz_div, buy_div, pay_div, sale_div, pay_kind, main_div, biz_scm, return_div, '
                 + '  locale_code, divbiz_code, email, tax_email, memo, order_branch, '
                 + '  emp_no, reg_date, mod_date, scm_fromdate, scm_todate) '
                 + 'values ('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + edtBizCode.Text + ''', '
                 + ' ''' + edtDetailManager.Text + ''', '
                 + ' ''' + edtDetailTel1.Text + ''', '
                 + ' ''' + edtDetailTel2.Text + ''', '
                 + ' ''' + edtDetailFax.Text + ''', '
                 + ' ''' + edtDetailTransCode.Text + ''', '
                 + ' ''' + edtDetailTransBackCode.Text + ''', '
                 + '   ' + edtDetailBuyRate.Text + ', '
                 + ' 0, '
                 + ' 0, '
                 + '   ' + FloatToStr(edtLimitMoney.Value) + ', '
                 + '   ' + FloatToStr(edtGuarantyMoney.Value) + ', '
                 + ' ''' + xDirect + ''', '
                 + ' ''' + xPurchase + ''', '
                 + ' ''' + xBizStop + ''', '
                 + ' ''' + IntToStr(cmbbxDetailSendWay.ItemIndex) + ''', '  //--주문방법  0=팩스주문  1=메일주문
                 + ' ''1'', '
                 + ' ''1'', '
                 + ' ''1'', '
                 + ' ''1'', '
                 + ' ''1'', '
                 + ' ''' + IntToStr(cmbbxMainDiv.ItemIndex) + ''', '  //--거래구분 0=위탁/현매  1=현매
                 + ' ''Y'', '
                 + ' ''' + xReturn + ''', '
                 + ' ''001'', '
                 + ' ''01'', '
                 + ' ''' + edtDetailEmail.Text + ''', '
                 + ' ''' + edtTaxEmail.Text + ''', '
                 + ' ''' + StringReplace(edtDetailMemo.Text,'''','''''',[rfReplaceAll]) + ''', '
                 + ' ''' + IntToStr(Integer(cmbbxDetailOrderBranch.Items.Objects[cmbbxDetailOrderBranch.ItemIndex])) + ''', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + ' ''' + xModDate + ''', '
                 + ' ''' + FormatDateTime('yyyymmdd', dtpScmFromDate.Date) + ''', '
                 + ' ''' + FormatDateTime('yyyymmdd', dtpScmToDate.Date) + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        dm1.OraSession1.Commit;
        Application.MessageBox('거래처정보가 등록되었습니다.', '확인', MB_OK);
      except
        dm1.OraSession1.Rollback;
        Application.MessageBox('거래처정보 등록에 실패하였습니다.', '확인', MB_OK);
      end;
    finally
      btnCancel.OnClick(Self);
    end;
  end;
end;

procedure TBM130.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM130.btnExcelClick(Sender: TObject);
var
  i : integer;
begin
  GridClear(grdExcel);
  grdExcel.RowCount := grdMain.RowCount;

  with grdMain do begin
    grdExcel.BeginUpdate;
    for i := 1 to RowCount-1 do begin
      grdExcel.Cells[0, i] := Cells[0, i];
      grdExcel.Cells[1, i] := Cells[1, i];
      grdExcel.Cells[2, i] := Cells[2, i];
      grdExcel.Cells[3, i] := Cells[3, i];
      grdExcel.Cells[4, i] := Cells[5, i];
      grdExcel.Cells[5, i] := Copy(Cells[6, i],1,3) + '-' + Copy(Cells[6, i],4,2) + '-' + Copy(Cells[6, i],6,5);
      grdExcel.Cells[6, i] := Cells[8, i];
      grdExcel.Cells[7, i] := Cells[9, i];
      grdExcel.Cells[8, i] := Cells[10, i];
      grdExcel.Cells[9, i] := Cells[11, i];
      grdExcel.Cells[10,i] := Cells[12, i];
      grdExcel.Cells[11,i] := Cells[13, i];
      grdExcel.Cells[12,i] := Cells[15, i];
      grdExcel.Cells[13,i] := Cells[17, i];
      grdExcel.Cells[14,i] := Cells[18, i];
      grdExcel.Cells[15,i] := Cells[19, i];
      grdExcel.Cells[16,i] := Cells[21, i];
      grdExcel.Cells[17,i] := Cells[22, i];
      grdExcel.Cells[18,i] := Cells[23, i];
      grdExcel.Cells[19,i] := Cells[24, i];
      grdExcel.Cells[20,i] := '';
      if Cells[29, i] = '1' then grdExcel.Cells[20,i] := '현매거래처';
      grdExcel.Cells[21,i] := '';
      if Cells[30, i] = '1' then grdExcel.Cells[21,i] := '직거래처';
      grdExcel.Cells[22,i] := '';
      if Cells[31, i] = '1' then grdExcel.Cells[22,i] := '거래종료';
      if Copy(Cells[38, i],1,1) = '=' then begin
        grdExcel.Cells[23,i] := Copy(Cells[38, i],2,Length(Cells[38, i])-1);
      end else begin
        grdExcel.Cells[23,i] := Cells[38, i];
      end;
    end;
    grdExcel.EndUpdate;
  end;

  ExcelExport1(grdExcel, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM130.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  edtFindText.Text := TrimMASK(edtFindText.Text);
  try
    {
    SQLText := 'select b.bizcode, b.name, b.ceo, b.biz_no, b.id_no, b.biz_div, b.buy_div, b.pay_div, b.sale_div, '
             + '  b.category, b.item, b.homepage, b.buy_rate, b.offer_rate, b.paybill_date, b.password, b.tel1_no, b.tel2_no, '
             + '  b.fax_no, b.post, b.addr, b.addr_detail, b.left_money, b.emp_no, b.reg_date, b.mod_date, b.biz_kind, b.sale_state, '
             + '  bk.account_no, bk.name as bankname, bk.master, bk.account_no1, bk.name1 as bankname1, bk.master1, bk.bankcode, '
             + '  bk.reg_date as bank_reg_date, bk.mod_date as bank_mod_date, bk.emp_no as bank_emp_no, '
             + '  bd.branchcode, bd.bizcode as bizde_bizcode, bd.manager, bd.trans, bd.emp_no, transback, bd.tel1, '
             + '  bd.tel2, bd.fax, bd.reg_date as bizde_reg_date, bd.buy_rate as bizde_buy_rate, '
             + '  bd.offer_rate as bizde_offer_rate, bd.limit_money, bd.guaranty_money, bd.locale_code, '
             + '  bd.divbiz_code, bd.bizstop_flag, bd.memo, bd.direct_flag, bd.purchase_flag, bd.sendway_flag, '
             + '  bd.email, bd.mod_date as bizde_mod_date,  bd.emp_no as bizde_emp_no, bd.order_branch '
    }
    SQLText := 'select b.bizcode, b.name, b.ceo, b.biz_no, b.id_no, b.biz_div, b.buy_div, b.pay_div, b.sale_div, '
             + '  b.category, b.item, b.homepage, b.buy_rate, b.offer_rate, b.paybill_date, b.password, b.tel1_no, b.tel2_no, '
             + '  b.fax_no, b.post, b.addr, b.addr_detail, b.left_money, b.emp_no, b.reg_date, b.mod_date, b.biz_kind, b.sale_state, '
             + '  b.meet_div, b.gruaranty_money, b.note_date, b.biz_style, b.main_div, b.note_div, b.limit_money, b.tax_email, b.paybill_kind, '
             + '  bk.account_no, bk.name as bankname, bk.master, bk.account_no1, bk.name1 as bankname1, bk.master1, bk.bank_code, '
             + '  bk.reg_date as bank_reg_date, bk.mod_date as bank_mod_date, bk.emp_no as bank_emp_no, '
             + '  bd.branchcode, nvl(bd.manager,'''') as manager, nvl(bd.direct_flag,''0'') as direct_flag, nvl(bd.bizstop_flag,''0'') as bizstop_flag, '
             + '  nvl(bd.return_div,''0'') as return_div, bd.tel1, bd.tel2, bd.fax, bd.buy_rate as branch_rate, bd.sendway_flag, bd.order_branch, '
             + '  bd.email, bd.trans, bd.transback, bd.memo, bd.scm_fromdate, bd.scm_todate '
             + 'from bank bk, '
             + '  (select * from biz '
             + '   where biz_div in (''1'',''3'') ';
    if cmbbxKindCategory.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '     and biz_kind = ''' + IntToStr(Integer(cmbbxKindCategory.Items.Objects[cmbbxKindCategory.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + '  ) b, '
             + '  (select * from bizde where branchcode = ''' + MainForm.UserBranchCode + ''') bd '
             + 'where b.bizcode = bk.bizcode(+) '
             + '  and b.bizcode = bd.bizcode(+) '
             + '  and b.name like ''%' + edtFindText.Text + '%'' '
             + 'order by b.bizcode, b.name ';
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        InitDataFetch;
        grdMain.OnRowChanging(grdMain, 0, 1, Allow);
      end else begin
        GridClear(grdMain);
        grdMain.RowCount := 3;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    grdMain.Row := 1;
    grdMain.SetFocus();
  end;
  //==chkbxFormCalled.Enabled := True;
end;

procedure TBM130.chkbxFormCalledClick(Sender: TObject);
begin
  if chkbxFormCalled.Checked then begin
    try
      BM130_1 := TBM130_1.Create(Application);
      BM130_1.Show;
    finally
      bm130_1.InitDataFetch(grdMain.Cells[1, grdMain.Row]);
      bm130_1.edtBizCode.Text := grdMain.Cells[1, grdMain.Row];
      bm130_1.edtBizName.Text := grdMain.Cells[2, grdMain.Row];
      grdMain.SetFocus;
    end;
  end else begin
    BM130_1.Close;
  end;
end;

procedure TBM130.chkbxPayBankClick(Sender: TObject);
begin
  if chkbxPayBank.Checked then begin
    gbBankInfo.Enabled := True;
    edtBankName.Color := clWhite;
    edtMaster.Color := clWhite;
    edtAccountNo.Color := clWhite;
    edtBankName1.Color := clWhite;
    edtAccountNo1.Color := clWhite;
  end else begin
    gbBankInfo.Enabled := False;
    edtBankName.Color := $00CCCCCC;
    edtMaster.Color := $00CCCCCC;
    edtAccountNo.Color := $00CCCCCC;
    edtBankName1.Color := $00CCCCCC;
    edtAccountNo1.Color := $00CCCCCC;
  end;
end;

procedure TBM130.chkbxPayBankKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if chkbxPayBank.Checked then begin
      SelectNext(Sender as TWinControl, True, True);
    end else begin
      edtDetailManager.SetFocus;
    end;
  end;
end;

procedure TBM130.cmbbxPayDivChange(Sender: TObject);
begin
  if cmbbxPayDiv.ItemIndex = 5 then begin
    edtOfferRate.Enabled := True;
    edtOfferRate.Visible := True;
    Label26.Visible := True;
  end else begin
    edtOfferRate.Enabled := False;
    edtOfferRate.Visible := False;
    Label26.Visible := False;
  end;
end;

procedure TBM130.edtBuyRate1Exit(Sender: TObject);
begin
  if Length(edtBuyRate1.Text) = 0 then edtBuyRate1.Text := '0';
end;

procedure TBM130.edtDetailBuyRateExit(Sender: TObject);
begin
  if Length(edtDetailBuyRate.Text) = 0 then edtDetailBuyRate.Text := '0';
end;

procedure TBM130.edtDetailTransBackNameExit(Sender: TObject);
var
  nValue : integer;
begin
  if Length(edtDetailTransBackName.Text) = 0 then Exit;

  nValue := 0;
  try
    SQLtext := 'select * from trans '
             + 'where name like ''%' + edtDetailTransBackName.Text + '%'' '
             + 'order by name';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtDetailTransBackName.Text := FieldByName('name').AsString;
        edtDetailTransBackCode.Text := FieldByName('transcode').AsString;
        nValue := 1;
      end;
    end;
  finally

  end;

  if nValue = 0 then begin
    TransFind := TTransFind.Create(Self);
    try
      TransFind.txtTransName := Self.edtDetailTransBackName.Text;
      TransFind.ShowModal;
    finally
      if TransFind.ModalResult = mrOK then begin
        Self.edtDetailTransBackName.Text := StringReplace(TransFind.txtTransName,'-', '', [rfReplaceAll]);
        Self.edtDetailTransBackCode.Text := TransFind.txtTransCode;
      end;
      TransFind.Free;
    end;
  end;
end;

procedure TBM130.edtDetailTransNameExit(Sender: TObject);
var
  nValue : integer;
begin
  if Length(edtDetailTransName.Text) = 0 then Exit;

  nValue := 0;
  try
    SQLtext := 'select * from trans '
             + 'where name like ''%' + edtDetailTransName.Text + '%'' '
             + 'order by name';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtDetailTransName.Text := FieldByName('name').AsString;
        edtDetailTransCode.Text := FieldByName('transcode').AsString;
        nValue := 1;
      end;
    end;
  finally

  end;

  if nValue = 0 then begin
    TransFind := TTransFind.Create(Self);
    try
      TransFind.txtTransName := Self.edtDetailTransName.Text;
      TransFind.ShowModal;
    finally
      if TransFind.ModalResult = mrOK then begin
        Self.edtDetailTransName.Text := StringReplace(TransFind.txtTransName,'-', '', [rfReplaceAll]);
        Self.edtDetailTransCode.Text := TransFind.txtTransCode;
      end;
      TransFind.Free;
    end;
  end;
end;

procedure TBM130.edtFax_NoExit(Sender: TObject);
begin
  if btnRegist.Tag = 1 then begin
    if Trim(edtDetailFax.Text) = '' then edtDetailFax.Text := edtFax_No.Text;
  end;
end;

procedure TBM130.edtFindTextEnter(Sender: TObject);
begin
  edtFindText.Clear;
end;

procedure TBM130.edtFindTextKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Sender = cmbbxBizStyle then begin
      edtDetailManager.SetFocus
    end else begin
      SelectNext(Sender as TWinControl, True, True);
    end;
  end;
end;

procedure TBM130.edtNameExit(Sender: TObject);
begin
  if btnRegist.Tag = 1 then begin
    SQLText := 'select * from biz where name = ''' + edtName.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        Application.MessageBox('동일한 이름의 거래처가 존재합니다.', '확인', MB_OK);
      end;
    end;
  end;
end;

procedure TBM130.edtPasswordExit(Sender: TObject);
begin
  if btnRegist.Tag = 1 then begin
    SQLText := 'select * from biz where password = ''' + edtPassword.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        Application.MessageBox('동일한 이름의 사업장명이 존재합니다.', '확인', MB_OK);
      end;
    end;

    if Trim(edtName.Text) = '' then edtName.Text := edtPassword.Text;
  end;
end;

procedure TBM130.edtTel1_NoExit(Sender: TObject);
begin
  if btnRegist.Tag = 1 then begin
    if Trim(edtDetailTel1.Text) = '' then edtDetailTel1.Text := edtTel1_No.Text;
  end;
end;

procedure TBM130.edtTel2_NoExit(Sender: TObject);
begin
  if btnRegist.Tag = 1 then begin
    if Trim(edtDetailTel2.Text) = '' then edtDetailTel2.Text := edtTel2_No.Text;
  end;
end;

procedure TBM130.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if chkbxFormCalled.Checked then BM130_1.Close;
  Action := caFree;
end;

procedure TBM130.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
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

procedure TBM130.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(4, 80);

  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxDetailOrderBranch.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxDetailOrderBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
  end;

  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKindCategory.Clear;
    cmbbxKindCategory.Items.AddObject('전체', TObject(0));
    for i := 0 to RecordCount-1 do begin
      cmbbxKindCategory.Items.AddObject(FieldByName('kindname').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKindCategory.ItemIndex := 0;
  end;
end;

procedure TBM130.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
    VK_F7 : btnCancelClick(Self);
    VK_F8 : btnRegistClick(Self);
    VK_F9 : btnModifyClick(Self);
  end;
end;

procedure TBM130.FormShow(Sender: TObject);
var
  i : integer;
begin
  DetailPanel.Enabled := False;

  chkbxFormCalled.Enabled := False;
  edtFindText.Clear;
  edtFindText.SetFocus;
end;

procedure TBM130.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM130.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4..8]) then HAlign := taCenter;
  //--if (ARow > 0) and (ACol in [7, 8]) then HAlign := taRightJustify;
end;

procedure TBM130.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  grdMain.Row := ARow;
  if (ARow > 0) and (ACol = 4) then begin
    try
      BM130_2 := TBM130_2.Create(Application);
      BM130_2.edtBizCode.Text := grdMain.Cells[0, ARow];
      BM130_2.edtBizName.Text := grdMain.Cells[1, ARow];
      BM130_2.ShowModal;
    finally
      BM130_2.Free;
    end;
    grdMain.SetFocus;
  end;
end;

procedure TBM130.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(4, 80);
    if ACol in [0, 1] then SortSettings.Column := ACol;
    QSort;
    HideColumns(4, 80);
  end;
  grdMain.OnRowChanging(grdMain, 0, grdMain.Row, Allow);
end;

procedure TBM130.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2..4]) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 1) then HAlign := taLeftJustify;
end;

procedure TBM130.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..1 : AStyle := ssAlphabetic;
    5..39 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM130.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM130.InitDataFetch;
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
      Cells[0, i] := FieldByName('bizcode').AsString;
      Cells[1, i] := FieldByName('name').AsString;
      case FieldByname('biz_kind').AsInteger of
        1 : Cells[2, i] := '도서';
        2 : Cells[2, i] := '음반';
        3 : Cells[2, i] := '문구';
        4 : Cells[2, i] := '잡화';
        5 : Cells[2, i] := '기타';
      end;
      AddButton(3, i, 32, 19, '재고', AdvGrid.haCenter, AdvGrid.vaCenter);

      //--Hide Column (Biz)
      Cells[10,i] := FieldByName('ceo').AsString;
      Cells[11,i] := FieldByName('biz_no').AsString;
      Cells[12,i] := FieldByName('id_no').AsString;

      Cells[13,i] := FieldByName('biz_div').AsString;
      Cells[14,i] := FieldByName('buy_div').AsString;
      Cells[15,i] := FieldByName('pay_div').AsString;
      Cells[16,i] := FieldByName('sale_div').AsString;

      Cells[17,i] := FieldByName('category').AsString;
      Cells[18,i] := FieldByName('item').AsString;
      Cells[19,i] := FieldByName('homepage').AsString;
      Cells[20,i] := FieldByName('buy_rate').AsString;
      Cells[21,i] := FieldByName('offer_rate').AsString;
      Cells[22,i] := FieldByName('paybill_date').AsString;

      Cells[23,i] := FieldByName('password').AsString;
      Cells[24,i] := FieldByName('tel1_no').AsString;
      Cells[25,i] := FieldByName('tel2_no').AsString;
      Cells[26,i] := FieldByName('fax_no').AsString;
      Cells[27,i] := FieldByName('post').AsString;
      Cells[28,i] := FieldByName('addr').AsString;
      Cells[29,i] := FieldByName('addr_detail').AsString;

      Cells[30,i] := FieldByName('left_money').AsString;
      Cells[31,i] := FieldByName('emp_no').AsString;
      Cells[32,i] := FieldByName('reg_date').AsString;
      Cells[33,i] := FieldByName('mod_date').AsString;
      Cells[34,i] := FieldByName('biz_kind').AsString;
      Cells[35,i] := FieldByName('sale_state').AsString;

      Cells[36,i] := FieldByName('meet_div').AsString;
      Cells[37,i] := FieldByName('gruaranty_money').AsString;
      Cells[38,i] := FieldByName('note_date').AsString;
      Cells[39,i] := FieldByName('biz_style').AsString;
      Cells[40,i] := FieldByName('main_div').AsString;
      Cells[41,i] := FieldByName('note_div').AsString;
      Cells[42,i] := FieldByName('limit_money').AsString;
      Cells[43,i] := FieldByName('tax_email').AsString;
      Cells[44,i] := FieldByName('paybill_kind').AsString;

      //--Bank
      Cells[50,i] := FieldByName('bankname').AsString;
      Cells[51,i] := FieldByName('account_no').AsString;
      Cells[52,i] := FieldByName('master').AsString;
      Cells[53,i] := FieldByName('bankname1').AsString;
      Cells[54,i] := FieldByName('account_no1').AsString;
      Cells[55,i] := FieldByName('master1').AsString;
      Cells[56,i] := FieldByName('bank_code').AsString;

      //--Hide Column (BizDe)
      Cells[61,i] := MainForm.UserBranchName;
      Cells[62,i] := FieldByName('manager').AsString;
      Cells[63,i] := FieldByName('direct_flag').AsString;
      Cells[64,i] := FieldByName('bizstop_flag').AsString;
      Cells[65,i] := FieldByName('return_div').AsString;

      Cells[66,i] := FieldByName('tel1').AsString;
      Cells[67,i] := FieldByName('tel2').AsString;
      Cells[68,i] := FieldByName('fax').AsString;

      Cells[69,i] := FieldByName('branch_rate').AsString;
      Cells[70,i] := FieldByName('sendway_flag').AsString;
      Cells[71,i] := FieldByName('order_branch').AsString;
      if Cells[71, i] = '' then Cells[71, i] := MainForm.UserBranchCode;

      Cells[72,i] := FieldByName('email').AsString;

      Cells[73,i] := FieldByName('trans').AsString;
      Cells[74,i] := FieldByName('transback').AsString;

      Cells[75,i] := StringReplace(FieldByName('memo').AsString, #10#10, #13, [rfReplaceAll]);

      Cells[76,i] := FieldByName('scm_fromdate').AsString;
      Cells[77,i] := FieldByName('scm_todate').AsString;

      Next;
    end;
    EndUpdate;
    for i := 0 to 4 do Cells[i, RowCount-1] := '';
    Cells[1, RowCount-1] := '거래처수 : ' + FormatFloat('#,##0', RecordCount) + ' 건';
    FloatingFooter.Invalidate;
  end;
end;

procedure TBM130.ModifyDataFetch;
var
  CurRow : integer;
begin
  CurRow := grdMain.Row;
  btnFind.OnClick(Self);
  grdMain.Row := CurRow;
end;

procedure TBM130.Report130GetValue(const VarName: string; var Value: Variant);
begin
  {
  if CompareText(VarName, 'branch') = 0 then  Value := '지점명 : ' + lblBranchName.Caption;
  if CompareText(VarName, 'kind1') = 0 then  Value := '구분 : ' + cmbbxBizCategory.Text;
  if cmbbxBizCategory.ItemIndex = 0 then begin
    if CompareText(VarName, 'kind2') = 0 then  Value := '거래처명 : ' + edtFindText.Text;
  end else begin
    if CompareText(VarName, 'kind2') = 0 then  Value := '거래처명 : 전체';
  end;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS130.RecNo];
  if CompareText(VarName, 'bizcode') = 0 then Value := StringArray[1][StringDS130.RecNo];
  if CompareText(VarName, 'bizname') = 0 then Value := StringArray[2][StringDS130.RecNo];
  if CompareText(VarName, 'bizkind') = 0 then Value := StringArray[3][StringDS130.RecNo];
  if CompareText(VarName, 'tel1') = 0 then Value := StringArray[4][StringDS130.RecNo];
  if CompareText(VarName, 'tel2') = 0 then Value := StringArray[5][StringDS130.RecNo];
  if CompareText(VarName, 'fax') = 0 then Value := StringArray[6][StringDS130.RecNo];
  if StringArray[7][StringDS130.RecNo] = '0' then begin
    if CompareText(VarName, 'purchase_text') = 0 then Value := '';
  end else begin
    if CompareText(VarName, 'purchase_text') = 0 then Value := '현매';
  end;
  if StringArray[8][StringDS130.RecNo] = '0' then begin
    if CompareText(VarName, 'direct_text') = 0 then Value := '';
  end else begin
    if CompareText(VarName, 'direct_text') = 0 then Value := '직거래';
  end;
  if StringArray[9][StringDS130.RecNo] = '0' then begin
    if CompareText(VarName, 'bizstop_text') = 0 then Value := '';
  end else begin
    if CompareText(VarName, 'bizstop_text') = 0 then Value := '거래종료';
  end;
  }
end;

procedure TBM130.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist, btnModify, btnCancel]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM130.btnPostFindClick(Sender: TObject);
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

procedure TBM130.btnPreviewClick(Sender: TObject);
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
      StringArray[4, aIndex] := Cells[22,i];
      StringArray[5, aIndex] := Cells[23,i];
      StringArray[6, aIndex] := Cells[24,i];
      StringArray[7, aIndex] := Cells[29,i];
      StringArray[8, aIndex] := Cells[30,i];
      StringArray[9, aIndex] := Cells[31,i];
    end;
    StringDS130.RangeEnd := reCount;
    StringDS130.RangeEndCount := iRow;
    Report130.ShowReport;
    //--Report130.PrepareReport();
    //--Report130.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM130.btnPrintClick(Sender: TObject);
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
      StringArray[4, aIndex] := Cells[22,i];
      StringArray[5, aIndex] := Cells[23,i];
      StringArray[6, aIndex] := Cells[24,i];
      StringArray[7, aIndex] := Cells[29,i];
      StringArray[8, aIndex] := Cells[30,i];
      StringArray[9, aIndex] := Cells[31,i];
    end;
    StringDS130.RangeEnd := reCount;
    StringDS130.RangeEndCount := iRow;
    //--Report130.ShowReport;
    Report130.PrepareReport();
    Report130.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM130.DetailDataFetch(iRow: Integer);
var
  i : integer;
  xBizCode : string;
begin
  with grdMain do begin
    edtBizNo.Text := Cells[11, iRow];
    edtPassword.Text := Cells[23, iRow];
    edtCeo.Text := Cells[10, iRow];

    edtIdNo.Text := Cells[12, iRow];
    edtCategory.Text := Cells[17, iRow];
    edtItem.Text := Cells[18, iRow];

    edtTel1_No.Text := Cells[24, iRow];
    edtTel2_No.Text := Cells[25, iRow];
    edtFax_No.Text := Cells[26, iRow];

    edtPost.Text := Cells[27, iRow];
    edtAddress.Text := Cells[28, iRow];
    edtAddress2.Text := Cells[29, iRow];

    cmbbxBuyDiv.ItemIndex := Ints[14, iRow];
    cmbbxMeetDiv.ItemIndex := Ints[36, iRow];
    edtGuarantyMoney.Value := Floats[37, iRow];

    edtBizCode.Text := Cells[0, iRow];
    edtName.Text := Cells[1, iRow];
    cmbbxBizKind.ItemIndex := Ints[34, iRow]-1;

    cmbbxMainDiv.ItemIndex := Ints[40, iRow];
    cmbbxNoteDiv.ItemIndex := Ints[41, iRow];
    cmbbxPayBillKind.ItemIndex := Ints[44, iRow];

    cmbbxPayDiv.ItemIndex := Ints[15, iRow]-1;
    edtLimitMoney.Value := Floats[42, iRow];
    if Cells[22, iRow] = '말일' then begin
      cmbbxPayBillDate.ItemIndex := 0;
    end else begin
      cmbbxPayBillDate.ItemIndex := 1;
    end;

    cmbbxSaleDiv.ItemIndex := Ints[16, iRow];
    edtBuyRate1.Text := Cells[20, iRow];
    cmbbxSaleState.ItemIndex := Ints[35, iRow];

    edtTaxEmail.Text := Cells[43, iRow];
    cmbbxBizStyle.ItemIndex := Ints[39, iRow];

    //--Bank Info
    if Length(Cells[50, iRow]) = 0 then begin
      chkbxPayBank.Checked := False;
    end else begin
      chkbxPayBank.Checked := True;
    end;
    edtBankName.Text := Cells[50, iRow];
    edtAccountNo.Text := Cells[51, iRow];
    edtMaster.Text := Cells[52, iRow];
    edtBankName1.Text := Cells[53, iRow];
    edtAccountNo1.Text := Cells[54, iRow];

    //--Branch Info
    edtDetailBranchName.Text := Cells[61, iRow];
    edtDetailManager.Text := Cells[62, iRow];

    chkbxDirect.Checked := False;
    if Cells[63, iRow] = '1' then chkbxDirect.Checked := True;
    chkbxBizStop.Checked := False;
    if Cells[64, iRow] = '1' then chkbxBizStop.Checked := True;
    chkbxReturn.Checked := False;
    if Cells[65, iRow] = '1' then chkbxReturn.Checked := True;


    edtDetailTel1.Text := Cells[66, iRow];
    edtDetailTel2.Text := Cells[67, iRow];
    edtDetailFax.Text := TrimMASK(Cells[68, iRow]);

    edtDetailBuyRate.Text := Cells[69, iRow];
    cmbbxDetailSendWay.ItemIndex := Ints[70, iRow];
    if Cells[71, iRow] <> '' then begin
      for i := 0 to cmbbxDetailOrderBranch.Items.Count-1 do begin
        if IntToStr(Integer(cmbbxDetailOrderBranch.Items.Objects[i])) = Cells[71, iRow] then begin
          cmbbxDetailOrderBranch.ItemIndex := i;
          Break;
        end;
      end;
    end else begin
      cmbbxDetailOrderBranch.ItemIndex := -1;
    end;
    edtDetailEmail.Text := Cells[72, iRow];

    if Cells[76, iRow] = '' then begin
      dtpScmFromDate.Date := StrTodate('2017-02-01');
    end else begin
      dtpScmFromDate.Date := StrTodate(Copy(Cells[76, iRow],1,4)+'-'+Copy(Cells[76, iRow],5,2)+'-'+Copy(Cells[76, iRow],7,2));
    end;
    if Cells[77, iRow] = '' then begin
      dtpScmToDate.Date := StrTodate('2017-02-01');
    end else begin
      dtpScmToDate.Date := StrTodate(Copy(Cells[77, iRow],1,4)+'-'+Copy(Cells[77, iRow],5,2)+'-'+Copy(Cells[77, iRow],7,2));
    end;

    //--trans
    edtDetailTransCode.Text := Cells[73, iRow];
    if edtDetailTransCode.Text <> '' then begin
      SQLText := 'select * from trans where transcode = ''' + edtDetailTransCode.Text + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtDetailTransName.Text := FieldByName('name').AsString;
        end else begin
          edtDetailTransName.Text := '';
        end;
      end;
    end else begin
      edtDetailTransName.Text := '';
    end;

    //--transback
    edtDetailTransBackCode.Text := Cells[74, iRow];
    if edtDetailTransBackCode.Text <> '' then begin
      SQLText := 'select * from trans where transcode = ''' + edtDetailTransBackCode.Text + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtDetailTransBackName.Text := FieldByName('name').AsString;
        end else begin
          edtDetailTransBackName.Text := '';
        end;
      end;
    end else begin
      edtDetailTransBackName.Text := '';
    end;
    edtDetailMemo.Text := Cells[75, iRow];
  end;

  xBizCode := grdMain.Cells[0, iRow];
  GridClear(grdDetail);
  try
    SQLText := 'select b.branchcode, b.nickname as branchname, '
             + '  bd.tel1, bd.tel2, bd.fax, bd.buy_rate, bd.direct_flag, return_div, bd.bizstop_flag, bd.main_div, '
             + '  bd.memo, nvl(t.trans_name,'''') as trans_name, nvl(tb.transback_name,'''') as transback_name '
             + 'from bizde bd, branch b, '
             + '  (select bd.branchcode, bd.bizcode, name as trans_name from bizde bd, trans t where bd.trans = t.transcode(+)) t, '
             + '  (select bd.branchcode, bd.bizcode, name as transback_name from bizde bd, trans t where bd.transback = t.transcode(+)) tb '
             + 'where bd.bizcode = ''' + xBizCode + ''' '
             + '  and bd.branchcode = b.branchcode '
             + '  and bd.branchcode = t.branchcode(+) '
             + '  and bd.bizcode = t.bizcode(+) '
             + '  and bd.branchcode = tb.branchcode(+) '
             + '  and bd.bizcode = tb.bizcode(+) '
             + 'order by b.branchcode ';
    with dm1.OraQuery6, grdDetail do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := FieldByName('branchname').AsString;
          Cells[1, i] := FieldByName('tel1').AsString;
          Cells[2, i] := FieldByName('tel2').AsString;
          Cells[3, i] := TrimMASK(FieldByName('fax').AsString);
          AddCheckBox(4, i, False, False);
          if FieldByName('direct_flag').AsString = '1' then AddCheckBox(4, i, True, False);
          AddCheckBox(5, i, False, True);
          if FieldByName('return_div').AsString = '1' then AddCheckBox(5, i, True, False);
          AddCheckBox(6, i, False, True);
          if FieldByName('bizstop_flag').AsString = '1' then AddCheckBox(6, i, True, False);
          AddCheckBox(7, i, False, True);
          if FieldByName('main_div').AsString = '1' then AddCheckBox(7, i, True, False);
          Floats[8,i] := FieldByName('buy_rate').AsFloat;
          Cells[9, i] := FieldByName('trans_name').AsString;
          Cells[10,i] := FieldByName('transback_name').AsString;
          Cells[11,i] := FieldByName('memo').AsString;
          Next;
        end;
        EndUpdate;
      end else begin
        RowCount := 2;
      end;
    end;
  finally
    grdDetail.Row := 1;
  end;
  {
  if chkbxFormCalled.Checked then begin
    bm130_1.InitDataFetch(grdMain.Cells[0, iRow]);
    bm130_1.edtBizCode.Text := grdMain.Cells[0, iRow];
    bm130_1.edtBizName.Text := grdMain.Cells[1, iRow];
  end;
  }
  grdMain.SetFocus;
end;

end.
