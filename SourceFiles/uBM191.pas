unit uBM191;

interface

uses
  GUnit,  tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel;

type
  TBM191 = class(TForm)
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
    btnClose: TLMDButton;
    Label1: TLabel;
    Label7: TLabel;
    dtpFromDate: TDateTimePicker;
    Label35: TLabel;
    dtpToDate: TDateTimePicker;
    Label9: TLabel;
    btnFind: TLMDButton;
    Label8: TLabel;
    grdExcel: TAdvStringGrid;
    btnExcelSave: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Label10: TLabel;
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
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtFindMemNameKeyPress(Sender: TObject; var Key: Char);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindMemNameEnter(Sender: TObject);
    procedure edtFindMemNameExit(Sender: TObject);
    procedure btnExcelSaveClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure grdExcelGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
  private
    { Private declarations }
    tmpLabel : string;
    procedure InitDataFetch(xMemberCode: string);
  public
    { Public declarations }
    PublicMemberName, PublicMemberCode, PublicFromDate, PublicToDate : string;
  end;

var
  BM191: TBM191;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uMemberFind1;

procedure TBM191.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [2, 3, 4] then Format.Format := '#,##0';
  end else begin
    if GridCol in [5..9] then Format.Format := '#,##0';
  end;
end;

procedure TBM191.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if grdExcel.Cells[12, GridRow] = '1' then begin
    if GridCol in [0, 1, 3, 6..10] then ExportCellAsString := True;
    if GridCol in [2, 4, 5] then ExportCellAsString := False;
  end else if grdExcel.Cells[12, GridRow] = '2' then begin
    if GridCol in [1..4, 10] then ExportCellAsString := True;
    if GridCol in [5..9] then ExportCellAsString := False;
  end;
end;

procedure TBM191.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM191.btnExcelSaveClick(Sender: TObject);
var
  i, n : integer;
begin
  GridClear(grdExcel);
  grdExcel.FixedColor := clSilver;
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
    grdExcel.Cells[10,grdExcel.RowCount-1] := grdDetail1.Cells[10,i];
    grdExcel.Cells[12,grdExcel.RowCount-1] := '1';

    grdExcel.AddRow;
    grdExcel.Cells[1, grdExcel.RowCount-1] := 'NO';
    grdExcel.Cells[2, grdExcel.RowCount-1] := '출판사명';
    grdExcel.Cells[3, grdExcel.RowCount-1] := '도서명';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '저자명';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '정가';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '판매가';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '수량';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '판매금액';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '할인금액';
    grdExcel.Cells[10,grdExcel.RowCount-1] := '구분';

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

procedure TBM191.btnFindClick(Sender: TObject);
begin
  InitDataFetch(edtFindMemNumber.Text);
end;

procedure TBM191.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM191.edtFindMemNameEnter(Sender: TObject);
begin
  edtFindMemName.Clear;
  edtFindMemNumber.Clear;
end;

procedure TBM191.edtFindMemNameExit(Sender: TObject);
begin
  if not edtFindMemName.Modified then Exit;

  if Length(Trim(edtFindMemName.Text)) = 0 then begin
    edtFindMemName.SetFocus;
    Exit;
  end;
end;

procedure TBM191.edtFindMemNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtFindMemName.Text)) = 0  then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from membermanage where name Like ''%' + Trim(edtFindMemName.Text) + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtFindMemName.Text := FieldByName('name').AsString;
        edtFindMemNumber.Text := FieldByName('mem_no').AsString;
      end else begin
        MemberFind1 := TMemberFind1.Create(Self);
        try
          MemberFind1.txtSelectName := edtFindMemName.Text;
          MemberFind1.ShowModal;
        finally
          if MemberFind1.ModalResult = mrOk then begin
            Self.edtFindMemName.Text := MemberFind1.txtSelectName;
            Self.edtFindMemNumber.Text := MemberFind1.txtSelectCode;
          end else begin
            Self.edtFindMemName.Clear;
            Self.edtFindMemNumber.Clear;
          end;
          MemberFind1.Free;
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM191.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[12, ARow] = '1' then begin
    if (ARow > 0) and (ACol in [1, 3, 7..9]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [2, 4, 5]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[12, ARow] = '2' then begin
    if (ARow > 0) and (ACol = 10) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [5..9]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;
end;

procedure TBM191.grdExcelGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if grdExcel.Cells[12, ARow] = '1' then ABrush.Color := clSkyBlue;
end;

procedure TBM191.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM191.FormCreate(Sender: TObject);
begin
  grdDetail1.HideColumns(11, 16);
end;

procedure TBM191.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM191.FormShow(Sender: TObject);
begin
  tmpLabel := Label4.Caption;
  if Length(Trim(PublicFromDate)) <> 0 then begin
    dtpFromDate.Date := StrToDate(PublicFromDate);
    dtpToDate.Date := StrToDate(PublicToDate);
    edtFindMemNumber.Text := PublicMemberCode;
    edtFindMemName.Text := PublicMemberName;

    btnFind.OnClick(Self);
  end else begin
    dtpFromDate.Date := Now() - 90;
    dtpToDate.Date := Now();
    edtFindMemNumber.Clear;
    edtFindMemName.Clear;

    edtFindMemName.SetFocus;
  end;
end;

procedure TBM191.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 3, 7..9]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 4, 5]) then HAlign := taRightJustify;
  if (ARow = grdDetail1.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM191.grdDetail1GetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    1, 3, 6..10 : AStyle := ssAlphabetic;
        2, 4, 5 : AStyle := ssFinancial;
  end;
end;

procedure TBM191.grdDetail1RowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
var
  i : Integer;
begin
  SQLText := 'select s.salede_index, s.goodscode, s.goodsname, s.ea, s.price, s.dc_price, '
           + '  s.sale_money, s.goods_price, s.salediv_flag, g.writer, p.name as pname '
           + 'from goods g, pub p, '
           + '  (select salede_index, goodscode, goodsname, ea, price, dc_price, '
           + '     sale_money, goods_price, salediv_flag '
           + '   from (select * from salede union all select * from tsalede) '
           + '   where branchcode = ''' + grdDetail1.Cells[13, NewRow] + ''' '
           + '     and sale_date = ''' + grdDetail1.Cells[14, NewRow] + ''' '
           + '     and pos_no = ''' + grdDetail1.Cells[7, NewRow] + ''' '
           + '     and salecode = ''' + grdDetail1.Cells[8, NewRow] + ''' '
           + '  ) s '
           + ' where s.goodscode = g.goodscode(+) '
           + '   and g.pubcode = p.pubcode(+) '
           + ' order by s.salede_index ';
  with dm1.OraQuery9, grdDetail2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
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

procedure TBM191.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 9) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4..8]) then HAlign := taRightJustify;
  if (ARow = grdDetail2.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM191.grdDetail2GetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if grdDetail2.Cells[10, ARow] = '4' then AFont.Color := clRed;
end;

procedure TBM191.InitDataFetch(xMemberCode: string);
var
  Allow : Boolean;
  i : integer;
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
           + '   and mem_no = ''' + xMemberCode + ''' '
           + ' union all '
           + ' select branchcode, write_date as sale_date, pos_no, salecode, '
           + '   write_time as sale_time, nvl(emp_no,'''') as emp_no, '
           + '   0 as dc_money, nvl(decode(save_or_use, ''0'', lay),0) as point_money0, '
           + '   nvl(decode(save_or_use, ''1'', lay),0) as point_money1, '
           + '  0 as point_money2, 0 as point_money4, 0 as point_money9 '
           + ' from (select * from accumulation union all select * from taccumulation) '
           + ' where mem_no = ''' + xMemberCode + ''' '
           + '   and write_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '   and save_or_use in (''0'',''1'') '
           + ' union all '
           + ' select branchcode, write_date as sale_date, '
           + '   decode(save_or_use,''2'', branchcode||''92'', ''9'', branchcode||''93'', ''4'', branchcode||''94'', pos_no) as pos_no, '
           + '   salecode, write_time as sale_time, nvl(emp_no,'''') as emp_no, '
           + '   0 as dc_money, 0 as point_money0, 0 as point_money1, '
           + '   nvl(decode(save_or_use, ''2'', lay),0) as point_money2, '
           + '   nvl(decode(save_or_use, ''4'', lay),0) as point_money4, '
           + '   nvl(decode(save_or_use, ''9'', lay),0) as point_money9 '
           + ' from (select * from accumulation union all select * from taccumulation) '
           + ' where mem_no = ''' + xMemberCode + ''' '
           + '   and write_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '   and save_or_use in (''2'',''4'',''9'') '
           + ') s '
           + 'where s.branchcode = bt.branchcode '
           + '  and s.emp_no = e.emp_no(+) '
           + 'group by s.branchcode, s.sale_date, s.pos_no, s.salecode '
           + 'order by sale_date, sale_time, salecode, pos_no ';
  with dm1.OraQuery8, grdDetail1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    GridClear(grdDetail1);
    RowCount := 3;
    if Recordcount > 0 then begin
      BeginUpdate;
      RowCount := RecordCount + 2;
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
      SetFocus;
      OnRowChanging(grdDetail1, 0, 1, Allow);
    end else begin
      Application.MessageBox('자료가 없습니다.', '확인', MB_Ok);
    end;
  end;
  Screen.Cursor := crdefault;
end;

end.
