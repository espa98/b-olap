unit uBM352;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel;

type
  TBM352 = class(TForm)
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
    Label34: TLabel;
    edtFindPubName: TEdit;
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    grdDetail2: TAdvStringGrid;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    grdExcel: TAdvStringGrid;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    cmbbxKind: TComboBox;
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
    procedure btnExcelClick(Sender: TObject);
    procedure grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    procedure DetailDataFetch(iRow: Integer);
    procedure DetailDataFetch2(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM352: TBM352;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM352.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [2..3] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [5..12] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '2' then begin
    if GridCol in [6..10] then Format.Format := '#,##0';
  end;
end;

procedure TBM352.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [0, 1] then ExportCellAsString := True;
    if GridCol in [2, 3] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [1..4] then ExportCellAsString := True;
    if GridCol in [5..12] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '2' then begin
    if GridCol in [2..5] then ExportCellAsString := True;
    if GridCol in [6..10] then ExportCellAsString := False;
  end;
end;

procedure TBM352.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM352.btnExcelClick(Sender: TObject);
var
  i, n, k : integer;
begin
  GridClear(grdExcel);
  grdExcel.BeginUpdate;
  for i := 1 to grdMain.RowCount-2 do begin
    if i > 1 then grdExcel.AddRow;
    grdMain.Row := i;
    grdExcel.Cells[0, grdExcel.RowCount-1] := grdMain.Cells[0, i];
    grdExcel.Cells[1, grdExcel.RowCount-1] := grdMain.Cells[1, i];
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdMain.Cells[2, i];
    grdExcel.Cells[3, grdExcel.RowCount-1] := grdMain.Cells[3, i];
    grdExcel.Cells[12,grdExcel.RowCount-1] := '0';

    grdExcel.AddRow;
    grdExcel.Cells[1, grdExcel.RowCount-1] := 'NO';
    grdExcel.Cells[2, grdExcel.RowCount-1] := '반품일자';
    grdExcel.Cells[3, grdExcel.RowCount-1] := '전표일자';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '매입처명';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '위탁수량';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '위탁금액';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '현매수량';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '현매금액';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '합계수량';
    grdExcel.Cells[10,grdExcel.RowCount-1] := '합계금액';
    for n := 2 to grdDetail.RowCount-2 do begin
      grdExcel.AddRow;
      grdDetail.Row := n;
      grdExcel.Cells[1, grdExcel.RowCount-1] := grdDetail.Cells[0, n];
      grdExcel.Cells[2, grdExcel.RowCount-1] := grdDetail.Cells[1, n];
      grdExcel.Cells[3, grdExcel.RowCount-1] := grdDetail.Cells[2, n];
      grdExcel.Cells[4, grdExcel.RowCount-1] := grdDetail.Cells[3, n];
      grdExcel.Cells[5, grdExcel.RowCount-1] := grdDetail.Cells[4, n];
      grdExcel.Cells[6, grdExcel.RowCount-1] := grdDetail.Cells[5, n];
      grdExcel.Cells[7, grdExcel.RowCount-1] := grdDetail.Cells[6, n];
      grdExcel.Cells[8, grdExcel.RowCount-1] := grdDetail.Cells[7, n];
      grdExcel.Cells[9, grdExcel.RowCount-1] := grdDetail.Cells[8, n];
      grdExcel.Cells[10,grdExcel.RowCount-1] := grdDetail.Cells[9, n];
      grdExcel.Cells[12,grdExcel.RowCount-1] := '1';
      grdExcel.AddRow;
      grdExcel.Cells[2, grdExcel.RowCount-1] := 'NO';
      grdExcel.Cells[3, grdExcel.RowCount-1] := '도서명';
      grdExcel.Cells[4, grdExcel.RowCount-1] := '출판사명';
      grdExcel.Cells[5, grdExcel.RowCount-1] := '구분';
      grdExcel.Cells[6, grdExcel.RowCount-1] := '정가';
      grdExcel.Cells[7, grdExcel.RowCount-1] := '매입율';
      grdExcel.Cells[8, grdExcel.RowCount-1] := '단가금액';
      grdExcel.Cells[9, grdExcel.RowCount-1] := '반품수량';
      grdExcel.Cells[10,grdExcel.RowCount-1] := '반품금액';
      for k := 1 to grdDetail2.RowCount-2 do begin
        grdExcel.AddRow;
        grdDetail2.Row := k;
        grdExcel.Cells[2, grdExcel.RowCount-1] := grdDetail2.Cells[0, k];
        grdExcel.Cells[3, grdExcel.RowCount-1] := grdDetail2.Cells[1, k];
        grdExcel.Cells[4, grdExcel.RowCount-1] := grdDetail2.Cells[2, k];
        grdExcel.Cells[5, grdExcel.RowCount-1] := grdDetail2.Cells[3, k];
        grdExcel.Cells[6, grdExcel.RowCount-1] := grdDetail2.Cells[4, k];
        grdExcel.Cells[7, grdExcel.RowCount-1] := grdDetail2.Cells[5, k];
        grdExcel.Cells[8, grdExcel.RowCount-1] := grdDetail2.Cells[6, k];
        grdExcel.Cells[9, grdExcel.RowCount-1] := grdDetail2.Cells[7, k];
        grdExcel.Cells[10,grdExcel.RowCount-1] := grdDetail2.Cells[8, k];
        grdExcel.Cells[12,grdExcel.RowCount-1] := '2';
      end;
    end;
  end;
  grdExcel.EndUpdate;
  grdExcel.HideColumn(12);
  ExcelExport1(grdExcel, AdvGridExcelIO1);
  grdExcel.UnHideColumn(12);
  grdMain.Row := 1;
  grdMain.SetFocus;
end;

procedure TBM352.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('반품일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select nvl(g.pubcode,''99999'') as pubcode, nvl(g.pubname,''미지정출판사'') as pubname, '
             + '  sum(r.return_ea) as return_ea, sum(r.return_price) as return_price '
             + 'from '
             + ' (select rd.goodscode, rd.return_ea, rd.return_price '
             + '  from return r, returnde rd '
             + '  where r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '    and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '    and r.decision_flag = ''1'' '
             + '    and r.branchcode = rd.branchcode '
             + '    and r.return_no = rd.return_no) r, '
             + ' (select g.goodscode, g.pubcode, p.name as pubname, g.book_or_not '
             + '  from goods g, pub p '
             + '  where g.pubcode = p.pubcode) g '
             + 'where r.goodscode = g.goodscode(+) ';
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             //--+ '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
             + '  and substr(r.goodscode,1,1) = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    if Length(Trim(edtFindPubName.Text)) <> 0 then begin
      SQLText := SQLText
             + '  and g.pubname like ''%' + edtFindPubName.Text + '%'' ';
    end;
    SQLText := SQLText
             + 'group by g.pubcode, g.pubname '
             + 'order by pubname, g.pubcode ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('반품자료가 없습니다.', '확인', MB_OK);
        edtFindPubName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('pubname').AsString;
          Floats[2,i] := FieldByName('return_ea').AsCurrency;
          Floats[3,i] := FieldByName('return_price').AsCurrency;

          Cells[4, i] := FieldByName('pubcode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합      계';
        Floats[2,RowCount-1] := ColumnSum(2, 1, RowCount-2);
        Floats[3,RowCount-1] := ColumnSum(3, 1, RowCount-2);
        FloatingFooter.Invalidate;
        Application.ProcessMessages;
      end;
    end;
    Screen.Cursor := crDefault;
    grdMain.Row := 1;
    grdMain.OnRowChanging(Sender, 0, 1, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM352.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM352.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM352.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(4, 10);
  grdDetail.HideColumns(12, 31);

  with grdDetail do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0..3]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(4, 0, 2, 1);
    Cells[4, 1] := '수량';
    Cells[5, 1] := '금액';
    MergeCells(6, 0, 2, 1);
    Cells[6, 1] := '수량';
    Cells[7, 1] := '금액';
    MergeCells(8, 0, 2, 1);
    Cells[8, 1] := '수량';
    Cells[9, 1] := '금액';
    MergeCells(10, 0, 2, 1);
    Cells[10, 1] := '수량';
    Cells[11, 1] := '금액';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  cmbbxKind.ItemIndex := 0;
  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind.Items.AddObject(FieldByName('kindname').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind.ItemIndex := 0;
  end;
end;

procedure TBM352.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM352.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  edtFindPubName.SetFocus;
end;

procedure TBM352.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 3, 5]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..9]) then HAlign := taRightJustify;
end;

procedure TBM352.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0..2]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..11]) then HAlign := taRightJustify;
end;

procedure TBM352.grdDetailRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdDetail.Cells[1, 2] = '' then Exit;
  DetailDataFetch2(NewRow);
end;

procedure TBM352.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[12, ARow] = '0' then begin
    if (ARow > 0) and (ACol in [2, 3]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '1' then begin
    if (ARow > 0) and (ACol in [1..3]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [5..10]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '2' then begin
    if (ARow > 0) and (ACol in [2, 5, 7]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [6, 8..11]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;
end;

procedure TBM352.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3]) then HAlign := taRightJustify;
end;

procedure TBM352.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM352.DetailDataFetch(iRow: Integer);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  lblMessage1.Caption := '출판사명 : ' + grdMain.Cells[1, iRow];

  GridClear(grdDetail);
  SQLText := 'select r.return_no, r.decision_date, z.name as bizname, g.pubcode, '
           + '  sum(decode(rd.buydiv_flag, ''1'', rd.return_ea, 0)) as return_ea1, '
           + '  sum(decode(rd.buydiv_flag, ''1'', rd.return_price, 0)) as return_money1, '
           + '  sum(decode(rd.buydiv_flag, ''2'', rd.return_ea, 0)) as return_ea2, '
           + '  sum(decode(rd.buydiv_flag, ''2'', rd.return_price, 0)) as return_money2, '
           + '  sum(decode(rd.buydiv_flag, ''3'', rd.return_ea, 0)) as return_ea3, '
           + '  sum(decode(rd.buydiv_flag, ''3'', rd.return_price, 0)) as return_money3 '
           + 'from return r, returnde rd, biz z, goods g '
           + 'where r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and r.decision_flag = ''1'' '
           + '  and r.branchcode = rd.branchcode '
           + '  and r.return_no = rd.return_no '
           + '  and rd.goodscode = g.goodscode '
           + '  and r.bizcode = z.bizcode '
           + '  and g.pubcode = ''' + grdMain.Cells[4, iRow] + ''' '
           + 'group by r.return_no, r.decision_date, z.name, g.pubcode '
           + 'order by r.decision_date, r.return_no ';
  with dm1.OraQuery9, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+3;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i+1] := IntToStr(i);
      Cells[1, i+1] := Copy(FieldByName('decision_date').AsString,1,4) + '-'
                     + Copy(FieldByName('decision_date').AsString,5,2) + '-'
                     + Copy(FieldByName('decision_date').AsString,7,2);
      Cells[2, i+1] := FieldByName('return_no').AsString;
      Cells[3, i+1] := FieldByName('bizname').AsString;
      Floats[4,i+1] := FieldByName('return_ea1').AsCurrency;
      Floats[5,i+1] := FieldByName('return_money1').AsCurrency;
      Floats[6,i+1] := FieldByName('return_ea2').AsCurrency;
      Floats[7,i+1] := FieldByName('return_money2').AsCurrency;
      Floats[8,i+1] := FieldByName('return_ea3').AsCurrency;
      Floats[9,i+1] := FieldByName('return_money3').AsCurrency;

      Floats[10,i+1] := Floats[4, i+1] + Floats[6, i+1] + Floats[8, i+1];
      Floats[11,i+1] := Floats[5, i+1] + Floats[7, i+1] + Floats[9, i+1];

      Cells[15,i+1] := FieldByName('return_no').AsString;
      Cells[16,i+1] := FieldByName('pubcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합  계';
    Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
    Floats[9,RowCount-1] := ColumnSum(9, 2, RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10, 2, RowCount-2);
    Floats[11,RowCount-1] := ColumnSum(11, 2, RowCount-2);
    FloatingFooter.Invalidate;
    Application.ProcessMessages;
    Row := 2;
    OnRowChanging(grdDetail, 0, 2, Allow);
  end;
end;

procedure TBM352.DetailDataFetch2(iRow: Integer);
var
  i : integer;
begin
  if Length(grdDetail.Cells[2, iRow]) = 0 then Exit;

  lblMessage2.Caption := '반품일자 : ' + grdDetail.Cells[1, iRow] + '     '
                       + '전표번호 : ' + grdDetail.Cells[2, iRow];

  GridClear(grdDetail2);
  SQLText := 'select r.branchcode, r.return_no, r.goodscode, r.goods_index, r.price, '
           + '  r.buy_rate, r.return_cost, r.return_ea, r.return_price, r.buydiv_flag, '
           + '  nvl(g.goodsname,''BK::''||r.goodscode) as goodsname, nvl(g.pubname,'''') as pubname '
           + 'from returnde r, '
           + ' (select g.goodscode, g.name as goodsname, g.pubcode, p.name as pubname, g.book_or_not '
           + '  from goods g, pub p '
           + '  where g.pubcode = p.pubcode) g '
           + 'where r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and r.return_no = ''' + grdDetail.Cells[15, iRow] + ''' '
           + '  and g.pubcode = ''' + grdDetail.Cells[16, iRow] + ''' '
           + '  and r.goodscode = g.goodscode(+) '
           + 'order by r.goods_index ';
  with dm1.OraQuery5, grdDetail2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      case FieldByName('buydiv_flag').Asinteger of
        1 : Cells[3, i] := '위탁';
        2 : Cells[3, i] := '매절';
        3 : Cells[3, i] := '현매';
      end;
      Floats[4, i] := FieldByName('price').AsCurrency;
      Floats[5, i] := FieldByName('buy_rate').AsCurrency;
      Floats[6, i] := FieldByName('return_cost').AsCurrency;
      Floats[7, i] := FieldByName('return_ea').AsCurrency;
      Floats[8, i] := FieldByName('return_price').AsCurrency;
      Next;
    end;
    EndUpdate;
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합     계';
    Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Application.ProcessMessages;
    Row := 1;
  end;
end;

end.
