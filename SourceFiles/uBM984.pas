unit uBM984;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel;

type
  TBM984 = class(TForm)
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
    combxOncate3: TComboBox;
    Label8: TLabel;
    chkbxOneBizCheck: TCheckBox;
    cmbbxBranch: TComboBox;
    btnExcel: TLMDButton;
    Label2: TLabel;
    SaveDialog1: TSaveDialog;
    AdvGridExcelIO1: TAdvGridExcelIO;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure combxOncate1Change(Sender: TObject);
    procedure combxOncate2Change(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure rbKind2Click(Sender: TObject);
    procedure rbKind3Click(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure btnExcelClick(Sender: TObject);
  private
    { Private declarations }
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure OncateChange(xKind: String);
  public
    { Public declarations }
  end;

var
  BM984: TBM984;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM984.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM984.btnExcelClick(Sender: TObject);
begin
  if SaveDialog1.Execute then AdvGridExcelIO1.XLSExport(SaveDialog1.FileName);
  grdMain.SetFocus;
end;

procedure TBM984.btnFindClick(Sender: TObject);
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
  {
  if cmbbxBranchKind.ItemIndex = 0 then begin
    SQLText := 'select g.name as goodsname, g.goodscode, p.name as pubname, b.bizcode, b.name as bizname, '
             + '  g.writer, o.order_date, o.fax_date, '
             + '  nvl(sum(ea201),0) as ea201, nvl(sum(ea202),0) as ea202, nvl(sum(ea203),0) as ea203, '
             + '  nvl(sum(ea206),0) as ea206, nvl(sum(ea208),0) as ea208, nvl(sum(ea210),0) as ea210, '
             + '  nvl(sum(ea201+ea202+ea203+ea206+ea208+ea210),0) as ea_sum '
             + 'from (select branchcode, bizcode, goodscode, order_date, fax_date, '
             + '        goods_ea as ea201, 0 as ea202, 0 as ea203, 0 as ea206, 0 as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''4'' '
             + '        and branchcode = ''201'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if chkbxOneBizCheck.Checked then begin
      SQLText := SQLText
             + '        and order_branchcode <> ''201'' ';
    end;
    SQLText := SQLText
             + '     union all '
             + '      select branchcode, bizcode, goodscode, order_date, fax_date, '
             + '        0 as ea201, goods_ea as ea202, 0 as ea203, 0 as ea206, 0 as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''4'' '
             + '        and branchcode = ''202'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if chkbxOneBizCheck.Checked then begin
      SQLText := SQLText
             + '        and order_branchcode <> ''202'' ';
    end;
    SQLText := SQLText
             + '     union all '
             + '      select branchcode, bizcode, goodscode, order_date, fax_date, '
             + '        0 as ea201, 0 as ea202, 0 as ea203, goods_ea as ea206, 0 as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''4'' '
             + '        and branchcode = ''206'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if chkbxOneBizCheck.Checked then begin
      SQLText := SQLText
             + '        and order_branchcode <> ''206'' ';
    end;
    SQLText := SQLText
             + '     union all '
             + '      select branchcode, bizcode, goodscode, order_date, fax_date, '
             + '        0 as ea201, 0 as ea202, 0 as ea203, 0 as ea206, goods_ea as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''4'' '
             + '        and branchcode = ''208'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if chkbxOneBizCheck.Checked then begin
      SQLText := SQLText
             + '        and order_branchcode <> ''208'' ';
    end;
    SQLText := SQLText
             + '     ) o, goods g, pub p, biz b '
             + 'where g.pubcode = p.pubcode '
             + '  and o.goodscode = g.goodscode '
             + '  and o.bizcode = b.bizcode '
             + '  and g.book_or_not = ''' + xKind + ''' '
             + '  and g.oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' ';
    if combxOncate2.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '  and g.oncate2_code = ' + IntToStr(Integer(combxOncate2.Items.Objects[combxOncate2.ItemIndex])) + ' ';
      if combxOncate3.ItemIndex <> 0 then begin
        SQLText := SQLText
             + '  and g.oncate3_code = ' + IntToStr(Integer(combxOncate3.Items.Objects[combxOncate3.ItemIndex])) + ' ';
      end;
    end;
  end else begin
    SQLText := 'select g.name as goodsname, g.goodscode, p.name as pubname, b.bizcode, b.name as bizname, '
             + '  g.writer, o.order_date, o.fax_date, '
             + '  nvl(sum(ea201),0) as ea201, nvl(sum(ea202),0) as ea202, nvl(sum(ea203),0) as ea203, '
             + '  nvl(sum(ea206),0) as ea206, nvl(sum(ea208),0) as ea208, nvl(sum(ea210),0) as ea210, '
             + '  nvl(sum(ea201+ea202+ea203+ea206+ea208+ea210),0) as ea_sum '
             + 'from (select branchcode, bizcode, goodscode, order_date, fax_date, '
             + '        0 as ea201, goods_ea as ea202, 0 as ea203, 0 as ea206, 0 as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''4'' '
             + '        and branchcode = ''205'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if chkbxOneBizCheck.Checked then begin
      SQLText := SQLText
             + '        and order_branchcode <> ''205'' ';
    end;
    SQLText := SQLText
             + '     union all '
             + '      select branchcode, bizcode, goodscode, order_date, fax_date, '
             + '        0 as ea201, 0 as ea202, goods_ea as ea203, 0 as ea206, 0 as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''4'' '
             + '        and branchcode = ''203'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if chkbxOneBizCheck.Checked then begin
      SQLText := SQLText
             + '        and order_branchcode <> ''203'' ';
    end;
    SQLText := SQLText
             + '     union all '
             + '      select branchcode, bizcode, goodscode, order_date, fax_date, '
             + '        0 as ea201, 0 as ea202, 0 as ea203, goods_ea as ea206, 0 as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''4'' '
             + '        and branchcode = ''207'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if chkbxOneBizCheck.Checked then begin
      SQLText := SQLText
             + '        and order_branchcode <> ''207'' ';
    end;
    SQLText := SQLText
             + '     union all '
             + '      select branchcode, bizcode, goodscode, order_date, fax_date, '
             + '        0 as ea201, 0 as ea202, 0 as ea203, 0 as ea206, goods_ea as ea208, 0 as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''4'' '
             + '        and branchcode = ''209'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if chkbxOneBizCheck.Checked then begin
      SQLText := SQLText
             + '        and order_branchcode <> ''209'' ';
    end;
    SQLText := SQLText
             + '     union all '
             + '      select branchcode, bizcode, goodscode, order_date, fax_date, '
             + '        0 as ea201, 0 as ea202, 0 as ea203, 0 as ea206, 0 as ea208, goods_ea as ea210 '
             + '      from orders '
             + '      where orderstate_flag = ''4'' '
             + '        and branchcode = ''210'' '
             + '        and order_date between ''' + xFromDate + ''' and ''' + xToDate + ''' ';
    if chkbxOneBizCheck.Checked then begin
      SQLText := SQLText
             + '        and order_branchcode <> ''210'' ';
    end;
    SQLText := SQLText
             + '     ) o, goods g, pub p, biz b '
             + 'where g.pubcode = p.pubcode '
             + '  and o.goodscode = g.goodscode '
             + '  and o.bizcode = b.bizcode '
             + '  and g.book_or_not = ''' + xKind + ''' '
             + '  and g.oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' ';
    if combxOncate2.ItemIndex <> 0 then begin
      SQLText := SQLText
             + '  and g.oncate2_code = ' + IntToStr(Integer(combxOncate2.Items.Objects[combxOncate2.ItemIndex])) + ' ';
      if combxOncate3.ItemIndex <> 0 then begin
        SQLText := SQLText
             + '  and g.oncate3_code = ' + IntToStr(Integer(combxOncate3.Items.Objects[combxOncate3.ItemIndex])) + ' ';
      end;
    end;
  end;
  SQLText := SQLText
             + 'group by g.name, g.goodscode, p.name, b.bizcode, b.name, g.writer, o.order_date, o.fax_date '
             + 'order by bizname, goodsname, pubname, order_date, fax_date ';
  }
  try
    with dm1.OraQuery7, grdMain do begin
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
        Cells[0,  i] := IntToStr(i);
        Cells[1,  i] := FieldByName('bizname').AsString;
        Cells[2,  i] := Copy(FieldByName('order_date').AsString,1,4) + '-'
                      + Copy(FieldByName('order_date').AsString,5,2) + '-'
                      + Copy(FieldByName('order_date').AsString,7,2);
        Cells[3,  i] := Copy(FieldByName('fax_date').AsString,1,4) + '-'
                      + Copy(FieldByName('fax_date').AsString,5,2) + '-'
                      + Copy(FieldByName('fax_date').AsString,7,2);
        Cells[4,  i] := FieldByName('goodsname').AsString;
        Cells[5,  i] := FieldByName('pubname').AsString;
        Cells[6,  i] := FieldByName('writer').AsString;
        Floats[7, i] := FieldByName('ea201').Ascurrency;
        Floats[8, i] := FieldByName('ea202').Ascurrency;
        Floats[9, i] := FieldByName('ea203').Ascurrency;
        Floats[10,i] := FieldByName('ea206').Ascurrency;
        Floats[11,i] := FieldByName('ea208').Ascurrency;
        Floats[12,i] := FieldByName('ea210').Ascurrency;
        Floats[13,i] := FieldByName('ea_sum').Ascurrency;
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

procedure TBM984.combxOncate1Change(Sender: TObject);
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

procedure TBM984.combxOncate2Change(Sender: TObject);
var
  i : integer;
  xKind : string;
begin
  if rbKind2.Checked then xKind := '0';
  if rbKind3.Checked then xKind := '1';

  SQLText := 'select * from onlinecategory3 '
           + 'where book_or_not = ''' + xKind + ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' '
           + '  and oncate2_code = ' + IntToStr(Integer(combxOncate2.Items.Objects[combxOncate2.ItemIndex])) + ' '
           + 'order by oncate3_code';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    combxOncate3.Clear;
    combxOncate3.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      combxOncate3.Items.AddObject(FieldByName('oncate3_name').AsString, TObject(FieldByName('oncate3_code').asInteger));
      Next;
    end;
    combxOncate3.ItemIndex := 0;
  end;
end;

procedure TBM984.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM984.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM984.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(14, 20);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
end;

procedure TBM984.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM984.FormShow(Sender: TObject);
var
  xKind : string;
begin
  chkbxOneBizCheck.Checked := False;
  rbKind2.Checked := True;
  rbKind3.Checked := False;

  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  if rbKind2.Checked then xKind := '0';
  if rbKind3.Checked then xKind := '1';

  OncateChange(xKind);

  dtpFromDate.SetFocus;
end;

procedure TBM984.grdMainClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMain do begin
    if ACol in [1..5] then begin
      UnHideColumns(14, 20);
      SortSettings.Column := ACol;
      QSort;
      grdMain.HideColumns(14, 20);
      AutoNumberCol(0);
      Row := 1;
      SetFocus;
    end;
  end;
end;

procedure TBM984.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 3]) then HAlign := taCenter;
  if (ARow > 0) and (Acol in [7..13]) then HAlign := taRightJustify;
end;

procedure TBM984.OncateChange(xKind: String);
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
  //--OnCate3
  SQLText := 'select * from onlinecategory3 '
           + 'where book_or_not = ''' + xKind + ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' '
           + '  and oncate2_code = ' + IntToStr(Integer(combxOncate2.Items.Objects[combxOncate2.ItemIndex])) + ' '
           + 'order by oncate3_code';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    combxOncate3.Clear;
    combxOncate3.Items.AddObject('전체', TObject(0));
    for i := 1 to RecordCount do begin
      combxOncate3.Items.AddObject(FieldByName('oncate3_name').AsString, TObject(FieldByName('oncate3_code').asInteger));
      Next;
    end;
    combxOncate3.ItemIndex := 0;
  end;
end;

procedure TBM984.rbKind2Click(Sender: TObject);
var
  xKind : string;
begin
  xKind := '0';
  if rbKind2.Checked then OncateChange(xKind);
end;

procedure TBM984.rbKind3Click(Sender: TObject);
var
  xKind : string;
begin
  xKind := '1';
  if rbKind3.Checked then OncateChange(xKind);
end;

procedure TBM984.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
