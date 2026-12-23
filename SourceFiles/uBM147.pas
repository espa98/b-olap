unit uBM147;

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
  TBM147 = class(TForm)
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
    btnSelectCancel: TLMDButton;
    btnGoodsDetail: TLMDButton;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Label8: TLabel;
    edtWriter: TEdit;
    Panel5: TPanel;
    chkbxLocate: TCheckBox;
    cmbbxLocate: TComboBox;
    btnDeleteCall: TLMDButton;
    LocateChangePanel: TLMDSimplePanel;
    Label10: TLabel;
    Label7: TLabel;
    Label12: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    Label18: TLabel;
    lblGoodsName: TLabel;
    lblPubName: TLabel;
    lblGoodsPrice: TLabel;
    lblLayerName1: TLabel;
    lblLayerName2: TLabel;
    lblLayerName3: TLabel;
    edtLocate1Code: TEdit;
    Panel6: TPanel;
    btnLocatePanelRegist: TButton;
    btnLocatePanelCancel: TButton;
    edtLocate2Code: TEdit;
    edtLocate3Code: TEdit;
    edtLocateGoodscode: TEdit;
    edtLocate1Name: TEdit;
    edtLocate2Name: TEdit;
    edtLocate3Name: TEdit;
    btnLocate1Delete: TBitBtn;
    btnLocate2Delete: TBitBtn;
    btnLocate3Delete: TBitBtn;
    btnLocateChange: TLMDButton;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    chkbxStockZero: TCheckBox;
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
    procedure btnSelectCancelClick(Sender: TObject);
    procedure btnSelectClick(Sender: TObject);
    procedure btnGoodsDetailClick(Sender: TObject);
    procedure btnDetail1CloseClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure edtWriterKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure chkbxLocateClick(Sender: TObject);
    procedure grdCode1DblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdDetailCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure btnDeleteCallClick(Sender: TObject);
    procedure btnLocateChangeClick(Sender: TObject);
    procedure btnLocatePanelCancelClick(Sender: TObject);
    procedure edtLocate1CodeKeyPress(Sender: TObject; var Key: Char);
    procedure edtLocate1CodeKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtLocate2CodeKeyPress(Sender: TObject; var Key: Char);
    procedure edtLocate2CodeKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtLocate3CodeKeyPress(Sender: TObject; var Key: Char);
    procedure edtLocate3CodeKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnLocate1DeleteClick(Sender: TObject);
    procedure btnLocate2DeleteClick(Sender: TObject);
    procedure btnLocate3DeleteClick(Sender: TObject);
    procedure btnLocatePanelRegistClick(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    ArrayLocate : Array of string;
  public
    { Public declarations }
  end;

var
  BM147: TBM147;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uGoodsDetail, uBM161;

procedure TBM147.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 11] then Format.Format := '#,##0';
end;

procedure TBM147.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 5..10, 12..14] then ExportCellAsString := True;
  if GridCol in [4, 11] then ExportCellAsString := False;
end;

procedure TBM147.btnCancelClick(Sender: TObject);
begin
  ChangePanel.Visible := False;
end;

procedure TBM147.btnChangeCallClick(Sender: TObject);
var
  i : integer;
begin
  if grdDetail.Cells[1, 1] = '' then Exit;

  ChangePanel.Top := 77;
  ChangePanel.Left := 395;
  ChangePanel.Visible := True;
  grdCode1.SearchFooter.Visible := False;
  GridClear(grdCode1);
  try
    SQLText := 'select branchcode, locate_code, (stand_info||''       ''||section_name) as stand_info, layer_name '
             + 'from locate_base '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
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
          Cells[2, i] := FieldByName('layer_name').AsString;
          Next;
        end;
        EndUpdate;
        Row := 1;
      end else begin
        RowCount := 2;
      end;
    end;
  finally
    grdCode1.SearchFooter.Visible := True;
  end;
  grdCode1.SetFocus;
end;

procedure TBM147.btnChangeClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  grdDetail.UnHideColumns(12, 14);
  dm1.OraSession1.StartTransaction;
  try
    with grdDetail do begin
      for i := 1 to RowCount-2 do begin
        GetCheckBoxState(8, i, Allow);
        if Allow then begin
          BeginUpdate;
          Cells[7, i] := grdCode1.Cells[1, grdCode1.Row];
          SetCheckBoxState(8, i, False);
          Cells[13, i] := grdCode1.Cells[0, grdCode1.Row];
          EndUpdate;

          SQLText := 'select * from locate_goods '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and goodscode = ''' + Cells[12, i] + ''' ';
          with dm1.OraQuery6 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount = 0 then begin
              SQLText := 'insert into locate_goods (branchcode, goodscode, locate1_code) '
                       + 'values ('
                       + ' ''' + MainForm.UserBranchCode + ''', '
                       + ' ''' + Cells[12, i] + ''', '
                       + ' ''' + Cells[13, i] + ''') ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end else begin
              if (Cells[13, i] = FieldByName('locate1_code').AsString) or
                 (Cells[13, i] = FieldByName('locate2_code').AsString) or
                 (Cells[13, i] = FieldByName('locate3_code').AsString) then begin
                //--
              end else begin
                if FieldByName('locate1_code').AsString = '' then begin
                  SQLText := 'update locate_goods set '
                           + ' locate1_code = ''' + Cells[13, i] + ''' '
                           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                           + '  and goodscode = ''' + Cells[12, i] + ''' ';
                end else if FieldByName('locate2_code').AsString = '' then begin
                  SQLText := 'update locate_goods set '
                           + ' locate2_code = ''' + Cells[13, i] + ''' '
                           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                           + '  and goodscode = ''' + Cells[12, i] + ''' ';
                end else begin
                  SQLText := 'update locate_goods set '
                           + ' locate3_code = ''' + Cells[13, i] + ''' '
                           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                           + '  and goodscode = ''' + Cells[12, i] + ''' ';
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
      SetFocus;
    end;
    grdDetail.HideColumns(12, 14);

    Application.MessageBox('위치분류를 변경하였습니다.', '확인', MB_OK);
    btnCancel.OnClick(Self);
  except
    grdDetail.HideColumns(12, 14);
    dm1.OraSession1.Rollback;
    Application.MessageBox('위치분류 변경에 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM147.btnClearClick(Sender: TObject);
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

  edtGoodsName.SetFocus;
end;

procedure TBM147.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM147.btnDeleteCallClick(Sender: TObject);
var
  i : integer;
  xLocate1Code, xLocate2Code, xLocate3Code : string;
  zLocate1Code, zLocate2Code, zLocate3Code : string;
  Allow : Boolean;
begin
  if Application.MessageBox('위치분류를 삭제하시겠습니까?', '확인', MB_YESNO)= IDNO then Exit;

  Screen.Cursor := crSQLWait;
  grdDetail.UnHideColumns(12, 14);
  dm1.OraSession1.StartTransaction;
  try
    with grdDetail do begin
      for i := 1 to RowCount-2 do begin
        GetCheckBoxState(8, i, Allow);
        if Allow then begin
          BeginUpdate;
          Cells[7, i] := '';
          SetCheckBoxState(8, i, False);
          Cells[13, i] := '';
          EndUpdate;

          SQLText := 'select * from locate_goods '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and goodscode = ''' + Cells[12, i] + ''' ';
          with dm1.OraQuery6 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount = 1 then begin
              xLocate1Code := FieldByName('locate1_code').AsString;
              xLocate2Code := FieldByName('locate2_code').AsString;
              xLocate3Code := FieldByName('locate3_code').AsString;

              if chkbxLocate.Checked then begin
                if xLocate3Code = ArrayLocate[cmbbxLocate.ItemIndex] then xLocate3Code := '';
                if xLocate2Code = ArrayLocate[cmbbxLocate.ItemIndex] then xLocate2Code := '';
                if xLocate1Code = ArrayLocate[cmbbxLocate.ItemIndex] then xLocate1Code := '';
              end else begin
                xLocate3Code := '';
                xLocate2Code := '';
                xLocate1Code := '';
              end;

              if xLocate1Code = '' then begin
                zLocate3Code := '';
                zLocate2Code := xLocate3Code;
                zLocate1Code := xLocate2Code;
              end else begin
                zLocate1Code := xLocate1Code;
              end;
              if xLocate2Code = '' then begin
                zLocate3Code := '';
                zLocate2Code := xLocate3Code;
              end else begin
                zLocate2Code := xLocate2Code;
              end;
              zLocate3Code := xLocate3Code;

              SQLText := 'update locate_goods set '
                       + ' locate1_code = ''' + zLocate1Code + ''', '
                       + ' locate2_code = ''' + zLocate2Code+ ''', '
                       + ' locate3_code = ''' + zLocate3Code + ''' '
                       + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                       + '  and goodscode = ''' + Cells[12, i] + ''' ';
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
    end;
    dm1.OraSession1.Commit;

    with grdDetail do begin
      BeginUpdate;
      for i := 1 to RowCount-2 do begin
        GetCheckBoxState(8, i, Allow);
        if Allow then SetCheckBoxState(8, i, False);
      end;
      EndUpdate;
      SetFocus;
    end;
    grdDetail.HideColumns(12, 14);

    Application.MessageBox('위치분류를 삭제하였습니다.', '확인', MB_OK);
    btnCancel.OnClick(Self);
  except
    grdDetail.HideColumns(12, 14);
    dm1.OraSession1.Rollback;
    Application.MessageBox('위치분류 삭제에 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM147.btnDetail1CloseClick(Sender: TObject);
begin
  DetailPanel.Enabled := True;
  grdDetail.SetFocus;
end;

procedure TBM147.btnSelectCancelClick(Sender: TObject);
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

procedure TBM147.btnExcelClick(Sender: TObject);
begin
  if grdDetail.Cells[1, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  grdDetail.UnHideColumns(12, 14);
  ExcelExport2(grdDetail, AdvGridExcelIO1, '위치분류현황');
  grdDetail.HideColumns(12, 14);
  grdDetail.SetFocus;
end;

procedure TBM147.btnFindClick(Sender: TObject);
var
  i, n : integer;
  CodeFlag : TCodeFlag;
  xOncate1Code, FOncate2Code, TOncate2Code, xLocateCode : string;
  FromDate, ToDate : string;
  GoodsNameText, TrimMaskString1, TrimMaskString2 : string;
begin
  edtGoodsName.Text := TrimMASK(edtGoodsName.Text);
  edtPubName.Text := TrimMASK(edtPubName.Text);
  edtWriter.Text := TrimMASK(edtWriter.Text);

  TrimMaskString1 := StringReplace(TrimMask(edtGoodsName.Text),'''','''''',[rfReplaceAll]);
  TrimMaskString2 := StringReplace(edtGoodsName.Text,'''','''''',[rfReplaceAll]);

  if (Length(edtGoodsName.Text) = 0) and (Length(edtPubName.Text) = 0) and (Length(edtWriter.Text) = 0) and
    not (chkbxOncate.Checked) and not (chkbxDate.Checked) and not (chkbxLocate.Checked) then begin
    Application.MessageBox('검색 조건을 입력하세요!', '확인', MB_OK);
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, g.writer, g.price, '
             + '  o1.oncate1_name, o2.oncate2_name, nvl(lg.layer_name, '''') as layer_name, '
             + '  nvl(lg.stand1_info, '''') as locate_name1, nvl(lg.stand2_info, '''') as locate_name2, '
             + '  nvl(lg.stand3_info, '''') as locate_name3, g.oncate1_code, g.oncate2_code, g.pub_date, '
             + '  nvl(sm.last_orderdate,'''') as last_orderdate, nvl(sm.last_saledate,'''') as last_saledate, '
             + '  nvl(ss.stock_ea, 0) as stock_ea '
             + 'from goods g, pub p, onlinecategory1 o1, onlinecategory2 o2, '
             + '  (select goodscode, max(layer_name) as layer_name, max(stand1_info) as stand1_info, max(stand2_info) as stand2_info, max(stand3_info) as stand3_info '
             + '   from '
             + '    (select lg.goodscode, lb.layer_name, '
             + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand1_info, '
             + '       '''' as  stand2_info, '''' as  stand3_info '
             + '     from locate_base lb, locate_goods lg '
             + '     where lb.branchcode = lg.branchcode '
             + '       and lb.locate_code = lg.locate1_code '
             + '       and lg.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    if chkbxLocate.Checked then begin
      xLocateCode := ArrayLocate[cmbbxLocate.ItemIndex];
      SQLText := SQLText
             + '       and lg.locate1_code = ''' + xLocateCode + ''' ';
    end;
    SQLText := SQLText
             + '    union all '
             + '     select lg.goodscode, '''' as layer_name, '''' as stand1_info, '
             + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand2_info, '
             + '      '''' as  stand3_info '
             + '     from locate_base lb, locate_goods lg '
             + '     where lb.branchcode = lg.branchcode '
             + '       and lb.locate_code = lg.locate2_code '
             + '       and lg.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    if chkbxLocate.Checked then begin
      xLocateCode := ArrayLocate[cmbbxLocate.ItemIndex];
      SQLText := SQLText
             + '      and lg.locate2_code = ''' + xLocateCode + ''' ';
    end;
    SQLText := SQLText
             + '    union all '
             + '     select lg.goodscode, '''' as layer_name, '''' as  stand1_info, '''' as  stand2_info, '
             + '      (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand3_info '
             + '     from locate_base lb, locate_goods lg '
             + '     where lb.branchcode = lg.branchcode '
             + '       and lb.locate_code = lg.locate3_code '
             + '       and lg.branchcode = ''' + MainForm.UserBranchCode + ''' ';
    if chkbxLocate.Checked then begin
      xLocateCode := ArrayLocate[cmbbxLocate.ItemIndex];
      SQLText := SQLText
             + '       and lg.locate3_code = ''' + xLocateCode + ''' ';
    end;
    SQLText := SQLText
             + '    ) '
             + '  group by goodscode) lg, '
             + ' (select * from stockmanage where branchcode = ''' + MainForm.UserBranchCode + ''') sm, '
             + ' (select goodscode, sum(commit_ea+sellout_ea+cashbuy_ea) as stock_ea '
             + '  from stock '
             + '  where branchcode = ''' + MainForm.UserBranchCode + ''' ';
    if chkbxStockZero.Checked then begin
      SQLtext := SQLText
             + '    and (commit_ea+sellout_ea+cashbuy_ea) <> 0 '
    end;
    SQLText := SQLText
             + '  group by goodscode) ss '
             + 'where g.pubcode = p.pubcode ';
    if chkbxLocate.Checked then begin
      SQLText := SQLText
             + '  and g.goodscode = lg.goodscode ';
    end else begin
      SQLText := SQLText
             + '  and g.goodscode = lg.goodscode(+) ';
    end;
    SQLText := SQLText
             + '  and g.goodscode = sm.goodscode(+) ';
    if chkbxStockZero.Checked then begin
      SQLtext := SQLText
             + '  and g.goodscode = ss.goodscode '
    end else begin
      SQLtext := SQLText
             + '  and g.goodscode = ss.goodscode(+) '
    end;
    SQLText := SQLText
             + '  and g.book_or_not = ''1'' '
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
        cd_Name : SQLText := SQLText //--+ '  and g.name like ''%' + edtGoodsName.Text + '%'' ';
                           + '  and (replace(g.name,'' '','''') like ''%' + TrimMaskString1 + '%'' or g.name like ''%' + TrimMaskString2 + '%'') ';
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
      xOncate1Code := Format('%2.2d', [Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])]);
      if cmbbxOncate2.ItemIndex = 0 then begin
        FOncate2Code := '00';
        TOncate2Code := '99';
      end else begin
        FOncate2Code := Format('%2.2d', [Integer(cmbbxOncate2.Items.Objects[cmbbxOncate2.ItemIndex])]);
        TOncate2Code := Format('%2.2d', [Integer(cmbbxOncate2.Items.Objects[cmbbxOncate2.ItemIndex])]);
      end;
      SQLText := SQLText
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
             + '  and g.goodscode = lg.goodscode(+) '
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
            for i := 1 to RecordCount do begin
              InsertRows(1,1);
              Cells[0,  1] := IntToStr(1);
              Cells[1,  1] := FieldByName('goodsname').AsString;
              Cells[2,  1] := FieldByName('pubname').AsString;
              Cells[3,  1] := FieldByName('writer').AsString;
              Floats[4, 1] := FieldByName('price').AsFloat;
              Cells[5,  1] := FieldByName('oncate2_name').AsString;
              Cells[6,  1] := FieldByName('layer_name').AsString;

              Cells[7,  1] := FieldByName('locate_name1').AsString;
              if FieldByName('locate_name2').AsString <> '' then begin
                Cells[7, 1] := Cells[7, 1] + ' , ' + FieldByName('locate_name2').AsString;
              end;
              if FieldByName('locate_name3').AsString <> '' then begin
                Cells[7, 1] := Cells[7, 1] + ' , ' + FieldByName('locate_name3').AsString;
              end;

              AddCheckBox(8, 1, False, False);
              Cells[9,  1] := '';
              if Length(FieldByName('last_orderdate').AsString) <> 0 then begin
                Cells[9, 1] := Copy(FieldByName('last_orderdate').AsString,1,4) + '-'
                             + Copy(FieldByName('last_orderdate').AsString,5,2) + '-'
                             + Copy(FieldByName('last_orderdate').AsString,7,2);
              end;
              Cells[10, 1] := '';
              if Length(FieldByName('last_saledate').AsString) <> 0 then begin
                Cells[10, 1] := Copy(FieldByName('last_saledate').AsString,1,4) + '-'
                              + Copy(FieldByName('last_saledate').AsString,5,2) + '-'
                              + Copy(FieldByName('last_saledate').AsString,7,2);
              end;
              Floats[11,1] := FieldByName('stock_ea').AsCurrency;

              Cells[12, 1] := FieldByName('goodscode').AsString;
              Cells[14, 1] := FieldByName('barcode').AsString;
              //--Cells[13, 1] := FieldByName('locate_code').AsString;
              Next;
            end;
            EndUpdate;
            AutoNumberCol(0);
            for i := 0 to 11 do Cells[i, RowCount-1] := '';
            Cells[1, RowCount-1] := '도서종수 : ' + Add_Comma(IntTostr(RowCount-2)) + ' 종';
            FloatingFooter.Invalidate;
            Row := 1;  //--RowCount-2;
            Exit;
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

          Cells[7,  i+n] := FieldByName('locate_name1').AsString;
          if FieldByName('locate_name2').AsString <> '' then begin
            Cells[7, i+n] := Cells[7, i+n] + ' , ' + FieldByName('locate_name2').AsString;
          end;
          if FieldByName('locate_name3').AsString <> '' then begin
            Cells[7, i+n] := Cells[7, i+n] + ' , ' + FieldByName('locate_name3').AsString;
          end;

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
          Cells[14, i+n] := FieldByName('barcode').AsString;
          //--Cells[13, i+n] := FieldByName('locate_code').AsString;
          Next;
        end;
        EndUpdate;
        AutoNumberCol(0);
        for i := 0 to 11 do Cells[i, RowCount-1] := '';
        Cells[1, RowCount-1] := '도서종수 : ' + Add_Comma(IntTostr(RowCount-2)) + ' 종';
        FloatingFooter.Invalidate;
        Row := 1;
      end else begin
        //--GridClear(grdDetail);
        //--RowCount := 3;
        Screen.Cursor := crDefault;
        Application.MessageBox('조회하신 도서가 존재하지 않습니다.', '확인', MB_OK);
      end;
    end;
  finally
    if Length(edtGoodsName.Text) <> 0 then begin
      edtGoodsName.SetFocus;
    end else begin
      grdDetail.SetFocus;
    end;
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM147.btnGoodsDetailClick(Sender: TObject);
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

procedure TBM147.btnLocate1DeleteClick(Sender: TObject);
begin
  edtLocate1Code.Text := edtLocate2Code.Text;
  edtLocate1Name.Text := edtLocate2Name.Text;
  edtLocate2Code.Text := edtLocate3Code.Text;
  edtLocate2Name.Text := edtLocate3Name.Text;
  edtLocate3Code.Text := '';
  edtLocate3Name.Text := '';

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'select * from locate_goods '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        SQLText := 'insert into locate_goods (branchcode, goodscode, locate1_code, locate2_code, locate3_code) '
                 + ' values('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + edtLocateGoodscode.Text + ''', '
                 + ' ''' + edtLocate1Code.Text + ''', '
                 + ' ''' + edtLocate2Code.Text + ''', '
                 + ' ''' + edtLocate3Code.Text + ''')';
      end else begin
        SQLText := 'update locate_goods set '
                 + '  locate1_code = ''' + edtLocate1Code.Text + ''', '
                 + '  locate2_code = ''' + edtLocate2Code.Text + ''', '
                 + '  locate3_code = ''' + edtLocate3Code.Text + ''' '
                 + 'where branchcode = ''' + MainForm.UserBranchCode  + ''' '
                 + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
      end;
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
    dm1.OraSession1.Commit;
  except
    dm1.OraSession1.Rollback;
  end;
end;

procedure TBM147.btnLocate2DeleteClick(Sender: TObject);
begin
  edtLocate2Code.Text := edtLocate3Code.Text;
  edtLocate2Name.Text := edtLocate3Name.Text;
  edtLocate3Code.Text := '';
  edtLocate3Name.Text := '';

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'select * from locate_goods '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        SQLText := 'insert into locate_goods (branchcode, goodscode, locate1_code, locate2_code, locate3_code) '
                 + ' values('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + edtLocateGoodscode.Text + ''', '
                 + ' ''' + edtLocate1Code.Text + ''', '
                 + ' ''' + edtLocate2Code.Text + ''', '
                 + ' ''' + edtLocate3Code.Text + ''')';
      end else begin
        SQLText := 'update locate_goods set '
                 + '  locate1_code = ''' + edtLocate1Code.Text + ''', '
                 + '  locate2_code = ''' + edtLocate2Code.Text + ''', '
                 + '  locate3_code = ''' + edtLocate3Code.Text + ''' '
                 + 'where branchcode = ''' + MainForm.UserBranchCode  + ''' '
                 + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
      end;
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
    dm1.OraSession1.Commit;
  except
    dm1.OraSession1.Rollback;
  end;
end;

procedure TBM147.btnLocate3DeleteClick(Sender: TObject);
begin
  edtLocate3Code.Text := '';
  edtLocate3Name.Text := '';

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'select * from locate_goods '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        SQLText := 'insert into locate_goods (branchcode, goodscode, locate1_code, locate2_code, locate3_code) '
                 + ' values('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + edtLocateGoodscode.Text + ''', '
                 + ' ''' + edtLocate1Code.Text + ''', '
                 + ' ''' + edtLocate2Code.Text + ''', '
                 + ' ''' + edtLocate3Code.Text + ''')';
      end else begin
        SQLText := 'update locate_goods set '
                 + '  locate1_code = ''' + edtLocate1Code.Text + ''', '
                 + '  locate2_code = ''' + edtLocate2Code.Text + ''', '
                 + '  locate3_code = ''' + edtLocate3Code.Text + ''' '
                 + 'where branchcode = ''' + MainForm.UserBranchCode  + ''' '
                 + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
      end;
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
    dm1.OraSession1.Commit;
  except
    dm1.OraSession1.Rollback;
  end;
end;

procedure TBM147.btnLocateChangeClick(Sender: TObject);
begin
  edtLocateGoodscode.Text := grdDetail.Cells[12, grdDetail.Row];
  lblGoodsName.Caption := '도서명 : ' + grdDetail.Cells[1, grdDetail.Row];
  lblPubName.Caption := '출판사 : ' + grdDetail.Cells[2, grdDetail.Row];
  lblGoodsPrice.Caption := '정 가 : ' + grdDetail.Cells[4, grdDetail.Row];


  SQLText := 'select * from locate_goods '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and goodscode = ''' + grdDetail.Cells[12, grdDetail.Row] + ''' ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      edtLocate1Code.Text := '';
      edtLocate2Code.Text := '';
      edtLocate3Code.Text := '';
      edtLocate1Name.Text := '';
      edtLocate2Name.Text := '';
      edtLocate3Name.Text := '';
      lblLayerName1.Caption := '';
      lblLayerName2.Caption := '';
      lblLayerName3.Caption := '';
    end else begin
      edtLocate1Code.Text := dm1.OraQuery6.FieldByName('locate1_code').AsString;
      edtLocate2Code.Text := dm1.OraQuery6.FieldByName('locate2_code').AsString;
      edtLocate3Code.Text := dm1.OraQuery6.FieldByName('locate3_code').AsString;
      edtLocate1Name.Text := '';
      edtLocate2Name.Text := '';
      edtLocate3Name.Text := '';
      lblLayerName1.Caption := '';
      lblLayerName2.Caption := '';
      lblLayerName3.Caption := '';

      if edtLocate1Code.Text <> '' then begin
        SQLText := 'select * from locate_base '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and locate_code = ''' + edtLocate1Code.Text + ''' ';
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            edtLocate1Name.Text := FieldByName('stand_info').AsString;
            lblLayerName1.Caption := FieldByName('layer_name').AsString;
          end;
        end;
      end;
      if edtLocate2Code.Text <> '' then begin
        SQLText := 'select * from locate_base '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and locate_code = ''' + edtLocate2Code.Text + ''' ';
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            edtLocate2Name.Text := FieldByName('stand_info').AsString;
            lblLayerName2.Caption := FieldByName('layer_name').AsString;
          end;
        end;
      end;
      if edtLocate3Code.Text <> '' then begin
        SQLText := 'select * from locate_base '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and locate_code = ''' + edtLocate3Code.Text + ''' ';
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            edtLocate3Name.Text := FieldByName('stand_info').AsString;
            lblLayerName3.Caption := FieldByName('layer_name').AsString;
          end;
        end;
      end;
    end;
  end;

  LocateChangePanel.Top := 100;
  LocateChangePanel.Left := 410;
  LocateChangePanel.Visible := True;
  edtLocate1Code.SetFocus;
end;

procedure TBM147.btnLocatePanelCancelClick(Sender: TObject);
begin
  LocateChangePanel.Visible := False;
  grdDetail.SetFocus;
end;

procedure TBM147.btnLocatePanelRegistClick(Sender: TObject);
begin
  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'select * from locate_goods '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        SQLText := 'insert into locate_goods (branchcode, goodscode, locate1_code, locate2_code, locate3_code) '
                 + ' values('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + edtLocateGoodscode.Text + ''', '
                 + ' ''' + edtLocate1Code.Text + ''', '
                 + ' ''' + edtLocate2Code.Text + ''', '
                 + ' ''' + edtLocate3Code.Text + ''')';
      end else begin
        SQLText := 'update locate_goods set '
                 + '  locate1_code = ''' + edtLocate1Code.Text + ''', '
                 + '  locate2_code = ''' + edtLocate2Code.Text + ''', '
                 + '  locate3_code = ''' + edtLocate3Code.Text + ''' '
                 + 'where branchcode = ''' + MainForm.UserBranchCode  + ''' '
                 + '  and goodscode = ''' + edtLocateGoodscode.Text + ''' ';
      end;
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('위치분류가 등록되었습니다.', '확인', mb_OK);
    btnLocatePanelCancel.OnClick(Self);

    //--lblLocation.Caption := '';
    SQLText := 'select goodscode, max(layer_name) as layer_name, max(stand1_info) as stand1_info, max(stand2_info) as stand2_info, max(stand3_info) as stand3_info '
             + 'from '
             + ' (select lg.goodscode, lb.layer_name, '
             + '    (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand1_info, '
             + '    '''' as  stand2_info, '''' as  stand3_info '
             + '  from locate_base lb, locate_goods lg '
             + '  where lb.branchcode = lg.branchcode '
             + '    and lb.locate_code = lg.locate1_code '
             + '    and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    and lg.goodscode = ''' + grdDetail.Cells[12, grdDetail.Row] + ''' '
             + ' union all '
             + '  select lg.goodscode, '''' as layer_name, '''' as stand1_info, '
             + '    (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand2_info, '
             + '    '''' as  stand3_info '
             + '  from locate_base lb, locate_goods lg '
             + '  where lb.branchcode = lg.branchcode '
             + '    and lb.locate_code = lg.locate2_code '
             + '    and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    and lg.goodscode = ''' + grdDetail.Cells[12, grdDetail.Row] + ''' '
             + ' union all '
             + '  select lg.goodscode, '''' as layer_name, '''' as  stand1_info, '''' as  stand2_info, '
             + '    (''[''||lb.section_code||To_Number(lb.stand_code)||''-''||To_Number(lb.layer_no)||''-''||To_Number(lb.layer_sort)||'']  ''||lb.layer_name) as stand3_info '
             + '  from locate_base lb, locate_goods lg '
             + '  where lb.branchcode = lg.branchcode '
             + '    and lb.locate_code = lg.locate3_code '
             + '    and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '    and lg.goodscode = ''' + grdDetail.Cells[12, grdDetail.Row] + ''' '
             + ' ) '
             + 'group by goodscode ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        grdDetail.BeginUpdate;
        grdDetail.Cells[7, grdDetail.Row] := FieldByName('stand1_info').AsString;
        if FieldByName('stand2_info').AsString <> '' then begin
          grdDetail.Cells[7, grdDetail.Row] := grdDetail.Cells[7, grdDetail.Row] + ' , ' + FieldByName('stand2_info').AsString;
        end;
        if FieldByName('stand3_info').AsString <> '' then begin
          grdDetail.Cells[7, grdDetail.Row] := grdDetail.Cells[7, grdDetail.Row] + ' , ' + FieldByName('stand3_info').AsString;
        end;
        grdDetail.endUpdate;
      end else begin
        grdDetail.BeginUpdate;
        grdDetail.Cells[7, grdDetail.Row] := '';
        grdDetail.endUpdate;
      end;
    end;
  except
    dm1.OraSession1.Rollback;
  end;
end;

procedure TBM147.btnSelectClick(Sender: TObject);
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

procedure TBM147.chkbxDateClick(Sender: TObject);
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

procedure TBM147.chkbxLocateClick(Sender: TObject);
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
               + 'order by locate_code ';
      with dm1.OraQuery4 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        cmbbxLocate.Clear;
        SetLength(ArrayLocate, RecordCount);
        if RecordCount <> 0 then begin
          for i := 0 to RecordCount-1 do begin
            cmbbxLocate.Items.AddObject(FieldByName('stand_info').AsString, TObject(FieldByName('locate_code').AsString));
            ArrayLocate[i] := FieldByName('locate_code').AsString;
            Next;
          end;
        end;
        cmbbxLocate.ItemIndex := 0;
      end;
    finally
      //--cmbbxLocate.OnChange(Self);
    end;
  end else begin
    cmbbxLocate.ItemIndex := -1;
    cmbbxLocate.Enabled := False;
  end;
end;

procedure TBM147.chkbxOncateClick(Sender: TObject);
var
  i : integer;
begin
  if chkbxOncate.Checked then begin
    cmbbxOncate1.Enabled := True;
    cmbbxOncate2.Enabled := True;
    cmbbxOncate1.ItemIndex := -1;
    cmbbxOncate2.ItemIndex := -1;
    try
      SQLText := 'select oncate1_code, oncate1_name, decode(oncate_kind, ''1'', ''도서'', ''도서외'') kind '
               + 'from onlinecategory1 '
               + 'where oncate_kind = ''1'' '
               + 'order by oncate_kind, oncate1_code ';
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

procedure TBM147.cmbbxOncate1Change(Sender: TObject);
var
  i : integer;
begin
  try
    SQLText := 'select oncate1_code, oncate2_code, oncate2_name '
             + 'from onlinecategory2 '
             + 'where oncate_kind = ''1'' '
             + '  and oncate1_code = ' + IntToStr(Integer(cmbbxOncate1.Items.Objects[cmbbxOncate1.ItemIndex])) + ' '
             + 'order by oncate_kind, oncate1_code, oncate2_code ';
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

procedure TBM147.cmbbxOncate1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM147.edtGoodsNameKeyPress(Sender: TObject; var Key: Char);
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

procedure TBM147.edtLocate1CodeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Length(Trim(edtLocate1Name.Text)) = 0 then begin
      SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and locate_code = ''' + edtLocate1Code.Text + ''' ';
      with dm1.OraQuery6 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtLocate1Name.Text := FieldByName('stand_info').AsString;
          lblLayerName1.Caption := FieldByName('layer_name').AsString;
        end else begin
          edtLocate1Name.Text := '';
          lblLayerName1.Caption := '';
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM147.edtLocate1CodeKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Length(edtLocate1Code.Text) = 8 then begin
    SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and locate_code = ''' + edtLocate1Code.Text + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtLocate1Name.Text := FieldByName('stand_info').AsString;
        lblLayerName1.Caption := FieldByName('layer_name').AsString;
        Keybd_Event(VK_Return, 0, 0, 0);
      end else begin
        edtLocate1Name.Text := '';
        lblLayerName1.Caption := '';
      end;
    end;
  end;
end;

procedure TBM147.edtLocate2CodeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Length(Trim(edtLocate2Name.Text)) = 0 then begin
      SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and locate_code = ''' + edtLocate2Code.Text + ''' ';
      with dm1.OraQuery6 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtLocate2Name.Text := FieldByName('stand_info').AsString;
          lblLayerName2.Caption := FieldByName('layer_name').AsString;
        end else begin
          edtLocate2Name.Text := '';
          lblLayerName2.Caption := '';
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM147.edtLocate2CodeKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Length(edtLocate2Code.Text) = 8 then begin
    SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and locate_code = ''' + edtLocate2Code.Text + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtLocate2Name.Text := FieldByName('stand_info').AsString;
        lblLayerName2.Caption := FieldByName('layer_name').AsString;
        Keybd_Event(VK_Return, 0, 0, 0);
      end else begin
        edtLocate2Name.Text := '';
        lblLayerName2.Caption := '';
      end;
    end;
  end;
end;

procedure TBM147.edtLocate3CodeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Length(Trim(edtLocate3Name.Text)) = 0 then begin
      SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and locate_code = ''' + edtLocate3Code.Text + ''' ';
      with dm1.OraQuery6 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtLocate3Name.Text := FieldByName('stand_info').AsString;
          lblLayerName3.Caption := FieldByName('layer_name').AsString;
        end else begin
          edtLocate3Name.Text := '';
          lblLayerName3.Caption := '';
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM147.edtLocate3CodeKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Length(edtLocate3Code.Text) = 8 then begin
    SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and locate_code = ''' + edtLocate3Code.Text + ''' ';
    with dm1.OraQuery6 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtLocate3Name.Text := FieldByName('stand_info').AsString;
        lblLayerName3.Caption := FieldByName('layer_name').AsString;
        Keybd_Event(VK_Return, 0, 0, 0);
      end else begin
        edtLocate3Name.Text := '';
        lblLayerName3.Caption := '';
      end;
    end;
  end;
end;

procedure TBM147.edtPubNameKeyPress(Sender: TObject; var Key: Char);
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

procedure TBM147.edtWriterKeyPress(Sender: TObject; var Key: Char);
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

procedure TBM147.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM147.FormCreate(Sender: TObject);
begin
  grdDetail.HideColumns(12, 14);
  with grdDetail do begin
    AddCheckBoxColumn(8);
    AddCheckBox(8, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
end;

procedure TBM147.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
    VK_F7 : btnClearClick(Self);
  end;
end;

procedure TBM147.FormShow(Sender: TObject);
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
  chkbxStockZero.Checked := False;

  edtGoodsName.SetFocus;
end;

procedure TBM147.grdCode1DblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnChange.OnClick(Self);
end;

procedure TBM147.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 8 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM147.grdDetailCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..7, 9..11] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM147.grdDetailClickSort(Sender: TObject; ACol: Integer);
begin
  with grdDetail do begin
    UnHideColumns(12, 14);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(12, 14);
    AutoNumberCol(0);
  end;
end;

procedure TBM147.grdDetailDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  if ARow = 0 then Exit;

  ARow := grdDetail.Row;
  grdDetail.SetCheckBoxState(8, ARow, True);
  //--btnChangeCall.OnClick(Self);
  btnLocateChange.OnClick(Self);
end;

procedure TBM147.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 8, 9, 10]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 11]) then HAlign := taRightJustify;
end;

procedure TBM147.grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol = 7) and (ARow > 0) then ABrush.Color := $00F0D9BB;
end;

procedure TBM147.grdDetailGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..3, 5..7, 11 : AStyle := ssAlphabetic;
          4, 9, 10 : AStyle := ssFinancial;
  end;
end;

procedure TBM147.N1Click(Sender: TObject);
var
  iRow : integer;
begin
  iRow := grdDetail.Row;
  BM161 := TBM161.Create(self);
  try
    BM161.FormStyle := fsNormal;
    BM161.Visible := False;
    BM161.edtFindPubName.Text := grdDetail.Cells[2, iRow];
    BM161.edtFindGoodsName.Text := grdDetail.Cells[1, iRow];
    BM161.ShowModal;
  finally
    BM161.free;
    grdDetail.SetFocus;
  end;
end;

procedure TBM147.N3Click(Sender: TObject);
var
  iRow : integer;
begin
  iRow := grdDetail.Row;
  grdDetail.SetCheckBoxState(8, iRow, True);
  btnLocateChange.OnClick(Self);
end;

end.
