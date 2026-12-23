unit uBM132;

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
  TBM132 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    DetailPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label4: TLabel;
    Label5: TLabel;
    Detail1Panel: TPanel;
    Label23: TLabel;
    cmbbxSelectKind: TComboBox;
    edtFindText: TEdit;
    Label26: TLabel;
    lblBranchName: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Detail2Panel: TPanel;
    Label22: TLabel;
    grdDetail: TAdvStringGrid;
    grdMainBiz: TAdvStringGrid;
    lblDetailBizName: TLabel;
    lblMainBizPubName: TLabel;
    MainBizPanel: TLMDSimplePanel;
    Label24: TLabel;
    MainBizCaption: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    edtDetailPubName: TEdit;
    edtDetailMainBizName: TEdit;
    Panel1: TPanel;
    btnMainBizModify: TButton;
    btnMainBizCancel: TButton;
    edtDetailPubCode: TEdit;
    edtDetailMainBizCode: TEdit;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    btnFind: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnFindClick(Sender: TObject);
    procedure cmbbxSelectKindChange(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure cmbbxSelectKindKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure grdDetailRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainBizGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnMainBizCancelClick(Sender: TObject);
    procedure edtDetailMainBizNameExit(Sender: TObject);
    procedure edtDetailMainBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnMainBizModifyClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure InitDataFetch;
    procedure DetailDataFetch(iRow: Integer);
    procedure BranchDataFetch(iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM132: TBM132;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, uBizFind1, uDataUnit;

procedure TBM132.BranchDataFetch(iRow: Integer);
var
  i : integer;
begin
  lblMainBizPubName.Caption := '출판사명 : ' + grdDetail.Cells[2, iRow];
  try
    GridClear(grdMainBiz);
    SQLText := 'select br.branchcode, br.name as branchname, mb.bizcode, mb.pubcode, '
             + '  b.name as bizname, bd.trans, bd.transback, tr.name as transname, '
             + '  tb.name as transbackname '
             + 'from main_biz mb, '
             + ' (select * from branch) br, '
             + ' (select * from biz) b, '
             + ' (select * from bizde) bd, '
             + ' (select * from trans) tr, '
             + ' (select * from trans) tb '
             + 'where br.branchcode = mb.branchcode(+) '
             + '  and mb.bizcode = b.bizcode '
             + '  and b.bizcode = bd.bizcode '
             + '  and br.branchcode = bd.branchcode(+) '
             + '  and bd.trans = tr.transcode(+) '
             + '  and bd.transback = tb.transcode(+) '
             + '  and mb.pubcode = ''' + grdDetail.Cells[1, iRow] + ''' '
             + 'order by br.branchcode ';
    with dm1.OraQuery8, grdMainBiz do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount+1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := FieldByName('branchname').AsString;
          Cells[1, i] := FieldByName('bizcode').AsString;
          Cells[2, i] := FieldByName('bizname').AsString;
          Cells[3, i] := FieldByName('transname').AsString;
          Cells[4, i] := FieldByName('transbackname').AsString;
          Next;
        end;
        EndUpdate;
      end else begin
        RowCount := 2;
      end;
    end;
  finally

  end;
end;

procedure TBM132.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM132.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  edtFindText.Text := TrimMASK(edtFindText.Text);
  try
    SQLText := 'select b.bizcode, b.name, bd.tel1, bd.tel2, bd.fax, bd.buy_rate '
             + 'from biz b, '
             + ' (select bizcode, tel1, tel2, fax, buy_rate from bizde '
             + '  where branchcode = ''' + MainForm.UserBranchCode + ''') bd '
             + 'where b.bizcode = bd.bizcode(+) '
             + '  and b.biz_div in (''1'',''3'') ';
    if cmbbxSelectKind.ItemIndex = 1 then begin
      SQLText := SQLText
             + '  and b.bizcode = ''' + Format('%5.5d', [StrToInt(edtFindText.Text)]) + ''' ';
    end else begin
      SQLText := SQLText
             + '  and b.name like ''' + edtFindText.Text + '%' + ''' ';
    end;
    SQLText := SQLText
             + 'order by b.name ';
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        InitDataFetch;
      end else begin
        grdMain.RowCount := 3;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    grdMain.OnRowChanging(grdMain, 0, 1, Allow);
  end;
end;

procedure TBM132.btnMainBizCancelClick(Sender: TObject);
var
  Allow : Boolean;
begin
  MainBizPanel.Visible := False;
  MainPanel.Enabled := True;
  grdMain.OnRowChanging(grdMain, 0, grdMain.Row, Allow);
end;

procedure TBM132.btnMainBizModifyClick(Sender: TObject);
var
  xRegDate, xModDate : string;
begin
  try
    SQLText := 'select * from main_biz '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and pubcode = ''' + edtDetailPubCode.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        xRegDate := FormatDateTime('yyyymmdd', Now());
        xModDate := '';
        SQLText := 'insert into main_biz (BranchCode, PubCode, BizCode, Reg_Date, Mod_Date, Emp_No) '
                 + 'values ('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + edtDetailPubCode.Text + ''', '
                 + ' ''' + edtDetailMainBizCode.Text + ''', '
                 + ' ''' + xRegDate + ''', '
                 + ' ''' + xModDate + ''', '
                 + ' ''' + MainForm.UserCode + ''') ';
      end else begin
        xRegDate := FieldByName('reg_date').AsString;
        xModDate := FormatDateTime('yyyymmdd', Now());
        SQLText := 'update main_biz set '
                 + ' BizCode = ''' + edtDetailMainBizCode.Text + ''', '
                 + ' Reg_Date = ''' + xRegDate + ''', '
                 + ' Mod_Date = ''' + xModDate + ''', '
                 + ' Emp_No = ''' + MainForm.UserCode + ''' '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and pubcode = ''' + edtDetailPubCode.Text + ''' ';
      end;
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
  finally
    Application.MessageBox('주매입처 정보 수정에 실패하였습니다.', '확인', MB_OK);
  end;
  btnMainBizCancel.OnClick(self);
end;

procedure TBM132.cmbbxSelectKindChange(Sender: TObject);
begin
  edtFindText.Clear;
end;

procedure TBM132.cmbbxSelectKindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM132.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM132.FormCreate(Sender: TObject);
begin
  //
end;

procedure TBM132.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM132.FormShow(Sender: TObject);
begin
  lblBranchName.Caption := MainForm.UserBranchName;
  MainBizPanel.Visible := False;
  cmbbxSelectKind.ItemIndex := 0;
  edtFindText.Clear;

  cmbbxSelectKind.SetFocus;
end;

procedure TBM132.grdDetailButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 5) then begin
    MainPanel.Enabled := False;
    MainBizPanel.Visible := True;
    edtDetailPubCode.Text := grdDetail.Cells[1, ARow];
    edtDetailPubName.Text := grdDetail.Cells[2, ARow];
    edtDetailMainBizCode.Clear;
    edtDetailMainBizName.Clear;
  end;
  edtDetailMainBizName.SetFocus;
end;

procedure TBM132.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM132.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 3, 4]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2]) then HAlign := taLeftJustify;
end;

procedure TBM132.grdDetailRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  BranchDataFetch(NewRow);
  grdDetail.SetFocus;
end;

procedure TBM132.grdMainBizGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol = 1) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2..4]) then HAlign := taLeftJustify;
end;

procedure TBM132.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    if ACol in [1, 2] then SortSettings.Column := ACol;
    QSort;
    AutoNumberCol(0);
  end;
  grdMain.OnRowChanging(grdMain, 0, grdMain.Row, Allow);
end;

procedure TBM132.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 3]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2]) then HAlign := taLeftJustify;
end;

procedure TBM132.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..3 : AStyle := ssAlphabetic;
    5..39 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM132.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM132.InitDataFetch;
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
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('bizcode').AsString;
      Cells[2, i] := FieldByName('name').AsString;
      Cells[3, i] := FieldByName('tel1').AsString;
      Next;
    end;
    EndUpdate;
    for i := 0 to 3 do Cells[i, RowCount-1] := '';
    Cells[2, RowCount-1] := '거래처수 : ' + IntTostr(grdMain.RowCount-2) + ' 건';
    FloatingFooter.Invalidate;
  end;
end;

procedure TBM132.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdDetail.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM132.DetailDataFetch(iRow: Integer);
var
  i : integer;
  Allow : Boolean;
begin
  lblDetailBizName.Caption := '매입처명 : ' + grdMain.Cells[2, iRow];
  Screen.Cursor := crSQLWait;
  GridClear(grdDetail);
  try
    SQLText := 'select mb.bizcode, mb.pubcode, p.name, p.tel, p.fax '
             + 'from main_biz mb, pub p '
             + 'where mb.pubcode = p.pubcode '
             + '  and mb.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and mb.bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
             + 'order by p.name ';
    with dm1.OraQuery5, grdDetail do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('pubcode').AsString;
          Cells[2, i] := FieldByName('name').AsString;
          Cells[3, i] := FieldByName('tel').AsString;
          Cells[4, i] := FieldByName('fax').AsString;
          AddButton(5, i, 32, 19, '수정', haCenter, vaCenter);
          Next;
        end;
        EndUpdate;
      end else begin
        grdDetail.RowCount := 2;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    grdDetail.OnRowChanging(grdDetail, 0, 1, Allow);
  end;
end;

procedure TBM132.edtDetailMainBizNameExit(Sender: TObject);
var
  nValue : integer;
begin
  if Length(edtDetailMainBizName.Text) = 0 then Exit;

  nValue := 0;
  try
    SQLText := 'select * from biz '
             + 'where biz_div in (''1'',''3'') '
             + '  and name like ''' + edtDetailMainBizName.Text + '%'' '
             + 'order by name ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtDetailMainBizName.Text := FieldByName('name').AsString;
        edtDetailMainBizCode.Text := FieldByName('bizcode').AsString;
        nValue := 1;
      end;
    end;
  finally

  end;

  if nValue = 0 then begin
    BizFind1 := TBizFind1.Create(Self);
    try
      BizFind1.txtSelectName := Self.edtDetailMainBizName.Text;
      BizFind1.ShowModal;
    finally
      if BizFind1.ModalResult = mrOK then begin
        Self.edtDetailMainBizName.Text := BizFind1.txtSelectName;
        Self.edtDetailMainBizCode.Text := BizFind1.txtSelectCode;
      end;
      BizFind1.Free;
    end;
  end;
end;

procedure TBM132.edtDetailMainBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnMainBizModify.SetFocus;
  end;
end;

end.
