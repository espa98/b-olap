unit uBM149;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel;

type
  TBM149 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    Label5: TLabel;
    Label26: TLabel;
    DetailPanel: TPanel;
    Label1: TLabel;
    Label6: TLabel;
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
    Panel2: TPanel;
    chkbxOncate: TCheckBox;
    cmbbxOncate1: TComboBox;
    cmbbxOncate2: TComboBox;
    Panel3: TPanel;
    chkbxDate: TCheckBox;
    dtpDateStart: TDateTimePicker;
    dtpDateEnd: TDateTimePicker;
    Label4: TLabel;
    btnFind: TLMDButton;
    Label2: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    btnChangeCall: TLMDButton;
    btnClear: TLMDButton;
    btnSelect: TLMDButton;
    btnelectCancel: TLMDButton;
    btnGoodsDetail: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Label8: TLabel;
    edtWriter: TEdit;
    cmbbxOncateKind: TComboBox;
    Label7: TLabel;
    Label10: TLabel;
    grdCode2: TAdvStringGrid;
    cmbbxBookOrNot2: TComboBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormCreate(Sender: TObject);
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
    procedure cmbbxOncate1Change(Sender: TObject);
    procedure edtGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxOncate1KeyPress(Sender: TObject; var Key: Char);
    procedure btnelectCancelClick(Sender: TObject);
    procedure btnSelectClick(Sender: TObject);
    procedure btnGoodsDetailClick(Sender: TObject);
    procedure btnDetail1CloseClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure edtWriterKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure cmbbxOncateKindChange(Sender: TObject);
    procedure cmbbxBookOrNot2Change(Sender: TObject);
    procedure grdCode1RowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdCode2RowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdCode1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    procedure OnCate1_Display;
    procedure OnCate2_Display;
    procedure OnCate1_Change;
    procedure OnCate2_Change(nRow1 : integer);
  public
    { Public declarations }
  end;

var
  BM149: TBM149;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uGoodsDetail;

procedure TBM149.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 8, 11] then Format.Format := '#,##0';
end;

procedure TBM149.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 5..7, 9, 10] then ExportCellAsString := True;
  if GridCol in [4, 8, 11] then ExportCellAsString := False;
end;

procedure TBM149.btnCancelClick(Sender: TObject);
begin
  ChangePanel.Visible := False;
end;

procedure TBM149.btnChangeCallClick(Sender: TObject);
var
  i : integer;
begin
  if grdDetail.Cells[1, 1] = '' then Exit;

  ChangePanel.Top := 70;
  ChangePanel.Left := 270;
  ChangePanel.Visible := True;

  cmbbxBookOrNot2.AddItem('도서',TObject(1));
  cmbbxBookOrNot2.AddItem('음반',TObject(2));
  cmbbxBookOrNot2.AddItem('문구',TObject(3));
  cmbbxBookOrNot2.AddItem('잡화',TObject(4));
  cmbbxBookOrNot2.AddItem('기타',TObject(5));

  cmbbxBookOrNot2.ItemIndex := 0;

  OnCate1_Change;
  OnCate2_Change(1);

  grdCode1.SetFocus;
end;

procedure TBM149.btnChangeClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  grdDetail.UnHideColumns(12, 15);

  dm1.OraSession1.StartTransaction;
  try
    with grdDetail do begin
      for i := 1 to RowCount-2 do begin
        GetCheckBoxState(8, i, Allow);
        if Allow then begin
          BeginUpdate;
          Cells[5, i] := grdCode1.Cells[1, grdCode1.Row];
          Cells[6, i] := grdCode2.Cells[1, grdCode2.Row];
          //--Cells[7, i] := grdCode3.Cells[1, grdCode3.Row];
          SetCheckBoxState(8, i, False);
          Cells[13, i] := grdCode1.Cells[0, grdCode1.Row];
          Cells[14, i] := grdCode2.Cells[0, grdCode2.Row];
          //--Cells[15, i] := grdCode3.Cells[0, grdCode3.Row];
          EndUpdate;

          SQLText := 'select * from goods where goodscode = ''' + Cells[12, i] + ''' ';
          with dm1.OraQuery6 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount = 1 then begin
              SQLText := 'update goods set '
                       + '  book_or_not = ''' + IntToStr(cmbbxBookOrNot2.ItemIndex+1) + ''', '
                       + '  oncate1_code = ' + Cells[13, i] + ', '
                       + '  oncate2_code = ' + Cells[14, i] + ' '
                       + 'where GoodsCode = ''' + Cells[12, i] + ''' ';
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

    with grdDetail do begin
      BeginUpdate;
      for i := 1 to RowCount-2 do begin
        GetCheckBoxState(8, i, Allow);
        if Allow then SetCheckBoxState(8, i, False);
      end;
      EndUpdate;
      //Row := 1;
      SetFocus;
    end;
    grdDetail.HideColumns(12, 15);

    Application.MessageBox('내용분류를 변경하였습니다.', '확인', MB_OK);
    btnCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('내용분류 변경에 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM149.btnClearClick(Sender: TObject);
begin
  ChangePanel.Visible := False;
  edtGoodsName.Clear;
  edtPubName.Clear;
  chkbxOncate.Checked := False;
  chkbxDate.Checked := False;
  dtpDateStart.Date := Now();
  dtpDateStart.Enabled := False;
  dtpDateEnd.Date := Now();
  dtpDateEnd.Enabled := False;
  GridClear(grdDetail);
  grdDetail.RowCount := 3;

  edtGoodsName.SetFocus;
end;

procedure TBM149.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM149.btnDetail1CloseClick(Sender: TObject);
begin
  DetailPanel.Enabled := True;
  grdDetail.SetFocus;
end;

procedure TBM149.btnelectCancelClick(Sender: TObject);
var
  i : integer;
begin
  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-2 do begin
      if RowSelect[i] then SetCheckBoxState(8, i, False);
    end;
    EndUpdate;
  end;
end;

procedure TBM149.btnExcelClick(Sender: TObject);
begin
  if grdDetail.Cells[1, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail, AdvGridExcelIO1);
  grdDetail.SetFocus;
end;

procedure TBM149.btnFindClick(Sender: TObject);
var
  i, n : integer;
  CodeFlag : TCodeFlag;
  xBookOrNot, xOncate1Code, FOncate2Code, TOncate2Code : string;
  FromDate, ToDate : string;
  GoodsNameText : string;
begin
  edtGoodsName.Text := TrimMASK(edtGoodsName.Text);
  edtPubName.Text := TrimMASK(edtPubName.Text);
  edtWriter.Text := TrimMASK(edtWriter.Text);

  if (Length(edtGoodsName.Text) = 0) and (Length(edtPubName.Text) = 0) and (Length(edtWriter.Text) = 0) and
    not (chkbxOncate.Checked) and not (chkbxDate.Checked) then begin
    Application.MessageBox('검색 조건을 입력하세요!', '확인', MB_OK);
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select g.goodscode, g.name as goodsname, p.name as pubname, g.writer, g.price, g.oncate1_code, g.oncate2_code, '
             + '  o1.oncate1_name, o2.oncate2_name, '
             + '  g.pub_date, sm.last_orderdate, sm.last_saledate, ss.sum1_ea as stock_ea '
             + 'from goods g, pub p, onlinecategory1 o1, onlinecategory2 o2, '
             + ' (select * from stockmanage where branchcode = ''' + MainForm.UserBranchCode + ''') sm, '
             + ' (select * from stock_summary where branchcode = ''' + MainForm.UserBranchCode + ''') ss '
             + 'where g.pubcode = p.pubcode '
             + '  and g.goodscode = sm.goodscode(+) '
             + '  and g.goodscode = ss.goodscode(+) '
             + '  and g.book_or_not = o1.oncate_kind(+) '
             + '  and g.oncate1_code = o1.oncate1_code(+) '
             + '  and g.book_or_not = o2.oncate_kind(+) '
             + '  and g.oncate1_code = o2.oncate1_code(+) '
             + '  and g.oncate2_code = o2.oncate2_code(+) ';
    if Length(edtGoodsName.Text) <> 0 then begin
      GoodsNameText := Code_Divergence(edtGoodsName.Text, CodeFlag);
      if CodeFlag = cd_ERROR then begin
        Application.MessageBox('도서명(코드)를 정확히 입력하세요!', '확인', MB_OK);
        Exit;
      end;
      case CodeFlag of
        cd_OLD, cd_INBOOK, cd_INGOODS :
          SQLText := SQLText + '  and g.goodscode = ''' + GoodsNameText + ''' ';
        cd_Name : SQLText := SQLText + '  and g.name like ''%' + edtGoodsName.Text + '%'' ';
        cd_EAN8, cd_UPCA, cd_EAN13G, cd_EAN13B, cd_ISBN :
          SQLText := SQLText + '  and g.barcode = ''' + GoodsNameText + ''' ';
        cd_MBOOKS :
          SQLText := SQLText + '  and g.barcode = ''' + GoodsNameText + ''' ';
      end;
    end;
    if Length(edtPubName.Text) <> 0 then begin
      SQLText := SQLText + '  and p.name like ''%' + edtPubName.Text + '%'' ';
    end;
    if Length(edtWriter.Text) <> 0 then begin
      SQLText := SQLText + '  and g.writer like ''%' + edtWriter.Text + '%'' ';
    end;
    if chkbxOncate.Checked then begin
      xBookOrNot := IntToStr(cmbbxOncateKind.ItemIndex+1);  //--IntToStr(Integer(cmbbxOncateKind.Items.Objects[cmbbxOncateKind.ItemIndex]));
      xOncate1Code := Format('%2.2d', [Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])]);
      if cmbbxOncate2.ItemIndex = 0 then begin
        FOncate2Code := '00';
        TOncate2Code := '99';
      end else begin
        FOncate2Code := Format('%2.2d', [Integer(cmbbxOncate2.Items.Objects[cmbbxOncate2.ItemIndex])]);
        TOncate2Code := Format('%2.2d', [Integer(cmbbxOncate2.Items.Objects[cmbbxOncate2.ItemIndex])]);
      end;
      SQLText := SQLText
               + '  and g.book_or_not = ''' + xBookOrNot + ''' '
               + '  and g.oncate1_code = ''' + xOncate1Code + ''' '
               + '  and g.oncate2_code between ''' + FOncate2Code + ''' and ''' + TOncate2Code + ''' ';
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
          if Length(edtGoodsName.Text) <> 0 then begin
            n := RowCount-2;
            RowCount := RowCount + RecordCount;
          end else begin
            if Application.MessageBox('추가하시겠습니까?', '확인', MB_OKCANCEL) = IDOK then begin
              n := RowCount-2;
              RowCount := RowCount + RecordCount;
            end else begin
              GridClear(grdDetail);
              RowCount := RecordCount + 2;
            end;
          end;
        end else begin
          GridClear(grdDetail);
          RowCount := RecordCount + 2;
        end;
        for i := 1 to RecordCount do begin
          Cells[0,  i+n] := IntToStr(i+n);
          Cells[1,  i+n] := FieldByName('goodsname').AsString;
          Cells[2,  i+n] := FieldByName('pubname').AsString;
          Cells[3,  i+n] := FieldByName('writer').AsString;
          Floats[4, i+n] := FieldByName('price').AsFloat;
          Cells[5,  i+n] := FieldByName('oncate1_name').AsString;
          Cells[6,  i+n] := FieldByName('oncate2_name').AsString;
          //--Cells[7,  i+n] := FieldByName('oncate3_name').AsString;
          AddCheckBox(8, i+n, False, False);
          Cells[9,  i+n] := '';
          if Length(FieldByName('last_orderdate').AsString) <> 0 then begin
            Cells[9, i+n] := Copy(FieldByName('last_orderdate').AsString,1,4) + '-'
                           + Copy(FieldByName('last_orderdate').AsString,5,2) + '-'
                           + Copy(FieldByName('last_orderdate').AsString,7,2);
          end;
          Cells[10, i+n] := '';
          if Length(FieldByName('last_saledate').AsString) <> 0 then begin
            Cells[10, i+n] := Copy(FieldByName('last_saledate').AsString,1,4) + '-'
                            + Copy(FieldByName('last_saledate').AsString,5,2) + '-'
                            + Copy(FieldByName('last_saledate').AsString,7,2);
          end;
          Floats[11,i+n] := FieldByName('stock_ea').AsCurrency;

          Cells[12, i+n] := FieldByName('goodscode').AsString;
          Cells[13, i+n] := FieldByName('oncate1_code').AsString;
          Cells[14, i+n] := FieldByName('oncate2_code').AsString;
          //--Cells[15, i+n] := FieldByName('oncate3_code').AsString;
          Next;
        end;
        EndUpdate;
        for i := 0 to 11 do Cells[i, RowCount-1] := '';
        Cells[1, RowCount-1] := '도서종수 : ' + Add_Comma(IntTostr(RecordCount)) + ' 종';
        FloatingFooter.Invalidate;
        Row := 1;  //--RowCount-2;
        grdDetail.SetFocus;
      end else begin
        GridClear(grdDetail);
        RowCount := 3;
      end;
    end;
  finally
    if Length(edtGoodsName.Text) <> 0 then edtGoodsName.SetFocus;
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM149.btnGoodsDetailClick(Sender: TObject);
var
  ARow : integer;
begin
  ARow := grdDetail.Row;
  GoodsDetail := TGoodsDetail.Create(self);
  try
    GoodsDetail.xPublicModifyCheck := 'Y';
    GoodsDetail.xPublicDetailGoodsCode := grdDetail.Cells[12, ARow];
    GoodsDetail.ShowModal;
  finally
    GoodsDetail.Free;
  end;
end;

procedure TBM149.btnSelectClick(Sender: TObject);
var
  i : integer;
begin
  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-2 do begin
      if RowSelect[i] then SetCheckBoxState(8, i, True);
    end;
    EndUpdate;
  end;
end;

procedure TBM149.chkbxDateClick(Sender: TObject);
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

procedure TBM149.chkbxOncateClick(Sender: TObject);
begin
  if chkbxOncate.Checked then begin
    cmbbxOncateKind.Enabled := True;
    cmbbxOncate1.Enabled := True;
    cmbbxOncate2.Enabled := True;

    cmbbxOncateKind.AddItem('도서',TObject(1));
    cmbbxOncateKind.AddItem('음반',TObject(2));
    cmbbxOncateKind.AddItem('문구',TObject(3));
    cmbbxOncateKind.AddItem('잡화',TObject(4));
    cmbbxOncateKind.AddItem('기타',TObject(5));

    cmbbxOncateKind.ItemIndex := 0;
    OnCate1_Display;
    OnCate2_Display;
  end else begin
    cmbbxOncateKind.Clear;
    cmbbxOncate1.Clear;
    cmbbxOncate2.Clear;
    cmbbxOncateKind.Enabled := False;
    cmbbxOncate1.Enabled := False;
    cmbbxOncate2.Enabled := False;
  end;
end;

procedure TBM149.cmbbxBookOrNot2Change(Sender: TObject);
begin
  OnCate1_Change;
  OnCate2_Change(1);
end;

procedure TBM149.cmbbxOncateKindChange(Sender: TObject);
begin
  OnCate1_Display;
  OnCate2_Display;
end;

procedure TBM149.cmbbxOncate1Change(Sender: TObject);
begin
  OnCate2_Display;
end;

procedure TBM149.cmbbxOncate1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM149.edtGoodsNameKeyPress(Sender: TObject; var Key: Char);
var
  xBarCode : string;
  CodeFlag : TCodeFlag;
begin
  if Key = #13 then begin
    Key := #0;
    xBarCode := Code_Divergence(edtGoodsName.Text, CodeFlag);
    if CodeFlag = cd_ERROR then begin
      SelectNext(Sender as TWinControl, True, True);
    end else begin
      btnFind.OnClick(Self);
      edtGoodsName.Clear;
    end;
  end;
end;

procedure TBM149.edtPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Length(Trim(edtPubName.Text)) = 0 then begin
      SelectNext(Sender as TWinControl, True, True);
    end else begin
      btnFind.OnClick(Self);
    end;
  end;
end;

procedure TBM149.edtWriterKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Length(Trim(edtWriter.Text)) = 0 then begin
      SelectNext(Sender as TWinControl, True, True);
    end else begin
      btnFind.OnClick(Self);
    end;
  end;
end;

procedure TBM149.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM149.FormCreate(Sender: TObject);
begin
  grdDetail.HideColumns(12, 15);
  with grdDetail do begin
    AddCheckBoxColumn(8);
    AddCheckBox(8, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
end;

procedure TBM149.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
    VK_F7 : btnClearClick(Self);
  end;
end;

procedure TBM149.FormShow(Sender: TObject);
begin
  ChangePanel.Visible := False;
  chkbxOncate.Checked := False;
  cmbbxOncateKind.ItemIndex := -1;
  cmbbxOncateKind.Enabled := False;
  cmbbxOncate1.ItemIndex := -1;
  cmbbxOncate1.Enabled := False;
  cmbbxOncate2.ItemIndex := -1;
  cmbbxOncate2.Enabled := False;
  chkbxDate.Checked := False;
  dtpDateStart.Date := Now();
  dtpDateStart.Enabled := False;
  dtpDateEnd.Date := Now();
  dtpDateEnd.Enabled := False;

  edtGoodsName.SetFocus;
end;

procedure TBM149.grdCode1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM149.grdCode1RowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdCode1.Cells[1, 1] = '' then Exit;

  OnCate2_Change(NewRow);

  grdCode1.SetFocus;
end;

procedure TBM149.grdCode2RowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdCode2.Cells[1, 1] = '' then Exit;

  grdCode2.SetFocus;
end;

procedure TBM149.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 8 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM149.grdDetailCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..3, 5..7] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM149.grdDetailClickSort(Sender: TObject; ACol: Integer);
begin
  with grdDetail do begin
    UnHideColumns(12, 15);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(12, 15);
    AutoNumberCol(0);
  end;
end;

procedure TBM149.grdDetailDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  if ARow = 0 then Exit;

  ARow := grdDetail.Row;
  grdDetail.SetCheckBoxState(8, ARow, True);
  btnChangeCall.OnClick(Self);
end;

procedure TBM149.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 8, 9, 10]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 11]) then HAlign := taRightJustify;
end;

procedure TBM149.grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol in [5..7]) and (ARow > 0) and (ARow < grdDetail.RowCount-1) then ABrush.Color := $00F0D9BB;
end;

procedure TBM149.grdDetailGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..3, 5..7, 11 : AStyle := ssAlphabetic;
          4, 9, 10 : AStyle := ssFinancial;
  end;
end;

procedure TBM149.OnCate1_Change;
var
  i : integer;
begin
  GridClear(grdCode1);
  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + IntToStr(cmbbxBookOrNot2.ItemIndex+1) + ''' '
           + 'order by oncate1_code ';
  with dm1.OraQuery6, grdCode1 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 2;
    end else begin
      RowCount := RecordCount + 1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := FieldByName('oncate1_code').AsString;
        Cells[1, i] := FieldByName('oncate1_name').AsString;
        Next;
      end;
      EndUpdate;
      Row := 1;
      SetFocus;
    end;
  end;
end;

procedure TBM149.OnCate1_Display;
var
  i : integer;
begin
  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + IntToStr(cmbbxOncateKind.ItemIndex+1) + ''' '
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

procedure TBM149.OnCate2_Change(nRow1 : integer);
var
  i : integer;
begin
  GridClear(grdCode2);
  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + IntToStr(cmbbxBookOrNot2.ItemIndex+1) + ''' '
           + '  and oncate1_code = ' + grdCode1.Cells[0, nRow1] + ' '
           + 'order by oncate1_code, oncate2_code ';
  with dm1.OraQuery6, grdCode2 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 2;
    end else begin
      RowCount := RecordCount + 1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := FieldByName('oncate2_code').AsString;
        Cells[1, i] := FieldByName('oncate2_name').AsString;
        Next;
      end;
      EndUpdate;
      Row := 1;
      SetFocus;
    end;
  end;
end;

procedure TBM149.OnCate2_Display;
var
  i : integer;
begin
  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + IntToStr(cmbbxOncateKind.ItemIndex+1) + ''' '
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

end.
