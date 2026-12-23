unit uBM144;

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
  TBM144 = class(TForm)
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
    Label3: TLabel;
    Panel2: TPanel;
    chkbxOncate: TCheckBox;
    cmbbxOncate1: TComboBox;
    cmbbxOncate2: TComboBox;
    btnFind: TLMDButton;
    Label2: TLabel;
    Panel4: TPanel;
    btnClose: TLMDButton;
    btnChange: TLMDButton;
    btnGoodsDetail: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    cmbbxBookOrNot: TComboBox;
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
    procedure btnChangeClick(Sender: TObject);
    procedure btnFindClick(Sender: TObject);
    procedure chkbxOncateClick(Sender: TObject);
    procedure cmbbxOncate1Change(Sender: TObject);
    procedure edtGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxOncate1KeyPress(Sender: TObject; var Key: Char);
    procedure btnGoodsDetailClick(Sender: TObject);
    procedure btnDetail1CloseClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure cmbbxBookOrNotChange(Sender: TObject);
    procedure grdDetailKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    procedure OnCate1_Display;
    procedure OnCate2_Display;
  public
    { Public declarations }
  end;

var
  BM144: TBM144;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uGoodsDetail;

procedure TBM144.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 5] then Format.Format := '#,##0';
end;

procedure TBM144.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 6..11] then ExportCellAsString := True;
  if GridCol in [4, 5] then ExportCellAsString := False;
end;

procedure TBM144.btnChangeClick(Sender: TObject);
var
  i : integer;
  tmpModify, tmpBool : Boolean;
begin
  tmpModify := False;
  if grdDetail.Cells[1, 1] = '' then Exit;

  with grdDetail do begin
    for i := 1 to RowCount-1 do begin
      GetCheckBoxState(9, i, tmpBool);
      if tmpBool then tmpModify := True;
    end;
  end;

  if tmpModify then begin
    Screen.Cursor := crSQLWait;
    dm1.OraSession1.StartTransaction;
    try
      with grdDetail do begin
        for i := 1 to RowCount-1 do begin
          GetCheckBoxState(9, i, tmpBool);
          if tmpBool then begin
            //--goodsrate
            SQLText := 'select * from goodsrate '
                     + ' where goodscode = ''' + Cells[12, i] + ''' '
                     + '   and branchcode = ''' + MainForm.UserBranchCode + '''';
            with dm1.OraQuery3 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
            end;
            if dm1.OraQuery3.RecordCount = 0 then begin
              SQLText := 'insert into goodsrate (goodscode, branchcode, wcost_or_rprice, '
                       + ' reg_date, emp_no, event_price) '
                       + ' values('
                       + ' ''' + Cells[12, i] + ''', '
                       + ' ''' + MainForm.UserBranchCode + ''', '
                       + CurrToStr(Floats[5, i]) + ', '
                       + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                       + ' ''' + MainForm.UserCode + ''', '
                       + ' 0)';
            end else begin
              SQLText := 'update goodsrate set '
                       + ' wcost_or_rprice = ' + CurrToStr(Floats[5, i]) + ' '
                       + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                       + '  and goodscode = ''' + Cells[12, i] + ''' ';
            end;
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;

            //--stock table
            SQLText := 'select * from stock '
                     + ' where goodscode = ''' + Cells[12, i] + ''' '
                     + '   and branchcode = ''' + MainForm.UserBranchCode + ''' ';
            with dm1.OraQuery3 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
            end;
            if dm1.OraQuery3.RecordCount = 0 then begin
              SQLText := ' select m.bizcode '
                       + ' from goods g, main_biz m '
                       + ' where g.goodscode = ''' + Cells[12, i] + ''' '
                       + '   and g.pubcode = m.pubcode '
                       + '   and m.branchcode = ''' + MainForm.UserBranchCode + ''' ';
              with dm1.OraQuery6 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                Open;
              end;
              if dm1.OraQuery6.RecordCount = 0 then begin
                SQLText := 'insert into stock (branchcode, bizcode, goodscode, buydiv_flag, '
                         + '  buy_rate, commit_ea, sellout_ea, cashbuy_ea, return_ea, deli_ea) '
                         + ' values ( '
                         + ' ''' + MainForm.UserBranchCode + ''', '
                         + ' ''00000'', '
                         + ' ''' + Cells[12, i] + ''', '
                         + ' ''1'', '
                         + ' ''70'', '
                         + ' 0, '
                         + ' 0, '
                         + ' 0, '
                         + ' 0, '
                         + ' 0) ';
              end else begin
                SQLText := 'insert into stock (branchcode, bizcode, goodscode, buydiv_flag, '
                         + '  buy_rate, commit_ea, sellout_ea, cashbuy_ea, return_ea, deli_ea) '
                         + ' values ('
                         + ' ''' + MainForm.UserBranchCode + ''', '
                         + ' ''' + dm1.OraQuery6.fieldbyname('bizcode').asstring + ''', '
                         + ' ''' + Cells[12, i] + ''', '
                         + ' ''1'', '
                         + ' ''70'', '
                         + ' 0, '
                         + ' 0, '
                         + ' 0, '
                         + ' 0, '
                         + ' 0) ';
              end;
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;

            //--stock_summary table
            SQLText := 'select * from stock_summary '
                     + ' where goodscode = ''' + Cells[12, i] + ''''
                     + '   and branchcode = ''' + MainForm.UserBranchCode + '''';
            with dm1.OraQuery3 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
            end;
            if dm1.OraQuery3.RecordCount = 0 then begin
              SQLText := 'insert into stock_summary (branchcode, goodscode, sum1_ea, sum2_ea) '
                       + ' values ( '
                       + ' ''' + MainForm.UserBranchCode + ''', '
                       + ' ''' + Cells[12, i] + ''', '
                       + ' 0, '
                       + ' 0) ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;

            //--stockmanage table
            SQLText := 'select * from stockmanage '
                     + ' where goodscode = ''' + Cells[12, i] + ''' '
                     + '   and branchcode = ''' + MainForm.UserBranchCode + '''';
            with dm1.OraQuery3 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
            end;
            if dm1.OraQuery3.RecordCount = 0 then begin
              SQLText := 'insert into stockmanage(branchcode, goodscode, last_buyrate, '
                       + '  displaycode2, displaycode1) '
                       + ' values('
                       + ' ''' + MainForm.UserBranchCode + ''', '
                       + ' ''' + Cells[12, i] + ''', '
                       + ' 0, '
                       + ' 1, '
                       + ' 1) ';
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
      Application.MessageBox('판매가 수정이 정상적으로 저장되었습니다.', ddconfirm, mb_ok);
      GridClear(grdDetail);
      btnFind.OnClick(Self);
    except
      dm1.OraSession1.RollBack;
      Application.MessageBox('판매가 수정을 실패하였습니다.', ddcaution, mb_ok);
    end;
    screen.cursor := crdefault;
  end else begin
    Application.MessageBox('수정할 자료가 존재하지 않습니다.', ddcaution, mb_ok);
  end;
end;

procedure TBM144.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM144.btnDetail1CloseClick(Sender: TObject);
begin
  DetailPanel.Enabled := True;
  grdDetail.SetFocus;
end;

procedure TBM144.btnExcelClick(Sender: TObject);
begin
  if grdDetail.Cells[1, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail, AdvGridExcelIO1);
  grdDetail.SetFocus;
end;

procedure TBM144.btnFindClick(Sender: TObject);
var
  i, n : integer;
  CodeFlag : TCodeFlag;
  xBookOrNot, xOncate1Code, FOncate2Code, TOncate2Code : string;
  GoodsNameText : string;
begin
  edtGoodsName.Text := TrimMASK(edtGoodsName.Text);
  edtPubName.Text := TrimMASK(edtPubName.Text);

  if (Length(edtGoodsName.Text) = 0) and (Length(edtPubName.Text) = 0) and not (chkbxOncate.Checked) then begin
    Application.MessageBox('검색 조건을 입력하세요!', '확인', MB_OK);
    Exit;
  end;

  //--GridClear(grdDetail);
  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select g.goodscode, g.name as goodsname, p.name as pubname, g.barcode, g.writer, '
             + '  g.price, o1.oncate1_name, o2.oncate2_name, g.oncate1_code, g.oncate2_code, '
             + '  g.pub_date, sm.last_orderdate, sm.last_saledate, nvl(sr.wcost_or_rprice,0) as wcost_or_rprice '
             + 'from goods g, pub p, onlinecategory1 o1, onlinecategory2 o2, '
             + ' (select * from stockmanage where branchcode = ''' + MainForm.UserBranchCode + ''') sm, '
             + ' (select * from goodsrate where branchcode = ''' + MainForm.UserBranchCode + ''') sr '
             + 'where g.pubcode = p.pubcode '
             + '  and g.goodscode = sm.goodscode '
             + '  and g.goodscode = sr.goodscode '
             + '  and g.book_or_not = o1.oncate_kind '
             + '  and g.oncate1_code = o1.oncate1_code '
             + '  and g.book_or_not = o2.oncate_kind '
             + '  and g.oncate1_code = o2.oncate1_code '
             + '  and g.oncate2_code = o2.oncate2_code ';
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
    if chkbxOncate.Checked then begin
      xBookOrNot := IntToStr(Integer(cmbbxBookOrNot.Items.Objects[cmbbxBookOrNot.ItemIndex]));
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
    SQLText := SQLText
             + 'order by goodsname, pubname, g.writer, g.price ';
    with dm1.OraQuery3, grdDetail do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        First;
        n := 0;
        if Cells[1, 1] <> '' then begin
          if Length(edtGoodsName.Text) <> 0 then begin
            n := RowCount-1;
            RowCount := RowCount + RecordCount;
          end else begin
            if Application.MessageBox('추가하시겠습니까?', '확인', MB_OKCANCEL) = IDOK then begin
              n := RowCount-1;
              RowCount := RowCount + RecordCount;
            end else begin
              GridClear(grdDetail);
              RowCount := RecordCount + 1;
            end;
          end;
        end else begin
          GridClear(grdDetail);
          RowCount := RecordCount + 1;
        end;
        for i := 1 to RecordCount do begin
          Cells[0,  i+n] := IntToStr(i+n);
          Cells[1,  i+n] := FieldByName('goodsname').AsString;
          Cells[2,  i+n] := FieldByName('pubname').AsString;
          Cells[3,  i+n] := FieldByName('barcode').AsString;
          Floats[4, i+n] := FieldByName('price').AsFloat;
          Floats[5, i+n] := FieldByName('wcost_or_rprice').AsFloat;
          Cells[6,  i+n] := FieldByName('oncate1_name').AsString;
          Cells[7,  i+n] := FieldByName('oncate2_name').AsString;
          AddCheckBox(9, i+n, False, False);
          Cells[10, i+n] := '';
          if Length(FieldByName('last_orderdate').AsString) <> 0 then begin
            Cells[10, i+n] := Copy(FieldByName('last_orderdate').AsString,1,4) + '-'
                            + Copy(FieldByName('last_orderdate').AsString,5,2) + '-'
                            + Copy(FieldByName('last_orderdate').AsString,7,2);
          end;
          Cells[11, i+n] := '';
          if Length(FieldByName('last_saledate').AsString) <> 0 then begin
            Cells[11, i+n] := Copy(FieldByName('last_saledate').AsString,1,4) + '-'
                            + Copy(FieldByName('last_saledate').AsString,5,2) + '-'
                            + Copy(FieldByName('last_saledate').AsString,7,2);
          end;

          Cells[12, i+n] := FieldByName('goodscode').AsString;
          Cells[13, i+n] := FieldByName('oncate1_code').AsString;
          Cells[14, i+n] := FieldByName('oncate2_code').AsString;
          Next;
        end;
        EndUpdate;
        grdDetail.SetFocus;
        SelectRange(5, 5, 1, 1);
      end else begin
        GridClear(grdDetail);
        RowCount := 2;
      end;
    end;
  finally
    if Length(edtGoodsName.Text) <> 0 then edtGoodsName.SetFocus;
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM144.btnGoodsDetailClick(Sender: TObject);
var
  ARow : integer;
begin
  ARow := grdDetail.Row;
  GoodsDetail := TGoodsDetail.Create(self);
  try
    GoodsDetail.xPublicModifyCheck := 'N';
    GoodsDetail.xPublicDetailGoodsCode := grdDetail.Cells[12, ARow];
    GoodsDetail.ShowModal;
  finally
    GoodsDetail.Free;
  end;
end;

procedure TBM144.chkbxOncateClick(Sender: TObject);
begin
  if chkbxOncate.Checked then begin
    cmbbxBookOrNot.Enabled := True;
    cmbbxOncate1.Enabled := True;
    cmbbxOncate2.Enabled := True;
    cmbbxBookOrNot.AddItem('도서',TObject(1));
    cmbbxBookOrNot.AddItem('문구',TObject(2));
    cmbbxBookOrNot.ItemIndex := 1;
    OnCate1_Display;
    OnCate2_Display;
  end else begin
    cmbbxBookOrNot.Clear;
    cmbbxOncate1.Clear;
    cmbbxOncate2.Clear;
    cmbbxBookOrNot.Enabled := False;
    cmbbxOncate1.Enabled := False;
    cmbbxOncate2.Enabled := False;
  end;
end;

procedure TBM144.cmbbxBookOrNotChange(Sender: TObject);
begin
  OnCate1_Display;
  OnCate2_Display;
end;

procedure TBM144.cmbbxOncate1Change(Sender: TObject);
begin
  OnCate2_Display;
end;

procedure TBM144.cmbbxOncate1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM144.edtGoodsNameKeyPress(Sender: TObject; var Key: Char);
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
      //--edtGoodsName.Clear;
    end;
  end;
end;

procedure TBM144.edtPubNameKeyPress(Sender: TObject; var Key: Char);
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

procedure TBM144.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM144.FormCreate(Sender: TObject);
begin
  grdDetail.HideColumns(12, 15);
  with grdDetail do begin
    AddCheckBoxColumn(9);
    AddCheckBox(9, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
end;

procedure TBM144.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM144.FormShow(Sender: TObject);
begin
  chkbxOncate.Checked := False;
  cmbbxBookOrNot.Clear;
  cmbbxBookOrNot.Enabled := False;
  cmbbxOncate1.Clear;
  cmbbxOncate1.Enabled := False;
  cmbbxOncate2.Clear;
  cmbbxOncate2.Enabled := False;

  edtGoodsName.SetFocus;
end;

procedure TBM144.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 5 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM144.grdDetailClickSort(Sender: TObject; ACol: Integer);
begin
  with grdDetail do begin
    UnHideColumns(12, 15);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(12, 15);
    AutoNumberCol(0);
  end;
end;

procedure TBM144.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 9, 10, 11]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 5]) then HAlign := taRightJustify;
end;

procedure TBM144.grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol = 5) and (ARow > 0) then ABrush.Color := $00F0D9BB;
end;

procedure TBM144.grdDetailGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..3, 6, 7, 9..11 : AStyle := ssAlphabetic;
                 4, 5 : AStyle := ssFinancial;
  end;
end;

procedure TBM144.grdDetailKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Allow : Boolean;
begin
  if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
    with grdDetail do begin
      GetCheckBoxState(9, Row, Allow);
      if not Allow then SetCheckBoxState(9, Row, True);
    end;
  end;
end;

procedure TBM144.OnCate1_Display;
var
  i : integer;
begin
  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + IntToStr(cmbbxBookOrNot.ItemIndex+1) + ''' '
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

procedure TBM144.OnCate2_Display;
var
  i : integer;
begin
  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + IntToStr(cmbbxBookOrNot.ItemIndex+1) + ''' '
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
