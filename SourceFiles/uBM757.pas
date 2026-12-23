unit uBM757;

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
  TBM757 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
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
    Label2: TLabel;
    dtpToDate: TDateTimePicker;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Label4: TLabel;
    dtpFromDate1: TDateTimePicker;
    Label6: TLabel;
    dtpToDate1: TDateTimePicker;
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
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure cmbbxBranchKindKeyPress(Sender: TObject; var Key: Char);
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
  BM757: TBM757;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM757.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..21] then Format.Format := '#,##0';
end;

procedure TBM757.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..21] then ExportCellAsString := False;
end;

procedure TBM757.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM757.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매입대비지불현황');
  grdMain.SetFocus;
end;

procedure TBM757.btnFindClick(Sender: TObject);
var
  i, n, BranchCnt : integer;
  xBranchString, xFromDate, xToDate, xFromDate1, xToDate1 : string;
begin
  BranchCnt := 0;
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);
  xFromDate1 := FormatDateTime('yyyymmdd', dtpFromDate1.Date);
  xToDate1 := FormatDateTime('yyyymmdd', dtpToDate1.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('매입일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select distinct br.branchcode, br.name, br.NickName '
             + 'from '
             + '  (select distinct branchcode '
             + '   from buy '
             + '   where reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  union all '
             + '   select distinct branchcode '
             + '   from pay '
             + '   where pay_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
             + '  ) b, branch br '
             + 'where b.branchcode = br.branchcode ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText := SQLText
             + '  and br.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxKind3.ItemIndex <> 0 then begin
        SQLText := SQLText
             + '  and br.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
      end;
    end;
    SQLText := SQLText
             + 'order by br.branchcode ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      BranchCnt := RecordCount;
      grdMain.ColCount := (RecordCount * 3) + 4;
      xBranchString := '';
      for i := 1 to RecordCount do begin
        if Length(xBranchString) = 0 then begin
          xBranchString := xBranchString + '''' + FieldByName('Branchcode').AsString + '''';
        end else begin
          xBranchString := xBranchString + ',''' + FieldByName('Branchcode').AsString + '''';
        end;
        grdMain.Cells[i*3+1, 0] := FieldByName('NickName').AsString;
        Next;
      end;

      grdMain.MergeCells(0, 0, 1, 2);
      for i := 1 to RecordCount do begin
        grdMain.MergeCells(i*3+1, 0, 3, 1);
        grdMain.Cells[i*3+1, 1] := '매입금액';
        grdMain.ColWidths[i*3+1] := 100;
        grdMain.Cells[i*3+2, 1] := '지불금액';
        grdMain.ColWidths[i*3+2] := 100;
        grdMain.Cells[i*3+3, 1] := '(%)';
        grdMain.ColWidths[i*3+3] := 40;
        Next;
      end;
    end;

    SQLText := 'select z.name, x.* '
             + 'from (select branchcode, bizcode, (commit_tmoney+sellout_tmoney+cashbuy_tmoney) as buy_money, 0 as pay_money '
             + '      from buy '
             + '      where reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select branchcode, bizcode, 0 as buy_money, '
             + '       (co_ca_decisionmoney+co_dr_decisionmoney+co_on_decisionmoney+ca_ca_decisionmoney+ca_dr_decisionmoney+ca_on_decisionmoney) as pay_money '
             + '      from pay '
             + '      where pay_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
             + '     ) '
             + '   pivot (sum(buy_money) as s0, sum(pay_money) as s1 '
             + '   for branchcode in (' + xBranchString + ') '
             + '  ) x, biz z '
             + 'where x.bizcode = z.bizcode ';
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '  and z.biz_kind = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    SQLText := SQLText
             + 'order by z.name ';
    //--showmessage(xBranchString);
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
        BeginUpdate;
        RowCount := RecordCount+3;
        for i := 1 to RecordCount do begin
          Cells[0,  i+1] := fieldbyname('name').asstring;

          for n := 0 to BranchCnt-1 do begin
            Floats[n*3+1+3, i+1] := Fields[n*2+2].AsCurrency;
            Floats[n*3+2+3, i+1] := Fields[n*2+3].AsCurrency;
            if Floats[n*3+1+3, i+1] = 0 then begin
              Cells[n*3+3+3, i+1] := '0';
            end else begin
              Cells[n*3+3+3, i+1] := FormatFloat('#,##0.00',(Floats[n*3+2+3, i+1] / Floats[n*3+1+3, i+1] * 100));
            end;
          end;
          Next;
        end;

        for i := 2 to RowCount-2 do begin
          Floats[1, i] := 0;
          Floats[2, i] := 0;
          for n := 1 to BranchCnt do begin
            Floats[1, i] := Floats[1, i] + Floats[n*3+1, i];
            Floats[2, i] := Floats[2, i] + Floats[n*3+2, i];
          end;
          if (Floats[1, i] = 0) or (Floats[2, i] = 0) then begin
            Cells[3, i] := '0';
          end else begin
            Cells[3, i] := FormatFloat('#,##0.00',(Floats[2, i] / Floats[1, i] * 100));
          end;
        end;

        EndUpdate;

        Cells[0, RowCount-1] := '합     계';
        for n := 0 to BranchCnt+1 do begin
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

procedure TBM757.cmbbxBranchKindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM757.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM757.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  SQLText := 'select * from branch where branchcode = ''' + mainForm.UserBranchCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    grdMain.MergeCells(0, 0, 1, 2);
    grdMain.MergeCells(1, 0, 3, 1);
    grdMain.Cells[1, 0] := '합  계';
    grdMain.Cells[1, 1] := '매입금액';
    grdMain.ColWidths[1] := 110;
    grdMain.Cells[2, 1] := '지불금액';
    grdMain.ColWidths[2] := 110;
    grdMain.Cells[3, 1] := '(%)';
    grdMain.ColWidths[3] := 40;
    grdMain.MergeCells(4, 0, 3, 1);
    grdMain.Cells[4, 0] := FieldByName('NickName').AsString;
    grdMain.Cells[4, 1] := '매입금액';
    grdMain.ColWidths[5] := 110;
    grdMain.Cells[5, 1] := '지불금액';
    grdMain.ColWidths[5] := 110;
    grdMain.Cells[6, 1] := '(%)';
    grdMain.ColWidths[6] := 40;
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

procedure TBM757.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM757.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate1.Date := Now();
  dtpToDate1.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM757.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol > 0) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol > 0) and (ACol mod 3 = 0) then HAlign := taCenter;
  if (aRow = grdMain.RowCount-1) and (aCol = 0) then HAlign := taCenter;
end;

procedure TBM757.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 1) and (ACol > 0) and (ACol mod 3 = 0) then ABrush.Color := $00F0D9BB;
end;

end.
