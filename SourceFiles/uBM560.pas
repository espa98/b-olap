unit uBM560;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass;

type
  TBM560 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label2: TLabel;
    cmbbxKind: TComboBox;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    Label4: TLabel;
    cmbbxKind2: TComboBox;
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
    procedure btnExcelClick(Sender: TObject);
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
  BM560: TBM560;
  SQLText : string;
  RecordCnt : integer;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM560.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
var
  i : integer;
begin
  for i := 0 to RecordCnt do begin
    if GridCol in [i*9+1, i*9+3, i*9+5, i*9+7, i*9+9] then Format.Format := '#,##0';
    if GridCol in [i*9+2, i*9+4, i*9+6, i*9+8] then Format.Format := '#0.00';
  end;
end;

procedure TBM560.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..grdMain.ColCount-1] then ExportCellAsString := False;
end;

procedure TBM560.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM560.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '지점별/시간대별 매출분석현황');
  grdMain.SetFocus;
end;

procedure TBM560.btnFindClick(Sender: TObject);
var
  xBranch, xBranchString, xDateString, xFromDate, xToDate : string;
  i, j, k,  n, BranchCnt : integer;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  SQLText := 'select distinct sale_date, to_char(to_date(sale_date,''YYYY-MM-DD''),''D'') as sday '
           + 'from (select * from sale union all select * from tsale) '
           + 'where sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
   if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '  and branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxKind3.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '  and branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
    end;
  end;
  SQLText := SQLText
           + 'order by sale_date ';
  xDateString := '';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    for i := 1 to RecordCount do begin
      if (cmbbxKind2.ItemIndex <> 0) and (FieldByName('sday').AsInteger <> cmbbxKind2.ItemIndex) then begin
        Next;
        Continue;
      end;
      if xDateString = '' then begin
        xDateString := xDateString + '''' + FieldByName('sale_date').AsString + '''';
      end else begin
        xDateString := xDateString + ',''' + FieldByName('sale_date').AsString + '''';
      end;
      Next;
    end;
  end;
  if xDateString = '' then begin
    Screen.Cursor := crDefault;
    Application.MessageBox('검색조건에 맞는 요일이 존재하지 않습니다', '확인', MB_OK);
    cmbbxKind.SetFocus;
    Exit;
  end;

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
    grdMain.ColCount := (RecordCount * 9) + 1;
    xBranchString := '';
    for i := 0 to RecordCount-1 do begin
      if Length(xBranchString) = 0 then begin
        xBranchString := xBranchString + '''' + FieldByName('Branchcode').AsString + '''';
      end else begin
        xBranchString := xBranchString + ',''' + FieldByName('Branchcode').AsString + '''';
      end;
      grdMain.Cells[i*9+1, 0] := FieldByName('NickName').AsString;
      Next;
    end;
    //-showmessage(xBranchString);
    if xBranchString = '' then begin
      grdMain.EndUpdate;
      Application.MessageBox('검색조건에 맞는 자료가 존재하지 않습니다', '확인', MB_OK);
      cmbbxKind.SetFocus;
      Exit;
    end;

    for i := 1 to RecordCount-1 do begin
      grdMain.MergeCells(i*9+1, 0, 9, 1);
      grdMain.MergeCells(i*9+9, 1, 1, 2);

      grdMain.MergeCells(i*9+1, 1, 2, 1);
      grdMain.MergeCells(i*9+3, 1, 2, 1);
      grdMain.MergeCells(i*9+5, 1, 2, 1);
      grdMain.MergeCells(i*9+7, 1, 2, 1);
      grdMain.Cells[i*9+1, 1] := '고객수';
      grdMain.Cells[i*9+3, 1] := '판매수량';
      grdMain.Cells[i*9+5, 1] := '판매금액(정가)';
      grdMain.Cells[i*9+7, 1] := '판매금액';
      grdMain.Cells[i*9+9, 1] := '객단가';

      grdMain.Cells[i*9+1, 2] := '고객수';
      grdMain.Cells[i*9+2, 2] := '(%)';
      grdMain.Cells[i*9+3, 2] := '수량';
      grdMain.Cells[i*9+4, 2] := '(%)';
      grdMain.Cells[i*9+5, 2] := '금액';
      grdMain.Cells[i*9+6, 2] := '(%)';
      grdMain.Cells[i*9+7, 2] := '금액';
      grdMain.Cells[i*9+8, 2] := '(%)';

      grdMain.ColWidths[i*9+1] := grdMain.ColWidths[1];
      grdMain.ColWidths[i*9+2] := grdMain.ColWidths[2];
      grdMain.ColWidths[i*9+3] := grdMain.ColWidths[3];
      grdMain.ColWidths[i*9+4] := grdMain.ColWidths[4];
      grdMain.ColWidths[i*9+5] := grdMain.ColWidths[5];
      grdMain.ColWidths[i*9+6] := grdMain.ColWidths[6];
      grdMain.ColWidths[i*9+7] := grdMain.ColWidths[7];
      grdMain.ColWidths[i*9+8] := grdMain.ColWidths[8];
      grdMain.ColWidths[i*9+9] := grdMain.ColWidths[9];
    end;
  end;

  for i := 1 to grdMain.ColCount-1 do begin
    for j := 3 to grdMain.RowCount-1 do grdMain.Floats[i, j] := 0;
  end;

  grdMain.EndUpdate;

  Screen.Cursor := crSQLWait;

  SQLText := 'select branchcode, substr(sale_time,1,2) as sale_time, '
           + '  nvl(sum(sale_count),0) as sale_count, nvl(sum(sale_ea),0) as sale_ea, '
           + '  nvl(sum(dc_money),0) as dc_money, nvl(sum(sale_money),0) as sale_money '
           + 'from (select s.branchcode, s.pos_no, s.sale_time, s.salecode, sum(sd.ea) as sale_ea, '
           + '        sum(sd.ea * sd.dc_price) as dc_money, sum(sd.ea * sd.price) as sale_money, '
           + '        count(distinct sd.salecode) as sale_count '
           + '      from (select * from sale union all select * from tsale) s, '
           + '           (select * from salede union all select * from tsalede) sd, goods g '
           + '      where s.branchcode = sd.branchcode '
           + '        and s.pos_no = sd.pos_no '
           + '        and s.salecode = sd.salecode '
           + '        and s.cancel_flag = ''0'' '
           + '        and sd.salediv_flag in (''1'',''2'') '
           + '        and sd.goodscode = g.goodscode(+) ';
   if (MainForm.UserLevel3 <> 'N') then begin
    SQLText := SQLText
           + '        and s.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end else begin
    if cmbbxKind3.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '        and s.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
    end;
  end;
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  if cmbbxKind2.ItemIndex = 0 then begin
    SQLText := SQLText
           + '        and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' ';
  end else begin
    SQLText := SQLText
           + '        and s.sale_date in (' + xDateString + ') ';
  end;
  SQLText := SQLText
           + '      group by s.branchcode, s.pos_no, s.sale_time, s.salecode) '
           + 'group by branchcode, substr(sale_time,1,2) '
           + 'order by branchcode, sale_time ';
  //--showmessage(SQLText);
  with dm1.OraQuery6, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Screen.Cursor := crDefault;
    end else begin
      BeginUpdate;
      xBranch := '';
      BranchCnt := 1;
      for i := 1 to RecordCount do begin
        if xBranch = '' then xBranch := FieldByName('branchcode').AsString;
        if xBranch <> FieldByName('branchcode').AsString then begin
          xBranch := FieldByName('branchcode').AsString;
          BranchCnt := BranchCnt + 9;
        end;

        Case FieldByName('sale_time').AsInteger of
          00..09 : K := 3;
              10 : K := 4;
              11 : K := 5;
              12 : K := 6;
              13 : K := 7;
              14 : K := 8;
              15 : K := 9;
              16 : K := 10;
              17 : K := 11;
              18 : K := 12;
              19 : K := 13;
              20 : K := 14;
              21 : K := 15;
          22..24 : K := 16;
        end;

        n := BranchCnt;
        Floats[n, K] := Floats[n, K] + FieldByName('sale_count').AsCurrency;
        Floats[n+2, K] := Floats[n+2, K] + FieldByName('sale_ea').AsCurrency;
        Floats[n+4, K] := Floats[n+4, K] + FieldByName('sale_money').AsCurrency;
        Floats[n+6, K] := Floats[n+6, K] + FieldByName('dc_money').AsCurrency;
        //--Floats[9, K] := Floats[9, K] - Floats[9, K];
        //Floats[10,K] := Floats[10,K] + FieldByName('dc_money').AsCurrency;
        Next;
      end;
      EndUpdate;
    end;

    Cells[0,  RowCount-1] := '합 계';
    for i := 0 to RecordCnt-1 do begin
      Floats[i*9+1, RowCount-1] := ColumnSum(i*9+1, 3, RowCount-2);
      Floats[i*9+3, RowCount-1] := ColumnSum(i*9+3, 3, RowCount-2);
      Floats[i*9+5, RowCount-1] := ColumnSum(i*9+5, 3, RowCount-2);
      Floats[i*9+7, RowCount-1] := ColumnSum(i*9+7, 3, RowCount-2);
      Floats[i*9+9, RowCount-1] := ColumnSum(i*9+9, 3, RowCount-2);
    end;
    FloatingFooter.Invalidate;


    //--구성비
    for n := 0 to RecordCnt-1 do begin
      for i := 3 to RowCount-2 do begin
        if (Floats[n*9+1, i] = 0) or (Floats[n*9+7, i] = 0) then begin
          Cells[n*9+9, i] := '0';
        end else begin
          Cells[n*9+9, i] := FormatFloat('#,##0',(Floats[n*9+7, i] / Floats[n*9+1, i]));
        end;

        if (Floats[n*9+1, i] = 0) or (Floats[n*9+1, RowCount-1] = 0) then begin
          Cells[n*9+2, i] := '0';
        end else begin
          Cells[n*9+2, i] := FormatFloat('#,##0.00',((Floats[n*9+1, i] / Floats[n*9+1, RowCount-1]) * 100));
        end;
        if (Floats[n*9+3, i] = 0) or (Floats[n*9+3, RowCount-1] = 0) then begin
          Cells[n*9+4, i] := '0';
        end else begin
          Cells[n*9+4, i] := FormatFloat('#,##0.00',((Floats[n*9+3, i] / Floats[n*9+3, RowCount-1]) * 100));
        end;
        if (Floats[n*9+5, i] = 0) or (Floats[n*9+5, RowCount-1] = 0) then begin
          Cells[n*9+6, i] := '0';
        end else begin
          Cells[n*9+6, i] := FormatFloat('#,##0.00',((Floats[n*9+5, i] / Floats[n*9+5, RowCount-1]) * 100));
        end;
        if (Floats[n*9+7, i] = 0) or (Floats[n*9+7, RowCount-1] = 0) then begin
          Cells[n*9+8, i] := '0';
        end else begin
          Cells[n*9+8, i] := FormatFloat('#,##0.00',((Floats[n*9+7, i] / Floats[n*9+7, RowCount-1]) * 100));
        end;
      end;

      Floats[n*9+2, RowCount-1] := 100;
      Floats[n*9+4, RowCount-1] := 100;
      Floats[n*9+6, RowCount-1] := 100;
      Floats[n*9+8, RowCount-1] := 100;

      if (Floats[n*9+1, RowCount-1] = 0) or (Floats[n*9+7, RowCount-1] = 0) then begin
        Floats[n*9+9, RowCount-1] := 0;
      end else begin
        Floats[n*9+9, RowCount-1] := Floats[n*9+7, RowCount-1] / Floats[n*9+1, RowCount-1];
      end;
    end;
  end;

  grdMain.Row := 3;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM560.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM560.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM560.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    MergeCells(0, 0, 1, 3);
    MergeCells(1, 0, 9, 1);
    for i := 1 to 8 do if i mod 2 = 1 then MergeCells(i, 1, 2, 1);
    Cells[1, 0] := '종로본점';
    Cells[1, 1] := '고객수';
    Cells[3, 1] := '판매수량';
    Cells[5, 1] := '판매금액(정가)';
    Cells[7, 1] := '판매금액';
    Cells[9, 1] := '객단가';

    Cells[1, 2] := '고객수';
    Cells[2, 2] := '(%)';
    Cells[3, 2] := '수량';
    Cells[4, 2] := '(%)';
    Cells[5, 2] := '금액';
    Cells[6, 2] := '(%)';
    Cells[7, 2] := '금액';
    Cells[8, 2] := '(%)';
    MergeCells(9, 1, 1, 2);
  end;

  SQLText := 'select * from branch where branchcode = ''' + mainForm.UserBranchCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    grdMain.Cells[1, 0] := FieldByName('NickName').AsString;
  end;

  nIndex := 0;
  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind.ItemIndex := 0;
  end;

  cmbbxKind2.ItemIndex := 0;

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
    cmbbxKind2.Left := cmbbxKind3.Left;
  end else begin
    cmbbxKind3.Visible := True;
    cmbbxKind3.Enabled := True;
  end;
end;

procedure TBM560.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM560.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  cmbbxKind.ItemIndex := 0;
  dtpFromDate.SetFocus;
  RecordCnt := 1;
end;

procedure TBM560.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
var
  i : integer;
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0..2]) then HAlign := taCenter;
  for i := 0 to RecordCnt do begin
    if (ARow > 2) and (ACol in [i*9+1, i*9+3, i*9+5, i*9+7, i*9+9]) then HAlign := taRightJustify;
    if (ARow > 2) and (ACol in [i*9+2, i*9+4, i*9+6, i*9+8]) then HAlign := taCenter;
  end;
end;

end.
