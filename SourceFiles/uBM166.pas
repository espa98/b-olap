unit uBM166;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass,
  tmsAdvGridExcel;

type
  TBM166 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    grpbxKind1: TGroupBox;
    rbKind2: TRadioButton;
    rbKind3: TRadioButton;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    Label33: TLabel;
    combxOncate1: TComboBox;
    combxOncate2: TComboBox;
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
    Label2: TLabel;
    Label6: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    edtModifyPubName: TEdit;
    edtModifyGoodsName: TEdit;
    Panel4: TPanel;
    btnOrderModify: TButton;
    btnOrderModifyCancel: TButton;
    edtModifyQuty: TEdit;
    edtModifyPrice: TEdit;
    edtModifyOrderBranchCode: TEdit;
    edtModifyGoodsCode: TEdit;
    cmbbxOrderBranch: TComboBox;
    edtModifyOrderDate: TEdit;
    edtModifyBizName: TEdit;
    edtModifyBizCode: TEdit;
    lstbxModifyBiz: TListBox;
    GroupBox1: TGroupBox;
    rbKind1: TRadioButton;
    RadioButton1: TRadioButton;
    edtModifySpecialName: TEdit;
    edtModifyBuyRate: TEdit;
    edtModifyBranchName: TEdit;
    edtModifyBranchCode: TEdit;
    edtModifySpecialFlag: TEdit;
    cmbbxModifyDivName: TComboBox;
    edtModifyDivFlag: TEdit;
    Label22: TLabel;
    cmbbxOrderFlag: TComboBox;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report166: TfrxReport;
    StringDS166: TfrxUserDataSet;
    grdExcel: TAdvStringGrid;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure combxOncate1Change(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdDetailStockGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailHistoryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure combxOncate1KeyPress(Sender: TObject; var Key: Char);
    procedure lstbxModifyBizKeyPress(Sender: TObject; var Key: Char);
    procedure edtModifyBizNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtModifyBizNameExit(Sender: TObject);
    procedure edtModifyBizNameChange(Sender: TObject);
    procedure btnOrderModifyClick(Sender: TObject);
    procedure btnOrderModifyCancelClick(Sender: TObject);
    procedure rbKind2Click(Sender: TObject);
    procedure rbKind3Click(Sender: TObject);
    procedure cmbbxModifyDivNameChange(Sender: TObject);
    procedure cmbbxOrderBranchChange(Sender: TObject);
    procedure lstbxModifyBizDblClick(Sender: TObject);
    procedure edtModifyBizNameEnter(Sender: TObject);
    procedure Report166GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdMainCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    xBizSearchFlag : string;
    ArrayBizCode : array of string;
    StringArray : array of array of string;
    procedure GridPrint(xKind : integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure OncateChange(xKind: String);
  public
    { Public declarations }
  end;

var
  BM166: TBM166;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM166.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [5, 7] then Format.Format := '#,##0';
end;

procedure TBM166.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..4, 6, 8, 9] then ExportCellAsString := True;
  if GridCol in [5, 7] then ExportCellAsString := False;
end;

procedure TBM166.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM166.btnExcelClick(Sender: TObject);
var
  i : integer;
begin
  GridClear(grdExcel);
  grdExcel.BeginUpdate;
  for i := 1 to grdMain.RowCount-1 do begin
    if i > 1 then grdExcel.AddRow;
    grdExcel.Cells[0, grdExcel.RowCount-1] := grdMain.Cells[0, i];
    grdExcel.Cells[1, grdExcel.RowCount-1] := grdMain.Cells[19,i];
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdMain.Cells[1, i];
    grdExcel.Cells[3, grdExcel.RowCount-1] := grdMain.Cells[2, i];
    grdExcel.Cells[4, grdExcel.RowCount-1] := grdMain.Cells[3, i];
    grdExcel.Floats[5,grdExcel.RowCount-1] := grdMain.Floats[4,i];
    grdExcel.Cells[6, grdExcel.RowCount-1] := grdMain.Cells[5, i];
    grdExcel.Floats[7,grdExcel.RowCount-1] := grdMain.Floats[6,i];
    grdExcel.Cells[8, grdExcel.RowCount-1] := grdMain.Cells[7, i];
    grdExcel.Cells[9, grdExcel.RowCount-1] := grdMain.Cells[8, i];
  end;
  grdExcel.EndUpdate;

  ExcelExport1(grdExcel, AdvGridExcelIO1);
  grdMain.Row := 1;
  grdMain.SetFocus;
end;

procedure TBM166.btnFindClick(Sender: TObject);
var
  i : integer;
  xKind, xSpecialFlag : string;
begin
  if rbKind2.Checked then xKind := '1';
  if rbKind3.Checked then xKind := '4';

  GridClear(grdMain);
  try
    SQLText := 'select g.name as goodsname, g.goodscode, g.barcode, p.name as pubname, b.name as bizname, '
             + '  g.writer, g.price, o.goods_ea, o.order_flag, o.special_flag, o.buydiv_flag, '
             + '  to_date(o.order_date,''yyyy-mm-dd'') as order_date, o.bizcode, o.buy_rate, o.order_branchcode '
             + 'from orders o, goods g, pub p, biz b '
             + 'where o.orderstate_flag = ''1'' '
             + '  and o.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and g.pubcode = p.pubcode '
             + '  and o.goodscode = g.goodscode '
             + '  and o.bizcode = b.bizcode '
             {
             + '  and g.oncate1_code = ''' + Format('%2.2d', [Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])]) + ''' ';
    if combxOncate2.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '  and g.oncate2_code = ''' + Format('%2.2d', [Integer(combxOncate2.Items.Objects[combxOncate2.ItemIndex])]) + ''' ';
    end;
    SQLText := SQLText
             }
             + 'order by pubname, goodsname ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if recordcount = 0 then begin
        Application.MessageBox('검색조건에 맞는 주문서가 존재하지 않습니다',ddcaution,mb_ok);
        //==combxOncate1.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount+1;
      end;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := inttostr(i);
        Cells[1, i] := fieldbyname('goodsname').asstring;
        Cells[2, i] := fieldbyname('pubname').asstring;
        Cells[3, i] := fieldbyname('writer').asstring;
        Floats[4,i] := fieldbyname('price').ascurrency;
        Cells[5, i] := fieldbyname('bizname').asstring;
        Floats[6,i] := fieldbyname('goods_ea').ascurrency;
        case strtoint(fieldbyname('order_flag').asstring) of
          1 : Cells[7, i] := 'FaxServer';
          2 : Cells[7, i] := 'E-Mail';
          3 : Cells[7, i] := 'Fax';
          4 : Cells[7, i] := 'Tel';
        end;
        AddButton(8, i, 32, 19, '수정', AdvGrid.haCenter, AdvGrid.vaCenter);
        AddButton(9, i, 32, 19, '삭제', AdvGrid.haCenter, AdvGrid.vaCenter);

        Cells[10, i] := fieldbyname('goodscode').asstring;
        Cells[11, i] := fieldbyname('special_flag').asstring;
        Cells[12, i] := fieldbyname('buydiv_flag').asstring;
        Floats[13,i] := fieldbyname('goods_ea').ascurrency;
        Cells[14, i] := fieldbyname('bizcode').asstring;
        Cells[15, i] := fieldbyname('order_date').asstring;
        Cells[16, i] := fieldbyname('buy_rate').asstring;
        Cells[17, i] := fieldbyname('order_branchcode').asstring;
        Cells[18, i] := fieldbyname('order_flag').asstring;
        Cells[19, i] := fieldbyname('barcode').asstring;
        Next;
      end;
      EndUpdate;
    end;
    grdMain.Row := 1;
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM166.btnOrderModifyCancelClick(Sender: TObject);
begin
  OrderGoodsPanel.Visible := False;
  MainPanel.Enabled := True;
  grdMain.SetFocus;
end;

procedure TBM166.btnOrderModifyClick(Sender: TObject);
begin
  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'update orders set '
             + '  buydiv_flag = ''' + edtModifyDivFlag.Text + ''', '
             + '  bizcode = ''' + edtModifyBizCode.Text + ''', '
             + '  goods_ea = ' + Remove_Comma(edtModifyQuty.Text) + ', '
             + '  buy_rate = ' + Remove_Comma(edtModifyBuyRate.Text) + ', '
             + '  order_branchcode = ''' + edtModifyOrderBranchCode.Text + ''', '
             + '  order_flag = ''' + IntToStr(cmbbxOrderFlag.ItemIndex+1) + ''' '
             + 'where branchcode = ''' + edtModifyBranchCode.Text + ''' '
             + '  and goodscode = ''' + edtModifyGoodsCode.Text + ''' '
             + '  and special_flag = ''' + edtModifySpecialFlag.Text + ''' '
             + '  and buydiv_flag = ''' + edtModifyDivFlag.Text + ''' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    //--Application.MessageBox('주문이 수정되었습니다', '확인', MB_OK);
    with grdMain do begin
      BeginUpdate;
      Cells[5, Row] := edtModifyBizName.Text;
      Cells[6, Row] := Add_Comma(Remove_Comma(edtModifyQuty.Text));
      case cmbbxOrderFlag.ItemIndex of
        0 : Cells[7, Row] := 'FaxServer';
        1 : Cells[7, Row] := 'E-Mail';
        2 : Cells[7, Row] := 'Fax';
        3 : Cells[7, Row] := 'Tel';
      end;
      AddButton(8, Row, 32, 19, '수정', AdvGrid.haCenter, AdvGrid.vaCenter);
      AddButton(9, Row, 32, 19, '삭제', AdvGrid.haCenter, AdvGrid.vaCenter);

      Cells[12, Row] := edtModifyDivFlag.Text;
      Cells[13, Row] := Add_Comma(Remove_Comma(edtModifyQuty.Text));
      Cells[14, Row] := edtModifyBizCode.Text;
      Cells[16, Row] := Add_Comma(Remove_Comma(edtModifyBuyRate.Text));
      Cells[17, Row] := edtModifyOrderBranchCode.Text;
      Cells[18, Row] := IntToStr(cmbbxOrderFlag.ItemIndex+1);
      EndUpdate;
    end;
    btnOrderModifyCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('주문 수정이 실패하였습니다', '확인', MB_OK);
  end;
end;

procedure TBM166.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM166.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM166.cmbbxModifyDivNameChange(Sender: TObject);
begin
  case cmbbxModifyDivName.ItemIndex of
    0 : edtModifyDivFlag.Text := '1';
    1 : edtModifyDivFlag.Text := '3';
  end;
end;

procedure TBM166.cmbbxOrderBranchChange(Sender: TObject);
begin
  edtModifyOrderBranchCode.Text := IntToStr(Integer(cmbbxOrderBranch.Items.Objects[cmbbxOrderBranch.ItemIndex]));
end;

procedure TBM166.combxOncate1Change(Sender: TObject);
var
  i : integer;
  xKind : string;
begin
  if rbKind2.Checked then xKind := '1';
  if rbKind3.Checked then xKind := '4';

  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + xKind + ''' '
           + '  and oncate1_code = ''' + format('%2.2d', [Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])]) + ''' '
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

procedure TBM166.combxOncate1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    xBizSearchFlag := 'N';
    if Sender = edtModifyBizName then lstbxModifyBiz.Visible := False;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM166.edtModifyBizNameChange(Sender: TObject);
var
  i : integer;
begin
  if not edtModifyBizName.Modified then Exit;

  if not lstbxModifyBiz.Visible then begin
    lstbxModifyBiz.Visible := True;
    lstbxModifyBiz.Left := edtModifyBizName.Left;
    lstbxModifyBiz.Top := edtModifyBizName.Top + edtModifyBizName.Height;
    lstbxModifyBiz.Height := 60;
    lstbxModifyBiz.Width := edtModifyBizName.Width;
  end;

  SQLText := 'select name, bizcode '
           + 'from biz '
           + 'where name like ''%' + edtModifyBizName.Text + '%'' '
           + '  and rownum < 11 '
           + 'order by name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxModifyBiz.Clear;
    SetLength(ArrayBizCode, RecordCount);
    i := 0;
    while not EOF do begin
      lstbxModifyBiz.Items.Add(fieldbyname('name').asstring);
      ArrayBizCode[i] := fieldbyname('bizcode').asstring;
      Inc(i);
      Next;
    end;
  end;
end;

procedure TBM166.edtModifyBizNameEnter(Sender: TObject);
begin
  xBizSearchFlag := 'Y';
end;

procedure TBM166.edtModifyBizNameExit(Sender: TObject);
var
  i, n : integer;
begin
  if (not edtModifyBizName.Modified) or (xBizSearchFlag = 'Y') then Exit;

  SQLText := 'select bizcode, name from biz where name like ''' + edtModifyBizName.Text + '%'' ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtModifyBizName.Text := FieldByName('name').AsString;
      edtModifyBizCode.Text := FieldByName('bizcode').AsString;
    end else begin
      BizFind1 := TBizFind1.Create(Self);
      try
        BizFind1.txtSelectName := edtModifyBizName.Text;
        BizFind1.ShowModal;
      finally
        if BizFind1.ModalResult = mrOk then begin
          edtModifyBizName.Text := BizFind1.txtSelectName;
          edtModifyBizCode.Text := BizFind1.txtSelectCode;
        end else begin
          edtModifyBizName.Clear;
          edtModifyBizCode.Clear;
        end;
        BizFind1.Free;
      end;
    end;
  end;

  if edtModifyBizCode.Text = '' then begin
    edtModifyBizName.SetFocus;
    Exit;
  end;

  //--OrderBranch
  SQLText := 'select * from bizde '
           + 'where branchcode = ''' + edtModifyBranchCode.Text + ''' '
           + '  and bizcode = ''' + edtModifyBizCode.Text + ''' ';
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
      edtModifyOrderBranchCode.Text := FieldByName('order_branch').AsString;
    end else begin
      cmbbxOrderBranch.ItemIndex := 0;
      edtModifyOrderBranchCode.Clear;
    end;
  end;

  SQLText := 'select * from bizde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode  = ''' + edtModifyBizCode.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      if FieldByName('bizstop_flag').AsString = '1' then begin
        if Application.MessageBox('선택하신 거래처는 거래정지 거래처입니다.'+#13+#13+'주문 거래처로 선택하시려면 확인을 누르십시요.', '확인', MB_OKCANCEL) = IDCANCEL then begin
          edtModifyBizName.SetFocus;
        end;
      end;
    end;
  end;
end;

procedure TBM166.edtModifyBizNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxModifyBiz.Visible = True then begin
                lstbxModifyBiz.ItemIndex := 0;
                lstbxModifyBiz.SetFocus;
              end;
  end;
end;

procedure TBM166.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM166.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(10, 20);
end;

procedure TBM166.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM166.FormShow(Sender: TObject);
var
  xKind : string;
begin
  {
  rbKind2.Checked := True;
  rbKind3.Checked := False;

  if rbKind2.Checked then xKind := '1';
  if rbKind3.Checked then xKind := '4';

  OncateChange(xKind);

  combxOncate1.SetFocus;
  }
end;

procedure TBM166.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM166.grdDetailHistoryGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..7]) then HAlign := taCenter;
end;

procedure TBM166.grdDetailStockGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then HAlign := taLeftJustify;
  if (ARow > 0) and (ACol in [1..6]) then HAlign := taCenter;
end;

procedure TBM166.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  i, n : integer;
begin
  grdMain.Row := ARow;
  if (ARow > 0) and (ACol = 8) then begin
    MainPanel.Enabled := False;
    OrderGoodsPanel.Visible := True;
    OrderGoodsPanel.Top := 188;
    OrderGoodsPanel.Left := 340;

    edtModifyBranchCode.Text := MainForm.UserBranchCode;
    SQLText := 'select * from branch where branchcode = ''' + edtModifyBranchCode.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtModifyBranchName.Text := FieldByName('name').AsString;
      end;
    end;

    edtModifyOrderDate.Text := grdMain.Cells[15, ARow];
    edtModifySpecialName.Text := '일반';
    edtModifySpecialFlag.Text := grdMain.Cells[11, ARow];
    edtModifyGoodsName.Text := grdMain.Cells[1, ARow];
    edtModifyGoodsCode.Text := grdMain.Cells[10, ARow];
    rbKind1.Checked := True;
    SQLText := 'select * from goods where goodscode = ''' + edtModifyGoodsCode.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        if FieldByName('book_or_not').AsString = '1' then rbKind2.Checked := True;
        edtModifyPrice.Text := Add_Comma(FieldByName('price').AsString);
      end else begin
        edtModifyPrice.Text := '0';
      end;
    end;
    edtModifyPubName.Text := grdMain.Cells[2, ARow];

    edtModifyDivFlag.Text := grdMain.Cells[12, ARow];
    case grdMain.Ints[12, ARow] of
      1 : cmbbxModifyDivName.ItemIndex := 0;
      3 : cmbbxModifyDivName.ItemIndex := 1;
    end;
    edtModifyBuyRate.Text := Add_Comma(Remove_Comma(grdMain.Cells[16, ARow]));
    edtModifyQuty.Text := Add_Comma(Remove_Comma(grdMain.Cells[6, ARow]));
    cmbbxOrderFlag.ItemIndex := StrToInt(grdMain.Cells[18, ARow])-1;

    SQLText := 'select * from biz where bizcode = ''' + grdMain.Cells[14, grdMain.Row] + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtModifyBizName.Text := FieldByName('name').AsString;
        edtModifyBizCode.Text := FieldByName('bizcode').AsString;
      end else begin
        edtModifyBizName.Clear;
        edtModifyBizCode.Clear;
      end;
    end;

    edtModifyOrderBranchCode.Text := grdMain.Cells[17, ARow];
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
          if FieldByName('branchcode').AsString = edtModifyOrderBranchCode.Text then n := i;
          Next;
        end;
      end;
    end;
    cmbbxOrderBranch.ItemIndex := n;

    edtModifyQuty.SetFocus;
  end;

  if (ARow > 0) and (ACol = 9) then begin
    if Application.MessageBox('삭제 하시겠습니까?'+#13+#13+'삭제하시려면 확인 버튼을 누르십시요', '확인', MB_OKCANCEL) = IDCANCEL then
      Exit;

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'delete from orders '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and goodscode = ''' + grdMain.Cells[10, ARow] + ''' '
               + '  and special_flag = ''' + grdMain.Cells[11, ARow] + ''' '
                + '  and buydiv_flag = ''' + grdMain.Cells[12, ARow] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
         SQL.Clear;
         SQL.Text := SQLText;
         ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('주문이 삭제되었습니다.', '확인', MB_OK);
       btnFind.OnClick(Self);
      grdMain.SetFocus;
    except
       dm1.OraSession1.Rollback;
      Application.MessageBox('주문 삭제를 실패하였습니다', '확인', MB_OK);
    end;
  end;
end;

procedure TBM166.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (Acol in [8, 9]) and (ARow > 0) and (Length(grdMain.Cells[0, ARow]) > 0)then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM166.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [0..7] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM166.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(10, 20);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(10, 20);
    AutoNumberCol(0);
  end;
end;

procedure TBM166.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6]) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol in [7..9]) then HAlign := taCenter;
end;

procedure TBM166.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0, 4, 6 : AStyle := ssFinancial;
    1..3, 5, 7 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM166.GridPrint(xKind: integer);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 8, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[4, i];
      StringArray[5, aIndex] := Cells[5, i];
      StringArray[6, aIndex] := Cells[6, i];
      StringArray[7, aIndex] := Cells[7, i];
    end;

    StringDS166.RangeEnd := reCount;
    StringDS166.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report166.ShowReport;
    end else if xKind = 2 then begin
      Report166.PrepareReport();
      Report166.Print;
    end;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM166.lstbxModifyBizDblClick(Sender: TObject);
begin
  xBizSearchFlag := 'N';
  edtModifyBizName.Text := lstbxModifyBiz.Items.Strings[lstbxModifyBiz.ItemIndex];
  edtModifyBizCode.Text := ArrayBizCode[lstbxModifyBiz.ItemIndex];
  lstbxModifyBiz.Visible := False;
  cmbbxOrderBranch.SetFocus;

  SQLText := 'select * from bizde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode  = ''' + edtModifyBizCode.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      if FieldByName('bizstop_flag').AsString = '1' then begin
        if Application.MessageBox('선택하신 거래처는 거래정지 거래처입니다.'+#13+#13+'주문 거래처로 선택하시려면 확인을 누르십시요.', '확인', MB_OKCANCEL) = IDCANCEL then begin
          edtModifyBizName.SetFocus;
        end;
      end;
    end;
  end;
end;

procedure TBM166.lstbxModifyBizKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxModifyBiz.OnDblClick(Self);
  end;
end;

procedure TBM166.OncateChange(xKind: String);
var i : integer;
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
           + '  and oncate1_code = ''' + Format('%2.2d', [Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])]) + ''' '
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

procedure TBM166.rbKind2Click(Sender: TObject);
var
  xKind : string;
begin
  xKind := '4';
  if rbKind2.Checked then OncateChange(xKind);
end;

procedure TBM166.rbKind3Click(Sender: TObject);
var
  xKind : string;
begin
  xKind := '4';
  if rbKind3.Checked then OncateChange(xKind);
end;

procedure TBM166.Report166GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then Value := '주문지점 : ' + MainForm.UserBranchName;
  if CompareText(VarName, 'kind2') = 0 then Value := '분 류 명 : ' + combxOncate1.Text + ' > ' + combxOncate2.Text;
  if CompareText(VarName, 'branchname') = 0 then Value := '';
  if CompareText(VarName, 'printdate') = 0 then Value := HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS166.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[1][StringDS166.RecNo];
  if CompareText(VarName, 'pname') = 0 then Value := StringArray[2][StringDS166.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS166.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS166.RecNo];
  if CompareText(VarName, 'bname') = 0 then Value := StringArray[5][StringDS166.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[6][StringDS166.RecNo];
  if CompareText(VarName, 'send') = 0 then Value := StringArray[7][StringDS166.RecNo];
end;

procedure TBM166.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
