unit uBM707;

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
  TBM707 = class(TForm)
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
    dtpAccountDate: TDateTimePicker;
    edtFindBizName: TEdit;
    edtFindBizCode: TEdit;
    Label2: TLabel;
    Shape1: TShape;
    Shape2: TShape;
    Shape3: TShape;
    Shape4: TShape;
    Shape5: TShape;
    Shape6: TShape;
    lblOwnerName: TLabel;
    lblBizName: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    edtOwnerEmpName: TEdit;
    edtBizEmpName: TEdit;
    edtOwnerCompareMoney: TEdit;
    edtBizCompareMoney: TEdit;
    edtOwnerSettleMoney: TEdit;
    edtBizSettleMoney: TEdit;
    memMemo: TMemo;
    Label3: TLabel;
    dtpCompareDate: TDateTimePicker;
    Label1: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameExit(Sender: TObject);
    procedure dtpAccountDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtOwnerCompareMoneyExit(Sender: TObject);
    procedure edtBizCompareMoneyExit(Sender: TObject);
    procedure edtOwnerSettleMoneyExit(Sender: TObject);
    procedure edtBizSettleMoneyExit(Sender: TObject);
    procedure dtpCompareDateExit(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    xSettleBranchCode, xSettleBizCode, xSettleCompare_date, xSettleAccount_date : string;
  end;

var
  BM707: TBM707;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM707.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM707.btnRegistClick(Sender: TObject);
begin
  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    Application.MessageBox('매입처를 선택해 주세요.', '확인', MB_OK);
    edtFindBizName.SetFocus;
    Exit;
  end;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'update account_compare set '
             + '  dd_name = ''' + edtOwnerEmpName.Text + ''', '
             + '  dd_account_money = ' + Remove_Comma(edtOwnerCompareMoney.Text) + ', '
             + '  dd_settle_money = ' + Remove_Comma(edtOwnerSettleMoney.Text) + ', '
             + '  biz_name = ''' + edtBizEmpName.Text + ''', '
             + '  biz_account_money = ' + Remove_Comma(edtBizCompareMoney.Text) + ', '
             + '  biz_settle_money = ' + Remove_Comma(edtBizSettleMoney.Text) + ', '
             + '  emp_no = ''' + MainForm.UserCode + ''', '
             + '  memo = ''' + memMemo.Lines.Text + ''' '
             + 'where branchcode = ''' + xSettleBranchCode + ''' '
             + '  and bizcode = ''' + xSettleBizCode + ''' '
             + '  and compare_date = ''' + xSettleCompare_date + ''' '
             + '  and account_date = ''' + xSettleAccount_date + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('장부대조 자료를 수정하였습니다.', '확인', MB_OK);
    btnClose.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('장부대조 자료 수정에 실패하였습니다.', '확인', MB_OK);
  end;
end;

procedure TBM707.dtpAccountDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM707.dtpCompareDateExit(Sender: TObject);
begin
  //--마감확인
  SQLText := 'select m_flag from closing '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and yearmonth = ''' + FormatDateTime('yyyymm', dtpCompareDate.Date) + ''' ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      if fieldbyname('m_flag').asstring = '1' then begin
        Application.MessageBox('마감된 일자입니다.', '확인', MB_OK);
        dtpCompareDate.SetFocus;
      end;
    end;
  end;
end;

procedure TBM707.edtBizCompareMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtBizCompareMoney.Text)) = 0 then edtBizCompareMoney.Text := '0';
  edtBizCompareMoney.Text := Add_Comma(Remove_Comma(edtBizCompareMoney.Text));
end;

procedure TBM707.edtOwnerSettleMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtOwnerSettleMoney.Text)) = 0 then edtOwnerSettleMoney.Text := '0';
  edtOwnerSettleMoney.Text := Add_Comma(Remove_Comma(edtOwnerSettleMoney.Text));
  if StrToFloat(Remove_Comma(edtOwnerSettleMoney.Text)) < 0 then begin
    edtOwnerSettleMoney.Font.Color := clRed;
  end else begin
    edtOwnerSettleMoney.Font.Color := clBlack;
  end;
end;

procedure TBM707.edtBizSettleMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtBizSettleMoney.Text)) = 0 then edtBizSettleMoney.Text := '0';
  edtBizSettleMoney.Text := Add_Comma(Remove_Comma(edtBizSettleMoney.Text));
  if StrToFloat(Remove_Comma(edtBizSettleMoney.Text)) < 0 then begin
    edtBizSettleMoney.Font.Color := clRed;
  end else begin
    edtBizSettleMoney.Font.Color := clBlack;
  end;
end;

procedure TBM707.edtOwnerCompareMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtOwnerCompareMoney.Text)) = 0 then edtOwnerCompareMoney.Text := '0';
  edtOwnerCompareMoney.Text := Add_Comma(Remove_Comma(edtOwnerCompareMoney.Text));
end;

procedure TBM707.edtFindBizNameExit(Sender: TObject);
begin
  if not edtFindBizName.Modified then Exit;

  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    edtFindBizName.SetFocus;
    Exit;
  end;
end;

procedure TBM707.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtFindBizName.Text)) = 0 then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from biz where name Like ''%' + Trim(edtFindBizName.Text) + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtFindBizName.Text := FieldByName('name').AsString;
        edtFindBizCode.Text := FieldByName('bizcode').AsString;
        lblBizName.Caption := FieldByName('name').AsString;
      end else begin
        BizFind1 := TBizFind1.Create(Self);
        try
          BizFind1.txtSelectName := edtFindBizName.Text;
          BizFind1.ShowModal;
        finally
          if BizFind1.ModalResult = mrOk then begin
            Self.edtFindBizName.Text := BizFind1.txtSelectName;
            Self.edtFindBizCode.Text := BizFind1.txtSelectCode;
            Self.lblBizName.Caption := BizFind1.txtSelectName;
          end else begin
            Self.edtFindBizName.Clear;
            Self.edtFindBizCode.Clear;
          end;
          BizFind1.Free;
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM707.FormActivate(Sender: TObject);
begin
  SQLText := 'select * from branch where branchcode = ''' + xSettleBranchCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    lblBranchName.Caption := FieldByName('Name').AsString;
    lblOwnerName.Caption := FieldByName('NickName').AsString;
  end;

  SQLText := 'select a.branchcode, a.bizcode, z.name as bizname, '
           + '  to_date(a.compare_date, ''yyyy-mm-dd'') as compare_date, '
           + '  to_date(a.account_date, ''yyyy-mm-dd'') as account_date, '
           + '  a.dd_name, a.biz_name, '
           + '  a.dd_account_money, a.biz_account_money, a.dd_settle_money, a.biz_settle_money, '
           + '  a.memo '
           + 'from account_compare a, biz z '
           + 'where a.branchcode = ''' + xSettleBranchCode + ''' '
           + '  and a.bizcode = z.bizcode '
           + '  and a.compare_date = ''' + xSettleCompare_date + ''' '
           + '  and a.account_date = ''' + xSettleAccount_date + ''' '
           + '  and a.bizcode = ''' + xSettleBizCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtFindBizName.Text := FieldByName('bizname').AsString;
      edtFindBizCode.Text := FieldByName('bizcode').AsString;
      dtpAccountDate.Date := FieldByName('account_date').AsDateTime;
      dtpCompareDate.Date := FieldByName('compare_date').AsDateTime;
      edtOwnerEmpName.Text := FieldByName('dd_name').AsString;
      edtBizEmpName.Text := FieldByName('biz_name').AsString;
      edtOwnerCompareMoney.Text := Add_Comma(FieldByName('dd_account_money').AsString);
      edtBizCompareMoney.Text := Add_Comma(FieldByName('biz_account_money').AsString);
      edtOwnerSettleMoney.Text := Add_Comma(FieldByName('dd_settle_money').AsString);
      edtBizSettleMoney.Text := Add_Comma(FieldByName('biz_settle_money').AsString);
      memMemo.Lines.Text := FieldByName('memo').AsString;;
    end;
  end;
  edtOwnerCompareMoney.SetFocus;
end;

procedure TBM707.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM707.FormCreate(Sender: TObject);
begin
  //
end;

procedure TBM707.FormShow(Sender: TObject);
begin
  //
end;

end.
