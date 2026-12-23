unit uBM164;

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
  TBM164 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnRegist: TLMDButton;
    btnOrdeBiz: TLMDButton;
    btnOrderSend: TLMDButton;
    btnClose: TLMDButton;
    Label1: TLabel;
    grdOrder: TAdvStringGrid;
    Label2: TLabel;
    btnFind: TLMDButton;
    PopupMenu1: TPopupMenu;
    mnuOrderBranchAppend: TMenuItem;
    OrderSendChangePanel: TLMDSimplePanel;
    Label22: TLabel;
    lblManage11Label: TLabel;
    Label25: TLabel;
    Panel3: TPanel;
    btnOrderSendChange: TButton;
    btnOrderSendChangeCancel: TButton;
    Label37: TLabel;
    OrderBizChangePanel: TLMDSimplePanel;
    Label53: TLabel;
    Label77: TLabel;
    Label55: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    Panel2: TPanel;
    btnOrderBizChange: TButton;
    btnOrderBizChangeCancel: TButton;
    edtOrderBizNameChange: TEdit;
    edtOrderBizCodeChange: TEdit;
    lstbxOrderBizChange: TListBox;
    Label54: TLabel;
    btnOrderAppend: TLMDButton;
    btnOrderRemove: TLMDButton;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    Label4: TLabel;
    Label6: TLabel;
    GroupBox3: TGroupBox;
    rbSelectAll: TRadioButton;
    rbSelectCurrent: TRadioButton;
    GroupBox4: TGroupBox;
    rbSelectFaxServer: TRadioButton;
    rbSelectEMail: TRadioButton;
    rbSelectFax: TRadioButton;
    rbSelectTel: TRadioButton;
    GroupBox5: TGroupBox;
    rbSelectAllBiz: TRadioButton;
    rbSelectCurrentBiz: TRadioButton;
    Label7: TLabel;
    OrderBranchPanel: TLMDSimplePanel;
    Label65: TLabel;
    Label66: TLabel;
    Label67: TLabel;
    Label68: TLabel;
    Label69: TLabel;
    Label70: TLabel;
    Label71: TLabel;
    Label74: TLabel;
    Label75: TLabel;
    edtOrderBranchPubName: TEdit;
    edtOrderBranchGoodsName: TEdit;
    Panel4: TPanel;
    btnOrderBranchAppend: TButton;
    btnOrderBranchAppendCancel: TButton;
    edtOrderBranchQuty: TEdit;
    edtOrderBranchWriter: TEdit;
    edtOrderBranchPrice: TEdit;
    edtOrderBranchBranchcode: TEdit;
    edtOrderBranchGoodsCode: TEdit;
    grdOrderBranchStock: TAdvStringGrid;
    cmbbxOrderBranch: TComboBox;
    Label52: TLabel;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label33: TLabel;
    combxOncate1: TComboBox;
    combxOncate2: TComboBox;
    Label8: TLabel;
    btnOrdersDelete: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edtOrderBizNameChangeExit(Sender: TObject);
    procedure combxOncate1Change(Sender: TObject);
    procedure grdOrderCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure btnOrderAppendClick(Sender: TObject);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdMainKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdOrderCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdOrderGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdOrderGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure btnOrderRemoveClick(Sender: TObject);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdOrderButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnRegistClick(Sender: TObject);
    procedure btnOrderSendChangeCancelClick(Sender: TObject);
    procedure btnOrderSendClick(Sender: TObject);
    procedure btnOrderSendChangeClick(Sender: TObject);
    procedure btnOrdeBizClick(Sender: TObject);
    procedure btnOrderBizChangeCancelClick(Sender: TObject);
    procedure lstbxOrderBizChangeKeyPress(Sender: TObject; var Key: Char);
    procedure edtOrderBizNameChangeChange(Sender: TObject);
    procedure edtOrderBizNameChangeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnOrderBizChangeClick(Sender: TObject);
    procedure btnDetail1CloseClick(Sender: TObject);
    procedure grdDetailStockGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailHistoryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure mnuOrderBranchAppendClick(Sender: TObject);
    procedure btnOrderBranchAppendCancelClick(Sender: TObject);
    procedure grdOrderBranchStockGetAlignment(Sender: TObject; ARow,
      ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure cmbbxOrderBranchExit(Sender: TObject);
    procedure edtOrderBranchQutyExit(Sender: TObject);
    procedure btnOrderBranchAppendClick(Sender: TObject);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnOrdersDeleteClick(Sender: TObject);
    procedure edtOrderBizNameChangeKeyPress(Sender: TObject; var Key: Char);
    procedure lstbxOrderBizChangeDblClick(Sender: TObject);
    procedure edtOrderBizNameChangeEnter(Sender: TObject);
  private
    { Private declarations }
    xBizSearchFlag : string;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure OncateChange(xKind: String);
  public
    { Public declarations }
  end;

var
  BM164: TBM164;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1, uGoodsDetail;

procedure TBM164.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM164.btnDetail1CloseClick(Sender: TObject);
begin
  MainPanel.Enabled := True;
  BottomPanel.Enabled := True;
  grdMain.SetFocus;
end;

procedure TBM164.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  GridClear(grdMain);
  SQLText := 'select to_date(o.order_date,''yyyy-mm-dd'') as order_date, g.name as goodsname, g.writer, '
           + '  p.name as pubname, b.name as bizname, o.buy_rate, g.price, o.order_flag, '
           + '  o.special_flag, o.buydiv_flag, o.goods_ea, o.inStock_ea, o.bizcode, o.goodscode '
           + 'from orders o, goods g, pub p, biz b '
           + 'where o.goodscode = g.goodscode '
           + '  and o.bizcode = b.bizcode '
           + '  and o.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and g.pubcode = p.pubcode '
           + '  and o.order_date Between ''' + FormatDateTime('YYYYMMDD',dtpFromDate.Date) + ''' and ''' + FormatDateTime('YYYYMMDD',dtpToDate.Date)+''' '
           + '  and o.orderstate_flag = ''4'' '
           + '  and g.oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' ';
  if combxOncate2.ItemIndex <> 0 then begin
    SQLText := SQLText
        + '   and g.oncate2_code = ' + IntToStr(Integer(combxOncate2.Items.Objects[combxOncate2.ItemIndex])) + ' ';
  end;
  SQLText := SQLText + 'order by pubname, goodsname, bizname, o.special_flag, o.buydiv_flag ';
  try
    Screen.Cursor := crSQLWait ;
    with dm1.OraQuery1, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if recordcount = 0 then begin
        Application.MessageBox('검색조건에 맞는 주문서가 존재하지 않습니다',ddcaution,mb_ok);
        dtpFromDate.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount+1;
      end;
      BeginUpdate;
      for i := 1 to recordcount do begin
        Cells[0, i] := inttostr(i);
        Cells[1, i] := FieldByName('pubname').AsString;
        Cells[2, i] := FieldByName('goodsname').AsString;
        Cells[3, i] := FieldByName('writer').AsString;
        Floats[4,i] := FieldByName('price').Ascurrency;
        Cells[5, i] := FieldByName('order_date').AsString;
        Case FieldByName('order_flag').AsInteger of
          1 : Cells[6, i] := 'FaxServer';
          2 : Cells[6, i] := 'E-Mail';
          3 : Cells[6, i] := 'Fax';
          4 : Cells[6, i] := 'Fax';
        end;
        Cells[7, i] := FieldByName('bizname').AsString;
        Case FieldByName('buydiv_flag').AsInteger of
          1 : Cells[8, i] := '위탁';
          2 : Cells[8, i] := '매절';
          3 : Cells[8, i] := '현매';
        end;
        Floats[9, i] := FieldByName('buy_rate').Ascurrency;
        Floats[10,i] := FieldByName('goods_ea').Ascurrency;
        Floats[11,i] := FieldByName('instock_ea').Ascurrency;

        SQLText := 'select bd.buy_no, bd.buy_ea from buyde bd, buy b '
                 + 'where bd.branchcode = b.branchcode '
                 + '  and bd.buy_no = b.buy_no '
                 + '  and b.branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and b.bizcode = ''' + FieldByName('bizcode').AsString + ''' '
                 + '  and bd.goodscode = ''' + FieldByName('goodscode').AsString + ''' '
                 + 'order by buy_no desc ';
        with dm1.OraQuery7 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if recordcount > 0 then begin
            First;
            Floats[11,i] := FieldByName('buy_ea').Ascurrency;
          end;
        end;

        Floats[12,i] := Floats[10, i] - Floats[11, i];
        if Floats[12,i] < 1 then Floats[12,i] := 0;

        AddButton(13, i, 32, 19, '...', haCenter, vaCenter);

        Cells[15, i] := FieldByName('bizcode').AsString;
        Cells[16, i] := FieldByName('special_flag').AsString;
        Cells[17, i] := FieldByName('buydiv_flag').AsString;
        Cells[18, i] := FieldByName('goodscode').AsString;
        Cells[19, i] := FieldByName('order_flag').AsString;
        Next;
      end;
      EndUpdate;
    end;
    grdMain.Row := 1;
    grdMain.SetFocus;
    grdMain.SelectRange(12, 12, 1, 1);
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM164.btnOrdeBizClick(Sender: TObject);
begin
  with OrderBizChangePanel do begin
    if (grdOrder.Row > 0) and (grdOrder.Row < grdOrder.RowCount) then begin
      MainPanel.Enabled := False;
      OrderBizChangePanel.Visible := True;
      OrderBizChangePanel.Top := 170;
      OrderBizChangePanel.Left := 290;
      rbSelectAllBiz.Checked := False;
      rbSelectCurrentBiz.Checked := True;
      edtOrderBizNameChange.Clear;
      edtOrderBizCodeChange.Clear;
      edtOrderBizNameChange.SetFocus;
    end;
  end;
end;

procedure TBM164.btnOrderAppendClick(Sender: TObject);
var
  i : integer;
begin
  with grdMain do begin
    if Length(Cells[0, Row]) = 0 then Exit;

    if Floats[12, Row] = 0 then begin
      Application.MessageBox('주문수량을 정확하게 입력하여 주십시요', '확인', MB_OK);
      grdMain.SetFocus;
      Exit;
    end;

    for i := 1 to grdOrder.RowCount do begin
      if (grdOrder.Cells[16,i] = Cells[16, Row]) and
         (grdOrder.Cells[17,i] = Cells[17, Row]) and
         (grdOrder.Cells[18,i] = Cells[18, Row]) then begin
        Application.MessageBox('주문 도서가 중복되었습니다.', '확인', MB_OK);
        grdMain.SetFocus;
        Exit;
      end;
    end;

    if (grdOrder.RowCount = 2) and (grdOrder.Cells[0,1] = '') then begin
    end else begin
      grdOrder.RowCount := grdOrder.RowCount+1;
      grdOrder.FixedRows := 1;
    end;

    grdOrder.Cells[0,grdOrder.RowCount-1] := inttostr(grdOrder.rowcount-1) ;
    grdOrder.Cells[1,grdOrder.RowCount-1] := Cells[1,row];
    grdOrder.Cells[2,grdOrder.RowCount-1] := Cells[2,row];
    grdOrder.Cells[3,grdOrder.RowCount-1] := Cells[3,row];
    grdOrder.Floats[4,grdOrder.RowCount-1] := Floats[4,row];
    grdOrder.Cells[5,grdOrder.RowCount-1] := Cells[6,row];
    grdOrder.Cells[6,grdOrder.RowCount-1] := Cells[7,row];
    grdOrder.Cells[7,grdOrder.RowCount-1] := Cells[8,row];
    grdOrder.Cells[8,grdOrder.RowCount-1] := Cells[9,row];
    grdOrder.Floats[9,grdOrder.RowCount-1] := Floats[12,row];
    grdOrder.AddButton(10, grdOrder.RowCount-1, 32, 19, '취소', haCenter, vaCenter);

    grdOrder.Cells[15,grdOrder.RowCount-1] := Cells[15,row] ;
    grdOrder.Cells[16,grdOrder.RowCount-1] := Cells[16,row] ;
    grdOrder.Cells[17,grdOrder.RowCount-1] := Cells[17,row] ;
    grdOrder.Cells[18,grdOrder.RowCount-1] := Cells[18,row] ;
    grdOrder.Cells[19,grdOrder.RowCount-1] := Cells[19,row] ;
  end;
  grdOrder.Row := grdOrder.RowCount-1 ;
  grdMain.SetFocus;
end;

procedure TBM164.btnOrderBizChangeCancelClick(Sender: TObject);
begin
  OrderBizChangePanel.Visible := False;
  MainPanel.Enabled := True;
  grdOrder.SetFocus;
end;

procedure TBM164.btnOrderBizChangeClick(Sender: TObject);
var
  i, xBuyRate : integer;
begin
  SQLText := 'select * from bizde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode = ''' + Trim(edtOrderBizCodeChange.Text) + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      xBuyRate := FieldByName('buy_rate').AsInteger;
    end else begin
      xBuyRate := 75;
    end;
  end;

  if rbSelectAllBiz.Checked then begin
    grdOrder.BeginUpdate;
    for i := 1 to grdOrder.RowCount-1 do begin
      grdOrder.Cells[6, i] := edtOrderBizNameChange.Text;
      grdOrder.Cells[15,i] := edtOrderBizCodeChange.Text;
      grdOrder.Cells[8, i] := IntToStr(xBuyRate);
    end;
    grdOrder.EndUpdate;
  end else if rbSelectCurrentBiz.Checked then begin
    grdOrder.BeginUpdate;
    for i := 1 to grdOrder.RowCount-1 do begin
      if grdOrder.RowSelect[i] then begin
        grdOrder.Cells[6, i] := edtOrderBizNameChange.Text;
        grdOrder.Cells[15,i] := edtOrderBizCodeChange.Text;
        grdOrder.Cells[8, i] := IntToStr(xBuyRate);
      end;
    end;
    grdOrder.EndUpdate;
  end;
  btnOrderBizChangeCancel.OnClick(Self);
end;

procedure TBM164.btnOrderBranchAppendCancelClick(Sender: TObject);
begin
  OrderBranchPanel.Visible := False;
  MainPanel.Enabled := True;
end;

procedure TBM164.btnOrderBranchAppendClick(Sender: TObject);
begin
  if cmbbxOrderBranch.ItemIndex = -1 then begin
    Application.MessageBox('의뢰할 지점을 선택해 주세요.', '확인', MB_OK);
    cmbbxOrderBranch.SetFocus;
    Exit;
  end;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'select * from request '
             + 'where req_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
             + '  and goodscode = ''' + edtOrderBranchGoodsCode.Text + ''' '
             + '  and special_flag = ''0'' '
             + '  and f_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and t_branchcode = ''' + edtOrderBranchBranchcode.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        SQLText := 'insert into request(req_date, goodscode, special_flag, '
                 + ' f_branchcode, t_branchcode, req_ea, emp_no, req_yn) '
                 + ' values('
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + ' ''' + edtOrderBranchGoodsCode.Text + ''', '
                 + ' ''0'', '
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + edtOrderBranchBranchcode.Text + ''', '
                 + ' '   + Remove_Comma(edtOrderBranchQuty.Text) + ', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''2'')';
      end else begin
        SQLText := 'update request set '
                 + '  req_ea = req_ea + ' + Remove_Comma(edtOrderBranchQuty.Text) + ' '
                 + 'where req_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
                 + '  and goodscode = ''' + edtOrderBranchGoodsCode.Text + ''' '
                 + '  and special_flag = ''0'' '
                 + '  and f_branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and t_branchcode = ''' + edtOrderBranchBranchcode.Text + ''' ';
      end;
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;

    dm1.OraSession1.Commit;
    Application.MessageBox('의뢰한 도서가 요청 되었습니다.', ddconfirm, mb_ok);
    btnOrderBranchAppendCancel.OnClick(Self);
  except
    dm1.OraSession1.RollBack;
    Application.MessageBox('의뢰한 도서가 요청 되지않았습니다.', ddcaution, mb_ok);
  end;
end;

procedure TBM164.btnOrderRemoveClick(Sender: TObject);
var
  i : integer;
begin
  grdOrder.SelectRows(grdOrder.Row, 1);
  with grdOrder do begin
    if Trim(SelectedText()) <> '' then begin
      ClearRows(Row, 1);
      if RowCount > 2 then begin
        RemoveSelectedRows;
        AutoNumberCol(0);
      end;
    end;
  end;
  grdOrder.SetFocus;
end;

procedure TBM164.btnOrdersDeleteClick(Sender: TObject);
var
  xDate : string;
begin
  if Application.MessageBox('등록된 주문 목록에 대하여 '+#13+#13+'삭제를 하시겠습니까?', '확인', MB_OKCANCEL) = IDCANCEL then Exit;

  xDate := FormatDateTime('yyyymmdd', Now()-7);

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'delete from orders '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_date < ''' + xDate + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'delete from orders2 '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_date < ''' + xDate + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'delete from client_orderde '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_date < ''' + xDate + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'delete from client_order '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_date < ''' + xDate + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('주문이 삭제 되었습니다','확인',mb_ok);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('주문 삭제를 실패하였습니다','확인',mb_ok);
  end;
end;

procedure TBM164.btnOrderSendClick(Sender: TObject);
begin
  with OrderSendChangePanel do begin
    if (grdOrder.Row > 0) and (grdOrder.Row < grdOrder.RowCount) then begin
      MainPanel.Enabled := False;
      OrderSendChangePanel.Visible := True;
      OrderSendChangePanel.Top := 170;
      OrderSendChangePanel.Left := 288;
      rbSelectAll.Checked := False;
      rbSelectCurrent.Checked := True;
      if grdOrder.Cells[19, grdOrder.Row] = '1' then rbSelectFaxServer.Checked := True;
      if grdOrder.Cells[19, grdOrder.Row] = '2' then rbSelectEMail.Checked := True;
      if grdOrder.Cells[19, grdOrder.Row] = '3' then rbSelectFax.Checked := True;
      if grdOrder.Cells[19, grdOrder.Row] = '4' then rbSelectTel.Checked := True;
      btnOrderSendChange.SetFocus;
    end;
  end;
end;

procedure TBM164.btnOrderSendChangeCancelClick(Sender: TObject);
begin
  OrderSendChangePanel.Visible := False;
  MainPanel.Enabled := True;
  grdOrder.SetFocus;
end;

procedure TBM164.btnOrderSendChangeClick(Sender: TObject);
var
  i : integer;
  xKindFlag, xKindName : string;
begin
  if rbSelectFaxServer.Checked then begin
    xKindFlag := '1';
    xKindName := 'FaxServer';
  end;
  if rbSelectEMail.Checked then begin
    xKindFlag := '2';
    xKindName := 'E-Mail';
  end;
  if rbSelectFax.Checked then begin
    xKindFlag := '3';
    xKindName := 'Fax';
  end;
  if rbSelectTel.Checked then begin
    xKindFlag := '4';
    xKindName := 'Tel';
  end;

  if rbSelectAll.Checked then begin
    grdOrder.BeginUpdate;
    for i := 1 to grdOrder.RowCount-1 do begin
      grdOrder.Cells[5, i] := xKindName;
      grdOrder.Cells[19,i] := xKindFlag;
    end;
    grdOrder.EndUpdate;
  end else if rbSelectCurrent.Checked then begin
    grdOrder.BeginUpdate;
    for i := 2 to grdOrder.RowCount-1 do begin
      if grdOrder.RowSelect[i] then begin
        grdOrder.Cells[5, i] := xKindName;
        grdOrder.Cells[19,i] := xKindFlag;
      end;
    end;
    grdOrder.EndUpdate;
  end;
  btnOrderSendChangeCancel.OnClick(Self);
end;

procedure TBM164.btnRegistClick(Sender: TObject);
var
  i : integer;
  xOrderBranchCode : String;
begin
  with grdOrder do begin
    for i := 1 to RowCount-1 do begin
      if Cells[15, i] = '' then begin
        Application.MessageBox('매입처가 선택이 안된것이 존재합니다',ddcaution,mb_ok);
        SelectRange(6, 6, Row, Row);
        Exit;
      end;
    end;
  end;

  dm1.OraSession1.StartTransaction;
  try
    with grdOrder do begin

      for i := 1 to RowCount-1 do begin

        SQLText := 'select * from bizde '
                 + 'where BranchCode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and bizcode = ''' + Cells[15, i] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            xOrderBranchCode := fieldbyname('order_branch').asstring;
          end else begin
            xOrderBranchCode := MainForm.UserBranchCode;
          end;
        end;

        SQLText := 'select goodscode from Orders '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and special_flag = ''' + Cells[16, i] + ''' '
                 + '  and buydiv_flag = ''1'' '
                 + '  and goodscode = ''' + Cells[18, i] + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 0 then begin
            SQLText := 'insert into Orders (branchcode, bizcode, order_date, goodscode, '
                     + '  buydiv_flag, buy_rate, goods_ea, special_flag, order_flag, '
                     + '  emp_no, order_branchcode, orderstate_flag, instock_ea) '
                     + ' Values ('
                     + ' ''' + MainForm.UserBranchCode + ''', '
                     + ' ''' + Cells[15, i] + ''', '
                     + ' ''' + FormatDateTime('yyyymmdd',Now()) + ''', '
                     + ' ''' + Cells[18, i] + ''', '
                     + ' ''1'', '
                     + ' '   + Cells[8, i] + ', '
                     + ' '   + Cells[9, i] + ', '
                     + ' ''' + Cells[16, i] + ''', '
                     + ' ''' + Cells[19, i] + ''', '
                     + ' ''' + MainForm.UserCode + ''', '
                     + ' ''' + xOrderBranchCode + ''', '
                     + ' ''1'', '
                     + ' 0)';
          end else begin
            SQLText := 'update Orders set '
                    + '   bizcode = ''' + Cells[15, i] + ''', '
                    + '   order_date = ''' + FormatDateTime('yyyymmdd',Now()) + ''', '
                    + '   buy_rate = ' + Cells[8, i] + ', '
                    + '   goods_ea = ' + Cells[9, i] + ', '
                    + '   order_branchcode = ''' + xOrderBranchCode + ''', '
                    + '   fax_date = null, '
                    + '   order_flag = ''' + Cells[19, i] + ''', '
                    + '   emp_no = ''' + MainForm.UserCode + ''', '
                    + '   decision_no = null, '
                    + '   orderstate_flag = ''1'', '
                    + '   instock_ea = 0 '
                    + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                    + '  and special_flag = ''' + Cells[16, i] + ''' '
                    + '  and buydiv_flag = ''1'' '
                    + '  and goodscode = ''' + Cells[18, i] + ''' ';
          end;
        end;
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;

      dm1.OraSession1.Commit;
      Application.MessageBox('주문이 등록이 되었습니다','확인',mb_ok);
      gridclear(grdMain);
      gridclear(grdOrder);
      dtpFromDate.SetFocus;
    end;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('주문 등록에 실패하였습니다','확인',mb_ok);
  end;
end;

procedure TBM164.cmbbxOrderBranchExit(Sender: TObject);
begin
  edtOrderBranchBranchcode.Text := IntToStr(Integer(cmbbxOrderBranch.Items.Objects[cmbbxOrderBranch.ItemIndex]));
end;

procedure TBM164.combxOncate1Change(Sender: TObject);
var
  i : integer;
  xKind : string;
begin
  xKind := '1';
  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + xKind + ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' '
           + 'order by oncate2_code';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    combxOncate2.Clear;
    combxOncate2.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      combxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').asInteger));
      Next;
    end;
    combxOncate2.ItemIndex := 0;
  end;
end;

procedure TBM164.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM164.edtOrderBizNameChangeChange(Sender: TObject);
begin
  if not edtOrderBizNameChange.Modified then Exit;

  if not lstbxOrderBizChange.Visible then begin
    lstbxOrderBizChange.Visible := True;
    lstbxOrderBizChange.Left := edtOrderBizNameChange.Left - 80;
    lstbxOrderBizChange.Top := edtOrderBizNameChange.Top + edtOrderBizNameChange.Height;
    lstbxOrderBizChange.Height := 70;
    lstbxOrderBizChange.Width := edtOrderBizNameChange.Width + 80;
  end;

  SQLText := 'select distinct(name) as name, bizcode '
           + 'from biz '
           + 'where biz_div in (''1'', ''3'') '
           + '  and name like ''%' + edtOrderBizNameChange.Text + '%'' '
           + '  and rownum < 21 '
           + 'order by name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxOrderBizChange.Clear;
    while not EOF do begin
      lstbxOrderBizChange.Items.Add(fieldbyname('bizcode').asstring + ' | ' + fieldbyname('name').asstring);
      Next;
    end;
  end;
end;

procedure TBM164.edtOrderBizNameChangeEnter(Sender: TObject);
begin
  xBizSearchFlag := 'Y';
  edtOrderBizNameChange.Clear;
  edtOrderBizCodeChange.Clear;
end;

procedure TBM164.edtOrderBizNameChangeExit(Sender: TObject);
begin
  if (not edtOrderBizNameChange.Modified) or (xBizSearchFlag = 'Y') then Exit;

  SQLText := 'select * from biz where name like ''' + Trim(edtOrderBizNameChange.Text) + '%'' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtOrderBizNameChange.Text := FieldByName('name').AsString;
      edtOrderBizCodeChange.Text := FieldByName('bizcode').AsString;
    end else begin
      BizFind1 := TBizFind1.Create(Self);
      try
        BizFind1.txtSelectName := edtOrderBizNameChange.Text;
        BizFind1.ShowModal;
      finally
        if BizFind1.ModalResult = mrOk then begin
          edtOrderBizNameChange.Text := BizFind1.txtSelectName;
          edtOrderBizCodeChange.Text := BizFind1.txtSelectCode;
        end else begin
          edtOrderBizNameChange.Clear;
          edtOrderBizCodeChange.Clear;
        end;
        BizFind1.Free;
      end;
      if edtOrderBizCodeChange.Text = '' then edtOrderBizNameChange.SetFocus;
    end;
  end;

  SQLText := 'select * from bizde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode  = ''' + edtOrderBizCodeChange.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      if FieldByName('bizstop_flag').AsString = '1' then begin
        if Application.MessageBox('선택하신 거래처는 거래정지 거래처입니다.'+#13+#13+'주문 거래처로 선택하시려면 확인을 누르십시요.', '확인', MB_OKCANCEL) = IDCANCEL then begin
          edtOrderBizNameChange.SetFocus;
        end;
      end;
    end;
  end;
end;

procedure TBM164.edtOrderBizNameChangeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxOrderBizChange.Visible = True then begin
                lstbxOrderBizChange.ItemIndex := 0;
                lstbxOrderBizChange.SetFocus;
              end;
  end;
end;

procedure TBM164.edtOrderBizNameChangeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    xBizSearchFlag := 'N';
    lstbxOrderBizChange.Visible := False;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM164.edtOrderBranchQutyExit(Sender: TObject);
begin
  if Length(Trim(edtOrderBranchQuty.Text)) = 0 then edtOrderBranchQuty.Text := '0';
  edtOrderBranchQuty.Text := Add_Comma(edtOrderBranchQuty.Text);
end;

procedure TBM164.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM164.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (btnRegist.Tag = 0) then begin
    CanClose := True;
  end else if btnRegist.Tag = 1 then begin
    Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end;
end;

procedure TBM164.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(14, 20);
  grdOrder.HideColumns(11, 30);
end;

procedure TBM164.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
    VK_F8 : btnRegistClick(Self);
  end;
end;

procedure TBM164.FormShow(Sender: TObject);
var
  i : integer;
  xKind : string;
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  xKind := '1';
  OncateChange(xKind);

  dtpFromDate.SetFocus;
end;

procedure TBM164.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM164.grdDetailHistoryGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..7]) then HAlign := taCenter;
end;

procedure TBM164.grdDetailStockGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then HAlign := taLeftJustify;
  if (ARow > 0) and (ACol in [1..6]) then HAlign := taCenter;
end;

procedure TBM164.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 13) then begin
    grdMain.Row := ARow;
    grdMain.SetFocus;
    GoodsDetail := TGoodsDetail.Create(self);
    try
      GoodsDetail.xPublicModifyCheck := 'N';
      GoodsDetail.xPublicDetailGoodsCode := grdMain.Cells[18, ARow];
      GoodsDetail.ShowModal;
    finally
      GoodsDetail.Free;
    end;
  end;
end;

procedure TBM164.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (Acol in [12, 13]) and (ARow > 0) and (Length(grdMain.Cells[0, ARow]) > 0)then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM164.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnOrderAppend.OnClick(self);
end;

procedure TBM164.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 12]) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol in [8..11, 13]) then HAlign := taCenter;
end;

procedure TBM164.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol in [6, 8]) and (ARow > 0) then ABrush.Color := $00F0D9BB;
end;

procedure TBM164.grdMainKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then begin
    if grdMain.Col = 12 then begin
      btnOrderAppend.OnClick(self);
      Enter_Key(Sender, Key);
    end;
  end;
end;

procedure TBM164.grdOrderBranchStockGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  HAlign := taCenter;
end;

procedure TBM164.grdOrderButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  grdOrder.Row := ARow;
  if (ARow > 0) and (ACol = 10) then btnOrderRemove.OnClick(Self);
end;

procedure TBM164.grdOrderCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ACol in [9, 10]) and (ARow > 0) and (Length(grdOrder.Cells[0, ARow]) > 0)then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM164.grdOrderCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  with grdOrder do begin
    if Col = 5 then begin
      if Value = 'FaxServer' then
        Cells[19, Row] := '1'
      else if Value = 'E-Mail' then
        Cells[19, Row] := '2'
      else if Value = 'Fax' then
        Cells[19, Row] := '3'
      else if Value = 'Tel' then
        Cells[19, Row] := '4';
    end;
  end;
end;

procedure TBM164.grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  if (ACol = 0 ) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 9]) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol in [5, 7, 8, 10]) then HAlign := taCenter;
end;

procedure TBM164.grdOrderGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol = 8) and (ARow > 0) then ABrush.Color := $00F0D9BB;
  if (ACol = 10) and (ARow > 0) then ABrush.Color := clInfoBk;
end;

procedure TBM164.grdOrderGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if ACol = 11 then AEditor := edComboList;
end;

procedure TBM164.lstbxOrderBizChangeDblClick(Sender: TObject);
var
  xBizName, xBizCode : string;
begin
  xBizSearchFlag := 'N';
  xBizCode := Copy(lstbxOrderBizChange.Items.Strings[lstbxOrderBizChange.ItemIndex], 1, 5);
  xBizName := Copy(lstbxOrderBizChange.Items.Strings[lstbxOrderBizChange.ItemIndex], 9, Length(lstbxOrderBizChange.Items.Strings[lstbxOrderBizChange.ItemIndex]));

  SQLText := 'select * from biz where bizcode = ''' + xBizCode + ''' ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtOrderBizNameChange.Text := FieldByName('name').AsString;
      edtOrderBizCodeChange.Text := FieldByName('bizcode').AsString;
    end else begin
      edtOrderBizNameChange.Clear;
      edtOrderBizCodeChange.Clear;
    end;
  end;
  lstbxOrderBizChange.Visible := False;
  btnOrderBizChange.SetFocus;

  SQLText := 'select * from bizde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode  = ''' + edtOrderBizCodeChange.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      if FieldByName('bizstop_flag').AsString = '1' then begin
        if Application.MessageBox('선택하신 거래처는 거래정지 거래처입니다.'+#13+#13+'주문 거래처로 선택하시려면 확인을 누르십시요.', '확인', MB_OKCANCEL) = IDCANCEL then begin
          edtOrderBizNameChange.SetFocus;
        end;
      end;
    end;
  end;
end;

procedure TBM164.lstbxOrderBizChangeKeyPress(Sender: TObject; var Key: Char);
var
  xBizName, xBizCode : string;
begin
  if Key = #13 then begin
    Key := #0;
    lstbxOrderBizChange.OnDblClick(Self);
  end;
end;

procedure TBM164.mnuOrderBranchAppendClick(Sender: TObject);
var
  i, iRow : integer;
begin
  iRow := grdMain.Row;
  if grdMain.Cells[1, iRow] = '' then Exit;

  MainPanel.Enabled := False;
  OrderBranchPanel.Visible := True;
  OrderBranchPanel.Top := 170;
  OrderBranchPanel.Left := 230;

  //--Base Info
  edtOrderBranchPubName.Text := grdMain.Cells[1, iRow];
  edtOrderBranchGoodsName.Text := grdMain.Cells[2, iRow];
  edtOrderBranchWriter.Text := grdMain.Cells[3, iRow];
  edtOrderBranchPrice.Text := Add_Comma(Remove_Comma(grdMain.Cells[4, iRow]));
  edtOrderBranchGoodsCode.Text := grdMain.Cells[18, iRow];

  //--Stock Info
  GridClear(grdOrderBranchStock);
  SQLText := 'select sum(ea201) as ea201, sum(ea202) as ea202, sum(ea203) as ea203, '
           + '  sum(ea204) as ea204, sum(ea205) as ea205, sum(ea206) as ea206 '
           + 'from '
           + '  (select (commit_ea+cashbuy_ea) as ea201, 0 as ea202, 0 as ea203, 0 as ea204, 0 as ea205, 0 as ea206 '
           + '   from stock '
           + '   where branchcode = ''201'' '
           + '     and goodscode = ''' + grdMain.Cells[18, iRow] + ''' '
           + '  union all '
           + '   select 0 as ea201, (commit_ea+cashbuy_ea) as ea202, 0 as ea203, 0 as ea204, 0 as ea205, 0 as ea206 '
           + '   from stock '
           + '   where branchcode = ''202'' '
           + '     and goodscode = ''' + grdMain.Cells[18, iRow] + ''' '
           + '  union all '
           + '   select 0 as ea201, 0 as ea202, (commit_ea+cashbuy_ea) as ea203, 0 as ea204, 0 as ea205, 0 as ea206 '
           + '   from stock '
           + '   where branchcode = ''203'' '
           + '     and goodscode = ''' + grdMain.Cells[18, iRow] + ''' '
           + '  union all '
           + '   select 0 as ea201, 0 as ea202, 0 as ea203, (commit_ea+cashbuy_ea) as ea204, 0 as ea205, 0 as ea206 '
           + '   from stock '
           + '   where branchcode = ''204'' '
           + '     and goodscode = ''' + grdMain.Cells[18, iRow] + ''' '
           + '  union all '
           + '   select 0 as ea201, 0 as ea202, 0 as ea203, 0 as ea204, (commit_ea+cashbuy_ea) as ea205, 0 as ea206 '
           + '   from stock '
           + '   where branchcode = ''205'' '
           + '     and goodscode = ''' + grdMain.Cells[18, iRow] + ''' '
           + '  union all '
           + '   select 0 as ea201, 0 as ea202, 0 as ea203, 0 as ea204, 0 as ea205, (commit_ea+cashbuy_ea) as ea206 '
           + '   from stock '
           + '   where branchcode = ''401'' '
           + '     and goodscode = ''' + grdMain.Cells[18, iRow] + ''' '
           + '  ) ';
  with dm1.OraQuery8, grdOrderBranchStock do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := 2;
    if RecordCount = 1 then begin
      BeginUpdate;
      Floats[0, RowCount-1] := FieldByName('ea201').AsCurrency;
      Floats[1, RowCount-1] := FieldByName('ea202').AsCurrency;
      Floats[2, RowCount-1] := FieldByName('ea203').AsCurrency;
      Floats[3, RowCount-1] := FieldByName('ea204').AsCurrency;
      Floats[4, RowCount-1] := FieldByName('ea205').AsCurrency;
      Floats[5, RowCount-1] := FieldByName('ea206').AsCurrency;
      for i := 0 to 5 do Floats[6, RowCount-1] := Floats[6, RowCount-1] + Floats[i, RowCount-1];
      EndUpdate;
    end;
    Row := 1;
  end;


  SQLText := 'select * from branch where branchcode <> ''' + MainForm.UserBranchCode + ''' order by branchcode ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOrderBranch.Clear;
    if RecordCount > 0 then begin
      for i := 0 to RecordCount-1 do begin
        cmbbxOrderBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
        Next;
      end;
    end;
  end;
  cmbbxOrderBranch.ItemIndex := 0;
  edtOrderBranchQuty.Clear;
  cmbbxOrderBranch.SetFocus;
end;

procedure TBM164.OncateChange(xKind: String);
var
  i : integer;
begin
  //--OnCate1
  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + xKind + ''' '
           + 'order by oncate1_code';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    combxOncate1.Clear;
    for i := 1 to RecordCount do begin
      combxOncate1.Items.AddObject(FieldByName('oncate1_name').AsString, TObject(FieldByName('oncate1_code').asInteger));
      Next;
    end;
    combxOncate1.ItemIndex := 0;
  end;
  //--OnCate2
  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + xKind + ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' '
           + 'order by oncate2_code';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    combxOncate2.Clear;
    combxOncate2.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      combxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').asInteger));
      Next;
    end;
    combxOncate2.ItemIndex := 0;
  end;
end;

procedure TBM164.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
