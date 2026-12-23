unit uBM921;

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
  TBM921 = class(TForm)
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
    btnCreate: TLMDButton;
    edtFindCode: TEdit;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report921: TfrxReport;
    StringDS921: TfrxUserDataSet;
    lblMainBizName: TLabel;
    chkbxStockZero: TCheckBox;
    cmbbxKind: TComboBox;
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
    procedure btnCreateClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure Report921GetValue(const VarName: string; var Value: Variant);
    procedure cmbbxKindChange(Sender: TObject);
    procedure cmbbxKindKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    xMainBizCode, xMainBizName : string;
    xCheckFlag : string;
    xCheckIndex : integer;
    StringArray : array of array of string;
    procedure GridPrint(xKind : integer);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM921: TBM921;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uPubFind1, uBizFind1;

procedure TBM921.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..9] then Format.Format := '#,##0';
end;

procedure TBM921.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3] then ExportCellAsString := True;
  if GridCol in [4..9] then ExportCellAsString := False;
end;

procedure TBM921.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM921.btnCreateClick(Sender: TObject);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, 2]) = 0 then Exit;

  dm1.OraSession1.StartTransaction;
  try
    with grdMain do begin
      for i := 2 to rowcount-2 do begin
        SQLText := 'insert into stock_create (branchcode, reg_date, reg_index, check_div, '
                 + '  pubbiz_code, goodscode, price, etcbiz_ea, ownerbiz_ea, return_ea, deli_ea, '
                 + '  stock_ea, plan_emp_no, deci_flag) '
                 + 'values ('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + ' '   + IntTostr(xCheckIndex) + ', '
                 + ' ''' + xCheckFlag + ''', '
                 + ' ''' + edtFindCode.Text + ''', '
                 + ' ''' + Cells[10, i] + ''', '
                 + ' '   + CurrToStr(Floats[4, i]) + ', '
                 + ' '   + CurrToStr(Floats[5, i]) + ', '
                 + ' '   + CurrToStr(Floats[6, i]) + ', '
                 + ' '   + CurrToStr(Floats[7, i]) + ', '
                 + ' '   + CurrToStr(Floats[8, i]) + ', '
                 + ' '   + CurrToStr(Floats[9, i]) + ', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''0'') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('재고조사 목록이 생성되었습니다.!', '확인', MB_OK);

    if Application.MessageBox('재고조사목록을 인쇄하시겠습니까?', '확인', MB_YESNO) = ID_YES then begin
      btnPrint.OnClick(Self);
    end;

    grdMain.SetFocus;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('재고조사 목록생성이 실패되었습니다.!', '확인', MB_OK);
  end;
end;

procedure TBM921.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM921.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  //--1:매입처  2:출판사  3:상품별
  if cmbbxKind.ItemIndex = 0 then begin
    xCheckFlag := '2';
  end else begin
    xCheckFlag := '1';
  end;

  //--Create List Check
  SQLText := 'select reg_index from stock_create '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and pubbiz_code = ''' + edtFindCode.Text + ''' '
           + '  and check_div = ''' + xCheckFlag + ''' '
           + '  and reg_date  = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
           + '  and deci_flag = ''0'' ';
  with dm1.OraQuery7 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      xCheckIndex := 1;
    end else begin
      if cmbbxKind.ItemIndex = 0 then begin
        if Application.MessageBox('금일 해당 출판사의 조사목록 생성되었습니다.!'+#13+#13
                                 +'조사목록을 생성하시겠습니까?!', '확인', MB_OKCANCEL) = IDCANCEL then begin
          edtFindName.SetFocus;
          Exit;
        end;
      end else begin
        if Application.MessageBox('금일 해당 매입처의 조사목록 생성되었습니다.!'+#13+#13
                                 +'조사목록을 생성하시겠습니까?!', '확인', MB_OKCANCEL) = IDCANCEL then begin
          edtFindName.SetFocus;
          Exit;
        end;
      end;

      SQLText := 'select reg_index from stock_create '
               + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '   and pubbiz_code = ''' + edtFindCode.Text + ''' '
               + '   and check_div = ''' + xCheckFlag + ''' '
               + '   and reg_date  = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
               + ' order by reg_index ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        Last;
        xCheckIndex := FieldByName('reg_index').AsInteger + 1;
      end;
    end;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  try
    if cmbbxKind.ItemIndex = 0 then begin
      SQLText := 'select g.goodscode, g.name as goodsname, p.name as pubname, p.pubcode, g.writer, g.price, '
               + '  nvl(sum(s.etcbiz_ea),0) as etcbiz_ea, nvl(sum(s.ownerbiz_ea),0) as ownerbiz_ea, '
               + '  nvl(sum(s.return_ea),0) as return_ea, nvl(sum(s.deli_ea),0) as deli_ea '
               + ' from goods g, pub p, '
               + '     (select s.goodscode, s.commit_ea+s.sellout_ea+s.cashbuy_ea+return_ea+deli_ea as etcbiz_ea, '
               + '        0 as ownerbiz_ea, 0 as return_ea, 0 as deli_ea '
               + '      from stock s, goods g '
               + '      where g.goodscode = s.goodscode '
               + '        and s.branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '        and s.bizcode <> ''' + xMainBizCode + ''' '
               + '        and g.pubcode = ''' + edtFindCode.Text + ''' '
               + '     union all '
               + '      select s.goodscode, 0 as etcbiz_ea, '
               + '        (s.commit_ea+s.sellout_ea+s.cashbuy_ea) as ownerbiz_ea, s.return_ea, s.deli_ea '
               + '      from stock s, goods g '
               + '      where g.goodscode = s.goodscode '
               + '        and s.branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '        and s.bizcode = ''' + xMainBizCode + ''' '
               + '        and g.pubcode = ''' + edtFindCode.Text + ''' '
               + '     ) s '
               + ' where g.pubcode = p.pubcode '
               + '   and g.pubcode = ''' + edtFindCode.Text + ''' '
               + '   and g.goodscode = s.goodscode ';
      if chkbxStockZero.Checked then begin
         SQLText := SQLText
               + '   and (etcbiz_ea + ownerbiz_ea + return_ea + deli_ea) <> 0 ';
      end;
      SQLText := SQLText
               + 'group by g.goodscode, g.name, p.name, p.pubcode, g.writer, g.price '
               + 'order by goodsname, pubname, writer, price desc ';
    end else begin
      SQLText := 'select g.goodscode, g.name as goodsname, p.name as pubname, p.pubcode, g.writer, g.price, '
             + '  s.etcbiz_ea, s.ownerbiz_ea, s.return_ea, s.deli_ea '
             + ' from goods g, pub p, '
             + '  (select goodscode, sum(etcbiz_ea) etcbiz_ea, sum(ownerbiz_ea) ownerbiz_ea, sum(return_ea) return_ea, sum(deli_ea) deli_ea '
             + '   from (select s.goodscode, (s.commit_ea+s.sellout_ea+s.cashbuy_ea) etcbiz_ea, 0 as ownerbiz_ea, 0 as return_ea, 0 as deli_ea '
             + '         from stock s, goods g '
             + '         where s.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '           and s.bizcode = ''' + Trim(edtFindCode.Text) + ''' '
             + '           and not exists (select * from main_biz where branchcode = s.branchcode and pubcode = g.pubcode) '
             + '           and s.goodscode = g.goodscode '
             + '        union all '
             + '         select s.goodscode, 0 as etcbiz_ea, (s.commit_ea+s.sellout_ea+s.cashbuy_ea) ownerbiz_ea, s.return_ea, s.deli_ea '
             + '         from stock s, goods g '
             + '         where s.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '           and s.bizcode = ''' + Trim(edtFindCode.Text) + ''' '
             + '           and exists (select * from main_biz where branchcode = s.branchcode and pubcode = g.pubcode) '
             + '           and s.goodscode = g.goodscode '
             + '        ) '
             + '   group by goodscode ) s '
             + ' where g.pubcode = p.pubcode '
             + '   and g.goodscode = s.goodscode ';
    if chkbxStockZero.Checked then begin
         SQLText := SQLText
             + ' and (s.etcbiz_ea + s.ownerbiz_ea + s.return_ea + s.deli_ea) <> 0 ';
    end;
    SQLText := SQLText
             + 'order by pubname, goodsname, writer, price desc ';
    end;

    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 4;
        Application.MessageBox('자료가 없습니다.', '확인', MB_OK);
        edtFindName.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+3;
        for i := 2 to RecordCount+1 do begin
          Cells[0, i] := IntToStr(i-1);
          Cells[1, i] := FieldByName('goodsname').AsString;
          Cells[2, i] := FieldByName('pubname').AsString;
          Cells[3, i] := FieldByName('writer').AsString;
          Floats[4,i] := FieldByName('price').AsCurrency;
          Floats[5,i] := FieldByName('etcbiz_ea').AsCurrency;
          Floats[6,i] := FieldByName('ownerbiz_ea').AsCurrency;
          Floats[7,i] := FieldByName('return_ea').AsCurrency;
          Floats[8,i] := FieldByName('deli_ea').AsCurrency;
          Floats[9,i] := Floats[5, i] + Floats[6, i] + Floats[7, i] + Floats[8, i];

          Cells[10,i]  := FieldByName('goodscode').asstring;
          Next;
        end;
      end;
      EndUpdate;
      Cells[1, RowCount-1]  := '합   계';
      Cells[2, RowCount-1]  := '총 '+ CurrToStr(ColumnMax(0, 2, RowCount-2)) +' 건';
      Floats[5, RowCount-1] := ColumnSum(5, 2, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 2, RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 2, RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 2, RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 2, RowCount-2);
      FloatingFooter.Invalidate;
    end;
    grdMain.Row := 2;
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM921.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM921.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM921.cmbbxKindChange(Sender: TObject);
begin
  if cmbbxKind.ItemIndex = 0 then begin
    Label34.Caption := '출판사명';
  end else begin
    Label34.Caption := '매입처명';
  end;
end;

procedure TBM921.cmbbxKindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM921.edtFindNameEnter(Sender: TObject);
begin
  edtFindName.Clear;
  edtFindCode.Clear;
  xMainBizName := '';
  xMainBizCode := '';
  lblMainBizName.Caption := '';
end;

procedure TBM921.edtFindNameExit(Sender: TObject);
begin
  if not edtFindName.Modified then Exit;

  if Length(Trim(edtFindCode.Text)) = 0 then begin
    edtFindName.SetFocus;
    Exit;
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
        xMainBizName := FieldByName('name').AsString;
        xMainBizCode := FieldByName('bizcode').AsString;
      end else begin
        xMainBizName := '';
        xMainBizCode := '';
      end;
    end;
    lblMainBizName.Caption := '주매입처 : ' + xMainBizName + '(' + xMainBizCode + ')';
  end;
end;

procedure TBM921.edtFindNameKeyPress(Sender: TObject; var Key: Char);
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

procedure TBM921.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM921.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(10, 20);
  cmbbxKind.ItemIndex := 0;
  chkbxStockZero.Checked := False;

  with grdMain do begin
    for i := 0 to 4 do MergeCells(i,0,1,2);
    MergeCells(5,0,5,1);
    Cells[5, 1] := '타매입처';
    Cells[6, 1] := '주매입처';
    Cells[7, 1] := '반품예정';
    Cells[8, 1] := '납품예정';
    Cells[9, 1] := '합    계';
  end;
end;

procedure TBM921.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM921.FormShow(Sender: TObject);
begin
  edtFindName.Clear;

  edtFindName.SetFocus;
end;

procedure TBM921.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..9]) then HAlign := taRightJustify;
  if (ARow > 1) and (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM921.GridPrint(xKind: integer);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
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
    end;

    StringDS921.RangeEnd := reCount;
    StringDS921.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report921.ShowReport;
    end else if xKind = 2 then begin
      Report921.PrepareReport();
      Report921.Print;
    end;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM921.Report921GetValue(const VarName: string; var Value: Variant);
begin
  if cmbbxKind.ItemIndex = 0 then begin
    if CompareText(VarName, 'title1') = 0 then Value := '출판사별 재고조사 목록';
  end else begin
    if CompareText(VarName, 'title1') = 0 then Value := '매입처별 재고조사 목록';
  end;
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

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS921.RecNo];
  if CompareText(VarName, 'pname') = 0 then Value := StringArray[1][StringDS921.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[2][StringDS921.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS921.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS921.RecNo];
  if CompareText(VarName, 'stock1') = 0 then Value := StringArray[5][StringDS921.RecNo];
  if CompareText(VarName, 'stock2') = 0 then Value := StringArray[6][StringDS921.RecNo];
  if CompareText(VarName, 'stock3') = 0 then Value := StringArray[7][StringDS921.RecNo];
  if CompareText(VarName, 'stock4') = 0 then Value := StringArray[8][StringDS921.RecNo];
  if CompareText(VarName, 'stock5') = 0 then Value := StringArray[9][StringDS921.RecNo];
end;

end.
