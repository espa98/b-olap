unit uBM340_1;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass,
  CurrEdit;

type
  TBM340_1 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnReturnSelect: TLMDButton;
    Label34: TLabel;
    edtFindGoodsName: TEdit;
    edtFindGoodsCode: TEdit;
    FindPanel: TLMDSimplePanel;
    Label3: TLabel;
    Label54: TLabel;
    grdFind: TAdvStringGrid;
    btnReturnCancel: TLMDButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdDetailHistoryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormShow(Sender: TObject);
    procedure grdFindDblClick(Sender: TObject);
    procedure grdFindKeyPress(Sender: TObject; var Key: Char);
    procedure btnReturnSelectClick(Sender: TObject);
    procedure btnReturnCancelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    PublicReturnGoodsCode, PublicReturnGoodsName : string;
  end;

var
  BM340_1: TBM340_1;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM340_1.btnReturnCancelClick(Sender: TObject);
begin
  Close
end;

procedure TBM340_1.btnReturnSelectClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TBM340_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM340_1.FormCreate(Sender: TObject);
begin
//
end;

procedure TBM340_1.FormShow(Sender: TObject);
var
  i : integer;
begin
  edtFindGoodsName.Text := PublicReturnGoodsName;
  edtFindGoodsCode.Text := PublicReturnGoodsCode;
  Application.ProcessMessages;

  Screen.Cursor := crSQLWait;

  GridClear(grdFind);
  SQLText := 'select g.name as goodsname, p.name as pubname, g.price, s.buydiv_flag, s.buy_rate, s.bizcode, '
           + '  decode(s.buydiv_flag, ''1'', s.commit_ea, ''2'', s.sellout_ea, s.cashbuy_ea) as stock_ea '
           + 'from stock s, goods g, pub p '
           + 'where s.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and s.goodscode = ''' + PublicReturnGoodsCode + ''' '
           + '  and s.goodscode = g.goodscode '
           + '  and g.pubcode = p.pubcode '
           + 'order by goodsname, pubname, s.buydiv_flag, s.buy_rate ';
  with grdFind, dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+1;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Case FieldByName('buydiv_flag').AsInteger of
        1 : Cells[3, i] := '위탁';
        2 : Cells[3, i] := '매절';
        3 : Cells[3, i] := '현매';
      end;
      Floats[4, i] := FieldByName('buy_rate').AsInteger;
      Floats[5, i] := FieldByName('stock_ea').Ascurrency;
      Cells[10, i] := PublicReturnGoodsCode;
      Cells[11, i] := FieldByName('buy_rate').AsString;
      Cells[12, i] := FieldByName('buydiv_flag').AsString;
      Floats[15,i] := FieldByName('price').AsInteger;
      Floats[16,i] := FieldByName('price').AsInteger * FieldByName('buy_rate').AsInteger * 0.01;
      Cells[17, i] := FieldByName('bizcode').AsString;
      Next;
    end;
    EndUpdate;
    Application.ProcessMessages;
    Row := 1;
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM340_1.grdDetailHistoryGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..7]) then HAlign := taCenter;
end;

procedure TBM340_1.grdFindDblClick(Sender: TObject);
begin
  btnReturnSelect.OnClick(Self);
end;

procedure TBM340_1.grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3, 4]) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 5) then HAlign := taRightJustify;
end;

procedure TBM340_1.grdFindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnReturnSelect.OnClick(Self);
  end;
end;

end.
