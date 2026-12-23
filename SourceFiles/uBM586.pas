unit uBM586;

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
  TBM586 = class(TForm)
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
    grdSummary: TAdvStringGrid;
    Label4: TLabel;
    Report586: TfrxReport;
    StringDS586: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    Label5: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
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
  BM586: TBM586;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM586.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..10] then Format.Format := '#,##0';
  //--if GridCol in [14, 17] then Format.Format := '#0.00';
end;

procedure TBM586.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1] then ExportCellAsString := True;
  if GridCol in [2..10] then ExportCellAsString := False;
end;

procedure TBM586.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM586.btnExcelClick(Sender: TObject);
var
  i : integer;
begin
  if grdMain.Cells[2, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport3(grdSummary, grdMain, AdvGridExcelIO1, '요일별 매출분석현황');
  grdMain.SetFocus;
end;

procedure TBM586.btnFindClick(Sender: TObject);
var
  xFromDate, xToDate : string;
  i, j, k, SumDays : integer;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;

  for i := 2 to 8 do grdMain.Floats[i, 1] := 0;
  for i := 2 to 10 do begin
    for j := 2 to 57 do grdMain.Floats[i, j] := 0;
  end;
  for i := 2 to 10 do begin
    for j := 0 to 3 do grdSummary.Floats[i, j] := 0;
  end;

  SumDays := 0;
  for i := 0 to StrToInt(FloatToStr(Trunc(dtpToDate.Date) - Trunc(dtpFromDate.Date))) do begin
    Case DayOfWeek(dtpFromDate.Date+i) of
      1 : grdMain.Floats[2, 1] := grdMain.Floats[2, 1] + 1;
      2 : grdMain.Floats[3, 1] := grdMain.Floats[3, 1] + 1;
      3 : grdMain.Floats[4, 1] := grdMain.Floats[4, 1] + 1;
      4 : grdMain.Floats[5, 1] := grdMain.Floats[5, 1] + 1;
      5 : grdMain.Floats[6, 1] := grdMain.Floats[6, 1] + 1;
      6 : grdMain.Floats[7, 1] := grdMain.Floats[7, 1] + 1;
      7 : grdMain.Floats[8, 1] := grdMain.Floats[8, 1] + 1;
    end;
    Inc(SumDays);
  end;

  SQLText := 'select substr(sale_time,1,2) as sale_time, '
           + '  sum(decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''1'',sale_ea,0)) as quty0, '
           + '  sum(decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''2'',sale_ea,0)) as quty1, '
           + '  sum(decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''3'',sale_ea,0)) as quty2, '
           + '  sum(decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''4'',sale_ea,0)) as quty3, '
           + '  sum(decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''5'',sale_ea,0)) as quty4, '
           + '  sum(decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''6'',sale_ea,0)) as quty5, '
           + '  sum(decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''7'',sale_ea,0)) as quty6, '
           + '  sum(decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''1'',sale_money,0)) as money0, '
           + '  sum(decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''2'',sale_money,0)) as money1, '
           + '  sum(decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''3'',sale_money,0)) as money2, '
           + '  sum(decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''4'',sale_money,0)) as money3, '
           + '  sum(decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''5'',sale_money,0)) as money4, '
           + '  sum(decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''6'',sale_money,0)) as money5, '
           + '  sum(decode(to_Char(To_date(sale_date,''YYYY-MM-DD''),''D''),''7'',sale_money,0)) as money6, '
           + '  decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''1'',sum(sale_count),0) as mem0, '
           + '  decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''2'',sum(sale_count),0) as mem1, '
           + '  decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''3'',sum(sale_count),0) as mem2, '
           + '  decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''4'',sum(sale_count),0) as mem3, '
           + '  decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''5'',sum(sale_count),0) as mem4, '
           + '  decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''6'',sum(sale_count),0) as mem5, '
           + '  decode(to_char(to_date(sale_date,''YYYY-MM-DD''),''D''),''7'',sum(sale_count),0) as mem6 '
           + 'from (select s.branchcode, s.sale_date, s.pos_no, s.sale_time, s.salecode, '
           + '        sum(sd.ea) as sale_ea, sum(sd.ea * sd.dc_price) as sale_money, '
           + '        count(distinct sd.salecode) as sale_count '
           + '      from sale s, salede sd '
           + '      where s.branchcode = sd.branchcode '
           + '        and s.pos_no = sd.pos_no '
           + '        and s.salecode = sd.salecode '
           + '        and s.cancel_flag = ''0'' '
           + '        and sd.salediv_flag <> ''4'' '
           + '        and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' '
           + '      group by s.branchcode, s.sale_date, s.pos_no, s.sale_time, s.salecode '
           + '     union all '
           + '      select s.branchcode, s.sale_date, s.pos_no, s.sale_time, s.salecode, '
           + '        sum(sd.ea) as sale_ea, sum(sd.ea * sd.dc_price) as sale_money, '
           + '        count(distinct sd.salecode) as sale_count '
           + '      from tsale s, tsalede sd '
           + '       where s.branchcode = sd.branchcode '
           + '         and s.pos_no = sd.pos_no '
           + '         and s.salecode = sd.salecode '
           + '         and s.cancel_flag = ''0'' '
           + '         and sd.salediv_flag <> ''4'' '
           + '         and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' '
           + '      group by s.branchcode, s.sale_date, s.pos_no, s.sale_time, s.salecode '
           + '     ) ';
  if not ((MainForm.UserLevel3 = 'N') and (cmbbxBranch.ItemIndex = 0)) then begin
    SQLText := SQLText
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    end;
  SQLText := SQLText
           + 'group by sale_date, substr(sale_time,1,2) ';
  with dm1.OraQuery4, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Case FieldByName('sale_time').AsInteger of
          00..09 : K := 2;
              10 : K := 6;
              11 : K := 10;
              12 : K := 14;
              13 : K := 18;
              14 : K := 22;
              15 : K := 26;
              16 : K := 30;
              17 : K := 34;
              18 : K := 38;
              19 : K := 42;
              20 : K := 46;
              21 : K := 50;
          22..24 : K := 54;
        end;
        Floats[2, K] := Floats[2, K] + FieldByName('money0').AsCurrency;
        Floats[3, K] := Floats[3, K] + FieldByName('money1').AsCurrency;
        Floats[4, K] := Floats[4, K] + FieldByName('money2').AsCurrency;
        Floats[5, K] := Floats[5, K] + FieldByName('money3').AsCurrency;
        Floats[6, K] := Floats[6, K] + FieldByName('money4').AsCurrency;
        Floats[7, K] := Floats[7, K] + FieldByName('money5').AsCurrency;
        Floats[8, K] := Floats[8, K] + FieldByName('money6').AsCurrency;
        Floats[10,K] := RowSum(K, 2, 8);
        Cells[9,  K] := FormatFloat('#,##0', Floats[10, K] / SumDays);

        Floats[2, K+1] := Floats[2, K+1] + FieldByName('quty0').AsCurrency;
        Floats[3, K+1] := Floats[3, K+1] + FieldByName('quty1').AsCurrency;
        Floats[4, K+1] := Floats[4, K+1] + FieldByName('quty2').AsCurrency;
        Floats[5, K+1] := Floats[5, K+1] + FieldByName('quty3').AsCurrency;
        Floats[6, K+1] := Floats[6, K+1] + FieldByName('quty4').AsCurrency;
        Floats[7, K+1] := Floats[7, K+1] + FieldByName('quty5').AsCurrency;
        Floats[8, K+1] := Floats[8, K+1] + FieldByName('quty6').AsCurrency;
        Floats[10,K+1] := RowSum(K+1, 2, 8);
        Cells[9,  K+1] := FormatFloat('#,##0', Floats[10, K+1] / SumDays);

        Floats[2, K+2] := Floats[2, K+2] + FieldByName('mem0').AsCurrency;
        Floats[3, K+2] := Floats[3, K+2] + FieldByName('mem1').AsCurrency;
        Floats[4, K+2] := Floats[4, K+2] + FieldByName('mem2').AsCurrency;
        Floats[5, K+2] := Floats[5, K+2] + FieldByName('mem3').AsCurrency;
        Floats[6, K+2] := Floats[6, K+2] + FieldByName('mem4').AsCurrency;
        Floats[7, K+2] := Floats[7, K+2] + FieldByName('mem5').AsCurrency;
        Floats[8, K+2] := Floats[8, K+2] + FieldByName('mem6').AsCurrency;
        Floats[10,K+2] := RowSum(K+2, 2, 8);
        Cells[9,  K+2] := FormatFloat('#,##0', Floats[10, K+2] / SumDays);

        grdSummary.BeginUpdate;
        grdSummary.Floats[2, 0] := grdSummary.Floats[2, 0] + FieldByName('money0').AsCurrency;
        grdSummary.Floats[3, 0] := grdSummary.Floats[3, 0] + FieldByName('money1').AsCurrency;
        grdSummary.Floats[4, 0] := grdSummary.Floats[4, 0] + FieldByName('money2').AsCurrency;
        grdSummary.Floats[5, 0] := grdSummary.Floats[5, 0] + FieldByName('money3').AsCurrency;
        grdSummary.Floats[6, 0] := grdSummary.Floats[6, 0] + FieldByName('money4').AsCurrency;
        grdSummary.Floats[7, 0] := grdSummary.Floats[7, 0] + FieldByName('money5').AsCurrency;
        grdSummary.Floats[8, 0] := grdSummary.Floats[8, 0] + FieldByName('money6').AsCurrency;
        grdSummary.Floats[10,0] := grdSummary.RowSum(0, 2, 8);
        grdSummary.Cells[9,  0] := FormatFloat('#,##0', grdSummary.Floats[10, 0] / SumDays);

        grdSummary.Floats[2, 1] := grdSummary.Floats[2, 1] + FieldByName('quty0').AsCurrency;
        grdSummary.Floats[3, 1] := grdSummary.Floats[3, 1] + FieldByName('quty1').AsCurrency;
        grdSummary.Floats[4, 1] := grdSummary.Floats[4, 1] + FieldByName('quty2').AsCurrency;
        grdSummary.Floats[5, 1] := grdSummary.Floats[5, 1] + FieldByName('quty3').AsCurrency;
        grdSummary.Floats[6, 1] := grdSummary.Floats[6, 1] + FieldByName('quty4').AsCurrency;
        grdSummary.Floats[7, 1] := grdSummary.Floats[7, 1] + FieldByName('quty5').AsCurrency;
        grdSummary.Floats[8, 1] := grdSummary.Floats[8, 1] + FieldByName('quty6').AsCurrency;
        grdSummary.Floats[10,1] := grdSummary.RowSum(1, 2, 8);
        grdSummary.Cells[9,  1] := FormatFloat('#,##0', grdSummary.Floats[10, 1] / SumDays);

        grdSummary.Floats[2, 2] := grdSummary.Floats[2, 2] + FieldByName('mem0').AsCurrency;
        grdSummary.Floats[3, 2] := grdSummary.Floats[3, 2] + FieldByName('mem1').AsCurrency;
        grdSummary.Floats[4, 2] := grdSummary.Floats[4, 2] + FieldByName('mem2').AsCurrency;
        grdSummary.Floats[5, 2] := grdSummary.Floats[5, 2] + FieldByName('mem3').AsCurrency;
        grdSummary.Floats[6, 2] := grdSummary.Floats[6, 2] + FieldByName('mem4').AsCurrency;
        grdSummary.Floats[7, 2] := grdSummary.Floats[7, 2] + FieldByName('mem5').AsCurrency;
        grdSummary.Floats[8, 2] := grdSummary.Floats[8, 2] + FieldByName('mem6').AsCurrency;
        grdSummary.Floats[10,2] := grdSummary.RowSum(2, 2, 8);
        grdSummary.Cells[9,  2] := FormatFloat('#,##0', grdSummary.Floats[10, 2] / SumDays);
        grdSummary.EndUpdate;

        Next;
      end;
      for i := 2 to 10 do begin
        for k := 0 to 13 do begin
          if Floats[i, k*4+2] = 0 then begin
            Cells[i, k*4+5] := '0.00';
          end else begin
            Cells[i, k*4+5] := FormatFloat('#,##0.00', (Floats[i, k*4+2] / grdSummary.Floats[i, 0]) * 100);
          end;
        end;
      end;
      EndUpdate;
      grdSummary.BeginUpdate;
      for i := 2 to 8 do begin
        if grdSummary.Floats[i, 0] = 0 then begin
          grdSummary.Cells[i, 3] := '0.00';
        end else begin
          grdSummary.Cells[i, 3] := FormatFloat('#,##0.00', (grdSummary.Floats[i, 0] / grdSummary.Floats[10, 0])*100);
        end;
      end;
      grdSummary.Cells[9, 3] := '100';
      grdSummary.Cells[10,3] := '100';
      grdSummary.EndUpdate;
    end;
  end;
  grdMain.Row := 2;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM586.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM586.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM586.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    MergeCells(0,0,1,2);
    Cells[1,1] := '판매일수';
    Cells[0,2] := '10시이전';
    Cells[0,6] := '10:00 ~ 11:00';
    Cells[0,10] := '11:00 ~ 12:00';
    Cells[0,14] := '12:00 ~ 13:00';
    Cells[0,18] := '13:00 ~ 14:00';
    Cells[0,22] := '14:00 ~ 15:00';
    Cells[0,26] := '15:00 ~ 16:00';
    Cells[0,30] := '16:00 ~ 17:00';
    Cells[0,34] := '17:00 ~ 18:00';
    Cells[0,38] := '18:00 ~ 19:00';
    Cells[0,42] := '19:00 ~ 20:00';
    Cells[0,46] := '20:00 ~ 21:00';
    Cells[0,50] := '21:00 ~ 22:00';
    Cells[0,54] := '22시이후';
    MergeCells(9,0,1,2);
    MergeCells(10,0,1,2);
    for i := 0 to 13 do begin
      Cells[1,2+I*4] := '판매금액';
      Cells[1,3+I*4] := '판매수량';
      Cells[1,4+i*4] := '고 객 수';
      Cells[1,5+i*4] := '구 성 비';
      MergeCells(0,2+I*4,1,4);
    end;
  end;
  with grdSummary do begin
    MergeCells(0,0,1,4);
    Cells[0,0] := '합   계';
    Cells[1,0] := '판매금액';
    Cells[1,1] := '판매수량';
    Cells[1,2] := '고 객 수';
    Cells[1,3] := '구 성 비';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM586.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM586.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM586.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol in [0, 1]) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [2..10]) then HAlign := taRightJustify;
end;

procedure TBM586.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (grdMain.Cells[1, ARow] = '구 성 비') and (ACol > 1) then ABrush.Color := clInfoBk ;
end;

procedure TBM586.grdSummaryGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ACol in [0, 1] then HAlign := taCenter;
  if ACol in [2..10] then HAlign := taRightJustify;
end;

end.
