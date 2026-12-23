unit uPubFind1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, LMDControl, Data.DB,
  LMDCustomControl, LMDCustomPanel, LMDCustomBevelPanel, LMDSimplePanel,
  Vcl.Grids, AdvObj, BaseGrid, AdvGrid, LMDCustomStatusBar, LMDStatusBar,
  LMDCustomButton, LMDButton;

type
  TPubFind1 = class(TForm)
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
    btnPubManage: TLMDButton;
    Label34: TLabel;
    procedure btnFindClick(Sender: TObject);
    procedure grdDisplayButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdDisplayGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindTextKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure grdDisplayKeyPress(Sender: TObject; var Key: Char);
    procedure grdDisplayDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnPubManageClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    txtSelectCode, txtSelectName : string;
    txtSelectBizCode, txtSelectBizName : string;
    txtReturnName : string;
  end;

var
  PubFind1: TPubFind1;
  SQLText : string;

implementation

{$R *.dfm}

uses GUnit_3, uMainForm, uDataUnit, uBM131;

procedure TPubFind1.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  try
    SQLText := 'select p.pubcode, p.name as pubname, p.tel1, '
             + '  nvl(mb.bizcode,'''') as bizcode, nvl(mb.bizname,'''') as bizname '
             + 'from pub p, '
             + ' (select mb.pubcode, mb.bizcode, b.name as bizname '
             + '  from main_biz mb, biz b '
             + '  where mb.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    and mb.bizcode = b.bizcode) mb '
             + 'where p.pubcode = mb.pubcode(+) '
             + '  and p.name like ''%' + edtFindText.Text + '%'' '
             + 'order by pubname ';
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
          Cells[0, i] := FieldByName('pubcode').AsString;
          Cells[1, i] := FieldByName('pubname').AsString;
          Cells[2, i] := FieldByName('tel1').AsString;
          Cells[3, i] := FieldByName('bizname').AsString;
          AddButton(4, i, 32, 19, '선택', haCenter, vaCenter);
          Cells[5, i] := FieldByName('bizcode').AsString;
          Next;
        end;
        EndUpdate;
      end else begin
        Application.MessageBox('조회하신 출판사가 존재하지 않습니다', '확인', MB_OK);
        RowCount := 2;
      end;
    end;
  finally
    if Self.Visible then grdDisplay.SetFocus;
  end;
end;

procedure TPubFind1.btnPubManageClick(Sender: TObject);
begin
  BM131 := TBM131.Create(self);
  try
    BM131.FormStyle := fsNormal;
    BM131.Visible := False;
    BM131.ShowModal;
  finally
    txtReturnName := BM131.edtFindText.Text;
    BM131.free;
    edtFindText.Text := txtReturnName;
    btnFind.OnClick(Self);
  end;
end;

procedure TPubFind1.edtFindTextKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TPubFind1.FormShow(Sender: TObject);
begin
  edtFindText.Text := txtSelectName;
  if Length(Trim(edtFindText.Text)) = 0 then begin
    edtFindText.SetFocus;
  end else begin
    btnFind.OnClick(Self);
  end;
end;

procedure TPubFind1.grdDisplayButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 4) then begin
    txtSelectCode := grdDisplay.Cells[0, ARow];
    txtSelectName := grdDisplay.Cells[1, ARow];
    txtSelectBizCode := grdDisplay.Cells[5, ARow];
    txtSelectBizName := grdDisplay.Cells[3, ARow];
    ModalResult := mrOk;
  end;
end;

procedure TPubFind1.grdDisplayDblClickCell(Sender: TObject; ARow,
  ACol: Integer);
begin
  txtSelectCode := grdDisplay.Cells[0, grdDisplay.Row];
  txtSelectName := grdDisplay.Cells[1, grdDisplay.Row];
  txtSelectBizCode := grdDisplay.Cells[5, grdDisplay.Row];
  txtSelectBizName := grdDisplay.Cells[3, grdDisplay.Row];
  ModalResult := mrOk;
end;

procedure TPubFind1.grdDisplayGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 4]) then HAlign := taCenter;
end;

procedure TPubFind1.grdDisplayKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    grdDisplay.OnDblClickCell(Sender, grdDisplay.Row, grdDisplay.Col);
  end;
end;

end.
