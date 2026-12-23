unit uBM320;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass;

type
  TBM320 = class(TForm)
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
    Label12: TLabel;
    edtCallMemo: TEdit;
    Label2: TLabel;
    btnAppend: TLMDButton;
    btnPrint: TLMDButton;
    frxReport1: TfrxReport;
    StringDS: TfrxUserDataSet;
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
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdDetailKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnPrintClick(Sender: TObject);
    procedure btnAppendClick(Sender: TObject);
    procedure frxReport1GetValue(const VarName: string; var Value: Variant);
  private
    { Private declarations }
    xCancelFlag : string;
    StringArray : array of array of string;
    CurrentPage, TotalPage : string;
    Sub_1, Sub_2, Tot_1, Tot_2 : Currency;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
    PublicReturnBizCode, PublicReturnBizName, PublicReturnNo, PublicReturnDate : string;
  end;

var
  BM320: TBM320;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM310;

procedure TBM320.btnAppendClick(Sender: TObject);
var
  iRow : integer;
  Allow : Boolean;
begin
  iRow := grdMain.Row;
  if Length(grdMain.Cells[0, iRow]) = 0 then Exit;
  {
  if not (Acces_Right('BM310', sTag)) then begin
    Application.MessageBox('접근권한이 없습니다', '확인', MB_OK);
    Exit;
  end;
  }
  BM310 := TBM310.Create(self);
  try
    BM310.FormStyle := fsNormal;
    BM310.Visible := False;
    BM310.edtFindBizCode.Text := grdMain.Cells[6, iRow];
    BM310.edtFindBizName.Text := grdMain.Cells[2, iRow];
    BM310.dtpRegDate.Date := StrToDate(grdMain.Cells[1, iRow]);
    BM310.R_Return_No := grdMain.Cells[5, iRow];
    BM310.ShowModal;
  finally
    BM310.free;
  end;

  SQLText := 'select B.Name As BName, B.BizCode, To_Date(R.Reg_Date,''yyyy-mm-dd'') as Reg_Date,'
           + '  R.Commit_TMoney+R.SellOut_TMoney+R.CashBuy_Tmoney As Money, R.Return_No, R.Memo '
           + 'From Return R, Biz B '
           + 'where R.BizCode = B.BizCode '
           + '  and R.BranchCode = ''' + MainForm.UserBranchCode + ''' '
           + '  and R.Return_No = ''' + grdMain.Cells[5, iRow] + ''' ';
  with dm1.OraQuery7, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    Floats[3,iRow] := FieldByName('Money').AsCurrency;
    Cells[7, iRow] := FieldByName('Memo').AsString;
    OnRowChanging(Sender, 0, iRow, Allow);
  end;
end;

procedure TBM320.btnCancelClick(Sender: TObject);
var
  Allow : Boolean;
begin
  btnModify.Caption := '수정';
  if xCancelFlag = 'Y' then begin
    edtCallMemo.ReadOnly := True;
    grdMain.Floats[3, grdMain.Row] := grdDetail.Floats[9, grdDetail.RowCount-1];
    grdMain.Cells[7, grdMain.Row] := Trim(edtCallMemo.Text);
  end;
  xCancelFlag := 'N';

  btnDelete.Enabled := True;
  btnCancel.Enabled := False;
  MainPanel.Enabled := True;
  DetailPanel.Enabled := False;
  DetailDataFetch(grdMain.Row);
  grdMain.SetFocus;
end;

procedure TBM320.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM320.btnDeleteClick(Sender: TObject);
begin
  if Application.MessageBox('삭제하시겠습니까?'+#13+#13+'삭제하시려면 확인 버튼을 누르십시요', '확인', MB_OKCANCEL)= IDCANCEL then
    Exit;

  try
    SQLText := 'delete from returnde '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and return_no = ''' + grdMain.Cells[5, grdMain.Row] + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'delete from return '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and return_no = ''' + grdMain.Cells[5, grdMain.Row] + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('반품전표가 정상적으로 삭제 되었습니다', '확인', MB_OK);
    btnFind.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('반품전표 삭제를 실패하였습니다', '확인', MB_OK);
    btnCancel.OnClick(Self);
  end;
end;

procedure TBM320.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('반품일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  GridClear(grdDetail);
  SQLText := 'select B.Name As BName, B.BizCode, To_Date(R.Reg_Date,''yyyy-mm-dd'') as Reg_Date,'
           + '  R.Commit_TMoney+R.SellOut_TMoney+R.CashBuy_Tmoney As Money, R.Return_No, R.Memo '
           + 'From Return R, Biz B '
           + 'where R.BizCode = B.BizCode '
           + '  and R.BranchCode = ''' + MainForm.UserBranchCode + ''' '
           + '  and R.Return_Flag in (''1'',''2'',''3'') '
           + '  and R.Reg_Date Between ''' + xFromDate + ''' and ''' + xToDate +''' '
           + '  and R.Decision_Flag = ''0'' ';
  if Length(Trim(PublicReturnBizCode)) <> 0 then begin
    SQLText := SQLText + ' and r.return_no = ''' + PublicReturnNo + ''' ';
  end else begin
    if Length(Trim(edtFindBizName.Text)) <> 0 then begin
      SQLText := SQLText + ' and b.name like ''%' + edtFindBizName.Text + '%'' ';
    end;
  end;
  SQLText := SQLText + 'Order By Reg_Date Desc, BName';

  try
    Screen.Cursor := crSQLWait;
    with dm1.OraQuery1 ,grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('검색조건에 만족하는 매입처가 존재하지 않습니다',ddcaution,mb_ok);
        edtFindBizName.SetFocus;
        Exit;
      end;
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Dates[1, i] := FieldByName('Reg_Date').AsDateTime;
        Cells[2, i] := FieldByName('BName').AsString;
        Floats[3,i] := FieldByName('Money').AsCurrency;
        Cells[5, i] := FieldByName('Return_No').AsString;
        Cells[6, i] := FieldByName('BizCode').AsString;
        Cells[7, i] := FieldByName('Memo').AsString;
        Next;
      end;
      EndUpdate;
    end;
    grdMain.Row := 1;
    grdMain.OnRowChanging(Sender, 0, 1, Allow);
    SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM320.btnModifyClick(Sender: TObject);
var
  i : integer;
  com_ea, com_price : Currency;
begin
  if Length(grdDetail.Cells[0,1]) = 0 then Exit;

  if btnModify.Caption ='수정' then begin
    btnModify.Caption := '수정완료';
    btnCancel.Enabled := True;
    DetailPanel.Enabled := True;
    edtCallMemo.ReadOnly := False;
    grdDetail.SelectRange(8, 8, 1, 1);
    grdDetail.SetFocus;
    Exit;
  end;

  dm1.OraSession1.StartTransaction;
  Try
    with grdDetail do begin

      //-- Return update
      SQLText := 'Update Return Set '
               + '  Commit_Ea = 0, Commit_Tmoney = 0, '
               + '  SellOut_Ea = 0, SellOut_Tmoney = 0, '
               + '  CashBuy_Ea = 0, CashBuy_Tmoney = 0 '
               + 'where BranchCode = ''' + MainForm.UserBranchCode + ''' '
               + '  and Return_No = ''' + grdMain.Cells[5, grdMain.Row] + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      for i := 1  to RowCount-2 do begin
        com_ea := Floats[8, i];
        com_price := Floats[9, i];

        SQLText := 'Update Return Set ';
        Case StrToInt(Cells[11, i]) of
          1 : SQLText := SQLText
                 + '  Commit_Ea = Commit_Ea + ' + CurrToStr(com_ea) + ', '
                 + '  Commit_Tmoney = Commit_Tmoney + ' + CurrToStr(com_price) + ', ';
          2 : SQLText := SQLText
                 + '  SellOut_Ea = SellOut_Ea + ' + CurrToStr(com_ea) + ', '
                 + '  SellOut_Tmoney = SellOut_Tmoney + ' + CurrToStr(com_price) + ', ';
          3 : SQLText := SQLText
                 + '  CashBuy_Ea = CashBuy_Ea + ' + CurrToStr(com_ea) + ', '
                 + '  CashBuy_Tmoney = CashBuy_Tmoney + ' + CurrToStr(com_price) + ', ';
        end;
        SQLText := SQLText
                 + ' Memo = ''' + Trim(edtCallMemo.Text) + ''' '
                 + ' where BranchCode = ''' + MainForm.UserBranchCode + ''' '
                 + '   and Return_No = ''' + grdMain.Cells[5, grdMain.Row] + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;

      //-- ReturnDe Update
      for i := 1  to RowCount-2 do begin
        if (Cells[8, i] = Cells[12, i]) and (Cells[6, i] = Cells[15, i]) and
           (Cells[9, i] = Cells[17, i]) then Continue;

        SQLText := 'Update ReturnDe Set '
                 + '  Buy_Rate = ' + CurrToStr(Floats[6, i]) + ', '
                 + '  Return_Cost = ' + CurrToStr(Floats[7, i]) + ', '
                 + '  Return_Ea = ' + CurrToStr(Floats[8, i]) + ', '
                 + '  Return_Price = ' + CurrToStr(Floats[9, i]) + ', '
                 + '  Emp_No = ''' + MainForm.UserCode + ''' '
                 + 'where BranchCode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and Return_No = ''' + grdMain.Cells[5, grdMain.Row] + ''' '
                 + '  and Goods_Index = ' + Cells[16, i] + ' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;

      SQLText := 'Delete From ReturnDe '
               + 'where BranchCode = ''' + MainForm.UserBranchCode + ''' '
               + '  and Return_No = ''' + grdMain.Cells[5, grdMain.Row] + ''' '
               + '  and Return_Ea = 0';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('반품서수정이 정상적으로 수정 되었습니다',ddcaution,mb_ok);
    xCancelFlag := 'Y';
    btnCancel.OnClick(Self);
  Except
    dm1.OraSession1.Rollback;
    Application.MessageBox('반품서수정이 실패하였습니다',ddcaution,mb_ok);
  End;
end;

procedure TBM320.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM320.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM320.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if btnModify.Caption = '수정완료' then begin
    Application.MessageBox('수정작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end else begin
    CanClose := True;
  end;
end;

procedure TBM320.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(4, 11);
  grdDetail.HideColumns(10, 31);

  MainPanel.Enabled := True;
  DetailPanel.Enabled := False;
end;

procedure TBM320.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM320.FormShow(Sender: TObject);
begin
  if PublicReturnBizCode <> '' then begin
    edtFindBizName.Text := PublicReturnBizName;
    dtpFromDate.Date := StrToDate(PublicReturnDate);
    dtpToDate.Date := StrToDate(PublicReturnDate);
    btnFind.OnClick(Self);
  end else begin
    dtpFromDate.Date := Now()-30;
    dtpToDate.Date := Now();
    edtFindBizName.SetFocus;
  end;
end;

procedure TBM320.frxReport1GetValue(const VarName: string; var Value: Variant);
var
  tmpBranchCode, S_Minus : string;
  hN : Extended;
begin
  with grdDetail do begin
    hN := Floats[9, RowCount-1];
    if hN > 0 then
      S_Minus :=''
    else begin
      S_Minus :='-';
    end;
    hN := ABS(hN);
    if CompareText(VarName, 'totalsum') = 0 then
      Value := '  합 계 : ' + S_Minus+NumberToHangle(hN)+' 원' + ' ' + '(\' + Cells[9, RowCount-1]+' 원)' + '     '
             + ' 부수 : ' + Cells[8, RowCount-1]+' 부';
    if CompareText(VarName, 'page1') = 0 then Value := 'Page ' + CurrentPage + ' of ' + TotalPage;

    try
      SQLText := 'select * from bizde '
            + 'where BranchCode = ''' + MainForm.UserBranchCode + ''' '
            + '  and BizCode = ''' + grdMain.Cells[6, grdMain.Row] + ''' ';
      with dm1.OraQuery1 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          tmpBranchCode := fieldbyname('order_branch').asstring;
        end else begin
          tmpBranchCode := MainForm.UserBranchCode;
        end;
      end;

      SQLText := 'select * from Branch where BranchCode = ''' + tmpBranchCode + '''';
      with dm1.OraQuery1 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if CompareText(VarName, 'branchname') = 0 then Value := FieldByName('Name').AsString;
        if CompareText(VarName, 'branchceo') = 0 then Value := FieldByName('Ceo').AsString;
        if CompareText(VarName, 'branchbizno') = 0 then
          Value := Copy(FieldByName('Biz_No').AsString,1,3) + '-'
                 + Copy(FieldByName('Biz_No').AsString,4,2) + '-'
                 + Copy(FieldByName('Biz_No').AsString,6,5);
        if CompareText(VarName, 'branchaddr') = 0 then Value := FieldByName('Addr').AsString;
        if CompareText(VarName, 'branchtel') = 0 then Value := FieldByName('Tel').AsString;
        if CompareText(VarName, 'branchfax') = 0 then Value := FieldByName('Fax').AsString;
      end;

      with grdMain, dm1.OraQuery1 do begin
        if CompareText(VarName, 'regdate') = 0 then Value := '등록일자 : ' + HFormatDate(Dates[1, Row]);
        if CompareText(VarName, 'bizname') = 0 then Value := Cells[2, Row];
        if CompareText(VarName, 'returnno') = 0 then Value := '전표번호 : ' + Cells[5, Row];

        SQLText := 'select bd.tel1, bd.fax, t.name '
              + ' from bizde bd, trans t '
              + ' where bd.transback = t.transcode '
              + '   and bd.branchCode =''' + MainForm.UserBranchCode + ''' '
              + '   and bd.bizCode = ''' + Cells[6, Row] + ''' ';
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if CompareText(VarName, 'biztel') = 0 then Value := '전화번호 : ' + FieldByName('tel1').AsString
                                                          + '      '
                                                          + '팩스번호 : ' + FieldByName('fax').AsString;
        if CompareText(VarName, 'transname') = 0 then Value := FieldByName('Name').AsString;
      end;
    finally
      if CompareText(VarName, 'printdate') = 0 then Value := '출력일자 : ' + HFormatDate(now);
      SQLText := 'select * from employeemanage where emp_no = ''' + MainForm.UserCode + '''';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if CompareText(VarName, 'printemp') = 0 then Value := '출력담당 : ' + Trim(FieldByName('Name').AsString);
      end;
    end;
  end;

  if CompareText(VarName, 'no011') = 0 then Value := StringArray[0][0];
  if CompareText(VarName, 'no021') = 0 then Value := StringArray[0][1];
  if CompareText(VarName, 'no031') = 0 then Value := StringArray[0][2];
  if CompareText(VarName, 'no041') = 0 then Value := StringArray[0][3];
  if CompareText(VarName, 'no051') = 0 then Value := StringArray[0][4];
  if CompareText(VarName, 'no061') = 0 then Value := StringArray[0][5];
  if CompareText(VarName, 'no071') = 0 then Value := StringArray[0][6];
  if CompareText(VarName, 'no081') = 0 then Value := StringArray[0][7];
  if CompareText(VarName, 'no091') = 0 then Value := StringArray[0][8];
  if CompareText(VarName, 'no101') = 0 then Value := StringArray[0][9];
  if CompareText(VarName, 'no111') = 0 then Value := StringArray[0][10];
  if CompareText(VarName, 'no121') = 0 then Value := StringArray[0][11];
  if CompareText(VarName, 'no131') = 0 then Value := StringArray[0][12];
  if CompareText(VarName, 'no141') = 0 then Value := StringArray[0][13];
  if CompareText(VarName, 'no151') = 0 then Value := StringArray[0][14];

  if CompareText(VarName, 'name011') = 0 then Value := StringArray[1][0];
  if CompareText(VarName, 'name021') = 0 then Value := StringArray[1][1];
  if CompareText(VarName, 'name031') = 0 then Value := StringArray[1][2];
  if CompareText(VarName, 'name041') = 0 then Value := StringArray[1][3];
  if CompareText(VarName, 'name051') = 0 then Value := StringArray[1][4];
  if CompareText(VarName, 'name061') = 0 then Value := StringArray[1][5];
  if CompareText(VarName, 'name071') = 0 then Value := StringArray[1][6];
  if CompareText(VarName, 'name081') = 0 then Value := StringArray[1][7];
  if CompareText(VarName, 'name091') = 0 then Value := StringArray[1][8];
  if CompareText(VarName, 'name101') = 0 then Value := StringArray[1][9];
  if CompareText(VarName, 'name111') = 0 then Value := StringArray[1][10];
  if CompareText(VarName, 'name121') = 0 then Value := StringArray[1][11];
  if CompareText(VarName, 'name131') = 0 then Value := StringArray[1][12];
  if CompareText(VarName, 'name141') = 0 then Value := StringArray[1][13];
  if CompareText(VarName, 'name151') = 0 then Value := StringArray[1][14];

  if CompareText(VarName, 'pub011') = 0 then Value := StringArray[2][0];
  if CompareText(VarName, 'pub021') = 0 then Value := StringArray[2][1];
  if CompareText(VarName, 'pub031') = 0 then Value := StringArray[2][2];
  if CompareText(VarName, 'pub041') = 0 then Value := StringArray[2][3];
  if CompareText(VarName, 'pub051') = 0 then Value := StringArray[2][4];
  if CompareText(VarName, 'pub061') = 0 then Value := StringArray[2][5];
  if CompareText(VarName, 'pub071') = 0 then Value := StringArray[2][6];
  if CompareText(VarName, 'pub081') = 0 then Value := StringArray[2][7];
  if CompareText(VarName, 'pub091') = 0 then Value := StringArray[2][8];
  if CompareText(VarName, 'pub101') = 0 then Value := StringArray[2][9];
  if CompareText(VarName, 'pub111') = 0 then Value := StringArray[2][10];
  if CompareText(VarName, 'pub121') = 0 then Value := StringArray[2][11];
  if CompareText(VarName, 'pub131') = 0 then Value := StringArray[2][12];
  if CompareText(VarName, 'pub141') = 0 then Value := StringArray[2][13];
  if CompareText(VarName, 'pub151') = 0 then Value := StringArray[2][14];

  if CompareText(VarName, 'price011') = 0 then Value := StringArray[3][0];
  if CompareText(VarName, 'price021') = 0 then Value := StringArray[3][1];
  if CompareText(VarName, 'price031') = 0 then Value := StringArray[3][2];
  if CompareText(VarName, 'price041') = 0 then Value := StringArray[3][3];
  if CompareText(VarName, 'price051') = 0 then Value := StringArray[3][4];
  if CompareText(VarName, 'price061') = 0 then Value := StringArray[3][5];
  if CompareText(VarName, 'price071') = 0 then Value := StringArray[3][6];
  if CompareText(VarName, 'price081') = 0 then Value := StringArray[3][7];
  if CompareText(VarName, 'price091') = 0 then Value := StringArray[3][8];
  if CompareText(VarName, 'price101') = 0 then Value := StringArray[3][9];
  if CompareText(VarName, 'price111') = 0 then Value := StringArray[3][10];
  if CompareText(VarName, 'price121') = 0 then Value := StringArray[3][11];
  if CompareText(VarName, 'price131') = 0 then Value := StringArray[3][12];
  if CompareText(VarName, 'price141') = 0 then Value := StringArray[3][13];
  if CompareText(VarName, 'price151') = 0 then Value := StringArray[3][14];

  if CompareText(VarName, 'rate011') = 0 then Value := StringArray[4][0];
  if CompareText(VarName, 'rate021') = 0 then Value := StringArray[4][1];
  if CompareText(VarName, 'rate031') = 0 then Value := StringArray[4][2];
  if CompareText(VarName, 'rate041') = 0 then Value := StringArray[4][3];
  if CompareText(VarName, 'rate051') = 0 then Value := StringArray[4][4];
  if CompareText(VarName, 'rate061') = 0 then Value := StringArray[4][5];
  if CompareText(VarName, 'rate071') = 0 then Value := StringArray[4][6];
  if CompareText(VarName, 'rate081') = 0 then Value := StringArray[4][7];
  if CompareText(VarName, 'rate091') = 0 then Value := StringArray[4][8];
  if CompareText(VarName, 'rate101') = 0 then Value := StringArray[4][9];
  if CompareText(VarName, 'rate111') = 0 then Value := StringArray[4][10];
  if CompareText(VarName, 'rate121') = 0 then Value := StringArray[4][11];
  if CompareText(VarName, 'rate131') = 0 then Value := StringArray[4][12];
  if CompareText(VarName, 'rate141') = 0 then Value := StringArray[4][13];
  if CompareText(VarName, 'rate151') = 0 then Value := StringArray[4][14];

  if CompareText(VarName, 'cost011') = 0 then Value := StringArray[5][0];
  if CompareText(VarName, 'cost021') = 0 then Value := StringArray[5][1];
  if CompareText(VarName, 'cost031') = 0 then Value := StringArray[5][2];
  if CompareText(VarName, 'cost041') = 0 then Value := StringArray[5][3];
  if CompareText(VarName, 'cost051') = 0 then Value := StringArray[5][4];
  if CompareText(VarName, 'cost061') = 0 then Value := StringArray[5][5];
  if CompareText(VarName, 'cost071') = 0 then Value := StringArray[5][6];
  if CompareText(VarName, 'cost081') = 0 then Value := StringArray[5][7];
  if CompareText(VarName, 'cost091') = 0 then Value := StringArray[5][8];
  if CompareText(VarName, 'cost101') = 0 then Value := StringArray[5][9];
  if CompareText(VarName, 'cost111') = 0 then Value := StringArray[5][10];
  if CompareText(VarName, 'cost121') = 0 then Value := StringArray[5][11];
  if CompareText(VarName, 'cost131') = 0 then Value := StringArray[5][12];
  if CompareText(VarName, 'cost141') = 0 then Value := StringArray[5][13];
  if CompareText(VarName, 'cost151') = 0 then Value := StringArray[5][14];

  if CompareText(VarName, 'quty011') = 0 then Value := StringArray[6][0];
  if CompareText(VarName, 'quty021') = 0 then Value := StringArray[6][1];
  if CompareText(VarName, 'quty031') = 0 then Value := StringArray[6][2];
  if CompareText(VarName, 'quty041') = 0 then Value := StringArray[6][3];
  if CompareText(VarName, 'quty051') = 0 then Value := StringArray[6][4];
  if CompareText(VarName, 'quty061') = 0 then Value := StringArray[6][5];
  if CompareText(VarName, 'quty071') = 0 then Value := StringArray[6][6];
  if CompareText(VarName, 'quty081') = 0 then Value := StringArray[6][7];
  if CompareText(VarName, 'quty091') = 0 then Value := StringArray[6][8];
  if CompareText(VarName, 'quty101') = 0 then Value := StringArray[6][9];
  if CompareText(VarName, 'quty111') = 0 then Value := StringArray[6][10];
  if CompareText(VarName, 'quty121') = 0 then Value := StringArray[6][11];
  if CompareText(VarName, 'quty131') = 0 then Value := StringArray[6][12];
  if CompareText(VarName, 'quty141') = 0 then Value := StringArray[6][13];
  if CompareText(VarName, 'quty151') = 0 then Value := StringArray[6][14];

  if CompareText(VarName, 'money011') = 0 then Value := StringArray[7][0];
  if CompareText(VarName, 'money021') = 0 then Value := StringArray[7][1];
  if CompareText(VarName, 'money031') = 0 then Value := StringArray[7][2];
  if CompareText(VarName, 'money041') = 0 then Value := StringArray[7][3];
  if CompareText(VarName, 'money051') = 0 then Value := StringArray[7][4];
  if CompareText(VarName, 'money061') = 0 then Value := StringArray[7][5];
  if CompareText(VarName, 'money071') = 0 then Value := StringArray[7][6];
  if CompareText(VarName, 'money081') = 0 then Value := StringArray[7][7];
  if CompareText(VarName, 'money091') = 0 then Value := StringArray[7][8];
  if CompareText(VarName, 'money101') = 0 then Value := StringArray[7][9];
  if CompareText(VarName, 'money111') = 0 then Value := StringArray[7][10];
  if CompareText(VarName, 'money121') = 0 then Value := StringArray[7][11];
  if CompareText(VarName, 'money131') = 0 then Value := StringArray[7][12];
  if CompareText(VarName, 'money141') = 0 then Value := StringArray[7][13];
  if CompareText(VarName, 'money151') = 0 then Value := StringArray[7][14];

  if CompareText(VarName, 'qutysum1') = 0 then Value := Add_Comma(FloatToStr(Sub_1));
  if CompareText(VarName, 'moneysum1') = 0 then Value := Add_Comma(FloatToStr(Sub_2));
  if CompareText(VarName, 'qutytot1') = 0 then Value := Add_Comma(FloatToStr(Tot_1));
  if CompareText(VarName, 'moneytot1') = 0 then Value := Add_Comma(FloatToStr(Tot_2));
end;

procedure TBM320.grdDetailButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  {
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
  }
end;

procedure TBM320.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ACol = 8) then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM320.grdDetailCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  with grdDetail do begin
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
    FloatingFooter.Invalidate;
  end;
  grdDetail.Floats[3, grdDetail.Row] := grdDetail.Floats[9, grdDetail.RowCount-1];
end;

procedure TBM320.grdDetailKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
    with grdDetail do begin
      BeginUpdate;
      if (Row > 0) and (Col = 6) then begin
        Floats[7, Row] := Floats[4, Row] * Floats[6, Row] * 0.01;
        Floats[9, Row] := Floats[7, Row] * Floats[8, Row];
      end;
      if (row > 0) and (col = 8) then begin
        Floats[9, Row] := Floats[7, Row] * Floats[8, Row];
      end;
      EndUpdate;
      Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
      FloatingFooter.Invalidate;
    end;
    grdDetail.Floats[3, grdDetail.Row] := grdDetail.Floats[9, grdDetail.RowCount-1];
  end;
end;

procedure TBM320.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol in [0, 1] ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 3) then HAlign := taRightJustify;
end;

procedure TBM320.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
var
  xAllow : Boolean;
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  xCancelFlag := 'N';
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM320.btnPrintClick(Sender: TObject);
var
  i, n, aIndex, iRow, iPage, iRem, nRow : integer;
  sRow, eRow : integer;
begin
  if Length(grdDetail.Cells[0,1]) = 0 then Exit;

  Tot_1 := 0;
  Tot_2 := 0;
  with grdDetail do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iPage := iRow div 15;
    iRem := iRow mod 15;
    if iRem > 0 then iPage := iPage + 1;
    TotalPage := IntToStr(iPage);
    nRow := 0;
    sRow := 0;
    eRow := 0;
    for n := 1 to iPage do begin
      CurrentPage := IntToStr(n);
      sRow := n*15-14;
      eRow := n*15;
      SetLength(StringArray, 8, 15);
      aIndex := 0;
      Sub_1 := 0;
      Sub_2 := 0;
      for i := sRow to eRow do begin
        if i > RowCount-2 then begin
          StringArray[0, aIndex] := '';
          StringArray[1, aIndex] := '';
          StringArray[2, aIndex] := '';
          StringArray[3, aIndex] := '';
          StringArray[4, aIndex] := '';
          StringArray[5, aIndex] := '';
          StringArray[6, aIndex] := '';
          StringArray[7, aIndex] := '';
        end else begin
          StringArray[0, aIndex] := Cells[0, i];
          StringArray[1, aIndex] := Cells[1, i];
          StringArray[2, aIndex] := Cells[18,i];
          StringArray[3, aIndex] := Cells[4, i];
          StringArray[4, aIndex] := Cells[6, i];
          StringArray[5, aIndex] := Cells[7, i];
          StringArray[6, aIndex] := Cells[8, i];
          StringArray[7, aIndex] := Cells[9, i];

          Sub_1 := Sub_1 + Floats[8, i];
          Sub_2 := Sub_2 + Floats[9, i];

          Tot_1 := Tot_1 + Floats[8, i];
          Tot_2 := Tot_2 + Floats[9, i];
        end;
        Inc(aIndex);
      end;
      StringDS.RangeEnd := reCount;
      StringDS.RangeEndCount := 15; //sl.Count;
      //--frxReport1.ShowReport;
      frxReport1.PrepareReport();
      frxReport1.Print;
      StringArray := Nil;
    end;
  end;
  grdMain.SetFocus;
end;

procedure TBM320.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 5, 6]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 7..9]) then HAlign := taRightJustify;
end;

procedure TBM320.grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 0) and (ARow < grdDetail.RowCount-1) then begin
    if grdDetail.Cells[20, ARow] = '1' then begin
      ABrush.Color := $00FEFBDA;
    end else begin
      ABrush.Color := clWindow;
    end;
  end;
end;

procedure TBM320.grdDetailGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if (ACol = 5) and (ARow > 0) then begin
    AEditor := edNumeric;
  end;
end;

procedure TBM320.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  GridClear(grdDetail);

  SQLText := 'Select G.Name As GName, G.Barcode, P.Name As PName, G.Writer , G.Price, '
           + '  RD.Return_Cost, RD.BuyDiv_Flag, RD.Buy_Rate, RD.Return_Ea, '
           + '  RD.Goods_Index, RD.Price, RD.Return_Cost, RD.Return_Price, RD.GoodsCode '
           + 'From ReturnDe RD, Goods G, Pub P '
           + 'Where RD.BranchCode = ''' + MainForm.UserBranchCode + ''' '
           + '  and RD.GoodsCode = G.GoodsCode '
           + '  and G.PubCode = P.PubCode '
           + '  and RD.Return_No = ''' + grdMain.Cells[5, iRow] + ''' '
           + 'Order By GName, PName, G.Writer, G.Price ';
  with grdDetail, dm1.OraQuery5 do Begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then Exit;
    RowCount := RecordCount+2 ;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('GName').AsString;
      Cells[2, i] := FieldByName('PName').AsString;
      Cells[3, i] := FieldByName('writer').AsString;
      Floats[4,i] := FieldByName('Price').Ascurrency;
      Case FieldByName('BuyDiv_Flag').AsInteger of
        1 : Cells[5, i] := '위탁';
        2 : Cells[5, i] := '매절';
        3 : Cells[5, i] := '현매';
      end;
      Floats[6, i] := FieldByName('Buy_Rate').AsInteger;
      Floats[7, i] := FieldByName('Return_Cost').AsCurrency;
      Floats[8, i] := FieldByName('Return_Ea').AsCurrency;
      Floats[9, i] := FieldByName('Return_Price').AsCurrency;
      Cells[10, i] := FieldByName('GoodsCode').AsString;
      Cells[11, i] := FieldByName('BuyDiv_Flag').AsString;
      Floats[12,i] := FieldByName('Return_Ea').AsCurrency;
      Floats[13,i] := FieldByName('Price').AsCurrency;
      Floats[14,i] := FieldByName('Return_Cost').AsCurrency;
      Floats[15,i] := FieldByName('Buy_Rate').AsInteger;
      Cells[16, i] := FieldByName('Goods_Index').AsString;
      Floats[17,i] := FieldByName('Return_Price').AsCurrency;
      Cells[18, i] := FieldByName('Barcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1,RowCount-1] := '합     계';
    Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9,RowCount-1] := ColumnSum(9, 1, RowCount-2);
    FloatingFooter.Invalidate;
  End;
  edtCallMemo.Text := StringReplace(grdMain.Cells[7, iRow], #10#10, #13, [rfReplaceAll]);
end;

procedure TBM320.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  //--if Self.Tag = 2 then HideControl([btnRegist]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
