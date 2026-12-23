unit uBM712;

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
  TBM712 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    btnPaySave: TLMDButton;
    btnPaySaveCancel: TLMDButton;
    lblBranchName: TLabel;
    Label2: TLabel;
    btnFind: TLMDButton;
    edtPayDate: TEdit;
    Label5: TLabel;
    grdPayPlan: TAdvStringGrid;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    grdBranchDetail: TAdvStringGrid;
    StatusBar1: TStatusBar;
    Label9: TLabel;
    Label10: TLabel;
    ExcelGrid: TAdvStringGrid;
    Label12: TLabel;
    Label11: TLabel;
    grdBranchDetail2: TAdvStringGrid;
    btnPaySaveAll: TLMDButton;
    btnExcelSave: TLMDButton;
    Label4: TLabel;
    Label13: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtPayDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnFindClick(Sender: TObject);
    procedure grdPayPlanGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtPayDateExit(Sender: TObject);
    procedure btnPaySaveClick(Sender: TObject);
    procedure btnPaySaveCancelClick(Sender: TObject);
    procedure grdBranchDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdMainKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdPayPlanCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdPayPlanCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdPayPlanGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdPayPlanGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure grdBranchDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnPaySaveAllClick(Sender: TObject);
    procedure btnExcelSaveClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure ExcelGridGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM712: TBM712;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM712.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..10, 12..17] then Format.Format := '#,##0';
end;

procedure TBM712.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1, 11] then ExportCellAsString := True;
  if GridCol in [2..10, 12..17] then ExportCellAsString := False;
end;

procedure TBM712.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM712.btnPaySaveClick(Sender: TObject);
var
  i : integer;
begin
  if grdPayPlan.Cells[11, grdPayPlan.Row] = '3' then begin
    Application.MessageBox('지불 결재가 되어서 수정할 수 없습니다.', '확인', MB_OK);
    grdMain.SetFocus;
    Exit;
  end;

  dm1.OraSession1.StartTransaction;
  try
    with grdPayPlan do begin
      for i := 2 to RowCount-2 do begin
        SQLText := 'select * from payplan '
                 + 'where branchcode = ''' + Cells[10, i] + ''' '
                 + '  and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
                 + '  and bizcode = ''' + grdMain.Cells[11, grdMain.Row] + ''' ';
        with dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 0 then begin
            SQLText := 'insert into payplan (branchcode, pay_month, bizcode, state_flag, '
                     + '  co_ca_fixedmoney, co_dr_fixedmoney, ca_ca_fixedmoney, ca_dr_fixedmoney) '
                     + 'values ('
                     + ' ''' + Cells[10, i] + ''', '
                     + ' ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''', '
                     + ' ''' + grdMain.Cells[11, grdMain.Row] + ''', '
                     + ' ''2'', '
                     + '   ' + FloatToStr(Floats[5, i])+ ', '
                     + '   ' + FloatToStr(Floats[6, i]) + ', '
                     + '   ' + FloatToStr(Floats[7, i]) + ', '
                     + '   ' + FloatToStr(Floats[8, i]) + ') ';
          end else begin
            SQLText := 'update payplan set '
                     + ' co_ca_fixedmoney = ' + FloatToStr(Floats[5, i]) + ', '
                     + ' co_dr_fixedmoney = ' + FloatToStr(Floats[6, i]) + ', '
                     + ' ca_ca_fixedmoney = ' + FloatToStr(Floats[7, i]) + ', '
                     + ' ca_dr_fixedmoney = ' + FloatToStr(Floats[8, i]) + ', '
                     + ' state_flag = ''2'' '
                     + 'where branchcode = ''' + Cells[10, i] + ''' '
                     + '  and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
                     + '  and bizcode = ''' + grdMain.Cells[11, grdMain.Row] + ''' ';
          end;
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('지불확정금액 등록에 성공했습니다.', '확인', MB_OK);
    btnPaySaveCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('지불확정금액 등록에 실패했습니다.', '확인', MB_OK);
  end;
end;

procedure TBM712.btnPaySaveAllClick(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'select * from payplan '
             + 'where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
             + '  and state_flag = ''1'' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      First;
      while NOT dm1.OraQuery6.Eof do begin
        SQLText := 'update payplan set '
                 + ' co_ca_fixedmoney = ' + FieldByName('co_ca_planmoney').AsString + ', '
                 + ' co_dr_fixedmoney = ' + FieldByName('co_dr_planmoney').AsString + ', '
                 + ' ca_ca_fixedmoney = ' + FieldByName('ca_ca_Planmoney').AsString + ', '
                 + ' ca_dr_fixedmoney = ' + FieldByName('ca_dr_planmoney').AsString + ', '
                 + ' state_flag = ''2'' '
                 + 'where branchcode = ''' + FieldByName('BranchCode').AsString + ''' '
                 + '  and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
                 + '  and bizcode = ''' + FieldByName('BizCode').AsString + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
        Next;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('지불확정금액 일괄등록에 성공했습니다.', '확인', MB_OK);
    btnPaySaveCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('지불확정금액 일괄등록에 실패했습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM712.btnPaySaveCancelClick(Sender: TObject);
var
  Allow : Boolean;
begin
  grdMain.OnRowChanging(Sender, 0, grdMain.Row, Allow);
  grdMain.SetFocus;
end;

procedure TBM712.btnExcelSaveClick(Sender: TObject);
var
  i : integer;
begin
  if Length(Trim(grdMain.Cells[1, 1])) = 0 then Exit;

  Screen.Cursor := crSQLWait;
  with grdMain do begin
    GridClear(ExcelGrid);
    ExcelGrid.RowCount := RowCount;
    ExcelGrid.BeginUpdate;
    for i := 1 to RowCount-2 do begin
      ExcelGrid.Cells[0,  i] := Cells[0, i];
      ExcelGrid.Cells[1,  i] := Cells[1, i];
      ExcelGrid.Floats[2, i] := Floats[2, i];
      ExcelGrid.Floats[3, i] := Floats[3, i];
      ExcelGrid.Floats[4, i] := Floats[4, i];
      ExcelGrid.Floats[5, i] := Floats[5, i];
      ExcelGrid.Floats[6, i] := Floats[6, i];
      ExcelGrid.Floats[7, i] := Floats[7, i];
      ExcelGrid.Floats[8, i] := Floats[8, i];
      ExcelGrid.Floats[9, i] := Floats[9, i];
      ExcelGrid.Floats[10,i] := Floats[10, i];

      SQLText := 'select * from biz where bizcode = ''' + Cells[11, i] + ''' ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          ExcelGrid.Cells[11, i] := Copy(FieldByName('Biz_No').AsString,1,3) + '-'
                                  + Copy(FieldByName('Biz_No').AsString,4,2) + '-'
                                  + Copy(FieldByName('Biz_No').AsString,6,5);
        end else begin
          ExcelGrid.Cells[11, i] := '';
        end;
      end;

      ExcelGrid.Floats[12, i] := 0;
      ExcelGrid.Floats[13, i] := 0;
      ExcelGrid.Floats[14, i] := 0;
      ExcelGrid.Floats[15, i] := 0;
      ExcelGrid.Floats[16, i] := 0;
      ExcelGrid.Floats[17, i] := 0;

      SQLText := 'select branchcode, '
               + '  sum(co_ca_fixedmoney+co_dr_fixedmoney+ca_ca_fixedmoney+ca_dr_fixedmoney) as fixedmoney '
               + 'from payplan '
               + 'where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '  and bizcode = ''' + Cells[11, i] + ''' '
               + 'group by branchcode '
               + 'order by branchcode ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      while not dm1.OraQuery5.Eof do begin
        if dm1.OraQuery5.FieldByName('branchcode').AsString = '201' then
          ExcelGrid.Floats[12, i] := dm1.OraQuery5.FieldByName('fixedmoney').AsCurrency;
        if dm1.OraQuery5.FieldByName('branchcode').AsString = '202' then
          ExcelGrid.Floats[13, i] := dm1.OraQuery5.FieldByName('fixedmoney').AsCurrency;
        if dm1.OraQuery5.FieldByName('branchcode').AsString = '203' then
          ExcelGrid.Floats[14, i] := ExcelGrid.Floats[14, i] + dm1.OraQuery5.FieldByName('fixedmoney').AsCurrency;
        if dm1.OraQuery5.FieldByName('branchcode').AsString = '204' then
          ExcelGrid.Floats[15, i] := ExcelGrid.Floats[15, i] + dm1.OraQuery5.FieldByName('fixedmoney').AsCurrency;
        if dm1.OraQuery5.FieldByName('branchcode').AsString = '205' then
          ExcelGrid.Floats[16, i] := ExcelGrid.Floats[16, i] + dm1.OraQuery5.FieldByName('fixedmoney').AsCurrency;
        if dm1.OraQuery5.FieldByName('branchcode').AsString = '301' then
          ExcelGrid.Floats[17, i] := dm1.OraQuery5.FieldByName('fixedmoney').AsCurrency;
        dm1.OraQuery5.Next;
      end;
      ExcelGrid.EndUpdate;

      ExcelGrid.Cells[0, ExcelGrid.RowCount-1] := '';
      ExcelGrid.Cells[1, ExcelGrid.RowCount-1] := '합계';
      ExcelGrid.Floats[2,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(2,1,ExcelGrid.RowCount-2);
      ExcelGrid.Floats[3,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(3,1,ExcelGrid.RowCount-2);
      ExcelGrid.Floats[4,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(4,1,ExcelGrid.RowCount-2);
      ExcelGrid.Floats[5,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(5,1,ExcelGrid.RowCount-2);
      ExcelGrid.Floats[6,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(6,1,ExcelGrid.RowCount-2);
      ExcelGrid.Floats[7,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(7,1,ExcelGrid.RowCount-2);
      ExcelGrid.Floats[8,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(8,1,ExcelGrid.RowCount-2);
      ExcelGrid.Floats[9,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(9,1,ExcelGrid.RowCount-2);
      ExcelGrid.Floats[10,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(10,1,ExcelGrid.RowCount-2);
      ExcelGrid.Floats[12,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(12,1,ExcelGrid.RowCount-2);
      ExcelGrid.Floats[13,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(13,1,ExcelGrid.RowCount-2);
      ExcelGrid.Floats[14,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(14,1,ExcelGrid.RowCount-2);
      ExcelGrid.Floats[15,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(15,1,ExcelGrid.RowCount-2);
      ExcelGrid.Floats[16,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(16,1,ExcelGrid.RowCount-2);
      ExcelGrid.Floats[17,ExcelGrid.RowCount-1] := ExcelGrid.ColumnSum(17,1,ExcelGrid.RowCount-2);
      ExcelGrid.FloatingFooter.Invalidate;
    end;
  end;
  Screen.Cursor := crDefault;

  ExcelExport1(ExcelGrid, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM712.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;

  GridClear(grdMain);
  GridClear(grdPayPlan);
  GridClear(grdBranchDetail);
  GridClear(grdBranchDetail2);

  SQLText := 'select z.bizcode, z.name as bizname, ms.prev_left_money, ms.buy_money, ms.return_money, '
           + '  ms.pay_money, ms.left_money, ms.stock_money, ms.space_money, ms.buy_money3, ms.sale_money '
           + 'from (select bizcode, '
           + '       sum(prev_left_money) as prev_left_money, '
           + '       sum(buy_co_money+buy_se_money+buy_ca_money) as buy_money, '
           + '       sum(return_co_money+return_se_money+return_ca_money) as return_money, '
           + '       sum(pay_co_money+pay_ca_money) as pay_money, '
           + '       sum(left_money) as left_money, '
           + '       sum(stock_co_money+stock_se_money+stock_ca_money) as stock_money, '
           + '       sum(left_money-(stock_co_money+stock_se_money+stock_ca_money)) as space_money, '
           + '       sum(buy_ca_money) as buy_money3, '
           + '       sum(sale_co_money+sale_se_money+sale_ca_money) as sale_money '
           + '      from month_summary '
           + '      where summary_date = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '      group by bizcode) ms, biz z '
           + 'where z.bizcode = ms.bizcode(+) '
           + '  and z.biz_div in (''1'',''3'') '
           + '  and z.name <> '' '' '
           + '  and not (ms.left_money = 0 and ms.buy_money = 0 and ms.return_money = 0 and ms.pay_money = 0 and ms.left_money = 0 and ms.stock_money = 0) '
           + '  and z.bizcode <> ''00000'' '
           + 'order by bizname ';
  with dm1.OraQuery2, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      Screen.Cursor := crDefault;
      Application.MessageBox('조회된 내용이 없습니다.', '확인', MB_OK);
      edtPayDate.SetFocus;
      Exit;
    end;
    RowCount := RecordCount + 2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0,  i] := IntToStr(i);
      Cells[1,  i] := FieldByName('bizname').AsString;
      Floats[2, i] := FieldByName('prev_left_money').AsFloat;
      Floats[3, i] := FieldByName('buy_money').AsFloat;
      Floats[4, i] := FieldByName('return_money').AsFloat;
      Floats[5, i] := FieldByName('pay_money').AsFloat;
      Floats[6, i] := FieldByName('left_money').AsFloat;
      Floats[7, i] := FieldByName('stock_money').AsFloat;
      Floats[8, i] := FieldByName('space_money').AsFloat;
      Floats[9, i] := FieldByName('buy_money3').AsFloat;
      Floats[10,i] := FieldByName('sale_money').AsFloat;
      Cells[11, i] := FieldByName('bizcode').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1, RowCount-1] := '합  계';
    Floats[2,RowCount-1] := ColumnSum(2,1,RowCount-2);
    Floats[3,RowCount-1] := ColumnSum(3,1,RowCount-2);
    Floats[4,RowCount-1] := ColumnSum(4,1,RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5,1,RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6,1,RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7,1,RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8,1,RowCount-2);
    Floats[9,RowCount-1] := ColumnSum(9,1,RowCount-2);
    Floats[10,RowCount-1] := ColumnSum(10,1,RowCount-2);
    FloatingFooter.Invalidate;
    Row := 1;
    OnRowChanging(Sender, 0, 1, Allow);
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM712.edtPayDateExit(Sender: TObject);
begin
  if Length(Trim(StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]))) = 0 then Exit;

  edtPayDate.Text := StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]);
  if Length(Trim(edtPayDate.Text)) = 6 then begin
    edtPayDate.Text := Copy(edtPayDate.Text,1,4) + '-' + Copy(edtPayDate.Text,5,2);
  end else begin
    edtPayDate.Text := '';
  end;
end;

procedure TBM712.edtPayDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM712.ExcelGridGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..10, 12..17]) then HAlign := taRightJustify;
end;

procedure TBM712.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM712.FormCreate(Sender: TObject);
begin
  grdPayPlan.HideColumns(10, 12);
  with grdPayPlan do begin
    MergeCells(0,0,1,2);
    MergeCells(1,0,4,1);
    Cells[1,1] := '위탁/현금';
    Cells[2,1] := '위탁/어음';
    Cells[3,1] := '현매/현금';
    Cells[4,1] := '현매/어음';
    MergeCells(5,0,5,1);
    Cells[5,1] := '위탁/현금';
    Cells[6,1] := '위탁/어음';
    Cells[7,1] := '현매/현금';
    Cells[8,1] := '현매/어음';
    Cells[9,1] := '합계';
  end;
end;

procedure TBM712.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM712.FormShow(Sender: TObject);
begin
  grdMain.HideColumns(11, 12);
  grdPayPlan.HideColumns(10, 12);

  edtPayDate.Text := FormatDateTime('yyyy-mm', IncMonth(Now(),-1));
  edtPayDate.SetFocus;
end;

procedure TBM712.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..10]) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM712.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 0) and (ARow < grdMain.RowCount-1) and (ACol in [6, 8]) then ABrush.Color := clInfoBk;
end;

procedure TBM712.grdMainKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    key := #0;
    grdPayPlan.SelectRange(5, 5, 2, 2);
    grdPayPlan.SetFocus;
  end;
end;

procedure TBM712.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
var
  i : integer;
  xBizCode, xBizName : string;
begin
  xBizCode := grdMain.Cells[11, NewRow];
  xBizName := grdMain.Cells[1, NewRow];

  GridClear(grdPayPlan);
  SQLText := 'select b.branchcode, b.name, b.nickname, '
           + '  nvl(p.co_ca_planmoney,0) co_ca_planmoney, nvl(p.co_dr_planmoney,0) co_dr_planmoney, '
           + '  nvl(p.ca_ca_planmoney,0) ca_ca_planmoney, nvl(p.ca_dr_planmoney,0) ca_dr_planmoney, '
           + '  nvl(p.co_ca_fixedmoney,0) co_ca_fixedmoney, nvl(p.co_dr_fixedmoney,0) co_dr_fixedmoney, '
           + '  nvl(p.ca_ca_fixedmoney,0) ca_ca_fixedmoney, nvl(p.ca_dr_fixedmoney,0) ca_dr_fixedmoney, '
           + '  nvl(p.state_flag,'''') as state_flag '
           + 'from branch b, '
           + '    (select branchcode, state_flag, '
           + '       co_ca_planmoney, co_dr_planmoney, ca_ca_planmoney, ca_dr_planmoney, '
           + '       co_ca_fixedmoney, co_dr_fixedmoney, ca_ca_fixedmoney, ca_dr_fixedmoney '
           + '     from payplan '
           + '     where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '       and bizcode = ''' + xBizCode + ''') p '
           + 'where b.branchcode = p.branchcode(+) '
           + 'order by b.branchcode ';
  with dm1.OraQuery4, grdPayPlan do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 4;
    end else begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 2 to RecordCount+1 do begin
        Cells[0, i] := FieldByName('nickname').AsString;
        Floats[1,i] := FieldByName('co_ca_planmoney').AsCurrency;
        Floats[2,i] := FieldByName('co_dr_planmoney').AsCurrency;
        Floats[3,i] := FieldByName('ca_ca_planmoney').AsCurrency;
        Floats[4,i] := FieldByName('ca_dr_planmoney').AsCurrency;
        if FieldByName('state_flag').AsString = '1' then begin
          Floats[5,i] := FieldByName('co_ca_planmoney').AsCurrency;
          Floats[6,i] := FieldByName('co_dr_planmoney').AsCurrency;
          Floats[7,i] := FieldByName('ca_ca_planmoney').AsCurrency;
          Floats[8,i] := FieldByName('ca_dr_planmoney').AsCurrency;
        end else begin
          Floats[5,i] := FieldByName('co_ca_fixedmoney').AsCurrency;
          Floats[6,i] := FieldByName('co_dr_fixedmoney').AsCurrency;
          Floats[7,i] := FieldByName('ca_ca_fixedmoney').AsCurrency;
          Floats[8,i] := FieldByName('ca_dr_fixedmoney').AsCurrency;
        end;
        Floats[9,i] := Floats[5,i] + Floats[6,i] + Floats[7,i] + Floats[8,i];
        Cells[10,i] := FieldByName('branchcode').AsString;
        Cells[11,i] := FieldByName('state_flag').AsString;
        Next;
      end;
      EndUpdate;
      Cells[0, RowCount-1] := '합계';
      Floats[1,RowCount-1] := ColumnSum(1,2,RowCount-2);
      Floats[2,RowCount-1] := ColumnSum(2,2,RowCount-2);
      Floats[3,RowCount-1] := ColumnSum(3,2,RowCount-2);
      Floats[4,RowCount-1] := ColumnSum(4,2,RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5,2,RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6,2,RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7,2,RowCount-2);
      Floats[8,RowCount-1] := ColumnSum(8,2,RowCount-2);
      Floats[9,RowCount-1] := ColumnSum(9,2,RowCount-2);
      FloatingFooter.Invalidate;
    end;
    Row := 2;
  end;

  GridClear(grdBranchDetail);
  SQLText := 'select b.branchcode, b.name, b.nickname, '
           + '  ms.prev_left_money, ms.buy_money, ms.buy_money3, ms.sale_money, '
           + '  ms.return_money, ms.pay_money, ms.stock_money, ms.left_money '
           + 'from branch b, '
           + '    (select branchcode, '
           + '       prev_left_money, '
           + '       buy_co_money+buy_se_money+buy_ca_money as buy_money, '
           + '       buy_ca_money as buy_money3, '
           + '       sale_co_money+sale_se_money+sale_ca_money as sale_money, '
           + '       return_co_money+return_se_money+return_ca_money as return_money, '
           + '       pay_co_money+pay_ca_money as pay_money, '
           + '       stock_co_money+stock_se_money+stock_ca_money as stock_money, '
           + '       left_money '
           + '     from month_summary '
           + '     where bizcode = ''' + xBizCode + ''' '
           + '       and summary_date = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '    ) ms '
           + 'where b.branchcode = ms.branchcode(+) '
           + 'order by b.branchcode ';
  with dm1.OraQuery4, grdBranchDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 2;
    end else begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := FieldByName('nickname').AsString;
        Floats[1,i] := FieldByName('prev_left_money').AsCurrency;
        Floats[2,i] := FieldByName('buy_money').AsCurrency;
        Floats[3,i] := FieldByName('return_money').AsCurrency;
        Floats[4,i] := FieldByName('pay_money').AsCurrency;
        Floats[5,i] := FieldByName('left_money').AsCurrency;
        Floats[6,i] := FieldByName('stock_money').AsCurrency;
        Floats[7,i] := Floats[5,i] - Floats[6,i];
        Floats[8,i] := FieldByName('buy_money3').AsCurrency;
        Floats[9,i] := FieldByName('sale_money').AsCurrency;
        Next;
      end;
      EndUpdate;
    end;
    Row := 1;
  end;

  GridClear(grdBranchDetail2);
  SQLText := 'select b.branchcode, b.name, b.nickname, '
          + '  nvl(bd.limit_money,0) as limit_money, '
          + '  nvl(bd.guaranty_money,0) as guaranty_money, '
          + '  nvl(bd.direct_flag,''0'') as direct_flag, '
          + '  nvl(bd.purchase_flag,''0'') as purchase_flag, '
          + '  nvl(ms.prev_stock_money,0) as prev_stock_money, '
          + '  nvl(ms.stockfix_money,0) as stockfix_money, '
          + '  nvl(ms.ininput_money,0) as ininput_money, '
          + '  nvl(ms.inoutput_money,0) AS inoutput_money, '
          + '  nvl(ms.gift_money,0) as gift_money, '
          + '  nvl(ms.settle_money,0) as settle_money, '
          + '  nvl(ms.account_money,0) AS account_money '
          + 'from branch b, '
          + '  (select branchcode, limit_money, guaranty_money, direct_flag, purchase_flag '
          + '   from bizde '
          + '   where bizcode = ''' + xBizCode + ''' ) bd, '
          + '  (select branchcode, '
          + '     prev_co_money+prev_se_money+prev_ca_money as prev_stock_money, '
          + '     stockfix_co_money+stockfix_se_money+stockfix_ca_money as stockfix_money, '
          + '     ininput_co_money+ininput_se_money+ininput_ca_money as ininput_money, '
          + '     inoutput_co_money+inoutput_se_money+inoutput_ca_money as inoutput_money, '
          + '     gift_co_money+gift_se_money+gift_ca_money as gift_money, '
          + '     settle_money, account_money '
          + '   from month_summary '
          + '   where bizcode = ''' + xBizCode + ''' '
          + '     and summary_date = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' ) ms '
          + 'where b.branchcode = bd.branchcode(+) '
          + '  and b.branchcode = ms.branchcode(+) '
          + 'order by b.branchcode ';
  with dm1.OraQuery5, grdBranchDetail2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 2;
    end else begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RowCount do begin
        Cells[0, i] := FieldByName('nickname').AsString;
        Floats[1,i] := FieldByName('limit_money').AsCurrency;
        Floats[2,i] := FieldByName('guaranty_money').AsCurrency;
        Cells[3, i] := '';
        if (FieldByName('direct_flag').AsString = '1') and (FieldByName('purchase_flag').AsString = '0') then
          Cells[3, i] := '직거래';
        if (FieldByName('direct_flag').AsString = '0') and (FieldByName('purchase_flag').AsString = '1') then
          Cells[3, i] := '현매';
        if (FieldByName('direct_flag').AsString = '1') and (FieldByName('purchase_flag').AsString = '1') then
          Cells[3, i] := '직거래/현매';
        Floats[4, i] := FieldByName('settle_money').AsCurrency + FieldByName('account_money').AsCurrency;
        Floats[5, i] := FieldByName('prev_stock_money').AsCurrency;
        Floats[6, i] := FieldByName('ininput_money').AsCurrency;
        Floats[7, i] := FieldByName('inoutput_money').AsCurrency;
        Floats[8, i] := FieldByName('gift_money').AsCurrency;
        Floats[9, i] := FieldByName('stockfix_money').AsCurrency;
        Next;
      end;
      Endupdate;
    end;
    Row := 1;
  end;
end;

procedure TBM712.grdBranchDetailGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..9]) then HAlign := taRightJustify;
end;

procedure TBM712.grdBranchDetailGetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 0) and (ARow < grdBranchDetail.RowCount-1) and (ACol in [5, 7]) then ABrush.Color := clInfoBk;
end;

procedure TBM712.grdPayPlanCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol in [5..8] then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM712.grdPayPlanCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
var
  i : integer;
begin
  if ACol in [5..8] then begin
    if Value = '' then Value := '0';
    grdMain.BeginUpdate;
    Value := FormatFloat('#,##0', grdPayPlan.Floats[ACol, ARow]);
    grdMain.EndUpdate;

    with grdPayPlan do begin
      for i := 2 to RowCount-2 do Floats[9, i] := RowSum(i, 5, 8);
      Floats[1,RowCount-1] := ColumnSum(1,2,RowCount-2);
      Floats[2,RowCount-1] := ColumnSum(2,2,RowCount-2);
      Floats[3,RowCount-1] := ColumnSum(3,2,RowCount-2);
      Floats[4,RowCount-1] := ColumnSum(4,2,RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5,2,RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6,2,RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7,2,RowCount-2);
      Floats[8,RowCount-1] := ColumnSum(8,2,RowCount-2);
      Floats[9,RowCount-1] := ColumnSum(9,2,RowCount-2);
      FloatingFooter.Invalidate;
    end;
  end;
end;

procedure TBM712.grdPayPlanGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..9]) then HAlign := taRightJustify;
  if (ARow = grdPayPlan.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM712.grdPayPlanGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if not (ARow in [0, 1, grdPayPlan.RowCount-1]) then begin
    if (ACol in [5..8]) then begin
      ABrush.Color := clInfoBk;
      AFont.Color := clRed;
    end;
    if (ACol = 9) then ABrush.Color := $00F0D9BB;
  end;
end;

procedure TBM712.grdPayPlanGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if ACol in [5..8] then AEditor := edPositiveNumeric;
end;

end.
