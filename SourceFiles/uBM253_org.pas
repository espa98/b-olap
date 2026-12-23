unit uBM253;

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
  TBM253 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdDetail: TAdvStringGrid;
    Label44: TLabel;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    grdDetail2: TAdvStringGrid;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
  private
    { Private declarations }
    procedure DetailDataFetch(iRow: Integer);
    procedure DetailDataFetch2(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM253: TBM253;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM253.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM253.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('매입일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select g.book_or_not, g.oncate1_code, o1.oncate1_name, '
             + '  sum(decode(bd.buydiv_flag, ''1'', buy_ea, 0)) as buy_ea1, '
             + '  sum(decode(bd.buydiv_flag, ''1'', buy_money, 0)) as buy_money1, '
             + '  sum(decode(bd.buydiv_flag, ''3'', buy_ea, 0)) as buy_ea3, '
             + '  sum(decode(bd.buydiv_flag, ''3'', buy_money, 0)) as buy_money3 '
             + 'from buy b, buyde bd, goods g, onlinecategory1 o1 '
             + 'where b.branchcode = bd.branchcode '
             + '  and b.buy_no = bd.buy_no '
             + '  and bd.goodscode = g.goodscode '
             + '  and g.book_or_not = o1.book_or_not '
             + '  and g.oncate1_code = o1.oncate1_code '
             + '  and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + 'group by g.book_or_not, g.oncate1_code, o1.oncate1_name '
             + 'order by g.book_or_not, g.oncate1_code ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('매입자료가 없습니다.', '확인', MB_OK);
        dtpFromDate.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+3;
        for i := 1 to RecordCount do begin
          Cells[0, i+1] := IntToStr(i);
          Cells[1, i+1] := FieldByName('oncate1_name').AsString;
          Floats[2,i+1] := FieldByName('buy_ea1').AsCurrency;
          Floats[3,i+1] := FieldByName('buy_money1').AsCurrency;
          Floats[4,i+1] := FieldByName('buy_ea3').AsCurrency;
          Floats[5,i+1] := FieldByName('buy_money3').AsCurrency;
          Floats[6,i+1] := Floats[2,i+1] + Floats[4,i+1];
          Floats[7,i+1] := Floats[3,i+1] + Floats[5,i+1];

          Cells[8, i+1] := FieldByName('book_or_not').AsString;
          Cells[9, i+1] := FieldByName('oncate1_code').AsString;
          Cells[10,i+1] := FieldByName('oncate1_name').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[2,RowCount-1] := ColumnSum(2, 2, RowCount-2);
        Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-2);
        Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
        Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
        Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
        Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdMain.Row := 2;
    grdMain.OnRowChanging(Sender, 1, 2, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM253.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM253.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM253.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(8, 10);
  grdDetail.HideColumns(8, 31);

  with grdMain do begin
    for i := 0 to ColCount-1 do begin
      if i in [0, 1] then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(2, 0, 2, 1);
    Cells[2, 1] := '수량';
    Cells[3, 1] := '금액';
    MergeCells(4, 0, 2, 1);
    Cells[4, 1] := '수량';
    Cells[5, 1] := '금액';
    MergeCells(6, 0, 2, 1);
    Cells[6, 1] := '수량';
    Cells[7, 1] := '금액';
  end;
  with grdDetail do begin
    for i := 0 to ColCount-1 do begin
      if i in [0, 1] then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(2, 0, 2, 1);
    Cells[2, 1] := '수량';
    Cells[3, 1] := '금액';
    MergeCells(4, 0, 2, 1);
    Cells[4, 1] := '수량';
    Cells[5, 1] := '금액';
    MergeCells(6, 0, 2, 1);
    Cells[6, 1] := '수량';
    Cells[7, 1] := '금액';
  end;
  with grdDetail2 do begin
    for i := 0 to ColCount-1 do begin
      if i in [0, 1] then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(2, 0, 2, 1);
    Cells[2, 1] := '수량';
    Cells[3, 1] := '금액';
    MergeCells(4, 0, 2, 1);
    Cells[4, 1] := '수량';
    Cells[5, 1] := '금액';
    MergeCells(6, 0, 2, 1);
    Cells[6, 1] := '수량';
    Cells[7, 1] := '금액';
  end;

  nIndex := 0;
  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxBranch.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxBranch.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('branchcode').AsInteger));
      if FieldByName('branchcode').AsString = MainForm.UserBranchCode then nIndex := i;
      Next;
    end;
    cmbbxBranch.ItemIndex := nIndex;
  end;
end;

procedure TBM253.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM253.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM253.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..7]) then HAlign := taRightJustify;
end;

procedure TBM253.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..7]) then HAlign := taRightJustify;
end;

procedure TBM253.grdDetailRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdDetail.Cells[1, 2] = '' then Exit;
  DetailDataFetch2(NewRow);
end;

procedure TBM253.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..7]) then HAlign := taRightJustify;
end;

procedure TBM253.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[1, 2] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM253.DetailDataFetch(iRow: Integer);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  lblMessage1.Caption := '대분류명 : ' + grdMain.Cells[10, iRow];

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail);
  SQLText := 'select g.book_or_not, g.oncate1_code, g.oncate2_code, o2.oncate2_name, '
           + '  sum(decode(bd.buydiv_flag, ''1'', buy_ea, 0)) as buy_ea1, '
           + '  sum(decode(bd.buydiv_flag, ''1'', buy_money, 0)) as buy_money1, '
           + '  sum(decode(bd.buydiv_flag, ''3'', buy_ea, 0)) as buy_ea3, '
           + '  sum(decode(bd.buydiv_flag, ''3'', buy_money, 0)) as buy_money3 '
           + 'from buy b, buyde bd, goods g, onlinecategory2 o2 '
           + 'where b.branchcode = bd.branchcode '
           + '  and b.buy_no = bd.buy_no '
           + '  and bd.goodscode = g.goodscode '
           + '  and g.book_or_not = o2.book_or_not '
           + '  and g.oncate1_code = o2.oncate1_code '
           + '  and g.oncate2_code = o2.oncate2_code '
           + '  and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and g.book_or_not = ''' + grdMain.Cells[8, iRow] + ''' '
           + '  and g.oncate1_code = ' + grdMain.Cells[9, iRow] + ' '
           + 'group by g.book_or_not, g.oncate1_code, g.oncate2_code, o2.oncate2_name '
           + 'order by g.oncate2_code ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+3;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i+1] := IntToStr(i);
      Cells[1, i+1] := FieldByName('oncate2_name').AsString;
      Floats[2,i+1] := FieldByName('buy_ea1').AsCurrency;
      Floats[3,i+1] := FieldByName('buy_money1').AsCurrency;
      Floats[4,i+1] := FieldByName('buy_ea3').AsCurrency;
      Floats[5,i+1] := FieldByName('buy_money3').AsCurrency;
      Floats[6,i+1] := Floats[2, i+1] + Floats[4, i+1];
      Floats[7,i+1] := Floats[3, i+1] + Floats[5, i+1];

      Cells[8, i+1] := FieldByName('book_or_not').AsString;
      Cells[9, i+1] := FieldByName('oncate1_code').AsString;
      Cells[10,i+1] := FieldByName('oncate2_code').AsString;
      Cells[11,i+1] := FieldByName('oncate2_name').AsString;
      Next;
    end;
    EndUpdate;
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합  계';
    Floats[2,RowCount-1] := ColumnSum(2, 2, RowCount-2);
    Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-2);
    Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 2;
    OnRowChanging(grdDetail, 0, 2, Allow);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM253.DetailDataFetch2(iRow: Integer);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  if Length(grdDetail.Cells[2, iRow]) = 0 then Exit;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  lblMessage2.Caption := '중분류명 : ' + grdDetail.Cells[1, iRow];

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail2);
  SQLText := 'select g.book_or_not, g.oncate1_code, g.oncate2_code, g.oncate3_code, o3.oncate3_name, '
           + '  sum(decode(bd.buydiv_flag, ''1'', buy_ea, 0)) as buy_ea1, '
           + '  sum(decode(bd.buydiv_flag, ''1'', buy_money, 0)) as buy_money1, '
           + '  sum(decode(bd.buydiv_flag, ''3'', buy_ea, 0)) as buy_ea3, '
           + '  sum(decode(bd.buydiv_flag, ''3'', buy_money, 0)) as buy_money3 '
           + 'from buy b, buyde bd, goods g, onlinecategory3 o3 '
           + 'where b.branchcode = bd.branchcode '
           + '  and b.buy_no = bd.buy_no '
           + '  and bd.goodscode = g.goodscode '
           + '  and g.book_or_not = o3.book_or_not '
           + '  and g.oncate1_code = o3.oncate1_code '
           + '  and g.oncate2_code = o3.oncate2_code '
           + '  and g.oncate3_code = o3.oncate3_code '
           + '  and b.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and g.book_or_not = ''' + grdDetail.Cells[8, iRow] + ''' '
           + '  and g.oncate1_code = ' + grdDetail.Cells[9, iRow] + ' '
           + '  and g.oncate2_code = ' + grdDetail.Cells[10, iRow] + ' '
           + 'group by g.book_or_not, g.oncate1_code, g.oncate2_code, g.oncate3_code, o3.oncate3_name '
           + 'order by g.oncate3_code ';
  with dm1.OraQuery5, grdDetail2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+3;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i+1] := IntToStr(i);
      Cells[1, i+1] := FieldByName('oncate3_name').AsString;
      Floats[2,i+1] := FieldByName('buy_ea1').AsCurrency;
      Floats[3,i+1] := FieldByName('buy_money1').AsCurrency;
      Floats[4,i+1] := FieldByName('buy_ea3').AsCurrency;
      Floats[5,i+1] := FieldByName('buy_money3').AsCurrency;
      Floats[6,i+1] := Floats[2, i+1] + Floats[4, i+1];
      Floats[7,i+1] := Floats[3, i+1] + Floats[5, i+1];
      Next;
    end;
    EndUpdate;
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합  계';
    Floats[2,RowCount-1] := ColumnSum(2, 2, RowCount-2);
    Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-2);
    Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
    FloatingFooter.Invalidate;
    Row := 2;
  end;
  Screen.Cursor := crDefault;
end;

end.
