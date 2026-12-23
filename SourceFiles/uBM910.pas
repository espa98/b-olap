unit uBM910;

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
  TBM910 = class(TForm)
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
    Label34: TLabel;
    edtFindGoodsName: TEdit;
    Label6: TLabel;
    lblMessage1: TLabel;
    btnRegist: TLMDButton;
    btnAppend: TLMDButton;
    btnCancel: TLMDButton;
    StockAppendPanel: TLMDSimplePanel;
    Label43: TLabel;
    lblCaption: TLabel;
    Label45: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label21: TLabel;
    Panel1: TPanel;
    btnStockAppend: TButton;
    btnStockAppendCancel: TButton;
    edtAppednBuyRate: TEdit;
    edtAppendGoodsCode: TEdit;
    gbBuyDivKind: TGroupBox;
    rbBuyDivKind1: TRadioButton;
    rbBuyDivKind3: TRadioButton;
    edtAppendGoodsName: TEdit;
    Label2: TLabel;
    edtAppendBizName: TEdit;
    edtAppendBizCode: TEdit;
    Label39: TLabel;
    Label7: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdDetailCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdDetailKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdDetailGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure btnRegistClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnAppendClick(Sender: TObject);
    procedure btnStockAppendCancelClick(Sender: TObject);
    procedure edtAppendBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtAppendBizNameExit(Sender: TObject);
    procedure edtAppendBizNameEnter(Sender: TObject);
    procedure edtAppednBuyRateExit(Sender: TObject);
    procedure btnStockAppendClick(Sender: TObject);
  private
    { Private declarations }
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM910: TBM910;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM910.btnAppendClick(Sender: TObject);
begin
  if grdMain.Cells[1, 1] = '' then Exit;

  StockAppendPanel.Top := 176;
  StockAppendPanel.Left := 272;
  StockAppendPanel.Visible := True;

  edtAppendGoodsCode.Text := grdMain.Cells[15, grdMain.Row];
  edtAppendGoodsName.Text := grdMain.Cells[2, grdMain.Row];
  edtAppendBizName.Clear;
  edtAppendBizCode.Clear;
  edtAppednBuyRate.Clear;
  rbBuyDivKind1.Checked := True;
  rbBuyDivKind3.Checked := False;
  edtAppendBizName.SetFocus;
end;

procedure TBM910.btnCancelClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  if Length(grdDetail.Cells[1, 1]) = 0 then Exit;

  if Application.MessageBox('조정내용을 취소하시겠습니까.?', '확인', MB_YESNO) = IDYES then begin
    grdMain.OnRowChanging(Sender, 0, grdMain.Row, Allow);
  end;
  grdMain.SetFocus;
end;

procedure TBM910.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM910.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  CodeFlag : TCodeFlag;
  xGoodsNameText : string;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.writer, g.price, '
             + '  p.name as pubname, z.name as bizname, s.stock_ea, s.return_ea, s.deli_ea '
             + 'from goods g, pub p, biz z, '
             + '    (select goodscode, sum(commit_ea+cashbuy_ea) as stock_ea, '
             + '       sum(return_ea) as return_ea, sum(deli_ea) as deli_ea '
             + '     from stock '
             + '     where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '     group by goodscode) s, '
             + '    (select pubcode, bizcode '
             + '     from main_biz '
             + '     where branchcode = ''' + MainForm.UserBranchCode + ''') mb '
             + 'where g.pubcode = p.pubcode '
             + '  and g.goodscode = s.goodscode(+) '
             + '  and g.pubcode = mb.pubcode(+) '
             + '  and mb.bizcode = z.bizcode(+) ';
    if Length(edtFindGoodsName.Text) <> 0 then begin
      xGoodsNameText := Code_Divergence(edtFindGoodsName.Text, CodeFlag);
      if CodeFlag = cd_ERROR then begin
        Application.MessageBox('도서명(코드)를 정확히 입력하세요!', '확인', MB_OK);
        Exit;
      end;
      case CodeFlag of
        cd_OLD, cd_INBOOK, cd_INGOODS :
          SQLText := SQLText + '  and g.goodscode = ''' + xGoodsNameText + ''' ';
        cd_Name : SQLText := SQLText + '  and g.name like ''%' + StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]) + '%'' ';
        cd_EAN8, cd_UPCA, cd_EAN13G, cd_EAN13B, cd_ISBN :
          SQLText := SQLText + '  and g.barcode = ''' + xGoodsNameText + ''' ';
        cd_MBOOKS :
          SQLText := SQLText + '  and g.barcode = ''' + xGoodsNameText + ''' ';
      end;
    end;

    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 2;
        Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
        edtFindGoodsName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('barcode').AsString;
          Cells[2, i] := FieldByName('goodsname').AsString;
          Cells[3, i] := FieldByName('pubname').AsString;
          Cells[4, i] := FieldByName('writer').AsString;
          Floats[5,i] := FieldByName('price').AsCurrency;
          Floats[6,i] := FieldByName('stock_ea').AsCurrency;
          Floats[7,i] := FieldByName('return_ea').AsCurrency;
          Floats[8,i] := FieldByName('deli_ea').AsCurrency;
          Cells[9, i] := FieldByName('bizname').AsString;

          Cells[15,i] := FieldByName('goodscode').AsString;
          Next;
        end;
        EndUpdate;
      end;
    end;
    grdMain.Row := 1;
    grdMain.OnRowChanging(Sender, 0, 1, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM910.btnRegistClick(Sender: TObject);
var
  i, aRow, xCheckIndex : integer;
  xPubBizCode, xCheckFlag : string;
  Allow : Boolean;
begin
  if Length(grdDetail.Cells[1, 1]) = 0 then Exit;

  if Application.MessageBox('재고조정을 등록하시겠습니까?', '확인', MB_YESNO) = IDNO then Exit;

  xPubBizCode := '00000';
  xCheckFlag := '3';
  aRow := grdMain.Row;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'select reg_index from stock_decision '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and pubbiz_code = ''' + xPubBizCode + ''' '
             + '  and check_div = ''' + xCheckFlag + ''' '
             + '  and deci_date  = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
             + 'order by reg_index ';
    with dm1.OraQuery3 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        xCheckIndex := 1;
      end else begin
        Last;
        xCheckIndex := FieldByName('reg_index').AsInteger + 1;
      end;
    end;

    with grdDetail do begin
      for i := 1 to RowCount-2 do begin
        if Cells[11, i] = '0' then Continue;

        SQLText := 'select * from stock_decision '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and deci_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
                 + '  and reg_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
                 + '  and reg_index = ' + IntToStr(xCheckIndex) + ' '
                 + '  and check_div = ''' + xCheckFlag + ''' '
                 + '  and PubBiz_code = ''' + xPubBizCode + ''' '
                 + '  and goodscode = ''' + Cells[13, i] + ''' '
                 + '  and bizcode = ''' + Cells[14, i] + ''' '
                 + '  and buydiv_Flag = ''' + Cells[12, i] + ''' '
                 + '  and buy_rate = ' + Cells[3, i] + ' ';
        with dm1.OraQuery5 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 0 then begin
            SQLText := 'insert into stock_decision '
                     + ' (branchcode, deci_date, reg_date, reg_index, check_div, pubbiz_code, '
                     + '  goodscode, bizcode, buydiv_flag, buy_rate, price, '
                     + '  stock_ea, real_ea, differ_ea, emp_no) '
                     + 'values ('
                     + ' ''' + MainForm.UserBranchCode + ''', '
                     + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                     + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                     + ' '   + IntToStr(xCheckIndex) + ', '
                     + ' ''' + xCheckFlag + ''', '
                     + ' ''' + xPubBizCode + ''', '
                     + ' ''' + Cells[13, i] + ''', '
                     + ' ''' + Cells[14, i] + ''', '
                     + ' ''' + Cells[12, i] + ''', '
                     + ' '   + Cells[3, i] + ', '
                     + ' '   + CurrToStr(grdMain.Floats[5, grdMain.Row]) + ', '
                     + ' '   + CurrToStr(Floats[5, i]) + ', '
                     + ' '   + CurrToStr(Floats[7, i]) + ', '
                     + ' '   + CurrToStr(Floats[9, i]) + ', '
                     + ' ''' + MainForm.UserCode + ''') ';
          end else begin
            SQLText := 'update stock_decision set '
                     + '  stock_ea = ' + CurrToStr(Floats[5, i]) + ', '
                     + '  real_ea = ' + CurrToStr(Floats[7, i]) + ', '
                     + '  differ_ea = ' + CurrToStr(Floats[9, i]) + ', '
                     + '  emp_no = ''' + MainForm.UserCode + ''' '
                     + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and deci_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
                     + '  and reg_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
                     + '  and reg_index = ' + IntToStr(xCheckIndex) + ' '
                     + '  and check_div = ''' + xCheckFlag + ''' '
                     + '  and PubBiz_code = ''' + xPubBizCode + ''' '
                     + '  and goodscode = ''' + Cells[13, i] + ''' '
                     + '  and bizcode = ''' + Cells[14, i] + ''' '
                     + '  and buydiv_Flag = ''' + Cells[12, i] + ''' '
                     + '  and buy_rate = ' + Cells[3, i] + ' ';
          end;
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;

      //--stock_summary
      SQLText := 'delete from stock_summary '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and goodscode = ''' + Cells[13, 1] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      SQLText := 'insert into stock_summary '
               + 'select branchcode, goodscode, '
               + '  sum(commit_ea+cashbuy_ea) sum1_ea, '
               + '  sum(commit_ea+cashbuy_ea+return_ea+deli_ea) sum2_ea '
               + 'from stock '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and goodscode = ''' + Cells[13, 1] + ''' '
               + 'group by branchcode, goodscode ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      dm1.OraSession1.Commit;
      Application.MessageBox('재고조정이 등록되었습니다.', '확인', MB_OK);
      grdMain.Floats[6, aRow] := grdDetail.Floats[7, RowCount-1];
      grdMain.OnRowChanging(Sender, 0, aRow, Allow);
    end;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('재고조정 등록을 실패하였습니다.', '확인', MB_OK);
  end;
  grdMain.SetFocus;
end;

procedure TBM910.btnStockAppendCancelClick(Sender: TObject);
begin
  StockAppendPanel.Visible := False;
end;

procedure TBM910.btnStockAppendClick(Sender: TObject);
begin
  with grdDetail do begin
    if Length(Cells[1, 1]) <> 0 then AddRow;
    BeginUpdate;
    Cells[0, RowCount-2] := IntToStr(RowCount-2);
    Cells[1, RowCount-2] := edtAppendBizName.Text;
    if rbBuyDivKind1.Checked then Cells[2, RowCount-2] := '위탁';
    if rbBuyDivKind3.Checked then Cells[2, RowCount-2] := '현매';
    Floats[3,RowCount-2] := StrToCurr(edtAppednBuyRate.Text);
    Floats[4,RowCount-2] := grdMain.Floats[5, grdMain.Row] * Floats[3, RowCount-2] * 0.01;
    Floats[5,RowCount-2] := 0;
    Floats[6,RowCount-2] := 0;
    Cells[7, RowCount-2] := '';
    Cells[8, RowCount-2] := '';
    Cells[9, RowCount-2] := '';
    Cells[10,RowCount-2] := '';

    Cells[11,RowCount-2] := '1';
    if rbBuyDivKind1.Checked then Cells[12, RowCount-2] := '1';
    if rbBuyDivKind3.Checked then Cells[12, RowCount-2] := '3';
    Cells[13,RowCount-2] := edtAppendGoodsCode.Text;
    Cells[14,RowCount-2] := edtAppendBizCode.Text;
    EndUpdate;
    Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
    Floats[6, RowCount-1] := ColumnSum(6, 1, RowCount-2);
    Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10,1, RowCount-2);
    FloatingFooter.invalidate;
    Row := 1;
    SetFocus;
  end;
  btnStockAppendCancel.OnClick(Self);
end;

procedure TBM910.edtAppednBuyRateExit(Sender: TObject);
begin
  //if Length(Trim(edtAppednBuyRate.Text)) = 0 then edtAppednBuyRate.Text := '0';
end;

procedure TBM910.edtAppendBizNameEnter(Sender: TObject);
begin
  edtAppendBizName.Clear;
  edtAppendBizCode.Clear;
end;

procedure TBM910.edtAppendBizNameExit(Sender: TObject);
begin
  if not edtAppendBizName.Modified then Exit;

  if Length(Trim(edtAppendBizCode.Text)) = 0 then begin
    edtAppendBizName.SetFocus;
    Exit;
  end;
end;

procedure TBM910.edtAppendBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtAppendBizName.Text)) = 0  then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from biz where name Like ''' + Trim(edtAppendBizName.Text) + '%'' ';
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
            Self.edtAppendBizName.Text := BizFind1.txtSelectName;
            Self.edtAppendBizCode.Text := BizFind1.txtSelectCode;
          end else begin
            Self.edtAppendBizName.Clear;
            Self.edtAppendBizCode.Clear;
          end;
          BizFind1.Free;
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM910.edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM910.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM910.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(10, 20);
  grdDetail.HideColumns(11, 31);
end;

procedure TBM910.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM910.FormShow(Sender: TObject);
var
  i , nIndex : integer;
begin
  StockAppendPanel.Visible := False;
  edtFindGoodsName.Clear;

  edtFindGoodsName.SetFocus;
end;

procedure TBM910.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 7 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM910.grdDetailCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  if ACol = 7 then begin
    //--if Value = '' then Value := '0';
    if Value <> '' then begin
      with grdDetail do begin
        BeginUpdate;
        Floats[8, ARow] := Floats[4, ARow] * Floats[7, ARow];
        Floats[9, ARow] := Floats[7, ARow] - Floats[5, ARow];
        Floats[10, ARow] := Floats[8, ARow] - Floats[6, ARow];
        Cells[11, ARow] := '3';
        EndUpdate;
        Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
        Floats[6, RowCount-1] := ColumnSum(6, 1, RowCount-2);
        Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
        Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
        Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
        Floats[10,RowCount-1] := ColumnSum(10,1, RowCount-2);
        FloatingFooter.invalidate;
      end;
    end;
  end;
end;

procedure TBM910.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2, 3]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4..10]) then HAlign := taRightJustify;
end;

procedure TBM910.grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 0) and (grdDetail.Floats[11, ARow] = 2) then aFont.color := clWindow;
end;

procedure TBM910.grdDetailGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if (ACol = 7) and (ARow > 0) then AEditor := edFloat;
end;

procedure TBM910.grdDetailKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  with grdDetail do begin
    if Col = 7 then begin
      if key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
        BeginUpdate;
        Floats[8, Row]:= Floats[4, Row] * Floats[7, Row];
        Floats[9, Row]:= Floats[7, Row] - Floats[5, Row];
        Floats[10, Row]:= Floats[8, Row] - Floats[6, Row];
        EndUpdate;
        Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
        Floats[6, RowCount-1] := ColumnSum(6, 1, RowCount-2);
        Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
        Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
        Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
        Floats[10,RowCount-1] := ColumnSum(10,1, RowCount-2);
        FloatingFooter.invalidate;
      end;
    end;
  end;
end;

procedure TBM910.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5..8]) then HAlign := taRightJustify;
end;

procedure TBM910.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM910.DetailDataFetch(iRow: Integer);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  lblMessage1.Caption := '도서명 : ' + grdMain.Cells[2, iRow] + '   '
                       + '출판사명 : ' + grdMain.Cells[3, iRow];

  GridClear(grdDetail);
  SQLText := 'select g.goodscode, z.name as bizname, z.bizcode, s.buydiv_flag, '
           + '  decode(s.buydiv_flag,1,''위탁'',2,''매절'',3,''현매'') as buydiv_text, '
           + '  s.buy_rate, (g.price*s.buy_rate*0.01) as buy_cost, '
           + '  (s.commit_ea+s.sellout_ea+s.cashbuy_ea) as stock_ea, '
           + '  (g.price*s.buy_rate*0.01*(s.commit_ea+s.sellout_ea+s.cashbuy_ea)) as stock_money '
           + 'from goods g, stock s, biz z '
           + 'where g.goodscode = s.goodscode '
           + '  and s.bizcode = z.bizcode '
           + '  and s.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and s.goodscode = ''' + grdMain.Cells[15, iRow] + ''' ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Application.MessageBox('미입고된 상품입니다.!', '확인', MB_OK);
      RowCount := 3;
      Exit;
    end else begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('bizname').asstring;
        Cells[2, i] := FieldByName('buydiv_text').asstring;
        Floats[3,i] := FieldByName('buy_rate').AsCurrency;
        Floats[4,i] := FieldByName('buy_cost').AsCurrency;
        Floats[5,i] := FieldByName('stock_ea').AsCurrency;
        Floats[6,i] := FieldByName('stock_money').AsCurrency;
        Cells[7, i] := '';
        Cells[8, i] := '';
        Cells[9, i] := '';
        Cells[10,i] := '';

        Cells[11,i] := '0'; //--Flag 0=기존재고 1=추가 2=삭제  3=수정
        Cells[12,i] := FieldByName('buydiv_flag').asstring;
        Cells[13,i] := FieldByName('goodscode').asstring;
        Cells[14,i] := FieldByName('bizcode').asstring;
        Next;
      end;
      EndUpdate;
    end;
    Cells[1,  RowCount-1] := '합  계';
    Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
    Floats[6, RowCount-1] := ColumnSum(6, 1, RowCount-2);
    Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10,1, RowCount-2);
    FloatingFooter.invalidate;
    Row := 1;
  end;
end;

end.
