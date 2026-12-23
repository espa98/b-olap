unit uBM163;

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
  TBM163 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnRegist: TLMDButton;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    OrderPanel: TLMDSimplePanel;
    Label4: TLabel;
    btnCancel: TLMDButton;
    Label44: TLabel;
    Label45: TLabel;
    AppendPanel: TPanel;
    dtpFindOrderDate: TDateTimePicker;
    btnFindOrderGoods: TSpeedButton;
    OrderGoodsPanel: TLMDSimplePanel;
    Label65: TLabel;
    Label66: TLabel;
    Label67: TLabel;
    Label68: TLabel;
    Label69: TLabel;
    Label70: TLabel;
    Label71: TLabel;
    Label75: TLabel;
    edtAppendPubName: TEdit;
    edtAppendGoodsName: TEdit;
    Panel4: TPanel;
    btnOrderAppend: TButton;
    btnOrderAppendCancel: TButton;
    edtAppendQuty: TEdit;
    edtAppendPrice: TEdit;
    edtAppendOrderBranchCode: TEdit;
    cmbbxOrderBranch: TComboBox;
    Label6: TLabel;
    edtAppendBizName: TEdit;
    edtAppendBizCode: TEdit;
    lstbxAppendBiz: TListBox;
    grpbxKind1: TGroupBox;
    rbKind1: TRadioButton;
    rbKind2: TRadioButton;
    grdOrder: TAdvStringGrid;
    cmbbxOrderFlag: TComboBox;
    Label2: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnRegistClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure dtpFindOrderDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnOrderAppendCancelClick(Sender: TObject);
    procedure btnFindOrderGoodsClick(Sender: TObject);
    procedure lstbxAppendBizKeyPress(Sender: TObject; var Key: Char);
    procedure edtAppendBizNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtAppendBizNameChange(Sender: TObject);
    procedure edtAppendBizNameExit(Sender: TObject);
    procedure btnOrderAppendClick(Sender: TObject);
    procedure edtAppendPriceExit(Sender: TObject);
    procedure grdOrderButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdOrderGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure edtAppendQutyExit(Sender: TObject);
    procedure lstbxAppendBizDblClick(Sender: TObject);
    procedure edtAppendBizNameEnter(Sender: TObject);
  private
    { Private declarations }
    xInputKind, xBizSearchFlag : string;
    ArrayBizCode : array of string;
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM163: TBM163;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM163.btnCancelClick(Sender: TObject);
begin
  btnFind.OnClick(Self);
end;

procedure TBM163.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM163.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdOrder);
  try
    SQLText := 'select b.name as bizname, o.* '
             + 'from orders2 o, biz b '
             + 'where o.bizcode = b.bizcode '
             + '  and o.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and o.order_date = ''' + FormatDateTime('yyyymmdd',dtpFindOrderDate.Date) + ''' '
             + 'order by bizname, pubname, goodsname ';
    with dm1.OraQuery8, grdOrder do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
      end else begin
        RowCount := RecordCount+2;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('bizname').AsString;
          Cells[2, i] := FieldByName('bizcode').AsString;
          Cells[3, i] := FieldByName('pubname').AsString;
          Cells[4, i] := FieldByName('goodsname').AsString;
          Floats[5,i] := FieldByName('goods_price').AsFloat;
          Floats[6,i] := FieldByName('goods_ea').AsFloat;
          AddButton(7, i, 32, 19, '수정', hacenter, vacenter);
          AddButton(8, i, 32, 19, '취소', hacenter, vacenter);
          Cells[9, i] := FieldByName('order_branchcode').AsString;
          Cells[10,i] := FieldByName('order_date').AsString;
          Cells[11,i] := FieldByName('order_index').AsString;
          Cells[12,i] := FieldByName('orderstate_flag').AsString;
          Cells[13,i] := 'i';
          Cells[14,i] := FieldByName('order_flag').AsString;
          Next;
        end;
        EndUpdate;
      end;
    end;
    grdOrder.Row := 1;
    grdOrder.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM163.btnFindOrderGoodsClick(Sender: TObject);
var
  i : integer;
begin
  xInputKind := 'i';
  OrderGoodsPanel.Visible := True;
  OrderGoodsPanel.Top := 181;
  OrderGoodsPanel.Left := 236;

  rbKind1.Checked := True;
  rbKind2.Checked := False;
  edtAppendGoodsName.Clear;
  edtAppendPubName.Clear;
  edtAppendPrice.Clear;
  edtAppendQuty.Clear;
  cmbbxOrderFlag.ItemIndex := 0;
  edtAppendBizName.Clear;
  edtAppendBizCode.Clear;
  edtAppendOrderBranchCode.Clear;

  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOrderBranch.Clear;
    if RecordCount > 0 then begin
      for i := 0 to RecordCount-1 do begin
        cmbbxOrderBranch.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('branchcode').AsInteger));
        Next;
      end;
    end;
  end;
  cmbbxOrderBranch.ItemIndex := 0;

  edtAppendBizName.SetFocus;
end;

procedure TBM163.btnOrderAppendCancelClick(Sender: TObject);
begin
  OrderGoodsPanel.Visible := False;
end;

procedure TBM163.btnOrderAppendClick(Sender: TObject);
var
  ARow : integer;
begin
  with grdOrder do begin
    if xInputKind = 'i' then begin
      if (Cells[1, 1] = '') then begin
        RowCount := RowCount;
      end else begin
        RowCount := RowCount+1;
      end;
      ARow := RowCount-2;
    end else if xInputKind = 'm' then begin
      ARow := Row;
    end;
    BeginUpdate;
    Cells[0, ARow] := IntToStr(ARow);
    Cells[1, ARow] := edtAppendBizName.Text;
    Cells[2, ARow] := edtAppendBizCode.Text;
    Cells[3, ARow] := edtAppendPubName.Text;
    Cells[4, ARow] := edtAppendGoodsName.Text;
    Floats[5,ARow] := StrToFloat(Remove_Comma(edtAppendPrice.Text));
    Floats[6,ARow] := StrToFloat(Remove_Comma(edtAppendQuty.Text));
    AddButton(7, ARow, 32, 19, '수정', hacenter, vacenter);
    AddButton(8, ARow, 32, 19, '취소', hacenter, vacenter);
    Cells[9, ARow] := edtAppendOrderBranchCode.Text;
    Cells[10,ARow] := FormatDateTime('yyyymmdd', dtpFindOrderDate.Date);
    //--Cells[11,ARow] := IntToStr(ARow);
    //--Cells[12,ARow] := '1';
    //--Cells[13,ARow] := 'm';
    Cells[14,ARow] := IntToStr(cmbbxOrderFlag.ItemIndex+1);

    EndUpdate;
    Row := ARow;
    SetFocus;
  end;
  btnOrderAppendCancel.OnClick(Self);
end;

procedure TBM163.btnRegistClick(Sender: TObject);
var
  i : integer;
  xOrder_Index : string;
begin
  if Length(Trim(grdOrder.Cells[1, 1])) = 0 then Exit;

  dm1.OraSession1.StartTransaction;
  try
    with grdOrder do begin
      for i := 1 to RowCount-2 do begin
        if Cells[1, i] = '' then Continue;
        if Cells[13, i] = 'i' then begin
          SQLText := 'update orders2 set '
                   + '  bizcode = ''' + Cells[2, i] + ''', '
                   + '  goodsname = ''' + StringReplace(Cells[4, i], '''', '''''', [rfReplaceAll]) + ''', '
                   + '  pubname = ''' + StringReplace(Cells[3, i], '''', '''''', [rfReplaceAll]) + ''', '
                   + '  goods_ea = ' + Remove_Comma(Cells[6, i]) + ', '
                   + '  goods_price = ' + Remove_Comma(Cells[5, i]) + ', '
                   + '  emp_no = ''' + MainForm.UserCode + ''', '
                   + '  order_flag = ''' + Cells[14, i] + ''', '
                   + '  order_branchcode = ''' + Cells[9, i] + ''' '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and order_date = ''' + FormatDateTime('yyyymmdd', dtpFindOrderDate.Date) + ''' '
                   + '  and order_index = ' + Cells[11, i] + ' ';
        end else if Cells[13, i] = 'd' then begin
          SQLText := 'delete from orders2 '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and order_date = ''' + FormatDateTime('yyyymmdd', dtpFindOrderDate.Date) + ''' '
                   + '  and order_index = ' + Cells[11, i] + ' ';
        end else begin
          SQLText := 'select max(order_index) as mmax '
                   + 'from orders2 '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and order_date = ''' + FormatDateTime('yyyymmdd', dtpFindOrderDate.Date) + ''' ';
          with dm1.OraQuery8 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if Length(FieldByName('mmax').AsString) = 0 then begin
              xOrder_Index := '1';
            end else begin
              xOrder_Index := IntToStr(FieldByName('mmax').AsInteger + 1);
            end;
          end;

          SQLText := 'insert into orders2 (branchcode, order_date, order_index, bizcode, '
                   + '  goodsname, pubname, buydiv_flag, buy_rate, goods_ea, goods_price, '
                   + '  special_flag, order_flag, emp_no, order_branchcode, orderstate_flag, '
                   + '  instock_ea) '
                   + ' values ('
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', dtpFindOrderDate.Date) + ''', '
                   + '   ' + xOrder_Index + ', '
                   + ' ''' + Cells[2, i] + ''', '
                   + ' ''' + StringReplace(Cells[4, i], '''', '''''', [rfReplaceAll]) + ''', '
                   + ' ''' + StringReplace(Cells[3, i], '''', '''''', [rfReplaceAll]) + ''', '
                   + ' ''1'', '
                   + ' 70, '
                   + '   ' + Remove_Comma(Cells[6, i]) + ', '
                   + '   ' + Remove_Comma(Cells[5, i]) + ', '
                   + ' ''C''' + ', '
                   + ' ''' + Cells[14, i] + ''', '
                   + ' ''' + MainForm.UserCode + ''', '
                   + ' ''' + Cells[9, i] + ''', '
                   + ' ''1''' + ', '
                   + ' 0) ';
        end;
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('주문이 등록되었습니다', '확인', MB_OK);
    btnCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('주문 등록이 실패하였습니다', '확인', MB_OK);
  end;
end;

procedure TBM163.dtpFindOrderDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    xBizSearchFlag := 'N';
    if Sender = edtAppendBizName then lstbxAppendBiz.Visible := False;
    if Sender = cmbbxOrderBranch then
      edtAppendOrderBranchCode.Text := IntToStr(Integer(cmbbxOrderBranch.Items.Objects[cmbbxOrderBranch.ItemIndex]));
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM163.edtAppendBizNameChange(Sender: TObject);
var
  i : integer;
begin
  if not edtAppendBizName.Modified then Exit;

  if not lstbxAppendBiz.Visible then begin
    lstbxAppendBiz.Visible := True;
    lstbxAppendBiz.Left := edtAppendBizName.Left;
    lstbxAppendBiz.Top := edtAppendBizName.Top + edtAppendBizName.Height;
    lstbxAppendBiz.Height := 60;
    lstbxAppendBiz.Width := edtAppendBizName.Width;
  end;

  SQLText := 'select name, bizcode '
           + 'from biz '
           + 'where name like ''%' + edtAppendBizName.Text + '%'' '
           + '  and rownum < 11 '
           + 'order by name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxAppendBiz.Clear;
    SetLength(ArrayBizCode, RecordCount);
    i := 0;
    while not EOF do begin
      lstbxAppendBiz.Items.Add(fieldbyname('name').asstring);
      ArrayBizCode[i] := fieldbyname('bizcode').asstring;
      Inc(i);
      Next;
    end;
  end;
end;

procedure TBM163.edtAppendBizNameEnter(Sender: TObject);
begin
  xBizSearchFlag := 'Y';
  edtAppendBizName.Clear;
  edtAppendBizCode.Clear;
end;

procedure TBM163.edtAppendBizNameExit(Sender: TObject);
var
  i, n : integer;
begin
  if (not edtAppendBizName.Modified) or (xBizSearchFlag = 'Y') then Exit;

  SQLText := 'select bizcode, name from biz where name like ''' + edtAppendBizName.Text + '%'' ';
  with dm1.OraQuery7 do begin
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
          edtAppendBizName.Text := BizFind1.txtSelectName;
          edtAppendBizCode.Text := BizFind1.txtSelectCode;
        end else begin
          edtAppendBizName.Clear;
          edtAppendBizCode.Clear;
        end;
        BizFind1.Free;
      end;
    end;
  end;

  if edtAppendBizCode.Text = '' then begin
    edtAppendBizName.SetFocus;
    Exit;
  end;

  //--OrderBranch
  SQLText := 'select * from bizde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode = ''' + edtAppendBizCode.Text + ''' ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      for i := 0 to cmbbxOrderBranch.Items.Count-1 do begin
        if FieldByName('order_branch').AsString = IntToStr(Integer(cmbbxOrderBranch.Items.Objects[i])) then n := i;
      end;
      cmbbxOrderBranch.ItemIndex := n;
      edtAppendOrderBranchCode.Text := FieldByName('order_branch').AsString;
    end else begin
      cmbbxOrderBranch.ItemIndex := 0;
      edtAppendOrderBranchCode.Clear;
    end;
  end;

  SQLText := 'select * from bizde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode  = ''' + edtAppendBizCode.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      if FieldByName('bizstop_flag').AsString = '1' then begin
        if Application.MessageBox('선택하신 거래처는 거래정지 거래처입니다.'+#13+#13+'주문 거래처로 선택하시려면 확인을 누르십시요.', '확인', MB_OKCANCEL) = IDCANCEL then begin
          edtAppendBizName.SetFocus;
        end;
      end;
    end;
  end;
end;

procedure TBM163.edtAppendBizNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxAppendBiz.Visible = True then begin
                lstbxAppendBiz.ItemIndex := 0;
                lstbxAppendBiz.SetFocus;
              end;
  end;
end;

procedure TBM163.edtAppendPriceExit(Sender: TObject);
begin
  if Length(Trim(edtAppendPrice.Text)) = 0 then edtAppendPrice.Text := '0';
  edtAppendPrice.Text := Add_Comma(Remove_Comma(edtAppendPrice.Text));
end;

procedure TBM163.edtAppendQutyExit(Sender: TObject);
begin
  if Length(Trim(edtAppendQuty.Text)) = 0 then edtAppendQuty.Text := '1';
  edtAppendQuty.Text := Add_Comma(Remove_Comma(edtAppendQuty.Text));
end;

procedure TBM163.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM163.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (btnRegist.Tag = 0) then begin
    CanClose := True;
  end else if btnRegist.Tag = 1 then begin
    Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end;
end;

procedure TBM163.FormCreate(Sender: TObject);
begin
  grdOrder.HideColumns(9, 20);
end;

procedure TBM163.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F1 : btnFindOrderGoodsClick(Self);
    VK_F5 : btnFindClick(Self);
    VK_F8 : btnRegistClick(Self);
  end;
end;

procedure TBM163.FormShow(Sender: TObject);
begin
  dtpFindOrderDate.Date := Now();
  dtpFindOrderDate.SetFocus;
end;

procedure TBM163.grdOrderButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  i, n, iRow : integer;
begin
  grdOrder.Row := ARow;
  iRow := ARow;
  if (ARow > 0) and (ACol = 7) then begin
    xInputKind := 'm';
    OrderGoodsPanel.Visible := True;
    OrderGoodsPanel.Top := 181;
    OrderGoodsPanel.Left := 236;

    edtAppendBizName.Text := grdOrder.Cells[1, ARow];
    edtAppendBizCode.Text := grdOrder.Cells[2, ARow];
    edtAppendPubName.Text := grdOrder.Cells[3, ARow];
    edtAppendGoodsName.Text := grdOrder.Cells[4, ARow];
    edtAppendPrice.Text := Add_Comma(Remove_Comma(grdOrder.Cells[5, ARow]));
    edtAppendQuty.Text := Add_Comma(Remove_Comma(grdOrder.Cells[6, ARow]));
    cmbbxOrderFlag.ItemIndex := StrToInt(grdOrder.Cells[14, ARow])-1;

    edtAppendOrderBranchCode.Text := grdOrder.Cells[9, ARow];
    SQLText := 'select * from branch order by branchcode ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxOrderBranch.Clear;
      if RecordCount > 0 then begin
        for i := 0 to RecordCount-1 do begin
          cmbbxOrderBranch.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('branchcode').AsInteger));
          if FieldByName('branchcode').AsString = edtAppendOrderBranchCode.Text then n := i;
          Next;
        end;
      end;
    end;
    cmbbxOrderBranch.ItemIndex := n;

    edtAppendQuty.SetFocus;
  end;
  if (ARow > 0) and (ACol = 8) then begin
    xInputKind := 'd';

    if grdOrder.Cells[13, ARow] = 'i' then begin
      if Application.MessageBox('삭제 하시겠습니까?'+#13+#13+'삭제하시려면 확인버튼을 누르십시요','확인',MB_OKCANCEL) = IDCANCEL then
        Exit;
      grdOrder.BeginUpdate;
      grdOrder.Cells[13, ARow] := 'd';
      grdOrder.EndUpdate;
    end else if grdOrder.Cells[13, ARow] = 'd' then begin
      if Application.MessageBox('삭제를 취소하시겠습니까?'+#13+#13+'취소하시려면 확인버튼을 누르십시요','확인',MB_OKCANCEL) = IDCANCEL then
        Exit;
      grdOrder.BeginUpdate;
      grdOrder.Cells[13, ARow] := 'i';
      grdOrder.EndUpdate;
    end else begin
      with grdOrder do begin
        ClearRect(0, ARow, 20, ARow);
        if RowCount > 2 then RemoveRows(ARow, 1);
        if RowCount = 2 then begin
          RowCount := 3;
        end else begin
          AutoNumberCol(0);
        end;
      end;
    end;
  end;
end;

procedure TBM163.grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2, 7, 8]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 6]) then HAlign := taRightJustify;
end;

procedure TBM163.grdOrderGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  with grdOrder do begin
    if (ARow > 0) then begin
      if Cells[13, ARow] = 'd' then begin
        AFont.Color := clRed;
        AFont.Style := [fsStrikeOut];
      end else begin
        AFont.Color := clBlack;
        AFont.Style := [];
      end;
    end;
  end;
end;

procedure TBM163.lstbxAppendBizDblClick(Sender: TObject);
begin
  xBizSearchFlag := 'N';
  edtAppendBizName.Text := lstbxAppendBiz.Items.Strings[lstbxAppendBiz.ItemIndex];
  edtAppendBizCode.Text := ArrayBizCode[lstbxAppendBiz.ItemIndex];
  lstbxAppendBiz.Visible := False;
  edtAppendPubName.SetFocus;

  SQLText := 'select * from bizde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode  = ''' + edtAppendBizCode.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      if FieldByName('bizstop_flag').AsString = '1' then begin
        if Application.MessageBox('선택하신 거래처는 거래정지 거래처입니다.'+#13+#13+'주문 거래처로 선택하시려면 확인을 누르십시요.', '확인', MB_OKCANCEL) = IDCANCEL then begin
          edtAppendBizName.SetFocus;
        end;
      end;
    end;
  end;
end;

procedure TBM163.lstbxAppendBizKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxAppendBiz.OnDblClick(Self);
  end;
end;

procedure TBM163.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist]);
  if Self.Tag = 2 then grdOrder.ControlLook.NoDisabledButtonLook := False;
end;

end.
