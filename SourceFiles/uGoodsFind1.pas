unit uGoodsFind1;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, LMDControl, Data.DB,
  LMDCustomControl, LMDCustomPanel, LMDCustomBevelPanel, LMDSimplePanel,
  Vcl.Grids, AdvObj, BaseGrid, AdvGrid, LMDCustomStatusBar, LMDStatusBar;

type
  TGoodsFind1 = class(TForm)
    Label5: TLabel;
    Label23: TLabel;
    LMDSimplePanel1: TLMDSimplePanel;
    Label1: TLabel;
    LMDSimplePanel2: TLMDSimplePanel;
    edtFindText: TEdit;
    btnFind: TButton;
    btnCancel: TButton;
    LMDSimplePanel3: TLMDSimplePanel;
    grdDisplay: TAdvStringGrid;
    LMDStatusBar1: TLMDStatusBar;
    Label34: TLabel;
    procedure btnFindClick(Sender: TObject);
    procedure grdDisplayButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdDisplayGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindTextKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure grdDisplayKeyPress(Sender: TObject; var Key: Char);
    procedure grdDisplayDblClickCell(Sender: TObject; ARow, ACol: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    txtSelectCode, txtSelectName : string;
  end;

var
  GoodsFind1: TGoodsFind1;
  SQLText : string;

implementation

{$R *.dfm}

uses GUnit_3, uMainForm, uDataUnit;

procedure TGoodsFind1.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  try
    SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, g.writer, g.price '
             + 'from goods g, pub p '
             + 'where g.pubcode = p.pubcode '
             + '  and g.name like ''%' + edtFindText.Text + '%'' '
             + 'order by goodsname, pubname, g.writer, g.price desc ';
    with dm1.OraQuery2, grdDisplay do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      GridClear(grdDisplay);
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := FieldByName('goodscode').AsString;
          Cells[1, i] := FieldByName('barcode').AsString;
          Cells[2, i] := FieldByName('goodsname').AsString;
          Cells[3, i] := FieldByName('pubname').AsString;
          Cells[4, i] := FieldByName('writer').AsString;
          Floats[5,i] := FieldByName('price').AsCurrency;
          AddButton(6, i, 32, 19, '¼±ÅÃ', haCenter, vaCenter);
          Next;
        end;
        EndUpdate;
      end else begin
        RowCount := 2;
      end;
    end;
  finally

  end;
  grdDisplay.SetFocus;
end;

procedure TGoodsFind1.edtFindTextKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TGoodsFind1.FormShow(Sender: TObject);
begin
  edtFindText.Text := txtSelectName;
  if Length(Trim(edtFindText.Text)) = 0 then begin
    edtFindText.SetFocus;
  end else begin
    btnFind.OnClick(Self);
  end;
end;

procedure TGoodsFind1.grdDisplayButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 6) then begin
    txtSelectCode := grdDisplay.Cells[0, ARow];
    txtSelectName := grdDisplay.Cells[2, ARow];
    ModalResult := mrOk;
  end;
end;

procedure TGoodsFind1.grdDisplayDblClickCell(Sender: TObject; ARow,
  ACol: Integer);
begin
  txtSelectCode := grdDisplay.Cells[0, grdDisplay.Row];
  txtSelectName := grdDisplay.Cells[2, grdDisplay.Row];
  ModalResult := mrOk;
end;

procedure TGoodsFind1.grdDisplayGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 6]) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 5) then HAlign := taRightJustify;
end;

procedure TGoodsFind1.grdDisplayKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    grdDisplay.OnDblClickCell(Sender, grdDisplay.Row, grdDisplay.Col);
  end;
end;

end.

