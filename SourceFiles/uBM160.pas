unit uBM160;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  LMDBaseEdit, LMDCustomEdit, LMDCustomMaskEdit, LMDCustomExtCombo, LMDCheckListComboBox;

type
  TBM160 = class(TForm)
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
    Label33: TLabel;
    Label34: TLabel;
    grpbxKind1: TGroupBox;
    rbKind1: TRadioButton;
    rbKind2: TRadioButton;
    rbKind3: TRadioButton;
    edtFindPubName: TEdit;
    edtFindBizName: TEdit;
    GroupBox1: TGroupBox;
    Label35: TLabel;
    chkbxSaleDate: TCheckBox;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    GroupBox2: TGroupBox;
    Label52: TLabel;
    edtFindGoodsName: TEdit;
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
    OrderAppendPanel: TLMDSimplePanel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    edtAppendPubName: TEdit;
    edtAppendGoodsName: TEdit;
    Panel1: TPanel;
    btnOrderAppendAdd: TButton;
    btnOrderAppendAddCancel: TButton;
    edtOrderAppendBizName: TEdit;
    edtOrderAppendQuty: TEdit;
    Label50: TLabel;
    Label51: TLabel;
    lstbxOrderAppendBiz: TListBox;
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
    Label54: TLabel;
    cmbbxFromTime: TComboBox;
    cmbbxToTime: TComboBox;
    Label62: TLabel;
    chkbxOnCate: TCheckBox;
    combxOncate1: TComboBox;
    Label63: TLabel;
    combxOncate2: TComboBox;
    btnOrderAppend: TLMDButton;
    btnOrderRemove: TLMDButton;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    Label4: TLabel;
    Label6: TLabel;
    btnOrderAppend1: TLMDButton;
    btnOrderCustom: TLMDButton;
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
    Label8: TLabel;
    edtAppendWriter: TEdit;
    Label9: TLabel;
    edtAppendPrice: TEdit;
    edtOrderAppendBizCode: TEdit;
    edtAppendPubCode: TEdit;
    edtAppendGoodsCode: TEdit;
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
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    SaveDialog1: TSaveDialog;
    AdvGridExcelIO1: TAdvGridExcelIO;
    LMDCheckListComboBox1: TLMDCheckListComboBox;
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
    procedure chkbxSaleDateClick(Sender: TObject);
    procedure edtOrderAppendBizNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtOrderAppendBizNameChange(Sender: TObject);
    procedure edtOrderBizNameChangeExit(Sender: TObject);
    procedure chkbxOnCateClick(Sender: TObject);
    procedure combxOncate1Change(Sender: TObject);
    procedure rbKind1Click(Sender: TObject);
    procedure rbKind2Click(Sender: TObject);
    procedure rbKind3Click(Sender: TObject);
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
    procedure btnOrderBizChangeClick(Sender: TObject);
    procedure btnOrderAppend1Click(Sender: TObject);
    procedure btnOrderAppendAddCancelClick(Sender: TObject);
    procedure btnOrderAppendAddClick(Sender: TObject);
    procedure lstbxOrderAppendBizKeyPress(Sender: TObject; var Key: Char);
    procedure edtOrderAppendBizNameExit(Sender: TObject);
    procedure edtOrderAppendQutyExit(Sender: TObject);
    procedure mnuOrderBranchAppendClick(Sender: TObject);
    procedure btnOrderBranchAppendCancelClick(Sender: TObject);
    procedure grdOrderBranchStockGetAlignment(Sender: TObject; ARow,
      ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure cmbbxOrderBranchExit(Sender: TObject);
    procedure edtOrderBranchQutyExit(Sender: TObject);
    procedure btnOrderBranchAppendClick(Sender: TObject);
    procedure btnOrderCustomClick(Sender: TObject);
    procedure edtOrderBizNameChangeKeyPress(Sender: TObject; var Key: Char);
    procedure edtOrderBizNameChangeEnter(Sender: TObject);
    procedure edtOrderAppendBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure lstbxOrderAppendBizDblClick(Sender: TObject);
    procedure edtOrderAppendBizNameEnter(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure N3Click(Sender: TObject);
    procedure grdOrderClickSort(Sender: TObject; ACol: Integer);
  private
    { Private declarations }
    xBizSearchFlag : string;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure OnCate1_Display;
    procedure OnCate2_Display;
  public
    { Public declarations }
  end;

var
  BM160: TBM160;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM162, uBizFind1, uGoodsDetail;

procedure TBM160.btnOrderAppendAddCancelClick(Sender: TObject);
begin
  OrderAppendPanel.Visible := False;
  MainPanel.Enabled := True;
  grdOrder.SetFocus;
end;

procedure TBM160.btnOrderAppendAddClick(Sender: TObject);
var
  i, iRow, iCnt : integer;
  xSpecialFlag : string;
begin
  if edtOrderAppendQuty.Text = '0' then begin
    Application.MessageBox('주문수량을 정확하게 입력하여 주십시요', '확인', MB_OK);
    edtOrderAppendQuty.SetFocus;
    Exit;
  end;

  iRow := grdOrder.Row;

  iCnt := 0;
  SQLText := 'select count(goodscode) as gcnt '
           + 'from orders '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and goodscode = ''' + edtAppendGoodsCode.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if recordCount = 1 then iCnt := fieldbyname('gcnt').AsInteger;
  end;

  for i := 2 to grdOrder.RowCount-1 do begin
    if grdOrder.Cells[20, i] <> edtAppendGoodsCode.Text then Continue;
    if iCnt <= grdOrder.Ints[24, i] then Inc(iCnt);
  end;
  xSpecialFlag := IntToStr(iCnt);

  grdOrder.RowCount := grdOrder.RowCount + 1 ;
  grdOrder.FixedRows := 2;

  with grdOrder do begin
    BeginUpdate;
    Cells[0,  RowCount-1] := IntToStr(RowCount-2);
    Cells[1,  RowCount-1] := Cells[1, iRow];
    Cells[2,  RowCount-1] := Cells[2, iRow];
    Cells[3,  RowCount-1] := Cells[3, iRow];
    Floats[4, RowCount-1] := Floats[4, iRow];
    Floats[5, RowCount-1] := Floats[5, iRow];
    Floats[6, RowCount-1] := Floats[6, iRow];
    Floats[7, RowCount-1] := Floats[7, iRow];
    Floats[8, RowCount-1] := StrToCurr(Remove_Comma(edtOrderAppendQuty.Text));
    Floats[9, RowCount-1] := 0;
    Floats[10,RowCount-1] := StrToCurr(Remove_Comma(edtOrderAppendQuty.Text));
    Cells[11, RowCount-1] := Cells[11, iRow];
    Cells[12, RowCount-1] := edtOrderAppendBizName.Text;
    AddButton(13, RowCount-1, 32, 19, '취소', haCenter, vaCenter);
    Cells[20, RowCount-1] := Cells[20, iRow];  //--goodscode
    Cells[21, RowCount-1] := edtOrderAppendBizCode.Text;
    Cells[22, RowCount-1] := Cells[22, iRow];
    Cells[23, RowCount-1] := Cells[23, iRow];
    Cells[24, RowCount-1] := xSpecialFlag;  //--special_flag
    Row := RowCount-1;
    EndUpdate;
  end;
  btnOrderAppendAddCancel.OnClick(Self);
end;

procedure TBM160.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if AdvGridExcelIO1.AdvStringGrid = grdOrder then begin
    if GridCol in [0..3, 11..13] then ExportCellAsString := True;
    if GridCol in [4..10] then ExportCellAsString := False;
  end else begin
    if GridCol in [0..3, 9, 11..13] then ExportCellAsString := True;
    if GridCol in [4..8, 10] then ExportCellAsString := False;
  end;
end;

procedure TBM160.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM160.btnFindClick(Sender: TObject);
var
  i, n : integer;
  xKind, xFromDate, xToDate : string;
  TrimMaskString1, TrimMaskString2 : string;
begin
  if rbKind1.Checked then xKind := '9';
  if rbKind2.Checked then xKind := '1';
  if rbKind3.Checked then xKind := '4';

  xFromDate := FormatDateTime('yyyymmdd',dtpFromDate.Date) + cmbbxFromTime.Text + '0000';
  xToDate := FormatDateTime('yyyymmdd',dtpToDate.Date) + cmbbxToTime.Text + '9999';

  if (Length(Trim(edtFindPubName.Text)) = 0) and (Length(Trim(edtFindBizName.Text)) = 0) and
     (Length(Trim(edtFindGoodsName.Text)) = 0) and
     (not chkbxSaleDate.Checked) and (not chkbxOnCate.Checked) then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindPubName.SetFocus();
    Exit;
  end;

  TrimMaskString1 := StringReplace(TrimMask(edtFindGoodsName.Text),'''','''''',[rfReplaceAll]);
  TrimMaskString2 := StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]);

  GridClear(grdMain);
  try
    Screen.Cursor := crSQLWait;
    SQLText := 'select g.gname, g.goodscode, g.barcode, g.pname, g.pubcode, g.writer, g.price, ss.stock_ea, ss.branch_ea, '
             + '  nvl(o.order_date,'''') as order_date, nvl(o.orderstate_flag,'''') as orderstate_flag, '
             + '  nvl(o.goods_ea,0) as goods_ea, nvl(o.instock_ea,0) as instock_ea, nvl(o.remark,'''') as remark , ';
    if chkbxSaleDate.Checked then begin
      SQLText := SQLText + ' s.sale_ea ';
    end else begin
      SQLText := SQLText + ' 0 as sale_ea ';
    end;
    SQLText := SQLText
             + 'from '
             + '  (select g.goodscode, g.barcode, g.name gname, p.name pname, p.pubcode, g.writer, g.price '
             + '   from goods g, pub p '
             + '   where g.pubcode = p.pubcode ';
    if xKind <> '9' then SQLText := SQLText + ' and g.book_or_not = ''' + xKind + ''' ';
    if Length(Trim(edtFindPubName.Text)) <> 0  then begin
      SQLText := SQLText + ' and p.name like ''%' + edtFindPubName.Text + '%'' ';
    end;
    {
    if Length(Trim(edtFindBizName.Text)) <> 0  then begin
      SQLText := SQLText
               + '  and g.pubcode in (select mb.pubcode '
               + '                   from main_biz mb, biz b '
               + '                   where mb.bizcode = b.bizcode '
               + '                     and mb.branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '                     and b.name like ''%' + edtFindBizName.Text + '%'') ';
    end;
    }
    if Length(Trim(edtFindGoodsName.Text)) <> 0  then begin
      //--SQLText := SQLText + ' and g.name like ''%' + edtFindGoodsName.Text + '%'' ';
      SQLText := SQLText
               + '  and (replace(g.name,'' '','''') like ''%' + TrimMaskString1 + '%'' or g.name like ''%' + TrimMaskString2 + '%'') ';
    end;
    if chkbxOnCate.Checked then begin
      SQLText := SQLText
             + ' and g.oncate1_code = ''' + Format('%2.2d', [Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])]) + ''' ';
      if combxOncate2.ItemIndex <> 0 then begin
        SQLText := SQLText
             + ' and g.oncate2_code = ''' + Format('%2.2d', [Integer(combxOncate2.Items.Objects[combxOncate2.ItemIndex])]) + ''' ';
      end;
    end;
    SQLText := SQLText + ' ) g, ';

    if chkbxSaleDate.Checked then begin
      SQLText := SQLText
            + ' (select goodscode, sum(sale_ea) as sale_ea '
            + '  from (select sd.goodscode, sd.ea as sale_ea '
            + '        from sale s, salede sd '
            + '        where s.branchcode = ''' + MainForm.UserBranchCode + ''' '
            + '          and s.cancel_flag = ''0'' '
            + '          and s.sale_date||s.sale_time between ''' + xFromDate + ''' and ''' + xToDate + ''' '
            + '          and s.branchcode = sd.branchcode '
            + '          and s.salecode = sd.salecode '
            + '          and s.pos_no = sd.pos_no '
            + '          and sd.salediv_flag in (''1'',''2'') '
            + '       ) '
            + '  group by goodscode) s, ';
    end;
    if Length(Trim(edtFindBizName.Text)) = 0  then begin
      SQLText := SQLText
            + ' (select goodscode, sum(stock_ea) as stock_ea, sum(branch_ea) as branch_ea '
            + '  from '
            + '   (select goodscode, (commit_ea+sellout_ea+cashbuy_ea) as stock_ea, 0 as branch_ea '
            + '    from stock '
            + '    where branchcode = ''' + MainForm.UserBranchCode + ''' '
            + '   union all '
            + '    select goodscode, 0 as stock_ea, (commit_ea+sellout_ea+cashbuy_ea) as branch_ea '
            + '    from stock '
            + '    where branchcode <> ''' + MainForm.UserBranchCode + ''') '
            + '  group by goodscode) ss, '
            + ' (select s.goodscode, s.order_date, s.orderstate_flag, s.goods_ea, s.instock_ea, '
            + '    decode(s.orderstate_flag, ''4'', ''확정'',''예정'') as remark '
            + '  from orders s, (select goodscode, max(order_date) as order_date '
            + '                  from orders '
            + '                  where branchcode = ''' + MainForm.UserBranchCode + ''' '
            + '                  group by goodscode) sm '
            + '  where s.branchcode = ''' + MainForm.UserBranchCode + ''' '
            + '    and s.goodscode = sm.goodscode '
            + '    and s.order_date = sm.order_date) o '
            + 'where g.goodscode = ss.goodscode(+) '
            + '  and g.goodscode = o.goodscode(+) ';
    end else begin
      SQLText := SQLText
            + ' (select goodscode, sum(stock_ea) as stock_ea, sum(branch_ea) as branch_ea '
            + '  from '
            + '   (select s.goodscode, (s.commit_ea+s.sellout_ea+s.cashbuy_ea) as stock_ea, 0 as branch_ea '
            + '    from stock s, biz b '
            + '    where s.bizcode = b.bizcode '
            + '      and s.branchcode = ''' + MainForm.UserBranchCode + ''' '
            + '      and b.name like ''%' + edtFindBizName.Text + '%'' '
            + '   union all '
            + '    select s.goodscode, 0 as stock_ea, (s.commit_ea+s.sellout_ea+s.cashbuy_ea) as branch_ea '
            + '    from stock s, biz b '
            + '    where s.bizcode = b.bizcode '
            + '      and s.branchcode <> ''' + MainForm.UserBranchCode + ''' '
            + '      and b.name like ''%' + edtFindBizName.Text + '%'') '
            + '  group by goodscode) ss, '
            + ' (select s.goodscode, s.order_date, s.orderstate_flag, s.goods_ea, s.instock_ea, '
            + '    decode(s.orderstate_flag, ''4'', ''확정'',''예정'') as remark '
            + '  from orders s, (select goodscode, max(order_date) as order_date '
            + '                  from orders '
            + '                  where branchcode = ''' + MainForm.UserBranchCode + ''' '
            + '                  group by goodscode) sm '
            + '  where s.branchcode = ''' + MainForm.UserBranchCode + ''' '
            + '    and s.goodscode = sm.goodscode '
            + '    and s.order_date = sm.order_date) o '
            + 'where g.goodscode = ss.goodscode '
            + '  and g.goodscode = o.goodscode(+) ';
    end;
    if chkbxSaleDate.Checked then begin
      SQLText := SQLText
            + '  and g.goodscode = s.goodscode ';
    end;
    SQLText := SQLText
            + 'order by pname, gname';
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
        RowCount := RecordCount+2;
        FixedRows := 2;
      end;
      i := 1;
      for n := 1 to RecordCount do begin
        Inc(i);
        Cells[0, i] := inttostr(i-1);
        Cells[1, i] := FieldbyName('pname').AsString;
        Cells[2, i] := FieldbyName('gname').AsString;
        Cells[3, i] := FieldbyName('writer').AsString;
        Floats[4,i] := FieldbyName('price').AsCurrency;
        Floats[5,i] := FieldbyName('branch_ea').AsCurrency;
        Floats[6,i] := FieldbyName('stock_ea').AsCurrency;
        Floats[7,i] := FieldbyName('sale_ea').AsCurrency;

        if FieldbyName('orderstate_flag').asstring <> '4' then begin
          Floats[8, i] := FieldbyName('goods_ea').AsCurrency;
        end else begin
          Floats[8, i] := 0;
        end;
        Cells[9,  i] := copy(FieldbyName('order_date').AsString,1,4) + '-'
                      + copy(FieldbyName('order_date').AsString,5,2) + '-'
                      + copy(FieldbyName('order_date').AsString,7,2);
        Floats[10,i] := FieldbyName('goods_ea').AsCurrency;
        Cells[11, i] := FieldbyName('remark').AsString;
        AddButton(12, i, 32, 19, '...', haCenter, vaCenter);
        Cells[13, i] := FieldbyName('barcode').AsString;
        Cells[20, i] := FieldbyName('goodscode').AsString;
        Next;
      end;
    end;
    grdMain.SetFocus;
    grdMain.SelectRange(8, 8, 2, 2);
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM160.btnOrdeBizClick(Sender: TObject);
begin
  with OrderBizChangePanel do begin
    if (grdOrder.Row > 1) and (grdOrder.Row < grdOrder.RowCount) then begin
      MainPanel.Enabled := False;
      OrderBizChangePanel.Visible := True;
      OrderBizChangePanel.Top := 161;
      OrderBizChangePanel.Left := 245;
      rbSelectAllBiz.Checked := False;
      rbSelectCurrentBiz.Checked := True;
      edtOrderBizNameChange.Clear;
      edtOrderBizCodeChange.Clear;
      edtOrderBizNameChange.SetFocus;
    end;
  end;
end;

procedure TBM160.btnOrderAppend1Click(Sender: TObject);
begin
  with OrderAppendPanel do begin
    if (grdOrder.Row > 1) and (grdOrder.Row < grdOrder.RowCount) then begin
      MainPanel.Enabled := False;
      OrderAppendPanel.Visible := True;
      OrderAppendPanel.Top := 161;
      OrderAppendPanel.Left := 230;

      edtAppendPubName.Text := grdOrder.Cells[1, grdOrder.Row];
      edtAppendGoodsName.Text := grdOrder.Cells[2, grdOrder.Row];
      edtAppendWriter.Text := grdOrder.Cells[3, grdOrder.Row];
      edtAppendPrice.Text := Add_Comma(Remove_Comma(grdOrder.Cells[4, grdOrder.Row]));
      //--edtAppendPubCode.Text := grdOrder.Cells[1, grdOrder.Row];
      edtAppendGoodsCode.Text := grdOrder.Cells[20, grdOrder.Row];

      edtOrderAppendBizName.Clear;
      edtOrderAppendBizCode.Clear;
      edtOrderAppendQuty.Clear;
      edtOrderAppendBizName.SetFocus;
    end;
  end;
end;

procedure TBM160.btnOrderAppendClick(Sender: TObject);
var
  i : integer;
  tmpBizCode, tmpBizName, tmpFromDate, tmpToDate : string;
begin
  with grdMain  do begin
    if Length(Cells[0, 2]) = 0 then Exit;

    if Floats[8, Row] = 0 then begin
      Application.MessageBox('주문수량을 정확하게 입력하여 주십시요', '확인', MB_OK);
      grdMain.SetFocus;
      Exit;
    end;

    for i := 2 to grdOrder.RowCount-1 do begin
      if grdOrder.Cells[20, i] = Cells[20, Row] then begin
        Application.MessageBox('주문 도서가 중복되었습니다.', '확인', MB_OK);
        grdMain.SetFocus;
        Exit;
      end;
    end;

    if (grdOrder.RowCount = 3) and (grdOrder.Cells[0, 2] = '')  then
    else begin
      grdOrder.RowCount := grdOrder.RowCount+1 ;
      grdOrder.FixedRows := 2;
    end;

    tmpBizCode := '';
    tmpBizName := '';
    tmpFromDate := FormatDateTime('yyyymmdd',dtpFromDate.Date);
    tmpToDate := FormatDateTime('yyyymmdd',dtpToDate.Date);

    //--tmpBizCode
    SQLText := 'select distinct b.bizcode, b.name '
             + 'from salede s, biz b '
             + 'where s.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and s.goodscode = ''' + grdMain.Cells[20, grdMain.Row] + ''' '
             + '  and s.sale_date between ''' + tmpFromDate + ''' and ''' + tmpToDate + ''' '
             + '  and s.bizcode = b.bizcode '
             + 'order by b.bizcode ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount > 0 then begin
        tmpBizName := FieldByName('name').AsString;
        tmpBizCode := FieldByName('bizcode').AsString;
      end;
    end;

    //--MainBiz_Call => 최종판매일자 기준
    SQLText := 'select s.sale_date, s.ea, b.bizcode, b.name, bd.buy_rate, bd.sendway_flag '
             + ' from salede s, biz b, bizde bd '
             + ' where s.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '   and s.goodscode = ''' + grdMain.Cells[20, grdMain.Row] + ''' '
             + '   and s.sale_date between ''' + tmpFromDate + ''' and ''' + tmpToDate + ''' '
             + '   and s.branchcode = bd.branchcode '
             + '   and s.bizcode = b.bizcode '
             + '   and b.bizcode = bd.bizcode '
             + ' order by s.sale_date desc, s.ea desc ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        //--Main_Biz
        SQLText := ' select b.bizcode, b.name, bd.buy_rate, bd.sendway_flag '
                 + ' from goods g, main_biz mb, biz b, bizde bd '
                 + ' where g.goodscode = ''' + grdMain.Cells[20, grdMain.Row] + ''' '
                 + '   and bd.branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '   and bd.branchcode = mb.branchcode '
                 + '   and mb.pubCode = g.pubcode '
                 + '   and b.bizcode = mb.bizcode '
                 + '   and bd.bizcode = mb.bizcode ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            tmpBizName := FieldByName('name').AsString;
            tmpBizCode := FieldByName('bizcode').AsString;
          end;
        end;
      end else begin
        tmpBizName := FieldByName('name').AsString;
        tmpBizCode := FieldByName('bizcode').AsString;
      end;
      //--grdOrder.Cells[12, grdOrder.RowCount-1] := FieldByName('name').AsString;
      //--grdOrder.Cells[21, grdOrder.RowCount-1] := FieldByName('bizcode').AsString;
      grdOrder.Cells[12, grdOrder.RowCount-1] := tmpBizName;
      grdOrder.Cells[21, grdOrder.RowCount-1] := tmpBizCode;
      grdOrder.Cells[22, grdOrder.RowCount-1] := '1';
      grdOrder.Cells[11, grdOrder.RowCount-1] := 'FaxServer';
      {
      if FieldByName('sendway_flag').AsString = '0' then begin
        grdOrder.Cells[22, grdOrder.RowCount-1] := '1';
        grdOrder.Cells[11, grdOrder.RowCount-1] := 'FaxServer';
      end else begin
        grdOrder.Cells[22, grdOrder.RowCount-1] := '2' ;
        grdOrder.Cells[11, grdOrder.RowCount-1] := 'E-Mail';
      end;
      }
      grdOrder.Cells[23, grdOrder.RowCount-1] := FieldByName('buy_rate').AsString;
      grdOrder.Cells[24, grdOrder.RowCount-1] := '0';  //--special_flag
    end;

    grdOrder.Cells[0,  grdOrder.RowCount-1] := IntToStr(grdOrder.RowCount-2);
    grdOrder.Cells[1,  grdOrder.RowCount-1] := Cells[1, Row];
    grdOrder.Cells[2,  grdOrder.RowCount-1] := Cells[2, Row];
    grdOrder.Cells[3,  grdOrder.RowCount-1] := Cells[3, Row];
    grdOrder.Floats[4, grdOrder.RowCount-1] := Floats[4, Row];
    grdOrder.Floats[5, grdOrder.RowCount-1] := Floats[6, Row];
    grdOrder.Floats[6, grdOrder.RowCount-1] := Floats[7, Row];
    grdOrder.Floats[7, grdOrder.RowCount-1] := 0;  //--rorder_ea
    grdOrder.Floats[8, grdOrder.RowCount-1] := Floats[8, Row];
    grdOrder.Floats[9, grdOrder.RowCount-1] := 0;
    grdOrder.Floats[10,grdOrder.RowCount-1] := Floats[8, Row];
    grdOrder.AddButton(13, grdOrder.RowCount-1, 32, 19, '취소', haCenter, vaCenter);

    grdOrder.BeginUpdate;
    grdOrder.Cells[20, grdOrder.RowCount-1] := Cells[20, Row];  //--goodscode
    grdOrder.EndUpdate;

    grdOrder.Row := grdOrder.RowCount-1;

  end;
  grdMain.SetFocus;
end;

procedure TBM160.btnOrderBizChangeCancelClick(Sender: TObject);
begin
  OrderBizChangePanel.Visible := False;
  MainPanel.Enabled := True;
  grdOrder.SetFocus;
end;

procedure TBM160.btnOrderBizChangeClick(Sender: TObject);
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
    for i := 2 to grdOrder.RowCount-1 do begin
      grdOrder.Cells[12, i] := edtOrderBizNameChange.Text;
      grdOrder.Cells[21, i] := edtOrderBizCodeChange.Text;
      grdOrder.Cells[23, i] := IntToStr(xBuyRate);
    end;
    grdOrder.EndUpdate;
  end else if rbSelectCurrentBiz.Checked then begin
    grdOrder.BeginUpdate;
    for i := 2 to grdOrder.RowCount-1 do begin
      if grdOrder.RowSelect[i] then begin
        grdOrder.Cells[12, i] := edtOrderBizNameChange.Text;
        grdOrder.Cells[21, i] := edtOrderBizCodeChange.Text;
        grdOrder.Cells[23, i] := IntToStr(xBuyRate);
      end;
    end;
    grdOrder.EndUpdate;
  end;
  btnOrderBizChangeCancel.OnClick(Self);
end;

procedure TBM160.btnOrderBranchAppendCancelClick(Sender: TObject);
begin
  OrderBranchPanel.Visible := False;
  MainPanel.Enabled := True;
end;

procedure TBM160.btnOrderBranchAppendClick(Sender: TObject);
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

procedure TBM160.btnOrderCustomClick(Sender: TObject);
begin
  BM162 := TBM162.Create(Self);
  try
    BM162.FormStyle := fsNormal;
    BM162.BorderStyle := bsSizeable;
    BM162.Visible := False;
    BM162.ShowModal;
  finally
    BM162.Free;
  end;
  grdMain.SetFocus;
end;

procedure TBM160.btnOrderRemoveClick(Sender: TObject);
begin
  with grdOrder do begin
    if Length(Cells[0, Row]) = 0 then begin
      Exit;
    end else begin
      if Trim(SelectedText()) <> '' then begin
        ClearRows(Row, 1);
        if RowCount > 3 then begin
          RemoveSelectedRows;
          AutoNumberCol(0);
        end;
      end;
    end;
  end;
  grdOrder.SetFocus;
end;

procedure TBM160.btnOrderSendClick(Sender: TObject);
begin
  with OrderSendChangePanel do begin
    if (grdOrder.Row > 1) and (grdOrder.Row < grdOrder.RowCount) then begin
      MainPanel.Enabled := False;
      OrderSendChangePanel.Visible := True;
      OrderSendChangePanel.Top := 161;
      OrderSendChangePanel.Left := 580;
      rbSelectAll.Checked := False;
      rbSelectCurrent.Checked := True;
      if grdOrder.Cells[22, grdOrder.Row] = '1' then rbSelectFaxServer.Checked := True;
      if grdOrder.Cells[22, grdOrder.Row] = '2' then rbSelectEMail.Checked := True;
      if grdOrder.Cells[22, grdOrder.Row] = '3' then rbSelectFax.Checked := True;
      if grdOrder.Cells[22, grdOrder.Row] = '4' then rbSelectTel.Checked := True;
      btnOrderSendChange.SetFocus;
    end;
  end;
end;

procedure TBM160.btnOrderSendChangeCancelClick(Sender: TObject);
begin
  OrderSendChangePanel.Visible := False;
  MainPanel.Enabled := True;
  grdOrder.SetFocus;
end;

procedure TBM160.btnOrderSendChangeClick(Sender: TObject);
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
    for i := 2 to grdOrder.RowCount-1 do begin
      grdOrder.Cells[11, i] := xKindName;
      grdOrder.Cells[22, i] := xKindFlag;
    end;
    grdOrder.EndUpdate;
  end else if rbSelectCurrent.Checked then begin
    grdOrder.BeginUpdate;
    for i := 2 to grdOrder.RowCount-1 do begin
      if grdOrder.RowSelect[i] then begin
        grdOrder.Cells[11, i] := xKindName;
        grdOrder.Cells[22, i] := xKindFlag;
      end;
    end;
    grdOrder.EndUpdate;
  end;
  btnOrderSendChangeCancel.OnClick(Self);
end;

procedure TBM160.btnRegistClick(Sender: TObject);
var
  i : integer;
  xOrderBranchCode : String;
begin
  with grdOrder do begin
    for i := 2 to RowCount-1 do begin
      if Cells[21, i] = '' then begin
        Application.MessageBox('매입처가 선택이 안된것이 존재합니다',ddcaution,mb_ok);
        SelectRange(12, 12, Row, Row);
        Exit;
      end;
    end;
  end;

  dm1.OraSession1.StartTransaction;
  try
    with grdOrder do begin

      for i := 2 to RowCount-1 do begin

        SQLText := 'select * from bizde '
                 + 'where BranchCode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and bizcode = ''' + Cells[21, i] + ''' ';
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
                 + '  and special_flag = ''' + Cells[24, i] + ''' '
                 + '  and buydiv_flag = ''1'' '
                 + '  and goodscode = ''' + Cells[20, i] + ''' ';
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
                     + ' ''' + Cells[21, i] + ''', '
                     + ' ''' + FormatDateTime('yyyymmdd',Now()) + ''', '
                     + ' ''' + Cells[20, i] + ''', '
                     + ' ''1'', '
                     + ' '   + Cells[23, i] + ', '
                     + ' '   + FloatToStr(Floats[8, i]) + ', '
                     + ' ''' + Cells[24, i] + ''', '
                     + ' ''' + Cells[22, i] + ''', '
                     + ' ''' + MainForm.UserCode + ''', '
                     + ' ''' + xOrderBranchCode + ''', '
                     + ' ''1'', '
                     + ' 0)';
          end else begin
            SQLText := 'update Orders set '
                    + '   bizcode = ''' + Cells[21, i] + ''', '
                    + '   order_date = ''' + FormatDateTime('yyyymmdd',Now()) + ''', '
                    + '   buy_rate = ' + Cells[23, i] + ', '
                    + '   goods_ea = ' + FloatToStr(Floats[8, i]) + ', '
                    + '   order_branchcode = ''' + xOrderBranchCode + ''', '
                    + '   fax_date = null, '
                    + '   order_flag = ''' + Cells[22, i] + ''', '
                    + '   emp_no = ''' + MainForm.UserCode + ''', '
                    + '   decision_no = null, '
                    + '   orderstate_flag = ''1'', '
                    + '   instock_ea = 0 '
                    + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                    + '  and special_flag = ''' + Cells[24, i] + ''' '
                    + '  and buydiv_flag = ''1'' '
                    + '  and goodscode = ''' + Cells[20, i] + ''' ';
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
      edtFindPubName.SetFocus;
    end;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('주문 등록에 실패하였습니다','확인',mb_ok);
  end;
end;

procedure TBM160.chkbxOnCateClick(Sender: TObject);
begin
  if rbKind1.Checked then begin
    Application.MessageBox('도서 또는 문구를 선택하셔야 합니다.', '확인', MB_OK);
    rbKind1.SetFocus();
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

procedure TBM160.chkbxSaleDateClick(Sender: TObject);
begin
  if chkbxSaleDate.Checked then begin
    dtpFromDate.Enabled := True;
    dtpToDate.Enabled := True;
    dtpFromDate.Date := Now;
    dtpToDate.Date := Now();
    cmbbxFromTime.Enabled := True;
    cmbbxFromTime.ItemIndex := 8;
    cmbbxToTime.Enabled := True;
    cmbbxToTime.ItemIndex := 19;
  end else begin
    dtpFromDate.Enabled := False;
    dtpToDate.Enabled := False;
    cmbbxFromTime.Enabled := False;
    cmbbxToTime.Enabled := False;
  end;
end;

procedure TBM160.cmbbxOrderBranchExit(Sender: TObject);
begin
  edtOrderBranchBranchcode.Text := IntToStr(Integer(cmbbxOrderBranch.Items.Objects[cmbbxOrderBranch.ItemIndex]));
end;

procedure TBM160.combxOncate1Change(Sender: TObject);
begin
  OnCate2_Display;
end;

procedure TBM160.edtOrderBizNameChangeEnter(Sender: TObject);
begin
  edtOrderBizNameChange.Clear;
  edtOrderBizCodeChange.Clear;
end;

procedure TBM160.edtOrderBizNameChangeExit(Sender: TObject);
begin
  if (not edtOrderBizNameChange.Modified) or (edtOrderBizNameChange.Text = '') then Exit;

  SQLText := 'select * from biz where name = ''' + Trim(edtOrderBizNameChange.Text) + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtOrderBizNameChange.Text := FieldByName('name').AsString;
      edtOrderBizNameChange.Modified := False;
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

procedure TBM160.edtOrderBizNameChangeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM160.edtOrderBranchQutyExit(Sender: TObject);
begin
  if Length(Trim(edtOrderBranchQuty.Text)) = 0 then edtOrderBranchQuty.Text := '0';
  edtOrderBranchQuty.Text := Add_Comma(edtOrderBranchQuty.Text);
end;

procedure TBM160.edtOrderAppendBizNameChange(Sender: TObject);
begin
  if not edtOrderAppendBizName.Modified then Exit;

  if not lstbxOrderAppendBiz.Visible then begin
    lstbxOrderAppendBiz.Visible := True;
    lstbxOrderAppendBiz.Left := edtOrderAppendBizName.Left - 80;
    lstbxOrderAppendBiz.Top := edtOrderAppendBizName.Top + edtOrderAppendBizName.Height;
    lstbxOrderAppendBiz.Height := 70;
    lstbxOrderAppendBiz.Width := edtOrderAppendBizName.Width + 80;
  end;

  SQLText := 'select distinct(name) as name, bizcode '
           + 'from biz '
           + 'where biz_div in (''1'', ''3'') '
           + '  and name like ''%' + edtOrderAppendBizName.Text + '%'' '
           + '  and rownum < 21 '
           + 'order by name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxOrderAppendBiz.Clear;
    while not EOF do begin
      lstbxOrderAppendBiz.Items.Add(fieldbyname('bizcode').asstring + ' | ' + fieldbyname('name').asstring);
      Next;
    end;
  end;
end;

procedure TBM160.edtOrderAppendBizNameEnter(Sender: TObject);
begin
  xBizSearchFlag := 'Y';
  edtOrderAppendBizName.Clear;
  edtOrderAppendBizCode.Clear;
end;

procedure TBM160.edtOrderAppendBizNameExit(Sender: TObject);
begin
  if (not edtOrderAppendBizName.Modified) or (xBizSearchFlag = 'Y') then Exit;

  SQLText := 'select * from biz where name = ''' + Trim(edtOrderAppendBizName.Text) + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtOrderAppendBizName.Text := FieldByName('name').AsString;
      edtOrderAppendBizName.Modified := False;
      edtOrderAppendBizCode.Text := FieldByName('bizcode').AsString;
    end else begin
      BizFind1 := TBizFind1.Create(Self);
      try
        BizFind1.txtSelectName := edtOrderAppendBizName.Text;
        BizFind1.ShowModal;
      finally
        if BizFind1.ModalResult = mrOk then begin
          edtOrderAppendBizName.Text := BizFind1.txtSelectName;
          edtOrderAppendBizCode.Text := BizFind1.txtSelectCode;
        end else begin
          edtOrderAppendBizName.Clear;
          edtOrderAppendBizCode.Clear;
        end;
        BizFind1.Free;
      end;
      if edtOrderAppendBizCode.Text = '' then edtOrderAppendBizName.SetFocus;
    end;
  end;

  SQLText := 'select * from bizde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode  = ''' + edtOrderAppendBizCode.Text + ''' ';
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

procedure TBM160.edtOrderAppendBizNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxOrderAppendBiz.Visible = True then begin
                lstbxOrderAppendBiz.ItemIndex := 0;
                lstbxOrderAppendBiz.SetFocus;
              end;
  end;
end;

procedure TBM160.edtOrderAppendBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    xBizSearchFlag := 'N';
    lstbxOrderAppendBiz.Visible := False;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM160.edtOrderAppendQutyExit(Sender: TObject);
begin
  if Length(Trim(edtOrderAppendQuty.Text)) = 0 then edtOrderAppendQuty.Text := '0';
  edtOrderAppendQuty.Text := Add_Comma(edtOrderAppendQuty.Text);
end;

procedure TBM160.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Sender = edtOrderAppendBizName then lstbxOrderAppendBiz.Visible := False;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM160.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM160.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Form_Close(grdOrder) then begin
    Canclose := True;
  end else begin
    if Application.MessageBox('자료가 남아있습니다.'+#13+#13+'그래도 닫고 싶으시면  확인 버튼을 누르십시요.', '확인', MB_OKCANCEL) = IDOK then begin
      Canclose := True;
    end else begin
      Canclose := False;
    end;
  end;
end;

procedure TBM160.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(13, 20);
  grdOrder.HideColumns(14, 30);

  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if not (i in [5,6,9..11]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(5, 0, 2, 1);
    Cells[5, 1] := '타지점';
    Cells[6, 1] := '조회지점';
    MergeCells(9, 0, 3, 1);
    Cells[9, 1] := '일자';
    Cells[10, 1] := '주문';
    Cells[11, 1] := '구분';
  end;

  with grdOrder do begin
    for i := 0 to ColCount-1 do begin
      if Length(ColumnHeaders.Strings[i]) > 0 then MergeCells(i, 0, 1, 2);
    end;
  end;
  Merge3Set(grdOrder, 8, '주문수량');

  grdOrder.Combobox.Clear ;
  grdOrder.Combobox.Items.Add('FaxServer');
  grdOrder.Combobox.Items.Add('E-Mail');
  grdOrder.Combobox.Items.Add('Fax');
  grdOrder.Combobox.Items.Add('Tel');

  rbKind1.Checked := False;
  rbKind2.Checked := True;
  rbKind2.Checked := False;
end;

procedure TBM160.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
//    VK_F7 : btnCancelClick(Self);
    VK_F8 : btnRegistClick(Self);
//    VK_F9 : btnModifyClick(Self);
  end;
end;

procedure TBM160.FormShow(Sender: TObject);
begin
  rbKind1.Checked := False;
  rbKind2.Checked := True;
  rbKind3.Checked := False;
  chkbxSaleDate.Checked := True;
  chkbxOnCate.Checked := True;

  edtFindPubName.SetFocus;
end;

procedure TBM160.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM160.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 1) and (ACol = 12) then begin
    grdMain.Row := ARow;
    grdMain.SetFocus;
    GoodsDetail := TGoodsDetail.Create(self);
    try
      GoodsDetail.xPublicModifyCheck := 'Y';
      GoodsDetail.xPublicDetailGoodsCode := grdMain.Cells[20, ARow];
      GoodsDetail.ShowModal;
    finally
      GoodsDetail.Free;
    end;
  end;
end;

procedure TBM160.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (Acol in [8, 11]) and (ARow > 1) and (Length(grdMain.Cells[0, ARow]) > 0)then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM160.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnOrderAppend.OnClick(self);
end;

procedure TBM160.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..8, 10]) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [9, 11, 12]) then HAlign := taCenter;
end;

procedure TBM160.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol in [6, 8]) and (ARow > 1) then ABrush.Color := $00F0D9BB;
end;

procedure TBM160.grdMainKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then begin
    if grdMain.Col = 8 then begin
      btnOrderAppend.OnClick(self);
      Enter_Key(Sender, Key);
    end;
  end;
end;

procedure TBM160.grdOrderBranchStockGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  HAlign := taCenter;
end;

procedure TBM160.grdOrderButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  grdOrder.Row := ARow;
  if (ARow > 1) and (ACol = 13) then btnOrderRemove.OnClick(Self);
end;

procedure TBM160.grdOrderCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ACol in [8, 11]) and (ARow > 1) and (Length(grdOrder.Cells[0, ARow]) > 0)then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM160.grdOrderCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  with grdOrder do begin
    if (Col in [8]) and ((Row > 1) and (Row <= RowCount-1)) then begin
      Floats[10, Row] := Floats[8, Row] + Floats[9, Row];
    end;
    if Col = 11 then begin
      if Value = 'FaxServer' then
        Cells[22, Row] := '1'
      else if Value = 'E-Mail' then
        Cells[22, Row] := '2'
      else if Value = 'Fax' then
        Cells[22, Row] := '3'
      else if Value = 'Tel' then
        Cells[22, Row] := '4';
    end;
  end;
end;

procedure TBM160.grdOrderClickSort(Sender: TObject; ACol: Integer);
begin
  with grdOrder do begin
    if ACol in [0..12] then begin
      UnHideColumns(14, 30);
      SortSettings.Column := ACol;
      QSort;
      grdMain.HideColumns(14, 30);
      AutoNumberCol(0);
      Row := 2;
      SetFocus;
    end;
  end;
end;

procedure TBM160.grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  if (ACol = 0 ) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..10]) then HAlign := taRightJustify;
end;

procedure TBM160.grdOrderGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol = 8) and (ARow > 1) then ABrush.Color := $00F0D9BB;
  if (ACol = 10) and (ARow > 1) then ABrush.Color := clInfoBk;
end;

procedure TBM160.grdOrderGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if ACol = 11 then AEditor := edComboList;
end;

procedure TBM160.lstbxOrderAppendBizDblClick(Sender: TObject);
var
  xBizName, xBizCode : string;
begin
  xBizSearchFlag := 'N';
  xBizCode := Copy(lstbxOrderAppendBiz.Items.Strings[lstbxOrderAppendBiz.ItemIndex], 1, 5);
  xBizName := Copy(lstbxOrderAppendBiz.Items.Strings[lstbxOrderAppendBiz.ItemIndex], 9, Length(lstbxOrderAppendBiz.Items.Strings[lstbxOrderAppendBiz.ItemIndex]));

  SQLText := 'select * from biz where bizcode = ''' + xBizCode + ''' ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtOrderAppendBizName.Text := FieldByName('name').AsString;
      edtOrderAppendBizCode.Text := FieldByName('bizcode').AsString;
    end else begin
      edtOrderAppendBizName.Clear;
      edtOrderAppendBizCode.Clear;
    end;
  end;
  lstbxOrderAppendBiz.Visible := False;
  edtOrderAppendQuty.SetFocus;

  SQLText := 'select * from bizde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode  = ''' + edtOrderAppendBizCode.Text + ''' ';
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

procedure TBM160.lstbxOrderAppendBizKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxOrderAppendBiz.OnDblClick(Self);
  end;
end;

procedure TBM160.mnuOrderBranchAppendClick(Sender: TObject);
//--var
  //--i, iRow : integer;
begin
  {
  iRow := grdMain.Row;
  if grdMain.Cells[1, iRow] = '' then Exit;

  MainPanel.Enabled := False;
  OrderBranchPanel.Visible := True;
  OrderBranchPanel.Top := 161;
  OrderBranchPanel.Left := 230;

  //--Base Info
  edtOrderBranchPubName.Text := grdMain.Cells[1, iRow];
  edtOrderBranchGoodsName.Text := grdMain.Cells[2, iRow];
  edtOrderBranchWriter.Text := grdMain.Cells[3, iRow];
  edtOrderBranchPrice.Text := Add_Comma(Remove_Comma(grdMain.Cells[4, iRow]));
  edtOrderBranchGoodsCode.Text := grdMain.Cells[20, iRow];

  //--Stock Info
  GridClear(grdOrderBranchStock);
  SQLText := 'select sum(ea201) as ea201, sum(ea202) as ea202, sum(ea203) as ea203, '
           + '  sum(ea204) as ea204, sum(ea205) as ea205, sum(ea206) as ea206 '
           + 'from '
           + '  (select (commit_ea+cashbuy_ea) as ea201, 0 as ea202, 0 as ea203, 0 as ea204, 0 as ea205, 0 as ea206 '
           + '   from stock '
           + '   where branchcode = ''201'' '
           + '     and goodscode = ''' + grdMain.Cells[20, iRow] + ''' '
           + '  union all '
           + '   select 0 as ea201, (commit_ea+cashbuy_ea) as ea202, 0 as ea203, 0 as ea204, 0 as ea205, 0 as ea206 '
           + '   from stock '
           + '   where branchcode = ''202'' '
           + '     and goodscode = ''' + grdMain.Cells[20, iRow] + ''' '
           + '  union all '
           + '   select 0 as ea201, 0 as ea202, (commit_ea+cashbuy_ea) as ea203, 0 as ea204, 0 as ea205, 0 as ea206 '
           + '   from stock '
           + '   where branchcode = ''206'' '
           + '     and goodscode = ''' + grdMain.Cells[20, iRow] + ''' '
           + '  union all '
           + '   select 0 as ea201, 0 as ea202, 0 as ea203, (commit_ea+cashbuy_ea) as ea204, 0 as ea205, 0 as ea206 '
           + '   from stock '
           + '   where branchcode = ''208'' '
           + '     and goodscode = ''' + grdMain.Cells[20, iRow] + ''' '
           + '  union all '
           + '   select 0 as ea201, 0 as ea202, 0 as ea203, 0 as ea204, (commit_ea+cashbuy_ea) as ea205, 0 as ea206 '
           + '   from stock '
           + '   where branchcode = ''209'' '
           + '     and goodscode = ''' + grdMain.Cells[20, iRow] + ''' '
           + '  union all '
           + '   select 0 as ea201, 0 as ea202, 0 as ea203, 0 as ea204, 0 as ea205, (commit_ea+cashbuy_ea) as ea206 '
           + '   from stock '
           + '   where branchcode = ''210'' '
           + '     and goodscode = ''' + grdMain.Cells[20, iRow] + ''' '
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
        cmbbxOrderBranch.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('branchcode').AsInteger));
        Next;
      end;
    end;
  end;
  cmbbxOrderBranch.ItemIndex := 0;
  edtOrderBranchQuty.Clear;
  cmbbxOrderBranch.SetFocus;
  }
end;

procedure TBM160.N2Click(Sender: TObject);
begin
  AdvGridExcelIO1.AdvStringGrid := grdOrder;
  if SaveDialog1.Execute then AdvGridExcelIO1.XLSExport(SaveDialog1.FileName);
  grdOrder.SetFocus;
end;

procedure TBM160.N3Click(Sender: TObject);
begin
  AdvGridExcelIO1.AdvStringGrid := grdMain;
  grdMain.UnHideColumns(13,20);
  grdMain.HideColumns(14,20);
  if SaveDialog1.Execute then AdvGridExcelIO1.XLSExport(SaveDialog1.FileName);
  grdMain.UnHideColumns(14,20);
  grdMain.HideColumns(13,20);
  grdOrder.SetFocus;
end;

procedure TBM160.OnCate1_Display;
var
  i : integer;
  Kind : string;
begin
  Kind := '1';
  if rbKind3.Checked then Kind := '4';

  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + Kind + ''' '
           + 'order by oncate1_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    combxOncate1.Clear;
    LMDCheckListComboBox1.Clear;
    for i := 0 to RecordCount-1 do begin
      combxOncate1.Items.AddObject(Trim(FieldByName('oncate1_name').AsString), TObject(FieldByName('oncate1_code').AsInteger));
      LMDCheckListComboBox1.Items.AddObject(Trim(FieldByName('oncate1_name').AsString), TObject(FieldByName('oncate1_code').AsInteger));
      Next;
    end;
    combxOncate1.ItemIndex := 0;
  end;
end;

procedure TBM160.OnCate2_Display;
var
  i : integer;
  Kind : string;
begin
  Kind := '1';
  if rbKind3.Checked then Kind := '4';

  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + Kind + ''' '
           + '  and oncate1_code = ''' + Format('%2.2d', [Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])]) + ''' '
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

procedure TBM160.rbKind1Click(Sender: TObject);
begin
  chkbxOnCate.Checked := False;
end;

procedure TBM160.rbKind2Click(Sender: TObject);
begin
  if chkbxOnCate.Checked then begin
    chkbxOnCate.Checked := False;
    chkbxOnCate.Checked := True;
  end;
end;

procedure TBM160.rbKind3Click(Sender: TObject);
begin
  if chkbxOnCate.Checked then begin
    chkbxOnCate.Checked := False;
    chkbxOnCate.Checked := True;
  end;
end;

procedure TBM160.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
