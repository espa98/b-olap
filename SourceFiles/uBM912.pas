unit uBM912;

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
  TBM912 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdDetail: TAdvStringGrid;
    Label34: TLabel;
    edtFindPubName: TEdit;
    Label6: TLabel;
    lblMessage1: TLabel;
    btnBuyRateChange: TLMDButton;
    btnBizCodeChange: TLMDButton;
    btnCancel: TLMDButton;
    edtFindPubCode: TEdit;
    StockAppendPanel: TLMDSimplePanel;
    Label43: TLabel;
    lblCaption: TLabel;
    Label45: TLabel;
    Panel1: TPanel;
    btnStockAppend: TButton;
    btnStockAppendCancel: TButton;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label39: TLabel;
    edtAppendBizCode: TEdit;
    edtAppendBizName: TEdit;
    chkbxBizChange: TCheckBox;
    GroupBox2: TGroupBox;
    Label7: TLabel;
    Label18: TLabel;
    edtAppednBuyRate: TEdit;
    chkbxRateChange: TCheckBox;
    btnBuyRateChangeAll: TLMDButton;
    btnBizCodeChangeAll: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdDetailGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure btnBuyRateChangeClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnBizCodeChangeClick(Sender: TObject);
    procedure btnStockAppendCancelClick(Sender: TObject);
    procedure edtAppendBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtAppendBizNameExit(Sender: TObject);
    procedure edtAppendBizNameEnter(Sender: TObject);
    procedure edtAppednBuyRateExit(Sender: TObject);
    procedure edtFindPubNameEnter(Sender: TObject);
    procedure edtFindPubNameExit(Sender: TObject);
    procedure btnStockAppendClick(Sender: TObject);
    procedure btnBuyRateChangeAllClick(Sender: TObject);
    procedure btnBizCodeChangeAllClick(Sender: TObject);
  private
    { Private declarations }
    procedure DetailDataFetch(iRow: Integer);
  public
    PublicBranchCode : string;
    { Public declarations }
  end;

var
  BM912: TBM912;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1, uPubFind1;

procedure TBM912.btnBizCodeChangeAllClick(Sender: TObject);
var
  i : integer;
begin
  if grdDetail.Cells[1, 1] = '' then Exit;

  MainPanel.Enabled := False;
  DetailPanel.Enabled := False;

  StockAppendPanel.Left := 400;
  StockAppendPanel.Top := 180;
  StockAppendPanel.Visible := True;
  chkbxBizChange.Checked := True;
  edtAppendBizName.ReadOnly := False;
  edtAppendBizCode.ReadOnly := True;
  chkbxRateChange.Checked := False;
  edtAppednBuyRate.ReadOnly := True;

  edtAppendBizCode.Clear;
  edtAppendBizName.Clear;
  edtAppednBuyRate.Clear;
  edtAppendBizName.SetFocus;

  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-2 do AddCheckBox(11, i, True, False);
    EndUpdate;
  end;
end;

procedure TBM912.btnBizCodeChangeClick(Sender: TObject);
var
  i : integer;
  tmpBool, tmpModify : Boolean;
begin
  if grdDetail.Cells[1, 1] = '' then Exit;

  tmpModify := False;
  with grdDetail do begin
    for i := 1 to RowCount-2 do begin
      GetCheckBoxState(11, i, tmpBool);
      if tmpBool then tmpModify := True;
    end;
  end;
  if tmpModify = False then Exit;

  MainPanel.Enabled := False;
  DetailPanel.Enabled := False;

  StockAppendPanel.Left := 400;
  StockAppendPanel.Top := 180;
  StockAppendPanel.Visible := True;
  chkbxBizChange.Checked := True;
  edtAppendBizName.ReadOnly := False;
  edtAppendBizCode.ReadOnly := True;
  chkbxRateChange.Checked := False;
  edtAppednBuyRate.ReadOnly := True;

  edtAppendBizCode.Clear;
  edtAppendBizName.Clear;
  edtAppednBuyRate.Clear;
  edtAppendBizName.SetFocus;
end;

procedure TBM912.btnCancelClick(Sender: TObject);
var
  Allow : Boolean;
begin
  if Length(grdDetail.Cells[1, 1]) = 0 then Exit;

  grdMain.OnRowChanging(Sender, 0, grdMain.Row, Allow);
  grdMain.SetFocus;
end;

procedure TBM912.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM912.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select z.bizcode, z.name as bizname '
             + 'from biz z, '
             + '    (select distinct s.bizcode '
             + '     from stock s, goods g '
             + '     where s.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '       and s.goodscode = g.goodscode '
             + '       and g.pubcode = ''' + edtFindPubCode.Text + ''' '
             + '     ) s '
             + 'where s.bizcode = z.bizcode '
             + 'order by bizname ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 2;
        Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
        edtFindPubName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('bizname').AsString;
          Cells[2, i] := FieldByName('bizcode').AsString;
          Next;
        end;
        EndUpdate;
      end;
    end;
    grdMain.Row := 1;
    grdMain.OnRowChanging(Sender, 0, 1, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM912.btnBuyRateChangeAllClick(Sender: TObject);
var
  i : integer;
begin
  if grdDetail.Cells[1, 1] = '' then Exit;

  MainPanel.Enabled := False;
  DetailPanel.Enabled := False;

  StockAppendPanel.Left := 400;
  StockAppendPanel.Top := 180;
  StockAppendPanel.Visible := True;
  chkbxBizChange.Checked := False;
  edtAppendBizName.ReadOnly := True;
  edtAppendBizCode.ReadOnly := True;
  chkbxRateChange.Checked := True;
  edtAppednBuyRate.ReadOnly := False;

  edtAppendBizCode.Clear;
  edtAppendBizName.Clear;
  edtAppednBuyRate.Clear;
  edtAppednBuyRate.SetFocus;

  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-2 do AddCheckBox(11, i, True, False);
    EndUpdate;
  end;
end;

procedure TBM912.btnBuyRateChangeClick(Sender: TObject);
var
  i : integer;
  tmpBool, tmpModify : Boolean;
begin
  if grdDetail.Cells[1, 1] = '' then Exit;

  tmpModify := False;
  with grdDetail do begin
    for i := 1 to RowCount-2 do begin
      GetCheckBoxState(11, i, tmpBool);
      if tmpBool then tmpModify := True;
    end;
  end;
  if tmpModify = False then Exit;

  MainPanel.Enabled := False;
  DetailPanel.Enabled := False;

  StockAppendPanel.Left := 400;
  StockAppendPanel.Top := 180;
  StockAppendPanel.Visible := True;
  chkbxBizChange.Checked := False;
  edtAppendBizName.ReadOnly := True;
  edtAppendBizCode.ReadOnly := True;
  chkbxRateChange.Checked := True;
  edtAppednBuyRate.ReadOnly := False;

  edtAppendBizCode.Clear;
  edtAppendBizName.Clear;
  edtAppednBuyRate.Clear;
  edtAppednBuyRate.SetFocus;
end;

procedure TBM912.btnStockAppendCancelClick(Sender: TObject);
begin
  MainPanel.Enabled := True;
  DetailPanel.Enabled := True;

  chkbxBizChange.Checked := False;
  edtAppendBizName.ReadOnly := True;
  edtAppendBizCode.ReadOnly := True;
  chkbxRateChange.Checked := False;
  edtAppednBuyRate.ReadOnly := True;
  StockAppendPanel.Visible := False;
  grdDetail.SetFocus;
end;

procedure TBM912.btnStockAppendClick(Sender: TObject);
var
  i : integer;
  tmpModify, tmpBool : Boolean;
begin
  if Length(grdDetail.Cells[1, 1]) = 0 then Exit;

  if chkbxRateChange.Checked then begin

    tmpModify := False;
    with grdDetail do begin
      for i := 1 to RowCount-2 do begin
        GetCheckBoxState(11, i, tmpBool);
        if tmpBool then tmpModify := True;
      end;
    end;

    if tmpModify then begin
      dm1.OraSession1.StartTransaction;
      try
        with grdDetail do begin
          for i := 1 to RowCount-2 do begin
            GetCheckBoxState(11, i, tmpBool);
            if tmpBool then begin
              SQLText := 'select * from stock '
                       + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                       + '   and bizcode = ''' + Cells[14, i] + ''' '
                       + '   and goodscode = ''' + Cells[13, i] + ''' '
                       + '   and buydiv_flag = ''' + Cells[12, i] + ''' '
                       + '   and buy_rate = ' + edtAppednBuyRate.Text + ' ';
              with dm1.OraQuery3 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                Open;
                if RecordCount = 0 then begin
                  SQLText := 'update stock set buy_rate = ' + edtAppednBuyRate.Text + ' '
                           + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                           + '   and bizcode = ''' + Cells[14, i] + ''' '
                           + '   and goodscode = ''' + Cells[13, i] + ''' '
                           + '   and buydiv_flag = ''' + Cells[12, i] + ''' '
                           + '   and buy_rate = ' + Cells[5, i] + ' ';
                  with dm1.OraQuery10 do begin
                    Close;
                    SQL.Clear;
                    SQL.Text := SQLText;
                    ExecSQL;
                  end;
                end else begin
                  SQLText := 'update stock set '
                           + '  commit_ea = commit_ea + ' + FloatToStr(Floats[7, i]) + ', '
                           + '  cashbuy_ea = cashbuy_ea + ' + FloatToStr(Floats[8, i]) + ', '
                           + '  return_ea = return_ea + ' + FloatToStr(Floats[9, i]) + ', '
                           + '  deli_ea = deli_ea + ' + FloatToStr(Floats[10, i]) + ' '
                           + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                           + '   and bizcode = ''' + Cells[14, i] + ''' '
                           + '   and goodscode = ''' + Cells[13, i] + ''' '
                           + '   and buydiv_flag = ''' + Cells[12, i] + ''' '
                           + '   and buy_rate = ' + edtAppednBuyRate.Text + ' ';
                  with dm1.OraQuery10 do begin
                    Close;
                    SQL.Clear;
                    SQL.Text := SQLText;
                    ExecSQL;
                  end;

                  SQLText := 'delete from stock '
                           + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                           + '   and bizcode = ''' + Cells[14, i] + ''' '
                           + '   and goodscode = ''' + Cells[13, i] + ''' '
                           + '   and buydiv_flag = ''' + Cells[12, i] + ''' '
                           + '   and buy_rate = ' + Cells[5, i] + ' ';
                  with dm1.OraQuery10 do begin
                    Close;
                    SQL.Clear;
                    SQL.Text := SQLText;
                    ExecSQL;
                  end;
                end;
              end;
            end;
          end;
        end;
        dm1.OraSession1.Commit;
        Application.MessageBox('매입율을 변경하였습니다.', '확인', MB_OK);
        btnStockAppendCancel.OnClick(Self);
        btnCancel.OnClick(Self);
      except
        dm1.OraSession1.RollBack;
        Application.MessageBox('매입율 변경을 실패하였습니다.', '확인', MB_OK);
      end;
    end else begin
      Application.MessageBox('변경할 자료가 존재하지 않습니다.', '확인', MB_OK);
    end;
  end;

  if chkbxBizChange.Checked then begin

    tmpModify := False;
    with grdDetail do begin
      for i := 1 to RowCount-2 do begin
        GetCheckBoxState(11, i, tmpBool);
        if tmpBool then tmpModify := True;
      end;
    end;

    if tmpModify then begin
      dm1.OraSession1.StartTransaction;
      try
        with grdDetail do begin
          for i := 1 to RowCount-2 do begin
            GetCheckBoxState(11, i, tmpBool);
            if tmpBool then begin
              SQLText := 'select * from stock '
                       + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                       + '   and bizcode = ''' + edtAppendBizCode.Text + ''' '
                       + '   and goodscode = ''' + Cells[13, i] + ''' '
                       + '   and buydiv_flag = ''' + Cells[12, i] + ''' '
                       + '   and buy_rate = ' + Cells[5, i] + ' ';
              with dm1.OraQuery3 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                Open;
                if RecordCount = 0 then begin
                  SQLText := 'update stock set bizcode = ' + edtAppendBizCode.Text + ' '
                           + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                           + '   and bizcode = ''' + Cells[14, i] + ''' '
                           + '   and goodscode = ''' + Cells[13, i] + ''' '
                           + '   and buydiv_flag = ''' + Cells[12, i] + ''' '
                           + '   and buy_rate = ' + Cells[5, i] + ' ';
                  with dm1.OraQuery10 do begin
                    Close;
                    SQL.Clear;
                    SQL.Text := SQLText;
                    ExecSQL;
                  end;
                end else begin
                  SQLText := 'update stock set '
                           + '  commit_ea = commit_ea + ' + FloatToStr(Floats[7, i]) + ', '
                           + '  cashbuy_ea = cashbuy_ea + ' + FloatToStr(Floats[8, i]) + ', '
                           + '  return_ea = return_ea + ' + FloatToStr(Floats[9, i]) + ', '
                           + '  deli_ea = deli_ea + ' + FloatToStr(Floats[10, i]) + ' '
                           + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                           + '   and bizcode = ''' + edtAppendBizCode.Text + ''' '
                           + '   and goodscode = ''' + Cells[13, i] + ''' '
                           + '   and buydiv_flag = ''' + Cells[12, i] + ''' '
                           + '   and buy_rate = ' + Cells[5, i] + ' ';
                  with dm1.OraQuery10 do begin
                    Close;
                    SQL.Clear;
                    SQL.Text := SQLText;
                    ExecSQL;
                  end;

                  SQLText := 'delete from stock '
                           + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                           + '   and bizcode = ''' + Cells[14, i] + ''' '
                           + '   and goodscode = ''' + Cells[13, i] + ''' '
                           + '   and buydiv_flag = ''' + Cells[12, i] + ''' '
                           + '   and buy_rate = ' + Cells[5, i] + ' ';
                  with dm1.OraQuery10 do begin
                    Close;
                    SQL.Clear;
                    SQL.Text := SQLText;
                    ExecSQL;
                  end;
                end;
              end;
            end;
          end;
        end;
        dm1.OraSession1.Commit;
        Application.MessageBox('매입처를 변경하였습니다.', '확인', MB_OK);
        btnStockAppendCancel.OnClick(Self);
        btnFind.OnClick(Self);
      except
        dm1.OraSession1.RollBack;
        Application.MessageBox('매입처 변경을 실패하였습니다.', '확인', MB_OK);
      end;
    end else begin
      Application.MessageBox('변경할 자료가 존재하지 않습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM912.edtAppednBuyRateExit(Sender: TObject);
begin
  if Length(Trim(edtAppednBuyRate.Text)) = 0 then edtAppednBuyRate.Text := '0';
end;

procedure TBM912.edtAppendBizNameEnter(Sender: TObject);
begin
  edtAppendBizName.Clear;
  edtAppendBizCode.Clear;
end;

procedure TBM912.edtAppendBizNameExit(Sender: TObject);
begin
  if not edtAppendBizName.Modified then Exit;

  if Length(Trim(edtAppendBizCode.Text)) = 0 then begin
    edtAppendBizName.SetFocus;
    Exit;
  end;
end;

procedure TBM912.edtAppendBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtAppendBizName.Text)) = 0  then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from biz where name like ''' + Trim(edtAppendBizName.Text) + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtAppendBizName.Text := FieldByName('name').AsString;
        edtAppendBizCode.Text := FieldByName('bizcode').AsString;
      end else begin
        BizFind1 := TBizFind1.Create(Self);
        try
          BizFind1.txtSelectName := edtAppendBizName.Text;
          BizFind1.ShowModal;
        finally
          if BizFind1.ModalResult = mrOk then begin
            Self.edtAppendBizName.Text := BizFind1.txtSelectName;
            Self.edtAppendBizCode.Text := BizFind1.txtSelectCode;
          end else begin
            Self.edtAppendBizName.Clear;
            Self.edtAppendBizCode.Clear;
          end;
          BizFind1.Free;
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM912.edtFindPubNameEnter(Sender: TObject);
begin
  edtFindPubName.Clear;
  edtFindPubCode.Clear;
end;

procedure TBM912.edtFindPubNameExit(Sender: TObject);
begin
  if Length(Trim(edtFindPubCode.Text)) = 0 then begin
    edtFindPubName.SetFocus;
    Exit;
  end;
end;

procedure TBM912.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtFindPubName.Text)) = 0 then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from pub where name like ''' + Trim(edtFindPubName.Text) + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtFindPubName.Text := FieldByName('name').AsString;
        edtFindPubCode.Text := FieldByName('pubcode').AsString;
      end else begin
        PubFind1 := TPubFind1.Create(Self);
        try
          PubFind1.txtSelectName := edtFindPubName.Text;
          PubFind1.ShowModal;
        finally
          if PubFind1.ModalResult = mrOk then begin
            Self.edtFindPubName.Text := PubFind1.txtSelectName;
            Self.edtFindPubCode.Text := PubFind1.txtSelectCode;
          end else begin
            Self.edtFindPubName.Clear;
            Self.edtFindPubCode.Clear;
          end;
          PubFind1.Free;
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM912.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM912.FormCreate(Sender: TObject);
begin
  StockAppendPanel.Visible := False;

  grdMain.HideColumns(3, 20);
  grdDetail.HideColumns(12, 31);

  with grdDetail do begin
    AddCheckBox(11, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
end;

procedure TBM912.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM912.FormShow(Sender: TObject);
var
  i , nIndex : integer;
begin
  StockAppendPanel.Visible := False;
  edtFindPubName.Clear;

  edtFindPubName.SetFocus;
end;

procedure TBM912.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 11 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM912.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 4, 5, 11]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3, 6..10]) then HAlign := taRightJustify;
end;

procedure TBM912.grdDetailGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if (ACol = 11) and (ARow > 0) then AEditor := edCheckBox;
end;

procedure TBM912.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2]) then HAlign := taCenter;
end;

procedure TBM912.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM912.DetailDataFetch(iRow: Integer);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  lblMessage1.Caption := '출판사명 : ' + edtFindPubName.Text + '   '
                       + '매입처명 : ' + grdMain.Cells[1, iRow];

  GridClear(grdDetail);
  SQLText := 'select g.goodscode, g.name as goodsname, g.writer, g.price, s.bizcode, s.buydiv_flag, '
           + '  decode(s.buydiv_flag,1,''위탁'',2,''매절'',3,''현매'') as buydiv_text, '
           + '  s.buy_rate, (g.price*s.buy_rate*0.01) as buy_cost, '
           + '  s.commit_ea, s.cashbuy_ea, s.return_ea, s.deli_ea '
           + 'from goods g, stock s '
           + 'where g.goodscode = s.goodscode '
           + '  and s.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and g.pubcode = ''' + edtFindPubCode.Text + ''' '
           + '  and s.bizcode = ''' + grdMain.Cells[2, iRow] + ''' '
           + 'order by goodsname, g.writer, g.price desc ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Application.MessageBox('자료가 존재하지 않습니다.', '확인', MB_OK);
      RowCount := 3;
      Exit;
    end else begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0,  i] := IntToStr(i);
        Cells[1,  i] := FieldByName('goodsname').AsString;
        Cells[2,  i] := FieldByName('writer').AsString;
        Floats[3, i] := FieldByName('price').AsCurrency;
        Cells[4,  i] := FieldByName('buydiv_text').AsString;
        Floats[5, i] := FieldByName('buy_rate').AsCurrency;
        Floats[6, i] := FieldByName('buy_cost').AsCurrency;
        Floats[7, i] := FieldByName('commit_ea').AsCurrency;
        Floats[8, i] := FieldByName('cashbuy_ea').AsCurrency;
        Floats[9, i] := FieldByName('return_ea').AsCurrency;
        Floats[10,i] := FieldByName('deli_ea').AsCurrency;
        AddCheckBox(11, i, False, False);

        Cells[12,i] := FieldByName('buydiv_flag').AsString;
        Cells[13,i] := FieldByName('goodscode').AsString;
        Cells[14,i] := FieldByName('bizcode').AsString;
        Next;
      end;
      EndUpdate;
    end;
    Cells[1,  RowCount-1] := '합  계';
    Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10,1, RowCount-2);
    FloatingFooter.invalidate;
    Row := 1;
  end;
  grdDetail.AddCheckBox(11, 0, False, False);
end;

end.

