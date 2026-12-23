unit uBM991;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, Vcl.Samples.Spin;

type
  TBM991 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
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
    btnRegist: TLMDButton;
    Label44: TLabel;
    btnModify: TLMDButton;
    cmbbxBranch: TComboBox;
    DetailRegistPanel: TPanel;
    Label2: TLabel;
    cmbbxSpecial: TComboBox;
    Label6: TLabel;
    edtSpinYear: TSpinEdit;
    Label7: TLabel;
    Label8: TLabel;
    btnCancel: TLMDButton;
    Label9: TLabel;
    cmbbxKind: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxSpecialChange(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdDetailCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdDetailGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure btnModifyClick(Sender: TObject);
  private
    { Private declarations }
    xInputKind : string;
    ArrayGoodsCode : array of string;
    ArrayBizCode : array of string;
    iValue6, iValue7, iValue8, iValue9, iValue10 : Currency;
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM991: TBM991;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM991.btnCancelClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  MainPanel.Enabled := True;
  for i := 1 to grdDetail.RowCount-1 do grdDetail.Cells[1, i] := '';
  //--btnFind.OnClick(Self);
  cmbbxSpecial.OnChange(self);

  btnRegist.Tag := 0;
  btnRegist.Caption := '등록';
  btnModify.Tag := 0;
  btnModify.Caption := '수정';
  btnRegist.Enabled := True;
  btnModify.Enabled := True;
  btnCancel.Enabled := False;
end;

procedure TBM991.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM991.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  SQLText := 'select month, '
           + '  sum(nvl(decode(special_flag, ''1'', decode(kind_flag, ''1'', plan_money, 0), 0),0)) as plan_money11, '
           + '  sum(nvl(decode(special_flag, ''1'', decode(kind_flag, ''2'', plan_money, 0), 0),0)) as plan_money12, '
           + '  sum(nvl(decode(special_flag, ''1'', decode(kind_flag, ''3'', plan_money, 0), 0),0)) as plan_money13, '
           + '  sum(nvl(decode(special_flag, ''1'', decode(kind_flag, ''4'', plan_money, 0), 0),0)) as plan_money14, '
           + '  sum(nvl(decode(special_flag, ''2'', decode(kind_flag, ''1'', plan_money, 0), 0),0)) as plan_money21, '
           + '  sum(nvl(decode(special_flag, ''2'', decode(kind_flag, ''2'', plan_money, 0), 0),0)) as plan_money22, '
           + '  sum(nvl(decode(special_flag, ''2'', decode(kind_flag, ''3'', plan_money, 0), 0),0)) as plan_money23, '
           + '  sum(nvl(decode(special_flag, ''2'', decode(kind_flag, ''4'', plan_money, 0), 0),0)) as plan_money24, '
           + '  sum(nvl(decode(special_flag, ''3'', decode(kind_flag, ''1'', plan_money, 0), 0),0)) as plan_money31, '
           + '  sum(nvl(decode(special_flag, ''3'', decode(kind_flag, ''2'', plan_money, 0), 0),0)) as plan_money32, '
           + '  sum(nvl(decode(special_flag, ''3'', decode(kind_flag, ''3'', plan_money, 0), 0),0)) as plan_money33, '
           + '  sum(nvl(decode(special_flag, ''3'', decode(kind_flag, ''4'', plan_money, 0), 0),0)) as plan_money34, '
           + '  sum(nvl(decode(special_flag, ''4'', decode(kind_flag, ''1'', plan_money, 0), 0),0)) as plan_money41, '
           + '  sum(nvl(decode(special_flag, ''4'', decode(kind_flag, ''2'', plan_money, 0), 0),0)) as plan_money42, '
           + '  sum(nvl(decode(special_flag, ''4'', decode(kind_flag, ''3'', plan_money, 0), 0),0)) as plan_money43, '
           + '  sum(nvl(decode(special_flag, ''4'', decode(kind_flag, ''4'', plan_money, 0), 0),0)) as plan_money44 '
           + 'from offer_plan '
           + 'where branchCode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and year = '''+ edtSpinYear.Text + ''' '
           + 'group by month '
           + 'order by month ';
  try
    with dm1.OraQuery2, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('검색조건에 만족하는 자료가 존재하지 않습니다', '확인', MB_OK);
        RowCount := 3;
        cmbbxKind.ItemIndex := 0;
        edtSpinYear.Text := FormatDateTime('yyyy', Now());
      end else begin
        RowCount := RecordCount+3;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0,  i+1] := FieldByName('month').AsString;
          Floats[1, i+1] := FieldByName('plan_money11').AsCurrency;
          Floats[2, i+1] := FieldByName('plan_money12').AsCurrency;
          Floats[3, i+1] := FieldByName('plan_money13').AsCurrency;
          Floats[4, i+1] := FieldByName('plan_money14').AsCurrency;
          Floats[5, i+1] := Floats[1, i+1]+Floats[2, i+1]+Floats[3, i+1]+Floats[4, i+1];
          Floats[6, i+1] := FieldByName('plan_money21').AsCurrency;
          Floats[7, i+1] := FieldByName('plan_money22').AsCurrency;
          Floats[8, i+1] := FieldByName('plan_money23').AsCurrency;
          Floats[9, i+1] := FieldByName('plan_money24').AsCurrency;
          Floats[10,i+1] := Floats[6, i+1]+Floats[7, i+1]+Floats[8, i+1]+Floats[9, i+1];
          Floats[11,i+1] := FieldByName('plan_money31').AsCurrency;
          Floats[12,i+1] := FieldByName('plan_money32').AsCurrency;
          Floats[13,i+1] := FieldByName('plan_money33').AsCurrency;
          Floats[14,i+1] := FieldByName('plan_money34').AsCurrency;
          Floats[15,i+1] := Floats[11, i+1]+Floats[12, i+1]+Floats[13, i+1]+Floats[14, i+1];
          Floats[16,i+1] := FieldByName('plan_money41').AsCurrency;
          Floats[17,i+1] := FieldByName('plan_money42').AsCurrency;
          Floats[18,i+1] := FieldByName('plan_money43').AsCurrency;
          Floats[19,i+1] := FieldByName('plan_money44').AsCurrency;
          Floats[20,i+1] := Floats[16, i+1]+Floats[17, i+1]+Floats[18, i+1]+Floats[19, i+1];
          Floats[21,i+1] := Floats[1, i+1]+Floats[6, i+1]+Floats[11, i+1]+Floats[16, i+1];
          Floats[22,i+1] := Floats[2, i+1]+Floats[7, i+1]+Floats[12, i+1]+Floats[17, i+1];
          Floats[23,i+1] := Floats[3, i+1]+Floats[8, i+1]+Floats[13, i+1]+Floats[18, i+1];
          Floats[24,i+1] := Floats[4, i+1]+Floats[9, i+1]+Floats[14, i+1]+Floats[19, i+1];
          Floats[25,i+1] := Floats[21, i+1]+Floats[22, i+1]+Floats[23, i+1]+Floats[24, i+1];;
          Next;
        end;
        EndUpdate;

        Cells[0,  RowCount-1] := '합계';
        Floats[1, RowCount-1] := ColumnSum(1, 2, RowCount-2);
        Floats[2, RowCount-1] := ColumnSum(2, 2, RowCount-2);
        Floats[3, RowCount-1] := ColumnSum(3, 2, RowCount-2);
        Floats[4, RowCount-1] := ColumnSum(4, 2, RowCount-2);
        Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);
        Floats[6, RowCount-1] := ColumnSum(6, 2, RowCount-2);
        Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
        Floats[8, RowCount-1] := ColumnSum(8, 2, RowCount-2);
        Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
        Floats[10, RowCount-1] := ColumnSum(10, 2, RowCount-2);
        Floats[11, RowCount-1] := ColumnSum(11, 2, RowCount-2);
        Floats[12, RowCount-1] := ColumnSum(12, 2, RowCount-2);
        Floats[13, RowCount-1] := ColumnSum(13, 2, RowCount-2);
        Floats[14, RowCount-1] := ColumnSum(14, 2, RowCount-2);
        Floats[15, RowCount-1] := ColumnSum(15, 2, RowCount-2);
        Floats[16, RowCount-1] := ColumnSum(16, 2, RowCount-2);
        Floats[17, RowCount-1] := ColumnSum(17, 2, RowCount-2);
        Floats[18, RowCount-1] := ColumnSum(18, 2, RowCount-2);
        Floats[19, RowCount-1] := ColumnSum(19, 2, RowCount-2);
        Floats[20, RowCount-1] := ColumnSum(20, 2, RowCount-2);
        Floats[21, RowCount-1] := ColumnSum(21, 2, RowCount-2);
        Floats[22, RowCount-1] := ColumnSum(22, 2, RowCount-2);
        Floats[23, RowCount-1] := ColumnSum(23, 2, RowCount-2);
        Floats[24, RowCount-1] := ColumnSum(24, 2, RowCount-2);
        Floats[25, RowCount-1] := ColumnSum(25, 2, RowCount-2);
        FloatingFooter.Invalidate;
      end;
      Row := 2;
      //--OnRowChanging(Sender, 0, 1, Allow);
      SetFocus;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM991.btnModifyClick(Sender: TObject);
var
  i : integer;
begin
  {
  if MainForm.UserBranchCode <> IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) then begin
    Application.MessageBox('타지점의 매출계획은 등록할 수 없습니다.' + #13 + #13 +
                           '지점을 확인하시기 바랍니다.', '확인', MB_OK);
    Exit;
  end;
  }

  if btnModify.Tag = 0 then begin
    SQLText := 'select * '
             + 'from offer_plan '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and special_flag = ''' + IntToStr(cmbbxSpecial.ItemIndex + 1) + ''' '
             + '  and kind_flag = ''' + IntToStr(cmbbxKind.ItemIndex + 1) + ''' '
             + '  and year = ''' + edtSpinYear.Text + ''' ';
    with dm1.OraQuery7 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('등록된 매출계획이 없습니다.' + #13 + #13 +
                               '등록하시기 바랍니다.', '확인', MB_OK);
        Exit;
      end;
    end;

    btnModify.Tag := 1;
    btnModify.Caption := '수정완료';
    btnRegist.Enabled := False;
    btnCancel.Enabled := True;

    MainPanel.Enabled := False;

    grdDetail.SelectRange(1, 1, 1, 1);
    grdDetail.SetFocus;
  end else begin
    dm1.OraSession1.StartTransaction;
    try
      for i := 1 to 12 do begin
        if grdDetail.Cells[1, i] = '' then grdDetail.Floats[1, i] := 0;

        SQLText := 'update offer_plan set '
                 + '  plan_money = ' + CurrToStr(grdDetail.Floats[1, i]) + ', '
                 + '  reg_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + '  emp_no = ''' + MainForm.UserCode + ''' '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and special_flag = ''' + IntToStr(cmbbxSpecial.ItemIndex + 1) + ''' '
                 + '  and kind_flag = ''' + IntToStr(cmbbxKind.ItemIndex + 1) + ''' '
                 + '  and year = ''' + edtSpinYear.Text + ''' '
                 + '  and month = ''' + Format('%2.2d',[i]) + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('매출계획이 정상적으로 수정되었습니다', '확인', MB_OK);
      btnCancel.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('매출계획 수정을 실패하였습니다', '확인', MB_OK);
    end;
  end;
end;

procedure TBM991.btnRegistClick(Sender: TObject);
var
  i : integer;
begin
  {
  if MainForm.UserBranchCode <> IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) then begin
    Application.MessageBox('타지점의 매출계획은 등록할 수 없습니다.' + #13 + #13 +
                           '지점을 확인하시기 바랍니다.', '확인', MB_OK);
    Exit;
  end;
  }

  if btnRegist.Tag = 0 then begin
    SQLText := 'select * '
             + 'from offer_plan '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and special_flag = ''' + IntToStr(cmbbxSpecial.ItemIndex + 1) + ''' '
             + '  and kind_flag = ''' + IntToStr(cmbbxKind.ItemIndex + 1) + ''' '
             + '  and year = ''' + edtSpinYear.Text + ''' ';
    with dm1.OraQuery7 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        Application.MessageBox('매출계획이 등록되어 있습니다.' + #13 + #13 +
                               '수정하시기 바랍니다.', '확인', MB_OK);
        Exit;
      end else begin
        for i := 1 to 12 do grdDetail.Floats[i, 1] := 0;
      end;
    end;

    btnRegist.Tag := 1;
    btnRegist.Caption := '등록완료';
    btnModify.Enabled := False;
    btnCancel.Enabled := True;

    MainPanel.Enabled := False;

    grdDetail.SelectRange(1, 1, 1, 1);
    grdDetail.SetFocus;
    Keybd_Event(VK_Return, 0, 0, 0);
  end else begin
    dm1.OraSession1.StartTransaction;
    try
      for i := 1 to 12 do begin
        if grdDetail.Cells[1, i] = '' then grdDetail.Floats[1, i] := 0;

        SQLText := 'insert into offer_plan (branchcode, special_flag, kind_flag, '
                 + '  year, month, plan_money, reg_date, emp_no) '
                 + 'values ('
                 + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                 + ' ''' + IntToStr(cmbbxSpecial.ItemIndex + 1) + ''', '
                 + ' ''' + IntToStr(cmbbxKind.ItemIndex + 1) + ''', '
                 + ' ''' + edtSpinYear.Text + ''', '
                 + ' ''' + Format('%2.2d',[i]) + ''', '
                 + '   ' + CurrToStr(grdDetail.Floats[1, i]) + ', '
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + ' ''' + MainForm.UserCode + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('매출계획이 정상적으로 등록되었습니다', '확인', MB_OK);
      btnCancel.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('매출계획 등록을 실패하였습니다', '확인', MB_OK);
    end;
  end;
end;

procedure TBM991.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM991.cmbbxSpecialChange(Sender: TObject);
var
  i : integer;
begin
  SQLText := 'select plan_money '
           + 'from offer_plan '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and year = ''' + edtSpinYear.Text + ''' '
           + '  and special_flag = ''' + IntToStr(cmbbxSpecial.ItemIndex + 1) + ''' '
           + '  and kind_flag = ''' + IntToStr(cmbbxKind.ItemIndex + 1) + ''' ';
  with dm1.OraQuery5, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      for i := 1 to 12 do begin
        Cells[0, i] := inttostr(i) + '월';
        Floats[1,i] := FieldByName('plan_money').AsCurrency;
        Next;
      end;
    end else begin
      for i := 1 to 12 do Cells[1, i] := '';
    end;
  end;

  btnFind.OnClick(self);
end;

procedure TBM991.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM991.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    MergeCells(0,0,1,2);
    MergeCells(1,0,5,1);
    Cells[1, 1] := '도서';
    Cells[2, 1] := '음반';
    Cells[3, 1] := '문구';
    Cells[4, 1] := '잡화';
    Cells[5, 1] := '합계';
    MergeCells(6,0,5,1);
    Cells[6, 1] := '도서';
    Cells[7, 1] := '음반';
    Cells[8, 1] := '문구';
    Cells[9, 1] := '잡화';
    Cells[10,1] := '합계';
    MergeCells(11,0,5,1);
    Cells[11,1] := '도서';
    Cells[12,1] := '음반';
    Cells[13,1] := '문구';
    Cells[14,1] := '잡화';
    Cells[15,1] := '합계';
    MergeCells(16,0,5,1);
    Cells[16,1] := '도서';
    Cells[17,1] := '음반';
    Cells[18,1] := '문구';
    Cells[19,1] := '잡화';
    Cells[20,1] := '합계';
    MergeCells(21,0,5,1);
    Cells[21,1] := '도서';
    Cells[22,1] := '음반';
    Cells[23,1] := '문구';
    Cells[24,1] := '잡화';
    Cells[25,1] := '합계';

    for i := 1 to ColCount-1 do ColWidths[i] := 90;
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  cmbbxSpecial.ItemIndex := 0;

  SQLText := 'select * from branch_kind where kind <> ''0'' order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind.ItemIndex := 0;
  end;
end;

procedure TBM991.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM991.FormShow(Sender: TObject);
begin
  edtSpinYear.Text := FormatDateTime('yyyy', Now());

  cmbbxBranch.SetFocus;
end;

procedure TBM991.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) or(ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..26]) then HAlign := taRightJustify;
end;

procedure TBM991.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 1 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM991.grdDetailCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  if (ACol = 1) and (ARow > 0) then begin
    if Value = '' then Value := '0';
    with grdDetail do begin
      BeginUpdate;
      Floats[1, ARow] := StrToFloat(Value);
      EndUpdate;
    end;
  end;
end;

procedure TBM991.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 1) then HAlign := taRightJustify;
end;

procedure TBM991.grdDetailGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if (ACol = 1) and (ARow > 0) then AEditor := edFloat;
end;

procedure TBM991.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist, btnModify]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
