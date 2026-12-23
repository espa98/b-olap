unit uPM111;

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
  TPM111 = class(TForm)
    CashAcceptPanel: TLMDSimplePanel;
    Label42: TLabel;
    Panel13: TPanel;
    btnReadyMoneyRegist: TButton;
    Panel14: TPanel;
    Label45: TLabel;
    edtReadyMoney: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure edtReadyMoneyExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure edtReadyMoneyKeyPress(Sender: TObject; var Key: Char);
    procedure btnReadyMoneyRegistClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  PM111: TPM111;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TPM111.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TPM111.btnReadyMoneyRegistClick(Sender: TObject);
var
  xSettleDate, xStartTime, xReadyMoney : string;
begin
  xSettleDate := Copy(FormatDateTime('yyyymmddhhnnss', Now()), 1, 8);
  xStartTime := Copy(FormatDateTime('yyyymmddhhnnss', Now()), 9, 6);
  xReadyMoney := Remove_Comma(edtReadyMoney.Text);

  SQLText := 'select settle_date, pre_money '
           + 'from settlement '
           + 'where branchcode = ''' + branchcode + ''' '
           + '  and pos_no = ''' + posip_pos_no + ''' '
           + '  and settle_date = ''' + xSettleDate + ''' ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      dm1.OraSession1.StartTransaction;
      try
        SQLText := 'insert into settlement (branchcode, pos_no, settle_date, '
                 + '  starttime, pre_money, emp_no) '
                 + 'values ('
                 + ' ''' + branchcode + ''', '
                 + ' ''' + posip_pos_no + ''', '
                 + ' ''' + xSettleDate + ''', '
                 + ' ''' + xStartTime + ''', '
                 + ' '   + xReadyMoney + ', '
                 + ' ''' + MainForm.UserCode + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
        dm1.OraSession1.Commit;
      except
        dm1.OraSession1.RollBack;
      end;
    end;
    ModalResult := mrOK;
  end;
end;

procedure TPM111.edtReadyMoneyExit(Sender: TObject);
begin
  edtReadyMoney.Text := Add_Comma(Remove_Comma(edtReadyMoney.Text));
end;

procedure TPM111.edtReadyMoneyKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnReadyMoneyRegist.OnClick(Sender);
  end;
end;

procedure TPM111.FormActivate(Sender: TObject);
begin
  edtReadyMoney.SetFocus;
end;

procedure TPM111.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
