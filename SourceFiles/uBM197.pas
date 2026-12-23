unit uBM197;

interface

uses
  GUnit,  tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass, Vcl.Samples.Spin;

type
  TBM197 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    DetailPanel: TPanel;
    Label3: TLabel;
    grdDetail1: TAdvStringGrid;
    Label4: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    dtpFromDate: TDateTimePicker;
    Label35: TLabel;
    dtpToDate: TDateTimePicker;
    Label9: TLabel;
    btnFind: TLMDButton;
    Label6: TLabel;
    Label2: TLabel;
    Report196: TfrxReport;
    StringDS196: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    Label8: TLabel;
    Label11: TLabel;
    cmbbxSelectBranch: TComboBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    xBranchStr : string;
  public
    { Public declarations }
  end;

var
  BM197: TBM197;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM197.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1, 2, 4, 6, 8, 10, 11, 13, 15, 17, 19, 20] then Format.Format := '#,##0';
  if GridCol in [3, 5, 7, 9, 12, 14, 16, 18] then Format.Format := '#0.00';
end;

procedure TBM197.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..20] then ExportCellAsString := False;
end;

procedure TBM197.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM197.btnExcelClick(Sender: TObject);
begin
  if grdDetail1.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail1, AdvGridExcelIO1);
  grdDetail1.SetFocus;
end;

procedure TBM197.btnFindClick(Sender: TObject);
var
  i, j, xBaseDay : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crsqlwait;
  grdDetail1.BeginUpdate;
  for i := 1 to 20 do begin
    for j := 2 to 9 do begin
      grdDetail1.Floats[i, j] := 0;
    end;
  end;
  grdDetail1.EndUpdate;

  SQLText := 'select sale_date, sale_day, '
           + '  sum(sale_count) as sale_count, sum(dc_money) as dc_money, '
           + '  sum(com_count) as com_count, sum(vip_count) as vip_count, sum(vvip_count) as vvip_count, '
           + '  sum(com_money) as com_money, sum(vip_money) as vip_money, sum(vvip_money) as vvip_money, '
           + '  sum(point_money0) as point_money0, sum(point_money1) as point_money1, sum(point_money2) as point_money2, '
           + '  sum(point_money4) as point_money4, sum(point_money9) as point_money9 '
           + 'from '
           + ' (select sale_date, '
           + '    to_char(to_date(sale_date,''yyyy-mm-dd''),''D'') as sale_day, '
           + '    count(salecode) as sale_count, sum(dc_money) as dc_money, '
           + '    0 as com_count, 0 as vip_count, 0 as vvip_count, '
           + '    0 as com_money, 0 as vip_money, 0 as vvip_money, '
           + '    0 as point_money0, 0 as point_money1, 0 as point_money2, 0 as point_money4, 0 as point_money9 '
           + '  from (select * from sale union all select * from tsale) '
           + '  where sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and cancel_flag = ''0'' ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '    and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '  group by sale_date '
           + ' union all '
           + '  select s.sale_date, '
           + '    to_char(to_date(sale_date,''yyyy-mm-dd''),''D'') as sale_day, '
           + '    0 as sale_count, 0 as dc_money, '
           + '    nvl(count(decode(m.div,''0'',s.salecode)),0) as com_count, '
           + '    nvl(count(decode(m.div,''1'',s.salecode)),0) as vip_count, '
           + '    nvl(count(decode(m.div,''2'',s.salecode)),0) as vvip_count, '
           + '    nvl(sum(decode(m.div,''0'',s.dc_money)),0) as com_money, '
           + '    nvl(sum(decode(m.div,''1'',s.dc_money)),0) as vip_money, '
           + '    nvl(sum(decode(m.div,''2'',s.dc_money)),0) as vvip_money, '
           + '    0 as point_money0, 0 as point_money1, 0 as point_money2, 0 as point_money4, 0 as point_money9 '
           + '  from (select * from sale union all select * from tsale) s, membermanage m '
           + '  where s.mem_no = m.mem_no '
           + '    and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and s.cancel_flag = ''0'' ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '    and s.branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '  group by sale_date '
           + ' union all '
           + '  select write_date as sale_date, '
           + '    to_char(to_date(write_date,''yyyy-mm-dd''),''D'') as sale_day, '
           + '    0 as sale_count, 0 as dc_money, '
           + '    0 as com_count, 0 as vip_count, 0 as vvip_count, '
           + '    0 as com_money, 0 as vip_money, 0 as vvip_money, '
           + '    nvl(sum(decode(a.save_or_use,''0'',lay)),0) as point_money0, '
           + '    nvl(sum(decode(a.save_or_use,''1'',lay)),0) as point_money1, '
           + '    nvl(sum(decode(a.save_or_use,''2'',lay)),0) as point_money2, '
           + '    nvl(sum(decode(a.save_or_use,''4'',lay)),0) as point_money4, '
           + '    nvl(sum(decode(a.save_or_use,''9'',lay)),0) as point_money9 '
           + '  from (select * from accumulation union all select * from taccumulation) a, membermanage m '
           + '  where a.mem_no = m.mem_no '
           + '    and a.write_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '    and a.branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '  group by write_date '
           + ' ) '
           + 'group by sale_date, sale_day ';
  with dm1.OraQuery4, grdDetail1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      BeginUpdate;
      for i := 1 to RecordCount do begin
        xBaseDay := StrToInt(FieldByName('sale_day').AsString);
        case xBaseDay of
          1 : j := 2;
          2 : j := 3;
          3 : j := 4;
          4 : j := 5;
          5 : j := 6;
          6 : j := 7;
          7 : j := 8;
        end;
        Floats[1, j] := Floats[1, j] + FieldByName('sale_count').AsCurrency;

        Floats[2, j] := Floats[2, j] + FieldByName('vvip_count').AsCurrency;
        Floats[4, j] := Floats[4, j] + FieldByName('vip_count').AsCurrency;
        Floats[6, j] := Floats[6, j] + FieldByName('com_count').AsCurrency;
        Floats[8, j] := Floats[2, j] + Floats[4, j] + Floats[6, j];

        Floats[10,j] := Floats[10,j] + FieldByName('dc_money').AsCurrency;

        Floats[11,j] := Floats[11,j] + FieldByName('vvip_money').AsCurrency;
        Floats[13,j] := Floats[13,j] + FieldByName('vip_money').AsCurrency;
        Floats[15,j] := Floats[15,j] + FieldByName('com_money').AsCurrency;
        Floats[17,j] := Floats[11,j] + Floats[13, j] + Floats[15, j];

        Floats[19,j] := Floats[19,j] + FieldByName('point_money0').AsCurrency
                                     + FieldByName('point_money2').AsCurrency
                                     + FieldByName('point_money4').AsCurrency
                                     + FieldByName('point_money9').AsCurrency;
        Floats[20,j] := Floats[20,j] + FieldByName('point_money1').AsCurrency;
        Next;
      end;
      EndUpdate;

      Cells[0, RowCount-1] := '합계';
      for i := 1 to 20 do Floats[i, RowCount-1] := ColumnSum(i, 2, RowCount-2);

      for j := 2 to 9 do begin
        if (Floats[1, j] = 0) or (Floats[2, j] = 0) then begin
          Cells[3, j] := '0';
        end else begin
          Cells[3, j] := FormatFloat('#,##0.00',((Floats[2, j] / Floats[1, j]) * 100));
        end;
        if (Floats[1, j] = 0) or (Floats[4, j] = 0) then begin
          Cells[5, j] := '0';
        end else begin
          Cells[5, j] := FormatFloat('#,##0.00',((Floats[4, j] / Floats[1, j]) * 100));
        end;
        if (Floats[1, j] = 0) or (Floats[6, j] = 0) then begin
          Cells[7, j] := '0';
        end else begin
          Cells[7, j] := FormatFloat('#,##0.00',((Floats[6, j] / Floats[1, j]) * 100));
        end;
        if (Floats[1, j] = 0) or (Floats[8, j] = 0) then begin
          Cells[9, j] := '0';
        end else begin
          Cells[9, j] := FormatFloat('#,##0.00',((Floats[8, j] / Floats[1, j]) * 100));
        end;

        if (Floats[10, j] = 0) or (Floats[11, j] = 0) then begin
          Cells[12, j] := '0';
        end else begin
          Cells[12, j] := FormatFloat('#,##0.00',((Floats[11, j] / Floats[10, j]) * 100));
        end;
        if (Floats[10, j] = 0) or (Floats[13, j] = 0) then begin
          Cells[14, j] := '0';
        end else begin
          Cells[14, j] := FormatFloat('#,##0.00',((Floats[13, j] / Floats[10, j]) * 100));
        end;
        if (Floats[10, j] = 0) or (Floats[15, j] = 0) then begin
          Cells[16, j] := '0';
        end else begin
          Cells[16, j] := FormatFloat('#,##0.00',((Floats[15, j] / Floats[10, j]) * 100));
        end;
        if (Floats[10, j] = 0) or (Floats[17, j] = 0) then begin
          Cells[18, j] := '0';
        end else begin
          Cells[18, j] := FormatFloat('#,##0.00',((Floats[17, j] / Floats[10, j]) * 100));
        end;
      end;
      FloatingFooter.Invalidate;

      Application.ProcessMessages;
      Row := 2;
      SetFocus;
    end else begin
      Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM197.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM197.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM197.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdDetail1 do begin
    MergeCells(0, 0, 1, 2);
    Cells[0, 0] := '요일';
    MergeCells(1, 0, 9, 1);
    Cells[1, 1] := '전체';
    Cells[2, 1] := '플래티넘';
    Cells[3, 1] := '(%)';
    Cells[4, 1] := '프라임';
    Cells[5, 1] := '(%)';
    Cells[6, 1] := '일반';
    Cells[7, 1] := '(%)';
    Cells[8, 1] := '회원계';
    Cells[9, 1] := '(%)';
    MergeCells(10, 0, 9, 1);
    Cells[10,1] := '전체';
    Cells[11,1] := '플래티넘';
    Cells[12,1] := '(%)';
    Cells[13,1] := '프라임';
    Cells[14,1] := '(%)';
    Cells[15,1] := '일반';
    Cells[16,1] := '(%)';
    Cells[17,1] := '회원계';
    Cells[18,1] := '(%)';
    MergeCells(19, 0, 2, 1);
    Cells[19,1] := '적립금액';
    Cells[20,1] := '사용적립금';
  end;

  nIndex := 0;
  cmbbxSelectBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxSelectBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxSelectBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxSelectBranch.ItemIndex := nIndex;
end;

procedure TBM197.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM197.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  dtpFromDate.SetFocus;
end;

procedure TBM197.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1])then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 3, 5, 7, 9, 12, 14, 16, 18]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1, 2, 4, 6, 8, 10, 11, 13, 15, 17, 19, 20]) then HAlign := taRightJustify;
end;

end.
