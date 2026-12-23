unit uBM142;

interface

uses
  GUnit, ShellAPI, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass;

type
  TBM142 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    lblBranchName: TLabel;
    BottomPanel: TPanel;
    btnRegist: TLMDButton;
    btnRegist2: TLMDButton;
    btnClose: TLMDButton;
    Label1: TLabel;
    BM142PopupMenu: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    N1: TMenuItem;
    lblBizCount: TLabel;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    edtFindCode: TEdit;
    edtFindGoodsName: TEdit;
    edtFindPubName: TEdit;
    edtFindWriter: TEdit;
    chkbxGoodsNameInclude: TCheckBox;
    Label3: TLabel;
    GroupBox1: TGroupBox;
    chkbxPubDate: TCheckBox;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label4: TLabel;
    GroupBox2: TGroupBox;
    chkbxOnCate: TCheckBox;
    combxOncate1: TComboBox;
    combxOncate2: TComboBox;
    Label6: TLabel;
    chkbxStockZero: TCheckBox;
    chkbxSoldoutFlag: TCheckBox;
    btnFind: TLMDButton;
    btnClear: TLMDButton;
    lblLocation: TLabel;
    lstbxFindGoodsName: TListBox;
    combxKind: TComboBox;
    N2: TMenuItem;
    mnuGoodsOrder: TMenuItem;
    N3: TMenuItem;
    mnuUnionGoods: TMenuItem;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report142: TfrxReport;
    StringDS142: TfrxUserDataSet;
    chkbxBranchSearch: TCheckBox;
    LocateChangePanel: TLMDSimplePanel;
    Label10: TLabel;
    lblManageLabel: TLabel;
    Label12: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label18: TLabel;
    edtLocate1Code: TEdit;
    Panel3: TPanel;
    btnLocatePanelRegist: TButton;
    btnLocatePanelCancel: TButton;
    edtLocate2Code: TEdit;
    edtLocate3Code: TEdit;
    lblGoodsName: TLabel;
    lblPubName: TLabel;
    lblGoodsPrice: TLabel;
    btnLocateChange: TLMDButton;
    edtLocateGoodscode: TEdit;
    edtLocate1Name: TEdit;
    edtLocate2Name: TEdit;
    edtLocate3Name: TEdit;
    btnLocate1Delete: TBitBtn;
    btnLocate2Delete: TBitBtn;
    btnLocate3Delete: TBitBtn;
    lblLayerName1: TLabel;
    lblLayerName2: TLabel;
    lblLayerName3: TLabel;
    btnExcelSave: TLMDButton;
    lblSalePrice: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnRegistClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure chkbxPubDateClick(Sender: TObject);
    procedure chkbxOnCateClick(Sender: TObject);
    procedure combxOncate1Change(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure edtFindGoodsNameChange(Sender: TObject);
    procedure lstbxFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnRegist2Click(Sender: TObject);
    procedure edtFindGoodsNameExit(Sender: TObject);
    procedure combxKindChange(Sender: TObject);
    procedure mnuGoodsOrderClick(Sender: TObject);
    procedure mnuUnionGoodsClick(Sender: TObject);
    procedure lstbxFindGoodsNameDblClick(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure MenuItem2Click(Sender: TObject);
    procedure Report142GetValue(const VarName: string; var Value: Variant);
    procedure MenuItem1Click(Sender: TObject);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdMainCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure edtFindCodeEnter(Sender: TObject);
    procedure edtFindPubNameEnter(Sender: TObject);
    procedure edtFindWriterEnter(Sender: TObject);
    procedure btnLocateChangeClick(Sender: TObject);
    procedure btnLocatePanelCancelClick(Sender: TObject);
    procedure edtLocate1CodeKeyPress(Sender: TObject; var Key: Char);
    procedure edtLocate2CodeKeyPress(Sender: TObject; var Key: Char);
    procedure edtLocate3CodeKeyPress(Sender: TObject; var Key: Char);
    procedure btnLocate1DeleteClick(Sender: TObject);
    procedure btnLocatePanelRegistClick(Sender: TObject);
    procedure btnLocate2DeleteClick(Sender: TObject);
    procedure btnLocate3DeleteClick(Sender: TObject);
    procedure edtLocate1CodeKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtLocate2CodeKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtLocate3CodeKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnExcelSaveClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    procedure InitDataFetch;
    procedure DetailDataFetch(iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure OnCate1_Display;
    procedure OnCate2_Display;
  public
    { Public declarations }
  end;

var
  BM142: TBM142;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, uDataUnit, GUnit_3, GUnit_4, uBM143, uBM161, uGoodsDetail;

procedure TBM142.btnRegist2Click(Sender: TObject);
begin
  BM143 := TBM143.Create(self);
  try
    BM143.FormStyle := fsNormal;
    BM143.Visible := False;
    BM143.InputKind := 'Copy';
    BM143.CopyGoodsCode := grdMain.Cells[12, grdMain.Row];
    BM143.ShowModal;
  finally
    BM143.free;
    btnFind.OnClick(Self);
  end;
end;

procedure TBM142.btnRegistClick(Sender: TObject);
begin
  BM143 := TBM143.Create(self);
  try
    BM143.FormStyle := fsNormal;
    BM143.Visible := False;
    BM143.InputKind := 'New';
    BM143.CopyGoodsCode := '';
    BM143.ShowModal;
  finally
    BM143.free;
    btnFind.OnClick(Self);
  end;
end;

procedure TBM142.chkbxOnCateClick(Sender: TObject);
begin
  if combxKind.ItemIndex = -1 then begin
    Application.MessageBox('도서 또는 문구를 선택하셔야 합니다.', '확인', MB_OK);
    combxKind.SetFocus();
    Exit;
  end;

  if chkbxOnCate.Checked then begin
    combxOncate1.Enabled := True;
    combxOncate2.Enabled := True;
    OnCate1_Display;
    OnCate2_Display;
  end else begin
    combxOncate1.Clear;
    combxOncate2.Clear;
    combxOncate1.Enabled := False;
    combxOncate2.Enabled := False;
  end;
end;

procedure TBM142.chkbxPubDateClick(Sender: TObject);
begin
  if chkbxPubDate.Checked then begin
    dtpFromDate.Enabled := True;
    dtpToDate.Enabled := True;
    dtpFromDate.Date := Now()-7;
    dtpToDate.Date := Now();
  end else begin
    dtpFromDate.Enabled := False;
    dtpToDate.Enabled := False;
  end;
end;

procedure TBM142.combxKindChange(Sender: TObject);
begin
  if chkbxOnCate.Checked then begin
    chkbxOnCate.Checked := False;
    chkbxOnCate.Checked := True;
  end;
end;

procedure TBM142.combxOncate1Change(Sender: TObject);
begin
  OnCate2_Display;
end;

procedure TBM142.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM142.btnExcelSaveClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  grdMain.UnHideColumns(12, 15);
  ExcelExport2(grdMain, AdvGridExcelIO1, '도서현황');
  grdMain.HideColumns(12, 15);
  grdMain.SetFocus;
end;

procedure TBM142.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
  CodeFlag : TCodeFlag;
  BarcodeString, TrimMaskString1, TrimMaskString2 : string;
begin
  lstbxFindGoodsName.Visible := False;

  if (Length(Trim(edtFindCode.Text)) = 0) and (Length(Trim(edtFindGoodsName.Text)) = 0) and
     (Length(Trim(edtFindPubName.Text)) = 0) and (Length(Trim(edtFindWriter.Text)) = 0) and
     (not chkbxPubDate.Checked) and (not chkbxOnCate.Checked) then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindGoodsName.SetFocus();
    Exit;
  end;

  TrimMaskString1 := StringReplace(TrimMask(edtFindGoodsName.Text),'''','''''',[rfReplaceAll]);
  TrimMaskString2 := StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]);

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select g.goodscode, g.barcode, g.goodsname, g.writer, g.price, g.soldout_flag, '
             + '  g.pub_date, g.reg_date, g.pubcode, g.pubname, g.book_or_not, o1.oncate1_code, o1.oncate1_name, '
             + '  o2.oncate2_code, o2.oncate2_name, sm.first_instockdate, sm.last_orderdate, '
             + '  nvl(lg.stand1_info, '''') as stand1_info, nvl(lg.stand2_info, '''') as stand2_info, nvl(lg.stand3_info, '''') as stand3_info, '
             + '  nvl(s.stock_ea, 0) as stock_ea, nvl(sr.wcost_or_rprice, 0) as wcost_or_rprice, nvl(sr.event_price, 0) as event_price '
             + 'from '
             + ' (select g.goodscode, g.barcode, g.name as goodsname, g.writer, g.price, '
             + '    g.soldout_flag, g.pub_date, g.reg_date, p.pubcode, p.name as pubname, '
             + '    g.oncate1_code, g.oncate2_code, g.book_or_not '
             + '  from goods g, pub p '
             + '  where g.use_flag = ''Y'' '
             + '    and g.pubcode = p.pubcode ';
    if combxKind.ItemIndex <> -1 then begin
      SQLText := SQLtext + ' and g.book_or_not = ''' + IntToStr(combxKind.ItemIndex+1) + ''' ';
    end;
    if Length(Trim(edtFindCode.Text)) <> 0 then begin
      BarcodeString := Code_Divergence(Trim(edtFindCode.Text), CodeFlag);
      if CodeFlag = cd_ERROR then begin
        Application.MessageBox('도서코드를 정확히 입력하세요.', '확인', MB_OK);
        Screen.Cursor := crDefault;
        edtFindCode.SetFocus;
        Exit;
      end;
      if CodeFlag = cd_INBOOK then begin
        SQLText := SQLText
                 + '  and g.goodscode = ''' + BarcodeString + ''' ';
      end else if CodeFlag = cd_MBOOKS then begin
        SQLText := SQLText
                 + '  and g.goodscode = ''' + BarcodeString + ''' ';
      end else begin
        SQLText := SQLText
                 + '  and g.barcode = ''' + BarcodeString + ''' ';
      end;
    end;
    if Length(Trim(edtFindGoodsName.Text)) <> 0 then begin
      if chkbxGoodsNameInclude.Checked then begin
        SQLText := SQLText
                 + '  and (replace(upper(g.name),'' '','''') like ''%' + TrimMaskString1 + '%'' or g.name like ''%' + TrimMaskString2 + '%'') ';
      end else begin
        SQLText := SQLText
                 + '  and (replace(upper(g.name),'' '','''') like ''' + TrimMaskString1 + '%'' or g.name like ''' + TrimMaskString2 + '%'') ';
      end;
    end;
    if Length(Trim(edtFindPubName.Text)) <> 0 then begin
      SQLText := SQLtext
               + '    and p.name like ''%' + StringReplace(edtFindPubName.Text,'''','''''',[rfReplaceAll]) + '%'' ';
    end;
    if Length(Trim(edtFindWriter.Text)) <> 0 then begin
      SQLText := SQLtext
               + '    and g.writer like ''%' + StringReplace(edtFindWriter.Text,'''','''''',[rfReplaceAll]) + '%'' ';
    end;
    if chkbxSoldoutFlag.Checked then begin
      SQLText := SQLtext
               + '    and g.soldout_flag <> ''1'' ';
    end;
    if chkbxPubDate.Checked then begin
      SQLText := SQLtext
               + '    and g.pub_date between ''' + FormatDateTime('yyyymmdd', dtpFromDate.Date) + ''' and ''' + FormatDateTime('yyyymmdd', dtpToDate.Date) + ''' ';
    end;
    if chkbxOnCate.Checked then begin
      SQLText := SQLtext + ' and g.oncate1_code = ''' + Format('%2.2d', [Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])]) + ''' ';
      if combxOncate2.ItemIndex <> 0 then begin
        SQLText := SQLtext + ' and g.oncate2_code = ''' + Format('%2.2d', [Integer(combxOncate2.Items.Objects[combxOncate2.ItemIndex])]) + ''' ';
      end;
    end;
    SQLText := SQLText
             + ' ) g, '
             + ' (select * from onlinecategory1 where oncate_kind = ''' + IntToStr(combxKind.ItemIndex+1) + ''') o1, '
             + ' (select * from onlinecategory2 where oncate_kind = ''' + IntToStr(combxKind.ItemIndex+1) + ''') o2, '
             + ' (select * from stockmanage where branchcode = ''' + MainForm.UserBranchCode + ''') sm, '
             + '  (select goodscode, max(layer_name) as layer_name, max(stand1_info) as stand1_info, max(stand2_info) as stand2_info, max(stand3_info) as stand3_info '
             + '   from '
             + '    (select lg.goodscode, lb.layer_name, '
             + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand1_info, '
             + '       '''' as  stand2_info, '''' as  stand3_info '
             + '     from locate_base lb, locate_goods lg '
             + '     where lb.branchcode = lg.branchcode '
             + '       and lb.locate_code = lg.locate1_code '
             + '       and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    union all '
             + '     select lg.goodscode, '''' as layer_name, '''' as stand1_info, '
             + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand2_info, '
             + '      '''' as  stand3_info '
             + '     from locate_base lb, locate_goods lg '
             + '     where lb.branchcode = lg.branchcode '
             + '       and lb.locate_code = lg.locate2_code '
             + '       and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    union all '
             + '     select lg.goodscode, '''' as layer_name, '''' as  stand1_info, '''' as  stand2_info, '
             + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand3_info '
             + '     from locate_base lb, locate_goods lg '
             + '     where lb.branchcode = lg.branchcode '
             + '       and lb.locate_code = lg.locate3_code '
             + '       and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    ) '
             + '   group by goodscode) lg, '
             + ' (select goodscode, sum(commit_ea+sellout_ea+cashbuy_ea) as stock_ea '
             + '  from stock '
             + '  where branchcode = ''' + MainForm.UserBranchCode + ''' ';
    if chkbxStockZero.Checked then begin
      SQLtext := SQLText
               + '  and (commit_ea+sellout_ea+cashbuy_ea) <> 0 '
    end;
    SQLText := SQLText
             + '  group by goodscode) s, '
             + ' (select * from goodsrate where branchcode = ''' + MainForm.UserBranchCode + ''') sr ';
    if chkbxStockZero.Checked then begin
      SQLText := SQLText
             + 'where g.book_or_not = o1.oncate_kind(+) '
             + '  and g.oncate1_code = o1.oncate1_code(+) '
             + '  and g.book_or_not = o2.oncate_kind(+) '
             + '  and g.oncate1_code = o2.oncate1_code(+) '
             + '  and g.oncate2_code = o2.oncate2_code(+) '
             + '  and g.goodscode = sm.goodscode(+) '
             + '  and g.goodscode = s.goodscode '
             + '  and g.goodscode = sr.goodscode(+) '
             + '  and g.goodscode = lg.goodscode(+) '
             + 'order by goodsname, pubname, writer, price desc ';
    end else begin
      SQLText := SQLText
             + 'where g.book_or_not = o1.oncate_kind(+) '
             + '  and g.oncate1_code = o1.oncate1_code(+) '
             + '  and g.book_or_not = o2.oncate_kind(+) '
             + '  and g.oncate1_code = o2.oncate1_code(+) '
             + '  and g.oncate2_code = o2.oncate2_code(+) '
             + '  and g.goodscode = sm.goodscode(+) '
             + '  and g.goodscode = s.goodscode(+) '
             + '  and g.goodscode = sr.goodscode(+) '
             + '  and g.goodscode = lg.goodscode(+) '
             + 'order by goodsname, pubname, writer, price desc ';
    end;

    //--ShowMessage(SQLText);
    Screen.Cursor := crSQLWait;
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        InitDataFetch;
      end else begin
        Screen.Cursor := crDefault;
        Application.MessageBox('조회하신 도서가 존재하지 않습니다.', '확인', MB_OK);
        edtFindGoodsName.SetFocus;
        Exit;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    grdMain.OnRowChanging(grdMain, 0, 2, Allow);
  end;
end;

procedure TBM142.btnLocate1DeleteClick(Sender: TObject);
begin
  edtLocate1Code.Text := edtLocate2Code.Text;
  edtLocate1Name.Text := edtLocate2Name.Text;
  edtLocate2Code.Text := edtLocate3Code.Text;
  edtLocate2Name.Text := edtLocate3Name.Text;
  edtLocate3Code.Text := '';
  edtLocate3Name.Text := '';

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'select * from locate_goods '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        SQLText := 'insert into locate_goods (branchcode, goodscode, locate1_code, locate2_code, locate3_code) '
                 + ' values('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + edtLocateGoodscode.Text + ''', '
                 + ' ''' + edtLocate1Code.Text + ''', '
                 + ' ''' + edtLocate2Code.Text + ''', '
                 + ' ''' + edtLocate3Code.Text + ''')';
      end else begin
        SQLText := 'update locate_goods set '
                 + '  locate1_code = ''' + edtLocate1Code.Text + ''', '
                 + '  locate2_code = ''' + edtLocate2Code.Text + ''', '
                 + '  locate3_code = ''' + edtLocate3Code.Text + ''' '
                 + 'where branchcode = ''' + MainForm.UserBranchCode  + ''' '
                 + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
      end;
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
    dm1.OraSession1.Commit;
  except
    dm1.OraSession1.Rollback;
  end;
end;

procedure TBM142.btnLocate2DeleteClick(Sender: TObject);
begin
  edtLocate2Code.Text := edtLocate3Code.Text;
  edtLocate2Name.Text := edtLocate3Name.Text;
  edtLocate3Code.Text := '';
  edtLocate3Name.Text := '';

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'select * from locate_goods '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        SQLText := 'insert into locate_goods (branchcode, goodscode, locate1_code, locate2_code, locate3_code) '
                 + ' values('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + edtLocateGoodscode.Text + ''', '
                 + ' ''' + edtLocate1Code.Text + ''', '
                 + ' ''' + edtLocate2Code.Text + ''', '
                 + ' ''' + edtLocate3Code.Text + ''')';
      end else begin
        SQLText := 'update locate_goods set '
                 + '  locate1_code = ''' + edtLocate1Code.Text + ''', '
                 + '  locate2_code = ''' + edtLocate2Code.Text + ''', '
                 + '  locate3_code = ''' + edtLocate3Code.Text + ''' '
                 + 'where branchcode = ''' + MainForm.UserBranchCode  + ''' '
                 + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
      end;
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
    dm1.OraSession1.Commit;
  except
    dm1.OraSession1.Rollback;
  end;
end;

procedure TBM142.btnLocate3DeleteClick(Sender: TObject);
begin
  edtLocate3Code.Text := '';
  edtLocate3Name.Text := '';

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'select * from locate_goods '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        SQLText := 'insert into locate_goods (branchcode, goodscode, locate1_code, locate2_code, locate3_code) '
                 + ' values('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + edtLocateGoodscode.Text + ''', '
                 + ' ''' + edtLocate1Code.Text + ''', '
                 + ' ''' + edtLocate2Code.Text + ''', '
                 + ' ''' + edtLocate3Code.Text + ''')';
      end else begin
        SQLText := 'update locate_goods set '
                 + '  locate1_code = ''' + edtLocate1Code.Text + ''', '
                 + '  locate2_code = ''' + edtLocate2Code.Text + ''', '
                 + '  locate3_code = ''' + edtLocate3Code.Text + ''' '
                 + 'where branchcode = ''' + MainForm.UserBranchCode  + ''' '
                 + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
      end;
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
    dm1.OraSession1.Commit;
  except
    dm1.OraSession1.Rollback;
  end;
end;

procedure TBM142.btnLocateChangeClick(Sender: TObject);
begin
  edtLocateGoodscode.Text := grdMain.Cells[12, grdMain.Row];
  lblGoodsName.Caption := '도서명 : ' + grdMain.Cells[1, grdMain.Row];
  lblPubName.Caption := '출판사 : ' + grdMain.Cells[2, grdMain.Row];
  lblGoodsPrice.Caption := '정 가 : ' + grdMain.Cells[4, grdMain.Row];


  SQLText := 'select * from locate_goods '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and goodscode = ''' + grdMain.Cells[12, grdMain.Row] + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      edtLocate1Code.Text := '';
      edtLocate2Code.Text := '';
      edtLocate3Code.Text := '';
      edtLocate1Name.Text := '';
      edtLocate2Name.Text := '';
      edtLocate3Name.Text := '';
      lblLayerName1.Caption := '';
      lblLayerName2.Caption := '';
      lblLayerName3.Caption := '';
    end else begin
      edtLocate1Code.Text := dm1.OraQuery6.FieldByName('locate1_code').AsString;
      edtLocate2Code.Text := dm1.OraQuery6.FieldByName('locate2_code').AsString;
      edtLocate3Code.Text := dm1.OraQuery6.FieldByName('locate3_code').AsString;
      edtLocate1Name.Text := '';
      edtLocate2Name.Text := '';
      edtLocate3Name.Text := '';
      lblLayerName1.Caption := '';
      lblLayerName2.Caption := '';
      lblLayerName3.Caption := '';

      if edtLocate1Code.Text <> '' then begin
        SQLText := 'select * from locate_base '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and locate_code = ''' + edtLocate1Code.Text + ''' ';
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            edtLocate1Name.Text := FieldByName('stand_info').AsString;
            lblLayerName1.Caption := FieldByName('layer_name').AsString;
          end;
        end;
      end;
      if edtLocate2Code.Text <> '' then begin
        SQLText := 'select * from locate_base '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and locate_code = ''' + edtLocate2Code.Text + ''' ';
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            edtLocate2Name.Text := FieldByName('stand_info').AsString;
            lblLayerName2.Caption := FieldByName('layer_name').AsString;
          end;
        end;
      end;
      if edtLocate3Code.Text <> '' then begin
        SQLText := 'select * from locate_base '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and locate_code = ''' + edtLocate3Code.Text + ''' ';
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            edtLocate3Name.Text := FieldByName('stand_info').AsString;
            lblLayerName3.Caption := FieldByName('layer_name').AsString;
          end;
        end;
      end;
    end;
  end;

  LocateChangePanel.Visible := True;
  edtLocate1Code.SetFocus;
end;

procedure TBM142.btnLocatePanelCancelClick(Sender: TObject);
begin
  LocateChangePanel.Visible := False;
  grdMain.SetFocus;
end;

procedure TBM142.btnLocatePanelRegistClick(Sender: TObject);
begin
  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'select * from locate_goods '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        SQLText := 'insert into locate_goods (branchcode, goodscode, locate1_code, locate2_code, locate3_code) '
                 + ' values('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + edtLocateGoodscode.Text + ''', '
                 + ' ''' + edtLocate1Code.Text + ''', '
                 + ' ''' + edtLocate2Code.Text + ''', '
                 + ' ''' + edtLocate3Code.Text + ''')';
      end else begin
        SQLText := 'update locate_goods set '
                 + '  locate1_code = ''' + edtLocate1Code.Text + ''', '
                 + '  locate2_code = ''' + edtLocate2Code.Text + ''', '
                 + '  locate3_code = ''' + edtLocate3Code.Text + ''' '
                 + 'where branchcode = ''' + MainForm.UserBranchCode  + ''' '
                 + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
      end;
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('위치분류가 등록되었습니다.', '확인', mb_OK);
    btnLocatePanelCancel.OnClick(Self);

    lblLocation.Caption := '';
    SQLText := 'select goodscode, max(layer_name) as layer_name, max(stand1_info) as stand1_info, max(stand2_info) as stand2_info, max(stand3_info) as stand3_info '
             + 'from '
             + ' (select lg.goodscode, lb.layer_name, '
             + '    (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand1_info, '
             + '    '''' as  stand2_info, '''' as  stand3_info '
             + '  from locate_base lb, locate_goods lg '
             + '  where lb.branchcode = lg.branchcode '
             + '    and lb.locate_code = lg.locate1_code '
             + '    and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    and lg.goodscode = ''' + grdMain.Cells[12, grdMain.Row] + ''' '
             + ' union all '
             + '  select lg.goodscode, '''' as layer_name, '''' as stand1_info, '
             + '    (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand2_info, '
             + '    '''' as  stand3_info '
             + '  from locate_base lb, locate_goods lg '
             + '  where lb.branchcode = lg.branchcode '
             + '    and lb.locate_code = lg.locate2_code '
             + '    and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    and lg.goodscode = ''' + grdMain.Cells[12, grdMain.Row] + ''' '
             + ' union all '
             + '  select lg.goodscode, '''' as layer_name, '''' as  stand1_info, '''' as  stand2_info, '
             + '    (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand3_info '
             + '  from locate_base lb, locate_goods lg '
             + '  where lb.branchcode = lg.branchcode '
             + '    and lb.locate_code = lg.locate3_code '
             + '    and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    and lg.goodscode = ''' + grdMain.Cells[12, grdMain.Row] + ''' '
             + ' ) '
             + 'group by goodscode ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        lblLocation.Caption := '위치정보 : ' + FieldByName('stand1_info').AsString;
        if FieldByName('stand2_info').AsString <> '' then begin
          lblLocation.Caption := lblLocation.Caption + ' , '+ FieldByName('stand2_info').AsString;
        end;
        if FieldByName('stand3_info').AsString <> '' then begin
          lblLocation.Caption := lblLocation.Caption + ' , ' + FieldByName('stand3_info').AsString;
        end;

        grdMain.BeginUpdate;
        grdMain.Cells[10, grdMain.Row] := FieldByName('stand1_info').AsString;
        if FieldByName('stand2_info').AsString <> '' then begin
          grdMain.Cells[10, grdMain.Row] := grdMain.Cells[10, grdMain.Row] + ' , ' + FieldByName('stand2_info').AsString;
        end;
        if FieldByName('stand3_info').AsString <> '' then begin
          grdMain.Cells[10, grdMain.Row] := grdMain.Cells[10, grdMain.Row] + ' , ' + FieldByName('stand3_info').AsString;
        end;
        grdMain.endUpdate;
      end else begin
        //--lblLocation.Caption := '위치정보 : 미등록 도서';
        grdMain.BeginUpdate;
        grdMain.Cells[10, grdMain.Row] := '';
        grdMain.endUpdate;
      end;
    end;
  except
    dm1.OraSession1.Rollback;
  end;
end;

procedure TBM142.edtFindCodeEnter(Sender: TObject);
begin
  lstbxFindGoodsName.Visible := False;
end;

procedure TBM142.edtFindGoodsNameChange(Sender: TObject);
begin
  {
  if not edtFindGoodsName.Modified then exit;

  if not lstbxFindGoodsName.Visible then begin
    lstbxFindGoodsName.Visible := True;
    lstbxFindGoodsName.Left := edtFindGoodsName.Left;
    lstbxFindGoodsName.Top := edtFindGoodsName.Top + edtFindGoodsName.Height;
    lstbxFindGoodsName.Height := 60;
    lstbxFindGoodsName.Width := edtFindGoodsName.Width;
  end;

  SQLText := 'select distinct(name) as name '
           + 'from goods '
           + 'where name like ''' + edtFindGoodsName.Text + '%'' ';
  if combxKind.ItemIndex <> 0 then begin
    SQLText := SQLtext
           + '  and book_or_not = ''' + IntToStr(combxKind.ItemIndex-1) + ''' ';
  end;
  SQLText := SQLtext
           + '  and rownum < 51 '
           + 'order by name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxFindGoodsName.Clear;
    while not EOF do begin
      lstbxFindGoodsName.Items.Add(fieldbyname('name').asstring);
      Next;
    end;
  end;
  }
end;

procedure TBM142.edtFindGoodsNameExit(Sender: TObject);
begin
  //--lstbxFindGoodsName.Visible := False;
end;

procedure TBM142.edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Sender = edtFindCode then begin
      btnFind.OnClick(Self);
      Exit;
    end;
    if Sender = edtFindGoodsName then lstbxFindGoodsName.Visible := False;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM142.edtFindPubNameEnter(Sender: TObject);
begin
  lstbxFindGoodsName.Visible := False;
end;

procedure TBM142.edtFindWriterEnter(Sender: TObject);
begin
  lstbxFindGoodsName.Visible := False;
end;

procedure TBM142.edtLocate1CodeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Length(Trim(edtLocate1Name.Text)) = 0 then begin
      SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and locate_code = ''' + edtLocate1Code.Text + ''' ';
      with dm1.OraQuery6 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtLocate1Name.Text := FieldByName('stand_info').AsString;
          lblLayerName1.Caption := FieldByName('layer_name').AsString;
        end else begin
          edtLocate1Name.Text := '';
          lblLayerName1.Caption := '';
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM142.edtLocate1CodeKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Length(edtLocate1Code.Text) = 8 then begin
    SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and locate_code = ''' + edtLocate1Code.Text + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtLocate1Name.Text := FieldByName('stand_info').AsString;
        lblLayerName1.Caption := FieldByName('layer_name').AsString;
        Keybd_Event(VK_Return, 0, 0, 0);
      end else begin
        edtLocate1Name.Text := '';
        lblLayerName1.Caption := '';
      end;
    end;
  end;
end;

procedure TBM142.edtLocate2CodeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Length(Trim(edtLocate2Name.Text)) = 0 then begin
      SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and locate_code = ''' + edtLocate2Code.Text + ''' ';
      with dm1.OraQuery6 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtLocate2Name.Text := FieldByName('stand_info').AsString;
          lblLayerName2.Caption := FieldByName('layer_name').AsString;
        end else begin
          edtLocate2Name.Text := '';
          lblLayerName2.Caption := '';
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM142.edtLocate2CodeKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Length(edtLocate2Code.Text) = 8 then begin
    SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and locate_code = ''' + edtLocate2Code.Text + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtLocate2Name.Text := FieldByName('stand_info').AsString;
        lblLayerName2.Caption := FieldByName('layer_name').AsString;
        Keybd_Event(VK_Return, 0, 0, 0);
      end else begin
        edtLocate2Name.Text := '';
        lblLayerName2.Caption := '';
      end;
    end;
  end;
end;

procedure TBM142.edtLocate3CodeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Length(Trim(edtLocate3Name.Text)) = 0 then begin
      SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and locate_code = ''' + edtLocate3Code.Text + ''' ';
      with dm1.OraQuery6 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtLocate3Name.Text := FieldByName('stand_info').AsString;
          lblLayerName3.Caption := FieldByName('layer_name').AsString;
        end else begin
          edtLocate3Name.Text := '';
          lblLayerName3.Caption := '';
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM142.edtLocate3CodeKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Length(edtLocate3Code.Text) = 8 then begin
    SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and locate_code = ''' + edtLocate3Code.Text + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtLocate3Name.Text := FieldByName('stand_info').AsString;
        lblLayerName3.Caption := FieldByName('layer_name').AsString;
        Keybd_Event(VK_Return, 0, 0, 0);
      end else begin
        edtLocate3Name.Text := '';
        lblLayerName3.Caption := '';
      end;
    end;
  end;
end;

procedure TBM142.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM142.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(12, 15);
  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if not (i in [6, 7]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(6, 0, 2, 1);
    Cells[6, 1] := '대분류';
    Cells[7, 1] := '중분류';
  end;

  combxKind.ItemIndex := 0;

  if (MainForm.UserCode = '20191008002') or (MainForm.UserCode = '20220925001') then begin
    btnRegist2.Visible := True;
    btnRegist2.Enabled := True;
  end;

end;

procedure TBM142.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_ESCAPE : begin
              if Sender = edtFindGoodsName then lstbxFindGoodsName.Visible := False;
              btnClearClick(Self);
              edtFindCode.SetFocus;
            end;
    VK_F1 : begin
              if Sender = edtFindGoodsName then lstbxFindGoodsName.Visible := False;
              btnLocateChangeClick(Self);
            end;
    VK_F5 : begin
              if Sender = edtFindGoodsName then lstbxFindGoodsName.Visible := False;
              btnFindClick(Self);
            end;
    VK_F7 : begin
              if Sender = edtFindGoodsName then lstbxFindGoodsName.Visible := False;
              btnClearClick(Self);
            end;
    VK_DOWN : if lstbxFindGoodsName.Visible = True then begin
                lstbxFindGoodsName.ItemIndex := 0;
                lstbxFindGoodsName.SetFocus;
              end;
  end;
end;

procedure TBM142.FormShow(Sender: TObject);
var
  i : integer;
begin
  lblBranchName.Caption := MainForm.UserBranchName + '/' + MainForm.UserNickName;

  SQLText := 'select * from goodskind order by kind_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    combxKind.Clear;
    for i := 0 to RecordCount-1 do begin
      combxKind.Items.AddObject(FieldByName('kind_name').AsString, TObject(FieldByName('kind_code').AsInteger));
      Next;
    end;
    combxKind.ItemIndex := 0;
  end;

  edtFindCode.Clear;
  edtFindGoodsName.Clear;
  edtFindPubName.Clear;
  edtFindWriter.Clear;
  chkbxBranchSearch.Checked := True;
  chkbxStockZero.Checked := False;
  chkbxSoldoutFlag.Checked := True;
  chkbxGoodsNameInclude.Checked := False;
  chkbxPubDate.Checked := False;
  dtpFromDate.Enabled := False;
  dtpToDate.Enabled := False;
  chkbxOnCate.Checked := False;
  combxOncate1.Clear;
  combxOncate2.Clear;
  lblLocation.Caption := '';
  lblSalePrice.Caption := '';
  edtFindGoodsName.SetFocus;
end;

procedure TBM142.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM142.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 11) then begin
    grdMain.Row := ARow;
    grdMain.OnDblClickCell(Sender, grdMain.Row, ACol);
  end;
end;

procedure TBM142.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..10] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM142.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(12, 15);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(12, 15);
    AutoNumberCol(0);
    OnRowChanging(Sender, 0, grdMain.Row, Allow);
  end;
end;

procedure TBM142.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  if ARow in [0, 1] then Exit;

  ARow := grdMain.Row;
  GoodsDetail := TGoodsDetail.Create(self);
  try
    GoodsDetail.xPublicModifyCheck := 'Y';
    GoodsDetail.xPublicDetailGoodsCode := grdMain.Cells[12, ARow];
    GoodsDetail.ShowModal;
  finally
    GoodsDetail.Free;
  end;

  //--Restore Display
  SQLText := 'select g.goodscode, g.barcode, g.goodsname, g.writer, g.price, g.soldout_flag, g.pub_date, g.reg_date, '
           + '  g.pubcode, g.pubname, g.book_or_not, o1.oncate1_code, o1.oncate1_name, o2.oncate2_code, o2.oncate2_name, '
           + '  sm.first_instockdate, sm.last_orderdate, '
           + '  nvl(lg.stand1_info, '''') as stand1_info, nvl(lg.stand2_info, '''') as stand2_info, nvl(lg.stand3_info, '''') as stand3_info, '
           + '  nvl(s.stock_ea, 0) as stock_ea, '
           + '  nvl(sr.wcost_or_rprice, 0) as wcost_or_rprice, nvl(sr.event_price, 0) as event_price '
           + 'from '
           + ' (select g.goodscode, g.barcode, g.name as goodsname, g.writer, g.price, g.soldout_flag, g.pub_date, '
           + '    g.reg_date, p.pubcode, p.name as pubname, g.oncate1_code, g.oncate2_code, g.book_or_not '
           + '  from goods g, pub p '
           + '  where g.pubcode = p.pubcode '
           + '    and g.goodscode = ''' + grdMain.Cells[12, ARow] + ''' '
           + ' ) g, '
           + ' (select * from onlinecategory1 where oncate_kind = ''' + IntToStr(combxKind.ItemIndex+1) + ''') o1, '
           + ' (select * from onlinecategory2 where oncate_kind = ''' + IntToStr(combxKind.ItemIndex+1) + ''') o2, '
           {
           + ' (select lg.branchcode, lg.goodscode, lg.locate1_code, lg.locate2_code, lg.locate3_code, lb.stand_info '
           //--+ '   (''[''||lb.section_code||'' ''||lb.stand_code||''-''||lb.layer_no||'']  ''||lb.layer_name||''  / ''||lb.stand_name) as stand_info '
           + '  from locate_goods lg, locate_base lb '
           + '  where lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    and lg.goodscode = ''' + grdMain.Cells[12, ARow] + ''' '
           + '    and lg.branchcode = lb.branchcode '
           + '    and lg.locate1_code = lb.locate_code) lg, '
           }
           + '  (select goodscode, max(layer_name) as layer_name, max(stand1_info) as stand1_info, max(stand2_info) as stand2_info, max(stand3_info) as stand3_info '
           + '   from '
           + '    (select lg.goodscode, lb.layer_name, '
           + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand1_info, '
           + '       '''' as  stand2_info, '''' as  stand3_info '
           + '     from locate_base lb, locate_goods lg '
           + '     where lb.branchcode = lg.branchcode '
           + '       and lb.locate_code = lg.locate1_code '
           + '       and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    union all '
           + '     select lg.goodscode, '''' as layer_name, '''' as stand1_info, '
           + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand2_info, '
           + '      '''' as  stand3_info '
           + '     from locate_base lb, locate_goods lg '
           + '     where lb.branchcode = lg.branchcode '
           + '       and lb.locate_code = lg.locate2_code '
           + '       and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    union all '
           + '     select lg.goodscode, '''' as layer_name, '''' as  stand1_info, '''' as  stand2_info, '
           + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand3_info '
           + '     from locate_base lb, locate_goods lg '
           + '     where lb.branchcode = lg.branchcode '
           + '       and lb.locate_code = lg.locate3_code '
           + '       and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    ) '
           + '   group by goodscode) lg, '
           + ' (select * from stockmanage '
           + '  where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    and goodscode = ''' + grdMain.Cells[12, ARow] + ''') sm, '
           + ' (select goodscode, sum(commit_ea+sellout_ea+cashbuy_ea) as stock_ea '
           + '  from stock '
           + '  where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    and goodscode = ''' + grdMain.Cells[12, ARow] + ''' '
           + '  group by goodscode) s, '
           + ' (select * from goodsrate '
           + '  where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    and goodscode = ''' + grdMain.Cells[12, ARow] + ''') sr '
           + 'where g.book_or_not = o1.oncate_kind(+) '
           + '  and g.oncate1_code = o1.oncate1_code(+) '
           + '  and g.book_or_not = o2.oncate_kind(+) '
           + '  and g.oncate1_code = o2.oncate1_code(+) '
           + '  and g.oncate2_code = o2.oncate2_code(+) '
           + '  and g.goodscode = lg.goodscode(+) '
           + '  and g.goodscode = sm.goodscode(+) '
           + '  and g.goodscode = s.goodscode(+) '
           + '  and g.goodscode = sr.goodscode(+) ';
  //showmessage(SQLText);
  with dm1.OraQuery1, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      BeginUpdate;
      Cells[1, ARow] := FieldByName('goodsname').AsString;
      Cells[2, ARow] := FieldByName('pubname').AsString;
      Cells[3, ARow] := FieldByName('writer').AsString;
      Floats[4,ARow] := FieldByName('price').AsCurrency;
      Floats[5,ARow] := FieldByName('stock_ea').AsCurrency;
      Cells[6, ARow] := FieldByName('oncate1_name').AsString;
      Cells[7, ARow] := FieldByName('oncate2_name').AsString;
      if FieldByName('first_instockdate').AsString = '' then begin
        Cells[8, ARow] := '';
      end else begin
        Cells[8, ARow] := Copy(FieldByName('first_instockdate').AsString,1,4) + '-'
                        + Copy(FieldByName('first_instockdate').AsString,5,2) + '-'
                        + Copy(FieldByName('first_instockdate').AsString,7,2);
      end;
      if FieldByName('last_orderdate').AsString = '' then begin
        Cells[9, ARow] := '';
      end else begin
        Cells[9, ARow] := Copy(FieldByName('last_orderdate').AsString,1,4) + '-'
                        + Copy(FieldByName('last_orderdate').AsString,5,2) + '-'
                        + Copy(FieldByName('last_orderdate').AsString,7,2);
      end;
      {
      case StrToInt(FieldByName('soldout_flag').AsString) of
        0 : Cells[10,Row] := '';
        1 : Cells[10,Row] := '절판';
        2 : Cells[10,Row] := '품절';
      end;
      }

      Cells[10, ARow] := FieldByName('stand1_info').AsString;
      if FieldByName('stand2_info').AsString <> '' then begin
        Cells[10, ARow] := Cells[10, ARow] + ' , ' + FieldByName('stand2_info').AsString;
      end;
      if FieldByName('stand3_info').AsString <> '' then begin
        Cells[10, ARow] := Cells[10, ARow] + ' , ' + FieldByName('stand3_info').AsString;
      end;

      AddButton(11, ARow, 32, 19, '상세', AdvGrid.haCenter, AdvGrid.vaCenter);
      //--Hide Column (Pub)
      Cells[12, ARow] := FieldByName('goodscode').AsString;
      Cells[13, ARow] := FieldByName('pubcode').AsString;
      Cells[14, ARow] := FieldByName('soldout_flag').AsString;
      Cells[15, ARow] := FieldByName('barcode').AsString;
      EndUpdate;
    end;
  end;

  lblLocation.Caption := '';
  SQLText := 'select lg.branchcode, lg.goodscode, lg.locate1_code, lg.locate2_code, lg.locate3_code, lb.stand_info '
           //--+ ' (''[''||lb.section_code||'' ''||lb.stand_code||''-''||lb.layer_no||'']  ''||lb.layer_name||''  / ''||lb.stand_name) as stand_info '
           + 'from locate_goods lg, locate_base lb '
           + 'where lg.branchcode = lb.branchcode '
           + '  and lg.locate1_code = lb.locate_code '
           + '  and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and lg.goodscode = ''' + grdMain.Cells[12, ARow] + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      lblLocation.Caption := '위치정보 : ' + FieldByName('stand_info').AsString;
    end else begin
      //--lblLocation.Caption := '위치정보 : 미등록 도서';
    end;
  end;
end;

procedure TBM142.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow in [0, 1] then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 8, 9, 11]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4, 5]) then HAlign := taRightJustify;
end;

procedure TBM142.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  with grdMain do begin
    if (ARow > 1) and (Ints[14, ARow] <> 0) then begin
      AFont.Color := clRed;
    end else begin
      AFont.Color := clBlack;
    end;
  end;
end;

procedure TBM142.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..3 : AStyle := ssAlphabetic;
    4..5 : AStyle := ssFinancial;
    6..10 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM142.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM142.InitDataFetch;
var
  i : integer;
begin
  GridClear(grdMain);
  with dm1.OraQuery1, grdMain do begin
    First;
    BeginUpdate;
    RowCount := RecordCount+3;
    for i := 1 to RecordCount do begin
      Cells[0, i+1] := IntToStr(i);
      Cells[1, i+1] := FieldByName('goodsname').AsString;
      Cells[2, i+1] := FieldByName('pubname').AsString;
      Cells[3, i+1] := FieldByName('writer').AsString;
      Floats[4,i+1] := FieldByName('price').AsCurrency;
      Floats[5,i+1] := FieldByName('stock_ea').AsCurrency;
      Cells[6, i+1] := FieldByName('oncate1_name').AsString;
      Cells[7, i+1] := FieldByName('oncate2_name').AsString;
      if FieldByName('first_instockdate').AsString = '' then begin
        Cells[8, i+1] := '';
      end else begin
        Cells[8, i+1] := Copy(FieldByName('first_instockdate').AsString,1,4) + '-'
                       + Copy(FieldByName('first_instockdate').AsString,5,2) + '-'
                       + Copy(FieldByName('first_instockdate').AsString,7,2);
      end;
      if FieldByName('last_orderdate').AsString = '' then begin
        Cells[9, i+1] := '';
      end else begin
        Cells[9, i+1] := Copy(FieldByName('last_orderdate').AsString,1,4) + '-'
                       + Copy(FieldByName('last_orderdate').AsString,5,2) + '-'
                       + Copy(FieldByName('last_orderdate').AsString,7,2);
      end;
      {
      case StrToInt(FieldByName('soldout_flag').AsString) of
        0 : Cells[10,i+1] := '';
        1 : Cells[10,i+1] := '절판';
        2 : Cells[10,i+1] := '품절';
      end;
      }
      Cells[10, i+1] := FieldByName('stand1_info').AsString;
      if FieldByName('stand2_info').AsString <> '' then begin
        Cells[10, i+1] := Cells[10, i+1] + ' , ' + FieldByName('stand2_info').AsString;
      end;
      if FieldByName('stand3_info').AsString <> '' then begin
        Cells[10, i+1] := Cells[10, i+1] + ' , ' + FieldByName('stand3_info').AsString;
      end;

      AddButton(11, i+1, 32, 19, '상세', AdvGrid.haCenter, AdvGrid.vaCenter);
      //--Hide Column (Pub)
      Cells[12,i+1] := FieldByName('goodscode').AsString;
      Cells[13,i+1] := FieldByName('pubcode').AsString;
      Cells[14,i+1] := FieldByName('soldout_flag').AsString;
      Cells[15,i+1] := FieldByName('barcode').AsString;
      Next;
    end;
    EndUpdate;
    for i := 0 to 11 do Cells[i, RowCount-1] := '';
    Cells[1, RowCount-1] := '도서종수 : ' + Add_Comma(IntTostr(RecordCount)) + ' 종';
    FloatingFooter.Invalidate;
    Row := 2;
    SetFocus;
  end;
end;

procedure TBM142.lstbxFindGoodsNameDblClick(Sender: TObject);
begin
  edtFindGoodsName.Text := lstbxFindGoodsName.Items.Strings[lstbxFindGoodsName.ItemIndex];
  edtFindGoodsName.SetFocus;
  lstbxFindGoodsName.Visible := False;
end;

procedure TBM142.lstbxFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxFindGoodsName.OnDblClick(Self);
  end;
end;

procedure TBM142.MenuItem1Click(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,2]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 11, iRow);
    for i := 2 to iRow do begin
      aIndex := i-2;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[4, i];
      StringArray[5, aIndex] := Cells[5, i];
      StringArray[6, aIndex] := Cells[6, i];
      StringArray[7, aIndex] := Cells[7, i];
      StringArray[8, aIndex] := Cells[8, i];
      StringArray[9, aIndex] := Cells[9, i];
      StringArray[10, aIndex] := Cells[10, i];
    end;
    StringDS142.RangeEnd := reCount;
    StringDS142.RangeEndCount := iRow;
    //--Report142.ShowReport;
    Report142.PrepareReport();
    Report142.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM142.MenuItem2Click(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,2]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 11, iRow);
    for i := 2 to iRow do begin
      aIndex := i-2;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[4, i];
      StringArray[5, aIndex] := Cells[5, i];
      StringArray[6, aIndex] := Cells[6, i];
      StringArray[7, aIndex] := Cells[7, i];
      StringArray[8, aIndex] := Cells[8, i];
      StringArray[9, aIndex] := Cells[9, i];
      StringArray[10, aIndex] := Cells[10, i];
    end;
    StringDS142.RangeEnd := reCount;
    StringDS142.RangeEndCount := iRow;
    Report142.ShowReport;
    //--Report142.PrepareReport();
    //--Report142.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM142.MenuItem3Click(Sender: TObject);
begin
  btnExcelSave.OnClick(Self);
end;

procedure TBM142.mnuGoodsOrderClick(Sender: TObject);
var
  iRow : integer;
begin
  iRow := grdMain.Row;
  BM161 := TBM161.Create(self);
  try
    BM161.FormStyle := fsNormal;
    BM161.Visible := False;
    BM161.edtFindPubName.Text := grdMain.Cells[2, iRow];
    BM161.edtFindGoodsName.Text := grdMain.Cells[1, iRow];
    BM161.ShowModal;
  finally
    BM161.free;
    grdMain.SetFocus;
  end;
end;

procedure TBM142.mnuUnionGoodsClick(Sender: TObject);
begin
  //--대표상품 등록
  {
  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'select * from event_uniongoods '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and goodscode = ''' + grdMain.Cells[12, grdMain.Row] + ''' ';
    with dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      if RecordCount = 1 then begin
        SQLText := 'delete from event_uniongoods '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and goodscode = ''' + grdMain.Cells[12, grdMain.Row] + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        SQLText := 'insert into event_uniongoods (branchcode, goodscode, '
                 + '  name, price, dc_price, reg_date, emp_no) '
                 + ' Values ('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + grdMain.Cells[12, grdMain.Row] + ''', '
                 + ' ''' + StringReplace(grdMain.Cells[1, grdMain.Row], '''', '''''', [rfReplaceAll]) + ''', '
                 + ' '   + FloatToStr(grdMain.Floats[4, grdMain.Row]) + ', '
                 + ' '   + FloatToStr(grdMain.Floats[4, grdMain.Row]) + ', '
                 + ' ''' + FormatDateTime('yyyymmdd',Now()) + ''', '
                 + ' ''' + MainForm.UserCode + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end else begin
        SQLText := 'insert into event_uniongoods (branchcode, goodscode, '
                 + '  name, price, dc_price, reg_date, emp_no) '
                 + ' Values ('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + grdMain.Cells[12, grdMain.Row] + ''', '
                 + ' ''' + StringReplace(grdMain.Cells[1, grdMain.Row], '''', '''''', [rfReplaceAll]) + ''', '
                 + ' '   + FloatToStr(grdMain.Floats[4, grdMain.Row]) + ', '
                 + ' '   + FloatToStr(grdMain.Floats[4, grdMain.Row]) + ', '
                 + ' ''' + FormatDateTime('yyyymmdd',Now()) + ''', '
                 + ' ''' + MainForm.UserCode + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('대표상품이 등록이 되었습니다','확인',mb_ok);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('대표상품 등록에 실패하였습니다','확인',mb_ok);
  end;
  }
  grdMain.SetFocus;
end;

procedure TBM142.OnCate1_Display;
var
  i : integer;
begin
  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + IntToStr(combxKind.ItemIndex+1) + ''' '
           + 'order by oncate1_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    combxOncate1.Clear;
    for i := 0 to RecordCount-1 do begin
      combxOncate1.Items.AddObject(Trim(FieldByName('oncate1_name').AsString), TObject(FieldByName('oncate1_code').AsInteger));
      Next;
    end;
    combxOncate1.ItemIndex := 0;
  end;
end;

procedure TBM142.OnCate2_Display;
var
  i : integer;
begin
  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + IntToStr(combxKind.ItemIndex+1) + ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' '
           + 'order by oncate1_code, oncate2_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    combxOncate2.Clear;
    combxOncate2.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      combxOncate2.Items.AddObject(Trim(FieldByName('oncate2_name').AsString), TObject(FieldByName('oncate2_code').AsInteger));
      Next;
    end;
    combxOncate2.ItemIndex := 0;
  end;
end;

procedure TBM142.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 5] then Format.Format := '#,##0';
end;

procedure TBM142.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 6..15] then ExportCellAsString := True;
  if GridCol in [4, 5] then ExportCellAsString := False;
end;

procedure TBM142.btnClearClick(Sender: TObject);
begin
  edtFindCode.Clear;
  edtFindGoodsName.Clear;
  edtFindPubName.Clear;
  edtFindWriter.Clear;
  chkbxBranchSearch.Checked := True;
  chkbxStockZero.Checked := False;
  chkbxSoldoutFlag.Checked := True;
  chkbxGoodsNameInclude.Checked := False;
  chkbxPubDate.Checked := False;
  dtpFromDate.Enabled := False;
  dtpToDate.Enabled := False;
  chkbxOnCate.Checked := False;
  combxOncate1.Clear;
  combxOncate2.Clear;
  lblLocation.Caption := '';
  lblSalePrice.Caption := '';
  GridClear(grdMain);
  edtFindGoodsName.SetFocus;
end;

procedure TBM142.Report142GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'branch') = 0 then  Value := '지점명 : ' + lblBranchName.Caption;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS142.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[1][StringDS142.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[2][StringDS142.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS142.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS142.RecNo];
  if CompareText(VarName, 'stock_ea') = 0 then Value := StringArray[5][StringDS142.RecNo];
  if CompareText(VarName, 'oncate1_name') = 0 then Value := StringArray[6][StringDS142.RecNo];
  if CompareText(VarName, 'oncate2_name') = 0 then Value := StringArray[7][StringDS142.RecNo];
  if CompareText(VarName, 'buy_date') = 0 then Value := StringArray[8][StringDS142.RecNo];
  if CompareText(VarName, 'order_date') = 0 then Value := StringArray[9][StringDS142.RecNo];
  if CompareText(VarName, 'remark') = 0 then Value := StringArray[10][StringDS142.RecNo];
end;

procedure TBM142.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist, btnRegist2]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM142.DetailDataFetch(iRow: Integer);
begin
  with grdMain do begin
    lblSalePrice.Caption := '';
    lblLocation.Caption := '';

    //--+ ' (''[''||lb.section_code||'' ''||lb.stand_code||''-''||lb.layer_no||'']  ''||lb.layer_name||''  / ''||lb.stand_name) as stand_info '
    SQLText := 'select goodscode, max(stand1_info) as stand1_info,  max(stand2_info) as stand2_info, max(stand3_info) as stand3_info '
             + 'from '
             + '  (select lg.goodscode, '
             + '     (''[''||lb.section_code||'' ''||lb.stand_code||''-''||lb.layer_no||'']  ''||lb.layer_name||''  / ''||lb.stand_name) as stand1_info, '
             + '      '''' as  stand2_info, '''' as  stand3_info '
             + '   from locate_base lb, locate_goods lg '
             + '   where lb.branchcode = lg.branchcode '
             + '     and lb.locate_code = lg.locate1_code '
             + '     and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '     and lg.goodscode = ''' + grdMain.Cells[12, iRow] + ''' '
             + '  union all '
             + '   select lg.goodscode, '''' as stand1_info, '
             + '     (''[''||lb.section_code||'' ''||lb.stand_code||''-''||lb.layer_no||'']  ''||lb.layer_name||''  / ''||lb.stand_name) as stand2_info, '
             + '     '''' as  stand3_info '
             + '   from locate_base lb, locate_goods lg '
             + '   where lb.branchcode = lg.branchcode '
             + '     and lb.locate_code = lg.locate2_code '
             + '     and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '     and lg.goodscode = ''' + grdMain.Cells[12, iRow] + ''' '
             + '  union all '
             + '   select lg.goodscode, '''' as  stand1_info, '''' as  stand2_info, '
             + '     (''[''||lb.section_code||'' ''||lb.stand_code||''-''||lb.layer_no||'']  ''||lb.layer_name||''  / ''||lb.stand_name) as stand3_info '
             + '   from locate_base lb, locate_goods lg '
             + '   where lb.branchcode = lg.branchcode '
             + '     and lb.locate_code = lg.locate3_code '
             + '     and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '     and lg.goodscode = ''' + grdMain.Cells[12, iRow] + ''' '
             + '  ) '
             + 'group by goodscode ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        lblLocation.Caption := '위치정보 : ' + FieldByName('stand1_info').AsString;
        if FieldByName('stand2_info').AsString <> '' then lblLocation.Caption := lblLocation.Caption + '          ' + FieldByName('stand2_info').AsString;
        if FieldByName('stand3_info').AsString <> '' then lblLocation.Caption := lblLocation.Caption + '          ' + FieldByName('stand3_info').AsString;
      end else begin
        lblLocation.Caption := ''; //--'위치정보 : 미등록 도서';
      end;
    end;

    SQLText := 'select gr.branchcode, gr.goodscode, decode(gr.wcost_or_rprice, 0, g.price, gr.wcost_or_rprice) as sale_price, g.price '
             + 'from goodsrate gr, goods g '
             + 'where gr.goodscode = g.goodscode '
             + '  and gr.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and gr.goodscode = ''' + grdMain.Cells[12, iRow] + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        lblSalePrice.Caption := '판매가 : ' + Add_Comma(FieldByName('sale_price').AsString);
      end else begin
        lblSalePrice.Caption := '';
      end;
    end;

  end;
end;

end.

