unit uBM174;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox;

type
  TBM174 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnRegist: TLMDButton;
    btnClose: TLMDButton;
    Label1: TLabel;
    grdUnion: TAdvStringGrid;
    Label2: TLabel;
    Label33: TLabel;
    edtFindPubName: TEdit;
    Label52: TLabel;
    edtFindGoodsName: TEdit;
    btnFind: TLMDButton;
    Label54: TLabel;
    btnUnionAppend: TLMDButton;
    btnUnionRemove: TLMDButton;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    Label4: TLabel;
    Label6: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainKeyPress(Sender: TObject; var Key: Char);
    procedure grdUnionGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnUnionRemoveClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure btnUnionAppendClick(Sender: TObject);
    procedure grdUnionButtonClick(Sender: TObject; ACol, ARow: Integer);
  private
    { Private declarations }
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM174: TBM174;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM174.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM174.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  if (Length(Trim(edtFindPubName.Text)) = 0) and (Length(Trim(edtFindGoodsName.Text)) = 0) then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindPubName.SetFocus();
    Exit;
  end;

  GridClear(grdMain);
  try
    Screen.Cursor := crSQLWait;
    SQLText := 'select g.name as goodsname, g.goodscode, g.barcode, p.name as pubname, '
             + '  g.writer, g.price '
             + 'from goods g, pub p, '
             + '  (select distinct goodscode from stock where branchcode = ''' + MainForm.UserBranchCode + ''') s '
             + 'where g.pubcode = p.pubcode '
             + '  and g.goodscode = s.goodscode ';
    if Length(Trim(edtFindPubName.Text)) <> 0  then begin
      SQLText := SQLText
             + '  and p.name like ''%' + edtFindPubName.Text + '%'' ';
    end;
    if Length(Trim(edtFindGoodsName.Text)) <> 0 then begin
      SQLText := SQLText
             + '  and g.name like ''%' + edtFindGoodsName.Text + '%'' ';
    end;
    SQLText := SQLText + 'order by goodsname, pubname';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      First;
      if RecordCount = 0 then begin
        RowCount := 2;
        Application.MessageBox('검색조건에 맞는 도서가 없습니다.','확인',mb_ok);
        edtFindPubName.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount+1;
      end;
      for i := 1 to RecordCount do begin
        Cells[0, i] := inttostr(i);
        Cells[1, i] := FieldbyName('goodscode').AsString;
        Cells[2, i] := FieldbyName('barcode').AsString;
        Cells[3, i] := FieldbyName('goodsname').AsString;
        Cells[4, i] := FieldbyName('pubname').AsString;
        Cells[5, i] := FieldbyName('writer').AsString;
        Floats[6,i] := FieldbyName('price').AsCurrency;
        Next;
      end;
    end;
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM174.btnUnionAppendClick(Sender: TObject);
var
  i : integer;
begin
  with grdMain  do begin
    if Length(Cells[0, 1]) = 0 then Exit;

    for i := 1 to grdUnion.RowCount-1 do begin
      if grdUnion.Cells[1, i] = Cells[1, Row] then begin
        Application.MessageBox('선택 상품이 중복되었습니다.', '확인', MB_OK);
        grdMain.SetFocus;
        Exit;
      end;
    end;

    if (grdUnion.RowCount = 2) and (grdUnion.Cells[0, 1] = '') then begin
    end else begin
      grdUnion.RowCount := grdUnion.RowCount+1;
    end;

    grdUnion.BeginUpdate;
    grdUnion.Cells[0, grdUnion.RowCount-1] := IntToStr(grdUnion.RowCount-1);
    grdUnion.Cells[1, grdUnion.RowCount-1] := Cells[1, Row];
    grdUnion.Cells[2, grdUnion.RowCount-1] := Cells[2, Row];
    grdUnion.Cells[3, grdUnion.RowCount-1] := Cells[3, Row];
    grdUnion.Cells[4, grdUnion.RowCount-1] := Cells[4, Row];
    grdUnion.Cells[5, grdUnion.RowCount-1] := Cells[5, Row];
    grdUnion.Floats[6,grdUnion.RowCount-1] := Floats[6,Row];
    grdUnion.AddButton(7, grdUnion.RowCount-1, 30, 19, '삭제', haCenter, vaCenter);
    grdUnion.EndUpdate;
    grdUnion.Row := grdUnion.RowCount-1;
  end;

  grdMain.SetFocus;
end;

procedure TBM174.btnUnionRemoveClick(Sender: TObject);
var
  i : integer;
begin
  with grdUnion do begin
    if Length(Cells[0, Row]) = 0 then begin
      Exit;
    end else begin
      if RowCount = 2 then begin
        GridClear(grdUnion);
        RowCount := 2;
      end else begin
        for i := RowCount-1 downto 1 do begin
          if RowSelect[i] then RemoveRows(i, 1);
        end;
        SelectRows(Row, 1);
      end;
    end;
  end;
  grdUnion.AutoNumberCol(0);
  grdUnion.SetFocus;
end;

procedure TBM174.btnRegistClick(Sender: TObject);
var
  i : integer;
begin
  dm1.OraSession1.StartTransaction;
  try
    with grdUnion do begin
      SQLText := 'delete from event_uniongoods '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      for i := 1 to RowCount-1 do begin
        SQLText := 'insert into event_uniongoods (branchcode, goodscode, '
                 + '  name, price, dc_price, reg_date, emp_no, unionname) '
                 + ' Values ('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + Cells[1, i] + ''', '
                 + ' ''' + StringReplace(Cells[3, i], '''', '''''', [rfReplaceAll]) + ''', '
                 + ' '   + FloatToStr(Floats[6, i]) + ', '
                 + ' '   + FloatToStr(Floats[6, i]) + ', '
                 + ' ''' + FormatDateTime('yyyymmdd',Now()) + ''', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''' + StringReplace(Cells[3, i], '''', '''''', [rfReplaceAll]) + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;

      dm1.OraSession1.Commit;
      Application.MessageBox('대표상품이 등록이 되었습니다','확인',mb_ok);
      gridclear(grdMain);
      edtFindPubName.SetFocus;
    end;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('대표상품 등록에 실패하였습니다','확인',mb_ok);
  end;
end;

procedure TBM174.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM174.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM174.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (btnRegist.Tag = 0) then begin
    CanClose := True;
  end else if btnRegist.Tag = 1 then begin
    Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end;
end;

procedure TBM174.FormCreate(Sender: TObject);
begin
  //
end;

procedure TBM174.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
    VK_F8 : btnRegistClick(Self);
  end;
end;

procedure TBM174.FormShow(Sender: TObject);
var
  i : integer;
begin
  GridClear(grdUnion);
  SQLText := 'select g.name as goodsname, g.goodscode, g.barcode, p.name as pubname, '
             + '  g.writer, g.price '
           + 'from event_uniongoods e, goods g, pub p '
           + 'where e.goodscode = g.goodscode '
           + '  and g.pubcode = p.pubcode '
           + 'order by g.name ';
  with dm1.OraQuery7, grdUnion do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    if RecordCount = 0 then begin
      RowCount := 2;
    end else begin
      RowCount := RecordCount+1;
    end;
    for i := 1 to RecordCount do begin
      Cells[0, i] := inttostr(i);
      Cells[1, i] := FieldbyName('goodscode').AsString;
      Cells[2, i] := FieldbyName('barcode').AsString;
      Cells[3, i] := FieldbyName('goodsname').AsString;
      Cells[4, i] := FieldbyName('pubname').AsString;
      Cells[5, i] := FieldbyName('writer').AsString;
      Floats[6,i] := FieldbyName('price').AsCurrency;
      AddButton(7, i, 30, 19, '삭제', haCenter, vaCenter);
      Next;
    end;
  end;

  edtFindPubName.SetFocus;
end;

procedure TBM174.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnUnionAppend.OnClick(self);
end;

procedure TBM174.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 6) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol in [1, 2, 7]) then HAlign := taCenter;
end;

procedure TBM174.grdMainKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then begin
    btnUnionAppend.OnClick(self);
    Enter_Key(Sender, Key);
  end;
end;

procedure TBM174.grdUnionButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  i : integer;
begin
  grdUnion.Row := ARow;
  if ACol = 7 then begin
    if Application.MessageBox('삭제하시겠습니까?', '확인', MB_YESNO)= IDNO then Exit;

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'delete from event_uniongoods '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and goodscode = ''' + grdUnion.Cells[1, ARow] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('대표상품이 삭제 되었습니다','확인', MB_OK);

      grdUnion.SelectRows(ARow, 1);
      with grdUnion do begin
        if Trim(SelectedText()) <> '' then begin
          ClearRows(ARow, 1);
          if RowCount > 2 then begin
            RemoveSelectedRows;
            AutoNumberCol(0);
          end;
        end;
      end;
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('대표상품 삭제를 실패하였습니다','확인', MB_OK);
    end;
  end;
  grdUnion.AutoNumberCol(0);
  grdUnion.SetFocus;
end;

procedure TBM174.grdUnionGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  if (ACol = 0 ) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..10]) then HAlign := taRightJustify;
end;

procedure TBM174.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
