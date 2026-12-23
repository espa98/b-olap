unit uBM774_2;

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
  TBM774_2 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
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
    grdExcel: TAdvStringGrid;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    cmbbxKind: TComboBox;
    cmbbxKind3: TComboBox;
    Label52: TLabel;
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
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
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
    PublicBranchCode : string;
    PublicBranchCodeIndex, PublicKindIndex, PublicBranchBranchIndex : integer;
    { Public declarations }
  end;

var
  BM774_2: TBM774_2;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM774_2.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [2..3] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [4..9] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '2' then begin
    if GridCol in [6..10] then Format.Format := '#,##0';
  end;
end;

procedure TBM774_2.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[12, GridRow] = '0' then begin
    if GridCol in [0, 1] then ExportCellAsString := True;
    if GridCol in [2, 3] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [1..3] then ExportCellAsString := True;
    if GridCol in [4..9] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '2' then begin
    if GridCol in [2..5] then ExportCellAsString := True;
    if GridCol in [6..10] then ExportCellAsString := False;
  end;
end;

procedure TBM774_2.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM774_2.btnExcelClick(Sender: TObject);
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
    grdExcel.Cells[4, grdExcel.RowCount-1] := '위탁수량';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '위탁금액';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '현매수량';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '현매금액';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '합계수량';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '합계금액';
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

procedure TBM774_2.btnFindClick(Sender: TObject);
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
    SQLText := 'select r.bizcode, z.name as bizname, '
             + '  sum(r.commit_ea+r.sellout_ea+r.cashbuy_ea) as return_ea, '
             + '  sum(r.commit_tmoney+r.sellout_tmoney+r.cashbuy_tmoney) as return_money '
             + 'from return r, '
             + ' (select * from biz ';
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '  where biz_kind = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + ' ) z '
             + 'where r.bizcode = z.bizcode ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText := SQLText
             + '  and r.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText := SQLText
             + '  and r.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText := SQLText
             + '  and r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    SQLText := SQLText
             + '  and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and r.decision_flag = ''1'' '
             + 'group by r.bizcode, z.name '
             + 'order by bizname, r.bizcode ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
        Application.MessageBox('반품자료가 없습니다.', '확인', MB_OK);
        dtpFromDate.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+2;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('bizname').AsString;
          Floats[2,i] := FieldByName('return_ea').AsCurrency;
          Floats[3,i] := FieldByName('return_money').AsCurrency;

          Cells[4, i] := FieldByName('bizcode').AsString;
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

procedure TBM774_2.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM774_2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM774_2.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(4, 10);
  grdDetail.HideColumns(9, 31);

  with grdDetail do begin
    for i := 0 to ColCount-1 do begin
      if (i in [0..2]) then MergeCells(i, 0, 1, 2);
    end;
    MergeCells(3, 0, 2, 1);
    Cells[3, 1] := '수량';
    Cells[4, 1] := '금액';
    MergeCells(5, 0, 2, 1);
    Cells[5, 1] := '수량';
    Cells[6, 1] := '금액';
    MergeCells(7, 0, 2, 1);
    Cells[7, 1] := '수량';
    Cells[8, 1] := '금액';
  end;
end;

procedure TBM774_2.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM774_2.FormShow(Sender: TObject);
var
  i : integer;
begin
  cmbbxBranch.ItemIndex := 0;
  if MainForm.UserLevel3 = 'N' then begin
    SQLText := 'select * from branch order by branchcode ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxBranch.Clear;
      cmbbxBranch.Items.AddObject('전지점', TObject(200));
      for i := 1 to RecordCount do begin
        cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
        Next;
      end;
      cmbbxBranch.ItemIndex := PublicBranchCodeIndex;
    end;
  end else begin
    SQLText := 'select * from branch where branchcode = ''' + PublicBranchCode + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxBranch.Clear;
      cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      cmbbxBranch.ItemIndex := PublicBranchCodeIndex;
    end;
  end;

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
    cmbbxKind.ItemIndex := PublicKindIndex;
  end;

  SQLText := 'select * from branch_branch order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind3.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind3.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind3.ItemIndex := PublicBranchBranchIndex;
  end;
  if (MainForm.UserLevel3 <> 'N') then begin
    cmbbxKind3.Visible := False;
    cmbbxKind3.Enabled := False;
  end else begin
    cmbbxKind3.Visible := True;
    cmbbxKind3.Enabled := True;
  end;

  btnFind.OnClick(Self);
end;

procedure TBM774_2.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 3, 5]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..9]) then HAlign := taRightJustify;
end;

procedure TBM774_2.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0..2]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..8]) then HAlign := taRightJustify;
end;

procedure TBM774_2.grdDetailRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdDetail.Cells[1, 2] = '' then Exit;
  DetailDataFetch2(NewRow);
end;

procedure TBM774_2.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[12, ARow] = '0' then begin
    if (ARow > 0) and (ACol in [2, 3]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '1' then begin
    if (ARow > 0) and (ACol in [1..3]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [4..9]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '2' then begin
    if (ARow > 0) and (ACol in [2, 5, 7]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [6, 8..11]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;
end;

procedure TBM774_2.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3]) then HAlign := taRightJustify;
end;

procedure TBM774_2.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM774_2.DetailDataFetch(iRow: Integer);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  lblMessage1.Caption := '매입처명 : ' + grdMain.Cells[1, iRow];

  GridClear(grdDetail);
  SQLText := 'select * '
           + 'from return '
           + 'where bizcode = ''' + grdMain.Cells[4, iRow] + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '  and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '  and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '  and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
           + '  and decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and decision_flag = ''1'' '
           + 'order by reg_date, return_no ';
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
      Cells[2, i+1] := Copy(FieldByName('return_no').AsString,1,8) + '-'
                     + Copy(FieldByName('return_no').AsString,9,4);
      Floats[3,i+1] := FieldByName('commit_ea').AsCurrency;
      Floats[4,i+1] := FieldByName('commit_tmoney').AsCurrency;
      Floats[5,i+1] := FieldByName('sellout_ea').AsCurrency+FieldByName('cashbuy_ea').AsCurrency;
      Floats[6,i+1] := FieldByName('sellout_tmoney').AsCurrency+FieldByName('cashbuy_tmoney').AsCurrency;
      Floats[7,i+1] := Floats[3, i+1] + Floats[5, i+1];
      Floats[8,i+1] := Floats[4, i+1] + Floats[6, i+1];

      Cells[11,i+1] := FieldByName('return_no').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1, RowCount-1] := '';
    Cells[1, RowCount-1] := '합  계';
    Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-2);
    Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
    FloatingFooter.Invalidate;
    Application.ProcessMessages;
    Row := 2;
    OnRowChanging(grdDetail, 0, 2, Allow);
  end;
end;

procedure TBM774_2.DetailDataFetch2(iRow: Integer);
var
  i : integer;
begin
  if Length(grdDetail.Cells[1, iRow]) = 0 then Exit;

  lblMessage2.Caption := '반품일자 : ' + grdDetail.Cells[1, iRow] + '     '
                       + '전표번호 : ' + grdDetail.Cells[2, iRow];

  GridClear(grdDetail2);
  SQLText := 'select r.branchcode, r.return_no, r.goodscode, r.goods_index, r.price, '
           + '  r.buy_rate, r.return_cost, r.return_ea, r.return_price, r.buydiv_flag, '
           + '  nvl(g.goodsname,''BK::''||r.goodscode) as goodsname, g.pubname, g.book_or_not '
           + 'from returnde r, '
           + ' (select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, g.book_or_not '
           + '  from goods g, pub p '
           + '  where g.pubcode = p.pubcode) g '
           + 'where r.return_no = ''' + grdDetail.Cells[11, iRow] + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '  and r.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxBranch.ItemIndex = 0 then begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
           + '  and r.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end else begin
      SQLText := SQLText
           + '  and r.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  end;
  SQLText := SQLText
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
      //Floats[9, i] := FieldByName('buy_tax').AsCurrency;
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
