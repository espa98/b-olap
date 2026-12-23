unit uBM330;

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
  TBM330 = class(TForm)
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
  private
    { Private declarations }
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM330: TBM330;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM320;

procedure TBM330.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM330.btnFindClick(Sender: TObject);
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
  SQLText := 'select B.Name As BName, (Commit_Tmoney+SellOut_Tmoney+CashBuy_Tmoney) As Money, '
           + '  B.BizCode, R.Return_Flag, R.Reg_Date, R.Return_No, R.Memo '
           + 'From Return R, Biz B '
           + 'where R.BizCode = B.BizCode '
           + '  and R.BranchCode = ''' + MainForm.UserBranchCode + ''' '
           + '  and R.Reg_Date Between ''' + xFromDate + ''' and ''' + xToDate +''' '
           + '  and R.Decision_Flag = ''0'' ';
  if Length(edtFindBizName.Text) > 0 then begin
    SQLText := SQLText + ' and b.name like ''%' + edtFindBizName.Text + '%'' ';
  end;
  SQLText := SQLText + 'Order By BName, R.Reg_Date ';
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

procedure TBM330.btnModifyClick(Sender: TObject);
var
  ARow : integer;
  Allow : Boolean;
begin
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

procedure TBM330.btnConfirmClick(Sender: TObject);
var
  ARow : integer;
begin
  if Length(grdMain.Cells[0, grdMain.row]) = 0 then Exit;

  ARow := grdMain.Row;
  grdMain.SetFocus;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'update return set '
             + '  decision_flag = ''1'', '
             + '  decision_date = to_char(sysdate ,''YYYYMMDD''), '
             + '  emp_no = ''' + MainForm.UserCode + ''' '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and return_No = ''' + grdMain.Cells[5, ARow] + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;

    Application.MessageBox(Pchar( '등록일자 : ' + PChar(grdMain.Cells[2, ARow]) +#13+#13
                                + '매입처명 : ' + PChar(grdMain.Cells[1, ARow]) +#13+#13
                                + '반품금액 : ' + PChar(grdMain.Cells[3, ARow]) +#13+#13
                                + '반품구분 : ' + PChar(grdMain.Cells[4, ARow]) +#13+#13
                                + '반품서 확정이 정상적으로 등록되었습니다'), '확인', MB_OK);
    btnFind.OnClick(self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('반품서 확정이 실패하였습니다',ddcaution,mb_ok);
  end;
end;

procedure TBM330.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM330.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(5, 11);
  grdDetail.HideColumns(9, 31);

  MainPanel.Enabled := True;
  DetailPanel.Enabled := False;
end;

procedure TBM330.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
//  VK_F8 : btnRegistClick(Self);
  end;
end;

procedure TBM330.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM330.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol in [0, 2] ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 3) then HAlign := taRightJustify;
end;

procedure TBM330.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM330.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 5]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..8]) then HAlign := taRightJustify;
end;

procedure TBM330.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  GridClear(grdDetail);

  SQLText := 'Select G.Name As GName, P.Name As PName, G.Writer, RD.BuyDiv_Flag, '
           + '  RD.Buy_Rate, RD.Return_Ea, RD.Goods_Index, RD.Price, '
           + '  RD.Return_Cost, RD.GoodsCode '
           + 'From ReturnDe RD, Goods G, Pub P '
           + 'Where RD.BranchCode = ''' + MainForm.UserBranchCode + ''' '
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

procedure TBM330.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM330.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnConfirm, btnModify]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
