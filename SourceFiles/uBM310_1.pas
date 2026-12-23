unit uBM310_1;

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
  TBM310_1 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnReturnSelect: TLMDButton;
    Label34: TLabel;
    edtFindBizName: TEdit;
    edtFindBizCode: TEdit;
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
    PublicReturnBizCode, PublicReturnBizName : string;
  end;

var
  BM310_1: TBM310_1;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM310_1.btnReturnCancelClick(Sender: TObject);
begin
  Close
end;

procedure TBM310_1.btnReturnSelectClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TBM310_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM310_1.FormCreate(Sender: TObject);
begin
//
end;

procedure TBM310_1.FormShow(Sender: TObject);
var
  i : integer;
begin
  edtFindBizName.Text := PublicReturnBizName;
  edtFindBizCode.Text := PublicReturnBizCode;
  Application.ProcessMessages;

  Screen.Cursor := crSQLWait;

  GridClear(grdFind);
  SQLText := 'select return_no, reg_date, (commit_ea+sellout_ea+cashbuy_ea) as return_ea, '
            + '  (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as return_money '
            + 'from return '
            + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
            + '  and bizcode = ''' + edtFindBizCode.Text + ''' '
            + '  and return_flag = ''1'' '
            + '  and decision_flag = ''0'' '
            + 'order by return_no desc ';
  with grdFind, dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+1;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      SQLText := 'select rd.goods_index, g.name as goodsname '
               + 'from returnde rd, goods g '
               + 'where rd.branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and rd.return_no = ''' + FieldByName('return_no').AsString + ''' '
               + '  and rd.goodscode = g.goodscode '
               + 'order by rd.goods_index ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('return_no').AsString;
      Cells[2, i] := Copy(FieldByName('reg_date').AsString, 1, 4) + '-'
                   + Copy(FieldByName('reg_date').AsString, 5, 2) + '-'
                   + Copy(FieldByName('reg_date').AsString, 7, 2);
      Cells[3, i] := dm1.OraQuery5.FieldByName('goodsname').AsString;
      Floats[4,i] := FieldByName('return_ea').AsCurrency;
      Floats[5,i] := FieldByName('return_money').AsCurrency;
      Next;
    end;
    EndUpdate;
    Application.ProcessMessages;
    Row := 1;
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM310_1.grdDetailHistoryGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..7]) then HAlign := taCenter;
end;

procedure TBM310_1.grdFindDblClick(Sender: TObject);
begin
  btnReturnSelect.OnClick(Self);
end;

procedure TBM310_1.grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 2]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 5]) then HAlign := taRightJustify;
end;

procedure TBM310_1.grdFindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnReturnSelect.OnClick(Self);
  end;
end;

end.
