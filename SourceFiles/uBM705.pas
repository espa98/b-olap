unit uBM705;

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
  TBM705 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    btnRegist: TLMDButton;
    btnRegistCancel: TLMDButton;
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
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure edtFindBizNameExit(Sender: TObject);
    procedure dtpAccountDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtOwnerCompareMoneyExit(Sender: TObject);
    procedure edtBizCompareMoneyExit(Sender: TObject);
    procedure edtOwnerSettleMoneyExit(Sender: TObject);
    procedure edtBizSettleMoneyExit(Sender: TObject);
    procedure btnRegistCancelClick(Sender: TObject);
    procedure dtpCompareDateExit(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM705: TBM705;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM705.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM705.btnRegistCancelClick(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
  dtpAccountDate.Date := Now();
  dtpCompareDate.Date := Now();
  edtOwnerEmpName.Clear;
  edtBizEmpName.Clear;
  edtOwnerCompareMoney.Text := '0';
  edtBizCompareMoney.Text := '0';
  edtOwnerSettleMoney.Text := '0';
  edtBizSettleMoney.Text := '0';
  memMemo.Clear;
  edtFindBizName.SetFocus;
end;

procedure TBM705.btnRegistClick(Sender: TObject);
begin
  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    Application.MessageBox('매입처를 선택해 주세요.', '확인', MB_OK);
    edtFindBizName.SetFocus;
    Exit;
  end;

  SQLText := 'select * from account_compare '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '  and compare_date = ''' + FormatDateTime('yyyymmdd', dtpCompareDate.Date) + ''' ';
  with dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      Application.MessageBox('해당 대조일자에 이미 대조자료가 존재합니다.'#13'확인 후 등록하세요.', '확인', MB_OK);
      Exit;
    end;
  end;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'insert into account_compare (branchcode, bizcode, compare_date, '
             + ' dd_name, dd_account_money, dd_settle_money, '
             + ' biz_name, biz_account_money, biz_settle_money, '
             + ' emp_no, account_date, memo) '
             + 'values ('
             + ' ''' + MainForm.UserBranchCode + ''', '
             + ' ''' + edtFindBizCode.Text + ''', '
             + ' ''' + FormatDateTime('yyyymmdd', dtpCompareDate.Date) + ''', '
             + ' ''' + edtOwnerEmpName.Text + ''', '
             + ' '   + Remove_Comma(edtOwnerCompareMoney.Text) + ', '
             + ' '   + Remove_Comma(edtOwnerSettleMoney.Text) + ', '
             + ' ''' + edtBizEmpName.Text + ''', '
             + ' '   + Remove_Comma(edtBizCompareMoney.Text) + ', '
             + ' '   + Remove_Comma(edtBizSettleMoney.Text) + ', '
             + ' ''' + MainForm.UserCode + ''', '
             + ' ''' + FormatDateTime('yyyymmdd', dtpAccountDate.Date) + ''', '
             + ' ''' + memMemo.Lines.Text + ''') ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('장부대조 등록에 성공했습니다.', '확인', MB_OK);
    btnRegistCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('장부대조 등록에 실패했습니다.', '확인', MB_OK);
  end;
end;

procedure TBM705.dtpAccountDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM705.dtpCompareDateExit(Sender: TObject);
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

procedure TBM705.edtBizCompareMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtBizCompareMoney.Text)) = 0 then edtBizCompareMoney.Text := '0';
  edtBizCompareMoney.Text := Add_Comma(Remove_Comma(edtBizCompareMoney.Text));
end;

procedure TBM705.edtOwnerSettleMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtOwnerSettleMoney.Text)) = 0 then edtOwnerSettleMoney.Text := '0';
  edtOwnerSettleMoney.Text := Add_Comma(Remove_Comma(edtOwnerSettleMoney.Text));
  if StrToFloat(Remove_Comma(edtOwnerSettleMoney.Text)) < 0 then begin
    edtOwnerSettleMoney.Font.Color := clRed;
  end else begin
    edtOwnerSettleMoney.Font.Color := clBlack;
  end;
end;

procedure TBM705.edtBizSettleMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtBizSettleMoney.Text)) = 0 then edtBizSettleMoney.Text := '0';
  edtBizSettleMoney.Text := Add_Comma(Remove_Comma(edtBizSettleMoney.Text));
  if StrToFloat(Remove_Comma(edtBizSettleMoney.Text)) < 0 then begin
    edtBizSettleMoney.Font.Color := clRed;
  end else begin
    edtBizSettleMoney.Font.Color := clBlack;
  end;
end;

procedure TBM705.edtOwnerCompareMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtOwnerCompareMoney.Text)) = 0 then edtOwnerCompareMoney.Text := '0';
  edtOwnerCompareMoney.Text := Add_Comma(Remove_Comma(edtOwnerCompareMoney.Text));
end;

procedure TBM705.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
end;

procedure TBM705.edtFindBizNameExit(Sender: TObject);
begin
  if not edtFindBizName.Modified then Exit;

  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    edtFindBizName.SetFocus;
    Exit;
  end;
end;

procedure TBM705.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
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

procedure TBM705.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM705.FormCreate(Sender: TObject);
begin
  SQLText := 'select * from branch where branchcode = ''' + MainForm.UserBranchCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    lblBranchName.Caption := FieldByName('Name').AsString;
    lblOwnerName.Caption := FieldByName('NickName').AsString;
  end;
end;

procedure TBM705.FormShow(Sender: TObject);
begin
  btnRegistCancel.OnClick(Self);
  SQLText := 'select * from employeemanage where emp_no = ''' + MainForm.UserCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    edtOwnerEmpName.Text := FieldByName('Name').AsString;
  end;
end;

end.
