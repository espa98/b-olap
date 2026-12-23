unit uBM575;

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
  TBM575 = class(TForm)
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
    cmbbxBranch: TComboBox;
    Label2: TLabel;
    dtpToDate: TDateTimePicker;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    grdMainCash: TAdvStringGrid;
    Label4: TLabel;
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
  BM575: TBM575;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM575.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..16] then Format.Format := '#,##0';
end;

procedure TBM575.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol = 0 then ExportCellAsString := True;
  if GridCol in [1..12] then ExportCellAsString := False;
end;

procedure TBM575.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM575.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM575.btnFindClick(Sender: TObject);
var
  i, j, k : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := Copy(FormatDateTime('yyyymmdd', dtpFromDate.Date),3,6) + '000000';
  xToDate := Copy(FormatDateTime('yyyymmdd', dtpToDate.Date),3,6) + '999999';

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  GridClear(grdMainCash);

  SQLText := 'select * '
           + 'from '
           + '  (select inputcode, inputname, count(inputcode) as inputcnt, '
           + '     sum(decode(workflag,''D1'',salemoney1,''D4'',(-1)*salemoney1)) as salemoney1, '
           + '     sum(decode(workflag,''D1'',salemoney22,''D4'',(-1)*salemoney22)) as salemoney2, '
           + '     sum(decode(workflag,''D1'',salemoney33,''D4'',(-1)*salemoney33)) as salemoney3 '
           + '   from '
           + '     (select inputcode, inputname, workflag, salemoney1, salemoney2, salemoney3, '
           + '        decode(salemoney3, 0, decode(salemoney2,0,0,trunc(salemoney2 / 1.1)), salemoney2) as salemoney22, '
           + '        decode(salemoney3, 0, salemoney2 - trunc(salemoney2 / 1.1), salemoney3) as salemoney33 '
           + '      from sale_cards  '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and acceptdate between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and workflag in (''D1'',''D4'') '
           + '     ) '
           + '   group by inputcode, inputname '
           + '  ) '
           + 'where (salemoney1+salemoney2+salemoney3) <> 0 '
           + 'order by inputcode ';
  with dm1.OraQuery1, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := Trim(FieldByName('inputname').AsString);
        Floats[1,i] := FieldByName('inputcnt').AsCurrency;
        Floats[2,i] := FieldByName('salemoney2').AsCurrency;
        Floats[3,i] := FieldByName('salemoney3').AsCurrency;
        Floats[4,i] := FieldByName('salemoney1').AsCurrency;
        Floats[5,i] := Floats[2,i] + Floats[3,i] + Floats[4,i];
        Next;
      end;
      EndUpdate;
      Cells[0, RowCount-1] := '합  계';
      for i := 2 to 5 do Floats[i, RowCount-1] := ColumnSum(i, 1, RowCount-2);
      FloatingFooter.Invalidate;
      Row := 1;
      SetFocus;
    end else begin
      RowCount := 3;
      //--Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;

  SQLText := 'select * '
           + 'from '
           + '( '
           + '  select ''01'' as inputcode, ''현금(소득공제)'' as inputname, count(cardname) as inputcnt, '
           + '    sum(decode(workflag,''B1'',salemoney1,''B2'',(-1)*salemoney1)) as salemoney1, '
           + '    sum(decode(workflag,''B1'',salemoney2,''B2'',(-1)*salemoney2)) as salemoney2, '
           + '    sum(decode(workflag,''B1'',salemoney3,''B2'',(-1)*salemoney3)) as salemoney3 '
           + '  from sale_cards '
           + '  where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '    and acceptdate between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '    and workflag in (''B1'',''B2'') '
           + '  group by inputcode, inputname '
           + ' union all '
           + '  select ''02'' as inputcode, ''현금(소득공제 제외)'' as inputname, count(salecode) as inputcnt, '
           + '    sum(salemoney1) as salemoney1, sum(salemoney2) as salemoney2, sum(salemoney3) as salemoney3 '
           + '  from (select branchcode, pos_no, salecode, '
           + '          (cash_money-cash_repay-return_money+coupon_money+coupon2_money-coupon_repay-coupon2_repay) as salemoney1, '
           + '           0 as salemoney2, 0 as salemoney3 '
           + '        from sale '
           + '        where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '          and sale_date between ''' + '20'+Copy(xFromDate,1,6) + ''' and ''' + '20'+Copy(xToDate,1,6) + ''') s '
           + '  where salemoney1 <> 0 '
           + '    and not exists (select * from sale_cards '
           + '                    where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '                      and acceptdate between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '                      and workflag in (''B1'',''B2'') '
           + '                      and branchcode = s.branchcode '
           + '                      and pos_no = s.pos_no '
           + '                      and salecode = s.salecode) '
           + ') '
           + 'order by inputcode ';
  //--ShowMessage(SQLText);
  with dm1.OraQuery1, grdMainCash do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := Trim(FieldByName('inputname').AsString);
        Floats[1,i] := FieldByName('inputcnt').AsCurrency;
        if (FieldByName('salemoney2').AsCurrency <> 0) and (FieldByName('salemoney3').AsCurrency = 0) then begin
          Floats[2,i] := Trunc(FieldByName('salemoney2').AsCurrency / 1.1);
          Floats[3,i] := FieldByName('salemoney2').AsCurrency - Floats[2,i];
        end else begin
          Floats[2,i] := FieldByName('salemoney2').AsCurrency;
          Floats[3,i] := FieldByName('salemoney3').AsCurrency;
        end;
        Floats[4,i] := FieldByName('salemoney1').AsCurrency;
        Floats[5,i] := Floats[2,i] + Floats[3,i] + Floats[4,i];
        Next;
      end;
      EndUpdate;
      Row := 1;
      SetFocus;
    end else begin
      RowCount := 2;
      //--Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;
  grdMain.Row := 1;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM575.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM575.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM575.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  for i := 0 to grdMain.ColCount-1 do grdMainCash.ColWidths[i] := grdMain.ColWidths[i];
end;

procedure TBM575.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM575.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  cmbbxBranch.SetFocus;
end;

procedure TBM575.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..5]) then HAlign := taRightJustify;
end;

end.
