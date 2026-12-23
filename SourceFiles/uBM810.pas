unit uBM810;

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
  TBM810 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnRegist1: TLMDButton;
    btnClose: TLMDButton;
    grdMain: TAdvStringGrid;
    Label2: TLabel;
    Label34: TLabel;
    edtFindPubName: TEdit;
    btnFind: TLMDButton;
    btnGoodsAppend: TLMDButton;
    Label4: TLabel;
    edtFindPubCode: TEdit;
    FindPanel: TLMDSimplePanel;
    Label3: TLabel;
    Label54: TLabel;
    grdFind: TAdvStringGrid;
    btnCancel: TLMDButton;
    edtFindGoods: TEdit;
    Label11: TLabel;
    cmbbxBranch: TComboBox;
    Label1: TLabel;
    Label5: TLabel;
    btnRegist2: TLMDButton;
    Label6: TLabel;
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
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure btnRegist1Click(Sender: TObject);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnGoodsAppendClick(Sender: TObject);
    procedure edtFindGoodsKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindPubNameEnter(Sender: TObject);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainComboChange(Sender: TObject; ACol, ARow,
      AItemIndex: Integer; ASelection: string);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdFindKeyPress(Sender: TObject; var Key: Char);
    procedure btnCancelClick(Sender: TObject);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure grdFindGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdFindDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdMainEnter(Sender: TObject);
    procedure btnRegist2Click(Sender: TObject);
  private
    { Private declarations }
    xCancelFlag : string;
    procedure WMSCANCODE(var message: TMessage); message WM_SCANCODE;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure AppendRequest(kind : integer);
  public
    { Public declarations }
  end;

var
  BM810: TBM810;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uPubFind1;

procedure TBM810.AppendRequest(kind: integer);
var
  i, xflag : integer;
begin
  if grdMain.Cells[1, 1] = '' then begin
    Application.MessageBox('의뢰할 상품이 없습니다.', '확인', MB_OK);
    edtFindPubName.SetFocus;
    Exit;
  end;

  for i := 1 to grdMain.RowCount-1 do begin
    if grdMain.Cells[7, i] = '' then grdMain.cells[7, i] := '일반';
  end;

  dm1.OraSession1.StartTransaction;
  try
    with grdMain do begin
      for i := 1 to RowCount-1 do begin
        xflag := 0;
        if Cells[7, i] = '특판' then xflag := 1;

        SQLText := 'select count(*) as issame from request '
                 + 'where goodscode = ''' + Cells[10, i] + ''' '
                 + '  and special_flag = ''' + IntToStr(xflag) + ''' '
                 + '  and f_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and t_branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and req_yn = ''2'' ';
        with dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if (FieldByName('issame').AsInteger > 0) then begin
            if Application.MessageBox(PChar('''' + cmbbxBranch.Items[cmbbxBranch.itemindex] + '''에서도 ''' + grdMain.Cells[2, i] + '''와 같은 상품을 요청했습니다.'
              +Chr(13)+Chr(13)+'그래도 ''' + grdMain.Cells[2, i]+'''을 의뢰 요청하시겠습니까?'), '확인', MB_YESNO) = IDNO then begin
              Continue;
            end
          end;
        end;

        SQLText := 'delete from request '
                 + 'where req_date = ''' + Cells[11, i] + ''' '
                 + '  and goodscode = ''' + Cells[10, i] + ''' '
                 + '  and special_flag = ''' + IntToStr(xflag) + ''' '
                 + '  and f_branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and req_yn <> ''3'' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        SQLText := 'insert into request (req_date, goodscode, special_flag, '
                 + '  f_branchcode, t_branchcode, req_ea, emp_no, req_yn) '
                 + ' values( '
                 + ' ''' + Cells[11, i] + ''', '
                 + ' ''' + Cells[10, i] + ''', '
                 + ' ''' + IntToStr(xflag) + ''', '
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                 + ' '   + Remove_Comma(Cells[8, i]) + ', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''' + IntToStr(kind) + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
      dm1.OraSession1.Commit;
      if kind = 1 then begin
        Application.MessageBox('의뢰한 도서가 대기 저장되었습니다.', '확인', MB_OK);
      end else if kind = 2 then begin
        Application.MessageBox('의뢰한 도서가 등록 되었습니다.', '확인', MB_OK);
      end;
      xCancelFlag := 'Y';
      btnCancel.OnClick(Self);
    end;
  except
    dm1.OraSession1.Rollback;
    if kind = 1 then begin
      Application.MessageBox('의뢰한 도서가 대기 저장을 실패하였습니다.', '확인', MB_OK);
    end else if kind = 2 then begin
      Application.MessageBox('의뢰한 도서가 등록 되지않았습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM810.btnCancelClick(Sender: TObject);
begin
  if xCancelFlag = 'N' then begin
    if Application.MessageBox('취소하시겠습니까?', '확인', MB_YESNO)= IDNO then begin
      xCancelFlag := 'N';
      Exit;
    end;
  end;

  GridClear(grdFind);
  grdFind.RowCount := 2;
  GridClear(grdMain);
  grdMain.RowCount := 2;

  edtFindPubName.Clear;
  edtFindPubCode.Clear;
  edtFindGoods.Clear;
  edtFindPubName.SetFocus;
  xCancelFlag := 'N';
end;

procedure TBM810.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM810.btnFindClick(Sender: TObject);
var
  xBarcode : string;
  i: integer;
  codeflag : TCodeFlag;
  goods_code, TargetBranchCode : string;
begin
  if (Length(Trim(edtFindPubCode.Text)) = 0) and (Length(Trim(edtFindGoods.Text)) = 0) then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindGoods.SetFocus;
    Exit;
  end;

  if (grdFind.RowSelectCount > 0) and (grdFind.Cells[0, 1] <> '') then begin
    for i := 1 to grdFind.RowCount-1 do
      if grdFind.IsSelected(0, i) then grdFind.RowSelect[i] := False;
  end;

  Screen.Cursor := crSQLWait;

  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.writer, g.price, '
           + '  g.soldout_flag, g.book_or_not, p.pubcode, p.name as pubname, '
           + '  nvl(s.stock_ea,0) as stock_ea, nvl(r.wcost_or_rprice,g.price) as wcost_or_rprice '
           + 'from goods g, pub p, '
           + '    (select goodscode, sum(commit_ea+cashbuy_ea) as stock_ea '
           + '     from stock '
           + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '     group by goodscode) s, '
           + '    (select goodscode, wcost_or_rprice '
           + '     from goodsrate '
           + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''') r '
           + 'where g.pubcode = p.pubcode '
           + '  and g.goodscode = s.goodscode '
           + '  and g.goodscode = r.goodscode ';
  if Length(Trim(edtFindPubCode.Text)) <> 0 then begin
    SQLText := SQLText + ' and g.pubcode = ''' + edtFindPubCode.Text + ''' ';
  end;
  if Length(Trim(edtFindGoods.Text)) <> 0 then begin
    xBarcode := Code_Divergence(edtFindGoods.Text, codeflag);
    case codeflag of
      cd_ERROR : begin
                  Screen.Cursor := crDefault;
                  Application.MessageBox('상품코드를 정확히 입력해야 합니다.', '확인', MB_OK);
                  edtFindGoods.SetFocus;
                  Exit;
                 end;
      cd_INBOOK : SQLText := SQLText + ' and g.goodscode = ''' + xBarcode + ''' ';
      cd_MBOOKS : SQLText := SQLText + ' and g.goodscode in ' + xBarcode;
      cd_NAME   : begin
                    SQLText := SQLText + ' and g.name like ''%' + StringReplace(edtFindGoods.Text,'''','''''',[rfReplaceAll]) + '%'' ';
                  end;
      else        SQLText := SQLText + ' and g.barcode = ''' + xBarcode + ''' ';
    end;
  end;
  SQLText := SQLText + 'order by goodsname ';
  with dm1.OraQuery3, grdFind do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      GridClear(grdFind);
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('barcode').AsString;
        Cells[2, i] := FieldByName('goodsname').AsString;
        Cells[3, i] := FieldByName('pubname').AsString;
        Cells[4, i] := FieldByName('writer').AsString;
        Floats[5,i] := FieldByName('price').AsCurrency;
        if FieldByName('wcost_or_rprice').AsCurrency > 0 then begin
          Floats[6, i] := FieldByName('wcost_or_rprice').AsCurrency;
        end else begin
          Floats[6, i] := FieldByName('price').AsCurrency;
        end;
        Floats[7, i] := FieldByName('stock_ea').AsCurrency;

        SQLText := 'select req_ea '
                 + 'from request '
                 + 'where req_yn = ''2'' '
                 + '  and f_branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and goodscode = ''' + FieldByName('goodscode').AsString + ''' ';
        with dm1.OraQuery7 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 0 then begin
            Floats[8, i] := 0;
          end else begin
            Floats[8, i] := FieldByName('req_ea').AsCurrency;
          end;
        end;
        Cells[10, i] := FieldByName('goodscode').AsString;
        Cells[11, i] := FieldByName('soldout_flag').AsString;
        Cells[12, i] := FieldByName('book_or_not').AsString;
        Next;
      end;
      EndUpdate;
      Row := 1;
      SelectRows(1,1);
      SetFocus;
    end else begin
      GridClear(grdFind);
      RowCount := 2;
      Application.MessageBox('검색된 자료가 없습니다.', '확인', MB_OK);
      edtFindGoods.SetFocus;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM810.btnGoodsAppendClick(Sender: TObject);
var
  i, j, nRow : integer;
  skip : Boolean;
  xUserName : string;
begin
  SQLText := 'select * from employeemanage where emp_no = ''' + MainForm.UserCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      xUserName := FieldByName('name').AsString;
    end else begin
      xUserName := '';
    end;
  end;

  with grdFind do begin
    if (RowSelectCount > 0) and (Cells[0, 1] <> '') then begin
      for i := 1 to RowCount-1 do begin
        if IsSelected(0, i) then begin
          RowSelect[i] := False;
          skip := False;
          for j := 1 to grdMain.RowCount-1 do begin
            if (Cells[10, i] = grdMain.Cells[10, j]) then skip := True;
          end;
          if (not skip) and (Floats[7, i] = 0) then begin
            if (Application.MessageBox(PChar('선택한 ''' + Cells[2, i] + '''은 재고 수량이 ''0'' 입니다.' + #13 + #13 + '추가 하시겠습니까?'), '확인', MB_YESNO) = ID_NO) then begin
              Continue;
            end;
          end;
          if not skip then begin
            if (grdMain.Cells[1, 1] = '') then begin
              grdMain.RowCount := 2;
            end else begin
              grdMain.RowCount := grdMain.RowCount+1;
            end;
            nRow := grdMain.RowCount-1;
            grdMain.AddButton(0, nRow, 32, 19, '취소', haCenter, vaCenter);
            grdMain.Cells[1, nRow] := inttostr(nRow);
            grdMain.cells[2, nRow] := Cells[1, i];
            grdMain.cells[3, nRow] := Cells[2, i];
            grdMain.cells[4, nRow] := Cells[3, i];
            grdMain.cells[5, nRow] := Cells[4, i];
            grdMain.cells[6, nRow] := Cells[5, i];
            grdMain.cells[7, nRow] := '일반';
            grdMain.floats[8,nRow] := 1;
            grdMain.cells[9, nRow] := xUserName;

            grdMain.Cells[10, nRow] := Cells[10, i];
            grdMain.Cells[11, nRow] := FormatDateTime('yyyymmdd', Now());
            grdMain.Cells[12, nRow] := '0';
          end;
        end;
      end;
      grdMain.row := grdMain.RowCount-1;
    end;
  end;
end;

procedure TBM810.btnRegist1Click(Sender: TObject);
begin
  AppendRequest(2);
end;

procedure TBM810.btnRegist2Click(Sender: TObject);
begin
  AppendRequest(1);
end;

procedure TBM810.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM810.edtFindPubNameEnter(Sender: TObject);
begin
  edtFindPubName.Clear;
  edtFindPubCode.Clear;
end;

procedure TBM810.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Length(Trim(edtFindPubName.Text)) <> 0  then begin
      SQLText := 'select * from pub where name Like ''' + Trim(edtFindPubName.Text) + '%'' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtFindPubName.Text := FieldByName('name').AsString;
          edtFindPubCode.Text := FieldByName('pubcode').AsString;
        end else begin
          PubFind1 := TPubFind1.Create(Self);
          try
            PubFind1.txtSelectName := edtFindPubName.Text;
            PubFind1.ShowModal;
          finally
            if PubFind1.ModalResult = mrOk then begin
              Self.edtFindPubName.Text := PubFind1.txtSelectName;
              Self.edtFindPubCode.Text := PubFind1.txtSelectCode;
            end else begin
              Self.edtFindPubName.Clear;
              Self.edtFindPubCode.Clear;
            end;
            PubFind1.Free;
          end;
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM810.edtFindGoodsKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnGoodsAppend.OnClick(Self);
  end;
end;

procedure TBM810.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM810.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with grdMain do begin
    if Length(Cells[1, 1]) = 0 then begin
      CanClose := True;
    end else begin
      Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
      CanClose := False;
    end;
  end;
end;

procedure TBM810.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdFind.HideColumns(9, 15);
  grdMain.HideColumns(10, 30);

  SQLText := 'select * from branch '
           + 'where branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + 'order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxBranch.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
    cmbbxBranch.ItemIndex := 0;
  end;
end;

procedure TBM810.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM810.FormShow(Sender: TObject);
begin
  edtFindPubName.Clear;
  edtFindPubCode.Clear;
  edtFindGoods.Clear;

  cmbbxBranch.SetFocus;
end;

procedure TBM810.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM810.grdFindDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnGoodsAppend.OnClick(Self);
end;

procedure TBM810.grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [5..8]) then hAlign := taRightJustify;
end;

procedure TBM810.grdFindGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  with grdFind do begin
    if (ARow > 0) and (Length(Cells[11, ARow]) > 0) then begin
      if (Ints[11, ARow] > 0) then begin
        AFont.Color := clRed;
      end else begin
        AFont.Color := clBlack;
      end;
    end;
  end;
end;

procedure TBM810.grdFindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    grdFind.OnDblClickCell(Self, grdFind.Row, grdMain.Col);
  end;
end;

procedure TBM810.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  grdMain.SelectRows(ARow, 1);
  with grdMain do begin
    if Trim(SelectedText()) <> '' then begin
      ClearRows(ARow, 1);
      if RowCount > 2 then begin
        RemoveSelectedRows;
        AutoNumberCol(1);
      end;
    end;
  end;
end;

procedure TBM810.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ACol in [7, 8]) and ((ARow > 0) and (ARow <= grdMain.RowCount-1)) then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM810.grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  if (ARow > 0) and (ACol = 8) then begin
    if (Value = '') or (Value = '0') then Value := '1';
    grdMain.BeginUpdate;
    grdMain.Floats[11, ARow] := StrToFloat(Value);
    grdMain.EndUpdate;
  end;
end;

procedure TBM810.grdMainClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMain do begin
    if ACol in [2, 3, 4] then begin
      UnHideColumns(10, 30);
      SortSettings.Column := ACol;
      QSort;
      grdMain.HideColumns(10, 30);
      AutoNumberCol(1);
      Row := 1;
      SetFocus;
    end;
  end;
end;

procedure TBM810.grdMainComboChange(Sender: TObject; ACol, ARow,
  AItemIndex: Integer; ASelection: string);
begin
  with grdMain do begin
    if ACol = 7 then begin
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

procedure TBM810.grdMainEnter(Sender: TObject);
begin
  grdMain.SelectRange(7, 7, grdMain.Row, grdMain.Row);
end;

procedure TBM810.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 2, 7]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [6, 8]) then hAlign := taRightJustify;
end;

procedure TBM810.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 0) and (ACol in [7, 8]) then ABrush.Color := clInfoBk;
end;

procedure TBM810.grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if (ARow > 0) and (ACol = 7) then begin
    AEditor := edComboList;
    with grdMain do begin
      ClearComboString();
      Combobox.Items.Add('일반');
      Combobox.Items.Add('특판');
      Combobox.ItemIndex := 0;
    end;
  end;
  if (ARow > 0) and (ACol = 8) then AEditor := edFloat;
end;

procedure TBM810.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
        0 : AStyle := ssAlphabetic;
        1 : AStyle := ssAlphaNumeric;
     2..5 : AStyle := ssAlphabetic;
        6 : AStyle := ssAlphaNumeric;
        7 : AStyle := ssAlphabetic;
        8 : AStyle := ssAlphaNumeric;
        9 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM810.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist1, btnRegist2]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM810.WMSCANCODE(var message: TMessage);
begin
  edtFindGoods.Clear;
  edtFindGoods.Text := PString(Message.WParam)^;
  DisposeStr(PAnsiString(Message.WParam));
  if Length(edtFindGoods.Text) > 13 then begin
    if Length(edtFindGoods.Text) = 14 then begin
      edtFindGoods.Text := copy(edtFindGoods.Text,2,12);
    end else begin
      edtFindGoods.Text := copy(edtFindGoods.Text,1,13);
    end;
  end;
  btnGoodsAppend.OnClick(Self);
end;

end.
