unit uBM210_4;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, MemDS, DBAccess;

type
  TBM210_4 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    Label26: TLabel;
    DetailPanel: TPanel;
    Label1: TLabel;
    Label6: TLabel;
    grdDetail1: TAdvStringGrid;
    Label3: TLabel;
    grdDetail2: TAdvStringGrid;
    dtpBuyDate: TDateTimePicker;
    BottomPanel: TPanel;
    btnCancel: TLMDButton;
    LMDStatusBar1: TLMDStatusBar;
    btnFind: TLMDButton;
    Label2: TLabel;
    Label7: TLabel;
    Label4: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    edtBranchCode: TEdit;
    Label10: TLabel;
    Label11: TLabel;
    procedure grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetail1RowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
  private
    { Private declarations }
    procedure InitDataFetch(xBranchCode, xBuyDate: string);
    procedure DetailDataFetch(xBranchCode, xBuyNo: string);
  public
    { Public declarations }
  end;

var
  BM210_4: TBM210_4;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, uDataUnit, GUnit_3;

procedure TBM210_4.btnCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TBM210_4.btnFindClick(Sender: TObject);
begin
  InitDataFetch(edtBranchCode.Text, FormatDateTime('yyyymmdd', dtpBuyDate.Date));
end;

procedure TBM210_4.DetailDataFetch(xBranchCode, xBuyNo: string);
var
  i : integer;
begin
  GridClear(grdDetail2);
  grdDetail2.RowCount := 3;

  SQLText := 'select g.name as goodsname, g.price, g.writer, p.name as pubname, '
           + '  b.goods_index, b.buy_ea, b.buy_money, b.goodscode, '
           + '  b.buy_rate, b.buy_cost, b.buydiv_flag, b.buy_tax '
           + 'from buyde b, goods g, pub p '
           + 'where p.pubcode = g.pubcode '
           + '  and b.goodscode = g.goodscode '
           + '  and b.branchcode = ''' + xBranchCode + ''' '
           + '  and b.buy_no = ''' + xBuyNo + ''' '
           + ' order by b.goods_index';
  with grdDetail2, dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := inttostr(i);
        cells[1, i] := fieldbyname('goodsname').asstring;
        cells[2, i] := fieldbyname('pubname').asstring;
        cells[3, i] := fieldbyname('writer').asstring;
        case fieldbyname('buydiv_flag').asinteger of
          1 : Cells[4, i] := '위탁';
          2 : Cells[4, i] := '매절';
          3 : Cells[4, i] := '현매';
        end;
        floats[5, i] := fieldbyname('price').AsCurrency;
        floats[6, i] := fieldbyname('buy_rate').AsCurrency;
        floats[7, i] := fieldbyname('buy_cost').ascurrency;
        floats[8, i] := fieldbyname('buy_ea').AsCurrency;
        Floats[9, i] := fieldbyname('buy_money').AsCurrency;
        Floats[10,i] := fieldbyname('buy_tax').AsCurrency;
        Next;
      end;
      EndUpdate;
      Cells[1, RowCount-1] := '합     계';
      for i := 8 to 9 do Floats[i, RowCount-1] := ColumnSum(i, 1, RowCount-2);
      FloatingFooter.Invalidate();
    end;
    Row := 1;
  end;
end;

procedure TBM210_4.FormActivate(Sender: TObject);
begin
  dtpBuyDate.Date := Now();
  InitDataFetch(edtBranchCode.Text, FormatDateTime('yyyymmdd', dtpBuyDate.Date));
  grdDetail1.SetFocus;
end;

procedure TBM210_4.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdDetail1.HideColumns(9, 11);
  with grdDetail1 do begin
    for i := 0 to 2 do MergeCells(i, 0, 1, 2);
    MergeCells(3, 0, 2, 1);
    Cells[3, 1] := '수량';
    Cells[4, 1] := '금액';
    MergeCells(5, 0, 2, 1);
    Cells[5, 1] := '수량';
    Cells[6, 1] := '금액';
    MergeCells(7, 0, 2, 1);
    Cells[7, 1] := '수량';
    Cells[8, 1] := '금액';
  end;
end;

procedure TBM210_4.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then hAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 2]) then hAlign := taCenter;
  if (ARow > 1) and (ACol in [3..8]) then hAlign := taRightJustify;
end;

procedure TBM210_4.grdDetail1RowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
begin
  DetailDataFetch(edtBranchCode.Text, grdDetail1.Cells[10, NewRow]);
end;

procedure TBM210_4.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 4]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5..10]) then HAlign := taRightJustify;
end;

procedure TBM210_4.InitDataFetch(xBranchCode, xBuyDate: string);
var
  i : integer;
begin
  Screen.Cursor := crsqlwait;

  SQLText := 'select b.buy_no, b.chit_date, z.name, b.bizcode, '
           + '  commit_tea, commit_tmoney, cashbuy_tea, cashbuy_tmoney '
           + ' from buy b, biz z '
           + ' where b.branchcode = ''' + xBranchCode + ''' '
           + '   and b.bizcode = z.bizcode '
           + '   and b.reg_date = ''' + xBuyDate + ''' '
           + ' order by b.buy_no, chit_date ';
  with dm1.OraQuery6, grdDetail1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      screen.Cursor := crdefault;
      ClearRect(0, 2, 15, RowCount-1);
      RowCount := 3;
      Application.MessageBox('자료가 없습니다.', ddinformation, mb_ok);
      Exit;
    end;
    ClearRect(0, 2, 15, RecordCount-1);
    RowCount := RecordCount + 2;
    BeginUpdate();
    for i := 0 to RecordCount-1 do begin
      Cells[0, i+2] := copy(fieldbyname('buy_no').asstring,1,8) + '-'
                     + copy(fieldbyname('buy_no').asstring,9,4);
      Cells[1, i+2] := fieldbyname('name').asstring;
      Cells[2, i+2] := fieldbyname('chit_date').asstring;
      Floats[3,i+2] := fieldbyname('commit_tea').AsCurrency;
      Floats[4,i+2] := fieldbyname('commit_tmoney').AsCurrency;
      Floats[5,i+2] := fieldbyname('cashbuy_tea').AsCurrency;
      Floats[6,i+2] := fieldbyname('cashbuy_tmoney').AsCurrency;
      Floats[7,i+2] := Floats[3, i+2] + Floats[5, i+2];
      Floats[8,i+2] := Floats[4, i+2] + Floats[6, i+2];

      Cells[9, i+2] := fieldbyname('bizcode').asstring;
      Cells[10,i+2] := fieldbyname('buy_no').asstring;
      Next;
    end;
    EndUpdate;
    Row := 2;
    DetailDataFetch(edtBranchCode.Text, grdDetail1.cells[10, grdDetail1.Row]);
    SetFocus;
  end;
  screen.Cursor := crdefault;
end;

end.
