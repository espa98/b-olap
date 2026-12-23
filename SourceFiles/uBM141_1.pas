unit uBM141_1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox;

type
  TBM141_1 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    Label26: TLabel;
    DetailPanel: TPanel;
    Label1: TLabel;
    Label6: TLabel;
    edtCode1: TEdit;
    edtName1: TEdit;
    grdDetail: TAdvStringGrid;
    edtCode2: TEdit;
    edtName2: TEdit;
    Label2: TLabel;
    StatusBar1: TStatusBar;
    PopupMenu1: TPopupMenu;
    mnuSelectTrue: TMenuItem;
    mnuSelectFalse: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    edtBookOrNot: TEdit;
    ChangePanel: TLMDSimplePanel;
    Label9: TLabel;
    lblManageLabel: TLabel;
    Label15: TLabel;
    Panel1: TPanel;
    btnChange: TButton;
    btnCancel: TButton;
    grdCode1: TAdvStringGrid;
    grdCode2: TAdvStringGrid;
    Label4: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    btnChangeCall: TLMDButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure grdDetailClickSort(Sender: TObject; ACol: Integer);
    procedure grdDetailGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure btnCloseClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnChangeCallClick(Sender: TObject);
    procedure btnChangeClick(Sender: TObject);
    procedure grdCode1RowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure mnuSelectTrueClick(Sender: TObject);
    procedure mnuSelectFalseClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    nKind : integer;
    procedure InitDataFetch(kind, Code1, Code2: string);
  end;

var
  BM141_1: TBM141_1;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, uDataUnit;

procedure TBM141_1.btnCancelClick(Sender: TObject);
begin
  ChangePanel.Visible := False;
  grdDetail.Enabled := True;
end;

procedure TBM141_1.btnChangeCallClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  if grdDetail.Cells[1, 1] = '' then Exit;

  grdDetail.Enabled := False;

  ChangePanel.Visible := True;
  GridClear(grdCode1);
  if nKind = 11 then begin
    SQLText := 'select oncate1_code, oncate1_name, oncate_kind, decode(oncate_kind, ''1'', ''도서'', ''도서외'') kind '
             + 'from onlinecategory1 '
             + 'where oncate_kind = ''' + edtBookOrNot.Text + ''' '
             + 'order by oncate1_code ';
  end else if nKind = 12 then begin
    SQLText := 'select * from goodscategory1 order by cate1_code ';
  end;
  with dm1.OraQuery4, grdCode1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      First;
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        if nKind = 11 then begin
          Cells[0, i] := FieldByName('oncate1_code').AsString;
          Cells[1, i] := FieldByName('oncate1_name').AsString;
        end else if nKind = 12 then begin
           Cells[0, i] := FieldByName('cate1_code').AsString;
          Cells[1, i] := FieldByName('cate1_name').AsString;
        end;
        Next;
      end;
      EndUpdate;
      SearchFooter.Visible := True;
      Row := 1;
    end else begin
      RowCount := 2;
    end;
  end;
  grdCode1.OnRowChanging(Sender, 0, 1, Allow);
  grdCode1.SetFocus;
end;

procedure TBM141_1.btnChangeClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  dm1.OraSession1.StartTransaction;
  try
    with grdDetail do begin
      for i := 1 to RowCount-1 do begin
        GetCheckBoxState(8, i, Allow);
        if Allow then begin
          BeginUpdate;
          Cells[5, i] := grdCode1.Cells[1, grdCode1.Row];
          Cells[6, i] := grdCode2.Cells[1, grdCode2.Row];
          SetCheckBoxState(8, i, False);
          Cells[11, i] := grdCode1.Cells[0, grdCode1.Row];
          Cells[12, i] := grdCode2.Cells[0, grdCode2.Row];
          EndUpdate;

          if nKind = 11 then begin
            SQLText := 'update goods set '
                     + ' oncate1_code = ' + grdCode1.Cells[0, grdCode1.Row] + ', '
                     + ' oncate2_code = ' + grdCode2.Cells[0, grdCode2.Row] + ' '
                     + 'where goodscode = ''' + grdDetail.Cells[9, i] + ''' ';
          end else if nKind = 12 then begin
            SQLText := 'update goods set '
                     + ' cate1_code = ''' + grdCode1.Cells[0, grdCode1.Row] + ''', '
                     + ' cate2_code = ''' + grdCode2.Cells[0, grdCode2.Row] + ''' '
                     + 'where goodscode = ''' + grdDetail.Cells[9, i] + ''' ';
          end;
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('분류를 변경하였습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('분류 변경에 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
  btnCancel.OnClick(Self);
end;

procedure TBM141_1.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM141_1.FormActivate(Sender: TObject);
begin
  InitDataFetch(edtBookOrNot.Text, edtCode1.Text, edtCode2.Text);
  grdDetail.SetFocus;
end;

procedure TBM141_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM141_1.FormCreate(Sender: TObject);
begin
  grdDetail.HideColumns(9,12);
  with grdDetail do begin
    AddCheckBoxColumn(8);
    AddCheckBox(8, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
end;

procedure TBM141_1.FormShow(Sender: TObject);
begin
  ChangePanel.Visible := False;
end;

procedure TBM141_1.grdCode1RowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
var
  i : integer;
begin
  GridClear(grdCode2);
  if nKind = 11 then begin
    SQLText := 'select oncate1_code, oncate2_code, oncate2_name, oncate_kind '
             + 'from onlinecategory2 '
             + 'where oncate_kind = ''' + edtBookOrNot.Text + ''' '
             + '  and oncate1_code = ' + grdCode1.Cells[0, grdCode1.Row] + ' '
             + 'order by oncate1_code, oncate2_code ';
  end else if nKind = 12 then begin
    SQLText := 'select * from goodscategory2 '
             + 'where cate1_code = ''' + grdCode1.Cells[0, grdCode1.Row] + ''' '
             + 'order by cate1_code, cate2_code ';
  end;
  with dm1.OraQuery5, grdCode2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      First;
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        if nKind = 11 then begin
          Cells[0, i] := FieldByName('oncate2_code').AsString;
          Cells[1, i] := FieldByName('oncate2_name').AsString;
        end else if nKind = 12 then begin
          Cells[0, i] := FieldByName('cate2_code').AsString;
          Cells[1, i] := FieldByName('cate2_name').AsString;
        end;
        Next;
      end;
      EndUpdate;
      Row := 1;
    end else begin
      RowCount := 2;
    end;
  end;
  if grdCode1.Cells[0, 1] = '' then Exit;
  grdCode2.Row := 1;
  grdCode2.OnRowChanging(Sender, 0, 1, Allow);
end;

procedure TBM141_1.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 8 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM141_1.grdDetailClickSort(Sender: TObject; ACol: Integer);
begin
  with grdDetail do begin
    if ACol in [0, 4..8] then Exit;
    UnHideColumns(9,12);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(9,12);
    AutoNumberCol(0);
  end;
end;

procedure TBM141_1.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol = 4) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol = 8) then HAlign := taCenter;
end;

procedure TBM141_1.grdDetailGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..3, 5, 6, 7 : AStyle := ssAlphabetic;
                4 : AStyle := ssFinancial;
  end;
end;

procedure TBM141_1.InitDataFetch(Kind, Code1, Code2 : string);
var
  i : integer;
begin
  if nKind = 11 then begin
    label6.Caption := '내용분류';
  end else if nKind = 12 then begin
    label6.Caption := '종별분류';
  end;

  Screen.Cursor := crSQLWait;
  try
    GridClear(grdDetail);
    if nKind = 11 then begin
      SQLText := 'select g.goodscode, g.name as goodsname, g.pubcode, p.name as pubname, '
               + '  g.writer, g.price, g.oncate1_code, g.oncate2_code, o1.oncate1_name, o2.oncate2_name '
               + 'from goods g, pub p, onlinecategory1 o1, onlinecategory2 o2 '
               + 'where g.pubcode = p.pubcode '
               + '  and g.book_or_not = o1.oncate_kind '
               + '  and g.oncate1_code = o1.oncate1_code '
               + '  and g.book_or_not = o2.oncate_kind '
               + '  and g.oncate1_code = o2.oncate1_code '
               + '  and g.oncate2_code = o2.oncate2_code '
               + '  and g.book_or_not = ''' + Kind + ''' '
               + '  and g.oncate1_code = ''' + Code1 + ''' '
               + '  and g.oncate2_code = ''' + Code2 + ''' '
               + 'order by goodsname, pubname, g.writer, g.price ';
    end else if nKind = 12 then begin
      SQLText := 'select g.goodscode, g.name as goodsname, g.pubcode, p.name as pubname, '
               + '  g.writer, g.price, g.cate1_code, g.cate2_code, o1.cate1_name, o2.cate2_name '
               + 'from goods g, pub p, goodscategory1 o1, goodscategory2 o2 '
               + 'where g.pubcode = p.pubcode '
               + '  and g.cate1_code = o2.cate1_code '
               + '  and g.cate2_code = o2.cate2_code '
               + '  and o1.cate1_code = o2.cate1_code '
               + '  and g.cate1_code = ''' + Code1 + ''' '
               + '  and g.cate2_code = ''' + Code2 + ''' '
               + 'order by goodsname, pubname, g.writer, g.price ';
    end;
    with dm1.OraQuery6, grdDetail do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        RowCount := RecordCount + 1;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('goodsname').AsString;
          Cells[2, i] := FieldByName('pubname').AsString;
          Cells[3, i] := FieldByName('writer').AsString;
          Floats[4,i] := FieldByName('price').AsFloat;
          if nKind = 11 then begin
            Cells[5, i] := FieldByName('oncate1_name').AsString;
            Cells[6, i] := FieldByName('oncate2_name').AsString;
          end else if nKind = 12 then begin
            Cells[5, i] := FieldByName('cate1_name').AsString;
            Cells[6, i] := FieldByName('cate2_name').AsString;
          end;
          AddCheckBox(8, i, False, False);
          Cells[9, i] := FieldByName('goodscode').AsString;
          Cells[10, i] := FieldByName('pubcode').AsString;
          if nKind = 11 then begin
            Cells[11,i] := FieldByName('oncate1_code').AsString;
            Cells[12,i] := FieldByName('oncate2_code').AsString;
          end else if nKind = 12 then begin
            Cells[10,i] := FieldByName('cate1_code').AsString;
            Cells[11,i] := FieldByName('cate2_code').AsString;
          end;
          Next;
        end;
        EndUpdate;
        Row := 1;
      end else begin
        RowCount := 2;
      end;
    end;
  finally

  end;
  Screen.Cursor := crDefault;
end;

procedure TBM141_1.mnuSelectFalseClick(Sender: TObject);
var
  i : integer;
begin
  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-1 do begin
      if RowSelect[i] then SetCheckBoxState(8, i, False);
    end;
    EndUpdate;
  end;
end;

procedure TBM141_1.mnuSelectTrueClick(Sender: TObject);
var
  i : integer;
begin
  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-1 do begin
      if RowSelect[i] then SetCheckBoxState(8, i, True);
    end;
    EndUpdate;
  end;
end;

end.
