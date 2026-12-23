unit uBM9910;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton, System.DateUtils,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass;

type
  TBM9910 = class(TForm)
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
    Label5: TLabel;
    dtpFromDateX: TDateTimePicker;
    Label6: TLabel;
    dtpToDateX: TDateTimePicker;
    cmbbxBranchX: TComboBox;
    Label7: TLabel;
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
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM9910: TBM9910;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM9910.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1, 3, 5, 7, 9, 10, 12, 14, 16, 17, 19] then Format.Format := '#,##0';
  if GridCol in [2, 4, 6, 8, 11, 13, 15, 18, 20] then Format.Format := '#0.00';
end;

procedure TBM9910.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..11] then ExportCellAsString := False;
end;

procedure TBM9910.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM9910.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매출분석 대비 시간대별현황');
  grdMain.SetFocus;
end;

procedure TBM9910.btnFindClick(Sender: TObject);
var
  i, j, k : integer;
  xDateString, xFromDate, xToDate, xFromDateX, xToDateX : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);
  xFromDateX := FormatDateTime('yyyymmdd', dtpFromDateX.Date);
  xToDateX := FormatDateTime('yyyymmdd', dtpToDateX.Date);

  grdMain.Cells[1, 0] := '조회기간 : ' + FormatDateTime('yyyy-mm-dd', dtpFromDate.Date) + ' ~ ' + FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
  grdMain.Cells[10,0] := '대비기간 : ' + FormatDateTime('yyyy-mm-dd', dtpFromDateX.Date) + ' ~ ' + FormatDateTime('yyyy-mm-dd', dtpToDateX.Date);

  grdMain.BeginUpdate;
  for i := 1 to 20 do begin
    for j := 2 to 15 do grdMain.Floats[i, j] := 0;
  end;
  grdMain.EndUpdate;

  Screen.Cursor := crSQLWait;
  SQLText := 'select substr(sale_time,1,2) as sale_time, '
           + '  nvl(count(distinct sale_cnt1),0) as sale_count, nvl(sum(sale_ea1),0) as sale_ea, '
           + '  nvl(sum(dc_money1),0) as dc_money, nvl(sum(sale_money1),0) as sale_money, '
           + '  nvl(count(distinct sale_cnt2),0) as sale_count2, nvl(sum(sale_ea2),0) as sale_ea2, '
           + '  nvl(sum(dc_money2),0) as dc_money2, nvl(sum(sale_money2),0) as sale_money2 '
           + 'from (select s.branchcode, s.sale_time, '
           + '        sd.ea as sale_ea1, (sd.sale_money) as dc_money1, (sd.ea * sd.price) as sale_money1, '
           + '       (s.pos_no||s.salecode) as sale_cnt1, '
           + '        0 as sale_ea2, 0 as dc_money2, 0 as sale_money2, '''' as sale_cnt2 '
           + '      from (select * from sale union all select * from tsale) s, '
           + '           (select * from salede union all select * from tsalede) sd, goods g '
           + '      where s.branchcode = sd.branchcode '
           + '        and s.pos_no = sd.pos_no '
           + '        and s.salecode = sd.salecode '
           + '        and s.cancel_flag = ''0'' '
           + '        and sd.salediv_flag in (''1'',''2'') '
           + '        and sd.goodscode = g.goodscode(+) '
           + '        and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' '
           + '        and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '     union all '
           + '      select s.branchcode, s.sale_time, '
           + '        0 as sale_ea1, 0 as dc_money1, 0 as sale_money1, '''' as sale_cnt1, '
           + '        sd.ea as sale_ea2, (sd.sale_money) as dc_money2, (sd.ea * sd.price) as sale_money2, '
           + '        (s.pos_no||s.salecode) as sale_cnt2 '
           + '      from (select * from sale union all select * from tsale) s, '
           + '           (select * from salede union all select * from tsalede) sd, goods g '
           + '      where s.branchcode = sd.branchcode '
           + '        and s.pos_no = sd.pos_no '
           + '        and s.salecode = sd.salecode '
           + '        and s.cancel_flag = ''0'' '
           + '        and sd.salediv_flag in (''1'',''2'') '
           + '        and sd.goodscode = g.goodscode(+) '
           + '        and s.sale_date between ''' + xFromDateX + ''' and ''' + xToDateX +''' '
           + '        and s.branchcode = ''' + IntToStr(Integer(cmbbxBranchX.Items.Objects[cmbbxBranchX.ItemIndex])) + ''' ';
  if cmbbxKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '      ) '
           + 'group by substr(sale_time,1,2) '
           + 'order by sale_time ';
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
        Floats[5, K] := Floats[5, K] + FieldByName('dc_money').AsCurrency;

        Floats[10,K] := Floats[10,K] + FieldByName('sale_count2').AsCurrency;
        Floats[12,K] := Floats[12,K] + FieldByName('dc_money2').AsCurrency;

        Floats[17,K] := Floats[5,K] - Floats[12,K];
        Next;
      end;

      Floats[7, 2] := Floats[5, 2];
      Floats[14,2] := Floats[12,2];
      Floats[19,2] := Floats[17,2];
      for i := 3 to RowCount-2 do begin
        Floats[7, i] := Floats[7, i-1] + Floats[5, i];
        Floats[14,i] := Floats[14,i-1] + Floats[12,i];
        Floats[19,i] := Floats[19,i-1] + Floats[17,i];
      end;
      EndUpdate;
    end;

    Cells[0,  RowCount-1] := '합 계';
    Floats[1, RowCount-1] := ColumnSum(1, 2, RowCount-2);
    Floats[3, RowCount-1] := ColumnSum(3, 2, RowCount-2);
    Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[7, RowCount-1] := Floats[5, RowCount-1];
    Floats[10, RowCount-1] := ColumnSum(10, 2, RowCount-2);
    Floats[12, RowCount-1] := ColumnSum(12, 2, RowCount-2);
    Floats[14, RowCount-1] := Floats[12, RowCount-1];
    Floats[17, RowCount-1] := ColumnSum(17, 2, RowCount-2);
    Floats[19, RowCount-1] := Floats[17, RowCount-1];
    FloatingFooter.Invalidate;

    for i := 2 to RowCount-2 do begin
      //--구성비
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

      if (Floats[7, i] = 0) or (Floats[7, RowCount-1] = 0) then begin
        Cells[8, i] := '0';
      end else begin
        Cells[8, i] := FormatFloat('#,##0.00',((Floats[7, i] / Floats[7, RowCount-1]) * 100));
      end;

      //--객단가
      if (Floats[1, i] = 0) or (Floats[5, i] = 0) then begin
        Floats[9, i] := 0;
      end else begin
        Floats[9, i] := Floats[5, i] / Floats[1, i];
      end;

      //--대비지점
      if (Floats[10, i] = 0) or (Floats[10, RowCount-1] = 0) then begin
        Cells[11, i] := '0';
      end else begin
        Cells[11, i] := FormatFloat('#,##0.00',((Floats[10, i] / Floats[10, RowCount-1]) * 100));
      end;
      if (Floats[12, i] = 0) or (Floats[12, RowCount-1] = 0) then begin
        Cells[13, i] := '0';
      end else begin
        Cells[13, i] := FormatFloat('#,##0.00',((Floats[12, i] / Floats[12, RowCount-1]) * 100));
      end;
      if (Floats[14, i] = 0) or (Floats[14, RowCount-1] = 0) then begin
        Cells[15, i] := '0';
      end else begin
        Cells[15, i] := FormatFloat('#,##0.00',((Floats[14, i] / Floats[14, RowCount-1]) * 100));
      end;
      //--객단가
      if (Floats[10, i] = 0) or (Floats[12, i] = 0) then begin
        Cells[16, i] := '0';
      end else begin
        Cells[16, i] := FormatFloat('#,##0',(Floats[12, i] / Floats[10, i]));
      end;


      //--증감현황
      if (Floats[5, i] = 0) or (Floats[12, i] = 0) then begin
        Cells[18, i] := '0';
      end else begin
        Cells[18, i] := FormatFloat('#,##0.00',((Floats[5, i] / Floats[12, i]) * 100) - 100);
      end;
      if (Floats[7, i] = 0) or (Floats[14, i] = 0) then begin
        Cells[20, i] := '0';
      end else begin
        Cells[20, i] := FormatFloat('#,##0.00',((Floats[7, i] / Floats[14, i]) * 100) - 100);
      end;
    end;

    if (Floats[5, RowCount-1] = 0) or (Floats[12, RowCount-1] = 0) then begin
      Cells[18, RowCount-1] := '0';
    end else begin
      Cells[18, RowCount-1] := FormatFloat('#,##0.00',((Floats[5, RowCount-1] / Floats[12, RowCount-1]) * 100) - 100);
      Cells[20, RowCount-1] := Cells[18, RowCount-1];
    end;

    Floats[2, RowCount-1] := 100;
    Floats[4, RowCount-1] := 100;
    Floats[6, RowCount-1] := 100;
    Floats[8, RowCount-1] := 100;
    Floats[11,RowCount-1] := 100;
    Floats[13,RowCount-1] := 100;
    Floats[15,RowCount-1] := 100;

    //--객단가 합
    if (Floats[1, RowCount-1] = 0) or (Floats[5, RowCount-1] = 0) then begin
      Floats[9, RowCount-1] := 0;
    end else begin
      Floats[9, RowCount-1] := Floats[5, RowCount-1] / Floats[1, RowCount-1];
    end;
    if (Floats[10, RowCount-1] = 0) or (Floats[12, RowCount-1] = 0) then begin
      Floats[16, RowCount-1] := 0;
    end else begin
      Floats[16, RowCount-1] := Floats[12, RowCount-1] / Floats[10, RowCount-1];
    end;

    //--할인율
    {
    for i := 2 to RowCount-1 do begin
      if (Floats[5, i] = 0) or (Floats[7, i] = 0) then begin
        Cells[8, i] := '0';;
      end else begin
        Cells[8, i] := FormatFloat('#,##0.00',((Floats[7, i] / Floats[5, i]) * 100));
      end;
    end;
    }
  end;
  grdMain.Row := 2;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM9910.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM9910.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM9910.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    MergeCells(0, 0, 1, 2);

    MergeCells(1, 0, 9, 1);
    Cells[1, 1] := '고객수';
    Cells[2, 1] := '(%)';
    Cells[3, 1] := '수량';
    Cells[4, 1] := '(%)';
    Cells[5, 1] := '매출금액';
    Cells[6, 1] := '(%)';
    Cells[7, 1] := '누계금액';
    Cells[8, 1] := '(%)';
    Cells[9, 1] := '객단가';

    MergeCells(10, 0, 7, 1);
    Cells[10, 1] := '고객수';
    Cells[11, 1] := '(%)';
    Cells[12, 1] := '매출금액';
    Cells[13,1] := '(%)';
    Cells[14, 1] := '누계금액';
    Cells[15,1] := '(%)';
    Cells[16, 1] := '객단가';

    MergeCells(17, 0, 4, 1);
    Cells[17,1] := '매출금액';
    Cells[18,1] := '(%)';
    Cells[19,1] := '누계금액';
    Cells[20,1] := '(%)';
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  cmbbxBranchX.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    cmbbxBranchX.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
  cmbbxBranchX.ItemIndex := nIndex;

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
end;

procedure TBM9910.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM9910.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDateX.Date := IncYear(dtpFromDate.Date, -1);
  dtpToDateX.Date := IncYear(dtpToDate.Date, -1);
  cmbbxKind.ItemIndex := 0;

  grdMain.Cells[1, 0] := '조회기간 : ' + FormatDateTime('yyyy-mm-dd', dtpFromDate.Date) + ' ~ ' + FormatDateTime('yyyy-mm-dd', dtpToDate.Date);
  grdMain.Cells[10,0] := '대비기간 : ' + FormatDateTime('yyyy-mm-dd', dtpFromDateX.Date) + ' ~ ' + FormatDateTime('yyyy-mm-dd', dtpToDateX.Date);

  dtpFromDate.SetFocus;
end;

procedure TBM9910.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1, 3, 5, 7, 9, 10, 12, 14, 16, 17, 19]) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [2, 4, 6, 8, 11, 13, 15, 18, 20]) then HAlign := taCenter;
end;

procedure TBM9910.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
   if (ARow > 1) and (ARow < grdMain.RowCount-1) and (ACol in [5, 12, 17]) then ABrush.Color := clInfoBk;
   if (ARow > 1) and (ARow < grdMain.RowCount-1) and (ACol in [7, 14, 19]) then ABrush.Color := clInfoBk;  //--clMoneyGreen;
end;

end.
