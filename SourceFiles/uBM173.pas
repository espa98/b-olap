unit uBM173;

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
  TBM173 = class(TForm)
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
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdDetail: TAdvStringGrid;
    Label44: TLabel;
    btnSpecialdeAppend: TLMDButton;
    btnSpecialAppend: TLMDButton;
    SpecialPanel: TLMDSimplePanel;
    Label24: TLabel;
    lblSpecialAppend: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    edtAppendPubName: TEdit;
    edtAppendGoodsName: TEdit;
    Panel2: TPanel;
    btnAppend: TButton;
    btnAppendCancel: TButton;
    edtAppendWriter: TEdit;
    edtAppendPrice: TEdit;
    edtAppendGoodsCode: TEdit;
    lstbxAppendGoods: TListBox;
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
    procedure grdDetailButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure lstbxAppendGoodsKeyPress(Sender: TObject; var Key: Char);
    procedure edtAppendGoodsNameChange(Sender: TObject);
    procedure edtAppendGoodsNameExit(Sender: TObject);
    procedure edtAppendGoodsNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtAppendGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnSpecialAppendClick(Sender: TObject);
    procedure btnAppendCancelClick(Sender: TObject);
    procedure btnSpecialdeAppendClick(Sender: TObject);
    procedure btnAppendClick(Sender: TObject);
  private
    { Private declarations }
    xSpecialKind, xInputKind : string;
    ArrayGoodsCode : array of string;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure SpecialDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM173: TBM173;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM173.btnAppendCancelClick(Sender: TObject);
begin
  SpecialPanel.Visible := False;
  MainPanel.Enabled := True;
  DetailPanel.Enabled := True;

  if (xSpecialKind = '1') and (xInputKind = 'y') then begin
    btnFind.OnClick(self);
  end else if (xSpecialKind = '2') and (xInputKind = 'y') then begin
    SpecialDataFetch(grdMain.Row);
    grdMain.SetFocus;
  end else begin
    grdMain.SetFocus;
  end;
end;

procedure TBM173.btnAppendClick(Sender: TObject);
begin
  if xSpecialKind = '1' then begin
    xInputKind := 'x';
    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'select * from event_special '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and goodscode = ''' + edtAppendGoodsCode.Text + ''' ';
      with dm1.OraQuery6 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          SQLText := 'insert into event_special (branchcode, goodscode, name, '
                   + '  from_date, to_date, price, event_price, reg_date, emp_no, event_rate) '
                   + ' values ('
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + edtAppendGoodsCode.Text + ''', '
                   + ' ''' + StringReplace(edtAppendGoodsName.Text, '''', '''''', [rfReplaceAll]) + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()+30) + ''', '
                   + ' '   + Remove_Comma(edtAppendPrice.Text) + ', '
                   + ' '   + Remove_Comma(edtAppendPrice.Text) + ', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                   + ' ''' + MainForm.UserCode + ''', '
                   + ' 10) ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('묶음상품이 등록되었습니다.', '확인', MB_OK);
      xInputKind := 'y';
      btnAppendCancel.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('묶음상품 등록을 실패하였습니다', '확인', MB_OK);
    end;
  end else begin
    xInputKind := 'x';
    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'select * from event_specialde '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and goodscode = ''' + grdMain.Cells[3, grdMain.Row] + ''' '
               + '  and goodscode1 = ''' + edtAppendGoodsCode.Text + ''' ';
      with dm1.OraQuery6 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          SQLText := 'insert into event_specialde (branchcode, goodscode, goodscode1, '
                   + '  reg_date, emp_no) '
                   + ' values ('
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + grdMain.Cells[3, grdMain.Row] + ''', '
                   + ' ''' + edtAppendGoodsCode.Text + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                   + ' ''' + MainForm.UserCode + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('상품을 추가되었습니다.', '확인', MB_OK);
      xInputKind := 'y';
      btnAppendCancel.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('상품 추가를 실패하였습니다', '확인', MB_OK);
    end;
  end;
end;

procedure TBM173.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM173.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  SQLText := 'select * '
           + 'from event_special '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + 'order by name ';
  try
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('검색조건에 맞는 상품이 존재하지 않습니다',ddcaution,mb_ok);
        Exit;
      end;
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('name').asstring;
        AddButton(2, i, 32, 19, '삭제', hacenter, vacenter);
        Cells[3, i] := FieldByName('goodscode').asstring;
        Next;
      end;
      EndUpdate;
      Row := 1;
      OnRowChanging(Sender, 0, 1, Allow);
      SetFocus;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM173.btnSpecialAppendClick(Sender: TObject);
begin
  MainPanel.Enabled := False;
  DetailPanel.Enabled := False;
  SpecialPanel.Visible := True;
  SpecialPanel.Top := 100;
  SpecialPanel.Left := 120;

  xSpecialKind := '1';
  lblSpecialAppend.Caption := '묶 음 상 품 추 가';

  edtAppendGoodsName.Clear;
  edtAppendGoodsCode.Clear;
  edtAppendPubName.Clear;
  edtAppendWriter.Clear;
  edtAppendPrice.Clear;

  edtAppendGoodsName.SetFocus;
end;

procedure TBM173.btnSpecialdeAppendClick(Sender: TObject);
begin
  MainPanel.Enabled := False;
  DetailPanel.Enabled := False;
  SpecialPanel.Visible := True;
  SpecialPanel.Top := 100;
  SpecialPanel.Left := 120;

  xSpecialKind := '2';
  lblSpecialAppend.Caption := '상 품 추 가';

  edtAppendGoodsName.Clear;
  edtAppendGoodsCode.Clear;
  edtAppendPubName.Clear;
  edtAppendWriter.Clear;
  edtAppendPrice.Clear;

  edtAppendGoodsName.SetFocus;
end;

procedure TBM173.edtAppendGoodsNameChange(Sender: TObject);
var
  i : integer;
begin
  if not edtAppendGoodsName.Modified then exit;

  if not lstbxAppendGoods.Visible then begin
    lstbxAppendGoods.Visible := True;
    lstbxAppendGoods.Left := edtAppendGoodsName.Left;
    lstbxAppendGoods.Top := edtAppendGoodsName.Top + edtAppendGoodsName.Height;
    lstbxAppendGoods.Height := 80;
    lstbxAppendGoods.Width := edtAppendGoodsName.Width;
  end;

  SQLText := 'select name, goodscode '
           + 'from goods '
           + 'where name like ''' + edtAppendGoodsName.Text + '%'' '
           + '  and rownum < 21 '
           + 'order by name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxAppendGoods.Clear;
    SetLength(ArrayGoodsCode, RecordCount);
    i := 0;
    while not EOF do begin
      lstbxAppendGoods.Items.Add(fieldbyname('name').asstring);
      ArrayGoodsCode[i] := fieldbyname('goodscode').asstring;
      Inc(i);
      Next;
    end;
  end;
end;

procedure TBM173.edtAppendGoodsNameExit(Sender: TObject);
begin
  if Length(Trim(edtAppendGoodsCode.Text)) = 0 then Exit;

  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.pubcode, '
           + '   p.name as pubname, g.writer, g.price '
           + 'from goods g, pub p '
           + 'where g.pubcode = p.pubcode '
           + '  and g.goodscode = ''' + edtAppendGoodsCode.Text + ''' ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtAppendGoodsName.Text := FieldByName('goodsname').AsString;
      edtAppendPubName.Text := FieldByName('pubname').AsString;
      edtAppendWriter.Text := FieldByName('writer').AsString;
      edtAppendPrice.Text := Add_Comma(FieldByName('price').AsString);
      btnAppend.SetFocus;
    end else begin
      edtAppendGoodsName.Clear;
      edtAppendPubName.Clear;
      edtAppendWriter.Clear;
      edtAppendPrice.Clear;
    end;
  end;
end;

procedure TBM173.edtAppendGoodsNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxAppendGoods.Visible = True then begin
                lstbxAppendGoods.ItemIndex := 0;
                lstbxAppendGoods.SetFocus;
              end;
  end;
end;

procedure TBM173.edtAppendGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxAppendGoods.Visible := False;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM173.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM173.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(3, 10);
  grdDetail.HideColumns(6, 20);
end;

procedure TBM173.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM173.FormShow(Sender: TObject);
begin
  btnFind.OnClick(Self);
end;

procedure TBM173.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  grdMain.Row := ARow;
  if (ARow > 0) and (ACol = 2) then begin
    SQLText := 'select * from event_specialde '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and goodscode = ''' + grdMain.Cells[3, ARow] + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount > 0 then begin
        Application.MessageBox('묶여있는 상품이 존재되었습니다.', '확인', MB_OK);
        Exit;
      end;
    end;

    if Application.MessageBox('삭제 하시겠습니까?'+#13+#13+'삭제하시려면 확인 버튼을 누르십시요', '확인', MB_OKCANCEL) = IDCANCEL then
      Exit;

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'delete from event_special '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and goodscode = ''' + grdMain.Cells[3, ARow] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('묶음상품이 삭제되었습니다.', '확인', MB_OK);
      btnFind.OnClick(Self);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('묶음상품 삭제를 실패하였습니다', '확인', MB_OK);
    end;
  end;
end;

procedure TBM173.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 2) then HAlign := taCenter;
end;

procedure TBM173.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  SpecialDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM173.lstbxAppendGoodsKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    edtAppendGoodsName.Text := lstbxAppendGoods.Items.Strings[lstbxAppendGoods.ItemIndex];
    edtAppendGoodsCode.Text := ArrayGoodsCode[lstbxAppendGoods.ItemIndex];
    edtAppendGoodsName.SetFocus;
    lstbxAppendGoods.Visible := False;
  end;
end;

procedure TBM173.grdDetailButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  grdDetail.Row := ARow;
  if (ARow > 0) and (ACol = 5) then begin
    if Application.MessageBox('삭제 하시겠습니까?'+#13+#13+'삭제하시려면 확인 버튼을 누르십시요', '확인', MB_OKCANCEL) = IDCANCEL then
      Exit;

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'delete from event_specialde '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and goodscode = ''' + grdMain.Cells[3, grdMain.Row] + ''' '
               + '  and goodscode1 = ''' + grdDetail.Cells[10, ARow] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('상품이 삭제되었습니다.', '확인', MB_OK);
      SpecialDataFetch(grdMain.Row);
      grdMain.SetFocus;
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('상품 삭제를 실패하였습니다', '확인', MB_OK);
    end;
  end;
end;

procedure TBM173.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 4) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol = 5) then HAlign := taCenter;
end;

procedure TBM173.SpecialDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  GridClear(grdDetail);
  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, '
           + '  g.writer, g.price '
           + 'from event_specialde e, goods g, pub p '
           + 'where e.goodscode1 = g.goodscode '
           + '  and g.pubcode = p.pubcode '
           + '  and e.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and e.goodscode = ''' + grdMain.Cells[3, iRow] + ''' '
           + 'order by goodsname, pubname ';
  with dm1.OraQuery9, grdDetail do begin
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
      Cells[1, i] := fieldbyname('goodsname').asstring;
      Cells[2, i] := fieldbyname('pubname').asstring;
      Cells[3, i] := fieldbyname('writer').asstring;
      Floats[4, i] := fieldbyname('price').ascurrency;
      AddButton(5, i, 32, 19, '삭제', hacenter, vacenter);

      Cells[10, i] := fieldbyname('goodscode').asstring;
      Cells[11, i] := fieldbyname('barcode').asstring;
      Next;
    end;
    EndUpdate;
  end;
end;

procedure TBM173.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
