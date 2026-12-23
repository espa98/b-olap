unit uPostFind;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, LMDControl, Data.DB,
  LMDCustomControl, LMDCustomPanel, LMDCustomBevelPanel, LMDSimplePanel,
  Vcl.Grids, AdvObj, BaseGrid, AdvGrid, LMDCustomStatusBar, LMDStatusBar;

type
  TPostFind = class(TForm)
    Label5: TLabel;
    Label23: TLabel;
    LMDSimplePanel1: TLMDSimplePanel;
    Label1: TLabel;
    LMDSimplePanel2: TLMDSimplePanel;
    Label2: TLabel;
    edtAddr3: TEdit;
    btnFind: TButton;
    btnCancel: TButton;
    LMDSimplePanel3: TLMDSimplePanel;
    grdPost: TAdvStringGrid;
    LMDStatusBar1: TLMDStatusBar;
    procedure edtAddr3Enter(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure grdPostButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdPostGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtAddr3KeyPress(Sender: TObject; var Key: Char);
    procedure grdPostDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdPostKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
    txtPostCode, txtAddress : string;
  end;

var
  PostFind: TPostFind;
  SQLText : string;

implementation

{$R *.dfm}

uses GUnit_3, uDataUnit;

procedure TPostFind.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  try
    SQLText := 'select * from post '
             + 'where addr3 like ''' + edtAddr3.Text + '%'' '
             + 'order by num ';
    with dm1.OraQuery2, grdPost do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      GridClear(grdPost);
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := Copy(FieldByName('post').AsString,1,3) + '-' + Copy(FieldByName('post').AsString,4,3);
          Cells[1, i] := FieldByName('addr1').AsString + ' '
                       + FieldByName('addr2').AsString + ' '
                       + FieldByName('addr3').AsString + ' '
                       + FieldByName('addr4').AsString;
          AddButton(2, i, 32, 19, '¼±ÅÃ', haCenter, vaCenter);
          Next;
        end;
        EndUpdate;
      end else begin
        RowCount := 2;
      end;
    end;
  finally

  end;
  grdPost.SetFocus;
end;

procedure TPostFind.edtAddr3Enter(Sender: TObject);
begin
  edtAddr3.Text := '';
end;

procedure TPostFind.edtAddr3KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TPostFind.grdPostButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 2) then begin
    txtPostCode := grdPost.Cells[0, ARow];
    txtAddress := grdPost.Cells[1, ARow];
    ModalResult := mrOk;
  end;
end;

procedure TPostFind.grdPostDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  txtPostCode := grdPost.Cells[0, grdPost.Row];
  txtAddress := grdPost.Cells[1, grdPost.Row];
  ModalResult := mrOk;
end;

procedure TPostFind.grdPostGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2]) then HAlign := taCenter;
end;

procedure TPostFind.grdPostKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    grdPost.OnDblClickCell(Sender, grdPost.Row, grdPost.Col);
  end;
end;

end.
