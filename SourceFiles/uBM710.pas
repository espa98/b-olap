unit uBM710;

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
  TBM710 = class(TForm)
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
    dtpSettleDate: TDateTimePicker;
    edtFindBizName: TEdit;
    edtFindBizCode: TEdit;
    Label2: TLabel;
    Shape5: TShape;
    Shape6: TShape;
    Label10: TLabel;
    Label11: TLabel;
    edtSettleMoney: TEdit;
    memMemo: TMemo;
    Label1: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure edtFindBizNameExit(Sender: TObject);
    procedure dtpSettleDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtSettleMoneyExit(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    xSettleBranchCode, xSettleNo, xSettleBizCode, xSettleSettle_date : string;
  end;

var
  BM710: TBM710;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM710.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM710.btnRegistClick(Sender: TObject);
begin
  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    Application.MessageBox('매입처를 선택해 주세요.', '확인', MB_OK);
    edtFindBizName.SetFocus;
    Exit;
  end;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'update settle set '
             + '  money = ' + Remove_Comma(edtSettleMoney.Text) + ', '
             + '  emp_no = ''' + MainForm.UserCode + ''', '
             + '  memo = ''' + memMemo.Lines.Text + ''' '
             + 'where branchcode = ''' + xSettleBranchCode + ''' '
             + '  and settle_no = ''' + xSettleNo + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('장부조정 수정에 성공했습니다.', '확인', MB_OK);
    btnClose.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('장부조정 수정에 실패했습니다.', '확인', MB_OK);
  end;
end;

procedure TBM710.dtpSettleDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM710.edtSettleMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtSettleMoney.Text)) = 0 then edtSettleMoney.Text := '0';
  edtSettleMoney.Text := Add_Comma(Remove_Comma(edtSettleMoney.Text));
  if StrToFloat(Remove_Comma(edtSettleMoney.Text)) < 0 then begin
    edtSettleMoney.Font.Color := clRed;
  end else begin
    edtSettleMoney.Font.Color := clBlack;
  end;
end;

procedure TBM710.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
end;

procedure TBM710.edtFindBizNameExit(Sender: TObject);
begin
  if not edtFindBizName.Modified then Exit;

  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    edtFindBizName.SetFocus;
    Exit;
  end;
end;

procedure TBM710.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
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
      end else begin
        BizFind1 := TBizFind1.Create(Self);
        try
          BizFind1.txtSelectName := edtFindBizName.Text;
          BizFind1.ShowModal;
        finally
          if BizFind1.ModalResult = mrOk then begin
            Self.edtFindBizName.Text := BizFind1.txtSelectName;
            Self.edtFindBizCode.Text := BizFind1.txtSelectCode;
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

procedure TBM710.FormActivate(Sender: TObject);
begin
  SQLText := 'select * from branch where branchcode = ''' + xSettleBranchCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    lblBranchName.Caption := FieldByName('Name').AsString;
  end;

  SQLText := 'select s.branchcode, s.bizcode, z.name as bizname, '
           + '  to_date(s.settle_date, ''yyyy-mm-dd'') as settle_date, '
           + '  s.money, s.memo '
           + 'from settle s, biz z '
           + 'where s.branchcode = ''' + xSettleBranchCode + ''' '
           + '  and s.bizcode = z.bizcode '
           + '  and s.settle_no = ''' + xSettleNo + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtFindBizName.Text := FieldByName('bizname').AsString;
      edtFindBizCode.Text := FieldByName('bizcode').AsString;
      dtpSettleDate.Date := FieldByName('settle_date').AsDateTime;
      edtSettleMoney.Text := Add_Comma(FieldByName('money').AsString);
      memMemo.Lines.Text := FieldByName('memo').AsString;;
    end;
  end;
  edtSettleMoney.SetFocus;
end;

procedure TBM710.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM710.FormCreate(Sender: TObject);
begin
//
end;

procedure TBM710.FormShow(Sender: TObject);
begin
//
end;

end.
