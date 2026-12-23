unit uBM584_1;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass, LMDButtonControl, LMDCustomCheckBox, LMDCheckBox;

type
  TBM584_1 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label52: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    Label2: TLabel;
    cmbbxBranch: TComboBox;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Label1: TLabel;
    cmbbxKind1: TComboBox;
    cmbbxKind3: TComboBox;
    Kind2Panel: TLMDSimplePanel;
    chkbxAllSelect: TLMDCheckBox;
    chkbxPOSSelect: TLMDCheckBox;
    chkbxDv1Select: TLMDCheckBox;
    chkbxDv2Select: TLMDCheckBox;
    chkbxDv3Select: TLMDCheckBox;
    edtOnCate1Name: TEdit;
    edtOnCate1Code: TEdit;
    btnDetail: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure grdMainCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure cmbbxBranchChange(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure chkbxAllSelectChange(Sender: TObject);
    procedure chkbxPOSSelectChange(Sender: TObject);
    procedure chkbxDv1SelectChange(Sender: TObject);
    procedure chkbxDv2SelectChange(Sender: TObject);
    procedure chkbxDv3SelectChange(Sender: TObject);
    procedure btnDetailClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    PublicBranchIndex, PublicKind1Index, PublicKind3Index : integer;
    PublicOncate1Name, PublicOnKind, PublicOncate1Code : string;
    PublicFromDate, PublicToDate : TDateTime;
    PublicAllFlag, PublicPOSFlag, PublicDv1Flag, PublicDv2Flag, PublicDv3Flag : boolean;
  end;

var
  BM584_1: TBM584_1;
  SQLText, SQLText1, SQLText2, SQLText3, SQLText4 : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM584_2;

procedure TBM584_1.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [2..4, 6, 7] then Format.Format := '#,##0';
  if GridCol in [5, 8] then Format.Format := '#0.00';
end;

procedure TBM584_1.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1] then ExportCellAsString := True;
  if GridCol in [2..8] then ExportCellAsString := False;
end;

procedure TBM584_1.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM584_1.btnDetailClick(Sender: TObject);
begin
  if grdMain.Cells[1, 1] = '' then begin
    dtpFromDate.SetFocus;
    Exit;
  end;

  BM584_2 := TBM584_2.Create(Self);
  try
    BM584_2.PublicBranchIndex := cmbbxBranch.ItemIndex;
    BM584_2.PublicOnKind := grdMain.Cells[17, grdMain.Row];
    BM584_2.PublicOncate1Code := grdMain.Cells[18, grdMain.Row];
    BM584_2.PublicOncate2Code := grdMain.Cells[19, grdMain.Row];

    BM584_2.PublicFromDate := dtpFromDate.Date;
    BM584_2.PublicToDate := dtpToDate.Date;

    BM584_2.ShowModal;
  finally
    BM584_2.Free;
  end;
  grdMain.SetFocus;
end;

procedure TBM584_1.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '중분류별 매출분석현황');
  grdMain.SetFocus;
end;

procedure TBM584_1.btnFindClick(Sender: TObject);
var
  tmpBook_Or_Not, tmpCate1_Code, tmpCate2_Code : string;
  i, n, k, from_row, to_row, from_row1, to_row1, from_row2, to_row2 : integer;
  xFromDate1, xToDate1, xFromDate2, xToDate2 : string;
  KindSelect : string;
begin
  if (chkbxPosSelect.Checked = False) and (chkbxDv1Select.Checked = False) and
     (chkbxDv2Select.Checked = False) and (chkbxDv3Select.Checked = False) then begin
    chkbxAllSelect.Checked := True;
  end;
  if (chkbxAllSelect.Checked = True) or ((chkbxPosSelect.Checked = True) and (chkbxDv3Select.Checked = True)) then begin
    KindSelect := 'all';
  end else if (chkbxPosSelect.Checked = True) and (chkbxDv3Select.Checked = False) then begin
    KindSelect := 'pos';
  end else if (chkbxPosSelect.Checked = False) and (chkbxDv3Select.Checked = True) then begin
    KindSelect := 'online';
  end;

  xFromDate1 := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate1 := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);

  if (chkbxAllSelect.Checked = True) or (chkbxPosSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText1 := 'select g.book_or_not, '
              + '  decode(g.book_or_not,''1'',''도서'',''2'',''음반'',''3'',''문구'',''4'',''잡화'',''기타'') as book_kind_text, '
              + '  o.oncate1_code, o.oncate2_code, nvl(o.oncate2_name,''분류미지정'') as oncate2_name, '
              + '  nvl(sum(sd.price * sd.ea),0) as price_money, '
              + '  nvl(sum(sd.sale_money),0) as dc_money, '
              + '  nvl(sum(trunc(sd.price * sd.ea * sd.buy_rate * 0.01)),0) as buy_money '
              + 'from (select * from salede union all select * from tsalede) sd, onlinecategory2 o, goods g, branch bh '
              + 'where sd.branchcode = bh.branchcode '
              + '  and sd.sale_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
              + '  and g.book_or_not = ''' + PublicOnKind + ''' '
              + '  and g.oncate1_code = ''' + edtOnCate1Code.Text + ''' '
              + '  and sd.salediv_flag in (''1'',''2'') '
              + '  and sd.goodscode = g.goodscode(+) '
              + '  and g.book_or_not = o.oncate_kind(+) '
              + '  and g.oncate1_code = o.oncate1_code(+) '
              + '  and g.oncate2_code = o.oncate2_code(+) ';
    if KindSelect = 'all' then begin
      SQLText1 := SQLText1
              + '     and bh.biz_kind in (''0'',''1'') ';
    end else if KindSelect = 'pos' then begin
      SQLText1 := SQLText1
              + '     and bh.biz_kind = ''0'' ';
    end else if KindSelect = 'online' then begin
            SQLText1 := SQLText1
              + '     and bh.biz_kind = ''1'' ';
    end;
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText1 := SQLText1
              + '  and sd.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText1 := SQLText1
              + '  and sd.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText1 := SQLText1
              + '  and sd.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText1 := SQLText1
              + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    SQLText1 := SQLText1
              + 'group by g.book_or_not, o.oncate1_code, o.oncate2_code, o.oncate2_name ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText2 := 'select g.book_or_not, '
              + '  decode(g.book_or_not,''1'',''도서'',''2'',''음반'',''3'',''문구'',''4'',''잡화'',''기타'') as book_kind_text, '
              + '  o.oncate1_code, o.oncate2_code, nvl(o.oncate2_name,''분류미지정'') as oncate2_name, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.price*de.deli_ea,(-1)*de.price*de.deli_ea)),0) as price_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',de.offercost*de.deli_ea,(-1)*de.offercost*de.deli_ea)),0) as dc_money, '
              + '  nvl(sum(decode(d.state_flag,''2'',trunc(de.price*de.deli_ea*de.buyrate*0.01),(-1)*trunc(de.price*de.deli_ea*de.buyrate*0.01))),0) as buy_money '
              + 'from '
              + '  (select d.branchcode, d.deli_no, d.bizcode, d.state_flag, d.complete_date, b.biz_style as style_kind '
              + '   from delivery d, biz b '
              + '   where d.bizcode = b.bizcode) d, deliveryde de, onlinecategory2 o, goods g '
              + 'where d.branchcode = de.branchcode '
              + '  and d.deli_no = de.deli_no '
              + '  and d.state_flag in (''2'',''4'') '
              + '  and g.book_or_not = ''' + PublicOnKind + ''' '
              + '  and g.oncate1_code = ''' + edtOnCate1Code.Text + ''' '
              + '  and d.complete_date between ''' + xFromDate1 + ''' and ''' + xToDate1 + ''' '
              + '  and g.book_or_not = o.oncate_kind(+) '
              + '  and g.oncate1_code = o.oncate1_code(+) '
              + '  and g.oncate2_code = o.oncate2_code(+) ';
    if (MainForm.UserLevel3 <> 'N') then begin
      SQLText2 := SQLText2
              + '  and d.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    end else begin
      if cmbbxBranch.ItemIndex = 0 then begin
        if cmbbxKind3.ItemIndex <> 0 then begin
          SQLText2 := SQLText2
              + '  and d.branchcode like ''' + IntToStr(Integer(cmbbxKind3.Items.Objects[cmbbxKind3.ItemIndex])+1) + '%'' ';
        end;
      end else begin
        SQLText2 := SQLText2
              + '  and d.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' ';
      end;
    end;
    SQLText2 := SQLText2
              + '  and de.goodscode = g.goodscode(+) ';
    if cmbbxKind1.ItemIndex <> 0 then begin
      SQLText2 := SQLText2
              + '  and g.book_or_not = ''' + IntToStr(Integer(cmbbxKind1.Items.Objects[cmbbxKind1.ItemIndex])) + ''' ';
    end;
    if (chkbxAllSelect.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''0'',''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''0'',''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) and (chkbxDv2Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''0'',''1'') ';
    end else if (chkbxDv1Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''0'',''2'') ';
    end else if (chkbxDv2Select.Checked = True) and (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind in (''1'',''2'') ';
    end else if (chkbxDv1Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind = ''0'' ';
    end else if (chkbxDv2Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind = ''1'' ';
    end else if (chkbxDv3Select.Checked = True) then begin
      SQLText2 := SQLText2
              + '  and d.style_kind = ''2'' ';
    end;
    SQLText2 := SQLText2
              + 'group by g.book_or_not, o.oncate1_code, o.oncate2_code, o.oncate2_name ';
  end;

  if (chkbxAllSelect.Checked = True) or (chkbxDv3Select.Checked = True) then begin
    SQLText := 'select book_or_not, book_kind_text, oncate1_code, oncate2_code, oncate2_name, '
             + '  nvl(sum(price_money),0) as price_money, '
             + '  nvl(sum(dc_money),0) as dc_money, '
             + '  nvl(sum(buy_money),0) as buy_money '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) '
             + 'group by book_or_not, book_kind_text, oncate1_code, oncate2_code, oncate2_name '
             + 'order by book_or_not, book_kind_text, oncate1_code, oncate2_code, oncate2_name ';
  end else if (chkbxPosSelect.Checked = True) and
     (chkbxDv1Select.Checked = False) and (chkbxDv2Select.Checked = False) then begin
    SQLText := SQLText1 + 'order by book_or_not, book_kind_text, oncate1_code, oncate2_code, oncate2_name ';
  end else if (chkbxPosSelect.Checked = False) and
    ((chkbxDv1Select.Checked = True) or (chkbxDv2Select.Checked = True)) then begin
    SQLText := SQLText2 + 'order by book_or_not, book_kind_text, oncate1_code, oncate2_code, oncate2_name ';
  end else begin
    SQLText := 'select book_or_not, book_kind_text, oncate1_code, oncate2_code, oncate2_name, '
             + '  nvl(sum(price_money),0) as price_money, '
             + '  nvl(sum(dc_money),0) as dc_money, '
             + '  nvl(sum(buy_money),0) as buy_money '
             + 'from '
             + ' ( '
             + SQLText1
             + ' union All '
             + SQLText2
             + ' ) '
             + 'group by book_or_not, book_kind_text, oncate1_code, oncate2_code, oncate2_name '
             + 'order by book_or_not, book_kind_text, oncate1_code, oncate2_code, oncate2_name ';
  end;

  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := trim(fieldbyname('book_kind_text').asstring);
        Cells[1, i] := trim(fieldbyname('oncate2_name').asstring);
        Floats[2,i] := fieldbyname('price_money').AsCurrency;
        Floats[3,i] := 0;
        Floats[4,i] := fieldbyname('dc_money').AsCurrency;
        Floats[5,i] := 0;
        Floats[6,i] := fieldbyname('buy_money').AsCurrency;
        Floats[7,i] := 0;
        Floats[8,i] := 0;

        Cells[17,i] := fieldbyname('book_or_not').asstring;
        Cells[18,i] := fieldbyname('oncate1_code').asstring;
        Cells[19,i] := fieldbyname('oncate2_code').asstring;
        Next;
      end;

      for i := 1 to RowCount-2 do Floats[3, i] := Floats[2, i] - Floats[4, i];
      for i := 1 to RowCount-2 do Floats[7, i] := Floats[4, i] - Floats[6, i];
      EndUpdate;
    end else begin
      MessageBox(Handle, '검색된 자료가 없습니다!!', '확인', MB_OK+MB_ICONERROR);
      RowCount := 3;
      grdMain.Row := 1;
      grdMain.SetFocus;
      Screen.Cursor := crDefault;
    end;

    Cells[1, RowCount-1] := '합      계';
    for i := 2 to 7 do Floats[i, RowCount-1] := ColumnSum(i, 1, RowCount-2);
    FloatingFooter.Invalidate;

    for i := 1 to RowCount-1 do begin
      if Floats[4, i] = 0 then begin
        Cells[5, i] := '0'
      end else begin
        Cells[5, i] := FormatFloat('#,##0.00',((Floats[4, i] / Floats[4, RowCount-1]) * 100));
      end;
    end;
    for i := 1 to RowCount-1 do begin
      if (Floats[4, i] = 0) or (Floats[6, i] = 0) then begin
        Cells[8, i] := '0';
      end else begin
        Cells[8, i] := FormatFloat('#,##0.00',100 - ((Floats[6, i] / Floats[4, i]) * 100));
      end;
    end;
  end;

  grdMain.Row := 1;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM584_1.chkbxAllSelectChange(Sender: TObject);
begin
  if chkbxAllSelect.Checked = True then begin
    chkbxAllSelect.Font.Color := clYellow;
    chkbxPosSelect.Checked := False;
    chkbxDv1Select.Checked := False;
    chkbxDv2Select.Checked := False;
    chkbxDv3Select.Checked := False;
  end else begin
    chkbxAllSelect.Font.Color := clWhite;
    if (chkbxPosSelect.Checked = False) and (chkbxDv1Select.Checked = False) and
       (chkbxDv2Select.Checked = False) and (chkbxDv3Select.Checked = False) then begin
      chkbxAllSelect.Checked := True;
      chkbxAllSelect.Font.Color := clYellow;
    end;
  end;
end;

procedure TBM584_1.chkbxDv1SelectChange(Sender: TObject);
begin
  if chkbxDv1Select.Checked = True then begin
    chkbxDv1Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv1Select.Font.Color := clWhite;
  end;
end;

procedure TBM584_1.chkbxDv2SelectChange(Sender: TObject);
begin
  if chkbxDv2Select.Checked = True then begin
    chkbxDv2Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv2Select.Font.Color := clWhite;
  end;
end;

procedure TBM584_1.chkbxDv3SelectChange(Sender: TObject);
begin
  if chkbxDv3Select.Checked = True then begin
    chkbxDv3Select.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxDv3Select.Font.Color := clWhite;
  end;
end;

procedure TBM584_1.chkbxPOSSelectChange(Sender: TObject);
begin
  if chkbxPosSelect.Checked = True then begin
    chkbxPosSelect.Font.Color := clYellow;
    chkbxAllSelect.Checked := False;
  end else begin
    chkbxPosSelect.Font.Color := clWhite;
  end;
end;

procedure TBM584_1.cmbbxBranchChange(Sender: TObject);
begin
  case StrToInt(Copy(IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])),1,1)) of
    2 : cmbbxKind3.ItemIndex := 1;
    3 : cmbbxKind3.ItemIndex := 2;
    4 : cmbbxKind3.ItemIndex := 3;
  else
        cmbbxKind3.ItemIndex := 0;
  end;
end;

procedure TBM584_1.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM584_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM584_1.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(9, 19);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
  end;
  cmbbxBranch.ItemIndex := nIndex;

  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind1.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind1.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind1.ItemIndex := nIndex;
  end;

  SQLText := 'select * from branch_branch order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxKind3.Clear;
    for i := 1 to RecordCount do begin
      cmbbxKind3.Items.AddObject(FieldByName('KindName').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    cmbbxKind3.ItemIndex := nIndex;
  end;

  if (MainForm.UserLevel3 <> 'N') then begin
    cmbbxKind3.Visible := False;
    cmbbxKind3.Enabled := False;
  end else begin
    cmbbxKind3.Visible := True;
    cmbbxKind3.Enabled := True;
  end;
end;

procedure TBM584_1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM584_1.FormShow(Sender: TObject);
begin
  cmbbxBranch.ItemIndex := PublicBranchIndex;
  cmbbxKind1.ItemIndex := PublicKind1Index;
  cmbbxKind3.ItemIndex := PublicKind3Index;

  dtpFromDate.Date := PublicFromDate;
  dtpToDate.Date := PublicToDate;

  edtOnCate1Name.Text := PublicOncate1Name;
  edtOnCate1Code.Text := PublicOncate1Code;

  chkbxAllSelect.Checked := PublicAllFlag;
  chkbxPosSelect.Checked := PublicPOSFlag;
  chkbxDv1Select.Checked := PublicDv1Flag;
  chkbxDv2Select.Checked := PublicDv2Flag;
  chkbxDv3Select.Checked := PublicDv3Flag;

  btnFind.OnClick(Self);
end;

procedure TBM584_1.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..8] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM584_1.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(19, 19);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(19, 19);
  end;
end;

procedure TBM584_1.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2..4, 6, 7]) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol in [5, 8]) then HAlign := taCenter;
  if (ARow = grdMain.RowCount-1) and (ACol = 1) then HAlign := taCenter;
end;

procedure TBM584_1.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
       0 : AStyle := ssAlphabetic;
    1..8 : AStyle := ssAlphaNumeric;
  end;
end;

end.
