unit uBM165;

interface

uses
  GUnit, ShellAPI, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel;

type
  TBM165 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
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
    tbnOrderPia: TLMDButton;
    Label44: TLabel;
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
    Label2: TLabel;
    edtModifyOrderDate: TEdit;
    Label6: TLabel;
    edtModifyBizName: TEdit;
    edtModifyBizCode: TEdit;
    lstbxModifyBiz: TListBox;
    grpbxKind1: TGroupBox;
    rbKind1: TRadioButton;
    rbKind2: TRadioButton;
    edtFindBizName: TEdit;
    edtFindBizCode: TEdit;
    lstbxFinddBiz: TListBox;
    OrderGoodsPanel2: TLMDSimplePanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    edtModifyPubName2: TEdit;
    edtModifyGoodsName2: TEdit;
    Panel1: TPanel;
    btnOrderModify2: TButton;
    btnOrderModifyCancel2: TButton;
    edtModifyQuty2: TEdit;
    edtModifyPrice2: TEdit;
    edtModifyOrderBranchCode2: TEdit;
    cmbbxOrderBranch2: TComboBox;
    edtModifyBizName2: TEdit;
    edtModifyBizCode2: TEdit;
    lstbxModifyBiz2: TListBox;
    GroupBox1: TGroupBox;
    rbKind11: TRadioButton;
    rbKind22: TRadioButton;
    Label16: TLabel;
    edtModifySpecialName: TEdit;
    Label17: TLabel;
    edtModifyBuyRate: TEdit;
    Label18: TLabel;
    edtModifyBranchName: TEdit;
    edtModifyBranchCode: TEdit;
    edtModifySpecialFlag: TEdit;
    cmbbxModifyDivName: TComboBox;
    edtModifyDivFlag: TEdit;
    Label19: TLabel;
    edtModifyBranchName2: TEdit;
    edtModifyBranchCode2: TEdit;
    Label20: TLabel;
    edtModifyOrderDate2: TEdit;
    edtModifyOrderIndex2: TEdit;
    btnBizApploval: TLMDButton;
    btnApplovalCancel: TLMDButton;
    btnAllApploval: TLMDButton;
    Label21: TLabel;
    cmbbxOrderFlag2: TComboBox;
    Label22: TLabel;
    cmbbxOrderFlag: TComboBox;
    grdExcel: TAdvStringGrid;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailStockGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailHistoryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure tbnOrderPiaClick(Sender: TObject);
    procedure btnOrderModifyCancelClick(Sender: TObject);
    procedure lstbxModifyBizKeyPress(Sender: TObject; var Key: Char);
    procedure edtModifyBizNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtModifyBizNameChange(Sender: TObject);
    procedure edtModifyBizNameExit(Sender: TObject);
    procedure btnOrderModifyClick(Sender: TObject);
    procedure grdOrderButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtModifyOrderDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnOrderModifyCancel2Click(Sender: TObject);
    procedure btnOrderModify2Click(Sender: TObject);
    procedure lstbxModifyBiz2KeyPress(Sender: TObject; var Key: Char);
    procedure edtModifyBizName2Change(Sender: TObject);
    procedure edtModifyBizName2Exit(Sender: TObject);
    procedure edtModifyBizName2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnAllApplovalClick(Sender: TObject);
    procedure btnBizApplovalClick(Sender: TObject);
    procedure btnApplovalCancelClick(Sender: TObject);
    procedure cmbbxOrderBranchChange(Sender: TObject);
    procedure cmbbxOrderBranch2Change(Sender: TObject);
    procedure cmbbxModifyDivNameChange(Sender: TObject);
    procedure lstbxModifyBizDblClick(Sender: TObject);
    procedure lstbxModifyBiz2DblClick(Sender: TObject);
    procedure edtModifyBizNameEnter(Sender: TObject);
    procedure edtModifyBizName2Enter(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    xInputKind, xBizSearchFlag : string;
    ArrayGoodsCode : array of string;
    ArrayBizCode : array of string;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure OrderDataFetch(iRow: Integer);
    procedure ApprovalDecision(xBizCode: string);
  public
    { Public declarations }
  end;

var
  BM165: TBM165;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM162, uBizFind1;

procedure TBM165.tbnOrderPiaClick(Sender: TObject);
var
  i, k, n, l1, l2, TextCnt, DetailCnt, BookCnt, OrderCnt : integer;
  F : TextFile;
  FaxDate, xBizCode, xGoodsCode : string;
  fDir, fFile, oFileName : string;
  xxGName : string;
  S01, S02, S03, S04, S05, S06, S07, S08, S09, S10, S10_1, S10_2 : WideString;
  S11, S12, S13, S14, S15, S16, S17, oBuffer : WideString;
begin
  if Application.MessageBox('주문전송센터용 자료를 생성하시겠습니까?', '확인', MB_OKCANCEL) = IDCANCEL then Exit;

  fDir := 'C:\Program Files\AlphaSoft\OrderPia';
  if not DirectoryExists(fDir) then ForceDirectories(fDir);
  fDir := 'C:\Program Files\AlphaSoft\OrderPia\';
  FaxDate := FormatDateTime('YYYYMMDD', Now());
  fFile := FormatDateTime('YYYYMMDD', Now()) + '.txt';
  oFileName := fDir + fFile;

  AssignFile(F,oFileName);
  Rewrite(F);

  TextCnt := 0;
  BookCnt := 0;
  OrderCnt := 0;
  DetailCnt := 0;
  xBizCode := '';
  xGoodsCode := '';

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select b.name, length(name) as blen1, lengthb(name) as blen2, bd.tel1, bd.fax, bd.sendway_kind, o.bizcode, o.goodscode, o.barcode, '
             + '  replace(o.gname,'' '','''') as gname, length(replace(o.gname,'' '','''')) as glen1, lengthb(replace(o.gname,'' '','''')) as glen2, '
             + '  o.pname, lengthb(o.pname) as plen2, o.writer, lengthb(o.writer) as wlen2, '
             + '  nvl(o.price,0) price, o.buy_rate, sum(o.goods_ea) as goods_ea '
             + 'from (select o.bizcode, g.goodscode, g.barcode, g.name as gname, '
             + '        p.name as pname, g.writer, g.price, o.goods_ea, o.buy_rate '
             + '      from orders o, goods g, pub p '
             + '      where o.orderstate_flag = ''2'' '
             + '        and o.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and o.order_flag in (''1'',''2'') '
             + '        and g.pubcode = p.pubcode '
             + '        and o.goodscode = g.goodscode '
             + '     union all '
             + '      select o.bizcode, g.goodscode, g.barcode, g.name as gname, '
             + '        p.name as pname, g.writer, g.price, o.goods_ea, o.buy_rate '
             + '      from orders o, goods g, pub p '
             + '      where o.orderstate_flag = ''4'' '
             + '        and o.fax_date = ''' + FaxDate + ''' '
             + '        and o.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and o.order_flag in (''1'',''2'') '
             + '        and g.pubcode = p.pubcode '
             + '        and o.goodscode = g.goodscode '
             + '     union all '
             + '      select o.bizcode, g.goodscode, g.barcode, g.name as gname, '
             + '        p.name as pname, g.writer, g.price, o.goods_ea, o.buy_rate '
             + '      from orders o, goods g, pub p '
             + '      where o.orderstate_flag = ''2'' '
             + '        and o.branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and o.order_flag in (''1'',''2'') '
             + '        and g.pubcode = p.pubcode '
             + '        and o.goodscode = g.goodscode '
             + '     union all '
             + '      select o.bizcode, g.goodscode, g.barcode, g.name as gname, '
             + '        p.name as pname, g.writer, g.price, o.goods_ea, o.buy_rate '
             + '      from orders o, goods g, pub p '
             + '      where o.orderstate_flag = ''4'' '
             + '        and o.fax_date = ''' + FaxDate + ''' '
             + '        and o.branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and o.order_flag in (''1'',''2'') '
             + '        and g.pubcode = p.pubcode '
             + '        and o.goodscode = g.goodscode '
             + '     union all '
             + '      select bizcode, goodscode, barcode, goodsname as gname, '
             + '        pubname as pname, writer, price, order_ea as goods_ea, 70 as buy_rate '
             + '      from client_orderde '
             + '      where order_flag = ''1'' '
             + '        and branchcode = ''' + MainForm.UserBranchCode + ''' '
             //--+ '        and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '     union all '
             + '      select bizcode, goodscode, barcode, goodsname as gname, '
             + '        pubname as pname, writer, price, order_ea as goods_ea, 70 as buy_rate '
             + '      from client_orderde '
             + '      where order_flag = ''4'' '
             + '        and branchcode = ''' + MainForm.UserBranchCode + ''' '
             //--+ '        and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and fax_date = ''' + FaxDate + ''' '
             + '     union all '
             + '      select bizcode, '''' as goodscode, '''' as barcode, goodsname as gname, '
             + '        pubname as pname, '''' as writer, goods_price as price, goods_ea, buy_rate '
             + '      from orders2 '
             + '      where orderstate_flag = ''2'' '
             + '        and branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and order_flag in (''1'',''2'') '
             + '     union all '
             + '      select bizcode, '''' as goodscode, '''' as barcode, goodsname as gname, '
             + '        pubname as pname, '''' as writer, goods_price as price, goods_ea, buy_rate '
             + '      from orders2 '
             + '      where orderstate_flag = ''4'' '
             + '        and fax_date = ''' + FaxDate + ''' '
             + '        and branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and order_flag in (''1'',''2'') '
             + '     union all '
             + '      select bizcode, '''' as goodscode, '''' as barcode, goodsname as gname, '
             + '        pubname as pname, '''' as writer, goods_price as price, goods_ea, buy_rate '
             + '      from orders2 '
             + '      where orderstate_flag = ''2'' '
             + '        and branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '        and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and order_flag in (''1'',''2'') '
             + '     union all '
             + '      select bizcode, '''' as goodscode, '''' as barcode, goodsname as gname, '
             + '        pubname as pname, '''' as writer, goods_price as price, goods_ea, buy_rate '
             + '      from orders2 '
             + '      where orderstate_flag = ''4'' '
             + '        and fax_date = ''' + FaxDate + ''' '
             + '        and branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and order_flag in (''1'',''2'') '
             + '     ) o, biz b, bizde bd '
             + 'where o.bizcode = b.bizcode '
             + '  and o.bizcode = bd.bizcode '
             + '  and bd.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + 'group by b.name, bd.tel1, bd.fax, bd.sendway_kind, o.bizcode, o.goodscode, '
             + '         o.barcode, o.gname, o.pname, o.writer, o.price, o.buy_rate '
             + 'order by b.name, o.pname, o.gname ';
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      i := 0;
      while not dm1.OraQuery1.eof do begin
        if xBizCode <> fieldbyname('bizcode').asstring then begin
          Inc(TextCnt);
          xBizCode := fieldbyname('bizcode').asstring;
          DetailCnt := 0;
        end;
        S01 := 'O';
        S02 := FaxDate;
        S03 := Format('%7.7d',[TextCnt]);
        S04 := Copy(StringReplace(fieldbyname('fax').asstring,' ','',[rfReplaceAll]),1,15);
        for i := Length(S04)+1 to 15 do S04 := S04 + ' ';
        S05 := copy(fieldbyname('tel1').asstring,1,15);
        for i := Length(S05)+1 to 15 do S05 := S05 + ' ';

        S06 := fieldbyname('name').asstring;
        L1 := Length(S06);
        L2 := 0;
        S10_1 := '';
        for n := 1 to L1 do begin
          if L2 > 28 then Break;
          if (Copy(S06,n,1) >= ' ') and (Copy(S06,n,1) <= '~') then begin
            L2 := L2 + 1;
          end else begin
            L2 := L2 + 2;
          end;
          S10_1 := S10_1 + Copy(S06,n,1);
        end;
        case L2 of
          28 : S06 := Copy(S10_1,1,L2) + '  ';
          29 : S06 := Copy(S10_1,1,L2) + ' ';
          30 : S06 := Copy(S10_1,1,L2) + '';
        else
          for i := L2+1 to 30 do S10_1 := S10_1 + ' ';
          S06 := S10_1;
        end;
        //--for i := Length(S06)+1 to 30 do S06 := S06 + ' ';
        S07 := '1 ';

        Inc(BookCnt);
        Inc(DetailCnt);
        OrderCnt := OrderCnt + fieldbyname('goods_ea').asinteger;

        S08 := Format('%3.3d',[DetailCnt]);
        S09 := '';
        if Length(fieldbyname('barcode').asstring) = 13 then begin
          S09 := fieldbyname('barcode').asstring;
        end else begin
          S09 := fieldbyname('goodscode').asstring;
        end;

        S10 := fieldbyname('gname').asstring;
        L1 := Length(S10);
        L2 := 0;
        S10_1 := '';
        for n := 1 to L1 do begin
          if L2 > 43 then Break;
          if (Copy(S10,n,1) >= ' ') and (Copy(S10,n,1) <= '~') then begin
            L2 := L2 + 1;
          end else begin
            L2 := L2 + 2;
          end;
          S10_1 := S10_1 + Copy(S10,n,1);
        end;
        case L2 of
          43 : S10 := Copy(S10_1,1,L2) + '  ';
          44 : S10 := Copy(S10_1,1,L2) + ' ';
          45 : S10 := Copy(S10_1,1,L2) + '';
        else
          for i := L2+1 to 45 do S10_1 := S10_1 + ' ';
          S10 := S10_1;
        end;
        //--for i := Length(S10)+1 to 45 do S10 := S10 + ' ';                                                        for i := Length(S11)+1 to 30 do S11 := S11 + ' ';

        S11 := fieldbyname('pname').asstring;
        L1 := Length(S11);
        L2 := 0;
        S10_1 := '';
        for n := 1 to L1 do begin
          if L2 > 28 then Break;
          if (Copy(S11,n,1) >= ' ') and (Copy(S11,n,1) <= '~') then begin
            L2 := L2 + 1;
          end else begin
            L2 := L2 + 2;
          end;
          S10_1 := S10_1 + Copy(S11,n,1);
        end;
        case L2 of
          28 : S11 := Copy(S10_1,1,L2) + '  ';
          29 : S11 := Copy(S10_1,1,L2) + ' ';
          30 : S11 := Copy(S10_1,1,L2) + '';
        else
          for i := L2+1 to 30 do S10_1 := S10_1 + ' ';
          S11 := S10_1;
        end;
        //--for i := Length(S11)+1 to 30 do S11 := S11 + ' ';

        if fieldbyname('sendway_kind').asstring = 'B' then begin
          S12 := fieldbyname('barcode').asstring;
        end else begin
          S12 := fieldbyname('writer').asstring;
        end;
        L1 := Length(S12);
        L2 := 0;
        S10_1 := '';
        for n := 1 to L1 do begin
          if L2 > 14 then Break;
          if (Copy(S12,n,1) >= ' ') and (Copy(S12,n,1) <= '~') then begin
            L2 := L2 + 1;
          end else begin
            L2 := L2 + 2;
          end;
          S10_1 := S10_1 + Copy(S12,n,1);
        end;
        case L2 of
          14 : S12 := Copy(S10_1,1,L2) + '  ';
          15 : S12 := Copy(S10_1,1,L2) + ' ';
          16 : S12 := Copy(S10_1,1,L2) + '';
        else
          for i := L2+1 to 16 do S10_1 := S10_1 + ' ';
          S12 := S10_1;
        end;
        //--for i := Length(S12)+1 to 16 do S12 := S12 + ' ';

        S13 := Format('%7.7d',[fieldbyname('price').asinteger]);
        S14 := Format('%4.4d',[fieldbyname('goods_ea').asinteger]);
        S15 := Format('%3.3d',[fieldbyname('buy_rate').asinteger]);
        S16 := ' ';
        S17 := ' ';
        for i := Length(S17)+1 to 50 do S17 := S17 + ' ';
        oBuffer := S01 + S02 + S03 + S04 + S05 + S06 + S07 + S08 + S09 + S10
                 + S11 + S12 + S13 + S14 + S15 + S16 + S17;
        WriteLn(F, oBuffer);

        dm1.OraQuery1.next;
      end;
    end;
  finally
    CloseFile(F);
  end;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'update stockmanage set last_orderdate = ''' + FaxDate + ''' '
             + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '   and goodscode in '
             + '      (select distinct goodscode '
             + '       from (select goodscode from orders '
             + '             where orderstate_flag = ''2'' '
             + '               and branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '               and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '               and order_flag in (''1'',''2'') '
             + '            union all '
             + '             select goodscode from orders '
             + '             where orderstate_flag = ''4'' '
             + '               and fax_date = ''' + FaxDate + ''' '
             + '               and branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '               and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '               and order_flag in (''1'',''2'') '
             + '            union all '
             + '             select goodscode from orders '
             + '             where orderstate_flag = ''2'' '
             + '               and branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '               and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '               and order_flag in (''1'',''2'') '
             + '            union all '
             + '             select goodscode from orders '
             + '             where orderstate_flag = ''4'' '
             + '               and fax_date = ''' + FaxDate + ''' '
             + '               and branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '               and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '               and order_flag in (''1'',''2'') '
             + '            union all '
             + '             select goodscode from client_orderde '
             + '             where order_flag = ''1'' '
             + '               and branchcode = ''' + MainForm.UserBranchCode + ''' '
             //--+ '               and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '            union all '
             + '             select goodscode from client_orderde '
             + '             where order_flag = ''4'' '
             + '               and branchcode = ''' + MainForm.UserBranchCode + ''' '
             //--+ '               and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '               and fax_date = ''' + FaxDate + ''' '
             {
             + '            union all '
             + '             select goodscode from client_orderde '
             + '             where order_flag = ''1'' '
             + '               and branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '               and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '            union all '
             + '             select goodscode from client_orderde '
             + '             where order_flag = ''4'' '
             + '               and branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '               and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '               and fax_date = ''' + FaxDate + ''' '
             }
             + '            ) '
             + '      ) ';
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update orders set orderstate_flag = ''4'', fax_date = ''' + FaxDate + ''' '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and orderstate_flag = ''2'' ';
    with dm1.OraQuery3 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update orders set orderstate_flag = ''4'', fax_date = ''' + FaxDate + ''' '
             + 'where branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '  and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and orderstate_flag = ''2'' ';
    with dm1.OraQuery3 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update client_orderde set order_flag = ''4'', fax_date = ''' + FaxDate + ''' '
             + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
             //--+ '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '   and order_flag = ''1'' ';
    with dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    {
    SQLText := 'update client_orderde set order_flag = ''4'', fax_date = ''' + FaxDate + ''' '
             + ' where branchcode <> ''' + MainForm.UserBranchCode + ''' '
             //--+ '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '   and order_flag = ''1'' ';
    with dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    }
    SQLText := 'update orders2 set orderstate_flag = ''4'', fax_date = ''' + FaxDate + ''' '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and orderstate_flag = ''2'' ';
    with dm1.OraQuery3 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update orders2 set orderstate_flag = ''4'', fax_date = ''' + FaxDate + ''' '
             + 'where branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '  and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and orderstate_flag = ''2'' ';
    with dm1.OraQuery3 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    dm1.OraSession1.Commit;
  except
    dm1.OraSession1.RollBack;
  end;

  Screen.Cursor := crDefault;

  Application.MessageBox(PChar('매입처수 : ' + FormatFloat('#,##0',TextCnt) + #13 + #13 +
                               '도서종수 : ' + FormatFloat('#,##0',BookCnt) + #13 + #13 +
                               '주문수량 : ' + FormatFloat('#,##0',OrderCnt) + #13 + #13 +
                               '주문전송센터용 자료가 생성되었습니다'),ddcaution,mb_ok);

  //--OrderPai Call
  ShellExecute( 0, Nil, PChar( 'http://www.orderpia.com' ),Nil, Nil, SW_NORMAL );

  btnFind.OnClick(self);
end;

procedure TBM165.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [6, 7] then Format.Format := '#,##0';
end;

procedure TBM165.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..5] then ExportCellAsString := True;
  if GridCol in [6, 7] then ExportCellAsString := False;
end;

procedure TBM165.ApprovalDecision(xBizCode: string);
begin
  //--order : branchcode = order_branch
  SQLText := 'update orders set '
           + '  orderstate_flag = ''2'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag in (''1'', ''2'') '
           + '   and orderstate_flag = ''1'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;

  //--order : branchcode <> order_branch
  SQLText := 'update orders set '
           + '  orderstate_flag = ''2'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag in (''1'', ''2'') '
           + '   and orderstate_flag = ''1'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;

  //--order : branchcode = order_branch , order_state = fax
  SQLText := 'update orders set '
           + '  orderstate_flag = ''3'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag = ''3'' '
           + '   and orderstate_flag = ''1'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;

  //--order : branchcode <> order_branch , order_state = fax
  SQLText := 'update orders set '
           + '  orderstate_flag = ''3'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag = ''3'' '
           + '   and orderstate_flag = ''1'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;

  //--order : branchcode = order_branch , order_state = tel
  SQLText := 'update orders set '
           + '  orderstate_flag = ''4'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag = ''4'' '
           + '   and orderstate_flag = ''1'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;

  //--order : branchcode <> order_branch , order_state = tel
  SQLText := 'update orders set '
           + '  orderstate_flag = ''4'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag = ''4'' '
           + '   and orderstate_flag = ''1'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;

  //--client_orderde : branchcode = order_branchcode
  SQLText := 'update client_orderde set order_flag = ''1'' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode = ''' + MainForm.UserBranchCode + ''' '
           //--+ '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag = ''0'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;
  {
  //--client_orderde : branchcode <> order_branchcode
  SQLText := 'update client_orderde set order_flag = ''1'' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode <> ''' + MainForm.UserBranchCode + ''' '
           //--+ '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag = ''0'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;
  }
  //--order2 : branchcode = order_branch
  SQLText := 'update orders2 set '
           + '  orderstate_flag = ''2'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag in (''1'', ''2'') '
           + '   and orderstate_flag = ''1'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;

  //--order2 : branchcode <> order_branch
  SQLText := 'update orders2 set '
           + '  orderstate_flag = ''2'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchCode <> ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag in (''1'', ''2'') '
           + '   and orderstate_flag = ''1'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;

  //--order2 : branchcode = order_branch , order_state = fax
  SQLText := 'update orders2 set '
           + '  orderstate_flag = ''3'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag = ''3'' '
           + '   and orderstate_flag = ''1'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;

  //--order3 : branchcode <> order_branch , order_state = fax
  SQLText := 'update orders2 set '
           + '  orderstate_flag = ''3'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag = ''3'' '
           + '   and orderstate_flag = ''1'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;

  //--order2 : branchcode = order_branch , order_state = tel
  SQLText := 'update orders2 set '
           + '  orderstate_flag = ''4'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag = ''4'' '
           + '   and orderstate_flag = ''1'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;

  //--order2 : branchcode <> order_branch , order_state = tel
  SQLText := 'update orders2 set '
           + '  orderstate_flag = ''4'','
           + '  decision_no = ''' + MainForm.UserCode + ''' '
           + ' where bizcode = ''' + xBizCode + ''' '
           + '   and branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '   and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '   and order_flag = ''4'' '
           + '   and orderstate_flag = ''1'' ';
  with dm1.OraQuery10 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    ExecSQL;
  end;
end;

procedure TBM165.btnAllApplovalClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  if Length(grdMain.Cells[1, 1]) = 0 then begin
    Application.MessageBox('매입처가 존재하지 않습니다', '확인', MB_OK);
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  dm1.OraSession1.StartTransaction;
  try
    for i := 1 to grdMain.RowCount-1 do begin
      grdMain.GetCheckBoxState(3, i, Allow);
      if Allow = False then ApprovalDecision(grdMain.Cells[1, i]);
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('전체 확정이 완료되었습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.RollBack;
    Application.MessageBox('전체 확정이 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;

  btnFind.OnClick(Self);
end;

procedure TBM165.btnApplovalCancelClick(Sender: TObject);
var
  xFaxDate : string;
begin
  if Application.MessageBox('확정전 상태로 되돌리시겠습니까?', '경고', MB_OKCANCEL) = IDCANCEL then Exit;
  xFaxDate := FormatDateTime('YYYYMMDD', Now());

  dm1.OraSession1.StartTransaction;
  try
    //--pre orderpia order
    SQLText := 'update orders set orderstate_flag = ''1'' '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_flag in (''1'',''2'') '
             + '  and orderstate_flag = ''2'' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update orders set orderstate_flag = ''1'' '
             + 'where branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '  and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_flag in (''1'',''2'') '
             + '  and orderstate_flag = ''2'' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    //--orderpia order
    SQLText := 'update orders set orderstate_flag = ''1'', fax_date = '''' '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and fax_date = ''' + xFaxDate + ''' '
             + '  and order_flag in (''1'',''2'') '
             + '  and orderstate_flag = ''4'' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update orders set orderstate_flag = ''1'', fax_date = '''' '
             + 'where branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '  and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and fax_date = ''' + xFaxDate + ''' '
             + '  and order_flag in (''1'',''2'') '
             + '  and orderstate_flag = ''4'' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    //--pre orderpia client_order
    SQLText := 'update client_orderde set order_flag = ''0'' '
             + ' where branchCode = ''' + MainForm.UserBranchCode + ''' '
             //--+ '   and order_branchCode = ''' + MainForm.UserBranchCode + ''' '
             + '   and order_flag  = ''1'' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    {
    SQLText := 'update client_orderde set order_flag = ''0'' '
          + ' where branchCode <> ''' + MainForm.UserBranchCode + ''' '
          + '   and order_branchCode = ''' + MainForm.UserBranchCode + ''' '
          + '   and order_flag  = ''1'' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    }
    //--orderpia client_order
    SQLText := 'update client_orderde set order_flag = ''0'', fax_date = '''' '
             + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
             //--+ '   and order_branchCode = ''' + MainForm.UserBranchCode + ''' '
             + '   and fax_date = ''' + xFaxDate + ''' '
             + '   and order_flag = ''4'' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    {
    SQLText := 'update client_orderde set order_flag = ''0'', fax_date = '''' '
             + ' where branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '   and order_branchCode = ''' + MainForm.UserBranchCode + ''' '
             + '   and fax_date = ''' + xFaxDate + ''' '
             + '   and order_flag = ''4'' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    }
    //--pre orderpia order2
    SQLText := 'update orders2 set orderstate_flag = ''1'' '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_flag in (''1'',''2'') '
             + '  and orderstate_flag = ''2'' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update orders2 set orderstate_flag = ''1'' '
             + 'where branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '  and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_flag in (''1'',''2'') '
             + '  and orderstate_flag = ''2'' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    //--orderpia order2
    SQLText := 'update orders2 set orderstate_flag = ''1'', fax_date = '''' '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and fax_date = ''' + xFaxDate + ''' '
             + '  and order_flag in (''1'',''2'') '
             + '  and orderstate_flag = ''4'' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    SQLText := 'update orders2 set orderstate_flag = ''1'', fax_date = '''' '
             + 'where branchcode <> ''' + MainForm.UserBranchCode + ''' '
             + '  and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and fax_date = ''' + xFaxDate + ''' '
             + '  and order_flag in (''1'',''2'') '
             + '  and orderstate_flag = ''4'' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    dm1.OraSession1.Commit;
    Application.MessageBox('확정전 상태로 되돌렸습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.RollBack;
    Application.MessageBox('확정전 상태로 되돌리는 것을 실패하였습니다.', '확인', MB_OK);
  end;
  btnFind.OnClick(self);
end;

procedure TBM165.btnBizApplovalClick(Sender: TObject);
begin
  if Length(grdMain.Cells[1, grdMain.Row]) = 0 then begin
    Application.MessageBox('매입처가 존재하지 않습니다', '확인', MB_OK);
    Exit;
  end;

  dm1.OraSession1.StartTransaction;
  try
    ApprovalDecision(grdMain.Cells[1, grdMain.Row]);
    dm1.OraSession1.Commit;
    Application.MessageBox('매입처별 확정이 완료되었습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.RollBack;
    Application.MessageBox('매입처별 확정이 실패하였습니다.', '확인', MB_OK);
  end;
  btnFind.OnClick(Self);
end;

procedure TBM165.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM165.btnExcelClick(Sender: TObject);
var
  i : integer;
begin
  GridClear(grdExcel);
  grdExcel.BeginUpdate;
  for i := 1 to grdOrder.RowCount-2 do begin
    if i > 1 then grdExcel.AddRow;
    grdExcel.Cells[0, grdExcel.RowCount-1] := grdOrder.Cells[0, i];
    grdExcel.Cells[1, grdExcel.RowCount-1] := grdMain.Cells[2, grdMain.Row];
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdOrder.Cells[22,i];
    grdExcel.Cells[3, grdExcel.RowCount-1] := grdOrder.Cells[1, i];
    grdExcel.Cells[4, grdExcel.RowCount-1] := grdOrder.Cells[2, i];
    grdExcel.Cells[5, grdExcel.RowCount-1] := grdOrder.Cells[4, i];
    grdExcel.Floats[6,grdExcel.RowCount-1] := grdOrder.Floats[21,i];
    grdExcel.Floats[7,grdExcel.RowCount-1] := grdOrder.Floats[5,i];
  end;
  grdExcel.EndUpdate;

  ExcelExport1(grdExcel, AdvGridExcelIO1);
  grdOrder.Row := 1;
  grdOrder.SetFocus;
end;

procedure TBM165.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  gridclear(grdOrder);
  gridclear(grdMain);

  SQLText := 'select b.bizcode, b.name, sum(o.order_kind) as order_kind '
           + 'from (select bizcode, 0 as order_kind '
           + '      from orders '
           + '      where orderstate_flag = ''1''  '
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and order_branchCode = ''' + MainForm.UserBranchCode + ''' '
           + '     union all '
           + '      select bizcode, 1 as order_kind '
           + '      from orders '
           + '      where orderstate_flag = ''1''  '
           + '        and branchCode <> ''' + MainForm.UserBranchCode + ''' '
           + '        and order_branchCode = ''' + MainForm.UserBranchCode + ''' '
           + '     union all '
           + '      select bizcode, 0 as order_kind '
           + '      from client_orderde '
           + '      where order_flag = ''0'' '
           + '        and bizcode is not null '
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' '
           {
           + '        and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '     union all '
           + '      select bizcode, 1 as order_kind '
           + '      from client_orderde '
           + '      where order_flag = ''0'' '
           + '        and bizcode is not null '
           + '        and branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '        and order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           }
           + '     union all '
           + '      select bizcode, 0 as order_kind '
           + '      from orders2 '
           + '      where orderstate_flag = ''1''  '
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and order_branchCode = ''' + MainForm.UserBranchCode + ''' '
           + '     union all '
           + '      select bizcode, 1 as order_kind '
           + '      from orders2 '
           + '      where orderstate_flag = ''1''  '
           + '        and branchCode <> ''' + MainForm.UserBranchCode + ''' '
           + '        and order_branchCode = ''' + MainForm.UserBranchCode + ''' '
           + '      ) o, biz b '
           + ' where o.bizcode = b.bizcode ';
  if Length(Trim(edtFindBizName.Text)) <> 0 then begin
    SQLText := SQLText
           + '   and b.name like ''' + edtFindBizName.Text + '%'' ';
  end;
  SQLText := SQLText
           + 'group by b.bizcode, b.name '
           + 'order by b.name ';
  try
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('검색조건에 맞는 매입처가 존재하지 않습니다',ddcaution,mb_ok);
        Exit;
      end;
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('bizcode').asstring;
        if FieldByName('order_kind').asinteger > 0 then begin
          Cells[2, i] := FieldByName('name').asstring + ' (일원화)';
        end else begin
          Cells[2, i] := FieldByName('name').asstring;
        end;
        AddCheckBox(3, i, False, False);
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

procedure TBM165.btnOrderModify2Click(Sender: TObject);
begin
  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'update orders2 set '
             + '  bizcode = ''' + edtModifyBizCode2.Text + ''', '
             + '  goodsname = ''' + StringReplace(edtModifyGoodsName2.Text, '''', '''''', [rfReplaceAll]) + ''', '
             + '  pubname = ''' + StringReplace(edtModifyPubName2.Text, '''', '''''', [rfReplaceAll]) + ''', '
             + '  goods_ea = ' + Remove_Comma(edtModifyQuty2.Text) + ', '
             + '  order_flag = ''' + IntToStr(cmbbxOrderFlag2.ItemIndex+1) + ''', '
             + '  goods_price = ' + Remove_Comma(edtModifyPrice2.Text) + ', '
             + '  emp_no = ''' + MainForm.UserCode + ''', '
             + '  order_branchcode = ''' + edtModifyOrderBranchCode2.Text + ''' '
             + 'where branchcode = ''' + edtModifyBranchCode2.Text + ''' '
             + '  and order_date = ''' + StringReplace(edtModifyOrderDate2.Text, '-', '', [rfReplaceAll]) + ''' '
             + '  and order_index = ' + edtModifyOrderIndex2.Text + ' ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
    //--Application.MessageBox('주문이 수정되었습니다', '확인', MB_OK);
    btnOrderModifyCancel2.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('주문 수정이 실패하였습니다', '확인', MB_OK);
  end;
end;

procedure TBM165.btnOrderModifyCancel2Click(Sender: TObject);
begin
  OrderGoodsPanel2.Visible := False;
  MainPanel.Enabled := True;
  OrderDataFetch(grdMain.Row);
  grdMain.SetFocus;
end;

procedure TBM165.btnOrderModifyCancelClick(Sender: TObject);
begin
  OrderGoodsPanel.Visible := False;
  MainPanel.Enabled := True;
  OrderDataFetch(grdMain.Row);
  grdMain.SetFocus;
end;

procedure TBM165.btnOrderModifyClick(Sender: TObject);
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
    btnOrderModifyCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('주문 수정이 실패하였습니다', '확인', MB_OK);
  end;
end;

procedure TBM165.cmbbxModifyDivNameChange(Sender: TObject);
begin
  case cmbbxModifyDivName.ItemIndex of
    0 : edtModifyDivFlag.Text := '1';
    1 : edtModifyDivFlag.Text := '3';
  end;
end;

procedure TBM165.cmbbxOrderBranch2Change(Sender: TObject);
begin
  edtModifyOrderBranchCode2.Text := IntToStr(Integer(cmbbxOrderBranch2.Items.Objects[cmbbxOrderBranch2.ItemIndex]));
end;

procedure TBM165.cmbbxOrderBranchChange(Sender: TObject);
begin
  edtModifyOrderBranchCode.Text := IntToStr(Integer(cmbbxOrderBranch.Items.Objects[cmbbxOrderBranch.ItemIndex]));
end;

procedure TBM165.edtModifyOrderDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    xBizSearchFlag := 'N';
    if Sender = edtModifyBizName then lstbxModifyBiz.Visible := False;
    if Sender = edtModifyBizName2 then lstbxModifyBiz2.Visible := False;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM165.edtModifyBizName2Change(Sender: TObject);
var
  i : integer;
begin
  if not edtModifyBizName2.Modified then Exit;

  if not lstbxModifyBiz2.Visible then begin
    lstbxModifyBiz2.Visible := True;
    lstbxModifyBiz2.Left := edtModifyBizName2.Left;
    lstbxModifyBiz2.Top := edtModifyBizName2.Top + edtModifyBizName2.Height;
    lstbxModifyBiz2.Height := 60;
    lstbxModifyBiz2.Width := edtModifyBizName2.Width;
  end;

  SQLText := 'select name, bizcode '
           + 'from biz '
           + 'where name like ''%' + edtModifyBizName2.Text + '%'' '
           + '  and rownum < 11 '
           + 'order by name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxModifyBiz2.Clear;
    SetLength(ArrayBizCode, RecordCount);
    i := 0;
    while not EOF do begin
      lstbxModifyBiz2.Items.Add(fieldbyname('name').asstring);
      ArrayBizCode[i] := fieldbyname('bizcode').asstring;
      Inc(i);
      Next;
    end;
  end;
end;

procedure TBM165.edtModifyBizName2Enter(Sender: TObject);
begin
  xBizSearchFlag := 'Y';
  edtModifyBizName2.Clear;
  edtModifyBizCode2.Clear;
end;

procedure TBM165.edtModifyBizName2Exit(Sender: TObject);
var
  i, n : integer;
begin
  if (not edtModifyBizName2.Modified) or (xBizSearchFlag = 'Y') then Exit;

  SQLText := 'select bizcode, name from biz where name like ''' + edtModifyBizName2.Text + '%'' ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtModifyBizName2.Text := FieldByName('name').AsString;
      edtModifyBizCode2.Text := FieldByName('bizcode').AsString;
    end else begin
      BizFind1 := TBizFind1.Create(Self);
      try
        BizFind1.txtSelectName := edtModifyBizName2.Text;
        BizFind1.ShowModal;
      finally
        if BizFind1.ModalResult = mrOk then begin
          edtModifyBizName2.Text := BizFind1.txtSelectName;
          edtModifyBizCode2.Text := BizFind1.txtSelectCode;
        end else begin
          edtModifyBizName2.Clear;
          edtModifyBizCode2.Clear;
        end;
        BizFind1.Free;
      end;
    end;
  end;

  if edtModifyBizCode2.Text = '' then begin
    edtModifyBizName2.SetFocus;
    Exit;
  end;

  //--OrderBranch
  SQLText := 'select * from bizde '
           + 'where branchcode = ''' + edtModifyBranchCode2.Text + ''' '
           + '  and bizcode = ''' + edtModifyBizCode2.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      for i := 0 to cmbbxOrderBranch2.Items.Count-1 do begin
        if FieldByName('order_branch').AsString = IntToStr(Integer(cmbbxOrderBranch2.Items.Objects[i])) then n := i;
      end;
      cmbbxOrderBranch2.ItemIndex := n;
      edtModifyOrderBranchCode2.Text := FieldByName('order_branch').AsString;
    end else begin
      cmbbxOrderBranch2.ItemIndex := 0;
      edtModifyOrderBranchCode2.Clear;
    end;
  end;

  SQLText := 'select * from bizde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode  = ''' + edtModifyBizCode2.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      if FieldByName('bizstop_flag').AsString = '1' then begin
        if Application.MessageBox('선택하신 거래처는 거래정지 거래처입니다.'+#13+#13+'주문 거래처로 선택하시려면 확인을 누르십시요.', '확인', MB_OKCANCEL) = IDCANCEL then begin
          edtModifyBizName2.SetFocus;
        end;
      end;
    end;
  end;
end;

procedure TBM165.edtModifyBizName2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxModifyBiz2.Visible = True then begin
                lstbxModifyBiz2.ItemIndex := 0;
                lstbxModifyBiz2.SetFocus;
              end;
  end;
end;

procedure TBM165.edtModifyBizNameChange(Sender: TObject);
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

procedure TBM165.edtModifyBizNameEnter(Sender: TObject);
begin
   xBizSearchFlag := 'Y';
end;

procedure TBM165.edtModifyBizNameExit(Sender: TObject);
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

procedure TBM165.edtModifyBizNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxModifyBiz.Visible = True then begin
                lstbxModifyBiz.ItemIndex := 0;
                lstbxModifyBiz.SetFocus;
              end;
  end;
end;

procedure TBM165.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Sender = edtFindBizName then lstbxFinddBiz.Visible := False;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM165.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM165.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(4, 20);
  grdOrder.HideColumns(10, 30);
end;

procedure TBM165.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM165.FormShow(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizName.SetFocus;
end;

procedure TBM165.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM165.grdDetailHistoryGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..7]) then HAlign := taCenter;
end;

procedure TBM165.grdDetailStockGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then HAlign := taLeftJustify;
  if (ARow > 0) and (ACol in [1..6]) then HAlign := taCenter;
end;

procedure TBM165.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 3]) then HAlign := taCenter;
end;

procedure TBM165.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  OrderDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM165.grdOrderButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  i, n : integer;
begin
  grdOrder.Row := ARow;

  if grdOrder.Cells[16, ARow] = '1' then begin  //--고객주문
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

  if (ARow > 0) and (ACol = 8) then begin
    xInputKind := 'm';
    if grdOrder.Cells[16, ARow] = '0' then begin  //--일반
      OrderGoodsPanel.Visible := True;
      OrderGoodsPanel.Top := 157;
      OrderGoodsPanel.Left := 368;

      edtModifyBranchCode.Text := grdOrder.Cells[18, ARow];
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

      edtModifyOrderDate.Text := FormatDateTime('yyyy-mm-dd', grdOrder.Dates[14, ARow]);
      edtModifySpecialName.Text := grdOrder.Cells[3, ARow];
      edtModifySpecialFlag.Text := grdOrder.Cells[11, ARow];
      edtModifyGoodsName.Text := grdOrder.Cells[1, ARow];
      edtModifyGoodsCode.Text := grdOrder.Cells[10, ARow];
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
      edtModifyPubName.Text := grdOrder.Cells[2, ARow];

      edtModifyDivFlag.Text := grdOrder.Cells[12, ARow];
      case grdOrder.Ints[12, ARow] of
        1 : cmbbxModifyDivName.ItemIndex := 0;
        3 : cmbbxModifyDivName.ItemIndex := 1;
      end;
      edtModifyBuyRate.Text := Add_Comma(Remove_Comma(grdOrder.Cells[15, ARow]));
      edtModifyQuty.Text := Add_Comma(Remove_Comma(grdOrder.Cells[13, ARow]));
      cmbbxOrderFlag.ItemIndex := StrToInt(grdOrder.Cells[17, ARow])-1;

      SQLText := 'select * from biz where bizcode = ''' + grdMain.Cells[1, grdMain.Row] + ''' ';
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

      edtModifyOrderBranchCode.Text := grdOrder.Cells[19, ARow];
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
    end else if grdOrder.Cells[16, ARow] = '2' then begin  //--총판
      OrderGoodsPanel2.Visible := True;
      OrderGoodsPanel2.Top := 157;
      OrderGoodsPanel2.Left := 375;

      rbKind11.Checked := True;
      edtModifyBranchCode2.Text := grdOrder.Cells[18, ARow];
      SQLText := 'select * from branch where branchcode = ''' + edtModifyBranchCode2.Text + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtModifyBranchName2.Text := FieldByName('name').AsString;
        end else begin
          edtModifyBranchName2.Clear;
          edtModifyBranchCode2.Clear;
        end;
      end;

      SQLText := 'select * from biz where bizcode = ''' + grdMain.Cells[1, grdMain.Row] + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtModifyBizName2.Text := FieldByName('name').AsString;
          edtModifyBizCode2.Text := FieldByName('bizcode').AsString;
        end else begin
          edtModifyBizName2.Clear;
          edtModifyBizCode2.Clear;
        end;
      end;

      edtModifyOrderDate2.Text := FormatDateTime('yyyy-mm-dd', grdOrder.Dates[14, ARow]);
      edtModifyOrderIndex2.Text := grdOrder.Cells[20, ARow];
      edtModifyPubName2.Text := grdOrder.Cells[2, ARow];
      edtModifyGoodsName2.Text := grdOrder.Cells[1, ARow];
      edtModifyPrice2.Text := Add_Comma(Remove_Comma(grdOrder.Cells[21, ARow]));
      edtModifyQuty2.Text := Add_Comma(Remove_Comma(grdOrder.Cells[13, ARow]));
      cmbbxOrderFlag2.ItemIndex := StrToInt(grdOrder.Cells[17, ARow])-1;

      edtModifyOrderBranchCode2.Text := grdOrder.Cells[19, ARow];
      SQLText := 'select * from branch order by branchcode ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        cmbbxOrderBranch2.Clear;
        if RecordCount > 0 then begin
          for i := 0 to RecordCount-1 do begin
            cmbbxOrderBranch2.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('branchcode').AsInteger));
            if FieldByName('branchcode').AsString = edtModifyOrderBranchCode2.Text then n := i;
            Next;
          end;
        end;
      end;
      cmbbxOrderBranch2.ItemIndex := n;

      edtModifyQuty2.SetFocus;
    end;
  end;

  if (ARow > 0) and (ACol = 9) then begin
    xInputKind := 'd';
    if grdOrder.Cells[16, ARow] = '0' then begin  //--일반
      if Application.MessageBox('삭제 하시겠습니까?'+#13+#13+'삭제하시려면 확인 버튼을 누르십시요', '확인', MB_OKCANCEL) = IDCANCEL then
        Exit;

      dm1.OraSession1.StartTransaction;
      try
        SQLText := 'delete from orders '
                 + 'where branchcode = ''' + grdOrder.Cells[18, ARow] + ''' '
                 + '  and goodscode = ''' + grdOrder.Cells[10, ARow] + ''' '
                 + '  and special_flag = ''' + grdOrder.Cells[11, ARow] + ''' '
                 + '  and buydiv_flag = ''' + grdOrder.Cells[12, ARow] + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
        dm1.OraSession1.Commit;
        Application.MessageBox('주문이 삭제되었습니다.', '확인', MB_OK);
        OrderDataFetch(grdMain.Row);
        grdMain.SetFocus;
      except
        dm1.OraSession1.Rollback;
        Application.MessageBox('주문 삭제를 실패하였습니다', '확인', MB_OK);
      end;
    end else if grdOrder.Cells[16, ARow] = '2' then begin  //--총판
      if Application.MessageBox('삭제 하시겠습니까?'+#13+#13+'삭제하시려면 확인 버튼을 누르십시요', '확인', MB_OKCANCEL) = IDCANCEL then
        Exit;

      dm1.OraSession1.StartTransaction;
      try
        SQLText := 'delete from orders2 '
                 + 'where branchcode = ''' + grdOrder.Cells[18, ARow] + ''' '
                 + '  and order_date = ''' + StringReplace(grdOrder.Cells[14, ARow], '-', '', [rfReplaceAll]) + ''' '
                 + '  and order_index = ' + grdOrder.Cells[20, ARow] + ' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
        dm1.OraSession1.Commit;
        Application.MessageBox('주문이 삭제되었습니다.', '확인', MB_OK);
        OrderDataFetch(grdMain.Row);
        grdMain.SetFocus;
      except
        dm1.OraSession1.Rollback;
        Application.MessageBox('주문 삭제를 실패하였습니다', '확인', MB_OK);
      end;
    end;
  end;
end;

procedure TBM165.grdOrderGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 3, 4, 8, 9]) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 5) then HAlign := taRightJustify;
end;

procedure TBM165.lstbxModifyBiz2DblClick(Sender: TObject);
begin
  xBizSearchFlag := 'N';
  edtModifyBizName2.Text := lstbxModifyBiz2.Items.Strings[lstbxModifyBiz2.ItemIndex];
  edtModifyBizCode2.Text := ArrayBizCode[lstbxModifyBiz2.ItemIndex];
  lstbxModifyBiz2.Visible := False;
  edtModifyPubName2.SetFocus;

  SQLText := 'select * from bizde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode  = ''' + edtModifyBizCode2.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      if FieldByName('bizstop_flag').AsString = '1' then begin
        if Application.MessageBox('선택하신 거래처는 거래정지 거래처입니다.'+#13+#13+'주문 거래처로 선택하시려면 확인을 누르십시요.', '확인', MB_OKCANCEL) = IDCANCEL then begin
          edtModifyBizName2.SetFocus;
        end;
      end;
    end;
  end;
end;

procedure TBM165.lstbxModifyBiz2KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxModifyBiz2.OnDblClick(Self);
  end;
end;

procedure TBM165.lstbxModifyBizDblClick(Sender: TObject);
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

procedure TBM165.lstbxModifyBizKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxModifyBiz.OnDblClick(Self);
  end;
end;

procedure TBM165.OrderDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  gridclear(grdOrder);
  {
  SQLText := 'select gname, goodscode, pname, special_flag, buydiv_flag, goods_ea, order_date, buy_rate, '
           + '  goods_price, ename, order_flag, order_kind, order_flag, branchcode, order_branchcode, order_index '
           + 'from (select g.name as gname, g.goodscode, p.name as pname, o.special_flag, '
           + '        o.buydiv_flag, o.goods_ea, 0 as goods_price, to_date(o.order_date,''yyyy-mm-dd'') as order_date, '
           + '        o.buy_rate, e.name as ename, 0 as order_kind, o.order_flag, o.branchcode, o.order_branchcode, 0 as order_index '
           + '      from orders o, goods g, pub p, employeemanage e '
           + '      where o.orderstate_flag = ''1'' '
           + '        and o.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and g.pubcode = p.pubcode '
           + '        and o.goodscode = g.goodscode '
           + '        and o.emp_no = e.emp_no '
           + '        and o.bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
           + '     union all '
           + '       select g.name as gname, g.goodscode, p.name as pname, o.special_flag, '
           + '        o.buydiv_flag, o.goods_ea, 0 as goods_price, to_date(o.order_date,''yyyy-mm-dd'') as order_date, '
           + '        o.buy_rate, e.name as ename, 0 as order_kind, o.order_flag, o.branchcode, o.order_branchcode, 0 as order_index '
           + '      from orders o, goods g, pub p, employeemanage e '
           + '      where o.orderstate_flag = ''1'' '
           + '        and o.branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and g.pubcode = p.pubcode '
           + '        and o.goodscode = g.goodscode '
           + '        and o.emp_no = e.emp_no '
           + '        and o.bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
           + '     union all '
           + '      select od.goodsname as gname, od.goodscode, od.pubname as pname, ''0'' as special_flag, '
           + '        ''1'' as buydiv_flag, sum(od.order_ea) as goods_ea, od.price as goods_price, to_date(od.order_date,''yyyy-mm-dd'') order_date, '
           + '        70 as buy_rate, o.order_name as ename, 1 as order_kind, od.order_flag, od.branchcode, ''203'' as order_branchcode, 0 as order_index '
           + '      from client_orderde od, client_order o '
           + '      where od.order_flag = ''0'' '
           + '        and od.branchcode = ''' + MainForm.UserBranchCode + ''' '
           //--+ '        and od.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and od.branchcode = o.branchcode '
           + '        and od.order_no = o.order_no '
           + '        and od.bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
           + '      group by od.goodsname, od.goodscode, od.pubname, od.price, od.order_date, o.order_name, od.order_flag, od.branchcode, od.order_branchcode, order_index '
           + '     union all '
           + '      select od.goodsname as gname, od.goodscode, od.pubname as pname, ''0'' as special_flag, '
           + '        ''1'' as buydiv_flag, sum(od.order_ea) as goods_ea, od.price as goods_price, to_date(od.order_date,''yyyy-mm-dd'') order_date, '
           + '        70 as buy_rate, o.order_name as ename, 1 as order_kind, od.order_flag, od.branchcode, ''203'' as order_branchcode, 0 as order_index '
           + '      from client_orderde od, client_order o '
           + '      where od.order_flag = ''0'' '
           + '        and od.branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '        and od.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and od.branchcode = o.branchcode '
           + '        and od.order_no = o.order_no '
           + '        and od.bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
           + '      group by od.goodsname, od.goodscode, od.pubname, od.price, od.order_date, o.order_name, od.order_flag, od.branchcode, od.order_branchcode, order_index '
           + '     union all '
           + '      select o.goodsname as gname, '''' as goodscode, o.pubname as pname, o.special_flag, '
           + '        o.buydiv_flag, o.goods_ea, goods_price, to_date(o.order_date,''yyyy-mm-dd'') as order_date, '
           + '        o.buy_rate, e.name as ename, 2 as order_kind, o.order_flag, o.branchcode, o.order_branchcode, order_index '
           + '      from orders2 o, employeemanage e '
           + '      where o.orderstate_flag = ''1'' '
           + '        and o.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and o.emp_no = e.emp_no '
           + '        and o.bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
           + '     union all '
           + '      select o.goodsname as gname, '''' as goodscode, o.pubname as pname, o.special_flag, '
           + '        o.buydiv_flag, o.goods_ea, goods_price, to_date(o.order_date,''yyyy-mm-dd'') as order_date, '
           + '        o.buy_rate, e.name as ename, 2 as order_kind, o.order_flag, o.branchcode, o.order_branchcode, order_index '
           + '      from orders2 o, employeemanage e '
           + '      where o.orderstate_flag = ''1'' '
           + '        and o.branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and o.emp_no = e.emp_no '
           + '        and o.bizcode = ''' + grdMain.Cells[1, iRow] + ''') '
           + 'order by gname, pname, special_flag, buydiv_flag, order_index ';
  }
  SQLText := 'select gname, goodscode, barcode, pname, special_flag, buydiv_flag, goods_ea, order_date, buy_rate, '
           + '  goods_price, ename, order_flag, order_kind, order_flag, branchcode, order_branchcode, order_index '
           + 'from (select g.name as gname, g.goodscode, g.barcode, p.name as pname, o.special_flag, '
           + '        o.buydiv_flag, o.goods_ea, g.price as goods_price, to_date(o.order_date,''yyyy-mm-dd'') as order_date, '
           + '        o.buy_rate, e.name as ename, 0 as order_kind, o.order_flag, o.branchcode, o.order_branchcode, 0 as order_index '
           + '      from orders o, goods g, pub p, employeemanage e '
           + '      where o.orderstate_flag = ''1'' '
           + '        and o.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and g.pubcode = p.pubcode '
           + '        and o.goodscode = g.goodscode '
           + '        and o.emp_no = e.emp_no '
           + '        and o.bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
           + '     union all '
           + '       select g.name as gname, g.goodscode, g.barcode, p.name as pname, o.special_flag, '
           + '        o.buydiv_flag, o.goods_ea, g.price as goods_price, to_date(o.order_date,''yyyy-mm-dd'') as order_date, '
           + '        o.buy_rate, e.name as ename, 0 as order_kind, o.order_flag, o.branchcode, o.order_branchcode, 0 as order_index '
           + '      from orders o, goods g, pub p, employeemanage e '
           + '      where o.orderstate_flag = ''1'' '
           + '        and o.branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and g.pubcode = p.pubcode '
           + '        and o.goodscode = g.goodscode '
           + '        and o.emp_no = e.emp_no '
           + '        and o.bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
           + '     union all '
           + '      select od.goodsname as gname, od.goodscode, '''' as barcode, od.pubname as pname, ''0'' as special_flag, '
           + '        ''1'' as buydiv_flag, sum(od.order_ea) as goods_ea, od.price as goods_price, to_date(od.order_date,''yyyy-mm-dd'') order_date, '
           + '        70 as buy_rate, o.order_name as ename, 1 as order_kind, od.order_flag, od.branchcode, ''203'' as order_branchcode, 0 as order_index '
           + '      from client_orderde od, client_order o '
           + '      where od.order_flag = ''0'' '
           + '        and od.branchcode = ''' + MainForm.UserBranchCode + ''' '
           //--+ '        and od.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and od.branchcode = o.branchcode '
           + '        and od.order_no = o.order_no '
           + '        and od.bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
           + '      group by od.goodsname, od.goodscode, od.pubname, od.price, od.order_date, o.order_name, od.order_flag, od.branchcode, order_index '
           {
           + '     union all '
           + '      select od.goodsname as gname, od.goodscode, od.pubname as pname, ''0'' as special_flag, '
           + '        ''1'' as buydiv_flag, sum(od.order_ea) as goods_ea, od.price as goods_price, to_date(od.order_date,''yyyy-mm-dd'') order_date, '
           + '        70 as buy_rate, o.order_name as ename, 1 as order_kind, od.order_flag, od.branchcode, ''203'' as order_branchcode, 0 as order_index '
           + '      from client_orderde od, client_order o '
           + '      where od.order_flag = ''0'' '
           + '        and od.branchcode <> ''' + MainForm.UserBranchCode + ''' '
           //--+ '        and od.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and od.branchcode = o.branchcode '
           + '        and od.order_no = o.order_no '
           + '        and od.bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
           + '      group by od.goodsname, od.goodscode, od.pubname, od.price, od.order_date, o.order_name, od.order_flag, od.branchcode, order_index '
           }
           + '     union all '
           + '      select o.goodsname as gname, '''' as goodscode, '''' as barcode, o.pubname as pname, o.special_flag, '
           + '        o.buydiv_flag, o.goods_ea, o.goods_price, to_date(o.order_date,''yyyy-mm-dd'') as order_date, '
           + '        o.buy_rate, e.name as ename, 2 as order_kind, o.order_flag, o.branchcode, o.order_branchcode, order_index '
           + '      from orders2 o, employeemanage e '
           + '      where o.orderstate_flag = ''1'' '
           + '        and o.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and o.emp_no = e.emp_no '
           + '        and o.bizcode = ''' + grdMain.Cells[1, iRow] + ''' '
           + '     union all '
           + '      select o.goodsname as gname, '''' as goodscode, '''' as barcode, o.pubname as pname, o.special_flag, '
           + '        o.buydiv_flag, o.goods_ea, o.goods_price, to_date(o.order_date,''yyyy-mm-dd'') as order_date, '
           + '        o.buy_rate, e.name as ename, 2 as order_kind, o.order_flag, o.branchcode, o.order_branchcode, order_index '
           + '      from orders2 o, employeemanage e '
           + '      where o.orderstate_flag = ''1'' '
           + '        and o.branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + '        and o.order_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '        and o.emp_no = e.emp_no '
           + '        and o.bizcode = ''' + grdMain.Cells[1, iRow] + ''') '
           + 'order by gname, barcode, pname, special_flag, buydiv_flag, order_index ';
  with dm1.OraQuery9, grdOrder do begin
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
      Cells[1, i] := fieldbyname('gname').asstring;
      Cells[2, i] := fieldbyname('pname').asstring;
      if fieldbyname('order_kind').asstring = '1' then begin
        Cells[3, i] := '고객';
      end else if fieldbyname('order_kind').asstring = '2' then begin
        Cells[3, i] := '총판'
      end else begin
        Cells[3, i] := '일반';
      end;
      Case fieldbyname('buydiv_flag').asinteger of
        1 : Cells[4, i] := '위탁';
        3 : Cells[4, i] := '현매';
      end;
      Floats[5, i] := fieldbyname('goods_ea').ascurrency;
      Cells[6,  i] := fieldbyname('ename').asstring;
      if fieldbyname('branchcode').AsString <> MainForm.UserBranchCode then begin
        if fieldbyname('branchcode').AsString = '201' then Cells[7, i] := '종로점';
        if fieldbyname('branchcode').AsString = '202' then Cells[7, i] := '울산점';
        if fieldbyname('branchcode').AsString = '203' then Cells[7, i] := '청라점';
        if fieldbyname('branchcode').AsString = '204' then Cells[7, i] := '용인점';
        if fieldbyname('branchcode').AsString = '205' then Cells[7, i] := '신천점';
      end else begin
        Cells[7, i] := '';
      end;
      AddButton(8, i, 32, 19, '수정', hacenter, vacenter);
      AddButton(9, i, 32, 19, '삭제', hacenter, vacenter);

      Cells[10, i] := fieldbyname('goodscode').asstring;
      Cells[11, i] := fieldbyname('special_flag').asstring;
      Cells[12, i] := fieldbyname('buydiv_flag').asstring;
      Floats[13,i] := fieldbyname('goods_ea').ascurrency;
      Cells[14, i] := fieldbyname('order_date').asstring;
      Cells[15, i] := fieldbyname('buy_rate').asstring;
      Cells[16, i] := fieldbyname('order_kind').asstring;
      Cells[17, i] := fieldbyname('order_flag').asstring;
      Cells[18, i] := fieldbyname('branchcode').asstring;
      Cells[19, i] := fieldbyname('order_branchcode').asstring;
      Cells[20, i] := fieldbyname('order_index').asstring;
      Cells[21, i] := fieldbyname('goods_price').asstring;
      Cells[22, i] := fieldbyname('barcode').asstring;
      Next;
    end;
    EndUpdate;
    Cells[1,  RowCount-1] := '     합     계';
    Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
    FloatingFooter.Invalidate;
  end;
end;

procedure TBM165.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
