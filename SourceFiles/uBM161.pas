unit uBM161;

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
  TBM161 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnRegist: TLMDButton;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label33: TLabel;
    grpbxKind1: TGroupBox;
    rbKind2: TRadioButton;
    rbKind3: TRadioButton;
    edtFindPubName: TEdit;
    Label52: TLabel;
    edtFindGoodsName: TEdit;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    OrderPanel: TLMDSimplePanel;
    Label2: TLabel;
    Label4: TLabel;
    grdOrder: TAdvStringGrid;
    btnModify: TLMDButton;
    btnCancel: TLMDButton;
    btnDelete: TLMDButton;
    Label44: TLabel;
    Label45: TLabel;
    AppendPanel: TPanel;
    Label22: TLabel;
    edtAppendOrderDate: TEdit;
    Label46: TLabel;
    edtAppendPubName: TEdit;
    Label47: TLabel;
    edtAppendGoodsName: TEdit;
    Label8: TLabel;
    edtAppendWriter: TEdit;
    edtAppendGoodsCode: TEdit;
    Label9: TLabel;
    edtAppendPrice: TEdit;
    Label48: TLabel;
    edtAppendBizName: TEdit;
    edtAppendBizCode: TEdit;
    lstbxAppendBiz: TListBox;
    Label49: TLabel;
    edtAppendQuty: TEdit;
    Label25: TLabel;
    GroupBox1: TGroupBox;
    rbDivKind1: TRadioButton;
    rbDivKind2: TRadioButton;
    Label43: TLabel;
    edtAppendBuyRate: TEdit;
    Label34: TLabel;
    cmbbxAppendOrderBranch: TComboBox;
    edtAppendBranchCode: TEdit;
    Label35: TLabel;
    GroupBox4: TGroupBox;
    rbFaxServer: TRadioButton;
    rbEMail: TRadioButton;
    rbFax: TRadioButton;
    rbTel: TRadioButton;
    Label37: TLabel;
    memAppendMemo: TMemo;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnRegistClick(Sender: TObject);
    procedure lstbxAppendBizKeyPress(Sender: TObject; var Key: Char);
    procedure edtAppendBizNameExit(Sender: TObject);
    procedure edtAppendQutyExit(Sender: TObject);
    procedure btnDetail1CloseClick(Sender: TObject);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdOrderRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnModifyClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edtAppendBizNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtAppendBizNameChange(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure lstbxAppendBizDblClick(Sender: TObject);
    procedure edtAppendBizNameEnter(Sender: TObject);
    procedure cmbbxAppendOrderBranchChange(Sender: TObject);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
  private
    { Private declarations }
    xBizSearchFlag : string;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure OrderDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM161: TBM161;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1, uGoodsDetail;

procedure TBM161.btnCancelClick(Sender: TObject);
var
  Allow : Boolean;
begin
  if (btnRegist.Tag = 1) or (btnModify.Tag = 1) or (btnDelete.Tag = 1) then begin
    grdMain.OnRowChanging(Sender, grdMain.Row, grdMain.Row, Allow);
  end;
  AppendPanel.Enabled := False;
  btnRegist.Tag := 0;
  btnRegist.Enabled := True;
  btnRegist.Caption :='등록';
  btnModify.Tag := 0;
  btnModify.Enabled := True;
  btnModify.Caption := '수정';
  btnCancel.Enabled := False;
  btnDelete.Tag := 0;
  btnDelete.Enabled := True;
end;

procedure TBM161.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM161.btnDeleteClick(Sender: TObject);
begin
  if grdOrder.Cells[1, 1] = '' then begin
    Application.MessageBox('삭제할 주문자료를 선택하셔야 됩니다', '확인', MB_OK);
    Exit;
  end;

  if Length(Trim(edtAppendGoodsCode.Text)) = 0 then begin
    Application.MessageBox('도서를 선택 하셔야 됩니다', '확인', MB_OK);
    Exit;
  end;

  if Application.MessageBox('삭제 하시겠습니까?'+#13+#13+'삭제하시려면 확인버튼을 누르십시요','확인',MB_OKCANCEL) = IDCANCEL then
    Exit;

  btnDelete.Tag := 1;
  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'delete from orders '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and special_flag = ''' + grdOrder.Cells[10, grdOrder.Row] + ''' '
             + '  and buydiv_flag = ''' + grdOrder.Cells[11, grdOrder.Row] + ''' '
             + '  and goodscode = ''' + edtAppendGoodsCode.Text + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('주문을 삭제하였습니다', '확인', MB_OK);
    btnCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('주문 삭제를 실패하였습니다', '확인', MB_OK);
  end;
end;

procedure TBM161.btnDetail1CloseClick(Sender: TObject);
begin
  MainPanel.Enabled := True;
  BottomPanel.Enabled := True;
  grdMain.SetFocus;
end;

procedure TBM161.btnFindClick(Sender: TObject);
var
  i : integer;
  xKind,xGoodsCode : string;
  Allow : Boolean;
  CodeFlag : TCodeFlag;
begin
  if rbKind2.Checked then xKind := '1';
  if rbKind3.Checked then xKind := '4';

  if (Length(Trim(edtFindPubName.Text)) = 0) and (Length(Trim(edtFindGoodsName.Text)) = 0) then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindPubName.SetFocus();
    Exit;
  end;

  GridClear(grdMain);
  try
    Screen.Cursor := crSQLWait;
    SQLText := 'select g.goodscode, g.name as goodsname, p.name as pubname, g.writer, g.price '
             + 'from goods g, pub p '
             + 'where g.pubcode = p.pubcode '
             + '  and g.book_or_not = ''' + xKind + ''' ';
    if Length(Trim(edtFindPubName.Text)) <> 0  then begin
      SQLText := SQLText + ' and upper(p.name) like ''%' + edtFindPubName.Text + '%'' ';
    end;
    if Length(Trim(edtFindGoodsName.Text)) <> 0  then begin
      //--SQLText := SQLText + ' and g.name like ''%' + edtFindGoodsName.Text + '%'' ';
      xGoodsCode := Code_Divergence(edtFindGoodsName.Text, CodeFlag);
      if CodeFlag = cd_ERROR then begin
        Application.MessageBox('도서명(코드)를 정확히 입력하세요!', '확인', MB_OK);
        Exit;
      end;
      case CodeFlag of
        cd_OLD, cd_INBOOK, cd_INGOODS :
          SQLText := SQLText + '  and g.goodscode = ''' + xGoodsCode + ''' ';
        cd_Name : SQLText := SQLText + '  and g.name like ''%' + edtFindGoodsName.Text + '%'' ';
        cd_EAN8, cd_UPCA, cd_EAN13G, cd_EAN13B, cd_ISBN :
          SQLText := SQLText + '  and g.barcode = ''' + xGoodsCode + ''' ';
        cd_MBOOKS :
          SQLText := SQLText + '  and g.barcode = ''' + xGoodsCode + ''' ';
      end;
    end;
    SQLText := SQLText + ' order by goodsname, pubname';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      First;
      if RecordCount = 0 then begin
        Application.MessageBox('검색조건에 맞는 도서가 없습니다.','확인',mb_ok);
        edtFindPubName.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount+1;
      end;
      for i := 1 to RecordCount do begin
        Cells[0, i] := inttostr(i);
        Cells[1, i] := FieldbyName('goodsname').AsString;
        Cells[2, i] := FieldbyName('pubname').AsString;
        Cells[3, i] := FieldbyName('writer').AsString;
        Floats[4,i] := FieldbyName('price').AsCurrency;
        AddButton(5, i, 25, 19, '...', haCenter, vaCenter);
        Cells[20,i] := FieldbyName('goodscode').AsString;
        Next;
      end;
    end;
    grdMain.Row := 1;
    grdMain.OnRowChanging(Sender, 0, 1, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM161.btnModifyClick(Sender: TObject);
var
  xBuyDiv_Flag, xSpecial_Flag, xOrderKind : String;
begin
  if grdOrder.Cells[1, 1] = '' then begin
    Application.MessageBox('수정할 주문자료를 선택하셔야 됩니다', '확인', MB_OK);
    Exit;
  end;

  if Length(Trim(edtAppendGoodsCode.Text)) = 0 then begin
    Application.MessageBox('도서를 선택 하셔야 됩니다', '확인', MB_OK);
    Exit;
  end;

  if btnModify.Tag = 0 then begin
    btnModify.Tag := 1;
    AppendPanel.Enabled := True;

    btnRegist.Enabled := False;
    btnModify.Caption := '수정완료';
    btnModify.Enabled := True;
    btnCancel.Enabled := True;
    btnDelete.Enabled := False;

    edtAppendQuty.SetFocus;
  end else begin
    if Length((edtAppendBizCode.Text)) = 0 then begin
      Application.MessageBox('매입처를 선택하셔야 됩니다', '확인', MB_OK);
      Exit;
    end;

    xBuyDiv_Flag := '1';
    if rbDivKind2.Checked then xBuyDiv_Flag := '3';

    xOrderKind := '1';
    if rbEMail.Checked then xOrderKind := '2';
    if rbFax.Checked then xOrderKind := '3';
    if rbTel.Checked then xOrderKind := '4';

    xSpecial_Flag := grdOrder.Cells[10, grdOrder.Row];

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'update orders set '
               + '  bizcode = ''' + edtAppendBizCode.Text + ''', '
               + '  order_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
               + '  buydiv_flag = ''' + xBuyDiv_Flag + ''', '
               + '  buy_rate = ' + Remove_Comma(edtAppendBuyRate.Text) + ', '
               + '  goods_ea = ' + Remove_Comma(edtAppendQuty.Text) + ', '
               + '  order_branchcode = ''' + edtAppendBranchCode.Text + ''', '
               + '  fax_date = null, '
               + '  order_flag = ''' + xOrderKind + ''', '
               + '  emp_no = ''' + MainForm.UserCode + ''', '
               + '  decision_no = null, '
               + '  orderstate_flag = ''1'', '
               + '  instock_ea = 0, '
               + '  memo = ''' + memAppendMemo.Lines.Text + ''' '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and special_flag = ''' + grdOrder.Cells[10, grdOrder.Row] + ''' '
               + '  and buydiv_flag = ''' + grdOrder.Cells[11, grdOrder.Row] + ''' '
               + '  and goodscode = ''' + edtAppendGoodsCode.Text + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('주문을 수정하였습니다', '확인', MB_OK);
      btnCancel.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('주문 수정을 실패하였습니다', '확인', MB_OK);
    end;
  end;
end;

procedure TBM161.btnRegistClick(Sender: TObject);
var
  i : integer;
  xBuyDiv_Flag, xSpecial_Flag, xOrderKind : String;
begin
  if Length(Trim(edtAppendGoodsCode.Text)) = 0 then begin
    Application.MessageBox('도서를 선택 하셔야 됩니다', '확인', MB_OK);
    Exit;
  end;

  if btnRegist.Tag = 0 then begin
    btnRegist.Tag := 1;
    AppendPanel.Enabled := True;

    btnRegist.Caption :='등록완료';
    btnModify.Enabled := False;
    btnCancel.Enabled := True;
    btnDelete.Enabled := False;

    edtAppendOrderDate.Text := FormatDateTime('yyyy-mm-dd', Now());

    SQLText := 'select b.bizcode, b.name, bd.buy_rate, bd.order_branch '
             + 'from goods g, main_biz mb, biz b, bizde bd '
             + 'where g.goodscode = ''' + edtAppendGoodsCode.Text + ''' '
             + '  and bd.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and g.pubcode = mb.pubcode '
             + '  and mb.bizcode = b.bizcode '
             + '  and b.bizcode = bd.bizcode ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtAppendBizName.Text := FieldByName('name').AsString;
        edtAppendBizCode.Text := FieldByName('bizcode').AsString;
        edtAppendBuyRate.Text := Remove_Comma(FieldByName('buy_rate').AsString);

        for i := 0 to cmbbxAppendOrderBranch.Items.Count-1 do begin
          if IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[i])) = FieldByName('order_branch').AsString then begin
            cmbbxAppendOrderBranch.ItemIndex := i;
            edtAppendBranchCode.Text := IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[i]));
          end;
        end;
      end else begin
        edtAppendBizName.Clear;
        edtAppendBizCode.Clear;
        edtAppendBuyRate.Text := '75';

        for i := 0 to cmbbxAppendOrderBranch.Items.Count-1 do begin
          if IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[i])) = MainForm.UserBranchCode then begin
            cmbbxAppendOrderBranch.ItemIndex := i;
            edtAppendBranchCode.Text := IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[i]));
          end;
        end;
      end;
    end;
    edtAppendBizName.SetFocus;
  end else begin
    if Length((edtAppendBizCode.Text)) = 0 then begin
      Application.MessageBox('매입처를 선택 하셔야 됩니다', '확인', MB_OK);
      Exit;
    end;

    xBuyDiv_Flag := '1';
    if rbDivKind2.Checked then xBuyDiv_Flag := '3';

    xOrderKind := '1';
    if rbEMail.Checked then xOrderKind := '2';
    if rbFax.Checked then xOrderKind := '3';
    if rbTel.Checked then xOrderKind := '4';

    SQLText := 'select * from orders '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and goodscode = ''' + edtAppendGoodsCode.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if Recordcount > 0 then begin
        if Application.MessageBox('주문자료가 존재합니다'+#13+#13+'추가하시려면 확인 버튼을 누르십시요','확인',MB_OKCANCEL) = IDCANCEL then begin
          btnCancel.OnClick(Self);
          Exit;
        end;
      end;
    end;

    SQLText := 'select nvl(max(special_flag),0) max_flag '
             + 'from orders '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and goodscode = ''' + edtAppendGoodsCode.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if Recordcount = 1 then begin
        if FieldByName('max_flag').AsString = '' then begin
          xSpecial_Flag := '0';
        end else begin
          xSpecial_Flag := IntToStr(StrToInt(FieldByName('max_flag').AsString) + 1);
        end;
      end;
    end;

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'insert into orders (branchcode, bizcode, order_date, goodscode, '
               + '  buydiv_flag, buy_rate, goods_ea, special_flag, order_flag, '
               + '  emp_no, order_branchcode, orderstate_flag, instock_ea, memo) '
               + 'Values ('
               + ' ''' + MainForm.UserBranchCode + ''', '
               + ' ''' + edtAppendBizCode.Text + ''', '
               + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
               + ' ''' + edtAppendGoodsCode.Text + ''', '
               + ' ''' + xBuyDiv_Flag + ''', '
               + ' '   + Remove_Comma(edtAppendBuyRate.Text) + ', '
               + ' '   + Remove_Comma(edtAppendQuty.Text) + ', '
               + ' ''' + xSpecial_Flag + ''', '
               + ' ''' + xOrderKind + ''', '
               + ' ''' + MainForm.UserCode + ''', '
               + ' ''' + edtAppendBranchCode.Text + ''', '
               + ' ''1'', 0, '
               + ' ''' + memAppendMemo.Lines.Text + ''') ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('주문을 등록하였습니다', '확인', MB_OK);
      btnCancel.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('주문 등록이 실패하였습니다', '확인', MB_OK);
    end;
  end;
end;

procedure TBM161.cmbbxAppendOrderBranchChange(Sender: TObject);
begin
  edtAppendBranchCode.Text := IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[cmbbxAppendOrderBranch.ItemIndex]));
end;

procedure TBM161.edtAppendBizNameChange(Sender: TObject);
begin
  if not edtAppendBizName.Modified then Exit;

  if not lstbxAppendBiz.Visible then begin
    lstbxAppendBiz.Visible := True;
    lstbxAppendBiz.Left := edtAppendBizName.Left;
    lstbxAppendBiz.Top := edtAppendBizName.Top + edtAppendBizName.Height;
    lstbxAppendBiz.Height := 70;
    lstbxAppendBiz.Width := edtAppendBizName.Width + 80;
  end;

  SQLText := 'select distinct(name) as name, bizcode '
           + 'from biz '
           + 'where biz_div in (''1'', ''3'') '
           + '  and name like ''%' + edtAppendBizName.Text + '%'' '
           + '  and rownum < 21 '
           + 'order by name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxAppendBiz.Clear;
    while not EOF do begin
      lstbxAppendBiz.Items.Add(fieldbyname('bizcode').asstring + ' | ' + fieldbyname('name').asstring);
      Next;
    end;
  end;
end;

procedure TBM161.edtAppendBizNameEnter(Sender: TObject);
begin
  xBizSearchFlag := 'Y';
  edtAppendBizName.Clear;
  edtAppendBizCode.Clear;
end;

procedure TBM161.edtAppendBizNameExit(Sender: TObject);
var
 i : integer;
begin
  if (not edtAppendBizName.Modified) or (xBizSearchFlag = 'Y') then Exit;

  SQLText := 'select * from biz where name like ''' + Trim(edtAppendBizName.Text) + '%'' ';
  with dm1.OraQuery8 do begin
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

    if edtAppendBizCode.Text = '' then begin
      edtAppendBizName.SetFocus;
      Exit;
    end;

    SQLText := 'select buy_rate, order_branch '
             + 'from bizde '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and bizcode = ''' + edtAppendBizCode.Text + ''' ';
    with dm1.OraQuery9 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtAppendBuyRate.Text := Remove_Comma(FieldByName('buy_rate').AsString);
        for i := 0 to cmbbxAppendOrderBranch.Items.Count-1 do begin
          if IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[i])) = FieldByName('order_branch').AsString then begin
            cmbbxAppendOrderBranch.ItemIndex := i;
            edtAppendBranchCode.Text := IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[i]));
          end;
         end;
      end else begin
        edtAppendBuyRate.Text := '75';
        for i := 0 to cmbbxAppendOrderBranch.Items.Count-1 do begin
          if IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[i])) = MainForm.UserBranchCode then begin
            cmbbxAppendOrderBranch.ItemIndex := i;
            edtAppendBranchCode.Text := IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[i]));
          end;
         end;
      end;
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

procedure TBM161.edtAppendBizNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxAppendBiz.Visible = True then begin
                lstbxAppendBiz.ItemIndex := 0;
                lstbxAppendBiz.SetFocus;
              end;
  end;
end;

procedure TBM161.edtAppendQutyExit(Sender: TObject);
begin
  if Length(Trim(edtAppendQuty.Text)) = 0 then edtAppendQuty.Text := '0';
  edtAppendQuty.Text := Add_Comma(edtAppendQuty.Text);
end;

procedure TBM161.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    xBizSearchFlag := 'N';
    if Sender = edtAppendBizName then lstbxAppendBiz.Visible := False;

    if (Sender = edtAppendBuyRate) and (btnModify.Tag = 1) then begin
      btnModify.SetFocus;
    end else begin
      SelectNext(Sender as TWinControl, True, True);
    end;
  end;
end;

procedure TBM161.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM161.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (btnRegist.Tag = 0) then begin
    CanClose := True;
  end else if btnRegist.Tag = 1 then begin
    Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end;
end;

procedure TBM161.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(6, 20);
  grdOrder.HideColumns(14, 30);

  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxAppendOrderBranch.Clear;
    if RecordCount > 0 then begin
      for i := 0 to RecordCount-1 do begin
        cmbbxAppendOrderBranch.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('branchcode').AsInteger));
        Next;
      end;
    end;
  end;
  cmbbxAppendOrderBranch.ItemIndex := -1;
end;

procedure TBM161.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
//    VK_F7 : btnCancelClick(Self);
    VK_F8 : btnRegistClick(Self);
//    VK_F9 : btnModifyClick(Self);
  end;
end;

procedure TBM161.FormShow(Sender: TObject);
begin
  rbKind2.Checked := True;
  rbKind3.Checked := False;
  AppendPanel.Enabled := False;
  if Length(Trim(edtFindPubName.Text)) <> 0 then begin
    btnFind.OnClick(Self);
  end else begin
    edtFindPubName.SetFocus;
  end;
end;

procedure TBM161.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM161.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 5) then begin
    grdMain.OnDblClickCell(Sender, ARow, ACol);
  end;
end;

procedure TBM161.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(6, 20);
    if ACol in [1, 2] then SortSettings.Column := ACol;
    QSort;
    grdMain.HideColumns(6, 20);
    AutoNumberCol(0);
  end;
  grdMain.OnRowChanging(grdMain, 0, grdMain.Row, Allow);
end;

procedure TBM161.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdMain.Row := ARow;
  grdMain.SetFocus;
  GoodsDetail := TGoodsDetail.Create(self);
  try
    GoodsDetail.xPublicModifyCheck := 'N';
    GoodsDetail.xPublicDetailGoodsCode := grdMain.Cells[20, ARow];
    GoodsDetail.ShowModal;
  finally
    GoodsDetail.Free;
  end;
end;

procedure TBM161.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 4) then HAlign := taRightJustify;
end;

procedure TBM161.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..3 : AStyle := ssAlphabetic;
       4 : AStyle := ssAlphaNumeric;
  end;
end;

procedure TBM161.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
var
  xAllow : Boolean;
begin
  grdMain.SetFocus;
  if grdMain.Cells[0, 1] = '' then Exit;
  OrderDataFetch(NewRow);
  grdOrder.OnRowChanging(Sender, 0, 1, xAllow);
end;

procedure TBM161.grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  if (ACol = 0 ) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 3, 4, 7]) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 5) then HAlign := taRightJustify;
end;

procedure TBM161.grdOrderRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
var
  i : integer;
begin
  if grdOrder.Cells[1, 1] = '' then begin
    edtAppendOrderDate.Clear;
    edtAppendBizName.Clear;
    edtAppendBizCode.Clear;
    edtAppendQuty.Clear;
    rbDivKind1.Checked := True;
    rbDivKind2.Checked := False;
    edtAppendBuyRate.Clear;
    cmbbxAppendOrderBranch.ItemIndex := -1;
    rbFaxServer.Checked := True;
    rbEMail.Checked := False;
    rbFax.Checked := False;
    rbTel.Checked := False;
    memAppendMemo.Lines.Clear;
    Exit;
  end;

  with grdOrder do begin
    edtAppendOrderDate.Text := Cells[1, NewRow];
    edtAppendBizName.Text := Cells[2, NewRow];
    edtAppendBizCode.Text := Cells[13, NewRow];
    edtAppendQuty.Text := Add_Comma(Remove_Comma(Cells[5, NewRow]));
    Case StrToInt(Cells[11, NewRow]) of
      1 : rbDivKind1.Checked := True;
      3 : rbDivKind2.Checked := True;
    end;
    edtAppendBuyRate.Text := Remove_Comma(Cells[4, NewRow]);

    cmbbxAppendOrderBranch.ItemIndex := -1;
    for i := 0 to cmbbxAppendOrderBranch.Items.Count-1 do begin
      if IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[i])) = Cells[12, NewRow] then begin
        cmbbxAppendOrderBranch.ItemIndex := i;
        edtAppendBranchCode.Text := IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[i]));
        Break ;
      end;
    end;

    Case StrToInt(Cells[14, NewRow]) of
      1 : rbFaxServer.Checked := True;
      2 : rbEMail.Checked := True;
      3 : rbFax.Checked := True;
      4 : rbTel.Checked := True;
    end;
    memAppendMemo.Lines.Text := StringReplace(Cells[15, NewRow],#10#10,#13,[rfreplaceall]);
  end;
end;

procedure TBM161.lstbxAppendBizDblClick(Sender: TObject);
var
  i : integer;
  xBizName, xBizCode : string;
begin
  xBizSearchFlag := 'N';
  xBizCode := Copy(lstbxAppendBiz.Items.Strings[lstbxAppendBiz.ItemIndex], 1, 5);
  xBizName := Copy(lstbxAppendBiz.Items.Strings[lstbxAppendBiz.ItemIndex], 9, Length(lstbxAppendBiz.Items.Strings[lstbxAppendBiz.ItemIndex]));

  SQLText := 'select * from biz where bizcode = ''' + xBizCode + ''' ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtAppendBizName.Text := FieldByName('name').AsString;
      edtAppendBizCode.Text := FieldByName('bizcode').AsString;

      SQLText := 'select buy_rate, order_branch '
               + 'from bizde '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and bizcode = ''' + edtAppendBizCode.Text + ''' ';
      with dm1.OraQuery9 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtAppendBuyRate.Text := Remove_Comma(FieldByName('buy_rate').AsString);
          for i := 0 to cmbbxAppendOrderBranch.Items.Count-1 do begin
            if IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[i])) = FieldByName('order_branch').AsString then begin
              cmbbxAppendOrderBranch.ItemIndex := i;
              edtAppendBranchCode.Text := IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[i]));
            end;
           end;
        end else begin
          edtAppendBuyRate.Text := '75';
          for i := 0 to cmbbxAppendOrderBranch.Items.Count-1 do begin
            if IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[i])) = MainForm.UserBranchCode then begin
              cmbbxAppendOrderBranch.ItemIndex := i;
              edtAppendBranchCode.Text := IntToStr(Integer(cmbbxAppendOrderBranch.Items.Objects[i]));
            end;
          end;
        end;
      end;
    end else begin
      edtAppendBizName.Clear;
      edtAppendBizCode.Clear;
    end;
  end;
  lstbxAppendBiz.Visible := False;
  edtAppendQuty.SetFocus;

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

procedure TBM161.lstbxAppendBizKeyPress(Sender: TObject; var Key: Char);
var
  i : integer;
  xBizName, xBizCode : string;
begin
  if Key = #13 then begin
    Key := #0;
    lstbxAppendBiz.OnDblClick(Self);
  end;
end;

procedure TBM161.OrderDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[0, iRow]) = 0 then Exit;

  with grdMain do begin
    edtAppendPubName.Text := Cells[2, iRow];
    edtAppendGoodsName.Text := Cells[1, iRow];
    edtAppendGoodsCode.Text := Cells[20, iRow];
    edtAppendWriter.Text := Cells[3, iRow];
    edtAppendPrice.Text := Add_Comma(Remove_Comma(Cells[4, iRow]));
  end;

  GridClear(grdOrder);
  SQLText := 'select to_date(o.order_date,''yyyy-mm-dd'') as order_date, '
           + '  o.buydiv_flag, o.buy_rate, o.goods_ea, o.special_flag, o.bizcode, o.memo, '
           + '  o.order_branchcode, o.order_flag,  o.orderstate_flag, b.name '
           + 'from orders o, biz b '
           + 'where b.bizcode = o.bizcode '
           + '  and o.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and o.goodscode = ''' + grdMain.Cells[20, iRow] + ''' '
           + 'order by order_date desc ';
  with dm1.OraQuery8, grdOrder do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+1;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('order_date').AsString;
        Cells[2, i] := FieldByName('name').AsString;
        Case StrToInt(FieldByName('buydiv_flag').AsString) of
          1 : Cells[3, i] := '위탁';
          2 : Cells[3, i] := '매절';
          3 : Cells[3, i] := '현매';
        end;
        Cells[4, i] := FieldByName('buy_rate').AsString;
        Floats[5,i] := FieldByName('goods_ea').AsCurrency;
        Case StrToInt(FieldByName('order_flag').AsString) of
          1 : Cells[6, i] := 'FaxServer';
          2 : Cells[6, i] := 'E-Mail';
          3 : Cells[6, i] := 'Fax';
          4 : Cells[6, i] := 'Tel';
        end;
        Case StrToInt(FieldByName('orderstate_flag').AsString) of
          1 : Cells[7, i] := '결재대기';
          2 : Cells[7, i] := '발송대기';
          3 : Cells[7, i] := '전송실패';
          4 : Cells[7, i] := '미입고';
        end;
        Cells[10, i] := FieldByName('special_flag').AsString;
        Cells[11, i] := FieldByName('buydiv_flag').AsString;
        cells[12, i] := FieldByName('order_branchcode').AsString;
        cells[13, i] := FieldByName('bizcode').AsString;
        cells[14, i] := FieldByName('order_flag').AsString;
        Cells[15, i] := FieldByName('memo').AsString;
        Next;
      end;
    end else begin
      RowCount := 2;
    end;
  end;
end;

procedure TBM161.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
