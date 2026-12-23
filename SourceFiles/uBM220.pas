unit uBM220;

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
  TBM220 = class(TForm)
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
    edtFindBizName: TEdit;
    Label6: TLabel;
    edtCallPerson: TEdit;
    Label12: TLabel;
    edtCallMemo: TEdit;
    btnAllChange: TLMDButton;
    btnBizChange: TLMDButton;
    DataChangePanel: TLMDSimplePanel;
    Label43: TLabel;
    lblCaption: TLabel;
    Label45: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Panel1: TPanel;
    btnDataChange: TButton;
    btnDataChangeCancel: TButton;
    edtRateChange: TEdit;
    chkbxRateChange: TCheckBox;
    chkbxBuyDivChange: TCheckBox;
    chkbxQutyChange: TCheckBox;
    edtQutyChange: TEdit;
    gbBuyDivKind: TGroupBox;
    rbBuyDivKind1: TRadioButton;
    rbBuyDivKind3: TRadioButton;
    Label2: TLabel;
    btnAppend: TLMDButton;
    btnRegdateChange: TLMDButton;
    DateChangePanel: TLMDSimplePanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label15: TLabel;
    Panel2: TPanel;
    btnDateChange: TButton;
    btnDateChangeCancel: TButton;
    dtpChangDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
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
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnAllChangeClick(Sender: TObject);
    procedure btnDataChangeClick(Sender: TObject);
    procedure btnDataChangeCancelClick(Sender: TObject);
    procedure chkbxQutyChangeClick(Sender: TObject);
    procedure chkbxRateChangeClick(Sender: TObject);
    procedure chkbxBuyDivChangeClick(Sender: TObject);
    procedure grdDetailButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdDetailComboChange(Sender: TObject; ACol, ARow,
      AItemIndex: Integer; ASelection: string);
    procedure grdDetailKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdDetailCellChanging(Sender: TObject; OldRow, OldCol, NewRow,
      NewCol: Integer; var Allow: Boolean);
    procedure btnBizChangeClick(Sender: TObject);
    procedure btnAppendClick(Sender: TObject);
    procedure btnRegdateChangeClick(Sender: TObject);
    procedure btnDateChangeCancelClick(Sender: TObject);
    procedure btnDateChangeClick(Sender: TObject);
  private
    { Private declarations }
    iValue6, iValue7, iValue8, iValue9, iValue10 : Currency;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM220: TBM220;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1, uBM220_1;

procedure TBM220.btnAppendClick(Sender: TObject);
var
  iRow : Integer;
begin
  if IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) <> MainForm.UserBranchCode then begin
    Application.MessageBox('지점 설정을 확인바랍니다.', '확인', mb_ok);
    Exit;
  end;

  if Length(grdMain.Cells[1, grdMain.Row]) = 0 then Exit;

  iRow := grdMain.Row;

  BM220_1 := TBM220_1.Create(Self);
  try
    BM220_1.edtFindRegDate.Text := grdMain.Cells[2, iRow];
    BM220_1.edtFindBizName.Text := grdMain.Cells[1, iRow];
    BM220_1.edtFindBizCode.Text := grdMain.Cells[8, iRow];
    BM220_1.edtFindChitNo1.Text := Copy(grdMain.Cells[3, iRow],1,6);
    BM220_1.edtFindChitNo2.Text := Copy(grdMain.Cells[3, iRow],8,3);
    BM220_1.edtFindBuyNo.Text := grdMain.Cells[9, iRow];
    BM220_1.ShowModal;
  finally
    if BM220_1.ModalResult = mrOk then begin
      //--PublicDataAppend(4);
    end;
    BM220_1.Free;
  end;

  DetailDataFetch(iRow);
  //==Buy_Detail(grd_BuyList.Cells[5, grd_BuyList.row]);
end;

procedure TBM220.btnBizChangeClick(Sender: TObject);
var
  i : integer;
  commit_tea, commit_tmoney, commit_ttax : Extended;
  sellout_tea, sellout_tmoney, sellout_ttax : Extended;
  cashbuy_tea, cashbuy_tmoney, cashbuy_ttax : Extended;
  xBuyDivFla : string;
  xBizName, xBizCode, xChitDate : string;
begin
  BizFind1 := TBizFind1.Create(Self);
  try
    BizFind1.ShowModal;
  finally
    if BizFind1.ModalResult = mrOk then begin
      xBizName := BizFind1.txtSelectName;
      xBizCode := BizFind1.txtSelectCode;
    end else begin
      xBizName := '';
      xBizCode := '';
    end;
    BizFind1.Free;
  end;
  if xBizName = '' then Exit;

  if Application.MessageBox(
        PChar('매입처명 : ' + grdMain.Cells[1, grdMain.Row] + #13 + #13 +
              '매입전표 : ' + grdMain.Cells[4, grdMain.Row] + #13 + #13 +
              '전표번호 : ' + grdMain.Cells[3, grdMain.Row] + #13 + #13 +
              '매입전표를 ''' + xBizName + ''' 로 변경하시겠습니까?'), '확인', MB_YESNO) = IDNO then Exit;

  xChitDate := grdMain.Cells[3, grdMain.Row];

  with grdDetail do begin
    dm1.OraSession1.StartTransaction;
    try
      //--buyde, buy delete
      SQLText := 'delete from buyde '
               + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and buy_no = ''' + StringReplace(grdMain.Cells[4, grdMain.Row],'-','',[rfReplaceAll]) + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      SQLText := 'delete from buy '
               + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and buy_no = ''' + StringReplace(grdMain.Cells[4, grdMain.Row],'-','',[rfReplaceAll]) + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      //--summary compute
      commit_tea := 0;      commit_tmoney := 0;      commit_ttax := 0;
      sellout_tea := 0;     sellout_tmoney := 0;     sellout_ttax := 0;
      cashbuy_tea := 0;     cashbuy_tmoney := 0;     cashbuy_ttax := 0;
      for i := 1 to RowCount-2 do begin
        if (Cells[4, i] = '위탁') then begin
          commit_tea := commit_tea + StrToFloat(Remove_Comma(Cells[8, i]));
          commit_tmoney := commit_tmoney + StrToFloat(Remove_Comma(Cells[9, i]));
          commit_ttax := commit_ttax + StrToFloat(Remove_Comma(Cells[10, i]));
        end else if (Cells[4, i] = '매절') then begin
          sellout_tea := sellout_tea + StrToFloat(Remove_Comma(Cells[8, i]));
          sellout_tmoney := sellout_tmoney + StrToFloat(Remove_Comma(Cells[9, i]));
          sellout_ttax := sellout_ttax + StrToFloat(Remove_Comma(Cells[10, i]));
        end else if (Cells[4, i] = '현매') then begin
          cashbuy_tea := cashbuy_tea + StrToFloat(Remove_Comma(Cells[8, i]));
          cashbuy_tmoney := cashbuy_tmoney + StrToFloat(Remove_Comma(Cells[9, i]));
          cashbuy_ttax := cashbuy_ttax + StrToFloat(Remove_Comma(Cells[10, i]));
        end;
      end;

      //--buy insert
      SQLText := 'insert into buy (branchcode, buy_no, reg_date, chit_date, '
               + '  bizcode, commit_tea, commit_tmoney, commit_ttax, sellout_tea, '
               + '  sellout_tmoney, sellout_ttax, cashbuy_tea, cashbuy_tmoney, '
               + '  cashbuy_ttax, call_person, call_memo, emp_no, mod_date) '
               + ' values ('
               + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
               + ' ''' + Cells[18, 1] + ''', '
               + ' ''' + Cells[21, 1] + ''', '
               + ' ''' + Cells[20, 1] + ''', '
               + ' ''' + xBizCode + ''', '
               + '   ' + FloatToStr(commit_tea) + ', '
               + '   ' + FloatToStr(commit_tmoney) + ', '
               + '   ' + FloatToStr(commit_ttax) + ', '
               + '   ' + FloatToStr(sellout_tea) + ', '
               + '   ' + FloatToStr(sellout_tmoney) + ', '
               + '   ' + FloatToStr(sellout_ttax) + ', '
               + '   ' + FloatToStr(cashbuy_tea) + ', '
               + '   ' + FloatToStr(cashbuy_tmoney) + ', '
               + '   ' + FloatToStr(cashbuy_ttax) + ', '
               + ' ''' + edtCallPerson.Text + ''', '
               + ' ''' + edtCallMemo.Text + ''', '
               + ' ''' + MainForm.UserCode + ''', '
               + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''')';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      //--buyde insert
      for i := 1 to RowCount-2 do begin
        if Floats[8, i] = 0 then Continue;

        if (Cells[4, i] = '위탁') then
          xBuyDivFla := '1'
        else if (Cells[4, i] = '매절') then
          xBuyDivFla := '2'
        else if (Cells[4, i] = '현매') then begin
          xBuyDivFla := '3';
        end;

        SQLText := 'insert into buyde (branchcode, buy_no, goods_index, '
                 + '  goodscode, goods_price, buy_rate, buy_cost, '
                 + '  buy_ea, buy_money, buydiv_flag, buy_tax) '
                 + ' values('
                 + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                 + ' ''' + Cells[18, i] + ''', '
                 + '   ' + IntToStr(i) + ', '
                 + ' ''' + Cells[19, i] + ''', '
                 + '   ' + FloatToStr(Floats[5, i]) + ', '
                 + '   ' + IntToStr(Round(Floats[6, i])) + ', '
                 + '   ' + FloatToStr(Floats[7, i]) + ', '
                 + '   ' + FloatToStr(Floats[8, i]) + ', '
                 + '   ' + FloatToStr(Floats[9, i]) + ', '
                 + ' ''' + xBuyDivFla + ''', '
                 + '   ' + FloatToStr(Floats[10, i]) + ')';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('매입처가 정상적으로 변경되었습니다.', '확인', mb_ok);
      btnFind.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('매입처 변경을 실패하였습니다.', '확인', mb_ok);
    end;
  end;
end;

procedure TBM220.btnCancelClick(Sender: TObject);
begin
  btnModify.Caption := '수정';
  btnModify.Tag := 0;
  btnDelete.Enabled := True;
  btnCancel.Enabled := False;
  MainPanel.Enabled := True;
  DetailPanel.Enabled := False;
  DetailDataFetch(grdMain.Row);
  btnAllChange.Enabled := False;
  btnBizChange.Enabled := True;
  btnRegdateChange.Enabled := True;
  grdMain.SetFocus;
end;

procedure TBM220.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM220.btnDataChangeCancelClick(Sender: TObject);
begin
  DataChangePanel.Visible := False;

  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  BottomPanel.Enabled := True;
end;

procedure TBM220.btnDataChangeClick(Sender: TObject);
var
  i : integer;
begin
  MainPanel.Enabled := True;
  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-2 do begin
      if chkbxQutyChange.Checked then Floats[8, i] := StrToFloat(edtQutyChange.Text);
      if chkbxRateChange.Checked then Floats[6, i] := StrToFloat(edtRateChange.Text);
      if chkbxBuyDivChange.Checked then begin
        if rbBuyDivKind1.Checked then Cells[4, i] := '위탁';
        if rbBuyDivKind3.Checked then Cells[4, i] := '현매';
      end;
      Floats[7, i] := Floats[5, i] * Floats[6, i] * 0.01;
      Floats[9, i] := Floats[8, i] * Floats[7, i];
    end;
    EndUpdate;
    Cells[1,  RowCount-1] := '';
    Cells[2,  RowCount-1] := '합          계';
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10, 1, RowCount-2);
    FloatingFooter.Invalidate;
    SetFocus;
  end;
  btnDataChangeCancel.OnClick(Self);
end;

procedure TBM220.btnDateChangeCancelClick(Sender: TObject);
begin
  DateChangePanel.Visible := False;

  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  BottomPanel.Enabled := True;
end;

procedure TBM220.btnDateChangeClick(Sender: TObject);
var
  xOldBuyNo, xNewBuyNo, xNewRegDate : string;
begin
  MainPanel.Enabled := True;

  xOldBuyNo := StringReplace(grdMain.Cells[4, grdMain.Row],'-','',[rfReplaceAll]);

  xNewRegDate := FormatDateTime('yyyymmdd', dtpChangDate.Date);
  xNewBuyNo := xNewRegDate;

  SQLText := 'select max(buy_no) as max_no '
           + 'from buy '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and buy_no like ''' + xNewBuyNo + '%''';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;
  if (dm1.OraQuery8.RecordCount = 0) or
     (dm1.OraQuery8.FieldByName('max_no').AsString = '') then begin
    xNewBuyNo := xNewBuyNo + '0001';
  end else begin
    xNewBuyNo := xNewBuyNo + Format('%4.4d', [StrToInt(Copy(dm1.OraQuery8.FieldByName('max_no').AsString, 9, 4))+1]);
  end;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'ALTER TABLE BUY DISABLE ALL TRIGGERS';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'ALTER TABLE BUYDE DISABLE ALL TRIGGERS';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update buy set '
             + '  buy_no = ''' + xNewBuyNo + ''', '
             + '  reg_date = ''' + xNewRegDate + ''' '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and buy_no = ''' + xOldBuyNo + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update buyde set buy_no = ''' + xNewBuyNo + ''' '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and buy_no = ''' + xOldBuyNo + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'ALTER TABLE BUY ENABLE ALL TRIGGERS';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'ALTER TABLE BUYDE ENABLE ALL TRIGGERS';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    dm1.OraSession1.Commit;
    Application.MessageBox('매입 일자가 정상적으로 변경되었습니다.', '확인', mb_ok);
    btnDateChangeCancel.OnClick(Self);
    btnFind.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('매입일자 변경을 실패하였습니다.', '확인', mb_ok);
  end;
end;

procedure TBM220.btnDeleteClick(Sender: TObject);
var
  xBuyDate : string;
begin
  if IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) <> MainForm.UserBranchCode then begin
    Application.MessageBox('지점 설정을 확인바랍니다.', '확인', mb_ok);
    Exit;
  end;

  //--마감확인
  SQLText := 'select m_flag from closing '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and yearmonth = ''' + Copy(grdMain.Cells[7, grdMain.Row], 1, 6) + ''' ';
  with dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      if fieldbyname('m_flag').asstring = '1' then begin
        Application.MessageBox('마감된 자료입니다.', '확인', MB_OK);
        grdMain.SetFocus;
        Exit;
      end;
    end;
  end;

  if grdMain.Cells[0, 1] = '' then begin
    Application.MessageBox('삭제할 매입자료를 선택하셔야 됩니다', '확인', MB_OK);
    Exit;
  end;

  if Application.MessageBox('매입전표를 삭제 하시겠습니까?'+#13+#13+'삭제하시려면 확인버튼을 누르십시요','확인',MB_OKCANCEL) = IDCANCEL then
    Exit;

  dm1.OraSession1.StartTransaction;
  try
    //--StockManage
    SQLText := 'select * from buyde '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and buy_no = ''' + StringReplace(grdMain.Cells[4, grdMain.Row],'-','',[rfReplaceAll]) + ''' '
             + 'order by goods_index ';
    with dm1.OraQuery7 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
    end;
    while not dm1.OraQuery7.Eof do begin
      SQLText := 'select max(buy_no) as max_buy_no from buyde '
               + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and buy_no <> ''' + StringReplace(grdMain.Cells[4, grdMain.Row],'-','',[rfReplaceAll]) + ''' '
               + '  and goodscode = ''' + dm1.OraQuery7.FieldByName('goodscode').AsString + ''' ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (RecordCount = 0) or (FieldByName('max_buy_no').AsString = '') then begin
          xBuyDate := '';
        end else begin
          xBuyDate := Copy(FieldByName('max_buy_no').AsString,1,8);
        end;
      end;

      if (xBuyDate = '') then begin
        SQLText := 'update stockmanage set '
                 + '  first_instockdate = '''', '
                 + '  last_instockdate = '''' '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and goodscode = ''' + dm1.OraQuery7.FieldByName('goodscode').AsString + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end else begin
        SQLText := 'select * from stockmanage '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and goodscode = ''' + dm1.OraQuery7.FieldByName('goodscode').AsString + ''' ';
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            if dm1.OraQuery6.FieldByName('first_instockdate').AsString < xBuyDate then begin
              SQLText := 'update stockmanage set last_instockdate = ''' + xBuyDate + ''' '
                       + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                       + '  and goodscode = ''' + dm1.OraQuery7.FieldByName('goodscode').AsString + ''' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end else begin
              SQLText := 'update stockmanage set '
                       + '  first_instockdate = ''' + xBuyDate + ''', '
                       + '  last_instockdate = ''' + xBuyDate + ''' '
                       + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                       + '  and goodscode = ''' + dm1.OraQuery7.FieldByName('goodscode').AsString + ''' ';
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

      dm1.OraQuery7.Next;
    end;

    //--Buy & BuyDe
    SQLText := 'delete from buyde '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and buy_no = ''' + StringReplace(grdMain.Cells[4, grdMain.Row],'-','',[rfReplaceAll]) + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'delete from buy '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and buy_no = ''' + StringReplace(grdMain.Cells[4, grdMain.Row],'-','',[rfReplaceAll]) + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('매입전표가 삭제되었습니다.', '확인', MB_OK);
    btnFind.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('매입전표 삭제가 실패하였습니다.', '확인', MB_OK);
  end;
end;

procedure TBM220.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('매입일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select b.reg_date, b.chit_date, b.bizcode, '
             + '  z.name as bizname, b.buy_no, b.call_person, b.call_memo '
             + 'from buy b, biz z '
             + 'where b.bizcode = z.bizcode '
             + '  and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if Length(Trim(edtFindBizName.Text)) <> 0 then begin
      SQLText := SQLText + ' and z.name like ''%' + edtFindBizName.Text + '%'' ';
    end;
    SQLText := SQLText + 'order by bizname, b.reg_date desc, b.chit_date ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 2;
        Application.MessageBox('매입자료가 없습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := fieldbyname('bizname').asstring;
          Cells[2, i] := Copy(fieldbyname('reg_date').asstring, 1, 4) + '-'
                       + Copy(fieldbyname('reg_date').asstring, 5, 2) + '-'
                       + Copy(fieldbyname('reg_date').asstring, 7, 2) ;
          Cells[3, i] := fieldbyname('chit_date').asstring;
          Cells[4, i] := Copy(fieldbyname('buy_no').asstring,1,8) + '-'
                       + Copy(fieldbyname('buy_no').asstring,9,4);
          Cells[5, i] := fieldbyname('call_person').asstring;
          Cells[6, i] := fieldbyname('call_memo').asstring;
          Cells[7, i] := fieldbyname('reg_date').asstring;
          Cells[8, i] := fieldbyname('bizcode').asstring;
          Cells[9, i] := fieldbyname('buy_no').asstring;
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

procedure TBM220.btnModifyClick(Sender: TObject);
var
  i : integer;
  commit_tea, commit_tmoney, commit_ttax : Extended;
  sellout_tea, sellout_tmoney, sellout_ttax : Extended;
  cashbuy_tea, cashbuy_tmoney, cashbuy_ttax : Extended;
  xBuyDivFla, xBuyDate : string;
begin
  if IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) <> MainForm.UserBranchCode then begin
    Application.MessageBox('지점 설정을 확인바랍니다.', '확인', mb_ok);
    Exit;
  end;

  if Length(grdMain.Cells[0, 1]) = 0 then begin
    Application.MessageBox('수정할 매입자료가 없습니다.', '확인', MB_OK);
    Exit;
  end;

  if (btnModify.Caption = '수정') then begin
    //--마감확인
    SQLText := 'select m_flag from closing '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and yearmonth = ''' + Copy(grdMain.Cells[7, grdMain.Row],1,6) + ''' ';
    with dm1.OraQuery3 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount > 0 then begin
        if fieldbyname('m_flag').asstring = '1' then begin
          Application.MessageBox('마감된 자료입니다.', '확인', MB_OK);
          grdMain.SetFocus;
          Exit;
        end;
      end;
    end;

    btnModify.Caption := '수정완료';
    btnModify.Tag := 1;
    btnDelete.Enabled := False;
    btnCancel.Enabled := True;
    MainPanel.Enabled := False;
    DetailPanel.Enabled := True;
    grdDetail.SelectRange(6, 6, 1, 1);
    btnAllChange.Enabled := True;
    btnBizChange.Enabled := False;
    btnRegdateChange.Enabled := False;
    grdDetail.SetFocus;
    Exit;
  end else if (btnModify.Caption = '수정완료') then begin
    Screen.Cursor := crsqlwait;
    with grdDetail do begin
      dm1.OraSession1.StartTransaction;
      try
        //--StockManage
        SQLText := 'select * from buyde '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and buy_no = ''' + StringReplace(grdMain.Cells[4, grdMain.Row],'-','',[rfReplaceAll]) + ''' '
                 + 'order by goods_index ';
        with dm1.OraQuery7 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        while not dm1.OraQuery7.Eof do begin
          SQLText := 'select max(buy_no) as max_buy_no from buyde '
                   + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                   + '  and buy_no <> ''' + StringReplace(grdMain.Cells[4, grdMain.Row],'-','',[rfReplaceAll]) + ''' '
                   + '  and goodscode = ''' + dm1.OraQuery7.FieldByName('goodscode').AsString + ''' ';
          with dm1.OraQuery5 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if (RecordCount = 0) or (FieldByName('max_buy_no').AsString = '') then begin
              xBuyDate := '';
            end else begin
              xBuyDate := Copy(FieldByName('max_buy_no').AsString,1,8);
            end;
          end;

          if (xBuyDate = '') then begin
            SQLText := 'update stockmanage set '
                     + '  first_instockdate = '''', '
                     + '  last_instockdate = '''' '
                     + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                     + '  and goodscode = ''' + dm1.OraQuery7.FieldByName('goodscode').AsString + ''' ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end else begin
            SQLText := 'select * from stockmanage '
                     + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                     + '  and goodscode = ''' + dm1.OraQuery7.FieldByName('goodscode').AsString + ''' ';
            with dm1.OraQuery6 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin
                if dm1.OraQuery6.FieldByName('first_instockdate').AsString < xBuyDate then begin
                  SQLText := 'update stockmanage set last_instockdate = ''' + xBuyDate + ''' '
                           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                           + '  and goodscode = ''' + dm1.OraQuery7.FieldByName('goodscode').AsString + ''' ';
                  with dm1.OraQuery10 do begin
                    Close;
                    SQL.Clear;
                    SQL.Text := SQLText;
                    ExecSQL;
                  end;
                end else begin
                  SQLText := 'update stockmanage set '
                           + '  first_instockdate = ''' + xBuyDate + ''', '
                           + '  last_instockdate = ''' + xBuyDate + ''' '
                           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                           + '  and goodscode = ''' + dm1.OraQuery7.FieldByName('goodscode').AsString + ''' ';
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

          dm1.OraQuery7.Next;
        end;

        //--buyde, buy delete
        SQLText := 'delete from buyde '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and buy_no = ''' + StringReplace(grdMain.Cells[4, grdMain.Row],'-','',[rfReplaceAll]) + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        SQLText := 'delete from buy '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and buy_no = ''' + StringReplace(grdMain.Cells[4, grdMain.Row],'-','',[rfReplaceAll]) + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--summary compute
        commit_tea := 0;      commit_tmoney := 0;      commit_ttax := 0;
        sellout_tea := 0;     sellout_tmoney := 0;     sellout_ttax := 0;
        cashbuy_tea := 0;     cashbuy_tmoney := 0;     cashbuy_ttax := 0;
        for i := 1 to RowCount-2 do begin
          if (Cells[4, i] = '위탁') then begin
            commit_tea := commit_tea + StrToFloat(Remove_Comma(Cells[8, i]));
            commit_tmoney := commit_tmoney + StrToFloat(Remove_Comma(Cells[9, i]));
            commit_ttax := commit_ttax + StrToFloat(Remove_Comma(Cells[10, i]));
          end else if (Cells[4, i] = '매절') then begin
            sellout_tea := sellout_tea + StrToFloat(Remove_Comma(Cells[8, i]));
            sellout_tmoney := sellout_tmoney + StrToFloat(Remove_Comma(Cells[9, i]));
            sellout_ttax := sellout_ttax + StrToFloat(Remove_Comma(Cells[10, i]));
          end else if (Cells[4, i] = '현매') then begin
            cashbuy_tea := cashbuy_tea + StrToFloat(Remove_Comma(Cells[8, i]));
            cashbuy_tmoney := cashbuy_tmoney + StrToFloat(Remove_Comma(Cells[9, i]));
            cashbuy_ttax := cashbuy_ttax + StrToFloat(Remove_Comma(Cells[10, i]));
          end;
        end;

        //--buy insert
        SQLText := 'insert into buy (branchcode, buy_no, reg_date, chit_date, '
                 + '  bizcode, commit_tea, commit_tmoney, commit_ttax, sellout_tea, '
                 + '  sellout_tmoney, sellout_ttax, cashbuy_tea, cashbuy_tmoney, '
                 + '  cashbuy_ttax, call_person, call_memo, emp_no, mod_date) '
                 + ' values ('
                 + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                 + ' ''' + Cells[18, 1] + ''', '
                 + ' ''' + Cells[21, 1] + ''', '
                 + ' ''' + Cells[20, 1] + ''', '
                 + ' ''' + Cells[22, 1] + ''', '
                 + '   ' + FloatToStr(commit_tea) + ', '
                 + '   ' + FloatToStr(commit_tmoney) + ', '
                 + '   ' + FloatToStr(commit_ttax) + ', '
                 + '   ' + FloatToStr(sellout_tea) + ', '
                 + '   ' + FloatToStr(sellout_tmoney) + ', '
                 + '   ' + FloatToStr(sellout_ttax) + ', '
                 + '   ' + FloatToStr(cashbuy_tea) + ', '
                 + '   ' + FloatToStr(cashbuy_tmoney) + ', '
                 + '   ' + FloatToStr(cashbuy_ttax) + ', '
                 + ' ''' + edtCallPerson.Text + ''', '
                 + ' ''' + edtCallMemo.Text + ''', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''')';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--buyde insert
        for i := 1 to RowCount-2 do begin
          if Floats[8, i] = 0 then Continue;

          if (Cells[4, i] = '위탁') then
            xBuyDivFla := '1'
          else if (Cells[4, i] = '매절') then
            xBuyDivFla := '2'
          else if (Cells[4, i] = '현매') then begin
            xBuyDivFla := '3';
          end;

          SQLText := 'insert into buyde (branchcode, buy_no, goods_index, '
                   + '  goodscode, goods_price, buy_rate, buy_cost, '
                   + '  buy_ea, buy_money, buydiv_flag, buy_tax) '
                   + ' values('
                   + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                   + ' ''' + Cells[18, i] + ''', '
                   + '   ' + IntToStr(i) + ', '
                   + ' ''' + Cells[19, i] + ''', '
                   + '   ' + FloatToStr(Floats[5, i]) + ', '
                   + '   ' + IntToStr(Round(Floats[6, i])) + ', '
                   + '   ' + FloatToStr(Floats[7, i]) + ', '
                   + '   ' + FloatToStr(Floats[8, i]) + ', '
                   + '   ' + FloatToStr(Floats[9, i]) + ', '
                   + ' ''' + xBuyDivFla + ''', '
                   + '   ' + FloatToStr(Floats[10, i]) + ')';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
        dm1.OraSession1.Commit;
        Application.MessageBox('매입이 정상적으로 수정되었습니다.', '확인', mb_ok);
        btnCancel.OnClick(Self);
      except
        dm1.OraSession1.Rollback;
        Application.MessageBox('매입 수정이 실패하였습니다.', '확인', mb_ok);
      end;
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM220.btnRegdateChangeClick(Sender: TObject);
var
  i : integer;
  commit_tea, commit_tmoney, commit_ttax : Extended;
  sellout_tea, sellout_tmoney, sellout_ttax : Extended;
  cashbuy_tea, cashbuy_tmoney, cashbuy_ttax : Extended;
  xBuyDivFla : string;
  xBizName, xBizCode, xChitDate : string;
begin
  TopPanel.Enabled := False;
  MainPanel.Enabled := False;
  BottomPanel.Enabled := False;

  DateChangePanel.Top := 205;
  DateChangePanel.Left := 310;
  DateChangePanel.Visible := True;
  dtpChangDate.Date := Now();
end;

procedure TBM220.chkbxBuyDivChangeClick(Sender: TObject);
begin
  if chkbxBuyDivChange.Checked then begin
    gbBuyDivKind.Enabled := True;
  end else begin
    gbBuyDivKind.Enabled := False;
    rbBuyDivKind1.Checked := False;
    rbBuyDivKind3.Checked := False;
  end;
end;

procedure TBM220.chkbxQutyChangeClick(Sender: TObject);
begin
  if chkbxQutyChange.Checked then begin
    edtQutyChange.ReadOnly := False;
    edtQutyChange.SetFocus;
  end else begin
    edtQutyChange.ReadOnly := True;
    edtQutyChange.Clear;
  end;
end;

procedure TBM220.chkbxRateChangeClick(Sender: TObject);
begin
  if chkbxRateChange.Checked then begin
    edtRateChange.ReadOnly := False;
    edtRateChange.SetFocus;
  end else begin
    edtRateChange.ReadOnly := True;
    edtRateChange.Clear;
  end;
end;

procedure TBM220.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM220.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM220.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if btnModify.Tag = 1 then begin
    Application.MessageBox('수정작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end else begin
    CanClose := True;
  end;
end;

procedure TBM220.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  nIndex := 0;
  if MainForm.UserLevel3 = 'N' then begin
    SQLText := 'select * from branch order by branchcode ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxBranch.Clear;
      for i := 0 to RecordCount-1 do begin
        cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
        if FieldByName('branchcode').AsString = MainForm.UserBranchCode then nIndex := i;
        Next;
      end;
      cmbbxBranch.ItemIndex := nIndex;
    end;
  end else begin
    SQLText := 'select * from branch where branchcode = ''' + MainForm.UserBranchCode + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxBranch.Clear;
      cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      cmbbxBranch.ItemIndex := nIndex;
    end;
  end;

  if MainForm.UserCode <> '20191008002' then begin  //--ID:170201
    btnAllChange.Left := 109;
    btnRegdateChange.Left := 215;
    btnRegdateChange.Visible := False;
    //--cmbbxBranch.Visible := False;
  end;

  grdMain.HideColumns(5, 11);
  grdDetail.HideColumns(11, 31);

  MainPanel.Enabled := True;
  DetailPanel.Enabled := False;
end;

procedure TBM220.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
//  VK_F8 : btnRegistClick(Self);
  end;
end;

procedure TBM220.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindBizName.SetFocus;
end;

procedure TBM220.grdDetailButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  grdDetail.SelectRows(ARow, 1);
  with grdDetail do begin
    BeginUpdate;
    if Trim(SelectedText()) <> '' then begin
      ClearRows(ARow, 1);
      if RowCount > 3 then begin
        RemoveSelectedRows;
        AutoNumberCol(1);
      end;
    end;
    EndUpdate;
    Cells[1,  RowCount-1] := '';
    Cells[2,  RowCount-1] := '합          계';
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10, 1, RowCount-2);
    FloatingFooter.Invalidate;
  end;
end;

procedure TBM220.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ACol in [4,6..8,10]) then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM220.grdDetailCellChanging(Sender: TObject; OldRow, OldCol, NewRow,
  NewCol: Integer; var Allow: Boolean);
begin
  with grdDetail do begin
    iValue6 := Floats[6, NewRow];
    iValue7 := Floats[7, NewRow];
    iValue8 := Floats[8, NewRow];
    iValue9 := Floats[9, NewRow];
    iValue10 := Floats[10, NewRow];
  end;
end;

procedure TBM220.grdDetailCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  if (ACol in [6..8, 10]) and (ARow > 0) then begin
    if Value = '' then Value := '0';
    with grdDetail do begin
      BeginUpdate;
      case ACol of
        6 : begin
             Floats[7, ARow] := (Floats[6, ARow] * Floats[5, ARow]) * 0.01;
             Floats[9, ARow] := Floats[8, ARow] * Floats[7, ARow];
            end;
        7 : begin
             Floats[6, ARow] := Round((Floats[7, ARow] * 100) / Floats[5, ARow]);
             Floats[9, ARow] := Floats[8, ARow] * Floats[7, ARow];
            end;
        8 : begin
             Floats[9, ARow] := Floats[8, ARow] * Floats[7, ARow];
            end;
      end;
      EndUpdate;
      Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
      Floats[10,RowCount-1] := ColumnSum(10, 1, RowCount-2);
      FloatingFooter.Invalidate;
    end;
  end;
end;

procedure TBM220.grdDetailComboChange(Sender: TObject; ACol, ARow,
  AItemIndex: Integer; ASelection: string);
begin
  with grdDetail do begin
    if ACol = 4 then begin
      BeginUpdate;
      if ComboBox.ItemIndex = 0 then begin
        Cells[ACol, ARow] := '위탁'
      end else if ComboBox.ItemIndex = 1 then begin
        Cells[ACol, ARow] := '현매'
      end;
      EndUpdate;
      Keybd_Event(VK_Return, 0, 0, 0);
    end;
  end;
end;

procedure TBM220.grdDetailKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  with grdDetail do begin
    BeginUpdate;
    if Col = 6 then begin
      if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK, VK_RETURN] then begin
        Floats[7, Row] := Floats[6, Row] * (Floats[5, Row] / 100);
        Floats[9, Row] := Floats[8, Row] * Floats[7, Row];
      end else begin
        Floats[6, Row] := iValue6;
        Floats[7, Row] := Floats[6, Row] * (Floats[5, Row] / 100);
        Floats[9, Row] := Floats[8, Row] * Floats[7, Row];
      end;
    end else if Col = 7 then begin
      if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK, VK_RETURN] then begin
        Floats[6, Row] := (Floats[7, Row] * 100) / Floats[5, Row];
        Floats[9, Row] := Floats[8, Row] * Floats[7, Row];
      end else begin
        Floats[7, Row] := iValue7;
        Floats[6, Row] := (Floats[7, Row] * 100) / Floats[5, Row];
        Floats[9, Row] := Floats[8, Row] * Floats[7, Row];
      end;
    end else if Col = 8 then begin
      if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK, VK_RETURN] then begin
        Floats[9, Row] := Floats[8, Row] * Floats[7, Row];
      end else begin
        Floats[8, Row] := iValue8;
        Floats[9, Row] := Floats[8, Row] * Floats[7, Row];
      end;
    end else if Col = 11 then begin
      if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK, VK_RETURN] then begin
        //--Floats[10, Row] := Floats[10, Row] * 1;
      end else begin
        Floats[10, Row] := iValue10;
      end;
    end;
    EndUpdate;
    Cells[1,  RowCount-1] := '';
    Cells[2,  RowCount-1] := '합          계';
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10, 1, RowCount-2);
    FloatingFooter.Invalidate;
  end;
end;

procedure TBM220.grdDetailSelectCell(Sender: TObject; ACol, ARow: Integer;
  var CanSelect: Boolean);
begin
  if (ACol in [4..10]) and (ARow > 0) then begin
    CanSelect := True;
  end else begin
    CanSelect := False;
  end;
end;

procedure TBM220.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3]) then HAlign := taCenter;
end;

procedure TBM220.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM220.btnAllChangeClick(Sender: TObject);
begin
  if grdMain.Cells[1, 1] = '' then begin
    Application.MessageBox('변경할 매입내역이 없습니다.', '확인', MB_OK);
    Exit;
  end;

  TopPanel.Enabled := False;
  MainPanel.Enabled := False;
  BottomPanel.Enabled := False;

  DataChangePanel.Top := 205;
  DataChangePanel.Left := 310;
  DataChangePanel.Visible := True;

  chkbxQutyChange.Checked := False;
  chkbxRateChange.Checked := False;
  chkbxBuyDivChange.Checked := False;
end;

procedure TBM220.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 4]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5..10]) then HAlign := taRightJustify;
end;

procedure TBM220.grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol in [4, 6..8, 10]) and (ARow > 0) and (ARow < grdDetail.RowCount-1) then begin
    ABrush.Color := clInfoBk;
  end;
  if (ACol = 9) and (ARow > 0) and (ARow < grdDetail.RowCount-1) then begin
    ABrush.Color := $00E1E1FF;
    AFont.Color := clBlue;
  end;
end;

procedure TBM220.grdDetailGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if (ACol in [5..7, 10]) and (ARow > 0) then begin
    AEditor := edFloat;
  end else if (ACol = 4) and (ARow > 0) then begin
    AEditor := edComboList;
    with grdDetail do begin
      ClearComboString();
      Combobox.Items.Add('위탁');
      Combobox.Items.Add('현매');
    end;
  end;
end;

procedure TBM220.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  GridClear(grdDetail);
  SQLText := 'select b.branchcode, b.buy_no, b.goodscode, b.goods_index, b.goods_price, '
           + '  b.buy_rate, b.buy_cost, b.buy_ea, b.buy_money, b.buydiv_flag, b.buy_tax, '
           + ' g.name as goodsname, p.name as pubname, g.book_or_not '
           + 'from buyde b, goods g, pub p '
           + 'where g.pubcode = p.pubcode '
           + '  and b.goodscode = g.goodscode '
           + '  and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and b.buy_no = ''' + StringReplace(grdMain.Cells[9, iRow],'-','',[rfReplaceAll]) + ''' '
           + 'order by b.goods_index ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      AddButton(0, i, 28, 19, '삭제', haCenter, vaCenter);
      Cells[1, i] := IntToStr(i);
      Cells[2, i] := fieldbyname('goodsname').asstring;
      Cells[3, i] := fieldbyname('pubname').asstring;
      case fieldbyname('buydiv_flag').Asinteger of
        1 : cells[4, i] := '위탁';
        2 : cells[4, i] := '매절';
        3 : cells[4, i] := '현매';
      end;
      Floats[5, i] := fieldbyname('goods_price').AsCurrency;
      Floats[6, i] := fieldbyname('buy_rate').AsCurrency;
      Floats[7, i] := fieldbyname('buy_cost').AsCurrency;
      Floats[8, i] := fieldbyname('buy_ea').AsCurrency;
      Floats[9, i] := fieldbyname('buy_money').AsCurrency;
      Floats[10,i] := fieldbyname('buy_tax').AsCurrency;

      Cells[11, i] := fieldbyname('buydiv_flag').Asstring;
      Cells[12, i] := fieldbyname('buy_ea').Asstring;
      Cells[13, i] := fieldbyname('buy_rate').Asstring;
      Cells[14, i] := fieldbyname('buy_cost').Asstring;
      Cells[15, i] := fieldbyname('goods_price').Asstring;
      Cells[16, i] := fieldbyname('buy_money').Asstring;
      Cells[17, i] := fieldbyname('buy_tax').Asstring;
      Cells[18, i] := fieldbyname('buy_no').Asstring;
      Cells[19, i] := fieldbyname('goodscode').asstring;
      Cells[20, i] := grdMain.Cells[3, iRow];
      Cells[21, i] := grdMain.Cells[7, iRow];
      Cells[22, i] := grdMain.Cells[8, iRow];
      Cells[23, i] := fieldbyname('book_or_not').asstring;
      Next;
    end;
    EndUpdate;
    Cells[1,  RowCount-1] := '';
    Cells[2,  RowCount-1] := '합          계';
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10, 1, RowCount-2);
    FloatingFooter.Invalidate;
    SelectRange(6, 6, 1, 1);
    Row := 1;
  end;
  edtCallPerson.Text := grdMain.Cells[5, iRow];
  edtCallMemo.Text := StringReplace(grdMain.Cells[6, iRow], #10#10, #13, [rfReplaceAll]);
end;

procedure TBM220.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  //--if Self.Tag = 2 then HideControl([btnRegist]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
