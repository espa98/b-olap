unit uBM561;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass, LMDButtonControl, LMDCustomCheckBox, LMDCheckBox;

type
  TBM561 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label52: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label2: TLabel;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Label1: TLabel;
    cmbbxKind1: TComboBox;
    cmbbxKind3: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure grdMainCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM561: TBM561;
  RecordCnt : integer;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM561.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
var
  i : integer;
begin
  for i := 0 to RecordCnt do begin
    if GridCol in [i*2+2] then Format.Format := '#,##0';
    if GridCol in [i*2+3] then Format.Format := '#0.00';
  end;
end;

procedure TBM561.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
var
  i : integer;
begin
  if GridCol in [0, 1] then ExportCellAsString := True;
  for i := 0 to RecordCnt do begin
    if GridCol in [i*2+2] then ExportCellAsString := False;
    if GridCol in [i*2+3] then ExportCellAsString := True;
  end;
end;

procedure TBM561.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM561.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '분류별 매출분석현황');
  grdMain.SetFocus;
end;

procedure TBM561.btnFindClick(Sender: TObject);
var
  i, j, n : integer;
  xBranchString, xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  grdMain.BeginUpdate;

  SQLText := 'select br.branchcode, br.name, br.NickName '
           + 'from (select distinct branchcode '
           + '      from (select * from sale union all select * from tsale) '
           + '      where cancel_flag = ''0'' '
           + '        and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxKind3.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '        and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
    end;
  end;
  SQLText := SQLText
           + '     ) s, branch br '
           + 'where s.branchcode = br.branchcode '
           + 'order by br.branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RecordCnt := RecordCount;
    grdMain.ColCount := (RecordCnt * 2) + 4;
    xBranchString := '';
    for i := 1 to RecordCnt do begin
      if Length(xBranchString) = 0 then begin
        xBranchString := xBranchString + '''' + FieldByName('Branchcode').AsString + '''';
      end else begin
        xBranchString := xBranchString + ',''' + FieldByName('Branchcode').AsString + '''';
      end;
      grdMain.Cells[i*2+2, 0] := FieldByName('NickName').AsString;
      Next;
    end;
    if xBranchString = '' then begin
      grdMain.EndUpdate;
      Application.MessageBox('검색조건에 맞는 자료가 존재하지 않습니다', '확인', MB_OK);
      cmbbxKind1.SetFocus;
      Exit;
    end;

    for i := 1 to RecordCnt do begin
      grdMain.MergeCells(i*2+2, 0, 2, 1);
      grdMain.Cells[i*2+2, 1] := '판매금액';
      grdMain.Cells[i*2+3, 1] := '(%)';
      grdMain.ColWidths[i*2+2] := grdMain.ColWidths[2];
      grdMain.ColWidths[i*2+3] := grdMain.ColWidths[3];
    end;
  end;

  for i := 1 to grdMain.ColCount-1 do begin
    for j := 2 to grdMain.RowCount-1 do grdMain.Floats[i, j] := 0;
  end;

  grdMain.EndUpdate;

  SQLText := 'select * '
           + 'from (select (g.book_or_not||g.oncate1_code) as kind, sd.branchcode, sd.sale_money '
           + '      from (select * from salede union all select * from tsalede) sd, goods g '
           + '      where sd.salediv_flag in (''1'',''2'') '
           + '        and sd.goodscode = g.goodscode '
           + '        and sd.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if cmbbxKind1.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '     ) '
           + 'pivot '
           + ' ( '
           + '  sum(sale_money) for branchcode in (' + xBranchString + ') '
           + ' ) '
           + 'order by kind ';
  //--showmessage(SQLText);
  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 2 to RecordCount+1 do begin
        SQLText := 'select oncate_kind, '
                 + '  decode(oncate_kind,''1'',''도서'',''2'',''음반'',''3'',''문구'',''4'',''잡화'',''기타'') as oncate_text, '
                 + '  oncate1_code, nvl(oncate1_name,''분류미지정'') as oncate1_name '
                 + 'from onlinecategory1 '
                 + 'where oncate_kind = ''' + Copy(Fields[0].AsString,1,1) + ''' '
                 + '  and oncate1_code = ''' + Copy(Fields[0].AsString,2,2) + ''' ';
        with dm1.OraQuery7 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            Cells[0, i] := Trim(FieldByName('oncate_text').AsString);
            Cells[1, i] := Trim(FieldByName('oncate1_name').AsString);

            Cells[31,i] := fieldbyname('oncate_kind').asstring;
            Cells[32,i] := fieldbyname('oncate1_code').asstring;
          end;
        end;
        Cells[2, i] := Fields[0].AsString;

        for n := 1 to RecordCnt do Floats[n*2+2, i] := Fields[n].AsCurrency;
        Next;
      end;

      for i := 2 to RowCount-1 do begin
        Floats[2, i] := 0;
        for n := 1 to RecordCnt do begin
          Floats[2, i] := Floats[2, i] + Floats[n*2+2, i]
        end;
      end;
      EndUpdate;
    end else begin
      MessageBox(Handle, '검색된 자료가 없습니다!!', '확인', MB_OK+MB_ICONERROR);
      RowCount := 4;
      grdMain.Row := 2;
      grdMain.SetFocus;
      Screen.Cursor := crDefault;
    end;

    Cells[1, RowCount-1] := '합      계';
    for n := 1 to RecordCnt+1 do begin
      Floats[n*2, RowCount-1] := ColumnSum(n*2, 1, RowCount-2);
    end;

    for i := 2 to RowCount-2 do begin
      for n := 1 to RecordCnt+1 do begin
        Cells[n*2+1, i] := FormatFloat('#,##0.00',((Floats[n*2, i] / Floats[n*2, RowCount-1]) * 100));
        Cells[n*2+1, RowCount-1] := '100';
      end;
    end;

    FloatingFooter.Invalidate;
    {
    for i := 2 to RowCount-1 do begin
      if Floats[4, i] = 0 then begin
        Cells[5, i] := '0'
      end else begin
        Cells[5, i] := FormatFloat('#,##0.00',((Floats[4, i] / Floats[4, RowCount-1]) * 100));
      end;
    end;
    for i := 1 to RowCount-1 do begin
      if (Floats[4, i] = 0) or (Floats[6, i] = 0) then begin
        Cells[8, i] := '0';
      end else begin
        Cells[8, i] := FormatFloat('#,##0.00',100 - ((Floats[6, i] / Floats[4, i]) * 100));
      end;
    end;
    }
  end;

  grdMain.Row := 2;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM561.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM561.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM561.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    MergeCells(0, 0, 1, 2);
    MergeCells(1, 0, 1, 2);
    MergeCells(2, 0, 2, 1);
    MergeCells(4, 0, 2, 1);
    Cells[2, 0] := '합  계';
    Cells[4, 0] := '종로본점';
    Cells[2, 1] := '판매금액';
    Cells[3, 1] := '(%)';
    Cells[4, 1] := '판매금액';
    Cells[5, 1] := '(%)';
  end;

  SQLText := 'select * from branch where branchcode = ''' + mainForm.UserBranchCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    grdMain.Cells[4, 0] := FieldByName('NickName').AsString;
  end;

  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind1.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind1.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind1.ItemIndex := 0;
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

procedure TBM561.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM561.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  cmbbxKind1.ItemIndex := 0;
  dtpFromDate.SetFocus;
  RecordCnt := 1;
end;

procedure TBM561.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..RecordCnt] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM561.grdMainClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMain do begin
    SortSettings.Column := ACol;
    QSort;
  end;
end;

procedure TBM561.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
var
  i : integer;
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0..1]) then HAlign := taCenter;
  for i := 0 to RecordCnt do begin
    if (ARow > 1) and (ACol in [i*2+2]) then HAlign := taRightJustify;
    if (ARow > 1) and (ACol in [i*2+3]) then HAlign := taCenter;
  end;
end;

procedure TBM561.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
     0..1 : AStyle := ssAlphabetic;
    2..50 : AStyle := ssAlphaNumeric;
  end;
end;

end.
