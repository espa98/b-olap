unit uBizFind1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, LMDControl, Data.DB,
  LMDCustomControl, LMDCustomPanel, LMDCustomBevelPanel, LMDSimplePanel,
  Vcl.Grids, AdvObj, BaseGrid, AdvGrid, LMDCustomStatusBar, LMDStatusBar;

type
  TBizFind1 = class(TForm)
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
  BizFind1: TBizFind1;
  SQLText : string;

implementation

{$R *.dfm}

uses GUnit_3, uMainForm, uDataUnit;

procedure TBizFind1.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  try
    SQLText := 'select b.bizcode, b.name, bd.manager, bd.tel1, bd.tel2, bd.fax '
             + 'from biz b, '
             + '  (select bizcode, manager, tel1, tel2, fax '
             + '   from bizde '
             + '   where branchcode = ''' + MainForm.UserBranchCode + ''') bd '
             + 'where b.bizcode = bd.bizcode(+) '
             + '  and b.biz_div in (''1'',''3'') '
             + '  and b.name like ''%' + edtFindText.Text + '%'' '
             + 'order by b.name ';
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
          Cells[0, i] := FieldByName('bizcode').AsString;
          Cells[1, i] := FieldByName('name').AsString;
          Cells[2, i] := FieldByName('tel1').AsString;
          Cells[3, i] := FieldByName('tel2').AsString;
          Cells[4, i] := FieldByName('fax').AsString;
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

procedure TBizFind1.edtFindTextKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBizFind1.FormShow(Sender: TObject);
begin
  edtFindText.Text := txtSelectName;
  btnFind.OnClick(Self);
end;

procedure TBizFind1.grdDisplayButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 5) then begin
    txtSelectCode := grdDisplay.Cells[0, ARow];
    txtSelectName := grdDisplay.Cells[1, ARow];
    ModalResult := mrOk;
  end;
end;

procedure TBizFind1.grdDisplayDblClickCell(Sender: TObject; ARow,
  ACol: Integer);
begin
  txtSelectCode := grdDisplay.Cells[0, grdDisplay.Row];
  txtSelectName := grdDisplay.Cells[1, grdDisplay.Row];
  ModalResult := mrOk;
end;

procedure TBizFind1.grdDisplayGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 5]) then HAlign := taCenter;
end;

procedure TBizFind1.grdDisplayKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    grdDisplay.OnDblClickCell(Sender, grdDisplay.Row, grdDisplay.Col);
  end;
end;

end.

