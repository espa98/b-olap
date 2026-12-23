unit uBM987;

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
  TBM987 = class(TForm)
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
    btnConfirm: TLMDButton;
    Label44: TLabel;
    Label34: TLabel;
    edtFindBizName: TEdit;
    Label12: TLabel;
    edtCallMemo: TEdit;
    btnModify: TLMDButton;
    Label52: TLabel;
    dtpFromDate: TDateTimePicker;
    Label2: TLabel;
    dtpToDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
    btnPrint: TLMDButton;
    lblMessage1: TLabel;
    Report987: TfrxReport;
    StringDS987: TfrxUserDataSet;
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
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnConfirmClick(Sender: TObject);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnModifyClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure Report987GetValue(const VarName: string; var Value: Variant);
  private
    { Private declarations }
    ArrayGoodsCode : array of string;
    ArrayBizCode : array of string;
    StringArray : array of array of string;
    CurrentPage, TotalPage : string;
    Sub_1, Sub_2, Tot_1, Tot_2 : Currency;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM987: TBM987;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1, uBM320;

procedure TBM987.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM987.btnFindClick(Sender: TObject);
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
  SQLText := 'select B.Name As BName, (Commit_Tmoney+SellOut_Tmoney+CashBuy_Tmoney) As Money, '
           + '  B.BizCode, R.Return_Flag, R.Reg_Date, R.Return_No, R.Memo '
           + 'From Return R, Biz B '
           + 'where R.BizCode = B.BizCode '
           + '  and R.BranchCode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and R.Reg_Date Between ''' + xFromDate + ''' and ''' + xToDate +''' '
           + '  and R.Decision_Flag = ''0'' ';
  if Length(edtFindBizName.Text) > 0 then begin
    SQLText := SQLText + ' and b.name like ''%' + edtFindBizName.Text + '%'' ';
  end;
  SQLText := SQLText + 'Order By BName, R.Return_No ';
  try
    with dm1.OraQuery1, grdMain do begin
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
        Cells[0,i] := IntToStr(I);
        Cells[1,i] := FieldByName('BName').AsString ;
        Cells[2,i] := Copy(FieldByName('Reg_Date').AsString,1,4) + '-'
                    + Copy(FieldByName('Reg_Date').AsString,5,2) + '-'
                    + Copy(FieldByName('Reg_Date').AsString,7,2);
        Floats[3,i] := FieldByName('Money').AsCurrency;
        Case FieldByName('Return_Flag').AsInteger of
          1 : Cells[4,i] := '반품';
          2 : Cells[4,i] := '회송';
          3 : Cells[4,i] := '반품/회송';
        end;
        Cells[5,i] := FieldByName ('Return_No').AsString;
        Cells[6,i] := FieldByName ('BizCode').AsString;
        Cells[7,i] := FieldByName('Return_Flag').AsString ;
        Cells[8,i] := Copy(FieldByName ('Return_No').AsString,1,8)+'-'+Copy(FieldByName ('Return_No').AsString,9,4);
        Cells[9,i] := FieldByName('Memo').AsString ;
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

procedure TBM987.btnModifyClick(Sender: TObject);
var
  ARow : integer;
  Allow : Boolean;
begin
  if Length(grdMain.Cells[1, 1]) = 0 then Exit;

  if IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) <> MainForm.UserBranchCode then begin
    Application.MessageBox('타지점의 반품은 수정할 수 없습니다.', '확인', MB_OK);
    Exit;
  end;

  ARow := grdMain.Row;
  grdMain.SetFocus;

  BM320 := TBM320.Create(Self);
  try
    BM320.FormStyle := fsNormal;
    BM320.Visible := False;
    BM320.PublicReturnBizCode := grdMain.Cells[6, ARow];
    BM320.PublicReturnBizName := grdMain.Cells[1, ARow];
    BM320.PublicReturnNo := grdMain.Cells[5, ARow];
    BM320.PublicReturnDate := grdMain.Cells[2, ARow];
    BM320.ShowModal;
  finally
    BM320.Free;
    SQLText := 'select branchcode, return_no, commit_tmoney+sellout_tmoney+cashbuy_tmoney as money, memo '
             + 'from return '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and return_no = ''' + grdMain.Cells[5, ARow] + ''' ';
    with dm1.OraQuery5 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        btnFind.OnClick(Self);
      end else begin
        with grdMain do begin
          BeginUpdate;
          Floats[3,ARow] := FieldByName('money').AsCurrency;
          Cells[9, ARow] := FieldByName('memo').AsString;
          EndUpdate;
        end;
        grdMain.OnRowChanging(Sender, 0, ARow, Allow);
        grdMain.SetFocus;
      end;
    end;
  end;
end;

procedure TBM987.btnPrintClick(Sender: TObject);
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
          StringArray[2, aIndex] := Cells[2, i];
          StringArray[3, aIndex] := Cells[4, i];
          StringArray[4, aIndex] := Cells[5, i];
          StringArray[5, aIndex] := Cells[6, i];
          StringArray[6, aIndex] := Cells[7, i];
          StringArray[7, aIndex] := Cells[8, i];

          Sub_1 := Sub_1 + Floats[7, i];
          Sub_2 := Sub_2 + Floats[8, i];
          Tot_1 := Tot_1 + Floats[7, i];
          Tot_2 := Tot_2 + Floats[8, i];
        end;
        Inc(aIndex);
      end;
      StringDS987.RangeEnd := reCount;
      StringDS987.RangeEndCount := 15; //sl.Count;
      //--Report987.ShowReport;
      Report987.PrepareReport();
      Report987.Print;
      StringArray := Nil;
    end;
  end;
  grdMain.SetFocus;
end;

procedure TBM987.btnConfirmClick(Sender: TObject);
var
  ARow : integer;
begin
  if Length(grdMain.cells[0, 1]) = 0 then Exit;

  ARow := grdMain.Row;
  grdMain.SetFocus;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'update return set '
             + '  decision_flag = ''1'', '
             + '  decision_date = to_char(sysdate ,''YYYYMMDD''), '
             + '  emp_no = ''' + MainForm.UserCode + ''', '
             + '  memo = ''' + edtCallMemo.Text + ''' '
             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and return_no = ''' + grdMain.Cells[5, ARow] + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;

    Application.MessageBox(Pchar( '반품일자 : ' + Pchar(grdMain.Cells[2, ARow]) +#13+#13
                         +'매입처명 : ' + Pchar(grdMain.Cells[1, ARow]) +#13+#13
                         +'반품금액 : ' + Pchar(grdMain.Cells[3, ARow]) +#13+#13
                         +'반품구분 : ' + Pchar(grdMain.Cells[4, ARow]) +#13+#13
                         +'반품서 확정이 정상적으로 등록되었습니다'), '확인', MB_OK);
    btnFind.OnClick(self);
  Except
    dm1.OraSession1.Rollback;
    Application.MessageBox('반품서 확정이 실패하였습니다',ddcaution,mb_ok);
  end;
end;

procedure TBM987.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM987.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(5, 11);
  grdDetail.HideColumns(9, 31);

  MainPanel.Enabled := True;
  DetailPanel.Enabled := False;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM987.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
//  VK_F8 : btnRegistClick(Self);
  end;
end;

procedure TBM987.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM987.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol in [0, 2] ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 3) then HAlign := taRightJustify;
end;

procedure TBM987.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
var
  xAllow : Boolean;
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM987.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 5]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..8]) then HAlign := taRightJustify;
end;

procedure TBM987.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  lblMessage1.Caption := '전표번호 : ' + grdMain.Cells[8, iRow];

  GridClear(grdDetail);

  SQLText := 'Select G.Name As GName, P.Name As PName, G.Writer, RD.BuyDiv_Flag, '
           + '  RD.Buy_Rate, RD.Return_Ea, RD.Goods_Index, RD.Price, '
           + '  RD.Return_Cost, RD.GoodsCode '
           + 'From ReturnDe RD, Goods G, Pub P '
           + 'Where RD.BranchCode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and RD.GoodsCode = G.GoodsCode '
           + '  and G.PubCode = P.PubCode '
           + '  and RD.Return_No = ''' + grdMain.Cells[5, iRow] + ''' '
           + 'Order By GName,PName,BuyDiv_Flag,Buy_Rate ';
  with grdDetail, dm1.OraQuery5 do Begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then Exit;
    RowCount := RecordCount +2 ;
    BeginUpdate ;
    for i :=1 to RecordCount do begin
      Cells[0,i] := IntToStr(I);
      Cells[1,i] := FieldByName('GName').AsString ;
      Cells[2,i] := FieldByName('PName').AsString ;
      Cells[3,i] := FieldByName('Writer').AsString ;
      Floats[4,i] := FieldByName('Price').AsCurrency ;
      Floats[5,i] := FieldByName('Buy_Rate').AsInteger ;
      Floats[6,i] := FieldByName('Return_Cost').AsCurrency ;
      Floats[7,i] := FieldByName('Return_Ea').AsCurrency ;
      Floats[8,i] := FieldByName('Return_Ea').AsCurrency *FieldByName('Return_Cost').AsCurrency;
      Floats[14,i] := FieldByName('Return_Ea').AsCurrency ;
      Cells[10,i] := FieldByName('GoodsCode').AsString ;
      Cells[12,i] := FieldByName('BuyDiv_Flag').AsString ;
      Floats[15,i] := FieldByName('Price').AsCurrency ;
      Floats[16,i] := FieldByName('Return_Cost').AsCurrency ;
      Cells[17,i] := FieldByName('Goods_Index').AsString ;
      Next;
    end;
    EndUpdate;
    Cells[0,RowCount-1] := '합계';
    Floats[7,RowCount-1] := ColumnSum(7,1,RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8,1,RowCount-2);
    FloatingFooter.Invalidate;
  end;

  edtCallMemo.Text := StringReplace(grdMain.Cells[9, iRow], #10#10, #13, [rfReplaceAll]);
end;

procedure TBM987.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM987.Report987GetValue(const VarName: string; var Value: Variant);
var
  tmpBranchCode, S_Minus : string;
  hN : Extended;
begin
  with grdDetail do begin
    hN := Floats[8, RowCount-1];
    if hN > 0 then
      S_Minus :=''
    else begin
      S_Minus :='-';
    end;
    hN := ABS(hN);
    if CompareText(VarName, 'totalsum') = 0 then
      Value := '  합 계 : ' + S_Minus+NumberToHangle(hN)+' 원' + ' ' + '(\' + Cells[8, RowCount-1]+' 원)' + '     '
             + ' 부수 : ' + Cells[7, RowCount-1]+' 부';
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
        if CompareText(VarName, 'regdate') = 0 then Value := '등록일자 : ' + HFormatDate(Dates[2, Row]);
        if CompareText(VarName, 'bizname') = 0 then Value := Cells[1, Row];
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

procedure TBM987.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  //--if Self.Tag = 2 then HideControl([btnRegist]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
