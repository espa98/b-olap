unit uBM587;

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
  TBM587 = class(TForm)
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
    cmbbxBranch: TComboBox;
    cmbbxKind: TComboBox;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    Label4: TLabel;
    cmbbxKind2: TComboBox;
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
  BM587: TBM587;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM587.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1, 3, 5, 7, 9, 11] then Format.Format := '#,##0';
  if GridCol in [2, 4, 6, 8, 10] then Format.Format := '#0.00';
end;

procedure TBM587.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..11] then ExportCellAsString := False;
end;

procedure TBM587.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM587.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '시간대별 매출분석현황');
  grdMain.SetFocus;
end;

procedure TBM587.btnFindClick(Sender: TObject);
var
  i, j, k : integer;
  xDateString, xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  grdMain.BeginUpdate;
  for i := 1 to 11 do begin
    for j := 2 to 15 do grdMain.Floats[i, j] := 0;
  end;
  grdMain.EndUpdate;

  SQLText := 'select distinct sale_date, to_char(to_date(sale_date,''YYYY-MM-DD''),''D'') as sday '
           + 'from (select * from sale union all select * from tsale) '
           + 'where sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
    SQLText := SQLText
           + '  and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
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

  Screen.Cursor := crSQLWait;

  SQLText := 'select substr(sale_time,1,2) as sale_time, '
           + '  nvl(sum(sale_count),0) as sale_count, nvl(sum(sale_ea),0) as sale_ea, '
           + '  nvl(sum(dc_money),0) as dc_money, nvl(sum(sale_money),0) as sale_money '
           + 'from (select s.branchcode, s.pos_no, s.sale_time, s.salecode, sum(sd.ea) as sale_ea, '
           + '        sum(sd.ea * sd.dc_price) as dc_money, sum(sd.ea * sd.price) as sale_money, '
           + '        count(distinct (sd.pos_no||sd.salecode)) as sale_count '
           + '      from (select * from sale union all select * from tsale) s, '
           + '           (select * from salede union all select * from tsalede) sd, goods g '
           + '      where s.branchcode = sd.branchcode '
           + '        and s.pos_no = sd.pos_no '
           + '        and s.salecode = sd.salecode '
           + '        and s.cancel_flag = ''0'' '
           + '        and sd.salediv_flag in (''1'',''2'') '
           + '        and sd.goodscode = g.goodscode(+) ';
  if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
    SQLText := SQLText
           + '        and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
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
           + 'group by substr(sale_time,1,2) ';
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
    for i := 1 to RecordCount do begin
      Case FieldByName('sale_time').AsInteger of
        00..09 : K := 2;
            10 : K := 3;
            11 : K := 4;
            12 : K := 5;
            13 : K := 6;
            14 : K := 7;
            15 : K := 8;
            16 : K := 9;
            17 : K := 10;
            18 : K := 11;
            19 : K := 12;
            20 : K := 13;
            21 : K := 14;
        22..24 : K := 15;
      end;
      Floats[1, K] := Floats[1, K] + FieldByName('sale_count').AsCurrency;
      Floats[3, K] := Floats[3, K] + FieldByName('sale_ea').AsCurrency;
      Floats[5, K] := Floats[5, K] + FieldByName('sale_money').AsCurrency;
      Floats[9, K] := Floats[9, K] + FieldByName('dc_money').AsCurrency;
      Floats[7, K] := Floats[5, K] - Floats[9, K];
      //Floats[10,K] := Floats[10,K] + FieldByName('dc_money').AsCurrency;
      Next;
    end;
    EndUpdate;
    end;

    Cells[0,  RowCount-1] := '합 계';
    Floats[1, RowCount-1] := ColumnSum(1, 2, RowCount-2);
    Floats[3, RowCount-1] := ColumnSum(3, 2, RowCount-2);
    Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
    Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
    FloatingFooter.Invalidate;

    //--구성비
    for i := 2 to RowCount-2 do begin
      if (Floats[1, i] = 0) or (Floats[9, i] = 0) then begin
        Cells[11, i] := '0';
      end else begin
        Cells[11, i] := FormatFloat('#,##0',(Floats[9, i] / Floats[1, i]));
      end;
      if (Floats[1, i] = 0) or (Floats[1, RowCount-1] = 0) then begin
        Cells[2, i] := '0';
      end else begin
        Cells[2, i] := FormatFloat('#,##0.00',((Floats[1, i] / Floats[1, RowCount-1]) * 100));
      end;
      if (Floats[3, i] = 0) or (Floats[3, RowCount-1] = 0) then begin
        Cells[4, i] := '0';
      end else begin
        Cells[4, i] := FormatFloat('#,##0.00',((Floats[3, i] / Floats[3, RowCount-1]) * 100));
      end;
      if (Floats[5, i] = 0) or (Floats[5, RowCount-1] = 0) then begin
        Cells[6, i] := '0';
      end else begin
        Cells[6, i] := FormatFloat('#,##0.00',((Floats[5, i] / Floats[5, RowCount-1]) * 100));
      end;

      //--할인율
      if (Floats[5, i] = 0) or (Floats[7, i] = 0) then begin
        Cells[8, i] := '0';
      end else begin
        Cells[8, i] := FormatFloat('#,##0.00',((Floats[7, i] / Floats[5, i]) * 100));
      end;
      if (Floats[9, i] = 0) or (Floats[9, RowCount-1] = 0) then begin
        Cells[10, i] := '0';
      end else begin
        Cells[10, i] := FormatFloat('#,##0.00',((Floats[9, i] / Floats[9, RowCount-1]) * 100));
      end;
    end;

    Floats[2, RowCount-1] := 100;
    Floats[4, RowCount-1] := 100;
    Floats[6, RowCount-1] := 100;
    Floats[10,RowCount-1] := 100;

    //--객단가
    if (Floats[1, RowCount-1] = 0) or (Floats[9, RowCount-1] = 0) then begin
      Floats[11, RowCount-1] := 0;
    end else begin
      Floats[11, RowCount-1] := Floats[9, RowCount-1] / Floats[1, RowCount-1];
    end;

    //--할인율
    for i := 2 to RowCount-1 do begin
      if (Floats[5, i] = 0) or (Floats[7, i] = 0) then begin
        Cells[8, i] := '0';;
      end else begin
        Cells[8, i] := FormatFloat('#,##0.00',((Floats[7, i] / Floats[5, i]) * 100));
      end;
    end;
  end;
  grdMain.Row := 2;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM587.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM587.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM587.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    MergeCells(0, 0, 1, 2);
    for i := 1 to 10 do if i mod 2 = 1 then MergeCells(i, 0, 2, 1);
    Cells[1, 1] := '고객수';
    Cells[2, 1] := '(%)';
    Cells[3, 1] := '수량';
    Cells[4, 1] := '(%)';
    Cells[5, 1] := '금액';
    Cells[6, 1] := '(%)';
    Cells[7, 1] := '금액';
    Cells[8, 1] := '(%)';
    Cells[9, 1] := '금액';
    Cells[10,1] := '(%)';
    MergeCells(11, 0, 1, 2);
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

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
end;

procedure TBM587.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM587.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  cmbbxKind.ItemIndex := 0;
  dtpFromDate.SetFocus;
end;

procedure TBM587.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1, 3, 5, 7, 9, 11]) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [2, 4, 6, 8, 10]) then HAlign := taCenter;
end;

end.
