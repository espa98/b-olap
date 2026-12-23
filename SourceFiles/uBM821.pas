unit uBM821;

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
  TBM821 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdDetail: TAdvStringGrid;
    btnModify: TLMDButton;
    btnCancel: TLMDButton;
    btnDelete: TLMDButton;
    Label44: TLabel;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label34: TLabel;
    Label2: TLabel;
    cmbbxBranch: TComboBox;
    grdDelete: TAdvStringGrid;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnModifyClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure grdDetailCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdDetailGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure grdDetailSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure grdDetailButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdDetailComboChange(Sender: TObject; ACol, ARow,
      AItemIndex: Integer; ASelection: string);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    ModifyKind : string;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM821: TBM821;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM821.btnCancelClick(Sender: TObject);
begin
  btnModify.Tag := 0;
  btnModify.Caption := '수정';
  btnDelete.Enabled := True;
  btnCancel.Enabled := False;
  MainPanel.Enabled := True;
  DetailPanel.Enabled := False;

  if ModifyKind = 'delete' then begin
    btnFind.OnClick(Self);
  end else begin
    DetailDataFetch(grdMain.Row);
    grdMain.SetFocus;
  end;
end;

procedure TBM821.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM821.btnDeleteClick(Sender: TObject);
var
  kind : string;
begin
  if grdMain.Cells[0, 1] = '' then begin
    Application.MessageBox('삭제할 출고자료를 선택하셔야 됩니다', '확인', MB_OK);
    Exit;
  end;

  if Application.MessageBox('출고전표를 삭제 하시겠습니까?'+#13+#13+'삭제하시려면 확인버튼을 누르십시요','확인',MB_OKCANCEL) = IDCANCEL then
    Exit;

  kind := grdMain.Cells[7, grdMain.Row];

  dm1.OraSession1.StartTransaction;
  try
    if kind = '1' then begin
      SQLText := 'delete from intradede '
                 + 'where intra_no = ''' + grdMain.Cells[2, grdMain.Row] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      SQLText := 'delete from intrade '
               + 'where intra_no = ''' + grdMain.Cells[2, grdMain.Row] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end else if kind = '2' then begin
      SQLText := 'delete from intradede2 '
                 + 'where intra_no = ''' + grdMain.Cells[2, grdMain.Row] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      SQLText := 'delete from intrade2 '
               + 'where intra_no = ''' + grdMain.Cells[2, grdMain.Row] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('출고전표가 삭제되었습니다.', '확인', MB_OK);
    btnFind.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('출고전표 삭제가 실패하였습니다.', '확인', MB_OK);
  end;
end;

procedure TBM821.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('출고일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select i.kind, i.intra_no, i.putout_date, i.chit_date, e.name as emp_name, '
             + '  decode(i.kind,''1'',''일반'',''물류'') as kind_flag '
             + 'from (select ''1'' as kind, intra_no, putout_date, chit_date, out_emp_no '
             + '      from intrade '
             + '      where f_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and flow_flag in (2, 3) '
             + '        and did_print = ''1'' '
             + '        and putout_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select ''2'' as kind, intra_no, putout_date, chit_date, out_emp_no '
             + '      from intrade2 '
             + '      where f_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and flow_flag in (2, 3) '
             + '        and did_print = ''1'' '
             + '        and putout_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     ) i, employeemanage e '
             + 'where i.out_emp_no = e.emp_no '
             + 'order by i.intra_no desc, i.kind ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 2;
        Application.MessageBox('출고자료가 없습니다.', '확인', MB_OK);
        cmbbxBranch.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := Copy(FieldByName('putout_date').AsString, 1, 4) + '-'
                       + copy(FieldByName('putout_date').AsString, 5, 2) + '-'
                       + copy(FieldByName('putout_date').AsString, 7, 2);
          Cells[2, i] := FieldByName('intra_no').AsString;
          Cells[3, i] := FieldByName('kind_flag').AsString;
          Cells[4, i] := FieldByName('emp_name').AsString;

          Cells[5, i] := FieldByName('intra_no').AsString;
          Cells[6, i] := FieldByName('chit_date').AsString;
          Cells[7, i] := FieldByName('kind').AsString;
          Next;
        end;
        EndUpdate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdMain.Row := 1;
    grdMain.OnRowChanging(Sender, 0, 1, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM821.btnModifyClick(Sender: TObject);
var
  i : integer;
  commit_tea, commit_tmoney, sellout_tea, sellout_tmoney, cashbuy_tea, cashbuy_tmoney : Extended;
  kind, xFlag : string;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then begin
    Application.MessageBox('수정할 출고자료가 없습니다.', '확인', MB_OK);
    Exit;
  end;

  if btnModify.Caption = '수정' then begin
    btnModify.Tag := 1;
    btnModify.Caption := '수정완료';
    btnDelete.Enabled := False;
    btnCancel.Enabled := True;
    MainPanel.Enabled := False;
    DetailPanel.Enabled := True;
    grdDetail.SelectRange(8, 8, 1, 1);
    grdDetail.SetFocus;
    Exit;
  end else if btnModify.Caption = '수정완료' then begin

    kind := grdMain.Cells[7, grdMain.Row];

    dm1.OraSession1.StartTransaction;
    try
      if grdDetail.Cells[1, 1] = '' then begin
        ModifyKind := 'delete';

        if kind = '1' then begin
          SQLText := 'delete from intradede '
                     + 'where intra_no = ''' + grdMain.Cells[2, grdMain.Row] + ''' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;

          SQLText := 'delete from intrade '
                   + 'where intra_no = ''' + grdMain.Cells[2, grdMain.Row] + ''' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end else if kind = '2' then begin
          SQLText := 'delete from intradede2 '
                     + 'where intra_no = ''' + grdMain.Cells[2, grdMain.Row] + ''' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;

          SQLText := 'delete from intrade2 '
                   + 'where intra_no = ''' + grdMain.Cells[2, grdMain.Row] + ''' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end else begin
        ModifyKind := 'modify';
        with grdDetail do begin
          commit_tea := 0;  commit_tmoney := 0;
          sellout_tea := 0;  sellout_tmoney := 0;
          cashbuy_tea := 0;  cashbuy_tmoney := 0;

          for i := 1 to RowCount-1 do begin
            if Cells[9, i] = '일반' then begin
              xFlag := '0';
            end else if Cells[9, i] = '특판' then begin
              xFlag := '1';
            end;
            if kind = '1' then begin
              SQLText := 'update intradede set '
                       + '  intra_ea = ' + FloatToStr(Floats[8, i]) + ', '
                       + '  buy_money = ' + FloatToStr(Floats[7, i] * Floats[8, i]) + ', '
                       + '  special_flag = ''' + xFlag + ''' '
                       + 'where intra_no = ''' + Cells[19, i] + ''' '
                       + '  and goods_index = ' + Cells[21, i] + ' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end else if kind = '2' then begin
              SQLText := 'update intradede2 set '
                       + '  intra_ea = ' + FloatToStr(Floats[8, i]) + ', '
                       + '  buy_money = ' + FloatToStr(Floats[7, i] * Floats[8, i]) + ', '
                       + '  special_flag = ''' + xFlag + ''' '
                       + 'where intra_no = ''' + Cells[19, i] + ''' '
                       + '  and goods_index = ' + Cells[21, i] + ' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;

            if Cells[17, i] = '1' then begin
              commit_tea := commit_tea + Floats[8, i];
              commit_tmoney := commit_tmoney + (Floats[7, i] * Floats[8, i]);
            end else if Cells[17, i] = '2' then begin
              sellout_tea := sellout_tea + Floats[8, i];
              sellout_tmoney := sellout_tmoney + (Floats[7, i] * Floats[8, i]);
            end else if Cells[17, i] = '3' then begin
              cashbuy_tea := cashbuy_tea + Floats[8, i];
              cashbuy_tmoney := cashbuy_tmoney + (Floats[7, i] * Floats[8, i]);
            end;
          end;

          if kind = '1' then begin
            SQLText := 'update intrade set '
                     + '  out_mod_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                     + '  mod_emp_no = ''' + MainForm.UserCode + ''', '
                     + '  flow_flag = ''3'', '
                     + '  commit_tea = ' + FloatToStr(commit_tea) + ', '
                     + '  commit_tmoney = ' + FloatToStr(commit_tmoney) + ', '
                     + '  sellout_tea = ' + FloatToStr(sellout_tea) + ', '
                     + '  sellout_tmoney = ' + FloatToStr(sellout_tmoney) + ', '
                     + '  cashbuy_tea = ' + FloatToStr(cashbuy_tea)  + ', '
                     + '  cashbuy_tmoney = ' + FloatToStr(cashbuy_tmoney)  + ' '
                     + 'where intra_no = ''' + grdMain.Cells[2, grdMain.Row] + ''' ';
          end else if kind = '2' then begin
            SQLText := 'update intrade2 set '
                     + '  out_mod_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                     + '  mod_emp_no = ''' + MainForm.UserCode + ''', '
                     + '  flow_flag = ''3'', '
                     + '  commit_tea = ' + FloatToStr(commit_tea) + ', '
                     + '  commit_tmoney = ' + FloatToStr(commit_tmoney) + ', '
                     + '  sellout_tea = ' + FloatToStr(sellout_tea) + ', '
                     + '  sellout_tmoney = ' + FloatToStr(sellout_tmoney) + ', '
                     + '  cashbuy_tea = ' + FloatToStr(cashbuy_tea)  + ', '
                     + '  cashbuy_tmoney = ' + FloatToStr(cashbuy_tmoney)  + ' '
                     + 'where intra_no = ''' + grdMain.Cells[2, grdMain.Row] + ''' ';
          end;
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;

        with grdDelete do begin
          if Cells[0, 1] <> '' then begin
            for i := 1 to RowCount-1 do begin
              if kind = '1' then begin
                SQLText := 'delete from intradede '
                         + 'where intra_no = ''' + Cells[0, i] + ''' '
                         + '  and goods_index = ' + Cells[1, i] + ' ';
                with dm1.OraQuery10 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
              end else if kind = '2' then begin
                SQLText := 'delete intradede2 '
                         + 'where intra_no = ''' + Cells[0, i] + ''' '
                         + '  and goods_index = ' + Cells[1, i] + ' ';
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
      Application.MessageBox('출고자료가 정상적으로 수정되었습니다.', '확인', MB_OK);
      btnCancel.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('출고자료 수정이 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM821.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM821.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM821.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  {
  if (btnRegist.Tag = 0) then begin
    CanClose := True;
  end else if btnRegist.Tag = 1 then begin
    Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end;
  }
end;

procedure TBM821.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(5, 10);
  grdDetail.HideColumns(10, 30);

  MainPanel.Enabled := True;
  DetailPanel.Enabled := False;

  SQLText := 'select * from branch '
           + 'where branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + 'order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxBranch.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
    cmbbxBranch.ItemIndex := 0;
  end;
end;

procedure TBM821.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
//  VK_F8 : btnRegistClick(Self);
  end;
end;

procedure TBM821.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  cmbbxBranch.SetFocus;
end;

procedure TBM821.grdDetailButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if Application.MessageBox('출고내역자료을 삭제하시겠습니까?', '확인', MB_YESNO) = ID_NO then begin
    grdDetail.SetFocus;
    Exit;
  end;

  with grdDetail do begin
    if grdDelete.Cells[0, 1] <> '' then grdDelete.AddRow;
    grdDelete.BeginUpdate;
    grdDelete.Cells[0, grdDelete.RowCount-1] := Cells[19, ARow];
    grdDelete.Cells[1, grdDelete.RowCount-1] := Cells[21, ARow];
    grdDelete.EndUpdate;
    grdDelete.Row := grdDelete.RowCount-1;

    SelectRows(ARow, 1);
    BeginUpdate;
    if Trim(SelectedText()) <> '' then begin
      ClearRows(ARow, 1);
      if RowCount > 2 then begin
        RemoveSelectedRows;
        AutoNumberCol(1);
      end;
    end;
    EndUpdate;
  end;
end;

procedure TBM821.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if btnModify.Tag = 1 then begin
    if (ARow > 0) and (ACol in [8, 9]) then begin
      CanEdit := True;
    end else begin
      CanEdit := False;
    end;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM821.grdDetailCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  if (ARow > 0) and (ACol = 8) then begin
    if (Value = '') or (Value = '0') then begin
      Value := '1';
      grdDetail.BeginUpdate;
      grdDetail.Floats[8, ARow] := StrToFloat(Value);
      grdDetail.EndUpdate;
    end;
  end;
  if (ARow > 0) and (ACol = 9) then begin
    if (Value <> '일반') or (Value <> '특판') then Value := '일반';
    grdDetail.BeginUpdate;
    grdDetail.Cells[9, ARow] := Value;
    grdDetail.EndUpdate;
  end;
end;

procedure TBM821.grdDetailComboChange(Sender: TObject; ACol, ARow,
  AItemIndex: Integer; ASelection: string);
begin
  with grdDetail do begin
    if ACol = 9 then begin
      BeginUpdate;
      if ComboBox.ItemIndex = 0 then begin
        Cells[ACol, ARow] := '일반'
      end else if ComboBox.ItemIndex = 1 then begin
        Cells[ACol, ARow] := '특판'
      end;
      EndUpdate;
      Keybd_Event(VK_Return, 0, 0, 0);
    end;
  end;
end;

procedure TBM821.grdDetailSelectCell(Sender: TObject; ACol, ARow: Integer;
  var CanSelect: Boolean);
begin
  if (ACol in [8, 9]) and (ARow > 0) then begin
    CanSelect := True;
  end else begin
    CanSelect := False;
  end;
end;

procedure TBM821.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0..3]) then HAlign := taCenter;
end;

procedure TBM821.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM821.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 5, 6, 9]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 7, 8]) then HAlign := taRightJustify;
end;

procedure TBM821.grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol in [8, 9]) and (ARow > 0) then ABrush.Color := clInfoBk;
end;

procedure TBM821.grdDetailGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if (ACol = 8) and (ARow > 0) then begin
    AEditor := edFloat;
  end else if (ACol = 9) and (ARow > 0) then begin
    AEditor := edComboList;
    with grdDetail do begin
      ClearComboString();
      Combobox.Items.Add('일반');
      Combobox.Items.Add('특판');
    end;
  end;
end;

procedure TBM821.DetailDataFetch(iRow: Integer);
var
  i : integer;
  kind : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  kind := grdMain.Cells[7, iRow];
  GridClear(grdDetail);
  GridClear(grdDelete);
  grdDelete.RowCount := 2;

  if kind = '1' then begin
    SQLText := 'select i.intra_no, i.chit_date, id.goods_index, id.goodscode, id.goods_price, '
             + '  id.bizcode, id.buy_rate, id.buy_cost, id.intra_ea, id.buy_money, id.buydiv_flag, '
             + '  id.special_flag, g.barcode, g.name as goodsname, g.writer, z.name as bizname, '
             + '  decode(id.buydiv_flag,''1'',''위탁'',''매절'') as buydiv_kind '
             + 'from intrade i, intradede id, goods g, biz z '
             + 'where id.bizcode = z.bizcode '
             + '  and id.goodscode = g.goodscode '
             + '  and i.intra_no = id.intra_no '
             + '  and i.intra_no = ''' + grdMain.Cells[2, iRow] + ''' '
             + 'order by i.intra_no, id.goods_index ';
  end else begin
    SQLText := 'select i.intra_no, i.chit_date, id.goods_index, id.goodscode, id.goods_price, '
             + '  id.bizcode, id.buy_rate, id.buy_cost, id.intra_ea, id.buy_money, id.buydiv_flag, '
             + '  id.special_flag, g.barcode, g.name as goodsname, g.writer, z.name as bizname, '
             + '  decode(id.buydiv_flag,''1'',''위탁'',''매절'') as buydiv_kind '
             + 'from intrade2 i, intradede2 id, goods g, biz z '
             + 'where id.bizcode = z.bizcode '
             + '  and id.goodscode = g.goodscode '
             + '  and i.intra_no = id.intra_no '
             + '  and i.intra_no = ''' + grdMain.Cells[2, iRow] + ''' '
             + 'order by i.intra_no, id.goods_index ';
  end;
  with dm1.OraQuery7, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        AddButton(0, i, 28, 19, '삭제', haCenter, vaCenter);
        Cells[1, i] := IntToStr(i);
        Cells[2, i] := FieldByName('goodsname').AsString;
        Cells[3, i] := FieldByName('bizname').AsString;
        Floats[4,i] := FieldByName('goods_price').AsCurrency;
        Cells[5, i] := FieldByName('buydiv_kind').AsString;
        Floats[6,i] := FieldByName('buy_rate').AsCurrency;
        Floats[7,i] := FieldByName('buy_cost').AsCurrency;
        Floats[8,i] := FieldByName('intra_ea').AsCurrency;
        case FieldByName('special_flag').AsInteger of
          0 : Cells[9, i] := '일반';
          1 : Cells[9, i] := '특판';
        end;

        Cells[15, i] := FieldByName('goodscode').AsString;
        Cells[16, i] := FieldByName('bizcode').AsString;
        Cells[17, i] := FieldByName('buydiv_flag').AsString;
        Cells[19, i] := FieldByName('intra_no').AsString;
        Cells[20, i] := FieldByName('chit_date').AsString;
        Cells[21, i] := FieldByName('goods_index').AsString;
        Cells[22, i] := FieldByName('intra_ea').AsString;
        Next;
      end;
      EndUpdate;
      SelectRange(8, 8, 1, 1);
      Row := 1;
    end else begin
      RowCount := 2;
    end;
  end;
end;

procedure TBM821.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  //--if Self.Tag = 2 then HideControl([btnRegist]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
