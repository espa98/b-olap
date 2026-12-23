unit uBM612;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass,
  tmsAdvGridExcel, CurrEdit;

type
  TBM612 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    cmbbxSelectKind3: TComboBox;
    Label26: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    btnVipRegist: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    btnGenRegist: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    MainPanel: TLMDSimplePanel;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    cmbbxSelectKind2: TComboBox;
    cmbbxSelectKind1: TComboBox;
    dtpFromDate: TDateTimePicker;
    Label35: TLabel;
    dtpToDate: TDateTimePicker;
    Label7: TLabel;
    curedtSaleMoney: TCurrencyEdit;
    cmbbxSelectKind4: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure cmbbxSelectKind1KeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxSelectKind3Change(Sender: TObject);
    procedure btnVipRegistClick(Sender: TObject);
    procedure btnGenRegistClick(Sender: TObject);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM612: TBM612;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, uDataUnit, GUnit_3, GUnit_4;

procedure TBM612.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
    if GridCol in [4] then Format.Format := '#,##0';
end;

procedure TBM612.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 5..8] then ExportCellAsString := True;
  if GridCol = 4 then ExportCellAsString := False;
end;

procedure TBM612.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM612.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM612.btnFindClick(Sender: TObject);
var
  i : integer;
  FromDate, ToDate : string;
begin
  FromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  ToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  GridClear(grdMain);

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select b.name as branchname, m.name, m.mem_no, m.div, m.tel, m.hp, m.point, m.addr, '
             + '  nvl(s.dc_money,0) as dc_money '
             + 'from branch b, '
             + '  (select name, mem_no, div, tel, hp, point, addr, branchcode '
             + '   from membermanage ';
    case cmbbxSelectKind1.itemindex of
      0 : SQLText := SQLText + 'where div in (''0'',''1'') ';
      1 : SQLText := SQLText + 'where div = ''1'' ';
      2 : SQLText := SQLText + 'where div = ''0'' ';
    end;
    SQLText := SQLText
             + '  ) m, '
             + '  (select mem_no, nvl(sum(dc_money),0) as dc_money '
             + '   from (select * from sale union all select * from tsale) '
             + '   where sale_date between ''' + FromDate + ''' and ''' + ToDate + ''' '
             + '     and cancel_flag = ''0'' '
             + '     and mem_no is not null ';
    if cmbbxSelectKind2.ItemIndex = 1 then begin
      SQLText := SQLText
             + '     and branchcode in (''201'',''203'',''204'',''206'',''207'',''208'',''209'') ';
    end else if cmbbxSelectKind2.ItemIndex = 2 then begin
      SQLText := SQLText
             + '     and branchcode in (''202'',''205'',''210'') ';
    end;
    SQLText := SQLText
             + '   group by mem_no) s '
             + 'where m.branchcode = b.branchcode '
             + '  and m.mem_no = s.mem_no ';
    if cmbbxSelectKind4.ItemIndex = 0 then begin
      SQLText := SQLText
             + '  and s.dc_money >= ' + CurrToStr(curedtSaleMoney.Value) + ' ';
    end else begin
      SQLText := SQLText
             + '  and s.dc_money < ' + CurrToStr(curedtSaleMoney.Value) + ' ';
    end;
    SQLText := SQLText
             + 'order by dc_money desc, name, mem_no ';
    with dm1.OraQuery3, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('검색조건에 맞는 자료가 존재하지 않습니다', '확인', MB_OK);
        RowCount := 3;
        btnFind.SetFocus;
      end else begin
        RowCount := RecordCount+2;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('name').AsString;
          Cells[2, i] := FieldByName('mem_no').AsString;
          if FieldByName('div').asstring = '0' then begin
            Cells[3,i] := '일반';
          end else begin
            Cells[3,i] := 'VIP';
          end;
          Floats[4,i] := FieldByName('dc_money').AsCurrency;
          Cells[5, i] := FieldByName('tel').AsString;
          Cells[6, i] := FieldByName('hp').AsString;
          if Copy(FieldByName('addr').AsString,1,1) = '=' then begin
            Cells[7, i] := Copy(FieldByName('addr').AsString,2,Length(Trim(FieldByName('addr').AsString))-1);
          end else begin
            Cells[7, i] := FieldByName('addr').AsString;
          end;
          Cells[8, i] := FieldByName('branchname').AsString;
          Next;
        end;
        EndUpdate;
        Cells[1,RowCount-1] := '합     계';
        Floats[4, RowCount-1] := ColumnSum(4, 1, RowCount-2);
        FloatingFooter.Invalidate;
        Row := 1;
        SetFocus;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM612.btnGenRegistClick(Sender: TObject);
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;
  dm1.OraSession1.StartTransaction;
  try
    for i := 1 to grdMain.RowCount-2 do begin
      SQLText := 'update membermanage set div = ''0'' '
               + 'where mem_no = ''' + grdMain.Cells[2, i] + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      grdMain.Row := i;
      grdMain.SetFocus;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('일반회원으로 변경 적용하였습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('일반회원으로 변경이 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
  grdMain.Row := 1;
  grdMain.SetFocus;
end;

procedure TBM612.btnVipRegistClick(Sender: TObject);
var
  i : integer;
begin
  Screen.Cursor := crsqlwait;
  dm1.OraSession1.StartTransaction;
  try
    for i := 1 to grdMain.RowCount-2 do begin
      SQLText := 'update membermanage set div = ''1'' '
               + 'where mem_no = ''' + grdMain.Cells[2, i] + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      grdMain.Row := i;
      grdMain.SetFocus;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('우수회원으로 변경 적용하였습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('우수회원으로 변경이 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
  grdMain.Row := 1;
  grdMain.SetFocus;
end;

procedure TBM612.cmbbxSelectKind1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM612.cmbbxSelectKind3Change(Sender: TObject);
begin
  case cmbbxSelectKind3.ItemIndex of
    0, 2 : begin
             dtpFromDate.Enabled := False;
             dtpToDate.Enabled := False;
           end;
    1, 3 : begin
             dtpFromDate.Enabled := True;
             dtpToDate.Enabled := True;
           end;
  end;
end;

procedure TBM612.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM612.FormCreate(Sender: TObject);
begin
  cmbbxSelectKind1.ItemIndex := 2;
  cmbbxSelectKind2.ItemIndex := 1;
  cmbbxSelectKind3.ItemIndex := 0;
  cmbbxSelectKind4.ItemIndex := 0;

  dtpFromDate.Date := StrToDate('2016-01-01');  //--StrToDate(FormatDateTime('yyyy-mm',Now()) + '-01');
  dtpToDate.Date := Now();
end;

procedure TBM612.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM612.FormShow(Sender: TObject);
var
  i , nIndex : integer;
begin
  nIndex := 0;
  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxSelectKind2.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxSelectKind2.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      if FieldByName('branchcode').AsString = MainForm.UserBranchCode then nIndex := i;
      Next;
    end;
    cmbbxSelectKind2.ItemIndex := nIndex;
  end;

  cmbbxSelectKind1.SetFocus;
end;

procedure TBM612.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2, 3]) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 4) then HAlign := taRightJustify;
end;

procedure TBM612.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol = 4) and (ARow > 0) and (ARow < grdMain.RowCount-1) then ABrush.Color := clInfoBk;
end;

procedure TBM612.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
