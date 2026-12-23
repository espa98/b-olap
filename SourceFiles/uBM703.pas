unit uBM703;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, CurrEdit;

type
  TBM703 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    btnPayModify: TLMDButton;
    btnPayModifyCancel: TLMDButton;
    lblBranchName: TLabel;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    dtpPayDate: TDateTimePicker;
    edtBizName: TEdit;
    edtBizCode: TEdit;
    Label2: TLabel;
    Shape1: TShape;
    Shape3: TShape;
    Shape4: TShape;
    Shape5: TShape;
    Shape9: TShape;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label14: TLabel;
    memMemo: TMemo;
    Shape10: TShape;
    Shape11: TShape;
    edtDraftFinishDate: TEdit;
    edtDraftNo: TEdit;
    Label15: TLabel;
    Label16: TLabel;
    Label34: TLabel;
    edtFindBizName: TEdit;
    Label52: TLabel;
    dtpFromDate: TDateTimePicker;
    Label17: TLabel;
    dtpToDate: TDateTimePicker;
    btnFind: TLMDButton;
    edtPayNo: TEdit;
    btnPayDelete: TLMDButton;
    btnPayAppend: TLMDButton;
    cedtCoCash: TCurrencyEdit;
    cedtCoDraft: TCurrencyEdit;
    cedtCoOnline: TCurrencyEdit;
    cedtCaCash: TCurrencyEdit;
    cedtCaDraft: TCurrencyEdit;
    cedtCaOnline: TCurrencyEdit;
    cmbbxBranch: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtBizNameExit(Sender: TObject);
    procedure dtpPayDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtDraftFinishDateExit(Sender: TObject);
    procedure btnPayModifyCancelClick(Sender: TObject);
    procedure btnPayModifyClick(Sender: TObject);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnPayDeleteClick(Sender: TObject);
    procedure btnPayAppendClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM703: TBM703;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1, uBM701;

procedure TBM703.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM703.btnPayModifyClick(Sender: TObject);
var
  i, iRow : integer;
  xPayNo : string;
begin
  iRow := grdMain.Row;
  if btnPayModify.Tag = 0 then begin
    //--마감확인
    SQLText := 'select m_flag from closing '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and yearmonth = ''' + Copy(grdMain.Cells[1, iRow],1,4) + Copy(grdMain.Cells[1, iRow],6,2) + ''' ';
    with dm1.OraQuery3 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount > 0 then begin
        if FieldByName('m_flag').AsString = '1' then begin
          Application.MessageBox('마감된 자료입니다.', '확인', MB_OK);
          grdMain.SetFocus;
          Exit;
        end;
      end;
    end;

    btnPayModify.Tag := 1;
    btnPayModify.Caption := '수정완료';
    btnPayModifyCancel.Enabled := True;
    DetailPanel.Enabled := True;
    MainPanel.Enabled := False;

    dtpPayDate.SetFocus;
  end else begin
    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'update pay set '
               + '  pay_date = ''' + FormatDateTime('yyyymmdd', dtpPayDate.Date) + ''', '
               + '  bizcode = ''' + edtBizCode.Text + ''', '
               + '  co_ca_decisionmoney = ' + Remove_Comma(cedtCoCash.Text) + ', '
               + '  co_dr_decisionmoney = ' + Remove_Comma(cedtCoDraft.Text) + ', '
               + '  co_on_decisionmoney = ' + Remove_Comma(cedtCoOnline.Text) + ', '
               + '  ca_ca_decisionmoney = ' + Remove_Comma(cedtCaCash.Text) + ', '
               + '  ca_dr_decisionmoney = ' + Remove_Comma(cedtCaDraft.Text) + ', '
               + '  ca_on_decisionmoney = ' + Remove_Comma(cedtCaOnline.Text) + ', '
               + '  draft_finish_date = ''' + StringReplace(edtDraftFinishDate.Text,'-','',[rfReplaceAll]) + ''', '
               + '  draft_no = ''' + edtDraftNo.Text + ''', '
               + '  memo = ''' + StringReplace(memMemo.Text,'''','''''',[rfReplaceAll]) + ''' '
               + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and pay_no = ''' + edtPayNo.Text + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('지불 자료를 수정하였습니다.', '확인', MB_OK);

      with grdMain do begin
        BeginUpdate;
        Dates[1, Row] := dtpPayDate.Date;
        Cells[3, Row] := edtBizName.Text;
        Floats[4,Row] := StrToFloat(Remove_Comma(cedtCoCash.Text));
        Floats[5,Row] := StrToFloat(Remove_Comma(cedtCoDraft.Text));
        Floats[6,Row] := StrToFloat(Remove_Comma(cedtCoOnline.Text));
        Cells[7, Row] := edtDraftFinishDate.Text;
        Cells[8, Row] := edtDraftNo.Text;
        Cells[9, Row] := memMemo.Lines.Text;

        //--Floats[7,Row] := StrToFloat(Remove_Comma(cedtCaCash.Text));
        //--Floats[8,Row] := StrToFloat(Remove_Comma(cedtCaDraft.Text));
        //--Floats[9,Row] := StrToFloat(Remove_Comma(cedtCaOnline.Text));
        //--if Length(Trim(edtDraftFinishDate.Text)) <> 0 then begin
        //--  Dates[10,Row] := StrToDate(edtDraftFinishDate.Text);
        //--end else begin
        //--  Cells[10,Row] := edtDraftFinishDate.Text;
        //--end;
        //--Cells[11,Row] := edtDraftNo.Text;
        //--Cells[12,Row] := memMemo.Lines.Text;

        Cells[14,Row] := edtBizCode.Text;
        EndUpdate;
        Cells[1, RowCount-1] := '합  계';
        Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
        FloatingFooter.Invalidate;
      end;
      btnPayModifyCancel.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('지불 자료 수정을 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM703.btnPayAppendClick(Sender: TObject);
begin
  try
    BM701 := TBM701.Create(Application);
    BM701.FormStyle := fsNormal;
    BM701.Visible := False;
    BM701.ShowModal;
  finally
    BM701.Free;
  end;
  grdMain.SetFocus;
end;

procedure TBM703.btnPayDeleteClick(Sender: TObject);
var
  iRow : integer;
  Allow : Boolean;
begin
  iRow := grdMain.Row;
  //--마감확인
  SQLText := 'select m_flag from closing '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and yearmonth = ''' + Copy(grdMain.Cells[1, iRow],1,4) + Copy(grdMain.Cells[1, iRow],6,2) + ''' ';
  with dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      if FieldByName('m_flag').AsString = '1' then begin
        Application.MessageBox('마감된 자료입니다.', '확인', MB_OK);
        grdMain.SetFocus;
        Exit;
      end;
    end;
  end;

  if Application.MessageBox('지불자료를 삭제하시겠습니까?', '확인', MB_YESNO) = IDNO then Exit;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'delete from pay '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and pay_no = ''' + grdMain.Cells[13, iRow] + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('지불자료를 삭제하였습니다.', '확인', MB_OK);

    grdMain.SelectRows(iRow, 1);
    with grdMain do begin
      BeginUpdate;
      if Trim(SelectedText()) <> '' then begin
        grdMain.UnHideColumns(10, 15);
        ClearRows(iRow, 1);
        if RowCount > 4 then begin
          RemoveSelectedRows;
          AutoNumberCol(0);
        end;
        grdMain.HideColumns(10, 15);
      end;
      EndUpdate;
      Cells[1, RowCount-1] := '합  계';
      Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
      Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
      Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-2);
      FloatingFooter.Invalidate;
    end;
    if iRow = grdMain.RowCount-1 then iRow := grdMain.RowCount-2;
    grdMain.OnRowChanging(Sender, 0, iRow, Allow);
    grdMain.Row := iRow;
    grdMain.SetFocus;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('지불자료 삭제를 실패하였습니다.', '확인', MB_OK);
  end;
end;

procedure TBM703.btnPayModifyCancelClick(Sender: TObject);
var
  Allow : Boolean;
begin
  btnPayModify.Tag := 0;
  btnPayModify.Caption := '수정';
  btnPayModifyCancel.Enabled := False;
  DetailPanel.Enabled := False;
  MainPanel.Enabled := True;
  grdMain.Refresh;
  grdMain.OnRowChanging(Sender, 0, grdMain.Row, Allow);
  grdMain.SetFocus;
end;

procedure TBM703.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('지불일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  SQLText := 'select p.pay_no, to_date(p.pay_date, ''yyyy-mm-dd'') as pay_date, '
           + '  to_date(p.reg_date, ''yyyy-mm-dd'') as reg_date, p.bizcode, z.name as bizname, '
           + '  co_ca_decisionmoney, co_dr_decisionmoney, co_on_decisionmoney, '
           + '  ca_ca_decisionmoney, ca_dr_decisionmoney, ca_on_decisionmoney, '
           + '  nvl(to_date(p.draft_finish_date, ''yyyy-mm-dd''),'''') as draft_finish_date, '
           + '  p.draft_no, p.memo '
           + 'from pay p, biz z '
           + 'where p.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and p.pay_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and p.bizcode = z.bizcode ';
  if Length(Trim(edtBizName.Text)) <> 0 then begin
    SQLText := SQLText
           + '  and z.name like ''%' + edtFindBizName.Text + '%'' ';
  end;
  SQLText := SQLText
           + 'order by p.pay_date, z.name ';
  with dm1.OraQuery4, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Screen.Cursor := crDefault;
      RowCount := 4;
      Application.MessageBox('조회된 자료가 없습니다.', '확인', MB_OK);
      edtFindBizName.SetFocus;
      Exit;
    end;
    RowCount := RecordCount+3;
    BeginUpdate;
    for i := 2 to RecordCount+1 do begin
      Cells[0, i] := IntToStr(i-1);
      Dates[1, i] := FieldByName('pay_date').AsDateTime;
      Dates[2, i] := FieldByName('reg_date').AsDateTime;
      Cells[3, i] := FieldByNAme('bizname').AsString;
      Floats[4,i] := FieldByName('co_ca_decisionmoney').AsCurrency;
      Floats[5,i] := FieldByName('co_dr_decisionmoney').AsCurrency;
      Floats[6,i] := FieldByName('co_on_decisionmoney').AsCurrency;
      Cells[7, i] := '';
      Cells[8, i] := '';
      Cells[9, i] := FieldByName('memo').AsString;

      //--Floats[7,i] := FieldByName('ca_ca_decisionmoney').AsCurrency;
      //--Floats[8,i] := FieldByName('ca_dr_decisionmoney').AsCurrency;
      //--Floats[9,i] := FieldByName('ca_on_decisionmoney').AsCurrency;
      //--if FieldByName('draft_finish_date').IsNull then begin
      //--  Cells[10,i] := '';
      //--end else begin
      //--  Dates[10,i] := FieldByName('draft_finish_date').AsDateTime;
      //--end;
      //--Cells[11,i] := FieldByName('draft_no').AsString;

      Cells[13,i] := FieldByName('pay_no').AsString;
      Cells[14,i] := FieldByName('bizcode').AsString;
      Next;
    end;
    EndUpdate;

    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합  계';
    Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
    //--Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
    //--Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
    //--Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 2;
    OnRowChanging(Sender, 0, 2, Allow);
    SetFocus;
    Row := 2;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM703.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM703.dtpPayDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM703.edtDraftFinishDateExit(Sender: TObject);
begin
  if Length(Trim(StringReplace(edtDraftFinishDate.Text,'-','',[rfReplaceAll]))) = 0 then Exit;

  edtDraftFinishDate.Text := StringReplace(edtDraftFinishDate.Text,'-','',[rfReplaceAll]);
  if Length(Trim(edtDraftFinishDate.Text)) = 8 then begin
    edtDraftFinishDate.Text := Copy(edtDraftFinishDate.Text,1,4) + '-'
                             + Copy(edtDraftFinishDate.Text,5,2) + '-'
                             + Copy(edtDraftFinishDate.Text,7,2);
  end else if Length(Trim(edtDraftFinishDate.Text)) = 6 then begin
    edtDraftFinishDate.Text := '20'
                             + Copy(edtDraftFinishDate.Text,1,2) + '-'
                             + Copy(edtDraftFinishDate.Text,3,2) + '-'
                             + Copy(edtDraftFinishDate.Text,5,2);
  end else begin
    edtDraftFinishDate.Text := '';
  end;
end;

procedure TBM703.edtBizNameExit(Sender: TObject);
begin
  if not edtFindBizName.Modified then Exit;

  if Length(Trim(edtBizCode.Text)) = 0 then begin
    edtFindBizName.SetFocus;
    Exit;
  end;
end;

procedure TBM703.edtBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtBizName.Text)) = 0 then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from biz where name Like ''' + Trim(edtBizName.Text) + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtBizName.Text := FieldByName('name').AsString;
        edtBizCode.Text := FieldByName('bizcode').AsString;
      end else begin
        BizFind1 := TBizFind1.Create(Self);
        try
          BizFind1.txtSelectName := edtBizName.Text;
          BizFind1.ShowModal;
        finally
          if BizFind1.ModalResult = mrOk then begin
            Self.edtBizName.Text := BizFind1.txtSelectName;
            Self.edtBizCode.Text := BizFind1.txtSelectCode;
          end else begin
            Self.edtBizName.Clear;
            Self.edtBizCode.Clear;
          end;
          BizFind1.Free;
        end;
      end;
    end;
    cedtCoCash.SetFocus;
  end;
end;

procedure TBM703.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM703.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(10, 15);
  with grdMain do begin
    for i := 0 to 3 do MergeCells(i,0,1,2);
    MergeCells(4,0,3,1);
    Cells[4,1] := '수시지불';
    Cells[5,1] := '지불공제';
    Cells[6,1] := '정기지불';
    for i := 7 to 9 do MergeCells(i,0,1,2);
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM703.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM703.FormShow(Sender: TObject);
begin
  DetailPanel.Enabled := False;
  btnPayModifyCancel.Enabled := False;
  dtpFromDate.Date := IncMonth(Now(),-1);
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM703.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0,1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0..2, 7, 8]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..6]) then HAlign := taRightJustify;
end;

procedure TBM703.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, NewRow] = '' then Exit;

  with grdMain do begin
    dtpPayDate.Date := Dates[1, NewRow];
    edtBizName.Text := Cells[3, NewRow];
    edtBizCode.Text := Cells[14, NewRow];
    cedtCoCash.Text := Add_Comma(FloatToStr(Floats[4, NewRow]));
    cedtCoDraft.Text := Add_Comma(FloatToStr(Floats[5, NewRow]));
    cedtCoOnline.Text := Add_Comma(FloatToStr(Floats[6, NewRow]));
    //--cedtCaCash.Text := Add_Comma(FloatToStr(Floats[7, NewRow]));
    //--cedtCaDraft.Text := Add_Comma(FloatToStr(Floats[8, NewRow]));
    //--cedtCaOnline.Text := Add_Comma(FloatToStr(Floats[9, NewRow]));
    //--if Cells[10, NewRow] <> '' then begin
    //--  edtDraftFinishDate.Text := FormatDateTime('yyyy-mm-dd', Dates[10, NewRow]);
    //--end else begin
    edtDraftFinishDate.Text := Cells[7, NewRow];
    //--end;
    edtDraftNo.Text := Cells[8, NewRow];
    memMemo.Text := StringReplace(Cells[9, NewRow],#10#10,#13,[rfReplaceAll]);

    edtPayNo.Text := Cells[13, NewRow];
  end
end;

end.
