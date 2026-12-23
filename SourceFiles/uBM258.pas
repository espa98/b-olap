unit uBM258;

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
  TBM258 = class(TForm)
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
    dtpFromDate: TDateTimePicker;
    Label2: TLabel;
    dtpToDate: TDateTimePicker;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    cmbbxKind: TComboBox;
    cmbbxKind3: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnExcelClick(Sender: TObject);
    procedure cmbbxKindKeyPress(Sender: TObject; var Key: Char);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM258: TBM258;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM258.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..21] then Format.Format := '#,##0';
end;

procedure TBM258.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..21] then ExportCellAsString := False;
end;

procedure TBM258.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM258.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM258.btnFindClick(Sender: TObject);
var
  i, n, BranchCnt : integer;
  xBranchString, xFromDate, xToDate : string;
begin
  BranchCnt := 0;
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
    SQLText := 'select br.branchcode, br.name, br.NickName '
             + 'from (select distinct b.branchcode '
             + '      from buy b, buyde bd, goods g '
             + '      where b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '        and b.branchcode = bd.branchcode '
             + '        and b.buy_no = bd.buy_no '
             + '        and bd.goodscode = g.goodscode ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText := SQLText
             + '        and b.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end;
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + '     ) b, branch br '
             + 'where b.branchcode = br.branchcode ';
    if cmbbxKind3.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '  and br.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
    end;
    SQLText := SQLText
             + 'order by br.branchcode ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      BranchCnt := RecordCount;
      grdMain.ColCount := (RecordCount * 3) + 1;
      xBranchString := '';
      for i := 1 to RecordCount do begin
        if Length(xBranchString) = 0 then begin
          xBranchString := xBranchString + '''' + FieldByName('Branchcode').AsString + '''';
        end else begin
          xBranchString := xBranchString + ',''' + FieldByName('Branchcode').AsString + '''';
        end;
        grdMain.Cells[i*3-2, 0] := FieldByName('NickName').AsString;
        Next;
      end;
      //--showmessage(xBranchString);
      grdMain.MergeCells(0, 0, 1, 2);
      for i := 1 to RecordCount do begin
        grdMain.MergeCells(i*3-2, 0, 3, 1);
        grdMain.Cells[i*3-2, 1] := '정가금액';
        grdMain.ColWidths[i*3-2] := 110;
        grdMain.Cells[i*3-1, 1] := '단가금액';
        grdMain.ColWidths[i*3-1] := 110;
        grdMain.Cells[i*3-0, 1] := '(%)';
        grdMain.ColWidths[i*3-0] := 45;
        Next;
      end;
    end;

    SQLText := 'select z.name, x.* '
             + 'from (select b.branchcode, b.bizcode, (bd.goods_price * bd.buy_ea) as goods_price, (bd.buy_cost * bd.buy_ea) as buy_cost '
             + '      from buy b, buyde bd, goods g '
             + '      where b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '        and b.branchcode = bd.branchcode '
             + '        and b.buy_no = bd.buy_no '
             + '        and bd.goodscode = g.goodscode ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText := SQLText
             + '        and b.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
             + '        and b.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end;
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + '     ) '
             + '      pivot (sum(goods_price) as s0, sum(buy_cost) as s1 '
             + '      for branchcode in (' + xBranchString + ') '
             + '     ) x, biz z '
             + 'where x.bizcode = z.bizcode '
             + 'order by z.name ';
    //--showmessage(SQLText);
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
        RowCount := RecordCount+3;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0,  i+1] := fieldbyname('name').asstring;

          for n := 0 to BranchCnt-1 do begin
            Floats[n*3+1, i+1] := Fields[n*2+2].AsCurrency;
            Floats[n*3+2, i+1] := Fields[n*2+3].AsCurrency;
            if Floats[n*3+1, i+1] = 0 then begin
              Cells[n*3+3, i+1] := '0';
            end else begin
              Cells[n*3+3, i+1] := FormatFloat('#,##0.00',(Floats[n*3+2, i+1] / Floats[n*3+1, i+1] * 100));
            end;
          end;

          Next;
        end;
        EndUpdate;
        Cells[0, RowCount-1] := '합     계';
        for n := 0 to BranchCnt do begin
          Floats[n*3+1, RowCount-1] := ColumnSum(n*3+1, 2, RowCount-2);
          Floats[n*3+2, RowCount-1] := ColumnSum(n*3+2, 2, RowCount-2);
          if Floats[n*3+1, RowCount-1] = 0 then begin
            Cells[n*3+3, RowCount-1] := '0';
          end else begin
            Cells[n*3+3, RowCount-1] := FormatFloat('#,##0.00',(Floats[n*3+2, RowCount-1] / Floats[n*3+1, RowCount-1] * 100));
          end;
        end;
        FloatingFooter.Invalidate();
      end;
    end;
    Screen.Cursor := crDefault;
    grdMain.Row := 2;
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM258.cmbbxKindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM258.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM258.FormCreate(Sender: TObject);
var
  i : integer;
begin
  SQLText := 'select * from branch where branchcode = ''' + mainForm.UserBranchCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    grdMain.Cells[1, 0] := FieldByName('NickName').AsString;
    grdMain.MergeCells(0, 0, 1, 2);
    grdMain.MergeCells(1, 0, 3, 1);
    grdMain.Cells[1, 1] := '정가금액';
    grdMain.ColWidths[1] := 110;
    grdMain.Cells[2, 1] := '단가금액';
    grdMain.ColWidths[2] := 110;
    grdMain.Cells[3, 1] := '(%)';
    grdMain.ColWidths[3] := 40;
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
    cmbbxKind.ItemIndex := 0;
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
    cmbbxKind3.ItemIndex := 0;
  end;
  if (MainForm.UserLevel3 <> 'N') then begin
    cmbbxKind3.Visible := False;
    cmbbxKind3.Enabled := False;
  end else begin
    cmbbxKind3.Visible := True;
    cmbbxKind3.Enabled := True;
  end;
end;

procedure TBM258.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM258.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM258.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol > 0) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [3, 6, 9, 12, 15, 18, 21, 24]) then HAlign := taCenter;
  if (aRow = grdMain.RowCount-1) and (aCol = 0) then HAlign := taCenter;
end;

procedure TBM258.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 1) and (ARow < grdMain.RowCount-1) and (ACol in [3, 6, 9, 12, 15, 18, 21, 24]) then ABrush.Color := $00F0D9BB;
end;

end.
