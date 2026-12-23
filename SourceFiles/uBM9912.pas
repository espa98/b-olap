unit uBM9912;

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
  TBM9912 = class(TForm)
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
  BM9912: TBM9912;
  SQLText : string;
  RecordCnt : integer;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM9912.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
var
  i : integer;
begin
  for i := 0 to RecordCnt do begin
    if GridCol in [i*2+1] then Format.Format := '#,##0';
    if GridCol in [i*2+2] then Format.Format := '#0.00';
  end;
end;

procedure TBM9912.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..grdMain.ColCount-1] then ExportCellAsString := False;
end;

procedure TBM9912.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM9912.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '지점별/시간대별 매출분석현황');
  grdMain.SetFocus;
end;

procedure TBM9912.btnFindClick(Sender: TObject);
var
  xBranch, xBranchString, xFromDate, xToDate : string;
  i, j, k,  n, BranchCnt : integer;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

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
    grdMain.ColCount := (RecordCnt * 2) + 3;
    xBranchString := '';
    for i := 1 to RecordCnt do begin
      if Length(xBranchString) = 0 then begin
        xBranchString := xBranchString + '''' + FieldByName('Branchcode').AsString + '''';
      end else begin
        xBranchString := xBranchString + ',''' + FieldByName('Branchcode').AsString + '''';
      end;
      grdMain.Cells[i*2+1, 0] := FieldByName('NickName').AsString;
      Next;
    end;
    //-showmessage(xBranchString);
    if xBranchString = '' then begin
      grdMain.EndUpdate;
      Application.MessageBox('검색조건에 맞는 자료가 존재하지 않습니다', '확인', MB_OK);
      cmbbxKind.SetFocus;
      Exit;
    end;

    for i := 1 to RecordCnt do begin
      grdMain.MergeCells(i*2+1, 0, 2, 1);
      grdMain.Cells[i*2+1, 1] := '판매금액';
      grdMain.Cells[i*2+2, 1] := '(%)';
      grdMain.ColWidths[i*2+1] := grdMain.ColWidths[1];
      grdMain.ColWidths[i*2+2] := grdMain.ColWidths[2];
    end;
  end;

  for i := 1 to grdMain.ColCount-1 do begin
    for j := 2 to grdMain.RowCount-1 do grdMain.Floats[i, j] := 0;
  end;

  grdMain.EndUpdate;

  Screen.Cursor := crSQLWait;
  SQLText := 'select branchcode, substr(sale_time,1,2) as sale_time, '
           + '  nvl(sum(sale_count),0) as sale_count, nvl(sum(sale_ea),0) as sale_ea, '
           + '  nvl(sum(dc_money),0) as dc_money, nvl(sum(sale_money),0) as sale_money '
           + 'from (select s.branchcode, s.pos_no, s.sale_time, s.salecode, sum(sd.ea) as sale_ea, '
           + '        sum(sd.sale_money) as dc_money, sum(sd.ea * sd.price) as sale_money, '
           + '        count(distinct sd.salecode) as sale_count '
           + '      from (select * from sale union all select * from tsale) s, '
           + '           (select * from salede union all select * from tsalede) sd, goods g '
           + '      where s.branchcode = sd.branchcode '
           + '        and s.pos_no = sd.pos_no '
           + '        and s.salecode = sd.salecode '
           + '        and s.cancel_flag = ''0'' '
           + '        and sd.salediv_flag in (''1'',''2'') '
           + '        and sd.goodscode = g.goodscode(+) '
           + '        and s.sale_date between ''' + xFromDate + ''' and ''' + xToDate +''' ';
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
      n := 1;
      RecordCnt := RecordCount;
      for i := 1 to RecordCnt do begin

        if xBranch = '' then xBranch := FieldByName('branchcode').AsString;
        if xBranch <> FieldByName('branchcode').AsString then begin
          xBranch := FieldByName('branchcode').AsString;
          inc(n);
        end;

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

        Floats[n*2+1, K] := Floats[n*2+1, K] + FieldByName('dc_money').AsCurrency;
        Next;
      end;

      for i := 2 to RowCount-1 do begin
        for n := 3 to ColCount-1 do begin
          if (n mod 2) = 1 then Floats[1, i] := Floats[1, i] + Floats[n, i];
        end;
      end;

      EndUpdate;
    end;

    Cells[0,  RowCount-1] := '합 계';
    for i := 0 to RecordCnt do begin
      Floats[i*2+1, RowCount-1] := ColumnSum(i*2+1, 2, RowCount-2);
    end;
    FloatingFooter.Invalidate;


    //--구성비
    for n := 0 to RecordCnt do begin
      for i := 2 to RowCount-2 do begin
        if (Floats[n*2+1, i] = 0) or (Floats[n*2+1, RowCount-1] = 0) then begin
          Cells[n*2+2, i] := '0';
        end else begin
          Cells[n*2+2, i] := FormatFloat('#,##0.00',((Floats[n*2+1, i] / Floats[n*2+1, RowCount-1]) * 100));
        end;
      end;

      Floats[n*2+2, RowCount-1] := 100;
    end;
  end;

  grdMain.Row := 2;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM9912.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM9912.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM9912.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdMain do begin
    MergeCells(0, 0, 1, 2);
    MergeCells(1, 0, 2, 1);
    MergeCells(3, 0, 2, 1);
    Cells[1, 0] := '합  계';
    Cells[3, 0] := '종로본점';
    Cells[1, 1] := '판매금액';
    Cells[2, 1] := '(%)';
    Cells[3, 1] := '판매금액';
    Cells[4, 1] := '(%)';
  end;

  SQLText := 'select * from branch where branchcode = ''' + mainForm.UserBranchCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    grdMain.Cells[3, 0] := FieldByName('NickName').AsString;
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

procedure TBM9912.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM9912.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  cmbbxKind.ItemIndex := 0;
  dtpFromDate.SetFocus;
  RecordCnt := 1;
end;

procedure TBM9912.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
var
  i : integer;
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0..1]) then HAlign := taCenter;
  for i := 0 to RecordCnt do begin
    if (ARow > 1) and (ACol in [i*2+1]) then HAlign := taRightJustify;
    if (ARow > 1) and (ACol in [i*2+2]) then HAlign := taCenter;
  end;
end;

end.
