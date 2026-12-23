unit uBM460;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, Vcl.Samples.Spin,
  tmsAdvGridExcel;

type
  TBM460 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    DetailPanel: TPanel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    Label4: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label9: TLabel;
    btnFind: TLMDButton;
    Label8: TLabel;
    cmbbxBranch: TComboBox;
    Label34: TLabel;
    edtFindBizName: TEdit;
    edtFindBizCode: TEdit;
    edtSpinYear: TSpinEdit;
    Label2: TLabel;
    Label6: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure edtSpinYearKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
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
  BM460: TBM460;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind2;

procedure TBM460.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [1..6] then Format.Format := '#,##0';
end;

procedure TBM460.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0] then ExportCellAsString := True;
  if GridCol in [1..6] then ExportCellAsString := False;
end;

procedure TBM460.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM460.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매출처별/월별잔액현황');
  grdMain.SetFocus;
end;

procedure TBM460.btnFindClick(Sender: TObject);
var
  i, n : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := edtSpinYear.Text + '0101';
  xToDate := edtSpinYear.Text + '1231';

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    edtSpinYear.SetFocus;
    Exit;
  end;

  GridClear(grdMain);
  Screen.Cursor := crSQLWait;

  SQLText := 'select dates, sum(jun_money1) jun_money1, sum(jun_money2) jun_money2, '
           + '  sum(jun_money3) jun_money3, sum(out_money) out_money, sum(in_money) in_money, '
           + '  sum(bill_money) bill_money, sum(fee_money) fee_money ';
  if IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) = '200' then begin
    SQLText := SQLText
           + 'from ('
           + '      select ''01'' as dates, money as jun_money1, 0 as jun_money2, '
           + '             0 as jun_money3, 0 as out_money, 0 as in_money, 0 as bill_money, 0 as fee_money '
           + '      from delivery_jank '
           + '      where bizcode = ''' + edtFindBizCode.Text + ''' '
           + '     union all '
           + '      select ''01'' as dates, 0 as jun_money1, sum(out_totalmoney-in_totalmoney) as jun_money2, '
           + '             0 as jun_money3, 0 as out_money, 0 as in_money, 0 as bill_money, 0 as fee_money '
           + '      from delivery '
           + '      where bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and state_flag in (''2'',''4'') '
           + '        and complete_date < ''' + xFromDate + ''' '
           + '     union all '
           + '      select ''01'' as Dates, 0 as jun_money1, 0 as jun_money2, '
           + '             sum(cash_money+online_money+card_money+coupon_money+dc_money+fee) as jun_money3, '
           + '             0 as out_money, 0 as in_money, 0 as bill_money, 0 as fee_money '
           + '      from bill '
           + '      where bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and bill_date < ''' + xFromDate + ''' '
           + '     union all '
           + '      select substr(complete_date, 5, 2) as dates, 0 as jun_money1, '
           + '             0 as jun_money2, 0 as jun_money3, sum(out_totalmoney) as out_money, '
           + '             0 as in_money, 0 as bill_money, 0 as fee_money '
           + '      from delivery '
           + '      where bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and state_flag = ''2'' '
           + '        and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      group by substr(complete_date, 5, 2) '
           + '     union all '
           + '      select substr(complete_date, 5, 2) as dates, 0 as jun_money1, '
           + '             0 as jun_money2, 0 as jun_money3, 0 as out_money, '
           + '             sum(in_totalmoney) as in_money, 0 as bill_money, 0 as fee_money '
           + '      from delivery '
           + '      where bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and state_flag = ''4'' '
           + '        and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      group by substr(complete_date, 5, 2) '
           + '     union all '
           + '      select substr(bill_date, 5, 2) as Dates, 0 as jun_money1, '
           + '             0 as jun_money2, 0 as jun_money3, 0 as out_money, 0 as in_money, '
           + '             sum(cash_money+online_money+card_money+coupon_money+dc_money) as bill_money, '
           + '             sum(fee) as fee_money '
           + '      from bill '
           + '      where bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and bill_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      group by substr(bill_date, 5, 2) '
           + '     ) ';
  end else begin
    SQLText := SQLText
           + 'from ('
           + '      select ''01'' as dates, money as jun_money1, 0 as jun_money2, '
           + '             0 as jun_money3, 0 as out_money, 0 as in_money, 0 as bill_money, 0 as fee_money '
           + '      from delivery_jank '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '     union all '
           + '      select ''01'' as dates, 0 as jun_money1, sum(out_totalmoney-in_totalmoney) as jun_money2, '
           + '             0 as jun_money3, 0 as out_money, 0 as in_money, 0 as bill_money, 0 as fee_money '
           + '      from delivery '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and state_flag in (''2'',''4'') '
           + '        and complete_date < ''' + xFromDate + ''' '
           + '     union all '
           + '      select ''01'' as Dates, 0 as jun_money1, 0 as jun_money2, '
           + '             sum(cash_money+online_money+card_money+coupon_money+dc_money+fee) as jun_money3, '
           + '             0 as out_money, 0 as in_money, 0 as bill_money, 0 as fee_money '
           + '      from bill '
           + '      where BranchCode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and bill_date < ''' + xFromDate + ''' '
           + '     union all '
           + '      select substr(complete_date, 5, 2) as dates, 0 as jun_money1, '
           + '             0 as jun_money2, 0 as jun_money3, sum(out_totalmoney) as out_money, '
           + '             0 as in_money, 0 as bill_money, 0 as fee_money '
           + '      from delivery '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and state_flag = ''2'' '
           + '        and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      group by substr(complete_date, 5, 2) '
           + '     union all '
           + '      select substr(complete_date, 5, 2) as dates, 0 as jun_money1, '
           + '             0 as jun_money2, 0 as jun_money3, 0 as out_money, '
           + '             sum(in_totalmoney) as in_money, 0 as bill_money, 0 as fee_money '
           + '      from delivery '
           + '      where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and state_flag = ''4'' '
           + '        and complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      group by substr(complete_date, 5, 2) '
           + '     union all '
           + '      select substr(bill_date, 5, 2) as Dates, 0 as jun_money1, '
           + '             0 as jun_money2, 0 as jun_money3, 0 as out_money, 0 as in_money, '
           + '             sum(cash_money+online_money+card_money+coupon_money+dc_money) as bill_money, '
           + '             sum(fee) as fee_money '
           + '      from bill '
           + '      where BranchCode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '        and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '        and bill_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '      group by substr(bill_date, 5, 2) '
           + '     ) ';
  end;
  SQLText := SQLText
           + 'group by Dates '
           + 'order by Dates';
  try
    with dm1.OraQuery5, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount < 0 then begin
        Application.MessageBox('조회 데이터가 없습니다.', '확인', MB_OK);
        Screen.Cursor := crDefault;
        Rowcount := 3;
        Exit;
      end;
      RowCount := 14;
      BeginUpdate;
      for i := 1 to 12 do begin
        Cells[0, i] := FormatFloat('00',i);
        Floats[1,i] := 0;
        Floats[2,i] := 0;
        Floats[3,i] := 0;
        Floats[4,i] := 0;
        Floats[5,i] := 0;
        Floats[6,i] := 0;
      end;
      while not EOF do begin
        i := FieldByName('dates').AsInteger;
        if i = 1 then begin
          Floats[1,i] := FieldByName('jun_money1').AsCurrency
                       + FieldByName('jun_money2').AsCurrency
                       - FieldByName('jun_money3').AsCurrency;
        end;
        Floats[2,i] := FieldByName('out_money').AsCurrency;
        Floats[3,i] := FieldByName('in_money').AsCurrency;
        Floats[4,i] := FieldByName('bill_money').AsCurrency;
        Floats[5,i] := FieldByName('fee_money').AsCurrency;
        Floats[6,i] := Floats[1,i] + Floats[2,i] - Floats[3,i] - Floats[4,i] - Floats[5,i];
        Next;
      end;
      for i := 2 to 12 do begin
        Floats[1,i] := Floats[6,i-1];
        Floats[6,i] := Floats[1,i] + Floats[2,i] - Floats[3,i] - Floats[4,i] - Floats[5,i];
      end;
      EndUpdate;
      Cells[0,RowCount-1] := '합계';
      Floats[1,RowCount-1] := Floats[1,1];
      Floats[2,RowCount-1] := ColumnSum(2,1,RowCount-2);
      Floats[3,RowCount-1] := ColumnSum(3,1,RowCount-2);
      Floats[4,RowCount-1] := ColumnSum(4,1,RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5,1,RowCount-2);
      Floats[6,RowCount-1] := Floats[6,RowCount-2];
      FloatingFooter.Invalidate;
    end;
  finally
    Screen.Cursor := crDefault;
    grdMain.Row := 1;
    grdMain.SetFocus;
  end;
end;

procedure TBM460.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
end;

procedure TBM460.edtFindBizNameExit(Sender: TObject);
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

procedure TBM460.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM460.edtSpinYearKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM460.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM460.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  //--grdMain.HideColumns(7, 16);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM460.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM460.FormShow(Sender: TObject);
begin
  edtSpinYear.Text := FormatDateTime('yyyy', Now());

  edtSpinYear.SetFocus;
end;

function TBM460.GetPrevData(ToDate, BizCode: string): Extended;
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

procedure TBM460.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..6]) then HAlign := taRightJustify;
  if (ARow = grdMain.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM460.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 0) and (ARow < grdMain.RowCount-1) and (ACol = 6) then ABrush.Color := clInfoBk;
end;

end.
