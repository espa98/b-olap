unit uBM193_1;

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
  TBM193_1 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    DetailPanel: TPanel;
    Label3: TLabel;
    grdDetail1: TAdvStringGrid;
    Label2: TLabel;
    Label4: TLabel;
    grdDetail2: TAdvStringGrid;
    Panel4: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    dtpFromDate: TDateTimePicker;
    Label35: TLabel;
    dtpToDate: TDateTimePicker;
    Label9: TLabel;
    btnFind: TLMDButton;
    lblMessage: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcelSave: TLMDButton;
    Label6: TLabel;
    Report193_1: TfrxReport;
    StringDS193_1: TfrxUserDataSet;
    grdExcel: TAdvStringGrid;
    Label10: TLabel;
    cmbbxSelectBranch: TComboBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure grdDetail1GetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure grdDetail1RowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnCloseClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelSaveClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    xBranchStr : string;
  public
    { Public declarations }
    PublicItemIndex : integer;
    PublicFromDate, PublicToDate : string;
  end;

var
  BM193_1: TBM193_1;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM193_1.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [4..7] then Format.Format := '#,##0';
  end else if grdExcel.Cells[12, GridRow] = '2' then begin
    if GridCol in [2, 4, 5] then Format.Format := '#,##0';
  end;
end;

procedure TBM193_1.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [0..3, 8, 9] then ExportCellAsString := True;
    if GridCol in [4..7] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '2' then begin
    if GridCol in [0, 1, 3, 6..10] then ExportCellAsString := True;
    if GridCol in [2, 4, 5] then ExportCellAsString := False;
  end;
end;

procedure TBM193_1.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM193_1.btnExcelSaveClick(Sender: TObject);
var
  i, n : integer;
begin
  GridClear(grdExcel);
  grdExcel.RowCount := 1;
  grdExcel.BeginUpdate;
  for i := 1 to grdDetail1.RowCount-2 do begin
    grdExcel.AddRow;
    grdDetail1.Row := i;

    grdExcel.Cells[0, grdExcel.RowCount-1] := grdDetail1.Cells[0, i];
    grdExcel.Cells[1, grdExcel.RowCount-1] := grdDetail1.Cells[1, i];
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdDetail1.Cells[2, i];
    grdExcel.Cells[3, grdExcel.RowCount-1] := grdDetail1.Cells[3, i];
    grdExcel.Cells[4, grdExcel.RowCount-1] := grdDetail1.Cells[4, i];
    grdExcel.Cells[5, grdExcel.RowCount-1] := grdDetail1.Cells[5, i];
    grdExcel.Cells[6, grdExcel.RowCount-1] := grdDetail1.Cells[6, i];
    grdExcel.Cells[7, grdExcel.RowCount-1] := grdDetail1.Cells[7, i];
    grdExcel.Cells[8, grdExcel.RowCount-1] := grdDetail1.Cells[8, i];
    grdExcel.Cells[9, grdExcel.RowCount-1] := grdDetail1.Cells[9, i];
    grdExcel.Cells[12,grdExcel.RowCount-1] := '1';

    grdExcel.AddRow;
    grdExcel.Cells[1, grdExcel.RowCount-1] := 'NO';
    grdExcel.Cells[2, grdExcel.RowCount-1] := '판매일자';
    grdExcel.Cells[3, grdExcel.RowCount-1] := '판매금액';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '구분';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '적립금액';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '사용적립금';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '판매지점';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '포스번호';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '영수증번호';
    grdExcel.Cells[10,grdExcel.RowCount-1] := '판매시간';
    grdExcel.Cells[11,grdExcel.RowCount-1] := '담당자';
    for n := 1 to grdDetail2.RowCount-2 do begin
      grdExcel.AddRow;
      grdDetail2.Row := n;
      grdExcel.Cells[1, grdExcel.RowCount-1] := grdDetail2.Cells[0, n];
      grdExcel.Cells[2, grdExcel.RowCount-1] := grdDetail2.Cells[1, n];
      grdExcel.Cells[3, grdExcel.RowCount-1] := grdDetail2.Cells[2, n];
      grdExcel.Cells[4, grdExcel.RowCount-1] := grdDetail2.Cells[3, n];
      grdExcel.Cells[5, grdExcel.RowCount-1] := grdDetail2.Cells[4, n];
      grdExcel.Cells[6, grdExcel.RowCount-1] := grdDetail2.Cells[5, n];
      grdExcel.Cells[7, grdExcel.RowCount-1] := grdDetail2.Cells[6, n];
      grdExcel.Cells[8, grdExcel.RowCount-1] := grdDetail2.Cells[7, n];
      grdExcel.Cells[9, grdExcel.RowCount-1] := grdDetail2.Cells[8, n];
      grdExcel.Cells[10,grdExcel.RowCount-1] := grdDetail2.Cells[9, n];
      grdExcel.Cells[11,grdExcel.RowCount-1] := grdDetail2.Cells[10,n];
      grdExcel.Cells[12,grdExcel.RowCount-1] := '2';
    end;
  end;
  grdExcel.EndUpdate;
  grdExcel.HideColumns(12,12);

  ExcelExport1(grdExcel, AdvGridExcelIO1);

  grdExcel.UnHideColumns(12,12);
  grdDetail1.Row := 1;
  grdDetail1.SetFocus;
end;

procedure TBM193_1.btnFindClick(Sender: TObject);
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

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail1);

  SQLText := 'select m.name, m.mem_no, m.tel, m.hp, m.point, m.div, '
           + '  decode(m.div,''2'',''플래티넘'',''1'',''프라임'',''패밀리'') as div_text, '
           + '  dc_money, point_money0, point_money1, point_money2, point_money4, point_money9 '
           + 'from membermanage m, '
           + ' (select mem_no, sum(dc_money) as dc_money, '
           + '    sum(point_money0) as point_money0, sum(point_money1) as point_money1, sum(point_money2) as point_money2, '
           + '    sum(point_money4) as point_money4, sum(point_money9) as point_money9 '
           + '  from '
           + '   (select mem_no, nvl(dc_money,0) as dc_money, 0 as point_money0, 0 as point_money1, 0 as point_money2, '
           + '      0 as point_money4, 0 as point_money9 '
           + '    from (select * from sale union all select * from tsale) '
           + '    where sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      and cancel_flag = ''0'' '
           + '      and mem_no is not null ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '   union all '
           + '    select mem_no, 0 as dc_money, nvl(decode(save_or_use,''0'',lay),0) as point_money0, '
           + '      nvl(decode(save_or_use,''1'',lay),0) as point_money1, nvl(decode(save_or_use,''2'',lay),0) as point_money2, '
           + '      nvl(decode(save_or_use,''4'',lay),0) as point_money4, nvl(decode(save_or_use,''9'',lay),0) as point_money9 '
           + '    from (select * from accumulation union all select * from taccumulation) '
           + '    where write_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '      and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + '  ) '
           + 'group by mem_no) s '
           + 'where m.mem_no = s.mem_no '
           + 'order by m.name, m.mem_no ';
  with dm1.OraQuery3, grdDetail1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('name').AsString;
        Cells[2, i] := FieldByName('mem_no').AsString;
        Cells[3, i] := FieldByName('div_text').AsString;
        Floats[4,i] := FieldByName('dc_money').AsCurrency;
        Floats[5,i] := FieldByName('point_money0').AsCurrency
                     + FieldByName('point_money2').AsCurrency
                     + FieldByName('point_money4').AsCurrency
                     + FieldByName('point_money9').AsCurrency;
        Floats[6,i] := FieldByName('point_money1').AsCurrency;
        Floats[7,i] := FieldByName('point').AsCurrency;
        Cells[8, i] := FieldByName('tel').AsString;
        Cells[9, i] := FieldByName('hp').AsString;
        Next;
      end;
      EndUpdate;
      Cells[1,  RowCount-1] := '합     계';
      Floats[4, RowCount-1] := ColumnSum(4, 1, RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 1, RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
      FloatingFooter.Invalidate;
      Application.ProcessMessages;

      Row := 1;
      SetFocus;
      OnRowChanging(grdDetail1, 0, 1, Allow);
    end else begin
      GridClear(grdDetail1);
      RowCount := 3;
      Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM193_1.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM193_1.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[12, ARow] = '1' then begin
    if (ARow > 0) and (ACol in [0, 2, 3]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [4..7]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '2' then begin
    if (ARow > 0) and (ACol in [2, 4, 8..10]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [3, 5, 6]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;
end;

procedure TBM193_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM193_1.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdDetail1.HideColumns(10, 16);
  grdDetail2.HideColumns(11, 16);

  nIndex := 0;
  if MainForm.UserLevel3 = 'N' then begin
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
        if FieldByName('branchcode').AsString = MainForm.UserBranchCode then nIndex := i;
        Next;
      end;
      cmbbxSelectBranch.ItemIndex := nIndex;
    end;
  end else begin
    SQLText := 'select * from branch where branchcode = ''' + MainForm.UserBranchCode + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxSelectBranch.Clear;
      cmbbxSelectBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      cmbbxSelectBranch.ItemIndex := nIndex;
    end;
  end;
end;

procedure TBM193_1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM193_1.FormShow(Sender: TObject);
begin
  if Length(Trim(PublicFromDate)) <> 0 then begin
    cmbbxSelectBranch.ItemIndex := PublicItemIndex;
    dtpFromDate.Date := StrToDate(PublicFromDate);
    dtpToDate.Date := StrToDate(PublicToDate);
    btnFind.OnClick(Self);
  end else begin
    cmbbxSelectBranch.ItemIndex := 0;
    dtpFromDate.Date := Now();
    dtpToDate.Date := Now();
    dtpFromDate.SetFocus;
  end;
end;

procedure TBM193_1.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2, 3]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4..7]) then HAlign := taRightJustify;
  if (ARow = grdDetail1.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM193_1.grdDetail1GetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    1, 3, 6..10 : AStyle := ssAlphabetic;
        2, 4, 5 : AStyle := ssFinancial;
  end;
end;

procedure TBM193_1.grdDetail1RowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  lblMessage.Caption := '회원명 : ' + grdDetail1.Cells[1, NewRow];
  GridClear(grdDetail2);
  grdDetail2.RowCount := 3;

  SQLText := 'select s.branchcode, s.sale_date, s.pos_no, s.salecode, '
           + '  max(s.sale_time) as sale_time, max(bt.nickname) as branchname, '
           + '  max(e.name) as empname, max(s.emp_no) as emp_no,'
           + '  sum(s.dc_money) as dc_money, sum(s.point_money0) as point_money0, '
           + '  sum(s.point_money1) as point_money1, sum(s.point_money2) as point_money2, '
           + '  sum(s.point_money4) as point_money4, sum(s.point_money9) as point_money9 '
           + 'from  branch bt, employeemanage e, '
           + '(select branchcode, sale_date, pos_no, salecode, sale_time, nvl(emp_no,'''') as emp_no, '
           + '   nvl(dc_money,0) as dc_money, 0 as point_money0, 0 as point_money1, 0 as point_money2, '
           + '  0 as point_money4, 0 as point_money9 '
           + ' from (select * from sale union all select * from tsale) '
           + ' where cancel_flag = ''0'' '
           + '   and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '   and mem_no = ''' + grdDetail1.Cells[2, NewRow] + ''' ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '   and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + ' union all '
           + ' select branchcode, write_date as sale_date, pos_no, salecode, '
           + '   write_time as sale_time, nvl(emp_no,'''') as emp_no, '
           + '   0 as dc_money, nvl(decode(save_or_use, ''0'', lay),0) as point_money0, '
           + '   nvl(decode(save_or_use, ''1'', lay),0) as point_money1, '
           + '  0 as point_money2, 0 as point_money4, 0 as point_money9 '
           + ' from (select * from accumulation union all select * from taccumulation) '
           + ' where mem_no = ''' + grdDetail1.Cells[2, NewRow] + ''' '
           + '   and write_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '   and save_or_use in (''0'',''1'') ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '   and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + ' union all '
           + ' select branchcode, write_date as sale_date, '
           + '   decode(save_or_use,''2'', branchcode||''92'', ''9'', branchcode||''93'', ''4'', branchcode||''94'', pos_no) as pos_no, '
           + '   salecode, write_time as sale_time, nvl(emp_no,'''') as emp_no, '
           + '   0 as dc_money, 0 as point_money0, 0 as point_money1, '
           + '   nvl(decode(save_or_use, ''2'', lay),0) as point_money2, '
           + '   nvl(decode(save_or_use, ''4'', lay),0) as point_money4, '
           + '   nvl(decode(save_or_use, ''9'', lay),0) as point_money9 '
           + ' from (select * from accumulation union all select * from taccumulation) '
           + ' where mem_no = ''' + grdDetail1.Cells[2, NewRow] + ''' '
           + '   and write_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '   and save_or_use in (''2'',''4'',''9'') ';
  if cmbbxSelectBranch.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '   and branchcode = ''' + IntToStr(Integer(cmbbxSelectBranch.Items.Objects[cmbbxSelectBranch.ItemIndex])) + ''' ';
  end;
  SQLText := SQLText
           + ') s '
           + 'where s.branchcode = bt.branchcode '
           + '  and s.emp_no = e.emp_no(+) '
           + 'group by s.branchcode, s.sale_date, s.pos_no, s.salecode '
           + 'order by sale_date, sale_time, salecode, pos_no ';
  with dm1.OraQuery8, grdDetail2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount + 2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := copy(fieldbyname('sale_date').asstring, 1, 4) + '-'
                     + copy(fieldbyname('sale_date').asstring, 5, 2) + '-'
                     + copy(fieldbyname('sale_date').asstring, 7, 2);
        Floats[2,i] := fieldbyname('dc_money').AsCurrency;
        Cells[3, i] := '판매';
        if fieldbyname('point_money2').AsCurrency + fieldbyname('point_money9').AsCurrency <> 0 then begin
          Cells[3, i] := '추가';
        end else if fieldbyname('point_money4').AsCurrency <> 0 then begin
          Cells[3, i] := '조정';
        end;
        Floats[4,i] := fieldbyname('point_money0').AsCurrency
                     + fieldbyname('point_money2').AsCurrency
                     + fieldbyname('point_money4').AsCurrency
                     + fieldbyname('point_money9').AsCurrency;
        Floats[5,i] := fieldbyname('point_money1').AsCurrency;
        Cells[6, i] := fieldbyname('branchname').asstring;
        Cells[7, i] := fieldbyname('pos_no').AsString;
        Cells[8, i] := fieldbyname('salecode').AsString;
        Cells[9, i] := copy(fieldbyname('sale_time').asstring, 1, 2) + ':'
                     + copy(fieldbyname('sale_time').asstring, 3, 2) + ':'
                     + copy(fieldbyname('sale_time').asstring, 5, 2);
        Cells[10, i] := fieldbyname('empname').AsString;
        Cells[13,i] := fieldbyname('branchcode').AsString;
        Cells[14,i] := fieldbyname('sale_date').AsString;
        Next;
      end;
      EndUpdate;

      Cells[0,  RowCount-1] := '';
      Cells[1,  RowCount-1] := '합     계';
      Floats[2, RowCount-1] := ColumnSum(2, 1, RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 1, RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
      FloatingFooter.Invalidate;

      Row := 1;
    end;
  end;
end;

procedure TBM193_1.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 3, 7..9]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 4, 5]) then HAlign := taRightJustify;
  if (ARow = grdDetail2.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

end.
