unit uBM146;

interface

uses
  GUnit, ShellAPI, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass, MemDS, DBAccess, Ora, OraCall, WebImage, REST.Types,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, REST.Response.Adapter, REST.Client,
  Data.Bind.Components, Data.Bind.ObjectScope;

type
  TBM146 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    lblBranchName: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    BM146PopupMenu: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    N1: TMenuItem;
    lblBizCount: TLabel;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    edtFindText: TEdit;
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
    btnFind: TLMDButton;
    btnClear: TLMDButton;
    N2: TMenuItem;
    mnuGoodsOrder: TMenuItem;
    N3: TMenuItem;
    mnuUnionGoods: TMenuItem;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcelSave: TLMDButton;
    chkbxStockZero: TCheckBox;
    chkbxSoldoutFlag: TCheckBox;
    ComboBox1: TComboBox;
    GroupBox3: TGroupBox;
    rdKind1: TRadioButton;
    lblKind1: TLabel;
    rdKind2: TRadioButton;
    lblKind2: TLabel;
    rdKind3: TRadioButton;
    lblKind3: TLabel;
    rdKind4: TRadioButton;
    lblKind4: TLabel;
    LMDSimplePanel1: TLMDSimplePanel;
    Splitter1: TSplitter;
    LMDSimplePanel2: TLMDSimplePanel;
    WebImage1: TWebImage;
    OraSession69: TOraSession;
    OraQuery69: TOraQuery;
    RESTClient1: TRESTClient;
    RESTRequest1: TRESTRequest;
    RESTResponse1: TRESTResponse;
    RESTResponseDataSetAdapter1: TRESTResponseDataSetAdapter;
    FDMemTable1: TFDMemTable;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure edtFindTextKeyPress(Sender: TObject; var Key: Char);
    procedure chkbxPubDateClick(Sender: TObject);
    procedure chkbxOnCateClick(Sender: TObject);
    procedure combxOncate1Change(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure combxKindChange(Sender: TObject);
    procedure mnuGoodsOrderClick(Sender: TObject);
    procedure mnuUnionGoodsClick(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdMainCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure btnExcelSaveClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    StringArray : array of array of string;
    procedure InitDataFetch;
    procedure DetailDataFetch(iRow: Integer);
    procedure OnCate1_Display;
    procedure OnCate2_Display;
  public
    { Public declarations }
  end;

var
  BM146: TBM146;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, uDataUnit, GUnit_3, GUnit_4, uBM143, uBM161, uGoodsDetail;

procedure TBM146.chkbxOnCateClick(Sender: TObject);
begin
  //if combxKind.ItemIndex = -1 then begin
  //  Application.MessageBox('도서 또는 문구를 선택하셔야 합니다.', '확인', MB_OK);
  //  combxKind.SetFocus();
  //  Exit;
  //end;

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

procedure TBM146.chkbxPubDateClick(Sender: TObject);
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

procedure TBM146.combxKindChange(Sender: TObject);
begin
  if chkbxOnCate.Checked then begin
    chkbxOnCate.Checked := False;
    chkbxOnCate.Checked := True;
  end;
end;

procedure TBM146.combxOncate1Change(Sender: TObject);
begin
  OnCate2_Display;
end;

procedure TBM146.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM146.btnExcelSaveClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  grdMain.UnHideColumns(9, 50);
  ExcelExport2(grdMain, AdvGridExcelIO1, '도서현황');
  grdMain.HideColumns(9, 50);
  grdMain.SetFocus;
end;

procedure TBM146.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
  CodeFlag : TCodeFlag;
  xGoodsKind : string;
  BarcodeString, TrimMaskString1, TrimMaskString2 : string;
begin
  if (Length(Trim(edtFindText.Text)) = 0) and
     (not chkbxPubDate.Checked) and (not chkbxOnCate.Checked) then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindText.SetFocus();
    Exit;
  end;

  xGoodsKind := '1';
  if rdKind1.Checked then xGoodsKind := '1';
  if rdKind2.Checked then xGoodsKind := '2';
  if rdKind3.Checked then xGoodsKind := '3';
  if rdKind4.Checked then xGoodsKind := '4';

  TrimMaskString1 := StringReplace(TrimMask(edtFindText.Text),'''','''''',[rfReplaceAll]);
  TrimMaskString2 := StringReplace(edtFindText.Text,'''','''''',[rfReplaceAll]);

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.writer, g.price, '
             + '  g.pubcode, p.name as pubname, g.book_or_not, g.soldout_flag, '
             + '  nvl(s.stock_ea, 0) as stock_ea, nvl(gr.sale_price, 0) as sale_price '
             + 'from goods g, pub p, '
             + ' (select goodscode, sum(commit_ea+sellout_ea+cashbuy_ea) as stock_ea '
             + '  from stock '
             + '  where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  group by goodscode) s, '
             + ' (select goodscode, wcost_or_rprice as sale_price from goodsrate where branchcode = ''' + MainForm.UserBranchCode + ''') gr '
             + 'where g.use_flag = ''Y'' '
             + '  and g.pubcode = p.pubcode '
             + '  and g.goodscode = s.goodscode(+) '
             + '  and g.goodscode = gr.goodscode(+) '
             + '  and (replace(upper(g.name),'' '','''') like ''%' + TrimMaskString1 + '%'' or g.name like ''%' + TrimMaskString2 + '%'') '
             + '  and g.book_or_not = ''' + xGoodsKind + ''' ';
    {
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
    }
    SQLText := SQLText
             + 'order by goodsname, pubname, writer, price desc ';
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
        edtFindText.SetFocus;
        Exit;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    //grdMain.OnRowChanging(grdMain, 0, 2, Allow);
  end;
end;

procedure TBM146.edtFindTextKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnFind.OnClick(Self);
  end;
end;

procedure TBM146.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if OraSession69.Connected then OraSession69.Connected := False;;
  Action := caFree;
end;

procedure TBM146.FormCreate(Sender: TObject);
var
  i : integer;
begin
  if not OraSession69.Connected then OraSession69.Connected := True;

  grdMain.HideColumns(9, 50);
  //combxKind.ItemIndex := 0;
end;

procedure TBM146.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_ESCAPE : begin
              btnClearClick(Self);
              edtFindText.SetFocus;
            end;
    VK_F5 : begin
              btnFindClick(Self);
            end;
    VK_F7 : begin
              btnClearClick(Self);
            end;
  end;
end;

procedure TBM146.FormShow(Sender: TObject);
var
  i : integer;
begin
  lblBranchName.Caption := MainForm.UserBranchName + '/' + MainForm.UserNickName;
  
  btnClear.OnClick(self);
end;

procedure TBM146.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM146.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 8) then begin
    grdMain.Row := ARow;
    grdMain.OnDblClickCell(Sender, grdMain.Row, ACol);
  end;
end;

procedure TBM146.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..7] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM146.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(9, 50);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(9, 50);
    AutoNumberCol(0);
    OnRowChanging(Sender, 0, grdMain.Row, Allow);
  end;
end;

procedure TBM146.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 8]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5..7]) then HAlign := taRightJustify;
end;

procedure TBM146.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  with grdMain do begin
    if (ARow > 0) and (Ints[14, ARow] <> 0) then begin
      AFont.Color := clRed;
    end else begin
      AFont.Color := clBlack;
    end;
  end;
end;

procedure TBM146.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..4 : AStyle := ssAlphabetic;
    5..7 : AStyle := ssFinancial;
       8 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM146.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM146.InitDataFetch;
var
  i : integer;
begin
  GridClear(grdMain);
  with dm1.OraQuery1, grdMain do begin
    First;
    BeginUpdate;
    RowCount := RecordCount+2;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('barcode').AsString;
      Cells[2, i] := FieldByName('goodsname').AsString;
      Cells[3, i] := FieldByName('pubname').AsString;
      Cells[4, i] := FieldByName('writer').AsString;
      Floats[5,i] := FieldByName('price').AsCurrency;
      if FieldByName('sale_price').AsCurrency = 0 then begin
        Floats[5,i] := FieldByName('price').AsCurrency;
      end else begin
        Floats[6,i] := FieldByName('sale_price').AsCurrency;
      end;
      Floats[7,i] := FieldByName('stock_ea').AsCurrency;
      AddButton(8, i, 32, 19, '상세', AdvGrid.haCenter, AdvGrid.vaCenter);

      Cells[31,i] := FieldByName('goodscode').AsString;
      Cells[32,i] := FieldByName('pubcode').AsString;
      Cells[33,i] := FieldByName('soldout_flag').AsString;
      Next;
    end;
    EndUpdate;
    for i := 0 to 9 do Cells[i, RowCount-1] := '';
    Cells[2, RowCount-1] := '도서종수 : ' + Add_Comma(IntTostr(RecordCount)) + ' 종';
    FloatingFooter.Invalidate;
    Row := 1;
    SetFocus;
  end;
end;

procedure TBM146.MenuItem3Click(Sender: TObject);
begin
  btnExcelSave.OnClick(Self);
end;

procedure TBM146.mnuGoodsOrderClick(Sender: TObject);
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

procedure TBM146.mnuUnionGoodsClick(Sender: TObject);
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

procedure TBM146.OnCate1_Display;
var
  i : integer;
begin
  {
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
  }
end;

procedure TBM146.OnCate2_Display;
var
  i : integer;
begin
  {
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
  }
end;

procedure TBM146.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 5] then Format.Format := '#,##0';
end;

procedure TBM146.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 6..15] then ExportCellAsString := True;
  if GridCol in [4, 5] then ExportCellAsString := False;
end;

procedure TBM146.btnClearClick(Sender: TObject);
begin
  edtFindText.Clear;

  rdKind1.Checked := True;
  rdKind2.Checked := False;
  rdKind3.Checked := False;
  rdKind4.Checked := False;

  chkbxStockZero.Checked := False;
  chkbxSoldoutFlag.Checked := True;
  chkbxPubDate.Checked := False;
  dtpFromDate.Enabled := False;
  dtpToDate.Enabled := False;
  chkbxOnCate.Checked := False;
  combxOncate1.Clear;
  combxOncate2.Clear;
  GridClear(grdMain);
  edtFindText.SetFocus;
end;

procedure TBM146.DetailDataFetch(iRow: Integer);
var
  xUrl, xString : string;
  xClientSecret , xClientId : string;
begin
  xClientId := '***';
  xClientSecret := '***';

  xUrl := '';
  xString := Trim(grdMain.Cells[1, iRow]);

  try
    RESTRequest1.Params.Clear;
    RESTRequest1.Params.AddItem('X-Naver-Client-Id', '***', TRESTRequestParameterKind.pkHTTPHEADER);
    RESTRequest1.Params.AddItem('X-Naver-Client-Secret', '***', TRESTRequestParameterKind.pkHTTPHEADER);
    RESTRequest1.Params.AddItem('display', '100', TRESTRequestParameterKind.pkGETorPOST);
    RESTRequest1.Params.AddItem('start', '1', TRESTRequestParameterKind.pkGETorPOST);
    RESTRequest1.Params.AddItem('sort', 'sim', TRESTRequestParameterKind.pkGETorPOST); //--sim, date, count
    RESTRequest1.Params.AddItem('query', xString, TRESTRequestParameterKind.pkGETorPOST);
    RESTRequest1.Execute;
    RESTResponseDataSetAdapter1.RootElement := 'items';
    while not FDMemTable1.eof do begin
      if Trim(FDMemTable1.FieldByName('image').AsString) <> '' then begin
        xUrl := Trim(FDMemTable1.FieldByName('image').AsString);
        Break;
      end;
      FDMemTable1.Next;
    end;
    {
    if FDMemTable1.RecordCount = 0 then begin
      xURL := '';
    end else begin
      xURL := Trim(FDMemTable1.FieldByName('image').AsString);
    end;
    }
  finally
    //--
  end;
  if not WebImage1.WebPicture.Busy then WebImage1.WebPicture.LoadFromURL(xUrl);

  with grdMain do begin
  {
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
             }
             {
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
              }
  end;
end;

end.
