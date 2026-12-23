unit uOncateFind3;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, LMDControl, Data.DB,
  LMDCustomControl, LMDCustomPanel, LMDCustomBevelPanel, LMDSimplePanel,
  Vcl.Grids, AdvObj, BaseGrid, AdvGrid, LMDCustomStatusBar, LMDStatusBar;

type
  TOncateFind3 = class(TForm)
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
    grdDisplay: TAdvStringGrid;
    LMDStatusBar1: TLMDStatusBar;
    lblOncate1_Name: TLabel;
    lblOncate2_Name: TLabel;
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
    txtSelectKind, txtSelectCode1, txtSelectCode2, txtSelectCode, txtSelectName : string;
  end;

var
  OncateFind3: TOncateFind3;
  SQLText : string;

implementation

{$R *.dfm}

uses GUnit_3, uMainForm, uDataUnit;

procedure TOncateFind3.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  try
    SQLText := 'select * from onlinecategory3 '
             + 'where book_or_not = ''' + txtSelectKind + ''' '
             + '  and oncate1_code = ''' + txtSelectCode1 + ''' '
             + '  and oncate2_code = ''' + txtSelectCode2 + ''' '
             + '  and oncate3_name like ''%' + edtFindText.Text + '%'' '
             + 'order by oncate1_code, oncate2_code, oncate3_code, oncate3_name ';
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
          Cells[0, i] := FieldByName('oncate3_code').AsString;
          Cells[1, i] := FieldByName('oncate3_name').AsString;
          AddButton(2, i, 32, 19, '¼±ÅÃ', haCenter, vaCenter);
          Next;
        end;
        EndUpdate;
      end else begin
        RowCount := 2;
      end;
    end;
  finally
    if Self.Visible then grdDisplay.SetFocus;
  end;
end;

procedure TOncateFind3.edtFindTextKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TOncateFind3.FormShow(Sender: TObject);
begin
  edtFindText.Text := txtSelectName;
  btnFind.OnClick(Self);
end;

procedure TOncateFind3.grdDisplayButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 2) then begin
    txtSelectCode := grdDisplay.Cells[0, ARow];
    txtSelectName := grdDisplay.Cells[1, ARow];
    ModalResult := mrOk;
  end;
end;

procedure TOncateFind3.grdDisplayDblClickCell(Sender: TObject; ARow,
  ACol: Integer);
begin
  txtSelectCode := grdDisplay.Cells[0, grdDisplay.Row];
  txtSelectName := grdDisplay.Cells[1, grdDisplay.Row];
  ModalResult := mrOk;
end;

procedure TOncateFind3.grdDisplayGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2]) then HAlign := taCenter;
end;

procedure TOncateFind3.grdDisplayKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    grdDisplay.OnDblClickCell(Sender, grdDisplay.Row, grdDisplay.Col);
  end;
end;

end.
