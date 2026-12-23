unit uBM4251;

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
  TBM4251 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    btnRegist: TLMDButton;
    lblBranchName: TLabel;
    MainPanel: TLMDSimplePanel;
    Label4: TLabel;
    dtpBillDate: TDateTimePicker;
    edtFindBizName: TEdit;
    edtFindBizCode: TEdit;
    Label2: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    edtCashMoney: TEdit;
    memMemo: TMemo;
    Label1: TLabel;
    Label6: TLabel;
    Label3: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    edtSaleMoney1: TEdit;
    edtSaleMoney3: TEdit;
    edtSaleMoney2: TEdit;
    edtSaleMoney4: TEdit;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    edtOnlineMoney: TEdit;
    edtCardMoney: TEdit;
    edtCouponMoney: TEdit;
    edtFeeMoney: TEdit;
    edtDcMoney: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure edtFindBizNameExit(Sender: TObject);
    procedure dtpBillDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtCashMoneyExit(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure edtOnlineMoneyExit(Sender: TObject);
    procedure edtCardMoneyExit(Sender: TObject);
    procedure edtCouponMoneyExit(Sender: TObject);
    procedure edtFeeMoneyExit(Sender: TObject);
    procedure edtDcMoneyExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    PublicBranchCode, PublicBizCode, PublicBillDate : string;
  end;

var
  BM4251: TBM4251;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind2;

procedure TBM4251.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM4251.btnRegistClick(Sender: TObject);
begin
  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'update bill2 set '
             + '  cash_money = ' + Remove_Comma(edtCashMoney.Text) + ', '
             + '  online_money = ' + Remove_Comma(edtOnlineMoney.Text) + ', '
             + '  card_money = ' + Remove_Comma(edtCardMoney.Text) + ', '
             + '  coupon_money = ' + Remove_Comma(edtCouponMoney.Text) + ', '
             + '  dc_money = ' + Remove_Comma(edtDcMoney.Text) + ', '
             + '  fee = ' + Remove_Comma(edtFeeMoney.Text) + ', '
             + '  memo = ''' + Trim(memMemo.Lines.Text) + ''' '
             + ' where branchcode = ''' + PublicBranchCode + ''' '
             + '   and bizcode = ''' + edtFindBizCode.Text + ''' '
             + '   and bill_date = ''' + FormatDateTime('yyyymmdd', dtpBillDate.Date) + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('수금내역을  수정하였습니다.',ddconfirm,MB_OK)
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('수금 수정을 실패했습니다.',dderror,MB_OK);
  end;
end;

procedure TBM4251.dtpBillDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM4251.edtCardMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtCardMoney.Text)) = 0 then edtCardMoney.Text := '0';
  edtCardMoney.Text := Add_Comma(Remove_Comma(edtCardMoney.Text));
  if StrToFloat(Remove_Comma(edtCardMoney.Text)) < 0 then begin
    edtCardMoney.Font.Color := clRed;
  end else begin
    edtCardMoney.Font.Color := clBlack;
  end;
end;

procedure TBM4251.edtCashMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtCashMoney.Text)) = 0 then edtCashMoney.Text := '0';
  edtCashMoney.Text := Add_Comma(Remove_Comma(edtCashMoney.Text));
  if StrToFloat(Remove_Comma(edtCashMoney.Text)) < 0 then begin
    edtCashMoney.Font.Color := clRed;
  end else begin
    edtCashMoney.Font.Color := clBlack;
  end;
end;

procedure TBM4251.edtCouponMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtCouponMoney.Text)) = 0 then edtCouponMoney.Text := '0';
  edtCouponMoney.Text := Add_Comma(Remove_Comma(edtCouponMoney.Text));
  if StrToFloat(Remove_Comma(edtCouponMoney.Text)) < 0 then begin
    edtCouponMoney.Font.Color := clRed;
  end else begin
    edtCouponMoney.Font.Color := clBlack;
  end;
end;

procedure TBM4251.edtDcMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtDcMoney.Text)) = 0 then edtDcMoney.Text := '0';
  edtDcMoney.Text := Add_Comma(Remove_Comma(edtDcMoney.Text));
  if StrToFloat(Remove_Comma(edtDcMoney.Text)) < 0 then begin
    edtDcMoney.Font.Color := clRed;
  end else begin
    edtDcMoney.Font.Color := clBlack;
  end;
end;

procedure TBM4251.edtFeeMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtFeeMoney.Text)) = 0 then edtFeeMoney.Text := '0';
  edtFeeMoney.Text := Add_Comma(Remove_Comma(edtFeeMoney.Text));
  if StrToFloat(Remove_Comma(edtFeeMoney.Text)) < 0 then begin
    edtFeeMoney.Font.Color := clRed;
  end else begin
    edtFeeMoney.Font.Color := clBlack;
  end;
end;

procedure TBM4251.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
end;

procedure TBM4251.edtFindBizNameExit(Sender: TObject);
begin
  if not edtFindBizName.Modified then Exit;

  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    edtFindBizName.SetFocus;
    Exit;
  end else begin
    edtCashMoney.Clear;
    edtOnlineMoney.Clear;
    edtCardMoney.Clear;
    edtCouponMoney.Clear;
    edtFeeMoney.Clear;
    edtDcMoney.Clear;
    memMemo.Clear;
  end;
end;

procedure TBM4251.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
var
  xSaleMoney1, xSaleMoney2, xSaleMoney3, xSaleMoney4 : Currency;
begin
  if Length(Trim(edtFindBizName.Text)) = 0 then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from biz where name Like ''' + Trim(edtFindBizName.Text) + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtFindBizName.Text := FieldByName('name').AsString;
        edtFindBizCode.Text := FieldByName('bizcode').AsString;
      end else begin
        BizFind2 := TBizFind2.Create(Self);
        try
          BizFind2.txtSelectName := edtFindBizName.Text;
          BizFind2.ShowModal;
        finally
          if BizFind2.ModalResult = mrOk then begin
            Self.edtFindBizName.Text := BizFind2.txtSelectName;
            Self.edtFindBizCode.Text := BizFind2.txtSelectCode;
          end else begin
            Self.edtFindBizName.Clear;
            Self.edtFindBizCode.Clear;
          end;
          BizFind2.Free;
        end;
      end;

      if Length(Trim(edtFindBizCode.Text)) <> 0 then begin
        xSaleMoney1 := 0;
        xSaleMoney2 := 0;
        xSaleMoney3 := 0;
        xSaleMoney4 := 0;

        SQLText := 'select money from delivery_jank '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
        with dm1.OraQuery7 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount > 0 then begin
            xSaleMoney1 := xSaleMoney1 + FieldByName('money').AsCurrency;
          end;
        end;

        SQLText := 'select sum(out_totalmoney) as outtotal, sum(in_totalmoney) as intotal '
                + 'from delivery2 '
                + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                + '  and bizcode = ''' + edtFindBizCode.Text + ''' '
                + '  and state_flag in (''2'',''4'') ';
        with dm1.OraQuery7 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount > 0 then begin
            xSaleMoney1 := xSaleMoney1 + FieldByName('outtotal').AsCurrency;
            xSaleMoney2 := xSaleMoney2 + FieldByName('intotal').AsCurrency;
          end;
        end;

        SQLText := 'select sum(cash_money+online_money+card_money+coupon_money+dc_money+fee) as bill_money '
                 + 'from bill2 '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
        with dm1.OraQuery7 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount > 0 then begin
            xSaleMoney3 := xSaleMoney3 + FieldByName('bill_money').AsCurrency;
          end;
        end;
        xSaleMoney4 := xSaleMoney1 - xSaleMoney2 - xSaleMoney3;

        edtSaleMoney1.Text := Add_Comma(CurrToStr(xSaleMoney1));
        edtSaleMoney2.Text := Add_Comma(CurrToStr(xSaleMoney2));
        edtSaleMoney3.Text := Add_Comma(CurrToStr(xSaleMoney3));
        edtSaleMoney4.Text := Add_Comma(CurrToStr(xSaleMoney4));
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM4251.edtOnlineMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtOnlineMoney.Text)) = 0 then edtOnlineMoney.Text := '0';
  edtOnlineMoney.Text := Add_Comma(Remove_Comma(edtOnlineMoney.Text));
  if StrToFloat(Remove_Comma(edtOnlineMoney.Text)) < 0 then begin
    edtOnlineMoney.Font.Color := clRed;
  end else begin
    edtOnlineMoney.Font.Color := clBlack;
  end;
end;

procedure TBM4251.FormActivate(Sender: TObject);
var
  xSaleMoney1, xSaleMoney2, xSaleMoney3, xSaleMoney4 : Currency;
begin
  SQLText := 'select * from branch where branchcode = ''' + PublicBranchCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      lblBranchName.Caption := FieldByName('Name').AsString;
    end;
  end;

  dtpBillDate.DateTime := StrToDateTime(PublicBillDate);

  SQLText := 'select * from biz where bizcode = ''' + Trim(PublicBizCode) + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtFindBizName.Text := FieldByName('name').AsString;
      edtFindBizCode.Text := FieldByName('bizcode').AsString;
    end;
  end;

  xSaleMoney1 := 0;
  xSaleMoney2 := 0;
  xSaleMoney3 := 0;
  xSaleMoney4 := 0;

  SQLText := 'select money from delivery_jank '
           + 'where branchcode = ''' + PublicBranchCode + ''' '
           + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      xSaleMoney1 := xSaleMoney1 + FieldByName('money').AsCurrency;
    end;
  end;

  SQLText := 'select sum(out_totalmoney) as outtotal, sum(in_totalmoney) as intotal '
           + 'from delivery2 '
           + 'where branchcode = ''' + PublicBranchCode + ''' '
           + '  and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '  and state_flag in (''2'',''4'') ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      xSaleMoney1 := xSaleMoney1 + FieldByName('outtotal').AsCurrency;
      xSaleMoney2 := xSaleMoney2 + FieldByName('intotal').AsCurrency;
    end;
  end;

  SQLText := 'select sum(cash_money+online_money+card_money+coupon_money+dc_money+fee) as bill_money '
           + 'from bill2 '
           + 'where branchcode = ''' + PublicBranchCode + ''' '
           + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      xSaleMoney3 := xSaleMoney3 + FieldByName('bill_money').AsCurrency;
    end;
  end;
  xSaleMoney4 := xSaleMoney1 - xSaleMoney2 - xSaleMoney3;

  edtSaleMoney1.Text := Add_Comma(CurrToStr(xSaleMoney1));
  edtSaleMoney2.Text := Add_Comma(CurrToStr(xSaleMoney2));
  edtSaleMoney3.Text := Add_Comma(CurrToStr(xSaleMoney3));
  edtSaleMoney4.Text := Add_Comma(CurrToStr(xSaleMoney4));

  SQLText := 'select * from bill2 '
           + 'where branchcode = ''' + PublicBranchCode + ''' '
           + '  and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '  and bill_date = ''' + FormatDateTime('yyyymmdd', dtpBillDate.Date) + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtCashMoney.Text := Add_Comma(CurrToStr(FieldByName('cash_money').AsCurrency));
      edtOnlineMoney.Text := Add_Comma(CurrToStr(FieldByName('online_money').AsCurrency));
      edtCardMoney.Text := Add_Comma(CurrToStr(FieldByName('card_money').AsCurrency));
      edtCouponMoney.Text := Add_Comma(CurrToStr(FieldByName('coupon_money').AsCurrency));
      edtFeeMoney.Text := Add_Comma(CurrToStr(FieldByName('fee').AsCurrency));
      edtDcMoney.Text := Add_Comma(CurrToStr(FieldByName('dc_money').AsCurrency));
      memMemo.Lines.Text := StringReplace(FieldByName('memo').AsString,#10#10,#13,[rfReplaceAll]);
    end;
  end;

  edtCashMoney.SetFocus;
end;

procedure TBM4251.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM4251.FormCreate(Sender: TObject);
begin
//
end;

procedure TBM4251.FormShow(Sender: TObject);
begin
//
end;

end.
