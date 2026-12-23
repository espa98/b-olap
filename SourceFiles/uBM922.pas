unit uBM922;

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
  TBM922 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    Label34: TLabel;
    edtFindName: TEdit;
    btnRegist: TLMDButton;
    edtFindCode: TEdit;
    Label52: TLabel;
    dtpCreateDate: TDateTimePicker;
    btnDecision: TLMDButton;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    cmbbxKind: TComboBox;
    Report922: TfrxReport;
    StringDS922: TfrxUserDataSet;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindNameEnter(Sender: TObject);
    procedure edtFindNameExit(Sender: TObject);
    procedure btnDecisionClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure dtpCreateDateKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdMainKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure cmbbxKindChange(Sender: TObject);
    procedure cmbbxKindKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure Report922GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    xDecisionFlag : Boolean;
    xMainBizCode, xMainBizName : string;
    xCheckFlag, xLastDate : string;
    xLastIndex : integer;

    tBizCode, tGoodsCode, tsBizCode, tBuyDivFlag : string;
    tDifferEa, tRealEa, tComputeEa, tStockEa : Currency;
    tBuyRate : integer;

    StringArray : array of array of string;
    procedure GridPrint(xKind : integer);
    procedure StockDecision(iRow: integer);
    procedure StockDecisionInsert(iRow: integer);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM922: TBM922;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uPubFind1, uBizFind1;

procedure TBM922.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..9] then Format.Format := '#,##0';
end;

procedure TBM922.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := True;
  if GridCol in [4..9] then ExportCellAsString := False;
end;

procedure TBM922.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM922.btnDecisionClick(Sender: TObject);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, 2]) = 0 then Exit;

  if not xDecisionFlag then begin
    Application.MessageBox('재고조사 등록이 안되었습니다.'+#13+'확인하세요!', '확인', MB_OK);
    Exit;
  end;

  if Application.MessageBox('재고조사등록을 확정 하시겠습니까.?', '확인', MB_YESNO)= IDNO then Exit;

  dm1.OraSession1.StartTransaction;
  try
    with grdMain do begin
      for i := 2 to RowCount-2 do begin
        if Length(Cells[11, i]) <> 0 then begin
          SQLText := 'update stock_create set '
                   + '  real_ea = ' + FloatToStr(Floats[10, i]) + ', '
                   + '  differ_ea = ' + FloatToStr(Floats[11, i]) + ', '
                   + '  emp_no  = ''' + MainForm.UserCode + ''', '
                   + '  deci_flag = ''1'', '
                   + '  deci_date = '''+ FormatDateTime('yyyymmdd', Now())+ ''' '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and reg_date = ''' + Cells[12, i] + ''' '
                   + '  and reg_index = ' + Cells[13, i] + ' '
                   + '  and check_div = ''' + Cells[14, i] + ''' '
                   + '  and pubbiz_code = ''' + Cells[15, i] + ''' '
                   + '  and goodscode = ''' + Cells[16, i] + ''' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
          StockDecision(i);
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('재고조사 확정이 완료되었습니다.!', '확인', MB_OK);
    GridClear(grdMain);
    edtFindName.SetFocus;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('데이터 입력중 오류가 발생했습니다.!', '확인', MB_OK);
  end;
end;

procedure TBM922.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);

  grdMain.SetFocus;
end;

procedure TBM922.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  //--1:매입처  2:출판사  3:상품별
  if cmbbxKind.ItemIndex = 0 then begin
    xCheckFlag := '2';
  end else begin
    xCheckFlag := '1';
  end;

  if cmbbxKind.ItemIndex = 0 then begin
    SQLText := 'select z.bizcode, z.name '
             + 'from main_biz mb, biz z '
             + 'where mb.bizcode = z.bizcode '
             + '  and mb.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and mb.pubcode = ''' + Trim(edtFindCode.Text) + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        xMainBizCode := FieldByName('bizcode').AsString;
        xMainBizName := FieldByName('name').AsString;
      end else begin
        xMainBizCode := edtFindCode.Text;
        xMainBizName := edtFindName.Text;
      end;
    end;
  end;

  //--Create List Check
  SQLText := 'select to_date(reg_date,''yyyy-mm-dd'') as last_date '
           + 'from stock_create '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and pubbiz_code = ''' + Trim(edtFindCode.Text) + ''' '
           + '  and check_div = ''' + xCheckFlag + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    Last;
    xLastDate := FieldByName('last_date').AsString;
    if Length(xLastDate) = 0 then begin
      if cmbbxKind.ItemIndex = 0 then begin
        Application.MessageBox('해당 출판사의 조사목록이 생성되지 않았습니다.!', '확인', MB_OK);
      end else begin
        Application.MessageBox('해당 매입처의 조사목록이 생성되지 않았습니다.!', '확인', MB_OK);
      end;
      GridClear(grdMain);
      edtFindName.SetFocus;
    end else begin
      dtpCreateDate.Date := StrToDate(xLastDate);
      SQLText := 'select reg_index from stock_create '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and pubbiz_code = ''' + Trim(edtFindCode.Text) + ''' '
               + '  and reg_date = ''' + FormatDateTime('yyyymmdd', dtpCreateDate.Date) + ''' '
               + '  and check_div = ''' + xCheckFlag + ''' ';
      with dm1.OraQuery4 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        Last;
        xLastIndex := FieldByName('reg_index').AsInteger;
      end;
    end;
  end;

  //--Decision confirm
  SQLText := 'select * from stock_create '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and reg_date = ''' + FormatDateTime('yyyymmdd', dtpCreateDate.Date) + ''' '
           + '  and reg_index = ' + IntToStr(xLastIndex) + ' '
           + '  and check_div = ''' + xCheckFlag + ''' '
           + '  and pubbiz_code = ''' + Trim(edtFindCode.Text) + ''' '
           + '  and Deci_Flag = ''1'' ';
  with dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      Application.MessageBox('재고조사 확정이 완료된 자료입니다.'+#13+'확인하세요!', '확인', MB_OK);
      edtFindName.SetFocus;
      Exit;
    end;
  end;

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select p.name as pubname, g.name as goodsname, g.goodscode, g.writer, '
             + '  g.price, sp.etcbiz_ea, ownerbiz_ea, sp.return_ea, sp.deli_ea, sp.stock_ea, '
             + '  sp.real_ea, sp.differ_ea, sp.reg_date, sp.reg_index, sp.check_div, sp.pubbiz_code '
             + ' from goods g, pub p, stock_create sp '
             + ' where g.pubcode = p.pubcode '
             + '   and sp.goodscode = g.goodscode '
             + '   and sp.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '   and sp.reg_date = ''' + FormatDateTime('yyyymmdd', dtpCreateDate.Date) + ''' '
             + '   and sp.reg_index = ' + IntToStr(xLastIndex) + ' '
             + '   and sp.check_div = ''' + xCheckFlag + ''' '
             + '   and sp.pubbiz_code = ''' + edtFindCode.Text + ''' '
             + '   and sp.deci_flag = 0 '
             + 'order by goodsname, pubname, writer, price desc ';
    with dm1.OraQuery5, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('조건에 맞는 등록내용이 없습니다!', '확인', MB_OK);
        RowCount := 4;
        Exit;
      end;
      Rowcount := RecordCount+3;
      BeginUpdate;
      for i := 2 to RecordCount+1 do begin
        Cells[0, i] := inttostr(i-1);
        Cells[1, i] := FieldByName('goodsname').asstring;
        Cells[2, i] := FieldByName('pubname').asstring;
        Cells[3, i] := FieldByName('writer').asstring;
        Floats[4,i] := FieldByName('price').AsCurrency;
        Floats[5,i] := FieldByName('etcbiz_ea').AsCurrency;
        Floats[6,i] := FieldByName('ownerbiz_ea').AsCurrency;
        Floats[7,i] := FieldByName('return_ea').AsCurrency;
        Floats[8,i] := FieldByName('deli_ea').AsCurrency;
        Floats[9,i] := FieldByName('stock_ea').AsCurrency;
        if length(FieldByName('real_ea').AsString) <> 0 then begin
          Floats[10,i] := FieldByName('real_ea').AsCurrency;
          Floats[11,i] := FieldByName('differ_ea').AsCurrency;
        end;

        Cells[12,i] := FieldByName('reg_date').asstring;
        Cells[13,i] := FieldByName('reg_index').asstring;
        Cells[14,i] := FieldByName('check_div').asstring;
        Cells[15,i] := FieldByName('pubbiz_code').asstring;
        Cells[16,i] := FieldByName('goodscode').asstring;
        if Length(Cells[10,i]) <> 0 then Colors[10,i]:= clInfoBk;
        Next;
      end;
      EndUpdate;
      Cells[1,  RowCount-1] := '합   계';
      Cells[2,  RowCount-1] := '총 '+ CurrToStr(ColumnMax(0, 1, RowCount-2)) +' 건';
      Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 2, RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 2, RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
      Floats[10,RowCount-1] := ColumnSum(10,2, RowCount-2);
      Floats[11,RowCount-1] := ColumnSum(11,2, RowCount-2);
      FloatingFooter.Invalidate;
    end;
    grdMain.Row := 2;
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM922.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM922.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM922.btnRegistClick(Sender: TObject);
var
  i : integer;
begin
  if Length(grdMain.Cells[2, 1]) = 0 then Exit;

  if Application.MessageBox('재고조사 등록하시겠습니까.?', '확인', MB_YESNO)= IDNO then Exit;

  dm1.OraSession1.StartTransaction;
  try
    with grdMain do begin
      for i := 2 to RowCount-2 do begin
        if Length(Cells[11, i]) <> 0 then begin
          SQLText := 'update stock_create set '
                   + '  real_ea = ' + FloatToStr(Floats[10, i]) + ', '
                   + '  differ_ea = ' + FloatToStr(Floats[11, i]) + ', '
                   + '  emp_no  = ''' + MainForm.UserCode + ''' '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and reg_date = ''' + Cells[12, i] + ''' '
                   + '  and reg_index = ' + Cells[13, i] + ' '
                   + '  and check_div = ''' + Cells[14, i] + ''' '
                   + '  and pubbiz_code = ''' + Cells[15, i] + ''' '
                   + '  and goodscode = ''' + Cells[16, i] + ''' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('재고조사 등록이 완료되었습니다.!', '확인', MB_OK);
      xDecisionFlag := True;
      btnFind.OnClick(Self);
    end;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('재고조사 등록을 실패하였습니다.', '확인', MB_OK);
  end;
end;

procedure TBM922.cmbbxKindChange(Sender: TObject);
begin
  if cmbbxKind.ItemIndex = 0 then begin
    Label34.Caption := '출판사명';
  end else begin
    Label34.Caption := '매입처명';
  end;
end;

procedure TBM922.cmbbxKindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM922.dtpCreateDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM922.edtFindNameEnter(Sender: TObject);
begin
  edtFindName.Clear;
  edtFindCode.Clear;
end;

procedure TBM922.edtFindNameExit(Sender: TObject);
begin
  if not edtFindName.Modified then Exit;

  if Length(Trim(edtFindCode.Text)) = 0 then begin
    edtFindName.SetFocus;
    Exit;
  end;
end;

procedure TBM922.edtFindNameKeyPress(Sender: TObject; var Key: Char);
begin
  if not edtFindName.Modified then Exit;

  if Key = #13 then begin
    Key := #0;
    if cmbbxKind.ItemIndex = 0 then begin
      SQLText := 'select * from pub where name like ''%' + Trim(edtFindName.Text) + '%'' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtFindName.Text := FieldByName('name').AsString;
          edtFindCode.Text := FieldByName('pubcode').AsString;
        end else begin
          PubFind1 := TPubFind1.Create(Self);
          try
            PubFind1.txtSelectName := edtFindName.Text;
            PubFind1.ShowModal;
          finally
            if PubFind1.ModalResult = mrOk then begin
              Self.edtFindName.Text := PubFind1.txtSelectName;
              Self.edtFindCode.Text := PubFind1.txtSelectCode;
            end else begin
              Self.edtFindName.Clear;
              Self.edtFindCode.Clear;
            end;
            PubFind1.Free;
          end;
        end;
      end;
    end else begin
      SQLText := 'select * from biz where name like ''' + Trim(edtFindName.Text) + '%'' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtFindName.Text := FieldByName('name').AsString;
          edtFindCode.Text := FieldByName('bizcode').AsString;
        end else begin
          BizFind1 := TBizFind1.Create(Self);
          try
            BizFind1.txtSelectName := edtFindName.Text;
            BizFind1.ShowModal;
          finally
            if BizFind1.ModalResult = mrOk then begin
              Self.edtFindName.Text := BizFind1.txtSelectName;
              Self.edtFindCode.Text := BizFind1.txtSelectCode;
            end else begin
              Self.edtFindName.Clear;
              Self.edtFindCode.Clear;
            end;
            BizFind1.Free;
          end;
        end;
      end;
    end;
    edtFindName.Modified := True;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM922.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM922.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(12, 20);
  cmbbxKind.ItemIndex := 0;
  dtpCreateDate.Date := Now();

  with grdMain do begin
    for i := 0 to 4 do MergeCells(i,0,1,2);
    MergeCells(5,0,5,1);
    Cells[5, 1] := '타매입처';
    Cells[6, 1] := '주매입처';
    Cells[7, 1] := '반품예정';
    Cells[8, 1] := '납품예정';
    Cells[9, 1] := '합    계';
    for i := 10 to 11 do MergeCells(i,0,1,2);
  end;
end;

procedure TBM922.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM922.FormShow(Sender: TObject);
begin
  xDecisionFlag := False;
  edtFindName.Clear;

  edtFindName.SetFocus;
end;

procedure TBM922.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 10 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM922.grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  if ACol = 10 then begin
    with grdMain do begin
      BeginUpdate;
      Floats[11, Row]:= Floats[10, Row] - Floats[9, Row];
      EndUpdate;
      Floats[10, RowCount-1] := ColumnSum(10,2, RowCount-2);
      Floats[11, RowCount-1] := ColumnSum(11,2, RowCount-2);
      FloatingFooter.InvaliDate;
    end;
  end;
end;

procedure TBM922.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..11]) then HAlign := taRightJustify;
  if (ARow > 1) and (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM922.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 1) and (ARow < grdMain.RowCount-1) and (ACol in [6, 9]) then ABrush.Color := $00F0D9BB;
end;

procedure TBM922.grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if ACol = 10 then AEditor := edFloat;
end;

procedure TBM922.grdMainKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    with grdMain do begin
      keybd_event(VK_DOWN, 0, 0, 0);
    end;
  end;
end;

procedure TBM922.GridPrint(xKind: integer);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 12, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i+1];
      StringArray[1, aIndex] := Cells[2, i+1];
      StringArray[2, aIndex] := Cells[1, i+1];
      StringArray[3, aIndex] := Cells[3, i+1];
      StringArray[4, aIndex] := Cells[4, i+1];
      StringArray[5, aIndex] := Cells[5, i+1];
      StringArray[6, aIndex] := Cells[6, i+1];
      StringArray[7, aIndex] := Cells[7, i+1];
      StringArray[8, aIndex] := Cells[8, i+1];
      StringArray[9, aIndex] := Cells[9, i+1];
      StringArray[10,aIndex] := Cells[10,i+1];
      StringArray[11,aIndex] := Cells[11,i+1];
    end;

    StringDS922.RangeEnd := reCount;
    StringDS922.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report922.ShowReport;
    end else if xKind = 2 then begin
      Report922.PrepareReport();
      Report922.Print;
    end;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM922.Report922GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'title1') = 0 then Value := '재고 실사조사 대상 목록';
  if cmbbxKind.ItemIndex = 0 then begin
    if CompareText(VarName, 'kind1') = 0 then Value := '주매입처 : ' + xMainBizName;
  end else begin
    if CompareText(VarName, 'kind1') = 0 then Value := '';
  end;
  if cmbbxKind.ItemIndex = 0 then begin
    if CompareText(VarName, 'kind2') = 0 then Value := '출판사명 : ' + edtFindName.Text;
  end else begin
    if CompareText(VarName, 'kind2') = 0 then Value := '매입처명 : ' + edtFindName.Text;
  end;
  if CompareText(VarName, 'branchname') = 0 then Value := MainForm.UserBranchName;
  if CompareText(VarName, 'printdate') = 0 then Value := HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS922.RecNo];
  if CompareText(VarName, 'pname') = 0 then Value := StringArray[1][StringDS922.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[2][StringDS922.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS922.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS922.RecNo];
  if CompareText(VarName, 'stock1') = 0 then Value := StringArray[5][StringDS922.RecNo];
  if CompareText(VarName, 'stock2') = 0 then Value := StringArray[6][StringDS922.RecNo];
  if CompareText(VarName, 'stock3') = 0 then Value := StringArray[7][StringDS922.RecNo];
  if CompareText(VarName, 'stock4') = 0 then Value := StringArray[8][StringDS922.RecNo];
  if CompareText(VarName, 'stock5') = 0 then Value := StringArray[9][StringDS922.RecNo];
  if CompareText(VarName, 'stock6') = 0 then Value := StringArray[10][StringDS922.RecNo];
  if CompareText(VarName, 'stock7') = 0 then Value := StringArray[11][StringDS922.RecNo];
end;

procedure TBM922.StockDecision(iRow: integer);
var
  i : integer;
begin
  with grdMain, dm1.OraQuery1 do begin
    if Floats[11, iRow] = 0 then Exit;

    tDifferEa := Floats[11, iRow];
    tGoodsCode := Cells[16, iRow];

    SQLText := 'select distinct bizcode from stock '
             + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '   and goodscode = ''' + tGoodsCode + ''' ';
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      tsBizCode := edtFindCode.Text;
      tBuyDivFlag := '1';
      tBuyRate := 75;

      tStockEa := 0;
      tComputeEa := tDifferEa;
      tRealEa := tStockEa + tComputeEa;

      StockDecisionInsert(iRow);

    end else if (RecordCount = 1) or (RecordCount > 2) then begin
      if RecordCount = 1 then begin
        tBizCode := FieldByName('bizcode').AsString;
      end else begin
        tBizCode := xMainBizCode;
      end;

      SQLText := 'select bizcode, buydiv_flag, buy_rate, '
               + '  decode(buydiv_flag,''1'',commit_ea,''2'',sellout_ea,''3'',cashbuy_ea) stock_ea '
               + 'from stock '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and goodscode = ''' + tGoodsCode + ''' ';
      if Floats[11, iRow] > 0 then begin
        SQLText := SQLText
               + 'order by stock_ea, buydiv_flag desc, buy_rate ';
      end else begin
        SQLText := SQLText
               + 'order by stock_ea desc, buydiv_flag desc, buy_rate ';
      end;
      with dm1.OraQuery2 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;

      if dm1.OraQuery2.RecordCount = 1 then begin
        tsBizCode := dm1.OraQuery2.FieldByName('bizcode').AsString;
        tBuyDivFlag := dm1.OraQuery2.FieldByName('buydiv_flag').AsString;
        tBuyRate := dm1.OraQuery2.FieldByName('buy_rate').AsInteger;
        tStockEa := dm1.OraQuery2.FieldByName('stock_ea').AsCurrency;

        tComputeEa := tDifferEa;
        tRealEa := tStockEa + tComputeEa;

        StockDecisionInsert(iRow);

      end else begin
        for i := 1 to dm1.OraQuery2.RecordCount do begin
          tsBizCode := dm1.OraQuery2.FieldByName('bizcode').AsString;
          tBuyDivFlag := dm1.OraQuery2.FieldByName('buydiv_flag').AsString;
          tBuyRate := dm1.OraQuery2.FieldByName('buy_rate').AsInteger;
          tStockEa := dm1.OraQuery2.FieldByName('stock_ea').AsCurrency;

          if tStockEa = 0 then begin
            Next;
            Continue;
          end;

          if Floats[11, iRow] > 0 then begin
            if tStockEa < 1 then begin
              if tDifferEa + tStockEa > 0 then begin
                tComputeEa := tDifferEa - (tDifferEa + tStockEa);
              end else begin
                tComputeEa := tDifferEa;
              end;
            end else begin
              tComputeEa := tDifferEa;
            end;
          end else begin
            tComputeEa := tDifferEa;
          end;
          tRealEa := tStockEa + tComputeEa;

          StockDecisionInsert(iRow);

          tDifferEa := tDifferEa - tComputeEa;
          if tDifferEa < 0 then tDifferEa := 0;
          dm1.OraQuery2.Next;
        end;

        if tDifferEa = 0 then Exit;

        SQLText := 'select bizcode, buydiv_flag, buy_rate, '
                 + '  decode(buydiv_flag,''1'',commit_ea,''2'',sellout_ea,''3'',cashbuy_ea) stock_ea '
                 + 'from stock '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and goodscode = ''' + tGoodsCode + ''' ';
        if Floats[11, iRow] > 0 then begin
          SQLText := SQLText
                 + 'order by stock_ea, buydiv_flag desc, buy_rate ';
        end else begin
          SQLText := SQLText
                 + 'order by stock_ea desc, buydiv_flag desc, buy_rate ';
        end;
        with dm1.OraQuery2 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;

        tsBizCode := dm1.OraQuery2.FieldByName('bizcode').AsString;
        tBuyDivFlag := dm1.OraQuery2.FieldByName('buydiv_flag').AsString;
        tBuyRate := dm1.OraQuery2.FieldByName('buy_rate').AsInteger;
        tStockEa := dm1.OraQuery2.FieldByName('stock_ea').AsCurrency;

        tComputeEa := tDifferEa;
        tRealEa := tStockEa + tComputeEa;

        StockDecisionInsert(iRow);
      end;
    end else begin  //--매입처가 '2' 인 경우
      if Floats[11, iRow] > 0 then begin  //--차감수량이 '0'보다 크고, (-) 재고 '0' 처리
        SQLText := 'select bizcode, buydiv_flag, buy_rate, '
                 + '  decode(buydiv_flag,''1'',commit_ea,''2'',sellout_ea,''3'',cashbuy_ea) stock_ea '
                 + 'from stock '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and goodscode = ''' + tGoodsCode + ''' '
                 + '  and commit_ea+sellout_ea+cashbuy_ea < 0 '
                 + 'order by stock_ea, buydiv_flag desc, buy_rate ';
        with dm1.OraQuery2 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        if dm1.OraQuery2.RecordCount > 0 then begin
          while not dm1.OraQuery2.EOF do begin
            tsBizCode := dm1.OraQuery2.FieldByName('bizcode').AsString;
            tBuyDivFlag := dm1.OraQuery2.FieldByName('buydiv_flag').AsString;
            tBuyRate := dm1.OraQuery2.FieldByName('buy_rate').AsInteger;
            tStockEa := dm1.OraQuery2.FieldByName('stock_ea').AsCurrency;

            if tDifferEa + tStockEa > 0 then begin
              tComputeEa := tDifferEa - (tDifferEa + tStockEa);
            end else begin
              tComputeEa := tDifferEa;
            end;
            tRealEa := tStockEa + tComputeEa;

            StockDecisionInsert(iRow);

            tDifferEa := tDifferEa - tComputeEa;
            dm1.OraQuery2.Next;
          end;
        end;
      end;
      for i := 1 to 2 do begin
        SQLText := 'select bizcode, buydiv_flag, buy_rate, '
                 + '  decode(buydiv_flag,''1'',commit_ea,''2'',sellout_ea,''3'',cashbuy_ea) stock_ea '
                 + 'from stock '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' ';
        if Floats[11, iRow] > 0 then begin
          if i = 1 then begin
            SQLText := SQLText
                 + '  and bizcode = ''' + xMainBizCode + ''' ';
          end else begin
            SQLText := SQLText
                 + '  and bizcode <> ''' + xMainBizCode + ''' ';
          end;
          SQLText := SQLText
                 + '  and goodscode = ''' + tGoodsCode + ''' '
                 + '  and commit_ea+sellout_ea+cashbuy_ea > 0 '
                 + 'order by stock_ea, buydiv_flag desc, buy_rate ';
        end else begin
          if i = 1 then begin
            SQLText := SQLText
                 + '  and bizcode <> ''' + xMainBizCode + ''' ';
          end else begin
            SQLText := SQLText
                 + '  and bizcode = ''' + xMainBizCode + ''' ';
          end;
          SQLText := SQLText
                 + '  and goodscode = ''' + tGoodsCode + ''' '
                 + '  and commit_ea+sellout_ea+cashbuy_ea > 0 '
                 + 'order by stock_ea desc, buydiv_flag desc, buy_rate ';
        end;
        with dm1.OraQuery2 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        if dm1.OraQuery2.RecordCount > 0 then begin
          while not dm1.OraQuery2.EOF do begin
            tsBizCode := dm1.OraQuery2.FieldByName('bizcode').AsString;
            tBuyDivFlag := dm1.OraQuery2.FieldByName('buydiv_flag').AsString;
            tBuyRate := dm1.OraQuery2.FieldByName('buy_rate').AsInteger;
            tStockEa := dm1.OraQuery2.FieldByName('stock_ea').AsCurrency;

            if Floats[11, iRow] > 0 then begin //--차감수량이 '0'보다 큰 경우
              tComputeEa := tDifferEa;
            end else begin   //--차감수량이 '0'보다 작은 경우
              if tDifferEa + tStockEa < 0 then begin
                tComputeEa := tDifferEa - (tDifferEa + tStockEa);
              end else begin
                tComputeEa := tDifferEa;
              end;
            end;
            tRealEa := tStockEa + tComputeEa;

            StockDecisionInsert(iRow);

            tDifferEa := tDifferEa - tComputeEa;
            dm1.OraQuery2.Next;
          end;
        end;
      end;

      if tDifferEa = 0 then Exit;

      SQLText := 'select bizcode, buydiv_flag, buy_rate, '
               + '  decode(buydiv_flag,''1'',commit_ea,''2'',sellout_ea,''3'',cashbuy_ea) stock_ea '
               + 'from stock '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and goodscode = ''' + tGoodsCode + ''' ';
      if Floats[11, iRow] > 0 then begin
        SQLText := SQLText
               + 'order by stock_ea, buydiv_flag desc, buy_rate ';
      end else begin
        SQLText := SQLText
               + 'order by stock_ea desc, buydiv_flag desc, buy_rate ';
      end;
      with dm1.OraQuery2 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;

      tsBizCode := dm1.OraQuery2.FieldByName('bizcode').AsString;
      tBuyDivFlag := dm1.OraQuery2.FieldByName('buydiv_flag').AsString;
      tBuyRate := dm1.OraQuery2.FieldByName('buy_rate').AsInteger;
      tStockEa := dm1.OraQuery2.FieldByName('stock_ea').AsCurrency;
      tComputeEa := tDifferEa;
      tRealEa := tStockEa + tComputeEa;

      StockDecisionInsert(iRow);
    end;
  end;
end;

procedure TBM922.StockDecisionInsert(iRow: integer);
begin
  SQLText := 'select * from stock_decision '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and deci_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
           + '  and reg_date = ''' + grdMain.Cells[12, iRow] + ''' '
           + '  and reg_index = ' + grdMain.Cells[13, iRow] + ' '
           + '  and check_div = ''' + grdMain.Cells[14, iRow] + ''' '
           + '  and pubbiz_code = ''' + grdMain.Cells[15, iRow] + ''' '
           + '  and goodscode = ''' + tGoodsCode + ''' '
           + '  and bizcode = ''' + tsBizCode + ''' '
           + '  and buydiv_flag = ''' + tBuyDivFlag + ''' '
           + '  and buy_rate = ' + IntToStr(tBuyRate) + ' ';
  with grdMain, dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      SQLText := 'update stock_decision set '
               + '  stock_ea = stock_ea + ' + CurrToStr(tStockEa) + ', '
               + '  real_ea = real_ea + ' + CurrToStr(tRealEa) + ', '
               + '  differ_ea = differ_ea + ' + CurrToStr(tRealEa - tStockEa) + ' '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and deci_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
               + '  and reg_date = ''' + Cells[12, iRow] + ''' '
               + '  and reg_index = ' + Cells[13, iRow] + ' '
               + '  and check_div = ''' + Cells[14, iRow] + ''' '
               + '  and pubbiz_code = ''' + Cells[15, iRow] + ''' '
               + '  and goodscode = ''' + tGoodsCode + ''' '
               + '  and bizcode = ''' + tsBizCode + ''' '
               + '  and buydiv_flag = ''' + tBuyDivFlag + ''' '
               + '  and buy_rate = ' + IntToStr(tBuyRate) + ' ';
    end else begin
      SQLText := 'insert into stock_decision (branchcode, deci_date, reg_date, reg_index, '
               + '  check_div, pubbiz_code, goodscode, bizcode, buydiv_flag, '
               + '  buy_rate, price, stock_ea, real_ea, differ_ea, emp_no) '
               + ' values ('
               + ' ''' + MainForm.UserBranchCode + ''', '
               + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
               + ' ''' + Cells[12, iRow] + ''', '
               + ' '   + Cells[13, iRow] + ', '
               + ' ''' + Cells[14, iRow] + ''', '
               + ' ''' + Cells[15, iRow] + ''', '
               + ' ''' + tGoodsCode + ''', '
               + ' ''' + tsBizCode + ''', '
               + ' ''' + tBuyDivFlag + ''', '
               + ' '   + IntToStr(tBuyRate) + ', '
               + ' '   + CurrToStr(Floats[4, iRow]) + ', '
               + ' '   + CurrToStr(tStockEa) + ', '
               + ' '   + CurrToStr(tRealEa) + ', '
               + ' '   + CurrToStr(tRealEa - tStockEa) + ', '
               + ' ''' + MainForm.UserCode + ''') ';
    end;
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
  end;
end;

end.
