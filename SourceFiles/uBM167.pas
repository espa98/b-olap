unit uBM167;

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
  TBM167 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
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
    OrderPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdOrder: TAdvStringGrid;
    Label44: TLabel;
    btnBizApploval: TLMDButton;
    btnAllApploval: TLMDButton;
    frxReport167: TfrxReport;
    StringDS167: TfrxUserDataSet;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailStockGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailHistoryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnAllApplovalClick(Sender: TObject);
    procedure btnBizApplovalClick(Sender: TObject);
    procedure frxReport167GetValue(const VarName: string; var Value: Variant);
  private
    { Private declarations }
    StringArray : array of array of string;
    SubQuty, TotQuty : Currency;
    xBranchName, xBranchCeo, xBranchBizno, xBranchAddr, xBranchTel, xBranchFax : string;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure OrderDataFetch(iRow: Integer);
    procedure ApprovalDecision(xBizCode: string);
    procedure ApprovalPrint(xBizCode: string);
  public
    { Public declarations }
  end;

var
  BM167: TBM167;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM162;

procedure TBM167.ApprovalDecision(xBizCode: string);
begin
  //--order : branchcode = order_branch
  SQLText := 'update orders set '
           + '  orderstate_flag = ''4'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag = ''3'' '
           + '   and orderstate_flag = ''3'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;

  //--order : branchcode <> order_branch
  SQLText := 'update orders set '
           + '  orderstate_flag = ''4'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag = ''3'' '
           + '   and orderstate_flag = ''3'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;

  //--order2 : branchcode = order_branch
  SQLText := 'update orders2 set '
           + '  orderstate_flag = ''4'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag = ''3'' '
           + '   and orderstate_flag = ''3'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;

  //--order2 : branchcode <> order_branch
  SQLText := 'update orders2 set '
           + '  orderstate_flag = ''4'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchCode <> ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag = ''3'' '
           + '   and orderstate_flag = ''3'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;
end;

procedure TBM167.ApprovalPrint(xBizCode: string);
var
  i, aIndex, iRow : integer;
begin
  SQLText := 'select * from Branch where BranchCode = ''' + MainForm.UserBranchCode + '''';
  with dm1.OraQuery1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      xBranchName := FieldByName('Name').AsString;
      xBranchCeo := FieldByName('Ceo').AsString;
      xBranchBizno := Copy(FieldByName('Biz_No').AsString,1,3) + '-'
                    + Copy(FieldByName('Biz_No').AsString,4,2) + '-'
                    + Copy(FieldByName('Biz_No').AsString,6,5);
      xBranchAddr := FieldByName('Addr').AsString;
      xBranchTel := FieldByName('Tel').AsString;
      xBranchFax := FieldByName('Fax').AsString;
    end else begin
      xBranchName := '';
      xBranchCeo := '';
      xBranchBizno := '';
      xBranchAddr := '';
      xBranchTel := '';
      xBranchFax := '';
    end;
  end;

  TotQuty := 0;
  SubQuty := 0;
  aIndex := 0;
  with grdOrder do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 7, iRow);
    for i := 1 to iRow do begin
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[21,i];
      StringArray[4, aIndex] := Cells[6, i];
      StringArray[5, aIndex] := '';  //--Cells[8, i];
      if Cells[5, i] = '위탁' then begin
        StringArray[6, aIndex] := '';
      end else begin
        StringArray[6, aIndex] := Cells[5, i];
      end;

      Inc(aIndex);
    end;
    StringDS167.RangeEnd := reCount;
    StringDS167.RangeEndCount := iRow;
    //--frxReport167.ShowReport;
    frxReport167.PrepareReport();
    frxReport167.Print;
    StringArray := Nil;
  end;
end;

procedure TBM167.btnAllApplovalClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  if Length(grdMain.Cells[1, 1]) = 0 then begin
    Application.MessageBox('매입처가 존재하지 않습니다', '확인', MB_OK);
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  dm1.OraSession1.StartTransaction;
  try
    for i := 1 to grdMain.RowCount-1 do begin
      grdMain.Row := i;
      grdMain.GetCheckBoxState(3, i, Allow);
      if Allow = False then begin
        ApprovalPrint(grdMain.Cells[1, i]);
        ApprovalDecision(grdMain.Cells[1, i]);
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('전체 확정이 완료되었습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.RollBack;
    Application.MessageBox('전체 확정이 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;

  btnFind.OnClick(Self);
end;

procedure TBM167.btnBizApplovalClick(Sender: TObject);
begin
  if Length(grdMain.Cells[1, grdMain.Row]) = 0 then begin
    Application.MessageBox('매입처가 존재하지 않습니다', '확인', MB_OK);
    Exit;
  end;

  dm1.OraSession1.StartTransaction;
  try
    ApprovalPrint(grdMain.Cells[1, grdMain.Row]);
    ApprovalDecision(grdMain.Cells[1, grdMain.Row]);
    dm1.OraSession1.Commit;
    Application.MessageBox('매입처별 확정이 완료되었습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.RollBack;
    Application.MessageBox('매입처별 확정이 실패하였습니다.', '확인', MB_OK);
  end;
  btnFind.OnClick(Self);
end;

procedure TBM167.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM167.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  GridClear(grdOrder);
  SQLText := 'select b.bizcode, b.name, sum(o.order_kind) as order_kind, '
           + '  nvl(bd.tel1, '''') as biztel, nvl(bd.fax, '''') as bizfax '
           + 'from (select bizcode, 0 as order_kind '
           + '      from orders '
           + '      where orderstate_flag = ''3''  '
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and order_branchCode = ''' + MainForm.UserBranchCode + ''' '
           + '     union all '
           + '      select bizcode, 1 as order_kind '
           + '      from orders '
           + '      where orderstate_flag = ''3''  '
           + '        and branchCode <> ''' + MainForm.UserBranchCode + ''' '
           + '        and order_branchCode = ''' + MainForm.UserBranchCode + ''' '
           + '     union all '
           + '      select bizcode, 0 as order_kind '
           + '      from orders2 '
           + '      where orderstate_flag = ''3''  '
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and order_branchCode = ''' + MainForm.UserBranchCode + ''' '
           + '     union all '
           + '      select bizcode, 1 as order_kind '
           + '      from orders2 '
           + '      where orderstate_flag = ''3''  '
           + '        and branchCode <> ''' + MainForm.UserBranchCode + ''' '
           + '        and order_branchCode = ''' + MainForm.UserBranchCode + ''' '
           + '      ) o, biz b, (select * from bizde where branchcode = ''' + MainForm.UserBranchCode + ''') bd '
           + 'where o.bizcode = b.bizcode '
           + '  and o.bizcode = bd.bizcode(+) '
           + 'group by b.bizcode, b.name, bd.tel1, bd.fax '
           + 'order by b.name ';
  try
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('검색조건에 맞는 매입처가 존재하지 않습니다',ddcaution,mb_ok);
        Exit;
      end;
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('bizcode').asstring;
        if FieldByName('order_kind').asinteger > 0 then begin
          Cells[2, i] := FieldByName('name').asstring + ' (일원화)';
        end else begin
          Cells[2, i] := FieldByName('name').asstring;
        end;
        AddCheckBox(3, i, False, False);
        Cells[4, i] := FieldByName('biztel').asstring;
        Cells[5, i] := FieldByName('bizfax').asstring;
        Next;
      end;
      EndUpdate;
      Row := 1;
      grdMain.OnRowChanging(Sender, 0, 1, Allow);
      SetFocus;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM167.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM167.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(4, 20);
  grdOrder.HideColumns(10, 30);
end;

procedure TBM167.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM167.FormShow(Sender: TObject);
begin
  btnFind.SetFocus;
end;

procedure TBM167.frxReport167GetValue(const VarName: string;
  var Value: Variant);
begin
  if CompareText(VarName, 'branchname') = 0 then Value := xBranchName;
  if CompareText(VarName, 'branchceo') = 0 then Value := xBranchCeo;
  if CompareText(VarName, 'branchbizno') = 0 then Value := xBranchBizno;
  if CompareText(VarName, 'branchaddr') = 0 then Value := xBranchAddr;
  if CompareText(VarName, 'branchtel') = 0 then Value := xBranchTel;
  if CompareText(VarName, 'branchfax') = 0 then Value := xBranchFax;

  if CompareText(VarName, 'orderdate') = 0 then Value := '주문일자 : ' + HFormatDate(Now());
  if CompareText(VarName, 'bizname') = 0 then Value := grdMain.Cells[2, grdMain.Row];
  if CompareText(VarName, 'biztel') = 0 then Value := '전화번호 : ' + grdMain.Cells[4, grdMain.Row];
  if CompareText(VarName, 'bizfax') = 0 then Value := '팩스번호 : ' + grdMain.Cells[5, grdMain.Row];

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS167.RecNo];
  if CompareText(VarName, 'name') = 0 then Value := StringArray[1][StringDS167.RecNo];
  if CompareText(VarName, 'pub') = 0 then Value := StringArray[2][StringDS167.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := Add_Comma(StringArray[3][StringDS167.RecNo]);
  if CompareText(VarName, 'ea') = 0 then begin
    Value := StringArray[4][StringDS167.RecNo];
    SubQuty := SubQuty + StrToFloat(Remove_Comma(StringArray[4][StringDS167.RecNo]));
    TotQuty := TotQuty + StrToFloat(Remove_Comma(StringArray[4][StringDS167.RecNo]));
  end;
  if CompareText(VarName, 'remark') = 0 then Value := StringArray[5][StringDS167.RecNo];
  if CompareText(VarName, 'kind') = 0 then Value := StringArray[6][StringDS167.RecNo];

  if CompareText(VarName, 'qutysum') = 0 then begin
    Value := Add_Comma(FloatToStr(SubQuty));
    SubQuty := 0;
  end;
  if CompareText(VarName, 'qutytot') = 0 then Value := Add_Comma(FloatToStr(TotQuty));
end;

procedure TBM167.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM167.grdDetailHistoryGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..7]) then HAlign := taCenter;
end;

procedure TBM167.grdDetailStockGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then HAlign := taLeftJustify;
  if (ARow > 0) and (ACol in [1..6]) then HAlign := taCenter;
end;

procedure TBM167.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 3]) then HAlign := taCenter;
end;

procedure TBM167.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  OrderDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM167.grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 5, 8]) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 6) then HAlign := taRightJustify;
end;

procedure TBM167.OrderDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  GridClear(grdOrder);
  SQLText := 'select gname, pname, writer, special_flag, buydiv_flag, goods_ea, order_date, buy_rate, '
           + '  goods_price, ename, order_flag, order_kind, order_flag, branchcode, order_branchcode, order_index '
           + 'from (select g.name as gname, p.name as pname, g.writer, o.special_flag, o.buydiv_flag, o.goods_ea, '
           + '        nvl(g.price, 0) as goods_price, to_date(o.order_date,''yyyy-mm-dd'') as order_date, '
           + '        o.buy_rate, e.name as ename, 0 as order_kind, o.order_flag, o.branchcode, o.order_branchcode, 0 as order_index '
           + '      from orders o, goods g, pub p, employeemanage e '
           + '      where o.orderstate_flag = ''3'' '
           + '        and o.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and g.pubcode = p.pubcode '
           + '        and o.goodscode = g.goodscode '
           + '        and o.emp_no = e.emp_no '
           + '        and o.bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
           + '     union all '
           + '      select g.name as gname, p.name as pname, g.writer, o.special_flag, o.buydiv_flag, o.goods_ea, '
           + '        nvl(g.price, 0) as goods_price, to_date(o.order_date,''yyyy-mm-dd'') as order_date, '
           + '        o.buy_rate, e.name as ename, 0 as order_kind, o.order_flag, o.branchcode, o.order_branchcode, 0 as order_index '
           + '      from orders o, goods g, pub p, employeemanage e '
           + '      where o.orderstate_flag = ''3'' '
           + '        and o.branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and g.pubcode = p.pubcode '
           + '        and o.goodscode = g.goodscode '
           + '        and o.emp_no = e.emp_no '
           + '        and o.bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
           + '     union all '
           + '      select o.goodsname as gname, o.pubname as pname, '''' as writer, o.special_flag, '
           + '        o.buydiv_flag, o.goods_ea, goods_price, to_date(o.order_date,''yyyy-mm-dd'') as order_date, '
           + '        o.buy_rate, e.name as ename, 2 as order_kind, o.order_flag, o.branchcode, o.order_branchcode, order_index '
           + '      from orders2 o, employeemanage e '
           + '      where o.orderstate_flag = ''3'' '
           + '        and o.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and o.emp_no = e.emp_no '
           + '        and o.bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
           + '     union all '
           + '      select o.goodsname as gname, o.pubname as pname, '''' as writer, o.special_flag, '
           + '        o.buydiv_flag, o.goods_ea, goods_price, to_date(o.order_date,''yyyy-mm-dd'') as order_date, '
           + '        o.buy_rate, e.name as ename, 2 as order_kind, o.order_flag, o.branchcode, o.order_branchcode, order_index '
           + '      from orders2 o, employeemanage e '
           + '      where o.orderstate_flag = ''3'' '
           + '        and o.branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and o.emp_no = e.emp_no '
           + '        and o.bizcode = ''' + grdMain.Cells[1, iRow] + ''') '
           + 'order by gname, pname, special_flag, buydiv_flag, order_index ';
  with dm1.OraQuery9, grdOrder do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 3;
      Exit;
    end;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := inttostr(i);
      Cells[1, i] := fieldbyname('gname').asstring;
      Cells[2, i] := fieldbyname('pname').asstring;
      Cells[3, i] := fieldbyname('writer').asstring;
      if fieldbyname('order_kind').asstring = '1' then begin
        Cells[4, i] := '고객';
      end else if fieldbyname('order_kind').asstring = '2' then begin
        Cells[4, i] := '총판'
      end else begin
        Cells[4, i] := '일반';
      end;
      Case fieldbyname('buydiv_flag').asinteger of
        1 : Cells[5, i] := '위탁';
        3 : Cells[5, i] := '현매';
      end;
      Floats[6, i] := fieldbyname('goods_ea').ascurrency;
      Cells[7,  i] := fieldbyname('ename').asstring;
      if fieldbyname('branchcode').AsString <> MainForm.UserBranchCode then begin
        if fieldbyname('branchcode').AsString = '201' then Cells[8, i] := '노원1';
        if fieldbyname('branchcode').AsString = '202' then Cells[8, i] := '연신';
        if fieldbyname('branchcode').AsString = '203' then Cells[8, i] := '노원2';
        if fieldbyname('branchcode').AsString = '205' then Cells[8, i] := '연신2';
        if fieldbyname('branchcode').AsString = '206' then Cells[8, i] := '중계';
        if fieldbyname('branchcode').AsString = '207' then Cells[8, i] := '중계2';
        if fieldbyname('branchcode').AsString = '208' then Cells[8, i] := '5매장';
        if fieldbyname('branchcode').AsString = '209' then Cells[8, i] := '5매장2';
        if fieldbyname('branchcode').AsString = '210' then Cells[8, i] := '신촌';
      end else begin
        Cells[8, i] := '';
      end;

      //--Cells[10, i] := fieldbyname('goodscode').asstring;
      Cells[11, i] := fieldbyname('special_flag').asstring;
      Cells[12, i] := fieldbyname('buydiv_flag').asstring;
      Floats[13,i] := fieldbyname('goods_ea').ascurrency;
      Cells[14, i] := fieldbyname('order_date').asstring;
      Cells[15, i] := fieldbyname('buy_rate').asstring;
      Cells[16, i] := fieldbyname('order_kind').asstring;
      Cells[17, i] := fieldbyname('order_flag').asstring;
      Cells[18, i] := fieldbyname('branchcode').asstring;
      Cells[19, i] := fieldbyname('order_branchcode').asstring;
      Cells[20, i] := fieldbyname('order_index').asstring;
      Cells[21, i] := fieldbyname('goods_price').asstring;
      Next;
    end;
    EndUpdate;
    Cells[1,  RowCount-1] := '     합     계';
    Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
    FloatingFooter.Invalidate;
  end;
end;

procedure TBM167.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
