unit uBM196;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass, Vcl.Samples.Spin;

type
  TBM196 = class(TForm)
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
    btnDetail2: TLMDButton;
    btnDetail: TLMDButton;
    Label2: TLabel;
    Report196: TfrxReport;
    StringDS196: TfrxUserDataSet;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    Label8: TLabel;
    Panel1: TPanel;
    lblTotalCount: TLabel;
    lblTotalMoney: TLabel;
    Label7: TLabel;
    edtSpinYear: TSpinEdit;
    Label10: TLabel;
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
    tmpLabel1, tmpLabel2 : string;
  public
    { Public declarations }
  end;

var
  BM196: TBM196;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM196.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1, 3, 5, 7, 9, 11, 13, 15, 17, 18] then Format.Format := '#,##0';
  if GridCol in [2, 4, 6, 8, 10, 12, 14, 16] then Format.Format := '#0.00';
end;

procedure TBM196.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..18] then ExportCellAsString := False;
end;

procedure TBM196.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM196.btnExcelClick(Sender: TObject);
begin
  if grdDetail1.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail1, AdvGridExcelIO1);
  grdDetail1.SetFocus;
end;

procedure TBM196.btnFindClick(Sender: TObject);
var
  i, j, xBaseYear, xBaseAge : integer;
  xFromDate, xToDate : string;
  xTotalCount, xTotalMoney : Currency;
begin
  xBaseYear := StrToInt(edtSpinYear.Text);
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crsqlwait;
  grdDetail1.BeginUpdate;
  for i := 1 to 18 do begin
    for j := 2 to 10 do begin
      grdDetail1.Floats[i, j] := 0;
    end;
  end;
  grdDetail1.EndUpdate;


  SQLText := 'select nvl(count(salecode),0) as sale_count, nvl(sum(dc_money),0) as dc_money '
           + 'from (select * from sale union all select * from tsale) '
           + 'where sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and cancel_flag = ''0'' ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '  and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  with dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0  then begin
      xTotalCount := FieldByName('sale_count').AsCurrency;
      xTotalMoney := FieldByName('dc_money').AsCurrency;
    end else begin
      xTotalCount := 0;
      xTotalMoney := 0;
    end;
    lblTotalCount.Caption := tmpLabel1 + FormatFloat('#,##0',xTotalCount) + ' 명';
    lblTotalMoney.Caption := tmpLabel2 + FormatFloat('#,##0',xTotalMoney) + ' 원';
  end;

  SQLText := 'select birth, '
           + '  sum(com_count) as com_count, sum(vip_count) as vip_count, sum(vvip_count) as vvip_count, '
           + '  sum(com_money) as com_money, sum(vip_money) as vip_money, sum(vvip_money) as vvip_money, '
           + '  sum(point_money0) as point_money0, sum(point_money1) as point_money1, sum(point_money2) as point_money2, '
           + '  sum(point_money4) as point_money4, sum(point_money9) as point_money9 '
           + 'from '
           + ' (select substr(m.birth,1,4) as birth, '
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
           + '  group by substr(m.birth,1,4) '
           + ' union all '
           + '  select substr(m.birth,1,4) as birth, '
           + '    0 as com_count, 0 as vip_count, 0 as vvip_count, 0 as com_money, 0 as vip_money, 0 as vvip_money, '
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
           + '  group by substr(m.birth,1,4) '
           + ' ) '
           + 'group by birth ';
  with dm1.OraQuery4, grdDetail1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      BeginUpdate;
      for i := 1 to RecordCount do begin
        if FieldByName('birth').AsString = '' then begin
          xBaseAge := 100;
        end else begin
          xBaseAge := xBaseYear - StrToInt(FieldByName('birth').AsString) + 1;
        end;
        case xBaseAge of
          00..19 : j := 2;
          20..29 : j := 3;
          30..39 : j := 4;
          40..49 : j := 5;
          50..59 : j := 6;
          60..69 : j := 7;
          70..99 : j := 8;
        else
          j := 9;
        end;

        Floats[1, j] := Floats[1, j] + FieldByName('vvip_count').AsCurrency;
        Floats[3, j] := Floats[3, j] + FieldByName('vip_count').AsCurrency;
        Floats[5, j] := Floats[5, j] + FieldByName('com_count').AsCurrency;
        Floats[7, j] := Floats[1, j] + Floats[3, j] + Floats[5, j];

        Floats[9, j] := Floats[9, j] + FieldByName('vvip_money').AsCurrency;
        Floats[11,j] := Floats[11,j] + FieldByName('vip_money').AsCurrency;
        Floats[13,j] := Floats[13,j] + FieldByName('com_money').AsCurrency;
        Floats[15,j] := Floats[9, j] + Floats[11, j] + Floats[13, j];

        Floats[17,j] := Floats[17,j] + FieldByName('point_money0').AsCurrency
                                     + FieldByName('point_money2').AsCurrency
                                     + FieldByName('point_money4').AsCurrency
                                     + FieldByName('point_money9').AsCurrency;
        Floats[18,j] := Floats[18,j] + FieldByName('point_money1').AsCurrency;
        Next;
      end;
      EndUpdate;

      Cells[0, RowCount-1] := '합계';
      for i := 1 to 18 do Floats[i, RowCount-1] := ColumnSum(i, 2, RowCount-2);

      for j := 2 to 10 do begin
        if (Floats[1, j] = 0) or (xTotalCount = 0) then begin
          Cells[2, j] := '0';
        end else begin
          Cells[2, j] := FormatFloat('#,##0.00',((Floats[1, j] / xTotalCount) * 100));
        end;
        if (Floats[3, j] = 0) or (xTotalCount = 0) then begin
          Cells[4, j] := '0';
        end else begin
          Cells[4, j] := FormatFloat('#,##0.00',((Floats[3, j] / xTotalCount) * 100));
        end;
        if (Floats[5, j] = 0) or (xTotalCount = 0) then begin
          Cells[6, j] := '0';
        end else begin
          Cells[6, j] := FormatFloat('#,##0.00',((Floats[5, j] / xTotalCount) * 100));
        end;
        if (Floats[7, j] = 0) or (xTotalCount = 0) then begin
          Cells[8, j] := '0';
        end else begin
          Cells[8, j] := FormatFloat('#,##0.00',((Floats[7, j] / xTotalCount) * 100));
        end;

        if (Floats[9, j] = 0) or (xTotalMoney = 0) then begin
          Cells[10, j] := '0';
        end else begin
          Cells[10, j] := FormatFloat('#,##0.00',((Floats[9, j] / xTotalMoney) * 100));
        end;
        if (Floats[11, j] = 0) or (xTotalMoney = 0) then begin
          Cells[12, j] := '0';
        end else begin
          Cells[12, j] := FormatFloat('#,##0.00',((Floats[11, j] / xTotalMoney) * 100));
        end;
        if (Floats[13, j] = 0) or (xTotalMoney = 0) then begin
          Cells[14, j] := '0';
        end else begin
          Cells[14, j] := FormatFloat('#,##0.00',((Floats[13, j] / xTotalMoney) * 100));
        end;
        if (Floats[15, j] = 0) or (xTotalMoney = 0) then begin
          Cells[16, j] := '0';
        end else begin
          Cells[16, j] := FormatFloat('#,##0.00',((Floats[15, j] / xTotalMoney) * 100));
        end;
      end;
      FloatingFooter.Invalidate;

      Row := 2;
      SetFocus;
    end else begin
      Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM196.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM196.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM196.FormCreate(Sender: TObject);
var
  i : integer;
begin
  with grdDetail1 do begin
    MergeCells(0, 0, 1, 2);
    Cells[0, 0] := '연령';
    MergeCells(1, 0, 8, 1);
    Cells[1, 1] := '플래티넘';
    Cells[2, 1] := '(%)';
    Cells[3, 1] := '프라임';
    Cells[4, 1] := '(%)';
    Cells[5, 1] := '일반';
    Cells[6, 1] := '(%)';
    Cells[7, 1] := '회원계';
    Cells[8, 1] := '(%)';
    MergeCells(9, 0, 8, 1);
    Cells[9, 1] := '플래티넘';
    Cells[10,1] := '(%)';
    Cells[11,1] := '프라임';
    Cells[12,1] := '(%)';
    Cells[13,1] := '일반';
    Cells[14,1] := '(%)';
    Cells[15,1] := '회원계';
    Cells[16,1] := '(%)';
    MergeCells(17, 0, 2, 1);
    Cells[17,1] := '적립금액';
    Cells[18,1] := '사용적립금';
  end;

  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxSelectBranch.Clear;
    cmbbxSelectBranch.Items.AddObject('전지점', TObject(200));
    for i := 1 to RecordCount do begin
      cmbbxSelectBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
  end;
  cmbbxSelectBranch.ItemIndex := 0;

  tmpLabel1 := lblTotalCount.Caption;
  tmpLabel2 := lblTotalMoney.Caption;
end;

procedure TBM196.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM196.FormShow(Sender: TObject);
begin
  edtSpinYear.Text := FormatDateTime('yyyy', Now());
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  dtpFromDate.SetFocus;
end;

procedure TBM196.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1])then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 2, 4, 6, 8, 10, 12, 14, 16]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1, 3, 5, 7, 9, 11, 13, 15, 17, 18]) then HAlign := taRightJustify;
  if (ARow = grdDetail1.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

end.
