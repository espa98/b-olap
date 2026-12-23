unit uBM210_3;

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
  TBM210_3 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    Label26: TLabel;
    Label1: TLabel;
    Label6: TLabel;
    edtBizCode: TEdit;
    edtBizName: TEdit;
    LMDSimplePanel2: TLMDSimplePanel;
    Panel1: TPanel;
    StatusBar1: TStatusBar;
    grdBuyList: TAdvStringGrid;
    btnClose: TLMDButton;
    btnSelect: TLMDButton;
    edtRegDate: TEdit;
    edtBranchCode: TEdit;
    Label2: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormActivate(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnSelectClick(Sender: TObject);
    procedure grdBuyListDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdBuyListKeyPress(Sender: TObject; var Key: Char);
    procedure grdBuyListGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
  private
    { Private declarations }
    procedure InitDataFetch(BranchCode, BizCode, RegDate: string);
  public
    { Public declarations }
  end;

var
  BM210_3: TBM210_3;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, uDataUnit;

procedure TBM210_3.btnCloseClick(Sender: TObject);
begin
  Close
end;

procedure TBM210_3.btnSelectClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TBM210_3.FormActivate(Sender: TObject);
begin
  InitDataFetch(edtBranchCode.Text, edtBizCode.Text, edtRegDate.Text);
  grdBuyList.SetFocus;
end;

procedure TBM210_3.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM210_3.grdBuyListDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnSelect.OnClick(Self);
end;

procedure TBM210_3.grdBuyListGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol in [0..2]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 5]) then HAlign := taRightJustify;
end;

procedure TBM210_3.grdBuyListKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnSelect.OnClick(Self);
  end;
end;

procedure TBM210_3.InitDataFetch(BranchCode, BizCode, RegDate: string);
var
  i : integer;
begin
  GridClear(grdBuyList);
  grdBuyList.RowCount := 2;

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select buy_no, reg_date, chit_date, '
             + '  (commit_tea+sellout_tea+cashbuy_tea) buy_ea, '
             + '  (commit_tmoney+sellout_tmoney+cashbuy_tmoney) buy_money '
             + 'from buy '
             + 'where branchcode = ''' + BranchCode + ''' '
             + '  and bizcode = ''' + BizCode + ''' '
             + '  and reg_date = ''' + RegDate + ''' '
             + 'order by buy_no ';
    with dm1.OraQuery5, grdBuyList do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Screen.Cursor := crDefault;
        Exit;
      end;
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        SQLText := 'select bd.goods_index, g.name as goodsname '
                 + 'from buyde bd, goods g '
                 + 'where bd.branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and bd.buy_no = ''' + FieldByName('buy_no').asstring + ''' '
                 + '  and bd.goodscode = g.goodscode '
                 + '  and RowNum = 1 '
                 + 'order by bd.goods_index ';
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        Cells[0, i] := FieldByName('buy_no').asstring;
        Cells[1, i] := FieldByName('reg_date').asstring;
        Cells[2, i] := FieldByName('chit_date').asstring;
        Cells[3, i] := dm1.OraQuery6.FieldByName('goodsname').asstring;
        Floats[4,i] := FieldByName('buy_ea').ascurrency;
        Floats[5,i] := FieldByName('buy_money').ascurrency;
        Next;
      end;
      EndUpdate;
      Row := RowCount-1;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
