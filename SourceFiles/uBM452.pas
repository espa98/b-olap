unit uBM452;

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
  TBM452 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    DetailPanel: TPanel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    Label4: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    dtpFromDate: TDateTimePicker;
    Label35: TLabel;
    dtpToDate: TDateTimePicker;
    Label9: TLabel;
    btnFind: TLMDButton;
    Label8: TLabel;
    cmbbxBranch: TComboBox;
    Label34: TLabel;
    edtFindBizName: TEdit;
    edtFindBizCode: TEdit;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    Label2: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure edtFindBizNameExit(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
  private
    { Private declarations }
    function GetPrevData(ToDate, BizCode : string): Extended;
  public
    { Public declarations }
  end;

var
  BM452: TBM452;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind2;

procedure TBM452.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..6] then Format.Format := '#,##0';
end;

procedure TBM452.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..1, 7] then ExportCellAsString := True;
  if GridCol in [2..6] then ExportCellAsString := False;
end;

procedure TBM452.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM452.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매출퍼별 거래원장');
  grdMain.SetFocus;
end;

procedure TBM452.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate, xPrevToDate : string;
  PrevLeftMoney : Extended;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  GridClear(grdMain);
  Screen.Cursor := crSQLWait;

  xPrevToDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  PrevLeftMoney := GetPrevData(xPrevToDate, edtFindBizCode.Text);

  SQLText := 'select ddate as d_date, to_date(ddate,''yyyy-mm-dd'') ddate, outmoney, inmoney, bill1, bill2 '
           + ' from (select complete_date as ddate, sum(out_totalmoney) as outmoney, '
           + '         sum(in_totalmoney) as inmoney, 0 as bill1, 0 as bill2 '
           + '       from delivery '
           + '       where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '         and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '         and state_flag in (''2'',''4'') '
           + '         and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '       group by complete_date '
           + '       union all '
           + '       select bill_date as ddate, 0 as outmoney, 0 as inmoney, '
           + '         sum(cash_money+online_money+coupon_money+card_money+dc_money) as bill1, '
           + '         sum(fee) as bill2 '
           + '       from bill '
           + '       where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '         and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '         and bill_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '       group by bill_date) '
           + 'order by ddate ';
  try
    with dm1.OraQuery5, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if (RecordCount < 0) and (PrevLeftMoney = 0) then begin
        Application.MessageBox('조회 데이터가 없습니다.', '확인', MB_OK);
        Screen.Cursor := crDefault;
        Rowcount := 3;
        Exit;
      end;
      RowCount := RecordCount+3;
      BeginUpdate;
      Cells[0,  1] := '전월잔액';
      Floats[6, 1] := PrevLeftMoney;

      for i := 2 to RecordCount+1 do begin
        Dates[0, i] := FieldByName('ddate').AsDateTime;
        Floats[2,i] := FieldByName('outmoney').AsCurrency;
        Floats[3,i] := FieldByName('inmoney').AsCurrency;
        Floats[4,i] := FieldByName('bill1').AsCurrency;
        Floats[5,i] := FieldByName('bill2').AsCurrency;

        SQLText := 'select de.deli_no, de.deli_index, de.goodsname '
                 + ' from delivery d, deliveryde de '
                 + ' where d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '   and d.bizcode = ''' + edtFindBizCode.Text + ''' '
                 + '   and d.complete_date = ''' + FieldByName('d_date').AsString + ''' ';
        if Floats[2, i] <> 0 then begin
          SQLText := SQLText
                 + '  and d.state_flag = ''2'' ';
        end else if Floats[3, i] <> 0 then begin
          SQLText := SQLText
                 + '  and d.state_flag = ''4'' ';
        end;
        SQLText := SQLText
                 + '  and d.deli_no = de.deli_no '
                 + 'order by de.deli_no, de.deli_index ';
        if (Floats[2, i] <> 0) or (Floats[3, i] <> 0) then begin
          with dm1.OraQuery6 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
          end;
          Cells[1, i] := dm1.OraQuery6.FieldByName('goodsname').AsString;
        end else begin
          Cells[1, i] := '입금';
        end;

        if i = 2 then begin
          Floats[6, i] := PrevLeftMoney + Floats[2, i] - Floats[3, i] - Floats[4, i] - Floats[5, i];
        end else begin
          Floats[6, i] := Floats[6, i-1] + Floats[2,i] - Floats[3, i] - Floats[4, i] - Floats[5, i];
        end;

        Cells[8, i] := FieldByName('d_date').AsString;
        Next;
      end;
      EndUpdate;
      Cells[1,  RowCount-1] := '   합     계';
      Floats[2, RowCount-1] := ColumnSum(2, 1, RowCount-2);
      Floats[3, RowCount-1] := ColumnSum(3, 1, RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 1, RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, RowCount-2, RowCount-2);
      FloatingFooter.Invalidate;
    end;
  finally
    Screen.Cursor := crDefault;
    grdMain.Row := 1;
    grdMain.SetFocus;
  end;
end;

procedure TBM452.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM452.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
end;

procedure TBM452.edtFindBizNameExit(Sender: TObject);
begin
  if Length(Trim(edtFindBizName.Text)) = 0 then begin
    ShowMessage('매출처를 설정해주세요!!');
    edtFindBizName.SetFocus;
    Exit;
  end;

  if edtFindBizCode.Text = '' then begin
    SQLText := 'select * from biz where name Like ''' + Trim(edtFindBizName.Text) + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtFindBizName.Text := FieldByName('name').AsString;
        edtFindBizCode.Text := FieldByName('bizcode').AsString;
      end else begin
        BizFind2 := TBizFind2.Create(Self);
        try
          BizFind2.txtSelectName := edtFindBizName.Text;
          BizFind2.ShowModal;
        finally
          if BizFind2.ModalResult = mrOk then begin
            Self.edtFindBizName.Text := BizFind2.txtSelectName;
            Self.edtFindBizCode.Text := BizFind2.txtSelectCode;
          end else begin
            Self.edtFindBizName.Clear;
            Self.edtFindBizCode.Clear;
          end;
          BizFind2.Free;
        end;
      end;
    end;
  end;
end;

procedure TBM452.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM452.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM452.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(8, 16);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM452.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM452.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  dtpFromDate.SetFocus;
end;

function TBM452.GetPrevData(ToDate, BizCode: string): Extended;
var
  PrevMoney : Extended;
begin
  PrevMoney := 0;

  SQLText := 'select * from delivery_jank '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and bizcode = ''' + BizCode + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      PrevMoney := PrevMoney + FieldByName('Money').AsFloat;
    end;
  end;

  SQLText := 'select sum(out_totalmoney) out_money, sum(in_totalmoney) in_money '
           + 'from delivery '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and bizcode = ''' + BizCode + ''' '
           + '  and complete_date < ''' + ToDate + ''' '
           + '  and state_flag in (''2'',''4'') ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      PrevMoney := PrevMoney + FieldByName('out_money').AsCurrency - FieldByName('in_money').AsCurrency;
    end;
  end;

  SQLText := 'select sum(cash_money+online_money+coupon_money+card_money+dc_money+fee) bill '
           + 'from bill '
           + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and bizcode = ''' + BizCode + ''' '
           + '  and bill_date < ''' + ToDate + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      PrevMoney := PrevMoney - FieldByName('bill').AsCurrency;
    end;
  end;
  Result := PrevMoney;
end;

procedure TBM452.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..6]) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

end.
