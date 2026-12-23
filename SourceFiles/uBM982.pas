unit uBM982;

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
  TBM982 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    Label26: TLabel;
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
    Label2: TLabel;
    LMDStatusBar1: TLMDStatusBar;
    btnExcel: TLMDButton;
    btnPreview: TLMDButton;
    btnPrint: TLMDButton;
    SaveDialog1: TSaveDialog;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Report982: TfrxReport;
    StringDS982: TfrxUserDataSet;
    cmbbxBranchKind: TComboBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure btnExcelClick(Sender: TObject);
    procedure Report982GetValue(const VarName: string; var Value: Variant);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
  private
    { Private declarations }
    StringArray : array of array of string;
    procedure GridPrint(xKind : integer);
  public
    { Public declarations }
  end;

var
  BM982: TBM982;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM982.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM982.btnExcelClick(Sender: TObject);
begin
  if SaveDialog1.Execute then AdvGridExcelIO1.XLSExport(SaveDialog1.FileName);
  grdMain.SetFocus;
end;

procedure TBM982.btnFindClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate : string;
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

  if cmbbxBranchKind.ItemIndex = 0 then begin
    SQLText := 'select g.name as goodsname, g.goodscode, p.name as pubname, b.name as bizname, g.price, '
             + '  nvl(sum(ea201),0) as ea201, nvl(sum(ea202),0) as ea202, nvl(sum(ea203),0) as ea203, '
             + '  nvl(sum(ea206),0) as ea206, nvl(sum(ea208),0) as ea208, nvl(sum(ea210),0) as ea210, '
             + '  nvl(sum(ea201+ea202+ea203+ea206+ea208+ea210),0) as ea_sum '
             + 'from (select branchcode, bizcode, goodscode, '
             + '        goods_ea as ea201, 0 as ea202, 0 as ea203, 0 as ea206, 0 as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''1'' '
             + '        and branchcode = ''201'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select branchcode, bizcode, goodscode, '
             + '        0 as ea201, goods_ea as ea202, 0 as ea203, 0 as ea206, 0 as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''1'' '
             + '        and branchcode = ''202'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select branchcode, bizcode, goodscode, '
             + '        0 as ea201, 0 as ea202, 0 as ea203, goods_ea as ea206, 0 as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''1'' '
             + '        and branchcode = ''206'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select branchcode, bizcode, goodscode, '
             + '        0 as ea201, 0 as ea202, 0 as ea203, 0 as ea206, goods_ea as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''1'' '
             + '        and branchcode = ''208'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     ) o, goods g, pub p, biz b '
             + 'where g.pubcode = p.pubcode '
             + '  and o.goodscode = g.goodscode '
             + '  and o.bizcode = b.bizcode '
             + 'group by g.name, g.goodscode, p.name, b.name, g.price '
             + 'order by goodsname, pubname ';
  end else begin
    SQLText := 'select g.name as goodsname, g.goodscode, p.name as pubname, b.name as bizname, g.price, '
             + '  nvl(sum(ea201),0) as ea201, nvl(sum(ea202),0) as ea202, nvl(sum(ea203),0) as ea203, '
             + '  nvl(sum(ea206),0) as ea206, nvl(sum(ea208),0) as ea208, nvl(sum(ea210),0) as ea210, '
             + '  nvl(sum(ea201+ea202+ea203+ea206+ea208+ea210),0) as ea_sum '
             + 'from (select branchcode, bizcode, goodscode, '
             + '        0 as ea201, goods_ea as ea202, 0 as ea203, 0 as ea206, 0 as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''1'' '
             + '        and branchcode = ''205'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select branchcode, bizcode, goodscode, '
             + '        0 as ea201, 0 as ea202, goods_ea as ea203, 0 as ea206, 0 as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''1'' '
             + '        and branchcode = ''203'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select branchcode, bizcode, goodscode, '
             + '        0 as ea201, 0 as ea202, 0 as ea203, goods_ea as ea206, 0 as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''1'' '
             + '        and branchcode = ''207'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select branchcode, bizcode, goodscode, '
             + '        0 as ea201, 0 as ea202, 0 as ea203, 0 as ea206, goods_ea as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''1'' '
             + '        and branchcode = ''209'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     union all '
             + '      select branchcode, bizcode, goodscode, '
             + '        0 as ea201, 0 as ea202, 0 as ea203, 0 as ea206, 0 as ea208, goods_ea as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''1'' '
             + '        and branchcode = ''210'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     ) o, goods g, pub p, biz b '
             + 'where g.pubcode = p.pubcode '
             + '  and o.goodscode = g.goodscode '
             + '  and o.bizcode = b.bizcode '
             + 'group by g.name, g.goodscode, p.name, b.name, g.price '
             + 'order by goodsname, pubname ';
  end;
  try
    with dm1.OraQuery5, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        RowCount := RecordCount+1;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0,  i] := inttostr(i);
          Cells[1,  i] := FieldByName('goodsname').AsString;
          Cells[2,  i] := FieldByName('pubname').AsString;
          Floats[3, i] := FieldByName('price').AsCurrency;
          Cells[4,  i] := FieldByName('bizname').AsString;
          Floats[5, i] := FieldByName('ea201').AsCurrency;
          Floats[6, i] := FieldByName('ea202').AsCurrency;
          Floats[7, i] := FieldByName('ea203').AsCurrency;
          Floats[8, i] := FieldByName('ea206').AsCurrency;
          Floats[9, i] := FieldByName('ea208').AsCurrency;
          Floats[10,i] := FieldByName('ea210').AsCurrency;
          Floats[11,i] := FieldByName('ea_sum').AsCurrency;

          Cells[15, i] := FieldByName('goodscode').AsString;
          Next;
        end;
        EndUpdate;
      end else begin
        Application.MessageBox('조회 데이터가 없습니다.', '확인', MB_OK);
        Rowcount := 2;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    grdMain.Row := 1;
    grdMain.SetFocus;
  end;
end;

procedure TBM982.btnPreviewClick(Sender: TObject);
begin
  GridPrint(1);
end;

procedure TBM982.btnPrintClick(Sender: TObject);
begin
  GridPrint(2);
end;

procedure TBM982.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM982.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM982.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(12, 16);
end;

procedure TBM982.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM982.FormShow(Sender: TObject);
begin
  cmbbxBranchKind.ItemIndex := 0;
  dtpFromDate.Date := Now()-7;
  dtpToDate.Date := Now();

  dtpFromDate.SetFocus;
end;

procedure TBM982.grdMainClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMain do begin
    if ACol in [1, 2, 4] then begin
      UnHideColumns(12, 16);
      SortSettings.Column := ACol;
      QSort;
      grdMain.HideColumns(12, 16);
      AutoNumberCol(0);
      Row := 1;
      SetFocus;
    end;
  end;
end;

procedure TBM982.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0)then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3, 5..11]) then HAlign := taRightJustify;
end;

procedure TBM982.GridPrint(xKind: integer);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 8, iRow);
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
    end;

    StringDS982.RangeEnd := reCount;
    StringDS982.RangeEndCount := iRow;
    if xKind = 1 then begin
      Report982.ShowReport;
    end else if xKind = 2 then begin
      Report982.PrepareReport();
      Report982.Print;
    end;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM982.Report982GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'kind1') = 0 then Value := '';
  if CompareText(VarName, 'kind2') = 0 then Value := '주문일자 : ' + HFormatDate(dtpFromDate.Date) + ' ~ ' + HFormatDate(dtpToDate.Date);
  if CompareText(VarName, 'branchname') = 0 then Value := MainForm.UserBranchName;
  if CompareText(VarName, 'printdate') = 0 then Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS982.RecNo];
  if CompareText(VarName, 'gname') = 0 then Value := StringArray[1][StringDS982.RecNo];
  if CompareText(VarName, 'pname') = 0 then Value := StringArray[2][StringDS982.RecNo];
  if CompareText(VarName, 'writer') = 0 then Value := StringArray[3][StringDS982.RecNo];
  if CompareText(VarName, 'price') = 0 then Value := StringArray[4][StringDS982.RecNo];
  if CompareText(VarName, 'bname') = 0 then Value := StringArray[5][StringDS982.RecNo];
  if CompareText(VarName, 'quty') = 0 then Value := StringArray[6][StringDS982.RecNo];
  if CompareText(VarName, 'send') = 0 then Value := StringArray[7][StringDS982.RecNo];
end;

end.
