unit uMemberFind1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, LMDControl, Data.DB,
  LMDCustomControl, LMDCustomPanel, LMDCustomBevelPanel, LMDSimplePanel,
  Vcl.Grids, AdvObj, BaseGrid, AdvGrid, LMDCustomStatusBar, LMDStatusBar;

type
  TMemberFind1 = class(TForm)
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
    Label6: TLabel;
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
  MemberFind1: TMemberFind1;
  SQLText : string;

implementation

{$R *.dfm}

uses GUnit_3, uMainForm, uDataUnit;

procedure TMemberFind1.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  try
    SQLText := 'select * '
             + 'from membermanage '
             + 'where name like ''%' + edtFindText.Text + '%'' '
             + 'order by name, mem_no ';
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
          Cells[0, i] := FieldByName('mem_no').AsString;
          Cells[1, i] := FieldByName('name').AsString;
          Cells[2, i] := FieldByName('tel').AsString;
          Cells[3, i] := FieldByName('hp').AsString;
          Cells[4, i] := Copy(FieldByName('birth').AsString, 1, 4) + '-'
                       + Copy(FieldByName('birth').AsString, 5, 2) + '-'
                       + Copy(FieldByName('birth').AsString, 7, 2);
          AddButton(5, i, 32, 19, '¼±ÅÃ', haCenter, vaCenter);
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

procedure TMemberFind1.edtFindTextKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TMemberFind1.FormShow(Sender: TObject);
begin
  edtFindText.Text := txtSelectName;
  btnFind.OnClick(Self);
end;

procedure TMemberFind1.grdDisplayButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 5) then begin
    txtSelectCode := grdDisplay.Cells[0, ARow];
    txtSelectName := grdDisplay.Cells[1, ARow];
    ModalResult := mrOk;
  end;
end;

procedure TMemberFind1.grdDisplayDblClickCell(Sender: TObject; ARow,
  ACol: Integer);
begin
  txtSelectCode := grdDisplay.Cells[0, grdDisplay.Row];
  txtSelectName := grdDisplay.Cells[1, grdDisplay.Row];
  ModalResult := mrOk;
end;

procedure TMemberFind1.grdDisplayGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 4, 5]) then HAlign := taCenter;
end;

procedure TMemberFind1.grdDisplayKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    grdDisplay.OnDblClickCell(Sender, grdDisplay.Row, grdDisplay.Col);
  end;
end;

end.

