unit uBM359;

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
  TBM359 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    Label26: TLabel;
    MainlPanel: TPanel;
    Label1: TLabel;
    grdMain: TAdvStringGrid;
    edtPubName: TEdit;
    StatusBar1: TStatusBar;
    Label3: TLabel;
    Panel2: TPanel;
    chkbxOncate: TCheckBox;
    cmbbxOncate1: TComboBox;
    cmbbxOncate2: TComboBox;
    btnFind: TLMDButton;
    Label2: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    btnDetail: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Panel5: TPanel;
    chkbxLocate: TCheckBox;
    cmbbxLocate: TComboBox;
    cmbbxBranch: TComboBox;
    cmbbxOncate3: TComboBox;
    cmbbxKind: TComboBox;
    cmbbxGubun: TComboBox;
    dtpLastDate: TDateTimePicker;
    chkbxStockZero: TCheckBox;
    edtPubCode: TEdit;
    lstbxPubName: TListBox;
    Label4: TLabel;
    Label54: TLabel;
    Report359: TfrxReport;
    StringDS359: TfrxUserDataSet;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure chkbxOncateClick(Sender: TObject);
    procedure cmbbxOncate1Change(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnDetailClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure chkbxLocateClick(Sender: TObject);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxKindChange(Sender: TObject);
    procedure cmbbxOncate2Change(Sender: TObject);
    procedure edtPubNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtPubNameChange(Sender: TObject);
    procedure edtPubNameExit(Sender: TObject);
    procedure edtPubNameEnter(Sender: TObject);
    procedure lstbxPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure lstbxPubNameDblClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report359GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    xPubSearchFlag : string;
    ArrayLocate : Array of string;
    StringArray : array of array of string;
    procedure OnCate1_Display;
    procedure OnCate2_Display;
    procedure OnCate3_Display;
  public
    { Public declarations }
  end;

var
  BM359: TBM359;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uGoodsDetail, uPubFind1;

procedure TBM359.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4..5] then Format.Format := '#,##0';
end;

procedure TBM359.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 6..9] then ExportCellAsString := True;
  if GridCol in [4, 5] then ExportCellAsString := False;
end;

procedure TBM359.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM359.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM359.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  try
    SQLText := 'select g.goodscode, g.name as goodsname, p.name as pubname, g.writer, g.price, '
             + '  sm.last_saledate, sm.last_instockdate, sm.last_returndate, sm.last_orderdate, '
             + '  s.sum1_ea as stock_ea '
             + 'from pub p, goods g, '
             + '    (select lb.locate_code, lb.locate_name, lg.goodscode '
             + '     from locate_base lb, locate_goods lg '
             + '     where lb.branchcode = lg.branchcode '
             + '      and lb.locate_code = lg.locate_code '
             + '      and lg.branchcode = ''' + MainForm.UserBranchCode + ''') lg, '
             + '    (select * from stockmanage '
             + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
    if cmbbxGubun.ItemIndex = 0 then begin
      SQLText := SQLText
             + '       and (last_saledate < ''' + FormatDateTime('yyyymmdd', dtpLastDate.Date) + ''' '
             + '            or last_saledate is null)) sm, '
    end else begin
      SQLText := SQLText
             + '       and (last_instockdate < ''' + FormatDateTime('yyyymmdd', dtpLastDate.Date) + ''' '
             + '            or last_instockdate is null)) sm, '
    end;
    SQLText := SQLText
             + '    (select * from stock_summary ';

    if chkbxStockZero.Checked then begin
      SQLText := SQLText
             + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '       and sum1_ea > 0) s ';
    end else begin
      SQLText := SQLText
             + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''') s ';
    end;
    SQLText := SQLText
             + 'where g.goodscode = sm.goodscode ';
    if chkbxOncate.Checked then begin
      SQLText := SQLText
             + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' '
             + '  and g.oncate1_code = ' + IntToStr(Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])) + ' ';
      if cmbbxOncate2.ItemIndex <> 0 then begin
        SQLText := SQLText
             + '  and g.oncate2_code = ' + IntToStr(Integer(cmbbxOncate2.Items.Objects[cmbbxOncate2.ItemIndex])) + ' ';
        if cmbbxOncate3.ItemIndex <> 0 then begin
          SQLText := SQLText
             + '  and g.oncate3_code = ' + IntToStr(Integer(cmbbxOncate3.Items.Objects[cmbbxOncate3.ItemIndex])) + ' ';
        end;
      end;
    end;
    if Length(Trim(edtPubCode.Text)) <> 0 then begin
      SQLText := SQLText
             + '  and p.pubcode = ''' + edtPubCode.Text + ''' ';
    end;
    if chkbxLocate.Checked then begin
      SQLText := SQLText
             + '  and lg.locate_code = ''' + ArrayLocate[cmbbxLocate.ItemIndex] + ''' '
             + '  and g.goodscode = lg.goodscode ';
    end else begin
      SQLText := SQLText
             + '  and g.goodscode = lg.goodscode(+) ';
    end;
    SQLText := SQLText
             + '  and g.goodscode = s.goodscode '
             + '  and g.pubcode = p.pubcode '
             + 'order by goodsname, pubname, writer ';
    with dm1.OraQuery3, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        RowCount := RecordCount + 1;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('goodsname').AsString;
          Cells[2, i] := FieldByName('pubname').AsString;
          Cells[3, i] := FieldByName('writer').AsString;
          Floats[4,i] := FieldByName('price').AsFloat;
          Floats[5,i] := FieldByName('stock_ea').AsCurrency;
          Cells[6, i] := '';
          if FieldByName('last_saledate').AsString <> '' then begin
            Cells[6, i] := Copy(FieldByName('last_saledate').AsString,1,4) + '-'
                         + Copy(FieldByName('last_saledate').AsString,5,2) + '-'
                         + Copy(FieldByName('last_saledate').AsString,7,2);
          end;
          Cells[7, i] := '';
          if FieldByName('last_saledate').AsString <> '' then begin
            Cells[7, i] := Copy(FieldByName('last_instockdate').AsString,1,4) + '-'
                         + Copy(FieldByName('last_instockdate').AsString,5,2) + '-'
                         + Copy(FieldByName('last_instockdate').AsString,7,2);
          end;
          Cells[8, i] := '';
          if FieldByName('last_saledate').AsString <> '' then begin
            Cells[8, i] := Copy(FieldByName('last_returndate').AsString,1,4) + '-'
                         + Copy(FieldByName('last_returndate').AsString,5,2) + '-'
                         + Copy(FieldByName('last_returndate').AsString,7,2);
          end;
          Cells[9, i] := '';
          if FieldByName('last_saledate').AsString <> '' then begin
            Cells[9, i] := Copy(FieldByName('last_orderdate').AsString,1,4) + '-'
                         + Copy(FieldByName('last_orderdate').AsString,5,2) + '-'
                         + Copy(FieldByName('last_orderdate').AsString,7,2);
          end;

          Cells[12,i] := FieldByName('goodscode').AsString;
          Next;
        end;
        EndUpdate;
        Row := 1;
        SetFocus;
      end else begin
        RowCount := 2;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM359.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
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

    StringDS359.RangeEnd := reCount;
    StringDS359.RangeEndCount := iRow;
    Report359.ShowReport;
    //--Report359.PrepareReport();
    //--Report359.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM359.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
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

    StringDS359.RangeEnd := reCount;
    StringDS359.RangeEndCount := iRow;
    //--Report359.ShowReport;
    Report359.PrepareReport();
    Report359.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM359.btnDetailClick(Sender: TObject);
var
  ARow : integer;
begin
  ARow := grdMain.Row;
  GoodsDetail := TGoodsDetail.Create(self);
  try
    GoodsDetail.xPublicModifyCheck := 'N';
    GoodsDetail.xPublicDetailGoodsCode := grdMain.Cells[12, ARow];
    GoodsDetail.ShowModal;
  finally
    GoodsDetail.Free;
  end;
end;

procedure TBM359.chkbxLocateClick(Sender: TObject);
var
  i : integer;
begin
  if chkbxLocate.Checked then begin
    cmbbxLocate.Enabled := True;
    cmbbxLocate.ItemIndex := -1;
    try
      SQLText := 'select * '
               + 'from locate_base '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + 'order by locate_sort, locate_code ';
      with dm1.OraQuery4 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        cmbbxLocate.Clear;
        SetLength(ArrayLocate, RecordCount);
        if RecordCount <> 0 then begin
          for i := 0 to RecordCount-1 do begin
            cmbbxLocate.Items.AddObject(FieldByName('locate_name').AsString, TObject(FieldByName('locate_code').AsString));
            ArrayLocate[i] := FieldByName('locate_code').AsString;
            Next;
          end;
        end;
        cmbbxLocate.ItemIndex := 0;
      end;
    finally
      //
    end;
  end else begin
    cmbbxLocate.ItemIndex := -1;
    cmbbxLocate.Enabled := False;
  end;
end;

procedure TBM359.chkbxOncateClick(Sender: TObject);
begin
  if chkbxOnCate.Checked then begin
    cmbbxKind.Enabled := True;
    cmbbxOncate1.Enabled := True;
    cmbbxOncate2.Enabled := True;
    cmbbxOncate3.Enabled := True;
    cmbbxKind.AddItem('서적',TObject(0));
    cmbbxKind.AddItem('문구',TObject(1));
    cmbbxKind.ItemIndex := 0;
    OnCate1_Display;
    OnCate2_Display;
    OnCate3_Display;
  end else begin
    cmbbxKind.Clear;
    cmbbxOncate1.Clear;
    cmbbxOncate2.Clear;
    cmbbxOncate3.Clear;
    cmbbxOncate1.Enabled := False;
    cmbbxOncate2.Enabled := False;
    cmbbxOncate3.Enabled := False;
  end;
end;

procedure TBM359.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM359.cmbbxKindChange(Sender: TObject);
begin
  OnCate1_Display;
  OnCate2_Display;
  OnCate3_Display;
end;

procedure TBM359.cmbbxOncate1Change(Sender: TObject);
begin
  OnCate2_Display;
  OnCate3_Display;
end;

procedure TBM359.cmbbxOncate2Change(Sender: TObject);
begin
  OnCate3_Display;
end;

procedure TBM359.edtPubNameChange(Sender: TObject);
begin
  if not edtPubName.Modified then Exit;

  if not lstbxPubName.Visible then begin
    lstbxPubName.Visible := True;
    lstbxPubName.Left := edtPubName.Left;
    lstbxPubName.Top := edtPubName.Top + edtPubName.Height;
    lstbxPubName.Height := 100;
    lstbxPubName.Width := edtPubName.Width+100;
  end;

  SQLText := 'select pubcode, name '
           + 'from pub '
           + 'where name like ''%' + edtPubName.Text + '%'' '
           + '  and rownum < 11 '
           + 'order by name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxPubName.Clear;
    while not EOF do begin
      lstbxPubName.Items.Add('(' + fieldbyname('pubcode').asString + ') ' + fieldbyname('name').asstring);
      Next;
    end;
  end;
end;

procedure TBM359.edtPubNameEnter(Sender: TObject);
begin
  xPubSearchFlag := 'Y';
end;

procedure TBM359.edtPubNameExit(Sender: TObject);
begin
  if (not edtPubName.Modified) or (xPubSearchFlag = 'Y') then Exit;

  SQLText := 'select * from pub where name like ''' + edtPubName.Text + '%'' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtPubName.Text := FieldByName('name').AsString;
      edtPubCode.Text := FieldByName('pubcode').AsString;
    end else begin
      PubFind1 := TPubFind1.Create(Self);
      try
        PubFind1.txtSelectName := edtPubName.Text;
        PubFind1.ShowModal;
      finally
        if PubFind1.ModalResult = mrOK then begin
          edtPubName.Text := PubFind1.txtSelectName;
          edtPubCode.Text := PubFind1.txtSelectCode;
        end else begin
          edtPubName.Clear;
          edtPubCode.Clear;
        end;
        PubFind1.Free;
      end;
    end;
  end;

  if edtPubCode.Text = '' then begin
    edtPubName.SetFocus;
    Exit;
  end;
end;

procedure TBM359.edtPubNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxPubName.Visible = True then begin
                lstbxPubName.ItemIndex := 0;
                lstbxPubName.SetFocus;
              end;
  end;
end;

procedure TBM359.edtPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    xPubSearchFlag := 'N';
    if Sender = edtPubName then lstbxPubName.Visible := False;
    if Length(Trim(edtPubName.Text)) = 0 then begin
      edtPubName.Modified := False;
      edtPubCode.Clear;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM359.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM359.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(10, 14);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM359.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM359.FormShow(Sender: TObject);
begin
  cmbbxGubun.ItemIndex := 0;
  chkbxOncate.Checked := False;
  cmbbxOncate1.ItemIndex := -1;
  cmbbxOncate1.Enabled := False;
  cmbbxOncate2.ItemIndex := -1;
  cmbbxOncate2.Enabled := False;

  edtPubName.SetFocus;
end;

procedure TBM359.grdMainClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMain do begin
    UnHideColumns(10, 14);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(10, 14);
    AutoNumberCol(0);
  end;
end;

procedure TBM359.grdMainDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnDetail.OnClick(Self);
end;

procedure TBM359.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 6..9]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 5]) then HAlign := taRightJustify;
end;

procedure TBM359.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..3, 6..9 : AStyle := ssAlphabetic;
          4, 5 : AStyle := ssFinancial;
  end;
end;

procedure TBM359.lstbxPubNameDblClick(Sender: TObject);
begin
  xPubSearchFlag := 'N';
  edtPubCode.Text := Copy(lstbxPubName.Items.Strings[lstbxPubName.ItemIndex],2,5);
  edtPubName.Text := Copy(lstbxPubName.Items.Strings[lstbxPubName.ItemIndex],8,Length(lstbxPubName.Items.Strings[lstbxPubName.ItemIndex]));

  lstbxPubName.Visible := False;
  cmbbxGubun.SetFocus;
end;

procedure TBM359.lstbxPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxPubName.OnDblClick(Self);
  end;
end;

procedure TBM359.OnCate1_Display;
var
  i : integer;
begin
  SQLText := 'select * from onlinecategory1 '
           + 'where book_or_not = ''' + IntToStr(cmbbxKind.ItemIndex) + ''' '
           + 'order by oncate1_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOncate1.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxOncate1.Items.AddObject(Trim(FieldByName('oncate1_name').AsString), TObject(FieldByName('oncate1_code').AsInteger));
      Next;
    end;
    cmbbxOncate1.ItemIndex := 0;
  end;
end;

procedure TBM359.OnCate2_Display;
var
  i : integer;
begin
  SQLText := 'select * from onlinecategory2 '
           + 'where book_or_not = ''' + IntToStr(cmbbxKind.ItemIndex) + ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])) + ' '
           + 'order by oncate1_code, oncate2_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOncate2.Clear;
    cmbbxOncate2.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      cmbbxOncate2.Items.AddObject(Trim(FieldByName('oncate2_name').AsString), TObject(FieldByName('oncate2_code').AsInteger));
      Next;
    end;
    cmbbxOncate2.ItemIndex := 0;
  end;
end;

procedure TBM359.OnCate3_Display;
var
  i : integer;
begin
  SQLText := 'select * from onlinecategory3 '
           + 'where book_or_not = ''' + IntToStr(cmbbxKind.ItemIndex) + ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])) + ' ';
  if cmbbxOncate2.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '  and oncate2_code = ' + IntToStr(Integer(cmbbxOncate2.Items.Objects[cmbbxOncate2.ItemIndex])) + ' ';
  end;
  SQLText := SQLText
           + 'order by oncate1_code, oncate2_code, oncate3_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxOncate3.Clear;
    cmbbxOncate3.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      cmbbxOncate3.Items.AddObject(Trim(FieldByName('oncate3_name').AsString), TObject(FieldByName('oncate3_code').AsInteger));
      Next;
    end;
    cmbbxOncate3.ItemIndex := 0;
  end;
end;

procedure TBM359.Report359GetValue(const VarName: string; var Value: Variant);
var
  xKind2String : string;
begin
  if CompareText(VarName, 'kind1') = 0 then Value := '출판사명 : ' + edtPubName.Text;
  if cmbbxGubun.ItemIndex = 0 then begin
    xKind2String := '최종판매일자 : ' + HFormatDate(dtpLastDate.Date);
  end else begin
    xKind2String := '최종매입일자 : ' + HFormatDate(dtpLastDate.Date);
  end;
  if chkbxOncate.Checked then begin
    xKind2String := xKind2String + ' (분류 : ' + cmbbxKind.Text + '->' + cmbbxOncate1.Text + '->'
                                               + cmbbxOncate2.Text + '->' + cmbbxOncate3.Text + ') ';
  end;
  if chkbxLocate.Checked then begin
    xKind2String := xKind2String + ' (위치분류 : ' + cmbbxLocate.Text + ') ';
  end;

  if CompareText(VarName, 'kind2') = 0 then Value := xKind2String;
  if CompareText(VarName, 'branch') = 0 then Value := cmbbxBranch.Text;
  if CompareText(VarName, 'pdate') = 0 then Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS359.RecNo];
  if CompareText(VarName, 'goodsname') = 0 then Value := StringArray[1][StringDS359.RecNo];
  if CompareText(VarName, 'pubname') = 0 then Value := StringArray[2][StringDS359.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS359.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS359.RecNo];
  if CompareText(VarName, 'stock') = 0 then Value := StringArray[5][StringDS359.RecNo];
  if CompareText(VarName, 'saledate') = 0 then Value := StringArray[6][StringDS359.RecNo];
  if CompareText(VarName, 'buydate') = 0 then Value := StringArray[7][StringDS359.RecNo];
  if CompareText(VarName, 'returndate') = 0 then Value := StringArray[8][StringDS359.RecNo];
  if CompareText(VarName, 'orderdate') = 0 then Value := StringArray[9][StringDS359.RecNo];
end;

end.
