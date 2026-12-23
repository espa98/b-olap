unit uBM708;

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
  TBM708 = class(TForm)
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
    Shape1: TShape;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure edtFindBizNameExit(Sender: TObject);
    procedure dtpSettleDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtSettleMoneyExit(Sender: TObject);
    procedure btnRegistCancelClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM708: TBM708;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM708.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM708.btnRegistCancelClick(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
  dtpSettleDate.Date := Now();
  edtSettleMoney.Text := '0';
  memMemo.Clear;
  edtFindBizName.SetFocus;
end;

procedure TBM708.btnRegistClick(Sender: TObject);
var
  xSettelNo : string;
begin
  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    Application.MessageBox('매입처를 선택해 주세요.', '확인', MB_OK);
    edtFindBizName.SetFocus;
    Exit;
  end;

  {
  SQLText := 'select * from settle '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '  and settle_date = ''' + FormatDateTime('yyyymmdd', dtpSettleDate.Date) + ''' ';
  with dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      Application.MessageBox('해당 일자에 이미 조정자료가 존재합니다.'#13'확인 후 등록하세요.', '확인', MB_OK);
      Exit;
    end;
  end;
  }

  SQLText := 'select max(settle_no) as max_cnt '
           + 'from settle '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and settle_date = ''' + FormatDateTime('YYYYMMDD',Now) + ''' ';
  with dm1.OraQuery4 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if (RecordCount = 0) or (FieldByName('max_cnt').AsString = '') then begin
      xSettelNo := '0001';
    end else begin
      xSettelNo := Format('%4.4d', [StrToInt(Copy(FieldByName('max_cnt').AsString,9,4))+1]);
    end;
  end;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'insert into settle (branchcode, settle_no, settle_date, bizcode, money, '
             + ' memo, emp_no, reg_date) '
             + 'values ('
             + ' ''' + MainForm.UserBranchCode + ''', '
             + ' ''' + FormatDateTime('yyyymmdd', dtpSettleDate.Date) + xSettelNo + ''', '
             + ' ''' + FormatDateTime('yyyymmdd', dtpSettleDate.Date) + ''', '
             + ' ''' + edtFindBizCode.Text + ''', '
             + ' '   + Remove_Comma(edtSettleMoney.Text) + ', '
             + ' ''' + memMemo.Lines.Text + ''', '
             + ' ''' + MainForm.UserCode + ''', '
             + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''') ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('장부조정 등록에 성공했습니다.', '확인', MB_OK);
    btnRegistCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('장부조정 등록에 실패했습니다.', '확인', MB_OK);
  end;
end;

procedure TBM708.dtpSettleDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM708.edtSettleMoneyExit(Sender: TObject);
begin
  if Length(Trim(edtSettleMoney.Text)) = 0 then edtSettleMoney.Text := '0';
  edtSettleMoney.Text := Add_Comma(Remove_Comma(edtSettleMoney.Text));
  if StrToFloat(Remove_Comma(edtSettleMoney.Text)) < 0 then begin
    edtSettleMoney.Font.Color := clRed;
  end else begin
    edtSettleMoney.Font.Color := clBlack;
  end;
end;

procedure TBM708.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
end;

procedure TBM708.edtFindBizNameExit(Sender: TObject);
begin
  if not edtFindBizName.Modified then Exit;

  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    edtFindBizName.SetFocus;
    Exit;
  end;
end;

procedure TBM708.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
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

procedure TBM708.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM708.FormCreate(Sender: TObject);
begin
  SQLText := 'select * from branch where branchcode = ''' + MainForm.UserBranchCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    lblBranchName.Caption := FieldByName('Name').AsString;
  end;
end;

procedure TBM708.FormShow(Sender: TObject);
begin
  btnRegistCancel.OnClick(Self);
end;

end.
