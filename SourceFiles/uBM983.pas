unit uBM983;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass,
  tmsAdvGridExcel;

type
  TBM983 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    grpbxKind1: TGroupBox;
    rbKind2: TRadioButton;
    rbKind3: TRadioButton;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    Label52: TLabel;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label33: TLabel;
    combxOncate1: TComboBox;
    combxOncate2: TComboBox;
    Label8: TLabel;
    cmbbxBranch: TComboBox;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    btnExcel: TLMDButton;
    Label2: TLabel;
    SaveDialog1: TSaveDialog;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report983: TfrxReport;
    StringDS983: TfrxUserDataSet;
    rbKind1: TRadioButton;
    RadioButton2: TRadioButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure combxOncate1Change(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure rbKind2Click(Sender: TObject);
    procedure rbKind3Click(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure Report983GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
  private
    { Private declarations }
    StringArray : array of array of string;
    procedure GridPrint(xKind : integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure OncateChange(xKind: String);
  public
    { Public declarations }
  end;

var
  BM983: TBM983;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM983.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..7, 10] then ExportCellAsString := True;
  if GridCol in [8, 9] then ExportCellAsString := False;
end;

procedure TBM983.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM983.btnExcelClick(Sender: TObject);
begin
  if SaveDialog1.Execute then AdvGridExcelIO1.XLSExport(SaveDialog1.FileName);
  grdMain.SetFocus;
end;

procedure TBM983.btnFindClick(Sender: TObject);
var
  i : integer;
  xKind : string;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('조회일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  if rbKind2.Checked then xKind := '0';
  if rbKind3.Checked then xKind := '1';

  GridClear(grdMain);
  Screen.Cursor := crSQLWait;

  SQLText := 'select o.order_date, g.name as goodsname, p.name as pubname, g.writer, '
           + '  b.name as bizname, o.special_flag, o.buydiv_flag, o.buy_rate, o.goods_ea, '
           + '  o.fax_date, o.instock_ea, o.order_flag, o.goodscode '
           + 'from orders o, goods g, biz b, pub p '
           + 'where o.orderstate_flag = ''4'' '
           + '  and o.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and o.goodscode = g.goodscode '
           + '  and o.bizcode = b.bizcode '
           + '  and g.pubcode = p.pubcode '
           + '  and o.order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and g.book_or_not = ''' + xKind + ''' '
           + '  and g.oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' ';

  if combxOncate2.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '  and g.oncate2_code = ' + IntToStr(Integer(combxOncate2.Items.Objects[combxOncate2.ItemIndex])) + ' ';
  end;
  SQLText := SQLText
           + 'order by bizname, goodsname, order_date, pubname, o.special_flag, o.buydiv_flag ';
  try
    with dm1.OraQuery6, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if recordcount = 0 then begin
        Application.MessageBox('검색조건에 맞는 주문서가 존재하지 않습니다',ddcaution,mb_ok);
        dtpFromDate.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount+1;
      end;
      BeginUpdate;
      for i := 1 to recordcount do begin
        Cells[0,i] := IntToStr(i);
        Cells[1,i] := FieldByName('bizname').AsString;
        Cells[2,i] := Copy(FieldByName('order_date').AsString,1,4) + '-'
                    + Copy(FieldByName('order_date').AsString,5,2) + '-'
                    + Copy(FieldByName('order_date').AsString,7,2);
        Cells[3,i] := Copy(FieldByName('fax_date').AsString,1,4) + '-'
                    + Copy(FieldByName('fax_date').AsString,5,2) + '-'
                    + Copy(FieldByName('fax_date').AsString,7,2);
        Cells[4,i] := FieldByName('goodsname').AsString;
        Cells[5,i] := FieldByName('pubname').AsString;
        Cells[6,i] := FieldByName('writer').AsString;
        if FieldByName('special_flag').AsString = '0' then begin
          Cells[7,i] := '일반';
        end else begin
          Cells[7,i] := '특판';
        end;
        Floats[8,i] := FieldByName('Goods_Ea').Ascurrency;
        Floats[9,i] := FieldByName('InStock_Ea').Ascurrency;
        Case FieldByName('order_flag').AsInteger of
          1 : Cells[10,i] := 'FaxServer';
          2 : Cells[10,i] := 'E-Mail';
          3 : Cells[10,i] := 'Fax';
          4 : Cells[10,i] := 'Tel';
        end;
        AddButton(11, i, 32, 19, '삭제', AdvGrid.haCenter, AdvGrid.vaCenter);

        Cells[15,i] := FieldByName('goodscode').AsString;
        Cells[16,i] := FieldByName('buydiv_flag').AsString;
        Cells[17,i] := FieldByName('special_flag').AsString;
        Next;
      end;
      EndUpdate;
    end;
    grdMain.Row := 1;
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM983.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM983.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM983.combxOncate1Change(Sender: TObject);
var
  i : integer;
  xKind : string;
begin
  if rbKind2.Checked then xKind := '0';
  if rbKind3.Checked then xKind := '1';

  SQLText := 'select * from onlinecategory2 '
           + 'where book_or_not = ''' + xKind + ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' '
           + 'order by oncate2_code';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    combxOncate2.Clear;
    combxOncate2.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      combxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').asInteger));
      Next;
    end;
    combxOncate2.ItemIndex := 0;
  end;
end;

procedure TBM983.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM983.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(12, 20);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM983.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM983.FormShow(Sender: TObject);
var
  xKind : string;
begin
  rbKind2.Checked := True;
  rbKind3.Checked := False;

  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  if rbKind2.Checked then xKind := '0';
  if rbKind3.Checked then xKind := '1';

  OncateChange(xKind);

  dtpFromDate.SetFocus;
end;

procedure TBM983.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  grdMain.Row := ARow;
  if (ARow > 0) and (ACol = 11) then begin
    if Application.MessageBox('삭제 하시겠습니까?'+#13+#13+'삭제하시려면 확인 버튼을 누르십시요', '확인', MB_OKCANCEL) = IDCANCEL then
      Exit;

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'delete from orders '
               + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
               + '  and goodscode = ''' + grdMain.Cells[15, ARow] + ''' '
               + '  and special_flag = ''' + grdMain.Cells[17, ARow] + ''' '
                + '  and buydiv_flag = ''' + grdMain.Cells[16, ARow] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
         SQL.Clear;
         SQL.Text := SQLText;
         ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('주문이 삭제되었습니다.', '확인', MB_OK);

      grdMain.SelectRows(ARow, 1);
      if Trim(grdMain.SelectedText()) <> '' then begin
        grdMain.ClearRows(ARow, 1);
        if grdMain.RowCount > 2 then begin
          grdMain.RemoveSelectedRows;
          grdMain.AutoNumberCol(0);
        end;
      end;

      grdMain.SetFocus;
    except
       dm1.OraSession1.Rollback;
      Application.MessageBox('주문 삭제를 실패하였습니다', '확인', MB_OK);
    end;
  end;
end;

procedure TBM983.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (Acol in [11]) and (ARow > 0) and (Length(grdMain.Cells[0, ARow]) > 0)then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM983.grdMainClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMain do begin
    if ACol in [1..5] then begin
      UnHideColumns(12, 20);
      SortSettings.Column := ACol;
      QSort;
      grdMain.HideColumns(12, 20);
      AutoNumberCol(0);
      Row := 1;
      SetFocus;
    end;
  end;
end;

procedure TBM983.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3, 7]) then HAlign := taCenter;
  if (ARow > 0) and (Acol in [8, 9]) then HAlign := taRightJustify;
end;

procedure TBM983.GridPrint(xKind: integer);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 11, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[4, i];
      StringArray[5, aIndex] := Cells[5, i];
      StringArray[6, aIndex] := Cells[6, i];
      StringArray[7, aIndex] := Cells[7, i];
      StringArray[8, aIndex] := Cells[8, i];
      StringArray[9, aIndex] := Cells[9, i];
      StringArray[10,aIndex] := Cells[10,i];
    end;

    StringDS983.RangeEnd := reCount;
    StringDS983.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report983.ShowReport;
    end else if xKind = 2 then begin
      Report983.PrepareReport();
      Report983.Print;
    end;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM983.OncateChange(xKind: String);
var
  i : integer;
begin
  //--OnCate1
  SQLText := 'select * from onlinecategory1 '
           + 'where book_or_not = ''' + xKind + ''' '
           + 'order by oncate1_code';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    combxOncate1.Clear;
    for i := 1 to RecordCount do begin
      combxOncate1.Items.AddObject(FieldByName('oncate1_name').AsString, TObject(FieldByName('oncate1_code').asInteger));
      Next;
    end;
    combxOncate1.ItemIndex := 0;
  end;
  //--OnCate2
  SQLText := 'select * from onlinecategory2 '
           + 'where book_or_not = ''' + xKind + ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' '
           + 'order by oncate2_code';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    combxOncate2.Clear;
    combxOncate2.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      combxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').asInteger));
      Next;
    end;
    combxOncate2.ItemIndex := 0;
  end;
end;

procedure TBM983.rbKind2Click(Sender: TObject);
var
  xKind : string;
begin
  xKind := '0';
  if rbKind2.Checked then OncateChange(xKind);
end;

procedure TBM983.rbKind3Click(Sender: TObject);
var
  xKind : string;
begin
  xKind := '1';
  if rbKind3.Checked then OncateChange(xKind);
end;

procedure TBM983.Report983GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then Value := '주문지점 : ' + cmbbxBranch.Text;
  if CompareText(VarName, 'kind2') = 0 then Value := '주문일자 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date)
                                                   + '  분류 : ' + combxOncate1.Text + ' > ' + combxOncate2.Text;
  if CompareText(VarName, 'branchname') = 0 then Value := '';
  if CompareText(VarName, 'printdate') = 0 then Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS983.RecNo];
  if CompareText(VarName, 'bname') = 0 then Value := StringArray[1][StringDS983.RecNo];
  if CompareText(VarName, 'odate') = 0 then Value := StringArray[2][StringDS983.RecNo];
  if CompareText(VarName, 'cdate') = 0 then Value := StringArray[3][StringDS983.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[4][StringDS983.RecNo];
  if CompareText(VarName, 'pname') = 0 then Value := StringArray[5][StringDS983.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[6][StringDS983.RecNo];
  if CompareText(VarName, 'gubun') = 0 then Value := StringArray[7][StringDS983.RecNo];
  if CompareText(VarName, 'quty1') = 0 then Value := StringArray[8][StringDS983.RecNo];
  if CompareText(VarName, 'quty2') = 0 then Value := StringArray[9][StringDS983.RecNo];
  if CompareText(VarName, 'send') = 0 then Value := StringArray[10][StringDS983.RecNo];
end;

procedure TBM983.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
