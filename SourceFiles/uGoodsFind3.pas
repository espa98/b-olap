unit uGoodsFind3;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, LMDControl, Data.DB,
  LMDCustomControl, LMDCustomPanel, LMDCustomBevelPanel, LMDSimplePanel,
  Vcl.Grids, AdvObj, BaseGrid, AdvGrid, LMDCustomStatusBar, LMDStatusBar;

type
  TGoodsFind3 = class(TForm)
    Label5: TLabel;
    Label23: TLabel;
    LMDSimplePanel1: TLMDSimplePanel;
    Label1: TLabel;
    LMDSimplePanel2: TLMDSimplePanel;
    edtFindNameText: TEdit;
    btnFind: TButton;
    btnCancel: TButton;
    LMDSimplePanel3: TLMDSimplePanel;
    grdDisplay: TAdvStringGrid;
    LMDStatusBar1: TLMDStatusBar;
    edtFindCodeText: TEdit;
    Label34: TLabel;
    Label4: TLabel;
    procedure btnFindClick(Sender: TObject);
    procedure grdDisplayButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdDisplayGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindNameTextKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure grdDisplayKeyPress(Sender: TObject; var Key: Char);
    procedure grdDisplayDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure edtFindCodeTextEnter(Sender: TObject);
    procedure edtFindCodeTextKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    procedure WMSCANCODE(var message: TMessage); message WM_SCANCODE;
  public
    { Public declarations }
    txtSelectCode, txtSelectName : string;
  end;

var
  GoodsFind3: TGoodsFind3;
  SQLText : string;

implementation

{$R *.dfm}

uses GUnit_3, uMainForm, uDataUnit;

procedure TGoodsFind3.btnFindClick(Sender: TObject);
var
  i : integer;
  xSearchCode : string;
  CodeFlag : TCodeFlag;
begin
  if (Length(Trim(edtFindNameText.Text)) = 0) and (Length(Trim(edtFindCodeText.Text)) = 0) then Exit;

  GridClear(grdDisplay);
  try

    SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.pubcode, p.name as pubname, g.writer, g.price '
             + 'from goods g, pub p '
             + 'where g.pubcode = p.pubcode ';
    if Length(Trim(edtFindCodeText.Text)) <> 0 then begin
      xSearchCode := Code_Divergence(edtFindCodeText.Text, CodeFlag);
      case CodeFlag of
        cd_ERROR : begin
                     Application.MessageBox('상품코드를 정확히 입력해야 합니다.', '확인', MB_OK);
                     edtFindCodeText.SetFocus;
                     Exit;
                   end;
        cd_INBOOK : SQLText := SQLText + 'and g.goodscode = ''' + xSearchCode + ''' ';
        cd_MBOOKS : SQLText := SQLText + 'and g.barcode = ''' + xSearchCode + ''' ';
        cd_NAME   : begin
                      SQLText := SQLText + 'and g.name like ''' + StringReplace(edtFindNameText.Text,'''','''''',[rfReplaceAll]) + '%'' ';
                    end;
        else        SQLText := SQLText + '  and barcode = ''' + xSearchCode + ''' ';
      end;
    end else begin
      SQLText := SQLText + 'and g.name like ''' + StringReplace(edtFindNameText.Text,'''','''''',[rfReplaceAll]) + '%'' ';
    end;
    SQLText := SQLText
             + 'order by goodsname, pubname, g.writer, g.price desc ';
    with dm1.OraQuery2, grdDisplay do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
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
          AddButton(6, i, 32, 19, '선택', haCenter, vaCenter);
          Cells[7, i] := FieldByName('pubcode').AsString;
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

procedure TGoodsFind3.edtFindCodeTextEnter(Sender: TObject);
begin
  edtFindCodeText.Clear;
end;

procedure TGoodsFind3.edtFindCodeTextKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Length(Trim(edtFindCodeText.Text)) = 0 then begin
      SelectNext(Sender as TWinControl, True, True);
    end else begin
      btnFind.OnClick(Self);
    end;
  end;
end;

procedure TGoodsFind3.edtFindNameTextKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TGoodsFind3.FormShow(Sender: TObject);
begin
  edtFindCodeText.Text := txtSelectCode;
  edtFindNameText.Text := txtSelectName;
  if (Length(Trim(edtFindNameText.Text)) = 0) and (Length(Trim(edtFindCodeText.Text)) = 0) then begin
    edtFindNameText.SetFocus;
  end else begin
    btnFind.OnClick(Self);
  end;
end;

procedure TGoodsFind3.grdDisplayButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  if (ARow > 0) and (ACol = 6) then begin
    txtSelectCode := grdDisplay.Cells[0, ARow];
    txtSelectName := grdDisplay.Cells[2, ARow];
    ModalResult := mrOk;
  end;
end;

procedure TGoodsFind3.grdDisplayDblClickCell(Sender: TObject; ARow,
  ACol: Integer);
begin
  txtSelectCode := grdDisplay.Cells[0, grdDisplay.Row];
  txtSelectName := grdDisplay.Cells[2, grdDisplay.Row];
  ModalResult := mrOk;
end;

procedure TGoodsFind3.grdDisplayGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 6]) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 5) then HAlign := taRightJustify;
end;

procedure TGoodsFind3.grdDisplayKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    grdDisplay.OnDblClickCell(Sender, grdDisplay.Row, grdDisplay.Col);
  end;
end;

procedure TGoodsFind3.WMSCANCODE(var message: TMessage);
begin
  edtFindCodeText.Clear;
  edtFindCodeText.Text := PString(Message.WParam)^;
  DisposeStr(PAnsiString(Message.WParam));
  if Length(edtFindCodeText.Text) > 13 then begin
    if Length(edtFindCodeText.Text) = 14 then begin
      edtFindCodeText.Text := copy(edtFindCodeText.Text,2,12);
    end else begin
      edtFindCodeText.Text := copy(edtFindCodeText.Text,1,13);
    end;
  end;
  btnFind.OnClick(Self);
end;

end.

