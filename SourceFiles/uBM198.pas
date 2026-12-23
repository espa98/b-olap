unit uBM198;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.DateUtils, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel;

type
  TBM198 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    DetailPanel: TPanel;
    Label1: TLabel;
    grdDetail: TAdvStringGrid;
    StatusBar1: TStatusBar;
    btnFind: TLMDButton;
    Label2: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    dtpDate2: TDateTimePicker;
    btnChangeCall: TLMDButton;
    Panel3: TPanel;
    Label4: TLabel;
    chkbxDate: TCheckBox;
    dtpDateStart: TDateTimePicker;
    dtpDateEnd: TDateTimePicker;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    cmbbxBranch: TComboBox;
    Label8: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure grdDetailClickSort(Sender: TObject; ACol: Integer);
    procedure grdDetailGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure btnCloseClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdDetailCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnChangeCallClick(Sender: TObject);
    procedure chkbxDateClick(Sender: TObject);
    procedure dtpDate2Change(Sender: TObject);
  private
    { Private declarations }
    ArrayLocate : Array of string;
  public
    { Public declarations }
  end;

var
  BM198: TBM198;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM198.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [8..11] then Format.Format := '#,##0';
end;

procedure TBM198.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..7, 12] then ExportCellAsString := True;
  if GridCol in [8..11] then ExportCellAsString := False;
end;

procedure TBM198.btnChangeCallClick(Sender: TObject);
var
  i : integer;
  xOrderCode, xReceipCode : string;
  Allow : Boolean;

  xComputeCode, xComputeKind, xComputeDate, xComputeDate1, xComputeDate2, xComputeBranch : string;

  xMemNo, xMemName, xRegistDate, xPhoneNo, xRegistBranch : string;
  xIndexNo : integer;
  xLastSaleDate1, xLastSaleDate2 : string;
  xCurrentMileage, xMileageMoney, xUseMoney, xDeleteMoney : Currency;
begin
  Screen.Cursor := crSQLWait;

  try
    with grdDetail do begin

      SQLText := 'select max(compute_no) as compute_no from member_compute_mst '
               + ' where compute_no like ''' + FormatDateTime('yyyymmdd', Now()) + '%'' ';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if fieldbyname('compute_no').asstring = '' then
          xComputeCode := FormatDateTime('yyyymmdd', Now()) + '0001'
        else begin
          xComputeCode := FloatToStr(fieldbyname('Compute_no').AsFloat + 1);
        end;
      end;

      xComputeKind := '1';
      if chkbxDate.Checked then xComputeKind := '2';

      xComputeDate := FormatDateTime('yyyymmdd', Now());
      if xComputeKind = '1' then begin
        xComputeDate1 := FormatDateTime('yyyymmdd', dtpDate2.Date);
        xComputeDate2 := FormatDateTime('yyyymmdd', dtpDate2.Date);
      end else begin
        xComputeDate1 := FormatDateTime('yyyymmdd', dtpDateStart.Date);
        xComputeDate2 := FormatDateTime('yyyymmdd', dtpDateEnd.Date);
      end;
      if cmbbxBranch.ItemIndex = 0 then begin
        xComputeBranch := '200';
      end else begin
        xComputeBranch := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
      end;

      //--Member_compute_mst
      SQLText := 'insert into member_compute_mst (compute_no, compute_date, compute_date1, compute_date2, '
               + '  compute_kind1, compute_kind2, compute_branch, emp_no) '
               + ' values ( '
               + ' ''' + xComputeCode + ''', '
               + ' ''' + xComputeDate + ''', '
               + ' ''' + xComputeDate1 + ''', '
               + ' ''' + xComputeDate2 + ''', '
               + ' ''' + xComputeKind + ''', '
               + ' ''' + xComputeKind + ''', '
               + ' ''' + xComputeBranch + ''', '
               + ' ''' + MainForm.UserCode + ''') ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      for i := 1 to RowCount-2 do begin

        Row := i;
        SetFocus;
        Application.ProcessMessages;

        GetCheckBoxState(12, i, Allow);

        if Allow then begin
          xIndexNo := Ints[0, i];
          xMemNo := Cells[1, i];
          xMemName := Cells[2, i];
          xRegistDate := Cells[3, i];
          xPhoneNo := Cells[4, i];

          xRegistBranch := Trim(Cells[5, i]);

          xLastSaleDate1 := Cells[6, i];
          xLastSaleDate2 := Cells[7, i];

          xCurrentMileage := Floats[8, i];
          xMileageMoney := Floats[9, i];
          xUseMoney := Floats[10, i];
          xDeleteMoney := Floats[11, i];

          SQLText := 'insert into member_compute_detail (compute_no, indexed_no, mem_no, mem_name, regist_date, '
                   + '  phone_no, regist_branch, last_saledate1, last_saledate2, current_mileage, mileage_money, '
                   + '  use_money, delete_money, emp_no) '
                   + ' values ( '
                   + ' ''' + xComputeCode + ''', '
                   + '   ' + IntToStr(xIndexNo) + ', '
                   + ' ''' + xMemNo + ''', '
                   + ' ''' + xMemName + ''', '
                   + ' ''' + xRegistDate + ''', '
                   + ' ''' + xPhoneNo + ''', '
                   + ' ''' + xRegistBranch + ''', '
                   + '   ' + xLastSaleDate1 + ', '
                   + '   ' + xLastSaleDate2 + ', '
                   + '   ' + FloatToStr(xCurrentMileage) + ', '
                   + '   ' + FloatToStr(xMileageMoney) + ', '
                   + '   ' + FloatToStr(xUseMoney) + ', '
                   + '   ' + FloatToStr(xDeleteMoney) + ', '
                   + ' ''' + MainForm.UserCode + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;

          //--membermanage
          {
          SQLText := 'update membermanage set '
                   + '  point = point - ' + FloatToStr(Floats[11, i]) + ' '
                   + 'where mem_no = ''' + Cells[1, i] + ''' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
          }

          //--accumulation
          {
          SQLText := 'select max(to_number(order_no)) as order_no '
                   + 'from accumulation '
                   + 'where write_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' ';
          with dm1.OraQuery7 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if fieldbyname('order_no').asstring = '' then
              xOrderCode := '1'
            else begin
              xOrderCode := inttostr(fieldbyname('order_no').asinteger+1);
            end;
          end;
          SQLText := 'insert into accumulation (mem_no, write_date, order_no, '
                   + '  save_or_use, branchcode, lay, pos_no, salecode ) '
                   + ' values ( '
                   + ' ''' + Cells[1, i] + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                   + ' ''' + xOrderCode + ''', '
                   + ' ''4'', '
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + '   ' + FloatToStr(Floats[11, i] * (-1)) + ', '
                   + ' ''' + MainForm.UserBranchCode + '91'', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()) + '0000'') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
          }

          //--sale_mileage
          {
          SQLText := 'select max(salecode) as MaxCode '
                   + ' from from sale '
                   + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '   and pos_no = ''' + MainForm.UserBranchCode + '91'' '
                   + '   and salecode like ''' + FormatDateTime('yyyymmdd', Now()) + '%'' ';
          with dm1.OraQuery7 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if fieldbyname('MaxCode').asstring = '' then begin
              xReceipCode := FormatDateTime('yyyymmdd', dtpDate1.Date)+'0001';
            end else begin
              xReceipCode := inttostr(fieldbyname('MaxCode').asinteger+1);
            end;
          end;
          SQLText := 'insert into sale_mileage (branchcode, pos_no, sale_date, salecode, mem_no, '
                   + '  mem_name, mileage1, mileage2, mileage3, mileage4) '
                   + ' values ( '
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + MainForm.UserBranchCode + '91'', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                   + ' ''' + xReceipCode + ''', '
                   + ' ''' + Cells[1, i] + ''', '
                   + ' ''' + Cells[2, i] + ''', '
                   + '   ' + FloatToStr(Floats[8, i]) + ', '
                   + '   0, '
                   + '   ' + FloatToStr(Floats[11, i]) + ', '
                   + '   ' + floattostr(Floats[8, i] - Floats[11, i]) + ') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
          }
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('적립금을 정리하였습니다.', '확인', MB_OK);
    //--btnCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('적립금 정리에 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM198.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM198.btnExcelClick(Sender: TObject);
begin
  if grdDetail.Cells[1, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdDetail, AdvGridExcelIO1, '위치분류현황');
  grdDetail.SetFocus;
end;

procedure TBM198.btnFindClick(Sender: TObject);
var
  i : integer;
  FromDate, ToDate : string;
begin
  Screen.Cursor := crSQLWait;
  try
    if chkbxDate.Checked then begin
      FromDate := FormatDateTime('yyyymmdd', dtpDateStart.Date);
      ToDate := FormatDateTime('yyyymmdd', dtpDateEnd.Date);

      SQLText := 'select m.mem_no, m.name, m.reg_date, m.hp, bh.nickname as branchname, '
               + '  ms.last_date1, ms.last_date1 as last_date2, m.point, ms.mileage2 as mileage2, '
               + '  ms.mileage3 as mileage3, m.point as mileage4 '
               + 'from '
               + ' (select mem_no, name, point, reg_date, hp, branchcode '
               + '  from membermanage '
               + '  where reg_date < ''' + FromDate + ''' '
               + '    and point <> 0 '
               + '    and not exists (select distinct mem_no from sale '
               + '                    where mem_no is not null '
               + '                      and sale_date between ''' + FromDate + ''' and ''' + ToDate + ''' '
               + '                      and mem_no = membermanage.mem_no) '
               + ' ) m, '
               + ' (select sm.mem_no, sum(sm.mileage2) as mileage2, sum(sm.mileage3) as mileage3, '
               + '    max(sm.sale_date) as last_date1 '
               + '  from sale_mileage sm, membermanage m '
               + '  where sm.mem_no = m.mem_no '
               + '    and sm.sale_date < ''' + FromDate + ''' '
               + '  group by sm.mem_no) ms, '
               + ' branch bh '
               + 'where m.mem_no = ms.mem_no '
               + '  and m.branchcode = bh.branchcode ';
      if (MainForm.UserLevel3 <> 'N') then begin
        SQLText := SQLText
               + '     and bh.branchcode = ''' + MainForm.UserBranchCode + ''' ';
      end else begin
        if cmbbxBranch.ItemIndex <> 0 then begin
          SQLText := SQLText
               + '     and bh.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
        end;
      end;
      SQLText := SQLText
               + 'order by m.name ';
    end else begin
      SQLText := 'select * '
               + 'from '
               + '(select m.mem_no, m.name, m.reg_date, m.hp, bh.nickname as branchname, '
               + '   ms1.last_date1, ms2.last_date2, m.point, '
               + '   ms2.mileage2 as mileage2, ms1.mileage3 as mileage3, (ms2.mileage2 - ms1.mileage3) as mileage4 '
               + ' from membermanage m, branch bh, '
               + ' (select mem_no, sum(mileage3) as mileage3, max(sale_date) as last_date1 '
               + '  from sale_mileage group by mem_no)  ms1, '
               + ' (select mem_no, sum(mileage2) as mileage2, max(sale_date) as last_date2 '
               + '  from sale_mileage '
               + '  where sale_date < ''' + FormatDateTime('yyyymmdd', dtpDate2.Date) + ''' '
               + '  group by mem_no) ms2 '
               + ' where m.mem_no = ms1.mem_no '
               + '   and m.mem_no = ms2.mem_no '
               + '   and m.branchcode = bh.branchcode ';
      if (MainForm.UserLevel3 <> 'N') then begin
        SQLText := SQLText
               + '   and bh.branchcode = ''' + MainForm.UserBranchCode + ''' ';
      end else begin
        if cmbbxBranch.ItemIndex <> 0 then begin
          SQLText := SQLText
               + '   and bh.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
        end;
      end;
      SQLText := SQLText
               + ') '
               + 'where point <> 0 '
               + '  and mileage4 > 0 '
               + 'order by name ';
    end;
    with dm1.OraQuery3, grdDetail do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      GridClear(grdDetail);
      RowCount := 3;
      if RecordCount <> 0 then begin
        First;
        RowCount := RecordCount + 2;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0,  i] := IntToStr(i);
          Cells[1,  i] := FieldByName('mem_no').AsString;
          Cells[2,  i] := FieldByName('name').AsString;
          Cells[3,  i] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                        + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                        + Copy(FieldByName('reg_date').AsString,7,2);
          Cells[4,  i] := FieldByName('hp').AsString;
          Cells[5,  i] := FieldByName('branchname').AsString;

          Cells[6,  i] := Copy(FieldByName('last_date1').AsString,1,4) + '-'
                        + Copy(FieldByName('last_date1').AsString,5,2) + '-'
                        + Copy(FieldByName('last_date1').AsString,7,2);
          Cells[7,  i] := Copy(FieldByName('last_date2').AsString,1,4) + '-'
                        + Copy(FieldByName('last_date2').AsString,5,2) + '-'
                        + Copy(FieldByName('last_date2').AsString,7,2);
          Floats[8, i] := FieldByName('point').AsFloat;
          if chkbxDate.Checked then begin
            if FieldByName('mileage3').AsFloat = 0 then begin
              Floats[9, i] := FieldByName('point').AsFloat;
            end else begin
              Floats[9, i] := FieldByName('mileage2').AsFloat
                            + (FieldByName('mileage3').AsFloat - FieldByName('mileage2').AsFloat + FieldByName('point').AsFloat);
            end;
          end else begin
            Floats[9, i] := FieldByName('mileage2').AsFloat;
          end;
          Floats[10,i] := FieldByName('mileage3').AsFloat;
          Floats[11,i] := FieldByName('mileage4').AsFloat;
          AddCheckBox(12, i, False, False);
          Next;
        end;
        EndUpdate;
        Cells[0,  RowCount-1] := '';
        Cells[1,  RowCount-1] := '합 계';
        Cells[2,  RowCount-1] := '총 ' + FormatFloat('#,##0', RowCount-2) +' 명';
        Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
        Floats[10,RowCount-1] := ColumnSum(10,1, RowCount-2);
        Floats[11,RowCount-1] := ColumnSum(11,1, RowCount-2);
        Cells[13, RowCount-1] := '';
        FloatingFooter.Invalidate;
      end;
    end;
  finally
    grdDetail.Row := 1;
    grdDetail.SetFocus;
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM198.chkbxDateClick(Sender: TObject);
begin
  if chkbxDate.Checked then begin
    dtpDateStart.Enabled := True;
    dtpDateEnd.Enabled := True;
  end else begin
    dtpDateStart.Enabled := False;
    dtpDateEnd.Enabled := False;
  end;
end;

procedure TBM198.dtpDate2Change(Sender: TObject);
begin
  chkbxDate.Checked := False;
end;

procedure TBM198.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM198.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  with grdDetail do begin
    AddCheckBoxColumn(12);
    AddCheckBox(12, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM198.FormShow(Sender: TObject);
var
  tmpDate : TDateTime;
begin
  dtpDateEnd.Date := Now();
  dtpDateStart.Date := incYear(dtpDateEnd.Date, -1);
  dtpDate2.Date := incYear(dtpDateEnd.Date, -1);

  chkbxDate.Checked := False;
  dtpDateStart.Enabled := False;
  dtpDateEnd.Enabled := False;
end;

procedure TBM198.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 12 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM198.grdDetailCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..11] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM198.grdDetailClickSort(Sender: TObject; ACol: Integer);
begin
  with grdDetail do begin
    SortSettings.Column := ACol;
    QSort;
    AutoNumberCol(0);
  end;
end;

procedure TBM198.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 3..7, 12]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [8..11]) then HAlign := taRightJustify;
end;

procedure TBM198.grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol = 11) and (ARow > 0) then ABrush.Color := $00F0D9BB;
end;

procedure TBM198.grdDetailGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..7, 12 : AStyle := ssAlphabetic;
       8..11 : AStyle := ssFinancial;
  end;
end;

end.
