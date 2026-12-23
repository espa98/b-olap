unit uBM212_1;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass;

type
  TBM212_1 = class(TForm)
    TopPanel: TLMDSimplePanel;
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
    btnSave: TLMDButton;
    dtpRegDate: TDateTimePicker;
    Label34: TLabel;
    edtFindBizName: TEdit;
    grdBuyList: TAdvStringGrid;
    grdIntraList: TAdvStringGrid;
    lblSelfBranchData: TLabel;
    btnNewGoodsCall: TLMDButton;
    lblBuyerOrder: TLabel;
    Report212_1: TfrxReport;
    StringDS212_1: TfrxUserDataSet;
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
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnNewGoodsCallClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure grdMainKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure Report212_1GetValue(const VarName: string; var Value: Variant);
  private
    { Private declarations }
    xInputKind : string;
    ArrayGoodsCode : array of string;
    ArrayBizCode : array of string;
    iValue6, iValue7, iValue8, iValue9, iValue10 : Currency;

    xBranchCode, xIntraNo : string;
    xBranchCode1, xBranchCode2, xBranchCode3, xBranchCode4 : string;

    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    tmpFromBranch, tmpToBranch, tmpUserName, tmpIntraNo : string;
    sum_ea, sum_money, tot_ea, tot_money : Currency;
    aPage : integer;
    procedure UpdateSum;
    procedure PrintOutList;
  public
    tmpBuyDate, tmpBizCode, tmpBizName, tmpBranchCode : string;
    { Public declarations }
  end;

var
  BM212_1: TBM212_1;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM212_1.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM212_1.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xRegDate, xToDate : string;
begin
  xRegDate := FormatDateTime('yyyymmdd', dtpRegDate.Date);

  GridClear(grdMain);
  for i := 1 to grdBuyList.RowCount-1 do begin
    SQLText := 'select distinct g.goodscode, g.name as gname, p.name as pname, g.writer, g.price, '
          + '  sum(ea221) as ea221, sum(ea231) as ea231, sum(ea251) as ea251, '
          + '  sum(ea222) as ea222, sum(ea232) as ea232, sum(ea252) as ea252, '
          + '  sum(ea223) as ea223, sum(ea233) as ea233, sum(ea253) as ea253 '
          + 'from (select branchcode, bizcode, goodscode, '
          + '        goods_ea as ea221, 0 as ea231, 0 as ea241, 0 as ea251, '
          + '        0 as ea222, 0 as ea232, 0 as ea242, 0 as ea252, 0 as ea223, 0 as ea233, 0 as ea243, 0 as ea253 '
          + '      from orders '
          + '      where branchcode = ''' + xBranchCode1 + ''' '
          + '        and order_branchcode = ''' + tmpBranchCode + ''' '
          + '        and orderstate_flag = ''4'' '
          + '        and bizcode = ''' + grdBuyList.Cells[12, i] + ''' '
          + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
          + '     union all '
          + '      select branchcode, bizcode, goodscode, '
          + '        0 as ea221, goods_ea as ea231, 0 as ea241, 0 as ea251, '
          + '        0 as ea222, 0 as ea232, 0 as ea242, 0 as ea252, 0 as ea223, 0 as ea233, 0 as ea243, 0 as ea253 '
          + '      from orders '
          + '      where branchcode = ''' + xBranchCode2 + ''' '
          + '        and order_branchcode = ''' + tmpBranchCode + ''' '
          + '        and orderstate_flag = ''4'' '
          + '        and bizcode = ''' + grdBuyList.Cells[12, i] + ''' '
          + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
          + '     union all '
          + '      select branchcode, bizcode, goodscode, '
          + '        0 as ea221, 0 as ea231, goods_ea as ea241, 0 as ea251, '
          + '        0 as ea222, 0 as ea232, 0 as ea242, 0 as ea252, 0 as ea223, 0 as ea233, 0 as ea243, 0 as ea253 '
          + '      from orders '
          + '      where branchcode = ''' + xBranchCode3 + ''' '
          + '        and order_branchcode = ''' + tmpBranchCode + ''' '
          + '        and orderstate_flag = ''4'' '
          + '        and bizcode = ''' + grdBuyList.Cells[12, i] + ''' '
          + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
          + '     union all '
          + '      select branchcode, bizcode, goodscode, '
          + '        0 as ea221, 0 as ea231, 0 as ea241, goods_ea as ea251, '
          + '        0 as ea222, 0 as ea232, 0 as ea242, 0 as ea252, 0 as ea223, 0 as ea233, 0 as ea243, 0 as ea253 '
          + '      from orders '
          + '      where branchcode = ''' + xBranchCode4 + ''' '
          + '        and order_branchcode = ''' + tmpBranchCode + ''' '
          + '        and orderstate_flag = ''4'' '
          + '        and bizcode = ''' + grdBuyList.Cells[12, i] + ''' '
          + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
          + '     union all '
          + '      select f_branchcode as branchcode, '''' as bizcode, goodscode, '
          + '        0 as ea221, 0 as ea231, 0 as ea241, 0 as ea251, '
          + '        req_ea as ea222, 0 as ea232, 0 as ea242, 0 as ea252, 0 as ea223, 0 as ea233, 0 as ea243, 0 as ea253 '
          + '      from request '
          + '      where f_branchcode = ''' + xBranchCode1 + ''' '
          + '        and t_branchcode = ''' + tmpBranchCode + ''' '
          + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
          + '        and req_yn = ''2'' '
          + '     union all '
          + '      select f_branchcode as branchcode, '''' as bizcode, goodscode, '
          + '        0 as ea221, 0 as ea231, 0 as ea241, 0 as ea251, '
          + '        0 as ea222, req_ea as ea232, 0 as ea242, 0 as ea252, 0 as ea223, 0 as ea233, 0 as ea243, 0 as ea253 '
          + '      from request '
          + '      where f_branchcode = ''' + xBranchCode2 + ''' '
          + '        and t_branchcode = ''' + tmpBranchCode + ''' '
          + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
          + '        and req_yn = ''2'' '
          + '     union all '
          + '      select f_branchcode as branchcode, '''' as bizcode, goodscode, '
          + '        0 as ea221, 0 as ea231, 0 as ea241, 0 as ea251, '
          + '        0 as ea222, 0 as ea232, req_ea as ea242, 0 as ea252, 0 as ea223, 0 as ea233, 0 as ea243, 0 as ea253 '
          + '      from request '
          + '      where f_branchcode = ''' + xBranchCode3 + ''' '
          + '        and t_branchcode = ''' + tmpBranchCode + ''' '
          + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
          + '        and req_yn = ''2'' '
          + '     union all '
          + '      select f_branchcode as branchcode, '''' as bizcode, goodscode, '
          + '        0 as ea221, 0 as ea231, 0 as ea241, 0 as ea251, '
          + '        0 as ea222, 0 as ea232, 0 as ea242, req_ea as ea252, 0 as ea223, 0 as ea233, 0 as ea243, 0 as ea253 '
          + '      from request '
          + '      where f_branchcode = ''' + xBranchCode4 + ''' '
          + '        and t_branchcode = ''' + tmpBranchCode + ''' '
          + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
          + '        and req_yn = ''2'' '
          + '     union all '
          + '      select branchcode, bizcode, goodscode, '
          + '        0 as ea221, 0 as ea231, 0 as ea241, 0 as ea251, '
          + '        0 as ea222, 0 as ea232, 0 as ea242, 0 as ea252, order_ea as ea223, 0 as ea233, 0 as ea243, 0 as ea253 '
          + '      from client_orderde '
          + '      where branchcode = ''' + xBranchCode1 + ''' '
          + '        and branchcode = ''' + tmpBranchCode + ''' '
          + '        and order_flag = ''4'' '
          + '        and sale_flag = ''0'' '
          + '        and bizcode = ''' + grdBuyList.Cells[12, i] + ''' '
          + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
          + '     union all '
          + '      select branchcode, bizcode, goodscode, '
          + '        0 as ea221, 0 as ea231, 0 as ea241, 0 as ea251, '
          + '        0 as ea222, 0 as ea232, 0 as ea242, 0 as ea252, 0 as ea223, order_ea as ea233, 0 as ea243, 0 as ea253 '
          + '      from client_orderde '
          + '      where branchcode = ''' + xBranchCode2 + ''' '
          + '        and branchcode = ''' + tmpBranchCode + ''' '
          + '        and order_flag = ''4'' '
          + '        and sale_flag = ''0'' '
          + '        and bizcode = ''' + grdBuyList.Cells[12, i] + ''' '
          + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
          + '     union all '
          + '      select branchcode, bizcode, goodscode, '
          + '        0 as ea221, 0 as ea231, 0 as ea241, 0 as ea251, '
          + '        0 as ea222, 0 as ea232, 0 as ea242, 0 as ea252, 0 as ea223, 0 as ea233, order_ea as ea243, 0 as ea253 '
          + '      from client_orderde '
          + '      where branchcode = ''' + xBranchCode3 + ''' '
          + '        and branchcode = ''' + tmpBranchCode + ''' '
          + '        and order_flag = ''4'' '
          + '        and sale_flag = ''0'' '
          + '        and bizcode = ''' + grdBuyList.Cells[12, i] + ''' '
          + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
          + '     union all '
          + '      select branchcode, bizcode, goodscode, '
          + '        0 as ea221, 0 as ea231, 0 as ea241, 0 as ea251, '
          + '        0 as ea222, 0 as ea232, 0 as ea242, 0 as ea252, 0 as ea223, 0 as ea233, 0 as ea243, order_ea as ea253 '
          + '      from client_orderde '
          + '      where branchcode = ''' + xBranchCode4 + ''' '
          + '        and branchcode = ''' + tmpBranchCode + ''' '
          + '        and order_flag = ''4'' '
          + '        and sale_flag = ''0'' '
          + '        and bizcode = ''' + grdBuyList.Cells[12, i] + ''' '
          + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
          + '     ) o, goods g, pub p '
          + 'where g.pubcode = p.pubcode '
          + '  and o.goodscode = g.goodscode '
          + 'group by g.name, g.goodscode, p.name, g.writer, g.price '
          + 'order by gname, pname ';
    with dm1.OraQuery1, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Continue;
      end else begin
        if Cells[0, 2] <> '' then RowCount := RowCount+1;
        BeginUpdate;
        Cells[0,  RowCount-2] := inttostr(RowCount - FixedRows - FixedFooters);
        Cells[1,  RowCount-2] := fieldbyname('gname').asstring;
        Cells[2,  RowCount-2] := fieldbyname('pname').asstring;
        Cells[3,  RowCount-2] := fieldbyname('writer').asstring;
        Floats[4, RowCount-2] := fieldbyname('price').ascurrency;
        Floats[5, RowCount-2] := grdBuyList.Floats[8, i];
        Floats[6, RowCount-2] := fieldbyname('ea221').ascurrency;
        Floats[7, RowCount-2] := fieldbyname('ea222').ascurrency;
        Floats[8, RowCount-2] := fieldbyname('ea223').ascurrency;
        Floats[9, RowCount-2] := fieldbyname('ea231').ascurrency;
        Floats[10,RowCount-2] := fieldbyname('ea232').ascurrency;
        Floats[11,RowCount-2] := fieldbyname('ea233').ascurrency;
        Floats[12,RowCount-2] := fieldbyname('ea241').ascurrency;
        Floats[13,RowCount-2] := fieldbyname('ea242').ascurrency;
        Floats[14,RowCount-2] := fieldbyname('ea243').ascurrency;
        Floats[15,RowCount-2] := fieldbyname('ea251').ascurrency;
        Floats[16,RowCount-2] := fieldbyname('ea252').ascurrency;
        Floats[17,RowCount-2] := fieldbyname('ea253').ascurrency;
        Floats[18,RowCount-2] := 0;
        Floats[19,RowCount-2] := 0;
        Floats[20,RowCount-2] := 0;
        Floats[21,RowCount-2] := 0;

        Cells[22, RowCount-2] := grdBuyList.Cells[7, i];  //--buy_cost
        Cells[23, RowCount-2] := grdBuyList.Cells[9, i];  //--buy_money
        Cells[24, RowCount-2] := grdBuyList.Cells[10,i];  //--goodscode
        Cells[25, RowCount-2] := grdBuyList.Cells[11,i];  //--pubcode
        Cells[26, RowCount-2] := grdBuyList.Cells[12,i];  //--bizcode
        Cells[27, RowCount-2] := grdBuyList.Cells[13,i];  //--barcode
        Cells[28, RowCount-2] := grdBuyList.Cells[5, i];  //--buydiv_flag
        Cells[29, RowCount-2] := grdBuyList.Cells[6, i];  //--buy_rate

        //== Self Branch Data
        SQLText := 'select goodscode, sum(order_ea) as order_ea, sum(client_ea) as client_ea, sum(stock_ea) as stock_ea '
              + 'from (select goodscode, goods_ea as order_ea, 0 as client_ea, 0 as stock_ea '
              + '      from orders '
              + '      where branchcode = ''' + tmpBranchCode + ''' '
              + '        and order_branchcode = ''' + tmpBranchCode + ''' '
              + '        and orderstate_flag = ''4'' '
              + '        and bizcode = ''' + grdBuyList.Cells[12, i] + ''' '
              + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
              + '     union all '
              + '      select goodscode, 0 as order_ea, order_ea as client_ea, 0 as stock_ea '
              + '      from client_orderde '
              + '      where branchcode = ''' + tmpBranchCode + ''' '
              + '        and order_branchcode = ''' + tmpBranchCode + ''' '
              + '        and order_flag = ''4'' '
              + '        and sale_flag = ''0'' '
              + '        and bizcode = ''' + grdBuyList.Cells[12, i] + ''' '
              + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
              + '     union all '
              + '      select goodscode, 0 as order_ea, 0 as client_ea, (commit_ea+cashbuy_ea) as stock_ea '
              + '      from stock '
              + '      where branchcode = ''' + tmpBranchCode + ''' '
              + '        and goodscode = ''' + grdBuyList.Cells[10, i] + ''' '
              + '     ) '
              + 'group by goodscode ';
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 0 then begin
            Floats[30,RowCount-2] := 0;
            Floats[31,RowCount-2] := 0;
            Floats[32,RowCount-2] := 0;
          end else begin
            Floats[30,RowCount-2] := fieldbyname('order_ea').ascurrency;
            Floats[31,RowCount-2] := fieldbyname('client_ea').ascurrency;
            Floats[32,RowCount-2] := fieldbyname('stock_ea').ascurrency;
          end;
        end;
        //==
        EndUpdate;
      end;
    end;
  end;
  with grdMain do begin
    BeginUpdate;
    for i := 2 to RowCount-2 do begin
      Floats[15, i] := Floats[6, i] + Floats[7, i] + Floats[8, i];
      Floats[16, i] := Floats[9, i] + Floats[10, i] + Floats[11, i];
      Floats[17, i] := Floats[12, i] + Floats[13, i] + Floats[14, i];
    end;
    EndUpdate;
    Cells[0,  RowCount-1] := '';
    Cells[1,  RowCount-1] := '  합  계';
    for i := 2 to 4 do Cells[i, RowCount-1] := '';
    for i := 5 to 17 do Floats[i, RowCount-1] := ColumnSum(i, 2, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 2;
    OnRowChanging(sender, 2, 2, Allow);
    SetFocus;
  end;
end;

procedure TBM212_1.btnNewGoodsCallClick(Sender: TObject);
var
  i, n : integer;
  xSkip : string;
begin
  for i := 1 to grdBuyList.RowCount-1 do begin

    xSkip := 'Yes';
    for n := 1 to grdMain.RowCount-1 do begin
      if grdMain.Cells[20, n] = grdBuyList.Cells[10, i] then begin
        xSkip := 'No';
        Break;
      end;
    end;

    if xSkip = 'No' then Continue;

    with grdMain do begin
      if Cells[0, 2] <> '' then RowCount := RowCount+1;
      BeginUpdate;
      Cells[0,  RowCount-2] := inttostr(RowCount - FixedRows - FixedFooters);
      Cells[1,  RowCount-2] := grdBuyList.Cells[1, i];  //--gname
      Cells[2,  RowCount-2] := grdBuyList.Cells[3, i];  //--pname
      Cells[3,  RowCount-2] := grdBuyList.Cells[2, i];  //--writer
      Floats[4, RowCount-2] := grdBuyList.Floats[4,i];  //--price
      Floats[5, RowCount-2] := grdBuyList.Floats[8,i];  //--ea

      Floats[6, RowCount-2] := 0;
      Floats[7, RowCount-2] := 0;
      Floats[8, RowCount-2] := 0;
      Floats[9, RowCount-2] := 0;
      Floats[10,RowCount-2] := 0;
      Floats[11,RowCount-2] := 0;
      Floats[12,RowCount-2] := 0;
      Floats[13,RowCount-2] := 0;
      Floats[14,RowCount-2] := 0;
      Floats[15,RowCount-2] := 0;
      Floats[16,RowCount-2] := 0;
      Floats[17,RowCount-2] := 0;

      Cells[18, RowCount-2] := grdBuyList.Cells[7, i];  //--buy_cost
      Cells[19, RowCount-2] := grdBuyList.Cells[9, i];  //--buy_money
      Cells[20, RowCount-2] := grdBuyList.Cells[10,i];  //--goodscode
      Cells[21, RowCount-2] := grdBuyList.Cells[11,i];  //--pubcode
      Cells[22, RowCount-2] := grdBuyList.Cells[12,i];  //--bizcode
      Cells[23, RowCount-2] := grdBuyList.Cells[13,i];  //--barcode
      Cells[24, RowCount-2] := grdBuyList.Cells[5, i];  //--buydiv_flag
      Cells[25, RowCount-2] := grdBuyList.Cells[6, i];  //--buy_rate
      EndUpdate;
    end;
  end;
  with grdMain do begin
    BeginUpdate;
    for i := 2 to RowCount-2 do begin
      Floats[15, i] := Floats[6, i] + Floats[7, i] + Floats[8, i];
      Floats[16, i] := Floats[9, i] + Floats[10, i] + Floats[11, i];
      Floats[17, i] := Floats[12, i] + Floats[13, i] + Floats[14, i];
    end;
    EndUpdate;
    Cells[0,  RowCount-1] := '';
    Cells[1,  RowCount-1] := '  합  계';
    for i := 2 to 4 do Cells[i, RowCount-1] := '';
    for i := 5 to 17 do Floats[i, RowCount-1] := ColumnSum(i, 2, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 2;
    SetFocus;
  end;
end;

procedure TBM212_1.btnSaveClick(Sender: TObject);
var
  xRegDate, xStrSeq, xNewIntraNo, xChitDate, xNewChitDate, xIntraStyle : string;
  i, n, k, flag, xOrderEa, xClientEa : integer;

  commit_tea, sellout_tea, cashbuy_tea : currency;
  commit_tmoney, sellout_tmoney, cashbuy_tmoney : currency;
  xSpecialFlag, xPutOutDate :string;
  xPrintCheck : string;
begin
  xPrintCheck := 'N';
  if Application.MessageBox('출고명세서를 출력하시겠습니까?', '확인', MB_OKCANCEL)= IDOK then begin
    xPrintCheck := 'Y';
  end;
  xRegDate := FormatDateTime('yyyymmdd', dtpRegDate.Date);

  dm1.OraSession1.StartTransaction;
  try
    with grdMain, dm1.OraQuery3 do begin
      for n := 1 to 3 do begin
        if n = 1 then xBranchCode := xBranchCode1;
        if n = 2 then xBranchCode := xBranchCode2;
        if n = 3 then xBranchCode := xBranchCode3;

        for i := 2 to RowCount-2 do begin
          if n = 1 then begin
            xOrderEa := Ints[6, i];
            xClientEa := Ints[8, i];
          end else if n = 2 then begin
            xOrderEa := Ints[9, i];
            xClientEa := Ints[11, i];
          end else if n = 3 then begin
            xOrderEa := Ints[12, i];
            xClientEa := Ints[14, i];
          end;

          if xOrderEa > 0 then begin
            //--stock_manage
            SQLText := 'select * from stockmanage '
                     + 'where branchcode = ''' + xBranchCode + ''' '
                     + '  and goodscode = ''' + Cells[20, i] + ''' ';
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount = 0 then begin
              SQLText := 'insert into stockmanage (branchcode, goodscode, first_instockdate, '
                       + ' last_instockdate, last_bizcode, last_buyrate) '
                       + 'values ('
                       + ' ''' + xBranchCode + ''', '
                       + ' ''' + Cells[20, i] + ''', '
                       + ' ''' + xRegDate + ''', '
                       + ' ''' + xRegDate + ''', '
                       + ' ''' + Cells[22, i] + ''', '
                       + '   ' + Cells[25, i] + ') ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end else begin
              SQLText := 'update stockmanage set ';
              if fieldbyname('first_instockdate').asstring = '' then begin
                SQLText := SQLText + '  first_instockdate = ''' + xRegDate + ''', '
              end;
              SQLText := SQLText
                       + '  last_instockdate = ''' + xRegDate + ''', '
                       + '  last_bizcode = ''' + Cells[22, i] + ''', '
                       + '  last_buyrate = ' + Cells[25, i] + ' '
                       + 'where branchcode = ''' + xBranchCode + ''' '
                       + '  and goodscode = ''' + Cells[20, i] + ''' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;

            //--goodsrate
            SQLText := 'select * from goodsrate '
                     + 'where branchcode = ''' + xBranchCode + ''' '
                     + '  and goodscode = ''' + Cells[20, i] + ''' ';
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount = 0 then begin
              SQLText := 'insert into goodsrate (branchcode, goodscode, wcost_or_rprice, '
                       + ' reg_date, emp_no, event_price) '
                       + 'values ('
                       + ' ''' + xBranchCode + ''', '
                       + ' ''' + Cells[20, i] + ''', '
                       + ' '   + FloatToStr(Floats[4, i]) + ', '
                       + ' ''' + xRegDate + ''', '
                       + ' ''' + MainForm.UserCode + ''', '
                       + ' 0) ';
              with dm1.OraQuery8 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;

            //--Orders
            SQLText := 'select * from orders '
                     + 'where branchcode = ''' + xBranchCode + ''' '
                     + '  and goodscode = ''' + Cells[20, i] + ''' ';
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount <> 0 then begin
              if xOrderEa - fieldbyname('goods_ea').asinteger >= 0 then begin
                SQLText := 'delete from orders '
                         + 'where branchcode = ''' + xBranchCode + ''' '
                         + '  and goodscode = ''' + Cells[20, i] + ''' ';
                with dm1.OraQuery10 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
              end else begin
                SQLText := 'update orders set instock_ea = instock_ea + ' + inttostr(xOrderEa) + ' '
                         + 'where branchcode = ''' + xBranchCode + ''' '
                         + '  and goodscode = ''' + Cells[20, i] + ''' ';
                with dm1.OraQuery10 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
              end;
            end;
          end;

          if xClientEa > 0 then begin
            //--ClientOrderDe
            SQLText := 'select * from client_orderde '
                     + 'where branchcode = ''' + xBranchCode + ''' '
                     + '  and goodscode = ''' + Cells[20, i] + ''' '
                     + '  and bizcode = ''' + Cells[22, i] + ''' '
                     + '  and buy_date is null ';
            with dm1.OraQuery5 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
            end;
            if dm1.OraQuery5.recordcount > 0 then begin
              SQLText := 'update client_orderde set '
                       + '  buy_date = ''' + xRegDate + ''', '
                       + '  buy_flag = ''1'' '
                       + 'where branchcode = ''' + xBranchCode + ''' '
                       + '  and goodscode = ''' + Cells[20, i] + ''' '
                       + '  and bizcode = ''' + Cells[22, i] + ''' '
                       + '  and buy_date is null ';
              with dm1.OraQuery8 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
          end;
        end;
      end;
    end;

    //--Intrade2
    with grdMain, dm1.OraQuery3 do begin
      for n := 1 to 3 do begin
        if n = 1 then xBranchCode := xBranchCode1;
        if n = 2 then xBranchCode := xBranchCode2;
        if n = 3 then xBranchCode := xBranchCode3;

        GridClear(grdIntraList);
        k := 0;
        for i := 2 to RowCount-2 do begin
          if (n = 1) and (Floats[15, i] = 0) then Continue;
          if (n = 2) and (Floats[16, i] = 0) then Continue;
          if (n = 3) and (Floats[17, i] = 0) then Continue;

          Inc(k);
          if k > 1 then grdIntraList.RowCount := grdIntraList.RowCount + 1;
          grdIntraList.Cells[0,  k] := IntToStr(k);
          grdIntraList.Cells[1,  k] := Cells[1, i];
          grdIntraList.Cells[2,  k] := Cells[2, i];
          grdIntraList.Cells[3,  k] := Cells[3, i];
          grdIntraList.Cells[4,  k] := Cells[4, i];
          grdIntraList.Cells[5,  k] := edtFindBizName.text;
          grdIntraList.Cells[6,  k] := Cells[24, i];
          grdIntraList.Floats[7, k] := Floats[18, i];
          if n = 1 then grdIntraList.Floats[8, k] := Floats[15, i];
          if n = 2 then grdIntraList.Floats[8, k] := Floats[16, i];
          if n = 3 then grdIntraList.Floats[8, k] := Floats[17, i];
          grdIntraList.Floats[9, k] := grdIntraList.Floats[7, k] * grdIntraList.Floats[8, k];
          grdIntraList.Cells[10, k] := Cells[20, i];
          grdIntraList.Cells[11, k] := Cells[21, i];
          grdIntraList.Cells[12, k] := Cells[22, i];
          grdIntraList.Floats[13,k] := Floats[25, i];
        end;
        if Length(Trim(grdIntraList.Cells[1, 1])) = 0 then Continue;

        //--summary
        commit_tea := 0;     commit_tmoney := 0;
        sellout_tea := 0;    sellout_tmoney := 0;
        cashbuy_tea := 0;    cashbuy_tmoney := 0;
        with grdIntraList do begin
          for i := 1 to RowCount-1 do begin
            if Cells[6, i] = '1' then begin
              commit_tea := commit_tea + Floats[8, i];
              commit_tmoney := commit_tmoney + Floats[9, i];
            end else if (cells[6, i] = '2') then begin
              sellout_tea := sellout_tea + Floats[8, i];
              sellout_tmoney := sellout_tmoney + Floats[9, i];
            end else if (cells[6, i] = '3') then begin
              cashbuy_tea := cashbuy_tea + Floats[8, i];
              cashbuy_tmoney := cashbuy_tmoney + Floats[9, i];
            end;
          end;
        end;

        xRegDate := FormatDateTime('yyyymmdd', Now());
        SQLText := 'select max(intra_no) as now_intra from intrade2 '
                 + 'where intra_no like ''' + xRegDate + '%'' ';
        with dm1.OraQuery2 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 0 then
            xIntraNo := xRegDate + '0001'
          else begin
            if FieldByName('now_intra').asstring = '' then
              xIntraNo := xRegDate + '0001'
            else begin
              xStrSeq := IntToStr(StrToInt(Copy(FieldByName('now_intra').asstring, 9, 4))+1);
              xNewIntraNo := xRegDate;
              for i := 0 to (3-Length(xStrSeq)) do xNewIntraNo := xNewIntraNo + '0';
              xIntraNo := xNewIntraNo + xStrSeq;
            end;
          end;
        end;

        SQLText := 'select max(chit_date) as now_chit from intrade2 where intra_style = ''1''';
        with dm1.OraQuery2 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if (RecordCount <= 0) or (FieldByName('now_chit').asstring = '') then begin
            xChitDate := '000000001';
          end else begin
            xNewChitDate := IntToStr(FieldByName('now_chit').asinteger + 1);
            for i := 0 to 8-Length(xNewChitDate) do xNewChitDate := '0' + xNewChitDate;
            xChitDate := xNewChitDate;
          end;
        end;
        tmpIntraNo := xChitDate;

        flag := 2;
        xPutOutDate := xRegDate;
        xIntraStyle := '1';
        xSpecialFlag := '0';

        SQLText := 'insert into intrade2 (intra_no, chit_date, f_branchcode, t_branchcode, '
                 + '  putout_date, out_emp_no, flow_flag, intra_style, commit_tea, commit_tmoney, '
                 + '  sellout_tea, sellout_tmoney, cashbuy_tea, cashbuy_tmoney, did_print) '
                 + ' values('
                 + ' ''' + xIntraNo + ''', '
                 + ' ''' + xChitDate + ''', '
                 + ' ''' + tmpBranchCode + ''', '
                 + ' ''' + xBranchCode + ''', '
                 + ' ''' + xPutOutDate + ''', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''' + IntToStr(flag) + ''', '
                 + ' ''' + xIntraStyle + ''', '
                 + ' '   + FloatToStr(commit_tea) + ', '
                 + ' '   + FloatToStr(commit_tmoney) + ', '
                 + ' '   + FloatToStr(sellout_tea) + ', '
                 + ' '   + FloatToStr(sellout_tmoney) + ', '
                 + ' '   + FloatToStr(cashbuy_tea) + ', '
                 + ' '   + FloatToStr(cashbuy_tmoney) + ', '
                 + ' ''0'') ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        with grdIntraList do begin
          for i := 1 to RowCount-1 do begin
            SQLText := 'insert into intradede2 (intra_no, goods_index, goodscode, goods_price, '
                     + '  bizcode, buy_rate, buy_cost, intra_ea, buy_money, buydiv_flag, special_flag) '
                     + ' values('
                     + ' ''' + xIntraNo + ''', '
                     + ' '   + IntToStr(i) + ', '
                     + ' ''' + Cells[10, i] + ''', '
                     + ' '   + FloatToStr(Floats[4, i]) + ', '
                     + ' ''' + Cells[12, i] + ''', '
                     + ' '   + FloatToStr(Floats[13, i]) + ', '
                     + ' '   + FloatToStr(Floats[7, i]) + ', '
                     + ' '   + FloatToStr(Floats[8, i]) + ', '
                     + ' '   + FloatToStr(Floats[9, i]) + ', '
                     + ' ''' + Cells[6, i] + ''', '
                     + ' ''' + xSpecialFlag + ''') ';
            with dm1.OraQuery8 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;

            if flag = 2 then begin  //--request change
              SQLText := 'update request set req_yn = ''3'' '
                       + 'where goodscode = ''' + cells[10, i] + ''' '
                       + '  and special_flag = ''' + xSpecialFlag + ''' '
                       + '  and f_branchcode = ''' + xBranchCode + ''' '
                       + '  and t_branchcode = ''' + tmpBranchCode + ''' '
                       + '  and req_yn = ''2'' ';
              with dm1.OraQuery8 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
          end;
        end;

        if xPrintCheck = 'Y' then PrintOutList;
        SQLText := 'update intrade2 set did_print = ''1'', '
                 + '  putout_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
                 + 'where intra_no = ''' + xIntraNo + ''' '
                 + '  and flow_flag = ''2'' '
                 + '  and did_print = ''0'' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('도서 출고등록 되었습니다.', ddconfirm, mb_ok);
    GridClear(grdMain);
    Close;
  except
    //--ShowMessage(ssql);
    dm1.OraSession1.Rollback;
    Application.MessageBox('저장중 오류가 발생했습니다.', dderror, mb_ok);
  end;
end;

procedure TBM212_1.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM212_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM212_1.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
  xCheckSum : currency;
  i : integer;
begin
  xCheckSum := 0;
  with grdMain do begin
    for i := 2 to RowCount-2 do begin
      xCheckSum := xCheckSum + Floats[15, i] + Floats[16, i] + Floats[17, i];
    end;
  end;

  if xCheckSum <> 0 then begin
    Application.MessageBox('내부이동 저장을 하셔야 합니다.'+#13+#13+'다시 확인하시기 바랍니다.', '확인', MB_OK);
    CanClose := False;
  end;
end;

procedure TBM212_1.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(22, 32);

  with grdMain do begin
    for i := 0 to 5 do MergeCells(i, 0, 1, 2);
    MergeCells(6, 0, 3, 1);
    Cells[6, 1] := '주문';
    Cells[7, 1] := '내부';
    Cells[8, 1] := '고객';
    MergeCells(9, 0, 3, 1);
    Cells[9, 1] := '주문';
    Cells[10,1] := '내부';
    Cells[11,1] := '고객';
    MergeCells(12, 0, 3, 1);
    Cells[12,1] := '주문';
    Cells[13,1] := '내부';
    Cells[14,1] := '고객';
    MergeCells(15, 0, 3, 1);
    Cells[15,1] := '주문';
    Cells[16,1] := '내부';
    Cells[17,1] := '고객';
    for i := 18 to 21 do MergeCells(i, 0, 1, 2);
  end;
end;

procedure TBM212_1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM212_1.FormShow(Sender: TObject);
begin
  edtFindBizName.Text := tmpBizName;
  dtpRegDate.Date := StrToDate(tmpBuyDate);

  with grdMain do begin
    if tmpBranchCode = '201' then begin
      Cells[6, 0] := '울산점';
      Cells[9, 0] := '청라점';
      Cells[12,0] := '용인점';
      Cells[15,0] := '신천점';
      Cells[18,0] := '울산점';
      Cells[19,0] := '청라점';
      Cells[20,0] := '용인점';
      Cells[21,0] := '신천점';
      xBranchCode1 := '202';
      xBranchCode2 := '203';
      xBranchCode3 := '204';
      xBranchCode3 := '205';
    end else if tmpBranchCode = '202' then begin
      Cells[6, 0] := '종로점';
      Cells[9, 0] := '청라점';
      Cells[12,0] := '용인점';
      Cells[15,0] := '신천점';
      Cells[18,0] := '종로점';
      Cells[19,0] := '청라점';
      Cells[20,0] := '용인점';
      Cells[21,0] := '신천점';
      xBranchCode1 := '201';
      xBranchCode2 := '203';
      xBranchCode3 := '204';
      xBranchCode3 := '205';
    end else if tmpBranchCode = '203' then begin
      Cells[6, 0] := '종로점';
      Cells[9, 0] := '울산점';
      Cells[12,0] := '용인점';
      Cells[15,0] := '신천점';
      Cells[18,0] := '종로점';
      Cells[19,0] := '울산점';
      Cells[20,0] := '용인점';
      Cells[21,0] := '신천점';
      xBranchCode1 := '201';
      xBranchCode2 := '202';
      xBranchCode3 := '204';
      xBranchCode3 := '205';
    end else if tmpBranchCode = '204' then begin
      Cells[6, 0] := '종로점';
      Cells[9, 0] := '울산점';
      Cells[12,0] := '청라점';
      Cells[15,0] := '신천점';
      Cells[18,0] := '종로점';
      Cells[19,0] := '용인점';
      Cells[20,0] := '청라점';
      Cells[21,0] := '신천점';
      xBranchCode1 := '201';
      xBranchCode2 := '202';
      xBranchCode3 := '203';
      xBranchCode3 := '205';
    end else if tmpBranchCode = '205' then begin
      Cells[6, 0] := '종로점';
      Cells[9, 0] := '울산점';
      Cells[12,0] := '청라점';
      Cells[15,0] := '용인점';
      Cells[18,0] := '종로점';
      Cells[19,0] := '울산점';
      Cells[20,0] := '청라점';
      Cells[21,0] := '용인점';
      xBranchCode1 := '201';
      xBranchCode2 := '202';
      xBranchCode3 := '203';
      xBranchCode3 := '204';
    end;
  end;

  btnFind.OnClick(Self);
end;

procedure TBM212_1.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol in [6, 7, 9, 10, 12, 13, 15, 16] then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM212_1.grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  if ACol in [6, 7, 9, 10, 12, 13, 15, 16] then begin
    if Value = '' then Value := '0';
    UpdateSum;
  end;
end;

procedure TBM212_1.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  if ARow in [0, 1] then HAlign := taCenter;
  if (ACol = 0) and (ARow > 1) then HAlign := taCenter;
  if (ACol in [4..17]) and (ARow > 1) then HAlign := taRightJustify;
end;

procedure TBM212_1.grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if ACol in [6, 7, 9, 10, 12, 13, 15, 16] then AEditor := edPositiveNumeric;
end;

procedure TBM212_1.grdMainKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
    UpdateSum;
  end;
end;

procedure TBM212_1.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  lblSelfBranchData.Caption := '';
  with grdMain do begin
    lblSelfBranchData.Caption := lblSelfBranchData.Caption + '재고수량 : ';
    lblSelfBranchData.Caption := lblSelfBranchData.Caption + FloatToStr(Floats[28, NewRow]) + '   ';
    lblSelfBranchData.Caption := lblSelfBranchData.Caption + '주문수량 : ';
    lblSelfBranchData.Caption := lblSelfBranchData.Caption + FloatToStr(Floats[26, NewRow]) + '   ';
    lblSelfBranchData.Caption := lblSelfBranchData.Caption + '고객주문 : ';
    lblSelfBranchData.Caption := lblSelfBranchData.Caption + FloatToStr(Floats[27, NewRow]) + '   ';
  end;
end;

procedure TBM212_1.PrintOutList;
var
  i, aIndex, aSummary, iRow, iSumRow, iMod : integer;
  xSummaryCheck : string;
begin
  if Length(grdIntraList.Cells[0,1]) = 0 then Exit;

  aPage := 0;
  sum_ea := 0;   sum_money := 0;
  tot_ea := 0;   tot_money := 0;

  SQLText := 'select nickname from branch where branchcode = ''' + tmpBranchCode + '''';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;
  tmpFromBranch := dm1.OraQuery6.fieldbyname('name').asstring;

  SQLText := 'select nickname from branch where branchcode = ''' + xBranchCode + '''';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;
  tmpToBranch := dm1.OraQuery6.fieldbyname('name').asstring;

  SQLText := 'select name from employeemanage where emp_no = ''' + MainForm.UserCode + '''';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;
  tmpUserName := dm1.OraQuery6.fieldbyname('name').asstring;

  with grdIntraList do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 23) + 1;
    SetLength(StringArray, 11, iRow);
    SetLength(SummaryArray, 4, iSumRow);
    aSummary := 0;
    for i := 1 to iRow do begin
      xSummaryCheck := 'N';
      aIndex := i-1;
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
      StringArray[10,aIndex] := '일반';

      sum_ea := sum_ea + Floats[8, i];
      tot_ea := tot_ea + Floats[8, i];
      sum_money := sum_money + Floats[9, i];
      tot_money := tot_money + Floats[9, i];
      if (i mod 23) = 0 then begin
        SummaryArray[0, aSummary] := sum_ea;
        SummaryArray[1, aSummary] := sum_money;
        SummaryArray[2, aSummary] := tot_ea;
        SummaryArray[3, aSummary] := tot_money;
        sum_ea := 0;
        sum_money := 0;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := sum_ea;
      SummaryArray[1, aSummary] := sum_money;
      SummaryArray[2, aSummary] := tot_ea;
      SummaryArray[3, aSummary] := tot_money;
    end;

    StringDS212_1.RangeEnd := reCount;
    StringDS212_1.RangeEndCount := iRow;
    //--Report212_1.ShowReport;
    Report212_1.PrepareReport();
    Report212_1.Print;
    StringArray := Nil;
    SummaryArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM212_1.Report212_1GetValue(const VarName: string;
  var Value: Variant);
begin
  if CompareText(VarName, 'fromBranch') = 0 then  Value := '출고지점 : ' + tmpFromBranch;
  if CompareText(VarName, 'toBranch') = 0 then  Value := '입고지점 : ' + tmpToBranch;
  if CompareText(VarName, 'IntraNo') = 0 then  Value := '전표번호 : ' + tmpIntraNo;
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS212_1.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[1][StringDS212_1.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[2][StringDS212_1.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS212_1.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS212_1.RecNo];
  if CompareText(VarName, 'bizname') = 0 then Value := StringArray[5][StringDS212_1.RecNo];
  if StringArray[6][StringDS212_1.RecNo] = '1' then begin
    if CompareText(VarName, 'buydiv') = 0 then Value := '위탁';
  end else begin
    if CompareText(VarName, 'buydiv') = 0 then Value := '현매';
  end;
  if CompareText(VarName, 'cost') = 0 then Value := StringArray[7][StringDS212_1.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[8][StringDS212_1.RecNo];
  if CompareText(VarName, 'money') = 0 then Value := StringArray[9][StringDS212_1.RecNo];
  if CompareText(VarName, 'remark') = 0 then Value := StringArray[10][StringDS212_1.RecNo];

  if CompareText(VarName, 'sumquty') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'summoney') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'totquty') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'totmoney') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
    Inc(aPage);
  end;

  if CompareText(VarName, 'empName') = 0 then Value := '출력담당 : ' + tmpUserName;
end;

procedure TBM212_1.UpdateSum;
var
  i : integer;
begin
  with grdMain do begin
    BeginUpdate;
    for i := 2 to RowCount-2 do begin
      Floats[15, i] := Floats[6, i] + Floats[7, i] + Floats[8, i];
      Floats[16, i] := Floats[9, i] + Floats[10, i] + Floats[11, i];
      Floats[17, i] := Floats[12, i] + Floats[13, i] + Floats[14, i];
    end;
    EndUpdate;
    for i := 5 to 17 do Floats[i, RowCount-1] := ColumnSum(i, 2, RowCount-2);
    FloatingFooter.Invalidate;
  end;
end;

end.
