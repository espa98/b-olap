unit uBM150_1;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel;

type
  TBM150_1 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    DetailPanel: TPanel;
    Label6: TLabel;
    edtFindMemNumber: TEdit;
    edtFindMemName: TEdit;
    Label3: TLabel;
    grdDetail1: TAdvStringGrid;
    Label2: TLabel;
    Label4: TLabel;
    grdDetail2: TAdvStringGrid;
    Panel4: TPanel;
    btnExcelSave: TLMDButton;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    dtpFromDate: TDateTimePicker;
    Label35: TLabel;
    dtpToDate: TDateTimePicker;
    Label9: TLabel;
    btnFind: TLMDButton;
    ExcelGrid: TAdvStringGrid;
    AdvGridExcelIO1: TAdvGridExcelIO;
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
    procedure grdDetail2GetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnCloseClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure btnExcelSaveClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
    tmpLabel : string;
  public
    { Public declarations }
    procedure InitDataFetch(xMemberCode: string);
  end;

var
  BM150_1: TBM150_1;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM150_1.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..10] then ExportCellAsString := True;
end;

procedure TBM150_1.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM150_1.btnExcelSaveClick(Sender: TObject);
var
  i, n : integer;
  Allow : Boolean;
begin
  GridClear(ExcelGrid);
  ExcelGrid.RowCount := 2;
  ExcelGrid.BeginUpdate;
  for i := 1 to grdDetail1.RowCount-1 do begin
    if ExcelGrid.Cells[0, 1] <> '' then ExcelGrid.AddRow;

    grdDetail1.OnRowChanging(Sender, 0, i, Allow);

    ExcelGrid.Cells[0, ExcelGrid.RowCount-1] := grdDetail1.Cells[0, i];
    ExcelGrid.Cells[1, ExcelGrid.RowCount-1] := grdDetail1.Cells[1, i];
    ExcelGrid.Cells[2, ExcelGrid.RowCount-1] := grdDetail1.Cells[2, i];
    ExcelGrid.Cells[3, ExcelGrid.RowCount-1] := grdDetail1.Cells[3, i];
    ExcelGrid.Cells[4, ExcelGrid.RowCount-1] := grdDetail1.Cells[4, i];
    ExcelGrid.Cells[5, ExcelGrid.RowCount-1] := grdDetail1.Cells[5, i];
    ExcelGrid.Cells[6, ExcelGrid.RowCount-1] := grdDetail1.Cells[6, i];
    ExcelGrid.Cells[7, ExcelGrid.RowCount-1] := grdDetail1.Cells[7, i];
    ExcelGrid.Cells[8, ExcelGrid.RowCount-1] := grdDetail1.Cells[8, i];
    ExcelGrid.Cells[9, ExcelGrid.RowCount-1] := grdDetail1.Cells[9, i];
    ExcelGrid.Cells[10,ExcelGrid.RowCount-1] := grdDetail1.Cells[10,i];

    if i <> grdDetail1.RowCount-1 then begin
      for n := 0 to grdDetail2.RowCount-1 do begin
        ExcelGrid.AddRow;
        ExcelGrid.Cells[0, ExcelGrid.RowCount-1] := '';
        ExcelGrid.Cells[1, ExcelGrid.RowCount-1] := grdDetail2.Cells[0, n];
        ExcelGrid.Cells[2, ExcelGrid.RowCount-1] := grdDetail2.Cells[1, n];
        ExcelGrid.Cells[3, ExcelGrid.RowCount-1] := grdDetail2.Cells[2, n];
        ExcelGrid.Cells[4, ExcelGrid.RowCount-1] := grdDetail2.Cells[3, n];
        ExcelGrid.Cells[5, ExcelGrid.RowCount-1] := grdDetail2.Cells[4, n];
        ExcelGrid.Cells[6, ExcelGrid.RowCount-1] := grdDetail2.Cells[5, n];
        ExcelGrid.Cells[7, ExcelGrid.RowCount-1] := grdDetail2.Cells[6, n];
        ExcelGrid.Cells[8, ExcelGrid.RowCount-1] := grdDetail2.Cells[7, n];
        ExcelGrid.Cells[9, ExcelGrid.RowCount-1] := grdDetail2.Cells[8, n];
        ExcelGrid.Cells[10,ExcelGrid.RowCount-1] := grdDetail2.Cells[9, n];
      end;
    end;
  end;
  ExcelGrid.EndUpdate;

  ExcelExport1(ExcelGrid, AdvGridExcelIO1);

  grdDetail1.Row := 1;
  grdDetail1.OnRowChanging(Sender, 0, 1, Allow);
  grdDetail1.SetFocus;
end;

procedure TBM150_1.btnFindClick(Sender: TObject);
begin
  InitDataFetch(edtFindMemNumber.Text);
end;

procedure TBM150_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM150_1.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdDetail1.HideColumns(11, 16);
end;

procedure TBM150_1.FormShow(Sender: TObject);
begin
  tmpLabel := Label4.Caption;
  dtpFromDate.Date := Now() - 90;
  dtpToDate.Date := Now();
  InitDataFetch(edtFindMemNumber.Text);
  grdDetail1.SetFocus;
end;

procedure TBM150_1.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 3, 7..9]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 4, 5]) then HAlign := taRightJustify;
  if (ARow = grdDetail1.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM150_1.grdDetail1GetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    1, 3, 6..10 : AStyle := ssAlphabetic;
        2, 4, 5 : AStyle := ssFinancial;
  end;
end;

procedure TBM150_1.grdDetail1RowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
var
  ssql : String;
  i : Integer;
begin
  ssql := 'select s.salede_index, s.goodscode, s.goodsname, s.ea, '
        + '  s.price, s.dc_price, s.sale_money, s.goods_price, s.salediv_flag, '
        + '  g.writer, p.name as pname '
        + ' from goods g, pub p, '
        + '     (select salede_index, goodscode, goodsname, ea, price, dc_price, '
        + '        sale_money, goods_price, salediv_flag '
        + '      from salede '
        + '      where branchcode = ''' + grdDetail1.Cells[13, NewRow] + ''' '
        + '        and sale_date = ''' + grdDetail1.Cells[14, NewRow] + ''' '
        + '        and pos_no = ''' + grdDetail1.Cells[7, NewRow] + ''' '
        + '        and salecode = ''' + grdDetail1.Cells[8, NewRow] + ''' '
        + '     union all '
        + '      select salede_index, goodscode, goodsname, ea, price, dc_price, '
        + '        sale_money, goods_price, salediv_flag '
        + '      from tsalede '
        + '      where branchcode = ''' + grdDetail1.Cells[13, NewRow] + ''' '
        + '        and sale_date = ''' + grdDetail1.Cells[14, NewRow] + ''' '
        + '        and pos_no = ''' + grdDetail1.Cells[7, NewRow] + ''' '
        + '        and salecode = ''' + grdDetail1.Cells[8, NewRow] + ''' '
        + '     ) s '
        + ' where s.goodscode = g.goodscode(+) '
        + '   and g.pubcode = p.pubcode(+) '
        + ' order by s.salede_index ';
  with dm1.OraQuery9, grdDetail2 do begin
    Close;
    SQL.Clear;
    SQL.Text := ssql;
    Open;
    if Recordcount > 0 then begin
      GridClear(grdDetail2);
      RowCount := RecordCount + 2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := inttostr(i);
        Cells[1, i] := fieldbyname('pname').asstring;
        Cells[2, i] := fieldbyname('goodsname').asstring;
        Cells[3, i] := fieldbyname('writer').asstring;
        Floats[4,i] := fieldbyname('price').AsCurrency;
        Floats[5,i] := fieldbyname('dc_price').AsCurrency;
        Floats[6,i] := fieldbyname('ea').AsCurrency;
        Floats[7,i] := fieldbyname('sale_money').AsCurrency;
        Floats[8,i] := (fieldbyname('price').AsCurrency * fieldbyname('ea').AsCurrency)
                      - (fieldbyname('dc_price').AsCurrency * fieldbyname('ea').AsCurrency);
        Cells[9, i] := '';
        case fieldbyname('salediv_flag').asinteger of
          1 : Cells[9, i] := '';
          2 : Cells[9, i] := '반품';
          3 : Cells[9, i] := '임시';
          4 : Cells[9, i] := '취소';
        end;
        Cells[10, i] := fieldbyname('salediv_flag').asstring;
        Next;
      end;
      EndUpdate;
      Cells[1,RowCount-1] := '합     계';
      Floats[6,RowCount-1] := 0;
      Floats[7,RowCount-1] := 0;
      Floats[8,RowCount-1] := 0;
      for i := 1 to RowCount-2 do begin
        if Cells[9, i] <> '취소' then begin
          Floats[6, RowCount-1] := Floats[6, RowCount-1] + Floats[6, i];
          Floats[7, RowCount-1] := Floats[7, RowCount-1] + Floats[7, i];
          Floats[8, RowCount-1] := Floats[8, RowCount-1] + Floats[8, i];
        end;
      end;
      FloatingFooter.Invalidate;
    end else begin
      GridClear(grdDetail2);
      RowCount := 3;
    end;
  end;
end;

procedure TBM150_1.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 9) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4..8]) then HAlign := taRightJustify;
  if (ARow = grdDetail2.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM150_1.grdDetail2GetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if grdDetail2.Cells[10, ARow] = '4' then AFont.Color := clRed;
end;

procedure TBM150_1.InitDataFetch(xMemberCode: string);
var
  tmpAllow : Boolean;
  i, nRowCount, mRowCount : integer;
  xFromDate, xToDate : string;
begin
  if Length(Trim(xMemberCode)) = 0 then Exit;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crsqlwait;

  SQLText := 'select point, reg_date from membermanage where mem_no = ''' + xMemberCode + ''' ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    Label4.Caption := tmpLabel
                    + '    현재 적립금 : ' + Add_Comma(fieldbyname('point').AsString)
                    + '    가입일자 : ' + Copy(fieldbyname('reg_date').AsString,1,4)
                    + '-' + Copy(fieldbyname('reg_date').AsString,5,2)
                    + '-' + Copy(fieldbyname('reg_date').AsString,7,2);
  end;

  nRowCount := 0;
  mRowCount := 0;
  GridClear(grdDetail1);
  //--save_or_use in ('0','1','2','9')
  SQLText := 'select s.branchcode, s.sale_date, s.pos_no, s.salecode, s.sale_time, s.emp_no, '
           + '  sum(s.dc_money) as dc_money, b.nickname as branchname, e.name as empname, '
           + '  sum(a.point_money) as point_money, sum(a.point_money2) as point_money2, '
           + '  sum(a.use_money) as use_money '
           + 'from (select branchcode, sale_date, pos_no, salecode, sale_time, nvl(dc_money,0) as dc_money, emp_no '
           + '      from (select * from sale union all select * from tsale) '
           + '      where cancel_flag = ''0'' '
           + '        and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and mem_no = ''' + xMemberCode + ''' '
           + '     ) s, '
           + '     (select branchcode, pos_no, salecode, '
           + '        nvl(decode(save_or_use, ''0'', lay),0) as point_money, '
           + '        nvl(decode(save_or_use, ''2'', lay),0) as point_money2, '
           + '        nvl(decode(save_or_use, ''1'', lay),0) as use_money '
           + '      from (select * from accumulation union all select * from taccumulation) '
           + '      where mem_no = ''' + xMemberCode + ''' '
           + '        and write_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '        and save_or_use in (''0'',''1'') '
           + '      ) a, branch b, employeemanage e '
           + 'where s.branchcode = b.branchcode(+) '
           + '  and s.emp_no = e.emp_no(+) '
           + '  and s.branchcode = a.branchcode(+) '
           + '  and s.pos_no = a.pos_no(+) '
           + '  and s.salecode = a.salecode(+) '
           + 'group by s.branchcode, s.sale_date, s.pos_no, s.salecode, s.sale_time, s.emp_no, b.nickname, e.name ';
  with dm1.OraQuery8, grdDetail1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := RecordCount + 2;
      nRowCount := RecordCount;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := copy(fieldbyname('sale_date').asstring, 1, 4) + '-'
                     + copy(fieldbyname('sale_date').asstring, 5, 2) + '-'
                     + copy(fieldbyname('sale_date').asstring, 7, 2);
        Floats[2,i] := fieldbyname('dc_money').AsCurrency;
        Cells[3, i] := '판매';
        Floats[4,i] := fieldbyname('point_money').AsCurrency;
        Floats[5,i] := fieldbyname('use_money').AsCurrency;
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
    end;
  end;

  //--save_or_use = '2',9'
  SQLText := 'select a.branchcode, a.write_date, a.pos_no, a.salecode, a.save_or_use, '
           + '  a.write_time, a.emp_no, a.lay as point_money2, '
           + '  nvl(b.nickname, a.branchcode) as branchname, nvl(e.name, a.emp_no) as empname '
           + 'from (select * from accumulation union all select * from taccumulation) a, branch b, employeemanage e '
           + 'where a.branchcode = b.branchcode(+) '
           + '  and a.emp_no = e.emp_no(+) '
           + '  and write_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and mem_no = ''' + xMemberCode + ''' '
           + '  and save_or_use in (''2'',''9'') ';
  with dm1.OraQuery8, grdDetail1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if Recordcount > 0 then begin
      RowCount := nRowCount + RecordCount + 2;
      mRowCount := RecordCount;
      BeginUpdate;
      for i := nRowCount + 1 to nRowCount + RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := copy(fieldbyname('write_date').asstring, 1, 4) + '-'
                     + copy(fieldbyname('write_date').asstring, 5, 2) + '-'
                     + copy(fieldbyname('write_date').asstring, 7, 2);
        Floats[2,i] := 0;
        Cells[3, i] := '추가';
        Floats[4,i] := fieldbyname('point_money2').AsCurrency;
        Floats[5,i] := 0 ;  //--fieldbyname('use_money').AsCurrency;
        Cells[6, i] := fieldbyname('branchname').asstring;
        Cells[7, i] := fieldbyname('pos_no').AsString;
        Cells[8, i] := fieldbyname('salecode').AsString;
        Cells[9, i] := copy(fieldbyname('write_time').asstring, 1, 2) + ':'
                     + copy(fieldbyname('write_time').asstring, 3, 2) + ':'
                     + copy(fieldbyname('write_time').asstring, 5, 2);
        Cells[10, i] := fieldbyname('empname').AsString;
        Cells[13,i] := fieldbyname('branchcode').AsString;
        Cells[14,i] := fieldbyname('write_date').AsString;
        Next;
      end;
      EndUpdate;
    end;
  end;

  if (nRowCount = 0) and (mRowCount = 0) then begin
    GridClear(grdDetail1);
    grdDetail1.RowCount := 3;
    Application.MessageBox('자료가 없습니다.', '확인', MB_Ok);
  end else begin
    with grdDetail1 do begin
      BeginUpdate;
      Cells[0,  RowCount-1] := '';
      Cells[1,  RowCount-1] := '합     계';
      Floats[2, RowCount-1] := ColumnSum(2, 1, RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 1, RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
      FloatingFooter.Invalidate;
      EndUpdate;

      SortSettings.Show := True;
      UnHideColumns(11, 16);
      SortSettings.Column := 1;
      QSort;
      AutoNumberCol(0);
      HideColumns(11, 16);
      SortSettings.Show := False;

      Row := 1;
      SetFocus;
      OnRowChanging(grdDetail1, 0, 1, tmpAllow);
    end;
  end;
  Screen.Cursor := crdefault;
end;

end.
