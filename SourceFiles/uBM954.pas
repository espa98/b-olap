unit uBM954;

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
  TBM954 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label15: TLabel;
    edtFindBizName: TEdit;
    btnFind: TLMDButton;
    chkbxStockZero: TCheckBox;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnPrint: TLMDButton;
    btnPreview: TLMDButton;
    Report954: TfrxReport;
    StringDS954: TfrxUserDataSet;
    MainPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdMain: TAdvStringGrid;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnExcelClick(Sender: TObject);
    procedure Report954GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure grdMainCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    aPage : integer;
    smoney1 : Currency;
    stock1, stock2, stock3, stock4, stock5, stock6, stock7, stock8, stock9 : Currency;
    StringArray : array of array of string;
    SummaryArray : array of array of Currency;
    procedure GridPrint(xKind : integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM954: TBM954;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM161;

procedure TBM954.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [3..20] then Format.Format := '#,##0';
end;

procedure TBM954.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..2] then ExportCellAsString := True;
  if GridCol in [3..20] then ExportCellAsString := False;
end;

procedure TBM954.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM954.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM954.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
  i, n, BranchCnt : integer;
  xBranchString : string;
begin
  {
  if Length(Trim(edtFindBizName.Text)) = 0 then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindBizName.SetFocus();
    Exit;
  end;
  }
  GridClear(grdMain);

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select br.branchcode, br.name, br.NickName '
             + 'from (select distinct s.branchcode '
             + '      from stock s, goods g '
             + '      where s.goodscode = g.goodscode '
             + '        and g.book_or_not = ''1'' '
             + '        and s.bizcode <> ''00000'' ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText := SQLText
             + '        and s.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end;
    {
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    }
    SQLText := SQLText
             + '     ) b, branch br '
             + 'where b.branchcode = br.branchcode '
             + 'order by br.branchcode ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      BranchCnt := RecordCount;
      grdMain.ColCount := (RecordCount * 2) + 3;
      xBranchString := '';
      for i := 1 to RecordCount do begin
        if Length(xBranchString) = 0 then begin
          xBranchString := xBranchString + '''' + FieldByName('Branchcode').AsString + '''';
        end else begin
          xBranchString := xBranchString + ',''' + FieldByName('Branchcode').AsString + '''';
        end;
        grdMain.Cells[i*2+1, 0] := FieldByName('NickName').AsString;
        Next;
      end;
      //--showmessage(xBranchString);
      //--grdMain.MergeCells(0, 0, 1, 2);
      for i := 1 to RecordCount do begin
        grdMain.MergeCells(i*2+1, 0, 2, 1);
        grdMain.Cells[i*2+1, 1] := '수량';
        grdMain.ColWidths[i*2+1] := 60;
        grdMain.Cells[i*2+2, 1] := '금액';
        grdMain.ColWidths[i*2+2] := 100;
        Next;
      end;
    end;

    SQLText := 'select z.name, x.* '
             + 'from (select s.branchcode, s.bizcode, (s.commit_ea+s.sellout_ea+s.cashbuy_ea) as stock_ea, '
             + '        ((s.commit_ea+s.sellout_ea+s.cashbuy_ea)*g.price*s.buy_rate*0.01) as stock_money '
             + '      from stock s, goods g '
             + '      where s.goodscode = g.goodscode '
             + '        and g.book_or_not = ''1'' ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText := SQLText
             + '        and s.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end;
    {
    if cmbbxKind.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '        and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind.Items.Objects[cmbbxKind.ItemIndex])) + ''' ';
    end;
    }
    SQLText := SQLText
             + '     ) '
             + '      pivot (sum(stock_ea) as s0, sum(stock_money) as s1 '
             + '      for branchcode in (' + xBranchString + ') '
             + '     ) x, biz z '
             + 'where x.bizcode = z.bizcode '
             + '  and z.name like ''%' + edtFindBizName.Text + '%'' '
             + 'order by z.name, x.bizcode ';
    //--showmessage(SQLText);
    with dm1.OraQuery1, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Screen.Cursor := crDefault;
        Application.MessageBox('조회하신 매입처의 재고가 존재하지 않습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount+3;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0,  i+1] := IntToStr(i);
          Cells[1,  i+1] := fieldbyname('name').asstring;
          Cells[2,  i+1] := fieldbyname('bizcode').asstring;

          for n := 1 to BranchCnt do begin
            Floats[n*2+1, i+1] := Fields[n*2+0].AsCurrency;
            Floats[n*2+2, i+1] := Fields[n*2+1].AsCurrency;
          end;

          Next;
        end;
        EndUpdate;
        Cells[1, RowCount-1] := '합     계';
        for n := 3 to ColCount-1 do Floats[n, RowCount-1] := ColumnSum(n, 2, RowCount-2);
        FloatingFooter.Invalidate();

        Row := 2;
        grdMain.SetFocus;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM954.btnPreviewClick(Sender: TObject);
begin
//  GridPrint(1);
end;

procedure TBM954.btnPrintClick(Sender: TObject);
begin
//  GridPrint(2);
end;

procedure TBM954.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM954.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM954.FormCreate(Sender: TObject);
begin
  SQLText := 'select * from branch where branchcode = ''' + mainForm.UserBranchCode + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    grdMain.MergeCells(0, 0, 1, 2);
    grdMain.MergeCells(1, 0, 1, 2);
    grdMain.MergeCells(2, 0, 1, 2);
    grdMain.MergeCells(3, 0, 2, 1);
    grdMain.Cells[3, 0] := FieldByName('NickName').AsString;
    grdMain.Cells[3, 1] := '수량';
    grdMain.ColWidths[3] := 60;
    grdMain.Cells[4, 1] := '금액';
    grdMain.ColWidths[4] := 100;
  end;
end;

procedure TBM954.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM954.FormShow(Sender: TObject);
begin
  chkbxStockZero.Checked := True;
  edtFindBizName.Clear;
  edtFindBizName.SetFocus;
end;

procedure TBM954.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..2] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM954.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    SortSettings.Column := ACol;
    QSort;
    AutoNumberCol(0);
  end;
end;

procedure TBM954.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [0, 2]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..grdMain.ColCount-1]) then HAlign := taRightJustify;
end;

procedure TBM954.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 1) and (ARow < grdMain.RowCount-1) then ABrush.Color := clInfoBk;
end;

procedure TBM954.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..2 : AStyle := ssAlphabetic;
    3..30 : AStyle := ssFinancial;
  end;
end;

procedure TBM954.GridPrint(xKind: integer);
var
  i, aIndex, aSummary, iRow, iSumRow : integer;
  xSummaryCheck : string;
begin
  {
  if Length(grdMain.Cells[0, 2]) = 0 then Exit;

  aPage := 0;
  stock1 := 0;
  stock2 := 0;
  stock3 := 0;
  stock4 := 0;
  stock5 := 0;
  stock6 := 0;
  stock7 := 0;
  stock8 := 0;
  stock9 := 0;
  smoney1 := 0;

  with grdDetail do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iSumRow := Round(iRow div 24) + 1;
    SetLength(StringArray, 14, iRow);
    SetLength(SummaryArray, 10, iSumRow);
    aSummary := 0;
    for i := 1 to iRow do begin
      xSummaryCheck := 'N';
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i+1];
      StringArray[1, aIndex] := Cells[1, i+1];
      StringArray[2, aIndex] := Cells[2, i+1];
      StringArray[3, aIndex] := Cells[4, i+1];
      StringArray[4, aIndex] := Cells[5, i+1];
      StringArray[5, aIndex] := Cells[6, i+1];
      StringArray[6, aIndex] := Cells[7, i+1];
      StringArray[7, aIndex] := Cells[8, i+1];
      StringArray[8, aIndex] := Cells[9, i+1];
      StringArray[9, aIndex] := Cells[10,i+1];
      StringArray[10,aIndex] := Cells[11,i+1];
      StringArray[11,aIndex] := Cells[12,i+1];
      StringArray[12,aIndex] := Cells[13,i+1];
      StringArray[13,aIndex] := Cells[14,i+1];

      stock1 := stock1 + Floats[5, i+1];
      stock2 := stock2 + Floats[6, i+1];
      stock3 := stock3 + Floats[7, i+1];
      stock4 := stock4 + Floats[8, i+1];
      smoney1 := smoney1 + Floats[9,i+1];
      stock5 := stock5 + Floats[10,i+1];
      stock6 := stock6 + Floats[11,i+1];
      stock7 := stock7 + Floats[12,i+1];
      stock8 := stock8 + Floats[13,i+1];
      stock9 := stock9 + Floats[14,i+1];
      if (i mod 24) = 0 then begin
        SummaryArray[0, aSummary] := stock1;
        SummaryArray[1, aSummary] := stock2;
        SummaryArray[2, aSummary] := stock3;
        SummaryArray[3, aSummary] := stock4;
        SummaryArray[4, aSummary] := smoney1;
        SummaryArray[5, aSummary] := stock5;
        SummaryArray[6, aSummary] := stock6;
        SummaryArray[7, aSummary] := stock7;
        SummaryArray[8, aSummary] := stock8;
        SummaryArray[9, aSummary] := stock9;
        Inc(aSummary);
        xSummaryCheck := 'Y';
      end;
    end;
    if xSummaryCheck = 'N' then begin
      SummaryArray[0, aSummary] := stock1;
      SummaryArray[1, aSummary] := stock2;
      SummaryArray[2, aSummary] := stock3;
      SummaryArray[3, aSummary] := stock4;
      SummaryArray[4, aSummary] := smoney1;
      SummaryArray[5, aSummary] := stock5;
      SummaryArray[6, aSummary] := stock6;
      SummaryArray[7, aSummary] := stock7;
      SummaryArray[8, aSummary] := stock8;
      SummaryArray[9, aSummary] := stock9;
    end;

    StringDS954.RangeEnd := reCount;
    StringDS954.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report954.ShowReport;
    end else if xKind = 2 then begin
      Report954.PrepareReport();
      Report954.Print;
    end;
    StringArray := Nil;
  end;
  }
  grdMain.SetFocus;
end;

procedure TBM954.Report954GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'title1') = 0 then Value := '매 입 처 별 재 고 시 세 현 황';
  if CompareText(VarName, 'kind1') = 0 then Value := '매입처명 : ' + grdMain.Cells[1, grdMain.Row];
  if CompareText(VarName, 'kind2') = 0 then Value := '재고수량 : ' + grdMain.Cells[3, grdMain.Row] + '   '
                                                   + '반품예정 : ' + grdMain.Cells[4, grdMain.Row] + '   '
                                                   + '납품예정 : ' + grdMain.Cells[5, grdMain.Row] + '   '
                                                   + '재고합계 : ' + grdMain.Cells[6, grdMain.Row] + '   '
                                                   + '재고금액 : ' + grdMain.Cells[7, grdMain.Row];
  if CompareText(VarName, 'branchname') = 0 then Value := MainForm.UserBranchName;
  if CompareText(VarName, 'printdate') = 0 then Value := HFormatDate(Now());

  if CompareText(VarName, 'head1') = 0 then Value := grdMain.Cells[5, 0];
  if CompareText(VarName, 'head2') = 0 then Value := grdMain.Cells[9, 0];
  if CompareText(VarName, 'head3') = 0 then Value := grdMain.Cells[10,0];
  if CompareText(VarName, 'head4') = 0 then Value := grdMain.Cells[11,0];
  if CompareText(VarName, 'head5') = 0 then Value := grdMain.Cells[12,0];
  if CompareText(VarName, 'head6') = 0 then Value := grdMain.Cells[13,0];

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS954.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[1][StringDS954.RecNo];
  if CompareText(VarName, 'pname') = 0 then Value := StringArray[2][StringDS954.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[3][StringDS954.RecNo];
  if CompareText(VarName, 'stock1') = 0 then Value := StringArray[4][StringDS954.RecNo];
  if CompareText(VarName, 'stock2') = 0 then Value := StringArray[5][StringDS954.RecNo];
  if CompareText(VarName, 'stock3') = 0 then Value := StringArray[6][StringDS954.RecNo];
  if CompareText(VarName, 'stock4') = 0 then Value := StringArray[7][StringDS954.RecNo];
  if CompareText(VarName, 'money1') = 0 then Value := StringArray[8][StringDS954.RecNo];
  if CompareText(VarName, 'stock5') = 0 then Value := StringArray[9][StringDS954.RecNo];
  if CompareText(VarName, 'stock6') = 0 then Value := StringArray[10][StringDS954.RecNo];
  if CompareText(VarName, 'stock7') = 0 then Value := StringArray[11][StringDS954.RecNo];
  if CompareText(VarName, 'stock8') = 0 then Value := StringArray[12][StringDS954.RecNo];
  if CompareText(VarName, 'stock9') = 0 then Value := StringArray[13][StringDS954.RecNo];

  if CompareText(VarName, 'sstock1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[0][aPage]));
  if CompareText(VarName, 'sstock2') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[1][aPage]));
  if CompareText(VarName, 'sstock3') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[2][aPage]));
  if CompareText(VarName, 'sstock4') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[3][aPage]));
  if CompareText(VarName, 'smoney1') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[4][aPage]));
  if CompareText(VarName, 'sstock5') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[5][aPage]));
  if CompareText(VarName, 'sstock6') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[6][aPage]));
  if CompareText(VarName, 'sstock7') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[7][aPage]));
  if CompareText(VarName, 'sstock8') = 0 then Value := Add_Comma(CurrToStr(SummaryArray[8][aPage]));
  if CompareText(VarName, 'sstock9') = 0 then begin
    Value := Add_Comma(CurrToStr(SummaryArray[9][aPage]));
    Inc(aPage);
  end;
end;

procedure TBM954.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
