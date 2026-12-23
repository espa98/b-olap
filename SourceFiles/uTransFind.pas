unit uTransFind;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, LMDControl, Data.DB,
  LMDCustomControl, LMDCustomPanel, LMDCustomBevelPanel, LMDSimplePanel,
  Vcl.Grids, AdvObj, BaseGrid, AdvGrid, LMDCustomStatusBar, LMDStatusBar;

type
  TTransFind = class(TForm)
    Label5: TLabel;
    Label23: TLabel;
    LMDSimplePanel1: TLMDSimplePanel;
    Label1: TLabel;
    LMDSimplePanel2: TLMDSimplePanel;
    Label2: TLabel;
    edtFindText: TEdit;
    btnFind: TButton;
    btnCancel: TButton;
    LMDSimplePanel3: TLMDSimplePanel;
    grdTrans: TAdvStringGrid;
    LMDStatusBar1: TLMDStatusBar;
    procedure btnFindClick(Sender: TObject);
    procedure grdTransButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdTransGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindTextKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure grdTransDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdTransKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
    txtTransCode, txtTransName : string;
  end;

var
  TransFind: TTransFind;
  SQLText : string;

implementation

{$R *.dfm}

uses GUnit_3, uDataUnit;

procedure TTransFind.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  try
    SQLText := 'select * from trans '
             + 'where name like ''' + edtFindText.Text + '%'' '
             + 'order by name ';
    with dm1.OraQuery2, grdTrans do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      GridClear(grdTrans);
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := FieldByName('transcode').AsString;
          Cells[1, i] := FieldByName('name').AsString;
          Cells[2, i] := FieldByName('tel').AsString;
          AddButton(3, i, 32, 19, '¼±ÅÃ', haCenter, vaCenter);
          Next;
        end;
        EndUpdate;
      end else begin
        RowCount := 2;
      end;
    end;
  finally
    dm1.OraQuery2.Params.Clear;
    dm1.OraQuery2.Active := False;
  end;
  grdTrans.SetFocus;
end;

procedure TTransFind.edtFindTextKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TTransFind.FormShow(Sender: TObject);
begin
  edtFindText.Text := txtTransName;
  btnFind.OnClick(Self);
end;

procedure TTransFind.grdTransButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 3) then begin
    txtTransCode := grdTrans.Cells[0, ARow];
    txtTransName := grdTrans.Cells[1, ARow];
    ModalResult := mrOk;
  end;
end;

procedure TTransFind.grdTransDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  txtTransCode := grdTrans.Cells[0, ARow];
  txtTransName := grdTrans.Cells[1, ARow];
  ModalResult := mrOk;
end;

procedure TTransFind.grdTransGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 3]) then HAlign := taCenter;
end;

procedure TTransFind.grdTransKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    grdTrans.OnDblClickCell(Sender, grdTrans.Row, grdTrans.Col);
  end;
end;

end.
