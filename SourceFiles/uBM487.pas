unit uBM487;

interface

uses
  GUnit, tmsuFlxFormats,
  Vcl.Forms, Vcl.Dialogs, tmsAdvGridExcel, Vcl.StdCtrls, CurrEdit, Vcl.ExtCtrls,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  LMDCustomStatusBar, LMDStatusBar, LMDCustomButton, LMDButton, Vcl.Controls,
  Vcl.Grids, AdvObj, BaseGrid, AdvGrid, LMDControl, LMDCustomControl,
  LMDCustomPanel, LMDCustomBevelPanel, LMDSimplePanel, System.Classes,
  Vcl.ComCtrls;

type
  TBM487 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    DetailPanel: TLMDSimplePanel;
    Label44: TLabel;
    grdDetail: TAdvStringGrid;
    Label8: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    SaveDialog1: TSaveDialog;
    btnFind: TLMDButton;
    cmbbxBranch: TComboBox;
    Label9: TLabel;
    dtpFromDate: TDateTimePicker;
    Label35: TLabel;
    dtpToDate: TDateTimePicker;
    AdvGridExcelIO2: TAdvGridExcelIO;
    grdMain: TAdvStringGrid;
    Splitter1: TSplitter;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
      GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnFindClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM487: TBM487;
  SQLText: string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind3, uBizFind1, uPubFind1;

procedure TBM487.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 7..16] then Format.Format := '#,##0';
end;

procedure TBM487.AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
  GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0 .. 3, 5, 6, 17] then ExportCellAsString := True;
  if GridCol in [4, 7 .. 16] then ExportCellAsString := False;
end;

procedure TBM487.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM487.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  GridClear(grdDetail);
  Screen.Cursor := crSQLWait;

  SQLText := 'select bk.branchcode, bh.nickname, db.remark_code, dr.deposit_remark, '
           + '  sum(db.deposit_money) as deposit_money '
           + 'from deposit_book db, deposit_bank bk, deposit_remark dr, branch bh '
           + 'where db.bank_code = bk.bank_code '
           + '  and db.remark_code = dr.remark_code '
           + '  and bk.branchcode = bh.branchcode '
           + '  and db.deposit_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if cmbbxBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '  and bk.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + 'group by bk.branchcode, bh.nickname, dr.deposit_remark, db.remark_code '
           + 'order by bk.branchcode, dr.deposit_remark ';
  with grdMain, dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := inttostr(i);
        Cells[1, i] := FieldByName('nickname').AsString;
        Cells[2, i] := FieldByName('deposit_remark').AsString;
        Floats[3,i] := FieldByName('deposit_money').AsCurrency;
        Cells[4, i] := FieldByName('remark_code').AsString;
        Cells[5, i] := FieldByName('branchcode').AsString;
        Next;
      end;
      EndUpdate;

      Cells[1, RowCount-1] := '합     계';
      Floats[3, RowCount-1] := ColumnSum(3, 1, RowCount-2);
      FloatingFooter.Invalidate;
      Row := 1;
      OnRowChanging(Sender, 0, 1, Allow);
      SetFocus;
    end else begin
      RowCount := 3;
      Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM487.DetailDataFetch(iRow: Integer);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  GridClear(grdDetail);
  Screen.Cursor := crSQLWait;

  SQLText := 'select bk.branchcode, bk.bank_code, bk.bank_account, db.deposit_date, '
           + '  db.deposit_time, db.remark_code, db.deposit_money, db.reg_date, '
           + '  dr.deposit_remark, db.deposit_kind '
           + 'from deposit_book db, deposit_bank bk, deposit_remark dr '
           + 'where db.bank_code = bk.bank_code '
           + '  and db.remark_code = dr.remark_code '
           + '  and db.remark_code = ''' + grdMain.Cells[4, iRow] + ''' '
           + '  and bk.branchcode = ''' + grdMain.Cells[5, iRow] + ''' '
           + '  and db.deposit_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + 'order by db.deposit_date, db.deposit_time ';
  //--showmessage(SQLText);
  with grdDetail, dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := inttostr(i);
        Cells[1, i] := Copy(FieldByName('deposit_date').AsString,1,4) + '-'
                     + COpy(FieldByName('deposit_date').AsString,5,2) + '-'
                     + Copy(FieldByName('deposit_date').AsString,7,2) + ' '
                     + Copy(FieldByName('deposit_time').AsString,1,2) + ':'
                     + Copy(FieldByName('deposit_time').AsString,3,2) + ':'
                     + Copy(FieldByName('deposit_time').AsString,5,2);
        Cells[2, i] := FieldByName('deposit_remark').AsString;
        Floats[3,i] := FieldByName('deposit_money').AsCurrency;
        Cells[4, i] := FieldByName('deposit_kind').AsString;
        Next;
      end;
      EndUpdate;

      Cells[1, RowCount-1] := '합     계';
      Floats[3, RowCount-1] := ColumnSum(3, 1, RowCount-2);
      FloatingFooter.Invalidate;

      Row := 1;
      SetFocus;
    end else begin
      RowCount := 3;
      Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crdefault;
end;

procedure TBM487.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM487.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM487.FormCreate(Sender: TObject);
var
  i, nIndex : Integer;
begin
  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM487.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
end;

procedure TBM487.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 1) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 3) then HAlign := taRightJustify;
end;

procedure TBM487.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 3) then HAlign := taRightJustify;
end;

procedure TBM487.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

end.
