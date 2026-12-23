unit uBM130_3;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass,
  tmsAdvGridExcel, CurrEdit;

type
  TBM130_3 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    lblTitle: TLabel;
    Panel4: TPanel;
    btnRegist: TLMDButton;
    btnModify: TLMDButton;
    btnCancel: TLMDButton;
    btnClose: TLMDButton;
    Label1: TLabel;
    LMDSimplePanel2: TLMDSimplePanel;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    Detail1Panel: TPanel;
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
    btnPostFind: TSpeedButton;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    gbBankInfo: TGroupBox;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    edtAccountNo: TEdit;
    edtMaster: TEdit;
    cmbbxBuy_Kind: TComboBox;
    edtName: TEdit;
    edtAddress: TEdit;
    edtCategory: TEdit;
    edtItem: TEdit;
    edtBuyRate1: TEdit;
    edtOfferRate1: TEdit;
    edtPayDate: TEdit;
    edtBizNo: TMaskEdit;
    edtPost: TMaskEdit;
    edtCeo: TEdit;
    edtIdNo: TMaskEdit;
    edtHomePage: TEdit;
    edtRegDate: TEdit;
    chkbxPayBank: TCheckBox;
    Edit1: TEdit;
    Label2: TLabel;
    edtBizName: TEdit;
    Label26: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label42: TLabel;
    Label46: TLabel;
    Label50: TLabel;
    Edit3: TEdit;
    Label51: TLabel;
    Edit4: TEdit;
    Label52: TLabel;
    Label53: TLabel;
    Label6: TLabel;
    edtBizCode: TEdit;
    Label36: TLabel;
    edtDetailTel1: TEdit;
    chkbxDetailTel1All: TCheckBox;
    Label21: TLabel;
    edtDetailManager: TEdit;
    edtDetailTel2: TEdit;
    chkbxDetailTel2All: TCheckBox;
    Label44: TLabel;
    Label37: TLabel;
    edtDetailFax: TEdit;
    chkbxDetailFaxAll: TCheckBox;
    Label54: TLabel;
    ComboBox1: TComboBox;
    Label55: TLabel;
    ComboBox2: TComboBox;
    ComboBox3: TComboBox;
    ComboBox4: TComboBox;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    CurrencyEdit1: TCurrencyEdit;
    ComboBox5: TComboBox;
    ComboBox6: TComboBox;
    Label56: TLabel;
    CurrencyEdit2: TCurrencyEdit;
    Label57: TLabel;
    ComboBox7: TComboBox;
    Label58: TLabel;
    ComboBox8: TComboBox;
    ComboBox9: TComboBox;
    Label18: TLabel;
    cmbbxDetailPayControl: TComboBox;
    ComboBox10: TComboBox;
    ComboBox11: TComboBox;
    Detail2Panel: TPanel;
    Label22: TLabel;
    Label3: TLabel;
    Label41: TLabel;
    Label47: TLabel;
    edtDetailBranchName: TEdit;
    edtDetailBuyRate: TEdit;
    edtDetailGuarantyMoney: TEdit;
    edtDetailLimitMoney: TEdit;
    edtDetailTransCode: TEdit;
    chkbxGuarantyMoney: TCheckBox;
    chkbxLimitMoney: TCheckBox;
    chkbxPurchase: TCheckBox;
    chkbxDirect: TCheckBox;
    chkbxBizStop: TCheckBox;
    Label45: TLabel;
    cmbbxDetailSendWay: TComboBox;
    Label20: TLabel;
    edtDetailEmail: TEdit;
    Label32: TLabel;
    edtDetailTransBackCode: TEdit;
    Label24: TLabel;
    edtDetailTransName: TEdit;
    Label25: TLabel;
    edtDetailTransBackName: TEdit;
    Label19: TLabel;
    cmbbxDetailOrderBranch: TComboBox;
    Label17: TLabel;
    edtDetailMemo: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPostFindClick(Sender: TObject);
    procedure btnModifyClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure edtDetailTransNameExit(Sender: TObject);
    procedure edtDetailTransBackNameExit(Sender: TObject);
    procedure chkbxPayBankKeyPress(Sender: TObject; var Key: Char);
    procedure edtPayDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtBuyRate1Exit(Sender: TObject);
    procedure edtOfferRate1Exit(Sender: TObject);
    procedure edtDetailBuyRateExit(Sender: TObject);
    procedure edtDetailOfferRateExit(Sender: TObject);
    procedure edtDetailLimitMoneyExit(Sender: TObject);
    procedure edtDetailGuarantyMoneyExit(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edtNameExit(Sender: TObject);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
    nInsertCheck : integer;
    NewBizCode : string;
    StringArray : array of array of string;
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
    OpenState : string;
  end;

var
  BM130_3: TBM130_3;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, uDataUnit, GUnit_3, uPostFind, uTransFind;

procedure TBM130_3.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..9, 12..23] then ExportCellAsString := True;
  if GridCol in [10, 11] then ExportCellAsString := False;
end;

procedure TBM130_3.btnCancelClick(Sender: TObject);
begin
  {
  MainPanel.Enabled := True;

  if btnRegist.Tag = 1 then begin
    if nInsertCheck = 0 then begin
      DetailDataFetch(grdMain.Row);
    end else begin
      //--InitDataFetch;
      cmbbxSelectKind.ItemIndex := 0;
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
  }
end;

procedure TBM130_3.btnModifyClick(Sender: TObject);
//var
  //i, ARow : Integer;
  //xPassword, xModDate : string;
  //xBizStop, xDirect, xPurchase : string;
begin
  {
  ARow := grdMain.Row;

  if btnModify.Tag = 0 then begin
    btnModify.Tag := 1;
    btnRegist.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnModify.Caption := '수정완료(F9)';
    DetailPanel.Enabled := True;

    if Length(edtBuyRate1.Text) = 0 then edtBuyRate1.Text := '0';
    if Length(edtOfferRate1.Text) = 0 then edtOfferRate1.Text := '0';

    //--BizDe
    SQLText := 'select * from bizde '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and bizcode = ''' + edtBizCode.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        edtDetailBranchName.Text := MainForm.UserBranchName;
        edtDetailManager.Text := '';
        edtDetailTel1.Text := '';
        edtDetailTel2.Text := '';
        edtDetailFax.Text := '';
        edtDetailEmail.Text := '';
        edtDetailBuyRate.Text := '0';
        edtDetailOfferRate.Text := '0';
        cmbbxDetailSendWay.ItemIndex := 0;
        chkbxPurchase.Checked := False;
        chkbxDirect.Checked := False;
        chkbxBizStop.Checked := False;
        chkbxGuarantyMoney.Checked := False;
        edtDetailGuarantyMoney.Text := '0';
        chkbxLimitMoney.Checked := False;
        edtDetailLimitMoney.Text := '0';
        edtDetailTransName.Text := '';
        edtDetailTransCode.Text := '';
        edtDetailTransBackName.Text := '';
        edtDetailTransBackCode.Text := '';
        for i := 0 to cmbbxDetailOrderBranch.Items.Count-1 do begin
          if IntToStr(Integer(cmbbxDetailOrderBranch.Items.Objects[i])) = MainForm.UserBranchCode then begin
            cmbbxDetailOrderBranch.ItemIndex := i;
          end;
        end;
        cmbbxDetailPayControl.ItemIndex := 0;
        edtDetailMemo.Text := '';
      end;
    end;
    cmbbxBiz_Div.SetFocus;
  end else if btnModify.Tag = 1 then begin
    if Length(edtName.Text) = 0 then begin
      Application.MessageBox('거래처명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;
     }
    //--Same BizName Modify Error
    {
    SQLText := 'select * from biz '
             + 'where name = ''' + edtName.Text + ''' '
             + '  and bizcode <> ''' + edtBizCode.Text + ''' ';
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
    }
    {
    xPassword := '';
    try
      SQLText := 'select * from biz where bizcode = ''' + edtBizCode.Text + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          Application.MessageBox('거래처정보가 존재하지 않습니다.', '경고', mb_OK);
          Exit;
        end;
      end;

      dm1.OraSession1.StartTransaction;
      try
        xModDate := FormatDateTime('yyyymmdd', Now());

        //--Biz
        SQLText := 'update biz set '
                 + ' Name = ''' + edtName.Text + ''', '
                 + ' Ceo = ''' + edtCeo.Text + ''', '
                 + ' Biz_No = ''' + edtBizNo.Text + ''', '
                 + ' Id_No = ''' + edtIdNo.Text + ''', '
                 //==
                 + ' Buy_Div = ''1'', '
                 + ' Pay_Div = ''0'', '
                 + ' Sale_Div = ''Y'', '
                 + ' Biz_Kind = ''' + IntToStr(cmbbxKindCategory.ItemIndex+1) + ''', '
                 //==
                 + ' Post = ''' + edtPost.Text + ''', '
                 + ' Addr = ''' + edtAddress.Text + ''', '
                 + ' Category = ''' + edtCategory.Text + ''', '
                 + ' Item = ''' + edtItem.Text + ''', '
                 + ' HomePage = ''' + edtHomePage.Text + ''', '
                 + ' Biz_Div = ''' + IntToStr(cmbbxBiz_Div.ItemIndex+1) + ''', '
                 + ' Buy_Rate = ' + edtBuyRate1.Text + ', '
                 + ' Offer_Rate = ' + edtOfferRate1.Text + ', '
                 + ' PayBill_Date = ''' + edtPayDate.Text + ''', '
                 + ' Password = ''' + xPassword + ''', '
                 + ' Mod_date = ''' + xModDate + ''', '
                 + ' Emp_No = ''' + MainForm.UserCode + ''' '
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
              SQLText := 'insert into bank (BizCode, Account_No, Name, Master, '
                       + '  Reg_Date, Mod_Date, Emp_no) '
                       + 'values ('
                       + ' ''' + edtBizCode.Text + ''', '
                       + ' ''' + edtAccountNo.Text + ''', '
                       + ' ''' + edtBankName.Text + ''', '
                       + ' ''' + edtMaster.Text + ''', '
                       + ' ''' + StringReplace(edtRegDate.Text,'-','',[rfReplaceAll]) + ''', '
                       + ' ''' + xModDate + ''', '
                       + ' ''' + MainForm.UserCode + ''') ';
            end else begin
              xModDate := FormatDateTime('yyyymmdd', Now());
              SQLText := 'update bank set '
                       + ' Account_No = ''' + edtAccountNo.Text + ''', '
                       + ' Name = ''' + edtBankName.Text + ''', '
                       + ' Master = ''' + edtMaster.Text + ''', '
                       + ' Reg_Date = ''' + StringReplace(edtRegDate.Text,'-','',[rfReplaceAll]) + ''', '
                       + ' Mod_Date = ''' + xModDate + ''', '
                       + ' Emp_no = ''' + MainForm.UserCode + ''' '
                       + 'where bizcode = ''' + edtBizCode.Text + ''' ';
            end;
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end;
        end;

        //--BizDe
        xBizStop := '0';
        if chkbxBizStop.Checked then xBizStop := '1';
        xDirect := '0';
        if chkbxDirect.Checked then xDirect := '1';
        xPurchase := '0';
        if chkbxPurchase.Checked then xPurchase := '1';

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
            SQLText := 'insert into bizde (BranchCode, BizCode, Manager, Trans, TransBack, Tel1, Tel2, '
                     + ' Fax, Reg_Date, Buy_Rate, Offer_Rate, Limit_Money, Guaranty_Money, Locale_Code, '
                     + ' DivBiz_Code, BizStop_Flag, Memo, Direct_Flag, Purchase_Flag, SendWay_Flag, Email, '
                     + ' Mod_Date, Emp_no, Order_Branch) '
                     + 'values ('
                     + ' ''' + MainForm.UserBranchCode + ''', '
                     + ' ''' + edtBizCode.Text + ''', '
                     + ' ''' + edtDetailManager.Text + ''', '
                     + ' ''' + edtDetailTransCode.Text + ''', '
                     + ' ''' + edtDetailTransBackCode.Text + ''', '
                     + ' ''' + edtDetailTel1.Text + ''', '
                     + ' ''' + edtDetailTel2.Text + ''', '
                     + ' ''' + edtDetailFax.Text + ''', '
                     + ' ''' + StringReplace(edtRegDate.Text,'-','',[rfReplaceAll]) + ''', '
                     + ' '   + edtDetailBuyRate.Text + ', '
                     + ' '   + edtDetailOfferRate.Text + ', '
                     + ' '   + edtDetailLimitMoney.Text + ', '
                     + ' '   + edtDetailGuarantyMoney.Text + ', '
                     + ' ''001'', '
                     + ' ''' + Format('%2.2d', [cmbbxDetailPayControl.ItemIndex]) + ''', '
                     + ' ''' + xBizStop + ''', '
                     + ' ''' + edtDetailMemo.Text + ''', '
                     + ' ''' + xDirect + ''', '
                     + ' ''' + xPurchase + ''', '
                     + ' ''' + IntToStr(cmbbxDetailSendWay.ItemIndex) + ''', '
                     + ' ''' + edtDetailEmail.Text + ''', '
                     + ' ''' + xModDate + ''', '
                     + ' ''' + MainForm.UserCode + ''', '
                     + ' ''' + IntToStr(Integer(cmbbxDetailOrderBranch.Items.Objects[cmbbxDetailOrderBranch.ItemIndex])) + ''') ';
          end else begin
            xModDate := FormatDateTime('yyyymmdd', Now());
            SQLText := 'update bizde set '
                     + ' Manager = ''' + edtDetailManager.Text + ''', '
                     + ' Trans = ''' + edtDetailTransCode.Text + ''', '
                     + ' TransBack = ''' + edtDetailTransBackCode.Text + ''', '
                     + ' Tel1 = ''' + edtDetailTel1.Text + ''', '
                     + ' Tel2 = ''' + edtDetailTel2.Text + ''', '
                     + ' Fax = ''' + edtDetailFax.Text + ''', '
                     + ' Reg_Date = ''' + StringReplace(edtRegDate.Text,'-','',[rfReplaceAll]) + ''', '
                     + ' Buy_Rate = ' + edtDetailBuyRate.Text + ', '
                     + ' Offer_Rate = ' + edtDetailOfferRate.Text + ', '
                     + ' Limit_Money = ' + edtDetailLimitMoney.Text + ', '
                     + ' Guaranty_Money = ' + edtDetailGuarantyMoney.Text + ', '
                     + ' Locale_Code = ''001'', '
                     + ' DivBiz_Code = ''' + Format('%2.2d', [cmbbxDetailPayControl.ItemIndex]) + ''', '
                     + ' BizStop_Flag = ''' + xBizStop + ''', '
                     + ' Memo = ''' + edtDetailMemo.Text + ''', '
                     + ' Direct_Flag = ''' + xDirect + ''', '
                     + ' Purchase_Flag = ''' + xPurchase + ''', '
                     + ' SendWay_Flag = ''' + IntToStr(cmbbxDetailSendWay.ItemIndex) + ''', '
                     + ' Email = ''' + edtDetailEmail.Text + ''', '
                     + ' Mod_Date = ''' + xModDate + ''', '
                     + ' Emp_no = ''' + MainForm.UserCode + ''', '
                     + ' Order_Branch = ''' + IntToStr(Integer(cmbbxDetailOrderBranch.Items.Objects[cmbbxDetailOrderBranch.ItemIndex])) + ''' '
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
      except
        dm1.OraSession1.Rollback;
        Application.MessageBox('거래처정보 수정에 실패하였습니다.', '확인', MB_OK);
      end;
    finally
      with grdMain do begin
        BeginUpdate;
        Cells[2, ARow] := edtName.Text;
        case cmbbxBiz_Div.ItemIndex of
          1 : Cells[3, ARow] := '매입';
          2 : Cells[3, ARow] := '매출';
          3 : Cells[3, ARow] := '매입/매출';
        end;
        Cells[5, ARow] := edtCeo.Text;
        Cells[6, ARow] := edtBizNo.Text;
        Cells[7, ARow] := edtIdNo.Text;
        Cells[8, ARow] := edtPost.Text;
        Cells[9, ARow] := edtAddress.Text;
        Cells[10,ARow] := edtCategory.Text;
        Cells[11,ARow] := edtItem.Text;
        Cells[12,ARow] := edtBuyRate1.Text;
        Cells[13,ARow] := edtOfferRate1.Text;
        Cells[14,ARow] := edtPayDate.Text;
        Cells[15,ARow] := edtRegDate.Text;
        Cells[16,ARow] := edtHomePage.Text;
        Cells[17,ARow] := edtBankName.Text;
        Cells[18,ARow] := edtMaster.Text;
        Cells[19,ARow] := edtAccountNo.Text;
        Cells[20,ARow] := MainForm.UserBranchName;
        Cells[21,ARow] := edtDetailManager.Text;
        Cells[22,ARow] := edtDetailTel1.Text;
        Cells[23,ARow] := edtDetailTel2.Text;
        Cells[24,ARow] := edtDetailFax.Text;
        Cells[25,ARow] := edtDetailEmail.Text;
        Cells[26,ARow] := edtDetailBuyRate.Text;
        Cells[27,ARow] := edtDetailOfferRate.Text;
        Cells[28,ARow] := IntToStr(cmbbxDetailSendWay.ItemIndex);
        Cells[29,ARow] := xPurchase;
        Cells[30,ARow] := xDirect;
        Cells[31,ARow] := xBizStop;
        Cells[32,ARow] := edtDetailGuarantyMoney.Text;
        Cells[33,ARow] := edtDetailLimitMoney.Text;
        Cells[34,ARow] := edtDetailTransCode.Text;
        Cells[35,ARow] := edtDetailTransBackCode.Text;
        Cells[36,ARow] := IntToStr(Integer(cmbbxDetailOrderBranch.Items.Objects[cmbbxDetailOrderBranch.ItemIndex]));
        Cells[37,ARow] := IntToStr(cmbbxDetailPayControl.ItemIndex);
        Cells[38,ARow] := edtDetailMemo.Text;
        Cells[39,ARow] := edtBizCode.Text;
        EndUpdate;
      end;
      btnCancel.OnClick(Self);
    end;
  end;
  }
end;

procedure TBM130_3.btnRegistClick(Sender: TObject);
//var
  //i : Integer;
  //xPassword, xModDate : string;
  //xBizStop, xDirect, xPurchase : string;
begin
  {
  if btnRegist.Tag = 0 then begin
    nInsertCheck := 0;
    btnRegist.Tag := 1;
    btnModify.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnRegist.Caption := '등록완료(F8)';
    DetailPanel.Enabled := True;
    //--Biz
    edtBizCode.Clear;
    cmbbxBiz_Div.ItemIndex := 0;
    edtName.Clear;
    edtCeo.Clear;
    edtBizNo.Clear;
    edtIdNo.Clear;
    edtPost.Clear;
    edtAddress.Clear;
    edtItem.Clear;
    edtCategory.Clear;
    edtBuyRate1.Text := '0';
    edtOfferRate1.Text := '0';
    edtPayDate.Clear;
    edtRegDate.Text := FormatDateTime('yyyy-mm-dd', Now());
    edtHomePage.Clear;
    //--Bank
    chkbxPayBank.Checked := False;
    edtBankName.Clear;
    edtMaster.Clear;
    edtAccountNo.Clear;
    //--BizDe
    chkbxDetailTel1All.Enabled := False;
    chkbxDetailTel2All.Enabled := False;
    chkbxDetailFaxAll.Enabled := False;

    edtDetailBranchName.Text := MainForm.UserBranchName;
    edtDetailManager.Text := '';
    edtDetailTel1.Text := '';
    edtDetailTel2.Text := '';
    edtDetailFax.Text := '';
    edtDetailEmail.Text := '';
    edtDetailBuyRate.Text := '0';
    edtDetailOfferRate.Text := '0';
    cmbbxDetailSendWay.ItemIndex := 0;
    chkbxPurchase.Checked := False;
    chkbxDirect.Checked := False;
    chkbxBizStop.Checked := False;
    chkbxGuarantyMoney.Checked := False;
    edtDetailGuarantyMoney.Text := '0';
    chkbxLimitMoney.Checked := False;
    edtDetailLimitMoney.Text := '0';
    edtDetailTransName.Text := '';
    edtDetailTransCode.Text := '';
    edtDetailTransBackName.Text := '';
    edtDetailTransBackCode.Text := '';
    for i := 0 to cmbbxDetailOrderBranch.Items.Count-1 do begin
      if IntToStr(Integer(cmbbxDetailOrderBranch.Items.Objects[i])) = MainForm.UserBranchCode then begin
        cmbbxDetailOrderBranch.ItemIndex := i;
      end;
    end;
    cmbbxDetailPayControl.ItemIndex := 0;
    edtDetailMemo.Text := '';

    cmbbxBiz_Div.SetFocus;
  end else if btnRegist.Tag = 1 then begin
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

      xPassword := '';
      xModDate := '';

      try
        //--Biz
        SQLText := 'insert into biz (BizCode, Name, Ceo, Biz_No, Id_No, '
                 + ' Buy_Div, Pay_Div, Sale_Div, Biz_Kind, '
                 + ' Post, Addr, Category, Item, Reg_Date, HomePage, Biz_Div, Buy_Rate, Offer_Rate, PayBill_Date, Password, Emp_No) '
                 + 'values ('
                 + ' ''' + NewBizCode + ''', '
                 + ' ''' + edtName.Text + ''', '
                 + ' ''' + edtCeo.Text + ''', '
                 + ' ''' + edtBizNo.Text + ''', '
                 + ' ''' + edtIdNo.Text + ''', '
                 //==
                 + ' ''1'',''0'', ''Y'', '
                 + ' ''' + IntToStr(cmbbxKindCategory.ItemIndex+1) + ''', '
                 //==
                 + ' ''' + edtPost.Text + ''', '
                 + ' ''' + edtAddress.Text + ''', '
                 + ' ''' + edtCategory.Text + ''', '
                 + ' ''' + edtItem.Text + ''', '
                 + ' ''' + StringReplace(edtRegDate.Text,'-','',[rfReplaceAll]) + ''', '
                 + ' ''' + edtHomePage.Text + ''', '
                 + ' ''1'', '  //--IntToStr(cmbbxBiz_Div.ItemIndex+1)
                 + ' '   + edtBuyRate1.Text + ', '
                 + ' '   + edtOfferRate1.Text + ', '
                 + ' ''' + edtPayDate.Text + ''', '
                 + ' ''' + xPassword + ''', '
                 + ' ''' + MainForm.UserCode + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--Bank
        if (chkbxPayBank.Checked) then begin
          SQLText := 'insert into bank (BizCode, Account_No, Name, Master, Reg_Date, Mod_Date, Emp_no) '
                   + 'values ('
                   + ' ''' + NewBizCode + ''', '
                   + ' ''' + edtAccountNo.Text + ''', '
                   + ' ''' + edtBankName.Text + ''', '
                   + ' ''' + edtMaster.Text + ''', '
                   + ' ''' + StringReplace(edtRegDate.Text,'-','',[rfReplaceAll]) + ''', '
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
        xBizStop := '0';
        if chkbxBizStop.Checked then xBizStop := '1';
        xDirect := '0';
        if chkbxDirect.Checked then xDirect := '1';
        xPurchase := '0';
        if chkbxPurchase.Checked then xPurchase := '1';

        SQLText := 'insert into bizde (BranchCode, BizCode, Manager, Trans, TransBack, Tel1, Tel2, '
                 + ' Fax, Reg_Date, Buy_Rate, Offer_Rate, Limit_Money, Guaranty_Money, Locale_Code, '
                 + ' DivBiz_Code, BizStop_Flag, Memo, Direct_Flag, Purchase_Flag, SendWay_Flag, Email, '
                 + ' Mod_Date, Emp_no, Order_Branch) '
                 + 'values ('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + NewBizCode + ''', '
                 + ' ''' + edtDetailManager.Text + ''', '
                 + ' ''' + edtDetailTransCode.Text + ''', '
                 + ' ''' + edtDetailTransBackCode.Text + ''', '
                 + ' ''' + edtDetailTel1.Text + ''', '
                 + ' ''' + edtDetailTel2.Text + ''', '
                 + ' ''' + edtDetailFax.Text + ''', '
                 + ' ''' + StringReplace(edtRegDate.Text,'-','',[rfReplaceAll]) + ''', '
                 + ' '   + edtDetailBuyRate.Text + ', '
                 + ' '   + edtDetailOfferRate.Text + ', '
                 + ' '   + edtDetailLimitMoney.Text + ', '
                 + ' '   + edtDetailGuarantyMoney.Text + ', '
                 + ' ''001'', '
                 + ' ''' + Format('%2.2d', [cmbbxDetailPayControl.ItemIndex]) + ''', '
                 + ' ''' + xBizStop + ''', '
                 + ' ''' + edtDetailMemo.Text + ''', '
                 + ' ''' + xDirect + ''', '
                 + ' ''' + xPurchase + ''', '
                 + ' ''' + IntToStr(cmbbxDetailSendWay.ItemIndex) + ''', '
                 + ' ''' + edtDetailEmail.Text + ''', '
                 + ' ''' + xModDate + ''', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''' + IntToStr(Integer(cmbbxDetailOrderBranch.Items.Objects[cmbbxDetailOrderBranch.ItemIndex])) + ''') ';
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
  }
end;

procedure TBM130_3.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM130_3.chkbxPayBankKeyPress(Sender: TObject; var Key: Char);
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

procedure TBM130_3.edtBuyRate1Exit(Sender: TObject);
begin
  if Length(edtBuyRate1.Text) = 0 then edtBuyRate1.Text := '0';
end;

procedure TBM130_3.edtDetailBuyRateExit(Sender: TObject);
begin
  if Length(edtDetailBuyRate.Text) = 0 then edtDetailBuyRate.Text := '0';
end;

procedure TBM130_3.edtDetailGuarantyMoneyExit(Sender: TObject);
begin
  if Length(edtDetailGuarantyMoney.Text) = 0 then edtDetailGuarantyMoney.Text := '0';
end;

procedure TBM130_3.edtDetailLimitMoneyExit(Sender: TObject);
begin
  if Length(edtDetailLimitMoney.Text) = 0 then edtDetailLimitMoney.Text := '0';
end;

procedure TBM130_3.edtDetailOfferRateExit(Sender: TObject);
begin
  //if Length(edtDetailOfferRate.Text) = 0 then edtDetailOfferRate.Text := '0';
end;

procedure TBM130_3.edtDetailTransBackNameExit(Sender: TObject);
var
  nValue : integer;
begin
  if Length(edtDetailTransBackName.Text) = 0 then Exit;

  nValue := 0;
  try
    SQLtext := 'select * from trans '
             + 'where name like ''' + edtDetailTransBackName.Text + '%'' '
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

procedure TBM130_3.edtDetailTransNameExit(Sender: TObject);
var
  nValue : integer;
begin
  if Length(edtDetailTransName.Text) = 0 then Exit;

  nValue := 0;
  try
    SQLtext := 'select * from trans '
             + 'where name like ''' + edtDetailTransName.Text + '%'' '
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

procedure TBM130_3.edtNameExit(Sender: TObject);
begin
  {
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
  }
end;

procedure TBM130_3.edtOfferRate1Exit(Sender: TObject);
begin
  if Length(edtOfferRate1.Text) = 0 then edtOfferRate1.Text := '0';
end;

procedure TBM130_3.edtPayDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtHomePage.SetFocus;
  end;
end;

procedure TBM130_3.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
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

procedure TBM130_3.FormCreate(Sender: TObject);
//--var
  //--i : integer;
begin
  {
  grdMain.HideColumns(4, 60);

  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxDetailOrderBranch.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxDetailOrderBranch.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
  end;

  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    //cmbbxBiz_Div.Clear;
    cmbbxKindCategory.Clear;
    for i := 0 to RecordCount-1 do begin
      //cmbbxBiz_Div.Items.AddObject(FieldByName('kindname').AsString, TObject(FieldByName('kind').AsInteger));
      cmbbxKindCategory.Items.AddObject(FieldByName('kindname').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    //cmbbxBiz_Div.ItemIndex := 0;
    cmbbxKindCategory.ItemIndex := 0;
  end;
  }
end;

procedure TBM130_3.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F7 : btnCancelClick(Self);
    VK_F8 : btnRegistClick(Self);
    VK_F9 : btnModifyClick(Self);
  end;
end;

procedure TBM130_3.FormShow(Sender: TObject);
begin
  //
end;

procedure TBM130_3.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM130_3.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4..6, 9]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [7, 8]) then HAlign := taRightJustify;
end;

procedure TBM130_3.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist, btnModify, btnCancel]);
  //--if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM130_3.btnPostFindClick(Sender: TObject);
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

end.
