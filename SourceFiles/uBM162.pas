unit uBM162;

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
  TBM162 = class(TForm)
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
    Label52: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    OrderPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdOrder: TAdvStringGrid;
    btnModify: TLMDButton;
    btnCancel: TLMDButton;
    btnDelete: TLMDButton;
    Label44: TLabel;
    Label45: TLabel;
    AppendPanel: TPanel;
    edtClientTel2: TEdit;
    Label48: TLabel;
    edtClientName: TEdit;
    Label49: TLabel;
    edtOrderName: TEdit;
    Label25: TLabel;
    Label43: TLabel;
    edtClientTel1: TEdit;
    Label34: TLabel;
    Label35: TLabel;
    dtpFindOrderDate: TDateTimePicker;
    btnFindOrderGoods: TSpeedButton;
    dtpSaleDate: TDateTimePicker;
    dtpOrderDate: TDateTimePicker;
    Label37: TLabel;
    memOrderMemo: TMemo;
    OrderGoodsPanel: TLMDSimplePanel;
    Label65: TLabel;
    Label66: TLabel;
    Label67: TLabel;
    Label68: TLabel;
    Label69: TLabel;
    Label70: TLabel;
    Label71: TLabel;
    Label74: TLabel;
    Label75: TLabel;
    edtAppendPubName: TEdit;
    edtAppendGoodsName: TEdit;
    Panel4: TPanel;
    btnOrderAppend: TButton;
    btnOrderAppendCancel: TButton;
    edtAppendQuty: TEdit;
    edtAppendWriter: TEdit;
    edtAppendPrice: TEdit;
    edtAppendOrderBranchCode: TEdit;
    edtAppendGoodsCode: TEdit;
    cmbbxOrderBranch: TComboBox;
    chkbxNewFlag: TCheckBox;
    Label2: TLabel;
    edtAppendBarCode: TEdit;
    Label6: TLabel;
    edtAppendBizName: TEdit;
    edtAppendBizCode: TEdit;
    lstbxAppendBiz: TListBox;
    grpbxKind1: TGroupBox;
    rbKind1: TRadioButton;
    rbKind2: TRadioButton;
    Label7: TLabel;
    edtFindGoods: TEdit;
    edtFindGoodsCode: TEdit;
    btnNewGoodsAppend: TLMDButton;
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
    procedure grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnRegistClick(Sender: TObject);
    procedure grdDetailStockGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailHistoryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnModifyClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure dtpFindOrderDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnOrderAppendCancelClick(Sender: TObject);
    procedure btnFindOrderGoodsClick(Sender: TObject);
    procedure lstbxAppendBizKeyPress(Sender: TObject; var Key: Char);
    procedure edtAppendBizNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtAppendBizNameChange(Sender: TObject);
    procedure edtAppendBizNameExit(Sender: TObject);
    procedure btnOrderAppendClick(Sender: TObject);
    procedure edtAppendBarCodeExit(Sender: TObject);
    procedure edtAppendPriceExit(Sender: TObject);
    procedure grdOrderButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure edtFindGoodsExit(Sender: TObject);
    procedure btnNewGoodsAppendClick(Sender: TObject);
    procedure lstbxAppendBizDblClick(Sender: TObject);
    procedure edtAppendBizNameEnter(Sender: TObject);
  private
    { Private declarations }
    xInputKind, xBizSearchFlag : string;
    ArrayGoodsCode : array of string;
    ArrayBizCode : array of string;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure OrderDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM162: TBM162;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uGoodsFind1, uBizFind1;

procedure TBM162.btnCancelClick(Sender: TObject);
var
  Allow : Boolean;
begin
  MainPanel.Enabled := True;
  AppendPanel.Enabled := False;

  if btnRegist.Tag = 1 then btnFind.OnClick(Self);
  if btnModify.Tag = 1 then grdMain.OnRowChanging(Sender, grdMain.Row, grdMain.Row, Allow);
  if btnDelete.Tag = 1 then btnFind.OnClick(Self);

  btnRegist.Tag := 0;
  btnRegist.Enabled := True;
  btnRegist.Caption :='등록';
  btnModify.Tag := 0;
  btnModify.Enabled := True;
  btnModify.Caption := '수정';
  btnCancel.Enabled := False;
  btnDelete.Tag := 0;
  btnDelete.Enabled := True;
  grdMain.SetFocus;
end;

procedure TBM162.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM162.btnDeleteClick(Sender: TObject);
var
  xOrderNo : string;
begin
  if grdOrder.Cells[1, 1] = '' then begin
    Application.MessageBox('삭제할 주문자료를 선택하셔야 됩니다', '확인', MB_OK);
    Exit;
  end;

  btnDelete.Tag := 0;

  if Application.MessageBox('삭제 하시겠습니까?'+#13+#13+'삭제하시려면 확인버튼을 누르십시요','확인',MB_OKCANCEL) = IDCANCEL then
    Exit;

  xOrderNo := grdMain.Cells[5, grdMain.Row];

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'delete from client_orderde '
             + 'where branchcode = ''' +  MainForm.UserBranchCode + ''' '
             + '  and order_no = ''' + xOrderNo + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'delete from client_order '
             + 'where branchcode = ''' +  MainForm.UserBranchCode + ''' '
             + '  and order_no = ''' + xOrderNo + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('고객 주문이 삭제되었습니다', '확인', MB_OK);
    btnDelete.Tag := 1;
    btnCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('고객 주문 삭제를 실패하였습니다', '확인', MB_OK);
  end;
end;

procedure TBM162.btnFindClick(Sender: TObject);
var
  i : integer;
  xKind : string;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select * '
             + 'from client_order '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_no like ''' + FormatDateTime('yyyymmdd',dtpFindOrderDate.Date) + '%'' '
             + 'order by client_name ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 2;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('client_name').AsString;
          Cells[2, i] := FieldByName('client_tel1').AsString;

          Cells[5, i] := FieldByName('order_no').AsString;
          Cells[10,i] := FieldByName('client_name').AsString;
          Cells[11,i] := FieldByName('client_tel1').AsString;
          Cells[12,i] := FieldByName('client_tel2').AsString;
          Cells[13,i] := FieldByName('order_name').AsString;
          Cells[14,i] := copy(FieldByName('sale_date').AsString,1,4) + '-'
                       + copy(FieldByName('sale_date').AsString,5,2) + '-'
                       + copy(FieldByName('sale_date').AsString,7,2);
          Cells[15,i] := copy(FieldByName('order_date').AsString,1,4) + '-'
                       + copy(FieldByName('order_date').AsString,5,2) + '-'
                       + copy(FieldByName('order_date').AsString,7,2);
          Cells[16,i] := FieldByName('memo').asstring;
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

procedure TBM162.btnFindOrderGoodsClick(Sender: TObject);
var
  i : integer;
begin
  xInputKind := 'i';
  MainPanel.Enabled := False;
  OrderGoodsPanel.Visible := True;
  OrderGoodsPanel.Top := 255;
  OrderGoodsPanel.Left := 344;

  chkbxNewFlag.Checked := False;
  rbKind1.Checked := True;
  rbKind2.Checked := False;
  edtAppendBarCode.Clear;
  edtAppendGoodsName.Clear;
  edtAppendGoodsCode.Clear;
  edtAppendPubName.Clear;
  edtAppendWriter.Clear;
  edtAppendPrice.Clear;
  edtAppendQuty.Clear;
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
end;

procedure TBM162.btnModifyClick(Sender: TObject);
var
  i : integer;
  xOrderNo : string;
begin
  if grdOrder.Cells[1, 1] = '' then begin
    Application.MessageBox('수정할 주문자료를 선택하셔야 됩니다', '확인', MB_OK);
    Exit;
  end;

  if btnModify.Tag = 0 then begin
    btnModify.Tag := 1;
    MainPanel.Enabled := False;
    AppendPanel.Enabled := True;

    btnRegist.Enabled := False;
    btnModify.Caption := '수정완료';
    btnModify.Enabled := True;
    btnCancel.Enabled := True;
    btnDelete.Enabled := False;

    edtClientName.SetFocus;
  end else begin
    if (Length(Trim(edtClientName.Text)) = 0) and (Length(Trim(edtClientTel1.Text)) = 0) then begin
      Application.MessageBox('고객명 또는 전화번호를 한가지 이상 등록하셔야 됩니다', '확인', MB_OK);
      Exit;
    end;
    if Length(Trim(edtOrderName.Text)) = 0 then begin
      Application.MessageBox('담당자명 등록하셔야 됩니다', '확인', MB_OK);
      Exit;
    end;

    xOrderNo := grdMain.Cells[5, grdMain.Row];

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'delete from client_orderde '
               + 'where branchcode = ''' +  MainForm.UserBranchCode + ''' '
               + '  and order_no = ''' + xOrderNo + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      SQLText := 'delete from client_order '
               + 'where branchcode = ''' +  MainForm.UserBranchCode + ''' '
               + '  and order_no = ''' + xOrderNo + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      SQLText := 'insert into client_order (branchcode, order_no, order_date, client_name, '
               + '  client_tel1, client_tel2, order_name, sale_date, order_flag, buy_flag, '
               + '  sale_flag, cancel_flag, emp_no, memo, reg_date) '
               + ' values ('
               + ' ''' + MainForm.UserBranchCode + ''', '
               + ' ''' + xOrderNo + ''', '
               + ' ''' + FormatDateTime('yyyymmdd', dtpOrderDate.Date) + ''', '
               + ' ''' + edtClientName.Text + ''', '
               + ' ''' + edtClientTel1.Text + ''', '
               + ' ''' + edtClientTel2.Text + ''', '
               + ' ''' + edtOrderName.Text + ''', '
               + ' ''' + FormatDateTime('yyyymmdd', dtpSaleDate.Date) + ''', '
               + ' ''0''' + ', '
               + ' ''0''' + ', '
               + ' ''0''' + ', '
               + ' ''0''' + ', '
               + ' ''' + MainForm.UserCode + ''', '
               + ' ''' + memOrderMemo.Lines.Text + ''', '
               + ' ''' + FormatDateTime('yyyymmdd', now()) + ''') ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      with grdOrder do begin
        for i := 1 to RowCount-2 do begin
          SQLText := 'insert into client_orderde (branchcode, order_no, order_date, order_index, '
                   + '  goodscode, order_ea, barcode, goodsname, pubname, writer, price, '
                   + '  bizcode, new_flag, order_flag, buy_flag, sale_flag, order_Branchcode) '
                   + ' values ('
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + xOrderNo + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', dtpOrderDate.Date) + ''', '
                   + '   ' + IntToStr(i) + ', '
                   + ' ''' + Cells[9, i] + ''', '
                   + ' ' + CurrToStr(Floats[5, i]) + ', '
                   + ' ''' + Cells[10, i] + ''', '
                   + ' ''' + Cells[1, i] + ''', '
                   + ' ''' + Cells[2, i] + ''', '
                   + ' ''' + Cells[3, i] + ''', '
                   + '   ' + CurrToStr(Floats[4, i]) + ', '
                   + ' ''' + Cells[11, i] + ''', '
                   + ' ''' + Cells[12, i] + ''', '
                   + ' ''0''' + ', '
                   + ' ''0''' + ', '
                   + ' ''0''' + ', '
                   + ' ''' + Cells[13, i] + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('고객 주문이 수정되었습니다', '확인', MB_OK);
      btnCancel.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('고객 주문 수정이 실패하였습니다', '확인', MB_OK);
    end;
  end;
end;

procedure TBM162.btnNewGoodsAppendClick(Sender: TObject);
begin
  btnFindOrderGoods.OnClick(Self);
  chkbxNewFlag.Checked := True;
  edtAppendBarCode.ReadOnly := False;
  edtAppendGoodsName.ReadOnly := False;
  edtAppendPubName.ReadOnly := False;
  edtAppendWriter.ReadOnly := False;
  edtAppendPrice.ReadOnly := False;
  edtAppendBarCode.SetFocus;
end;

procedure TBM162.btnOrderAppendCancelClick(Sender: TObject);
begin
  OrderGoodsPanel.Visible := False;
  MainPanel.Enabled := True;
  edtFindGoods.Clear;
  edtFindGoodsCode.Clear;
  edtFindGoods.SetFocus;
end;

procedure TBM162.btnOrderAppendClick(Sender: TObject);
var
  ARow : integer;
  xNewFlag : string;
begin
  xNewFlag := '0';
  if chkbxNewFlag.Checked then xNewFlag := '1';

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
    Cells[1, ARow] := edtAppendGoodsName.Text;
    Cells[2, ARow] := edtAppendPubName.Text;
    Cells[3, ARow] := edtAppendWriter.Text;
    Floats[4,ARow] := StrToFloat(Remove_Comma(edtAppendPrice.Text));
    Floats[5,ARow] := StrToFloat(Remove_Comma(edtAppendQuty.Text));
    Cells[6, ARow] := edtAppendBizName.Text;
    AddButton(7, ARow, 32, 19, '수정', hacenter, vacenter);
    AddButton(8, ARow, 32, 19, '취소', hacenter, vacenter);

    Cells[9, ARow] := edtAppendGoodsCode.Text;
    Cells[10,ARow] := edtAppendBarCode.Text;
    Cells[11,ARow] := edtAppendBizCode.Text;
    Cells[12,ARow] := xNewFlag;
    Cells[13,ARow] := edtAppendOrderBranchCode.Text;
    EndUpdate;

    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합          계';
    Cells[2, RowCount-1] := '';
    Cells[3, RowCount-1] := '';
    Cells[4, RowCount-1] := '';
    Floats[5,RowCount-1] := ColumnSum(5, 1, RowCount-2);
    Cells[6, RowCount-1] := '';
    Cells[7, RowCount-1] := '';
    FloatingFooter.Invalidate;
    //--SelectRange(6, 6, RowCount-2, RowCount-2);
    Row := ARow;
    SetFocus;
  end;
  btnOrderAppendCancel.OnClick(Self);
end;

procedure TBM162.btnRegistClick(Sender: TObject);
var
  i : integer;
  xOrderNo : string;
begin
  if btnRegist.Tag = 0 then begin
    btnRegist.Tag := 1;
    MainPanel.Enabled := False;
    AppendPanel.Enabled := True;

    btnRegist.Caption :='등록완료';
    btnModify.Enabled := False;
    btnCancel.Enabled := True;
    btnDelete.Enabled := False;

    edtClientName.Clear;
    edtClientTel1.Clear;
    edtClientTel2.Clear;
    edtOrderName.Clear;
    dtpSaleDate.Date := Now()+2;
    dtpOrderDate.Date := Now();
    memOrderMemo.Clear;

    GridClear(grdOrder);

    edtClientName.SetFocus;
  end else begin
    if (Length(Trim(edtClientName.Text)) = 0) and (Length(Trim(edtClientTel1.Text)) = 0) then begin
      Application.MessageBox('고객명 또는 전화번호를 한가지 이상 등록하셔야 됩니다', '확인', MB_OK);
      Exit;
    end;
    if Length(Trim(edtOrderName.Text)) = 0 then begin
      Application.MessageBox('담당자명 등록하셔야 됩니다', '확인', MB_OK);
      Exit;
    end;

    SQLText := 'select max(order_no)+1 as mmax '
             + 'from client_order '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_date = ''' + FormatDateTime('yyyymmdd', dtpOrderDate.Date) + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if Length(FieldByName('mmax').AsString) = 0 then begin
        xOrderNo := FormatDateTime('yyyymmdd', dtpOrderDate.Date) + '0001';
      end else begin
        xOrderNo := FieldByName('mmax').AsString;
      end;
    end;

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'insert into client_order (branchcode, order_no, order_date, client_name, '
               + '  client_tel1, client_tel2, order_name, sale_date, order_flag, buy_flag, '
               + '  sale_flag, cancel_flag, emp_no, memo, reg_date) '
               + ' values ('
               + ' ''' + MainForm.UserBranchCode + ''', '
               + ' ''' + xOrderNo + ''', '
               + ' ''' + FormatDateTime('yyyymmdd', dtpOrderDate.Date) + ''', '
               + ' ''' + edtClientName.Text + ''', '
               + ' ''' + edtClientTel1.Text + ''', '
               + ' ''' + edtClientTel2.Text + ''', '
               + ' ''' + edtOrderName.Text + ''', '
               + ' ''' + FormatDateTime('yyyymmdd', dtpSaleDate.Date) + ''', '
               + ' ''0''' + ', '
               + ' ''0''' + ', '
               + ' ''0''' + ', '
               + ' ''0''' + ', '
               + ' ''' + MainForm.UserCode + ''', '
               + ' ''' + memOrderMemo.Lines.Text + ''', '
               + ' ''' + FormatDateTime('yyyymmdd', now()) + ''') ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      with grdOrder do begin
        for i := 1 to RowCount-2 do begin
          SQLText := 'insert into client_orderde (branchcode, order_no, order_date, order_index, '
                   + '  goodscode, order_ea, barcode, goodsname, pubname, writer, price, '
                   + '  bizcode, new_flag, order_flag, buy_flag, sale_flag, order_Branchcode) '
                   + ' values ('
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + xOrderNo + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', dtpOrderDate.Date) + ''', '
                   + '   ' + IntToStr(i) + ', '
                   + ' ''' + Cells[9, i] + ''', '
                   + ' ' + CurrToStr(Floats[5, i]) + ', '
                   + ' ''' + Cells[10, i] + ''', '
                   + ' ''' + Cells[1, i] + ''', '
                   + ' ''' + Cells[2, i] + ''', '
                   + ' ''' + Cells[3, i] + ''', '
                   + '   ' + CurrToStr(Floats[4, i]) + ', '
                   + ' ''' + Cells[11, i] + ''', '
                   + ' ''' + Cells[12, i] + ''', '
                   + ' ''0''' + ', '
                   + ' ''0''' + ', '
                   + ' ''0''' + ', '
                   + ' ''' + Cells[13, i] + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('고객 주문이 등록되었습니다', '확인', MB_OK);
      btnCancel.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('고객 주문 등록이 실패하였습니다', '확인', MB_OK);
    end;
  end;
end;

procedure TBM162.dtpFindOrderDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    xBizSearchFlag := 'N';
    if Sender = edtAppendBizName then lstbxAppendBiz.Visible := False;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM162.edtAppendBarCodeExit(Sender: TObject);
begin
  if chkbxNewFlag.Checked then begin
    if Length(Trim(edtAppendBarCode.Text)) = 10 then begin
      edtAppendBarCode.Text := FromIsbn_ToEAN(edtAppendBarCode.Text);
    end;
  end;
end;

procedure TBM162.edtAppendBizNameChange(Sender: TObject);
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

procedure TBM162.edtAppendBizNameEnter(Sender: TObject);
begin
  xBizSearchFlag := 'Y';
end;

procedure TBM162.edtAppendBizNameExit(Sender: TObject);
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
  with dm1.OraQuery8 do begin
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

procedure TBM162.edtAppendBizNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxAppendBiz.Visible = True then begin
                lstbxAppendBiz.ItemIndex := 0;
                lstbxAppendBiz.SetFocus;
              end;
  end;
end;

procedure TBM162.edtAppendPriceExit(Sender: TObject);
begin
  edtAppendPrice.Text := Add_Comma(Remove_Comma(edtAppendPrice.Text));
end;

procedure TBM162.edtFindGoodsExit(Sender: TObject);
var
  i : integer;
begin
  if Length(Trim(edtFindGoods.Text)) = 0 then Exit;

  SQLText := 'select * from goods where name like ''' + edtFindGoods.Text + '%'' ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtFindGoods.Text := FieldByName('name').AsString;
      edtFindGoodsCode.Text := FieldByName('goodscode').AsString;
    end else begin
      GoodsFind1 := TGoodsFind1.Create(Self);
      try
        GoodsFind1.txtSelectName := edtFindGoods.Text;
        GoodsFind1.ShowModal;
      finally
        if GoodsFind1.ModalResult = mrOk then begin
          edtFindGoods.Text := GoodsFind1.txtSelectName;
          edtFindGoodsCode.Text := GoodsFind1.txtSelectCode;
        end else begin
          edtFindGoods.Clear;
          edtFindGoodsCode.Clear;

          edtAppendBarCode.Clear;
          edtAppendGoodsName.Clear;
          edtAppendPubName.Clear;
          edtAppendWriter.Clear;
          edtAppendPrice.Clear;
          edtAppendQuty.Clear;
          edtAppendBizName.Clear;
          edtAppendBizCode.Clear;
        end;
        GoodsFind1.Free;
      end;
    end;
  end;

  if edtFindGoodsCode.Text = '' then begin
    edtFindGoods.SetFocus;
    Exit;
  end;

  btnFindOrderGoods.OnClick(Self);

  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.pubcode, p.name as pubname, g.writer, g.price '
           + 'from goods g, pub p '
           + 'where g.pubcode = p.pubcode '
           + '  and g.goodscode = ''' + edtFindGoodsCode.Text + ''' ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      chkbxNewFlag.Checked := False;
      edtAppendBarCode.Text := FieldByName('barcode').AsString;
      edtAppendGoodsName.Text := FieldByName('goodsname').AsString;
      edtAppendGoodsCode.Text := FieldByName('goodscode').AsString;
      edtAppendPubName.Text := FieldByName('pubname').AsString;
      edtAppendWriter.Text := FieldByName('writer').AsString;
      edtAppendPrice.Text := Add_Comma(FieldByName('price').AsString);
      edtAppendQuty.Text := '1';

      edtAppendBarCode.ReadOnly := True;
      edtAppendGoodsName.ReadOnly := True;
      edtAppendPubName.ReadOnly := True;
      edtAppendWriter.ReadOnly := True;
      edtAppendPrice.ReadOnly := True;

      //--BizCode
      SQLText := 'select b.bizcode, b.name '
               + 'from biz b, '
               + ' (select bizcode from main_biz '
               + '  where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '    and pubcode = ''' + FieldByName('pubcode').AsString + ''') mb '
               + 'where b.bizcode = mb.bizcode ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtAppendBizName.Text := FieldByName('name').AsString;
          edtAppendBizCode.Text := FieldByName('bizcode').AsString;
        end else begin
          edtAppendBizName.Clear;
          edtAppendBizCode.Clear;
        end;
      end;

      //--OrderBranch
      SQLText := 'select * from bizde '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and bizcode = ''' + edtAppendBizCode.Text + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          for i := 0 to cmbbxOrderBranch.Items.Count-1 do begin
            if FieldByName('order_branch').AsString = IntToStr(Integer(cmbbxOrderBranch.Items.Objects[cmbbxOrderBranch.ItemIndex])) then Break;
          end;
          edtAppendOrderBranchCode.Text := FieldByName('order_branch').AsString;
        end else begin
          cmbbxOrderBranch.ItemIndex := 0;
          edtAppendOrderBranchCode.Clear;
        end;
      end;

      edtAppendQuty.SetFocus;
    end;
  end;
end;

procedure TBM162.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM162.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (btnRegist.Tag = 0) then begin
    CanClose := True;
  end else if btnRegist.Tag = 1 then begin
    Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end;
end;

procedure TBM162.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(3, 20);
  grdOrder.HideColumns(9, 20);
end;

procedure TBM162.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F1 : btnFindOrderGoodsClick(Self);
    VK_F5 : btnFindClick(Self);
    VK_F8 : btnRegistClick(Self);
  end;
end;

procedure TBM162.FormShow(Sender: TObject);
begin
  AppendPanel.Enabled := False;
  dtpFindOrderDate.Date := Now();
  dtpFindOrderDate.SetFocus;
end;

procedure TBM162.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM162.grdDetailHistoryGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..7]) then HAlign := taCenter;
end;

procedure TBM162.grdDetailStockGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then HAlign := taLeftJustify;
  if (ARow > 0) and (ACol in [1..6]) then HAlign := taCenter;
end;

procedure TBM162.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3]) then HAlign := taCenter;
end;

procedure TBM162.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
var
  xAllow : Boolean;
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  OrderDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM162.grdOrderButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  i, n : integer;
begin
  if (btnRegist.Tag = 0) and (btnModify.Tag = 0) then Exit;

  grdOrder.Row := ARow;
  if (ARow > 0) and (ACol = 7) then begin
    xInputKind := 'm';
    OrderGoodsPanel.Visible := True;
    OrderGoodsPanel.Top := 255;
    OrderGoodsPanel.Left := 344;

    chkbxNewFlag.Checked := False;
    if grdOrder.Cells[12, ARow] = '1' then chkbxNewFlag.Checked := True;
    edtAppendBarCode.Text := grdOrder.Cells[10, ARow];
    edtAppendGoodsName.Text := grdOrder.Cells[1, ARow];
    edtAppendGoodsCode.Text := grdOrder.Cells[9, ARow];
    edtAppendPubName.Text := grdOrder.Cells[2, ARow];
    edtAppendWriter.Text := grdOrder.Cells[3, ARow];
    edtAppendPrice.Text := Add_Comma(Remove_Comma(grdOrder.Cells[4, ARow]));
    edtAppendQuty.Text := Add_Comma(Remove_Comma(grdOrder.Cells[5, ARow]));
    edtAppendBizName.Text := grdOrder.Cells[6, ARow];
    edtAppendBizCode.Text := grdOrder.Cells[11,ARow];

    edtAppendBarCode.ReadOnly := not chkbxNewFlag.Checked;
    edtAppendGoodsName.ReadOnly := not chkbxNewFlag.Checked;
    edtAppendPubName.ReadOnly := not chkbxNewFlag.Checked;
    edtAppendWriter.ReadOnly := not chkbxNewFlag.Checked;
    edtAppendPrice.ReadOnly := not chkbxNewFlag.Checked;

    edtAppendOrderBranchCode.Text := grdOrder.Cells[13, ARow];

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
    xInputKind := 'm';

    with grdOrder do begin
      ClearRect(0, aRow, 20, aRow);
      if RowCount > 2 then RemoveRows(aRow, 1);
      if RowCount = 2 then begin
        RowCount := 3;
      end else begin
        AutoNumberCol(0);
      end;
    end;
  end;
end;

procedure TBM162.grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 7, 8]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 5]) then HAlign := taRightJustify;
end;

procedure TBM162.lstbxAppendBizDblClick(Sender: TObject);
begin
  edtAppendBizName.Text := lstbxAppendBiz.Items.Strings[lstbxAppendBiz.ItemIndex];
  edtAppendBizCode.Text := ArrayBizCode[lstbxAppendBiz.ItemIndex];
  lstbxAppendBiz.Visible := False;
  cmbbxOrderBranch.SetFocus;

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

procedure TBM162.lstbxAppendBizKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxAppendBiz.OnDblClick(Self);
  end;
end;

procedure TBM162.OrderDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[0, iRow]) = 0 then Exit;

  with grdMain do begin
    edtClientName.Text := Cells[10, iRow];
    edtClientTel1.Text := Cells[11, iRow];
    edtClientTel2.Text := Cells[12, iRow];
    edtOrderName.Text := Cells[13, iRow];
    dtpSaleDate.Date :=  StrToDate(Cells[14, iRow]);
    dtpOrderDate.Date :=  StrToDate(Cells[15, iRow]);
    memOrderMemo.Lines.Text := StringReplace(Cells[16,Row],#10#10,#13,[rfreplaceall]);
  end;

  GridClear(grdOrder);
  SQLText := 'select o.goodsname, o.pubname, o.writer, o.price, o.order_ea, '
           + '  nvl(b.name,'''') as bizname, o.goodscode, o.barcode, o.bizcode, o.new_flag, '
           + '  o.order_branchcode '
           + 'from client_orderde o, biz b '
           + 'where o.bizcode = b.bizcode(+) '
           + '  and o.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and o.order_no = ''' + grdMain.Cells[5, iRow] + ''' '
           + 'order by o.order_index ';
  with dm1.OraQuery9, grdOrder do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Cells[3, i] := FieldByName('writer').AsString;
      Floats[4,i] := FieldByName('price').asCurrency;
      Floats[5,i] := FieldByName('order_ea').asCurrency;
      Cells[6, i] := FieldByName('bizname').AsString;
      AddButton(7, i, 32, 19, '수정', hacenter, vacenter);
      AddButton(8, i, 32, 19, '취소', hacenter, vacenter);

      Cells[9, i] := FieldByName('goodscode').AsString;
      Cells[10,i] := FieldByName('barcode').AsString;
      Cells[11,i] := FieldByName('bizcode').AsString;
      Cells[12,i] := FieldByName('new_flag').AsString;  //--new_flag
      Cells[13,i] := FieldByName('order_branchcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합          계';
    Cells[2, RowCount-1] := '';
    Cells[3, RowCount-1] := '';
    Cells[4, RowCount-1] := '';
    Floats[5,RowCount-1] := ColumnSum(5, 1, RowCount-2);
    Cells[6, RowCount-1] := '';
    Cells[7, RowCount-1] := '';
    FloatingFooter.Invalidate;
    Row := 1;
    SetFocus;
  end;
end;

procedure TBM162.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
