unit uBM489;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass,
  tmsAdvGridExcel;

type
  TBM489 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Panel4: TPanel;
    btnRegist: TLMDButton;
    btnModify: TLMDButton;
    btnCancel: TLMDButton;
    btnClose: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    LMDSimplePanel2: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    Detail1Panel: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    cmbBranchName: TComboBox;
    edtBankAccount: TEdit;
    edtBankName: TEdit;
    Label17: TLabel;
    edtBankRemark: TEdit;
    edtBranchcode: TEdit;
    Label3: TLabel;
    edtBankCode: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnModifyClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure edtBankAccountKeyPress(Sender: TObject; var Key: Char);
    procedure cmbBranchNameChange(Sender: TObject);
  private
    { Private declarations }
    nInsertCheck : integer;
    procedure InitDataFetch;
    procedure ModifyDataFetch;
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
    OpenState : string;
  end;

var
  BM489: TBM489;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, uPostFind, uBM130_1, uTransFind, uBM130_2, uDataUnit;

procedure TBM489.btnCancelClick(Sender: TObject);
begin
  MainPanel.Enabled := True;

  if btnRegist.Tag = 1 then begin
    if nInsertCheck = 0 then begin
      DetailDataFetch(grdMain.Row);
    end else begin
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

  DetailPanel.Enabled := False;
end;

procedure TBM489.btnModifyClick(Sender: TObject);
begin
  if btnModify.Tag = 0 then begin
    btnModify.Tag := 1;
    btnRegist.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;
    DetailPanel.Enabled := True;

    btnModify.Caption := '수정완료(F9)';

    edtBankAccount.SetFocus;
  end else if btnModify.Tag = 1 then begin
    if Length(edtBankAccount.Text) = 0 then begin
      Application.MessageBox('계좌번호는 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'update deposit_bank set '
               + '  bank_account = ''' + Trim(edtBankAccount.Text) + ''', '
               + '  branchcode = ''' + edtBranchcode.Text + ''', '
               + '  bank_name = ''' + edtBankName.Text + ''', '
               + '  bank_remark = ''' + edtBankRemark.Text + ''' '
               + 'where bank_code = ''' + edtBankCode.Text + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      dm1.OraSession1.Commit;
      Application.MessageBox('계좌정보가 수정되었습니다.', '확인', MB_OK);
      btnCancel.OnClick(Self);
      ModifyDataFetch;
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('계좌정보 수정에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM489.btnRegistClick(Sender: TObject);
begin
  if btnRegist.Tag = 0 then begin
    nInsertCheck := 0;
    btnRegist.Tag := 1;
    btnModify.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;
    DetailPanel.Enabled := True;

    btnRegist.Caption := '등록완료(F8)';

    //--Biz
    edtBankCode.Clear;
    SQLText := 'select max(bank_code) as maxcode from deposit_bank ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if (RecordCount = 0) or (FieldByname('MaxCode').AsString = '') then begin
        edtBankCode.Text := '101';
      end else begin
        edtBankCode.Text := Format('%3.3d', [StrToInt(FieldByname('MaxCode').AsString) + 1]);
      end;
    end;

    edtBankAccount.Clear;
    cmbBranchName.ItemIndex := -1;
    edtBankName.Clear;
    edtBankRemark.Clear;
    edtBranchcode.Clear;

    edtBankAccount.SetFocus;
  end else if btnRegist.Tag = 1 then begin
    if Length(edtBankAccount.Text) = 0 then begin
      Application.MessageBox('계좌번호은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;

    SQLText := 'select * from deposit_bank where bank_account = ''' + edtBankAccount.Text + ''' ';
    with dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        Application.MessageBox('동일한 계좌번호가 존재합니다.', '경고', MB_OK);
        Exit;
      end;
    end;

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'insert into deposit_bank (bank_code, bank_account, branchcode, bank_name, bank_remark) '
               + ' values ('
               + ' ''' + Trim(edtBankCode.Text) + ''', '
               + ' ''' + Trim(edtBankAccount.Text) + ''', '
               + ' ''' + edtBranchcode.Text + ''', '
               + ' ''' + Trim(edtBankName.Text) + ''', '
               + ' ''' + Trim(edtBankRemark.Text) + ''') ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      dm1.OraSession1.Commit;
      Application.MessageBox('계좌정보가 등록되었습니다.', '확인', MB_OK);

      nInsertCheck := 1;
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('계좌정보 등록에 실패하였습니다.', '확인', MB_OK);
    end;
    btnCancel.OnClick(Self);
  end;
end;

procedure TBM489.cmbBranchNameChange(Sender: TObject);
begin
  if cmbBranchName.ItemIndex = -1 then begin
    edtBranchcode.Text := '';
  end else begin
    edtBranchcode.Text := IntToStr(Integer(cmbBranchName.Items.Objects[cmbBranchName.ItemIndex]));
  end;
end;

procedure TBM489.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM489.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select d.bank_code, d.bank_account, d.bank_name, b.nickname, d.bank_remark, b.branchcode '
             + 'from deposit_bank d, branch b '
             + 'where d.branchcode = b.branchcode '
             + 'order by d.bank_code ';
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
        grdMain.RowCount := 2;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM489.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM489.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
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

procedure TBM489.FormCreate(Sender: TObject);
var
  i : integer;
begin
  SQLText := 'select branchcode, nickname from branch where branchcode not like ''3%'' order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbBranchName.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbBranchName.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
  end;
  cmbBranchName.ItemIndex := -1;
end;

procedure TBM489.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
    VK_F7 : btnCancelClick(Self);
    VK_F8 : btnRegistClick(Self);
    VK_F9 : btnModifyClick(Self);
  end;
end;

procedure TBM489.FormShow(Sender: TObject);
begin
//
end;

procedure TBM489.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM489.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow > 0) and (ACol = 2) then HAlign := taCenter;
end;

procedure TBM489.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..1 : AStyle := ssAlphabetic;
    5..39 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM489.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM489.InitDataFetch;
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  with dm1.OraQuery1, grdMain do begin
    First;
    BeginUpdate;
    RowCount := RecordCount + 1;
    for i := 1 to RecordCount do begin
      Cells[0, i] := FieldByName('bank_account').AsString;
      Cells[1, i] := FieldByName('bank_name').AsString;
      Cells[2, i] := FieldByName('nickname').AsString;
      Cells[3, i] := FieldByName('bank_remark').AsString;
      Cells[4, i] := FieldByName('branchcode').AsString;
      Cells[5, i] := FieldByName('bank_code').AsString;
      Next;
    end;
    EndUpdate;
  end;
end;

procedure TBM489.ModifyDataFetch;
var
  CurRow : integer;
begin
  CurRow := grdMain.Row;
  btnFind.OnClick(Self);
  grdMain.Row := CurRow;
end;

procedure TBM489.DetailDataFetch(iRow: Integer);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    if Cells[0, 1] = '' then begin
      edtBankCode.Clear;
      edtBankAccount.Clear;
      edtBankName.Clear;
      cmbBranchName.ItemIndex := -1;
      edtBankRemark.Clear;
      edtBranchcode.Clear;
    end else begin
      edtBankCode.Text := Cells[5, iRow];
      edtBankAccount.Text := Cells[0, iRow];
      edtBankName.Text := Cells[1, iRow];
      //--cmbBranchName.Items.iIndex := Cells[2, iRow];
      edtBankRemark.Text := Cells[3, iRow];
      edtBranchcode.Text := Cells[4, iRow];

      nIndex := 0;
      for i := 0 to cmbBranchName.Items.Count-1 do begin
        if Cells[2, iRow] = IntToStr(Integer(cmbBranchName.Items.Objects[i])) then nIndex := i;
      end;
      cmbBranchName.ItemIndex := nIndex;
    end;
  end;

  grdMain.SetFocus;
end;

procedure TBM489.edtBankAccountKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

end.
