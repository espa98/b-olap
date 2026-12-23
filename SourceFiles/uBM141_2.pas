unit uBM141_2;

interface

uses
  tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel;

type
  TBM141_2 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    Label26: TLabel;
    DetailPanel: TPanel;
    Label1: TLabel;
    Label6: TLabel;
    edtLocateCode: TEdit;
    edtGoodsName: TEdit;
    grdDetail: TAdvStringGrid;
    edtPubName: TEdit;
    StatusBar1: TStatusBar;
    ChangePanel: TLMDSimplePanel;
    Label9: TLabel;
    lblManageLabel: TLabel;
    Label15: TLabel;
    Panel1: TPanel;
    btnChange: TButton;
    btnCancel: TButton;
    grdCode1: TAdvStringGrid;
    Label3: TLabel;
    edtBranchCode: TEdit;
    btnFind: TButton;
    btnClear: TButton;
    chkbxGoods: TCheckBox;
    Label4: TLabel;
    chkbxPub: TCheckBox;
    Label7: TLabel;
    Panel2: TPanel;
    chkbxOncate: TCheckBox;
    cmbbxOncate1: TComboBox;
    cmbbxOncate2: TComboBox;
    Panel3: TPanel;
    chkbxDate: TCheckBox;
    dtpDateStart: TDateTimePicker;
    dtpDateEnd: TDateTimePicker;
    PopupMenu1: TPopupMenu;
    mnuSelectTrue: TMenuItem;
    mnuSelectFalse: TMenuItem;
    N1: TMenuItem;
    mnuDetailView: TMenuItem;
    Label8: TLabel;
    Panel4: TPanel;
    Label2: TLabel;
    btnClose: TLMDButton;
    btnChangeCall: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure grdDetailClickSort(Sender: TObject; ACol: Integer);
    procedure grdDetailGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure btnCloseClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnChangeCallClick(Sender: TObject);
    procedure btnChangeClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure chkbxOncateClick(Sender: TObject);
    procedure chkbxDateClick(Sender: TObject);
    procedure grdDetailGetColumnFilter(Sender: TObject; Column: Integer;
      Filter: TStrings);
    procedure Label4Click(Sender: TObject);
    procedure Label7Click(Sender: TObject);
    procedure cmbbxOncate1Change(Sender: TObject);
    procedure mnuSelectTrueClick(Sender: TObject);
    procedure mnuSelectFalseClick(Sender: TObject);
    procedure grdDetailCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
  public
    { Public declarations }
    nKind : integer;
    procedure InitDataFetch(BranchCode, LocateCode: string);
  end;

var
  BM141_2: TBM141_2;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit, GUnit_3, uDataUnit;

procedure TBM141_2.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4] then Format.Format := '#,##0';
end;

procedure TBM141_2.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3,5..8] then ExportCellAsString := True;
  if GridCol in [4] then ExportCellAsString := False;
end;

procedure TBM141_2.btnCancelClick(Sender: TObject);
begin
  ChangePanel.Visible := False;
end;

procedure TBM141_2.btnChangeCallClick(Sender: TObject);
var
  i : integer;
begin
  if grdDetail.Cells[1, 1] = '' then Exit;

  ChangePanel.Visible := True;
  GridClear(grdCode1);
  try
    SQLText := 'select branchcode, locate_code, stand_info '
             + 'from locate_base '
             + 'where branchcode = ''' + edtbranchCode.Text + ''' '
             + 'order by branchcode, locate_code ';
    with dm1.OraQuery4, grdCode1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        RowCount := RecordCount+1;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := FieldByName('locate_code').AsString;
          Cells[1, i] := FieldByName('stand_info').AsString;
          //--Cells[2, i] := FieldByName('locate_remark').AsString;
          Next;
        end;
        EndUpdate;
        Row := 1;
      end else begin
        RowCount := 2;
      end;
    end;
  finally

  end;
  grdCode1.SetFocus;
end;

procedure TBM141_2.btnChangeClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  dm1.OraSession1.StartTransaction;
  try
    with grdDetail do begin
      for i := 1 to RowCount-1 do begin
        GetCheckBoxState(9, i, Allow);
        if Allow then begin
          BeginUpdate;
          Cells[7, i] := grdCode1.Cells[1, grdCode1.Row];
          SetCheckBoxState(9, i, False);
          Cells[12, i] := grdCode1.Cells[0, grdCode1.Row];
          EndUpdate;

          SQLText := 'select * from locate_goods '
                   + 'where goodscode = ''' + Cells[11, i] + ''' '
                   + '  and branchcode = ''' + edtBranchCode.Text + ''' ';
          with dm1.OraQuery6 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount = 0 then begin
              SQLText := 'insert into locate_goods (GoodsCode, BranchCode, Locate1_Code) '
                       + 'values ('
                       + ' ''' + Cells[11, i] + ''', '
                       + ' ''' + edtBranchCode.Text + ''', '
                       + ' ''' + Cells[12, i] + ''') ';
            end else begin
              SQLText := 'update locate_goods set '
                       + ' Locate1_Code = ''' + Cells[12, i] + ''' '
                       + 'where GoodsCode = ''' + Cells[11, i] + ''' '
                       + '  and BranchCode = ''' + edtBranchCode.Text + ''' ';
            end;
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('위치분류를 변경하였습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('위치분류 변경에 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
  btnCancel.OnClick(Self);
end;

procedure TBM141_2.btnClearClick(Sender: TObject);
begin
  ChangePanel.Visible := False;
  edtGoodsName.Clear;
  edtPubName.Clear;
  chkbxOncate.Checked := False;
  cmbbxOncate1.ItemIndex := -1;
  cmbbxOncate1.Enabled := False;
  cmbbxOncate2.ItemIndex := -1;
  cmbbxOncate2.Enabled := False;
  chkbxDate.Checked := False;
  dtpDateStart.Date := Now();
  dtpDateStart.Enabled := False;
  dtpDateEnd.Date := Now();
  dtpDateEnd.Enabled := False;
  GridClear(grdDetail);
  grdDetail.RowCount := 2;
end;

procedure TBM141_2.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM141_2.btnExcelClick(Sender: TObject);
begin
  if grdDetail.Cells[1, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail, AdvGridExcelIO1);
  grdDetail.SetFocus;
end;

procedure TBM141_2.btnFindClick(Sender: TObject);
var
  i, n : integer;
  CodeFlag : TCodeFlag;
  xOncate1Code, FOncate2Code, TOncate2Code : string;
  FromDate, ToDate : string;
  GoodsNameText : string;
begin
  Screen.Cursor := crSQLWait;
  edtGoodsName.Text := TrimMASK(edtGoodsName.Text);
  edtPubName.Text := TrimMASK(edtPubName.Text);

  if Length(edtGoodsName.Text) = 0 then chkbxGoods.Checked := False;
  if Length(edtPubName.Text) = 0 then chkbxPub.Checked := False;

  if (Length(edtGoodsName.Text) = 0) and (Length(edtPubName.Text) = 0) and
    not (chkbxOncate.Checked) and not (chkbxDate.Checked) then begin
    Application.MessageBox('검색 조건을 입력하세요!', '확인', MB_OK);
    Exit;
  end;

  try
    SQLText := 'select g.goodscode, g.name as goodsname, p.name as pubname, g.writer, g.reg_date, g.pub_date, '
             + '  g.price, o1.oncate1_name, o2.oncate2_name, nvl(lg.locate1_code, '''') as locate_code, '
             + '  nvl(lg.stand_info, '''') as locate_name, g.oncate1_code, g.oncate2_code, g.pub_date '
             + 'from goods g, pub p, onlinecategory1 o1, onlinecategory2 o2, '
             + ' (select lg.locate1_code, lb.stand_info, lg.goodscode '
             + '  from locate_base lb, locate_goods lg '
             + '  where lb.branchcode = lg.branchcode '
             + '    and lb.locate_code = lg.locate1_code '
             + '    and lg.branchcode = ''' + edtBranchCode.Text + ''') lg '
             + 'where g.pubcode = p.pubcode '
             + '  and g.book_or_not = ''1'' '
             + '  and g.book_or_not = o1.oncate_kind '
             + '  and g.oncate1_code = o1.oncate1_code '
             + '  and g.book_or_not = o2.oncate_kind '
             + '  and g.oncate1_code = o2.oncate1_code '
             + '  and g.oncate2_code = o2.oncate2_code '
             + '  and g.goodscode = lg.goodscode(+) ';
    if Length(edtGoodsName.Text) <> 0 then begin
      GoodsNameText := Code_Divergence(edtGoodsName.Text, CodeFlag);
      if CodeFlag = cd_ERROR then begin
        Application.MessageBox('도서명(코드)를 정확히 입력하세요!', '확인', MB_OK);
        Exit;
      end;
      case CodeFlag of
        cd_OLD, cd_INBOOK, cd_INGOODS :
          SQLText := SQLText + '  and g.goodscode = ''' + GoodsNameText + ''' ';
        cd_Name :
          if chkbxGoods.Checked then begin
            SQLText := SQLText + '  and g.name like ''%' + edtGoodsName.Text + '%'' ';
          end else begin
            SQLText := SQLText + '  and g.name like ''' + edtGoodsName.Text + '%'' '
          end;
        cd_EAN8, cd_UPCA, cd_EAN13G, cd_EAN13B, cd_ISBN :
          SQLText := SQLText + '  and g.barcode = ''' + GoodsNameText + ''' ';
        cd_MBOOKS :
          SQLText := SQLText + '  and g.barcode = ''' + GoodsNameText + ''' ';
      end;
    end;
    if Length(edtPubName.Text) <> 0 then begin
      if chkbxPub.Checked then begin
        SQLText := SQLText + '  and p.name like ''%' + edtPubName.Text + '%'' ';
      end else begin
        SQLText := SQLText + '  and p.name like ''' + edtPubName.Text + '%'' ';
      end;
    end;
    if chkbxOncate.Checked then begin
      xOncate1Code := IntToStr(Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex]));
      if cmbbxOncate2.ItemIndex = 0 then begin
        FOncate2Code := '0';
        TOncate2Code := '99';
      end else begin
        FOncate2Code := IntToStr(Integer(cmbbxOncate2.Items.Objects[cmbbxOncate2.ItemIndex]));
        TOncate2Code := IntToStr(Integer(cmbbxOncate2.Items.Objects[cmbbxOncate2.ItemIndex]));
      end;
      SQLText := SQLText
             + '  and g.oncate1_code = ' + xOncate1Code + ' '
             + '  and g.oncate2_code between ' + FOncate2Code + ' and ' + TOncate2Code + ' ';
    end;
    if chkbxDate.Checked then begin
      FromDate := FormatDateTime('yyyymmdd', dtpDateStart.Date);
      ToDate := FormatDateTime('yyyymmdd', dtpDateEnd.Date);
      SQLText := SQLText
             + '  and g.pub_date between ''' + FromDate + ''' and ''' + ToDate + ''' ';
    end;
    SQLText := SQLText
             + 'order by goodsname, pubname, g.writer, g.price ';
    with dm1.OraQuery3, grdDetail do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        n := 0;
        if Cells[1, 1] <> '' then begin
          if Application.MessageBox('추가하시겠습니까?', '확인', MB_OKCANCEL) = IDOK then begin
            n := RowCount-1;
            RowCount := RowCount + RecordCount;
          end else begin
            GridClear(grdDetail);
            RowCount := RecordCount + 1;
          end;
        end else begin
          GridClear(grdDetail);
          RowCount := RecordCount + 1;
        end;
        for i := 1 to RecordCount do begin
          Cells[0, i+n] := IntToStr(i+n);
          Cells[1, i+n] := FieldByName('goodsname').AsString;
          Cells[2, i+n] := FieldByName('pubname').AsString;
          Cells[3, i+n] := FieldByName('writer').AsString;
          Floats[4,i+n] := FieldByName('price').AsFloat;
          Cells[5, i+n] := FieldByName('oncate1_name').AsString;
          Cells[6, i+n] := FieldByName('oncate2_name').AsString;
          Cells[7, i+n] := FieldByName('locate_name').AsString;
          Cells[8, i+n] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                         + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                         + Copy(FieldByName('reg_date').AsString,7,2);
          AddCheckBox(9, i+n, False, False);
          Cells[11,i+n] := FieldByName('goodscode').AsString;
          Cells[12,i+n] := FieldByName('locate_code').AsString;
          Next;
        end;
        EndUpdate;
        Row := 1;
      end else begin
        GridClear(grdDetail);
        RowCount := 2;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM141_2.chkbxDateClick(Sender: TObject);
begin
  if chkbxDate.Checked then begin
    dtpDateStart.Enabled := True;
    dtpDateEnd.Enabled := True;
    dtpDateStart.Date := Now();
    dtpDateEnd.Date := Now();
  end else begin
    dtpDateStart.Date := Now();
    dtpDateEnd.Date := Now();
    dtpDateStart.Enabled := False;
    dtpDateEnd.Enabled := False;
  end;
end;

procedure TBM141_2.chkbxOncateClick(Sender: TObject);
var
  i : integer;
begin
  if chkbxOncate.Checked then begin
    cmbbxOncate1.Enabled := True;
    cmbbxOncate2.Enabled := True;
    cmbbxOncate1.ItemIndex := -1;
    cmbbxOncate2.ItemIndex := -1;
    try
      SQLText := 'select oncate1_code, oncate1_name, '
               + '  decode(book_or_not, ''1'', ''도서'', ''도서외'') kind '
               + 'from onlinecategory1 '
               + 'where oncate_kind = ''1'' '
               + 'order by oncate1_code ';
      with dm1.OraQuery4 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        cmbbxOncate1.Clear;
        if RecordCount <> 0 then begin
          for i := 0 to RecordCount-1 do begin
            cmbbxOncate1.Items.AddObject(FieldByName('oncate1_name').AsString, TObject(FieldByName('oncate1_code').AsInteger));
            Next;
          end;
        end;
        cmbbxOncate1.ItemIndex := 0;
      end;
    finally
      cmbbxOncate1.OnChange(Self);
    end;
  end else begin
    cmbbxOncate1.ItemIndex := -1;
    cmbbxOncate2.ItemIndex := -1;
    cmbbxOncate1.Enabled := False;
    cmbbxOncate2.Enabled := False;
  end;
end;

procedure TBM141_2.cmbbxOncate1Change(Sender: TObject);
var
  i : integer;
begin
  try
    SQLText := 'select oncate1_code, oncate2_code, oncate2_name '
             + 'from onlinecategory2 '
             + 'where oncate_kind = ''1'' '
             + '  and oncate1_code = ''' + IntToStr(Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])) + ''' '
             + 'order by oncate1_code, oncate2_code ';
    with dm1.OraQuery5 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      cmbbxOncate2.Clear;
      cmbbxOncate2.Items.AddObject('전체', TObject(99));
      if RecordCount <> 0 then begin
        for i := 1 to RecordCount do begin
          cmbbxOncate2.Items.AddObject(FieldByName('oncate2_name').AsString, TObject(FieldByName('oncate2_code').AsInteger));
          Next;
        end;
      end;
      cmbbxOncate2.ItemIndex := 0;
    end;
  finally

  end;
end;

procedure TBM141_2.FormActivate(Sender: TObject);
begin
  InitDataFetch(edtBranchCode.Text, edtLocateCode.Text);
  grdDetail.SetFocus;
end;

procedure TBM141_2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM141_2.FormCreate(Sender: TObject);
begin
  grdDetail.HideColumns(10,12);
  with grdDetail do begin
    AddCheckBoxColumn(9);
    AddCheckBox(9, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
end;

procedure TBM141_2.FormShow(Sender: TObject);
begin
  ChangePanel.Visible := False;
  chkbxOncate.Checked := False;
  cmbbxOncate1.ItemIndex := -1;
  cmbbxOncate1.Enabled := False;
  cmbbxOncate2.ItemIndex := -1;
  cmbbxOncate2.Enabled := False;
  chkbxDate.Checked := False;
  dtpDateStart.Date := Now();
  dtpDateStart.Enabled := False;
  dtpDateEnd.Date := Now();
  dtpDateEnd.Enabled := False;
end;

procedure TBM141_2.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 9 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM141_2.grdDetailCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..8] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM141_2.grdDetailClickSort(Sender: TObject; ACol: Integer);
begin
  with grdDetail do begin
    UnHideColumns(10,12);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(10,12);
    AutoNumberCol(0);
  end;
end;

procedure TBM141_2.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol = 4) then HAlign := taRightJustify;
  if (ARow > 0) and (ACol in [8, 9]) then HAlign := taCenter;
end;

procedure TBM141_2.grdDetailGetColumnFilter(Sender: TObject; Column: Integer;
  Filter: TStrings);
begin
  //--if not (Column in [2, 5..7]) then Filter.Clear;
end;

procedure TBM141_2.grdDetailGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..3, 5..8 : AStyle := ssAlphabetic;
             4 : AStyle := ssFinancial;
  end;
end;

procedure TBM141_2.InitDataFetch(BranchCode, LocateCode: string);
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;
  try
    GridClear(grdDetail);
    SQLText := 'select l.goodscode, l.stand1_info, l.stand2_info, l.stand3_info, g.reg_date, g.pub_date, '
             + '  g.name as goodsname, p.name as pubname, g.writer, g.price, o1.oncate1_name, o2.oncate2_name '
             + 'from goods g, pub p, onlinecategory1 o1, onlinecategory2 o2, '
             + '  (select goodscode, '
             + '     max(stand1_info) as stand1_info, max(stand2_info) as stand2_info, max(stand3_info) as stand3_info '
             + '   from (select lg.goodscode, lg.locate1_code, lb.stand_info as stand1_info, '''' as stand2_info, '''' as stand3_info '
             + '         from locate_base lb, locate_goods lg '
             + '         where lb.branchcode = ''' + BranchCode + ''' '
             + '           and lb.branchcode = lg.branchcode '
             + '           and lb.locate_code = lg.locate1_code '
             + '           and lg.locate1_code = ''' + StringReplace(LocateCode, '-', '', [rfReplaceAll]) + ''' '
             + '        union all '
             + '         select lg.goodscode, lg.locate2_code, '''' as stand1_info, lb.stand_info as stand2_info, '''' as stand3_info '
             + '         from locate_base lb, locate_goods lg '
             + '         where lb.branchcode = ''' + BranchCode + ''' '
             + '           and lb.branchcode = lg.branchcode '
             + '           and lb.locate_code = lg.locate2_code '
             + '           and lg.locate2_code = ''' + StringReplace(LocateCode, '-', '', [rfReplaceAll]) + ''' '
             + '        union all '
             + '         select lg.goodscode, lg.locate3_code, '''' as stand1_info, '''' as stand2_info, lb.stand_info as stand3_info '
             + '         from locate_base lb, locate_goods lg '
             + '         where lb.branchcode = ''' + BranchCode + ''' '
             + '           and lb.branchcode = lg.branchcode '
             + '           and lb.locate_code = lg.locate3_code '
             + '           and lg.locate3_code = ''' + StringReplace(LocateCode, '-', '', [rfReplaceAll]) + ''' '
             + '        ) '
             + '   group by goodscode) l '
             + 'where l.goodscode = g.goodscode '
             + '  and g.pubcode = p.pubcode '
             + '  and g.book_or_not = ''1'' '
             + '  and g.book_or_not = o1.oncate_kind(+) '
             + '  and g.oncate1_code = o1.oncate1_code(+) '
             + '  and g.book_or_not = o2.oncate_kind(+) '
             + '  and g.oncate1_code = o2.oncate1_code(+) '
             + '  and g.oncate2_code = o2.oncate2_code(+) '
             + 'order by goodsname, pubname, g.writer, g.price ';
    with dm1.OraQuery6, grdDetail do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        BeginUpdate;
        RowCount := RecordCount + 2;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('goodsname').AsString;
          Cells[2, i] := FieldByName('pubname').AsString;
          Cells[3, i] := FieldByName('writer').AsString;
          Floats[4,i] := FieldByName('price').AsFloat;
          Cells[5, i] := FieldByName('oncate1_name').AsString;
          Cells[6, i] := FieldByName('oncate2_name').AsString;
          Cells[7, i] := FieldByName('stand1_info').AsString + ' '
                       + FieldByName('stand2_info').AsString + ' '
                       + FieldByName('stand3_info').AsString;
          Cells[8, i] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                       + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                       + Copy(FieldByName('reg_date').AsString,7,2);
          AddCheckBox(9, i, False, False);
          Cells[11, i] := FieldByName('goodscode').AsString;
          //--Cells[12,i] := FieldByName('locate1_code').AsString;
          Next;
        end;
        EndUpdate;
        for i := 0 to 9 do Cells[i, RowCount-1] := '';
        Cells[1, RowCount-1] := '도서종수 : ' + IntTostr(RecordCount) + ' 종';
        FloatingFooter.Invalidate;
        Row := 1;
      end else begin
        RowCount := 3;
      end;
    end;
  finally

  end;
  Screen.Cursor := crDefault;
end;

procedure TBM141_2.Label4Click(Sender: TObject);
begin
  if chkbxGoods.Checked then begin
    chkbxGoods.Checked := False;
  end else begin
    chkbxGoods.Checked := True;
  end;
end;

procedure TBM141_2.Label7Click(Sender: TObject);
begin
  if chkbxPub.Checked then begin
    chkbxPub.Checked := False;
  end else begin
    chkbxPub.Checked := True;
  end;
end;

procedure TBM141_2.mnuSelectFalseClick(Sender: TObject);
var
  i : integer;
begin
  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-1 do begin
      if RowSelect[i] then SetCheckBoxState(8, i, False);
    end;
    EndUpdate;
  end;
end;

procedure TBM141_2.mnuSelectTrueClick(Sender: TObject);
var
  i : integer;
begin
  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-1 do begin
      if RowSelect[i] then SetCheckBoxState(8, i, True);
    end;
    EndUpdate;
  end;
end;

end.
