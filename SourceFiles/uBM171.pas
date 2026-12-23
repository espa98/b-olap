unit uBM171;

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
  TBM171 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnRegistEvent: TLMDButton;
    btnOrdeBiz: TLMDButton;
    btnEventDelete: TLMDButton;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label33: TLabel;
    GroupBox1: TGroupBox;
    rbKind1: TRadioButton;
    rbKind2: TRadioButton;
    edtFindPubName: TEdit;
    GroupBox2: TGroupBox;
    Label52: TLabel;
    edtFindGoodsName: TEdit;
    btnFind: TLMDButton;
    EventModifyPanel: TLMDSimplePanel;
    Label43: TLabel;
    lblCaption: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Panel1: TPanel;
    btnEventModify: TButton;
    btnEventModifyCancel: TButton;
    edtEventPrice: TEdit;
    Label54: TLabel;
    chkbxOnCate: TCheckBox;
    combxOncate1: TComboBox;
    Label63: TLabel;
    combxOncate2: TComboBox;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    btnPartSelect: TLMDButton;
    btnPartSelectCancel: TLMDButton;
    Label8: TLabel;
    Label9: TLabel;
    edtEventRate: TEdit;
    dtpEventFromDate: TDateTimePicker;
    dtpEventToDate: TDateTimePicker;
    Label4: TLabel;
    Label6: TLabel;
    chkbxEvent1: TCheckBox;
    chkbxEvent2: TCheckBox;
    MileageModifyPanel: TLMDSimplePanel;
    Label7: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    Panel2: TPanel;
    btnMileageModify: TButton;
    btnMileageModifyCancel: TButton;
    edtMileageRate: TEdit;
    dtpMileageFromDate: TDateTimePicker;
    dtpMileageToDate: TDateTimePicker;
    btnRegistMileage: TLMDButton;
    btnEventFind: TLMDButton;
    btnMileageFind: TLMDButton;
    rbKind3: TRadioButton;
    rbKind4: TRadioButton;
    btnCancel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcelLoad: TLMDButton;
    OpenDialog1: TOpenDialog;
    ExcelLoadGrid: TAdvStringGrid;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure chkbxOnCateClick(Sender: TObject);
    procedure combxOncate1Change(Sender: TObject);
    procedure rbKind1Click(Sender: TObject);
    procedure rbKind2Click(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure btnPartSelectCancelClick(Sender: TObject);
    procedure btnPartSelectClick(Sender: TObject);
    procedure btnOrdeBizClick(Sender: TObject);
    procedure btnEventDeleteClick(Sender: TObject);
    procedure btnRegistEventClick(Sender: TObject);
    procedure chkbxEvent1Click(Sender: TObject);
    procedure chkbxEvent2Click(Sender: TObject);
    procedure btnEventModifyCancelClick(Sender: TObject);
    procedure btnEventModifyClick(Sender: TObject);
    procedure edtEventRateExit(Sender: TObject);
    procedure edtEventPriceExit(Sender: TObject);
    procedure btnRegistMileageClick(Sender: TObject);
    procedure edtMileageRateExit(Sender: TObject);
    procedure btnMileageModifyClick(Sender: TObject);
    procedure btnMileageModifyCancelClick(Sender: TObject);
    procedure edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindGoodsNameEnter(Sender: TObject);
    procedure edtFindPubNameEnter(Sender: TObject);
    procedure btnEventFindClick(Sender: TObject);
    procedure btnMileageFindClick(Sender: TObject);
    procedure grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure btnCancelClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelLoadClick(Sender: TObject);
  private
    { Private declarations }
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM171: TBM171;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM171.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4] then Format.Format := '#,##0';
end;

procedure TBM171.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..3, 5..11] then ExportCellAsString := True;
  if GridCol in [4] then ExportCellAsString := False;
end;

procedure TBM171.btnCancelClick(Sender: TObject);
begin
  GridClear(grdMain);
  grdMain.RowCount := 3;
  edtFindGoodsName.SetFocus;
end;

procedure TBM171.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM171.btnEventDeleteClick(Sender: TObject);
var
  i : integer;
  xGoodsCode : string;
  tmpModify, tmpBool : Boolean;
begin
  if grdMain.Cells[2,2] = '' then Exit;

  if Application.MessageBox('상품행사 강제취소 입니다. 취소 하시겠습니까.?', '확인', MB_OKCANCEL) = IDCANCEL then Exit;

  tmpModify := False;
  with grdMain do begin
    BeginUpdate;
    for i := 1 to RowCount-1 do begin
      GetCheckBoxState(11, i, tmpBool);
      if tmpBool then begin
        Cells[5, i] := '--';
        Cells[6, i] := '--';
        Cells[7, i] := '0';
        tmpModify := True;
      end;
      if RowSelect[i] then RowSelect[i] := False;
    end;
    EndUpdate;
  end;

  Screen.Cursor := crSQLWait;
  if tmpModify then begin
    dm1.OraSession1.StartTransaction;
    try
      with grdMain do begin
        for i := 2 to RowCount-1 do begin
          GetCheckBoxState(11, i, tmpBool);
          if tmpBool then begin
            xGoodsCode := Cells[15, i];

            //--Event
            SQLText := 'select * from event '
                     + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and goodscode = ''' + xGoodsCode + ''' ';
            with dm1.OraQuery6 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin
                SQLText := 'delete from event '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and goodscode = ''' + xGoodsCode + ''' ';
                with dm1.OraQuery10 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
              end;
            end;

            //--GoodsRate
            SQLText := 'select * from goodsrate '
                     + 'where goodscode = ''' + xGoodsCode + ''' '
                     + '  and branchcode = ''' + MainForm.UserBranchCode + ''' ';
            with dm1.OraQuery6 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin
                SQLText := 'update goodsrate set '
                         + '  event_price = 0, '
                         + '  mod_date = ''' + FormatDateTime('YYYYMMDD', Now()) + ''', '
                         + '  emp_no = ''' + MainForm.UserCode + ''' '
                         + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '   and goodscode = ''' + xGoodsCode + ''' ';
                with dm1.OraQuery10 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
              end;
            end;
          end;
          SetCheckBoxState(11, i, False);
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('상품할인 취소가 정상적으로 처리되었습니다.', '확인', MB_OK);
      grdMain.SetFocus;
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('상품할인 취소 적용이 실패하였습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM171.btnEventFindClick(Sender: TObject);
var
  i, n : integer;
  xKind : string;
  xGoodsCode, xCheckFlag : string;
  Codeflag : TCodeFlag;
begin
  xKind := '1';
  if rbKind1.Checked then xKind := '1';
  if rbKind2.Checked then xKind := '2';
  if rbKind3.Checked then xKind := '3';
  if rbKind4.Checked then xKind := '4';

  Screen.Cursor := crSQLWait;
  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, '
           + '  g.writer, g.price, e.from_date as from_date1, e.to_date as to_date1, '
           + '  e.event_rate as rate1, eg.from_date as from_date2, eg.to_date as to_date2, '
           + '  eg.event_rate1 as rate2 '
           + 'from event e, goods g, pub p, event_mileage eg '
           + 'where g.pubcode = p.pubcode '
           + '  and g.goodscode = e.goodscode '
           + '  and g.book_or_not = ''' + xKind + ''' '
           + '  and e.branchcode = ''' +  MainForm.UserBranchCode + ''' '
           + '  and e.branchcode = eg.branchcode(+) '
           + '  and e.goodscode = eg.goodscode(+) ';
  if Length(Trim(edtFindGoodsName.Text)) <> 0 then begin
    xGoodsCode := code_divergence(edtFindGoodsName.Text, CodeFlag);
    if CodeFlag = cd_ERROR then begin
      Application.MessageBox('상품코드를 정확히 입력하세요.', '확인', MB_OK);
      edtFindGoodsName.SetFocus;
      Exit;
    end;
    if CodeFlag = cd_INBOOK then begin
      SQLText := SQLText
               + ' and g.goodscode = ''' + xGoodsCode + ''' ';
    end else if CodeFlag = cd_NAME then begin
      SQLText := SQLText
               + '  and g.name like ''%' + StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]) + '%'' ';
    end else if CodeFlag = cd_MBOOKS then begin
      SQLText := SQLText
               + ' and g.barcode in ''' + xGoodsCode + ''' ';
    end else begin
      SQLText := SQLText
               + ' and g.barcode = ''' + xGoodsCode + ''' ';
    end;
  end;
  if Length(Trim(edtFindPubName.Text)) <> 0 then begin
    SQLText := SQLText
           + '  and p.name like ''%' + StringReplace(edtFindPubName.Text,'''','''''',[rfReplaceAll]) + '%'' ';
  end;
  if chkbxOnCate.Checked then begin
    SQLText := SQLText
           + '  and g.oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' ';
    if combxOncate2.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '  and g.oncate2_code = ' + IntToStr(Integer(combxOncate2.Items.Objects[combxOncate1.ItemIndex])) + ' ';
    end;
  end;
  SQLText := SQLText + 'order by goodsname, pubname ';
  with dm1.OraQuery5, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowSelect[Row] := False;

    if RecordCount > 0 then begin
      if Length(Trim(edtFindGoodsName.Text)) <> 0 then begin
        if Cells[0, 2] = '' then begin
          GridClear(grdMain);
          RowCount := RecordCount + 2;
          n := 2;
        end else begin
          RowCount := RowCount + RecordCount;
          n := RowCount - 1;
        end;
      end else begin
        GridClear(grdMain);
        RowCount := RecordCount + 2;
        n := 2;
      end;
      BeginUpdate;
      for i := n to RecordCount + n do begin
        Cells[0, i] := inttostr(i-1);
        Cells[1, i] := fieldbyname('barcode').asstring;
        Cells[2, i] := fieldbyname('goodsname').asstring;
        Cells[3, i] := fieldbyname('pubname').asstring;
        Floats[4,i] := fieldbyname('price').ascurrency;
        Cells[5, i] := copy(fieldbyname('from_date1').asstring,1,4) + '-'
                     + copy(fieldbyname('from_date1').asstring,5,2) + '-'
                     + copy(fieldbyname('from_date1').asstring,7,2);
        Cells[6, i] := copy(fieldbyname('to_date1').asstring,1,4) + '-'
                     + copy(fieldbyname('to_date1').asstring,5,2) + '-'
                     + copy(fieldbyname('to_date1').asstring,7,2);
        Floats[7,i] := fieldbyname('rate1').ascurrency;
        Cells[8, i] := copy(fieldbyname('from_date2').asstring,1,4) + '-'
                     + copy(fieldbyname('from_date2').asstring,5,2) + '-'
                     + copy(fieldbyname('from_date2').asstring,7,2);
        Cells[9, i] := copy(fieldbyname('to_date2').asstring,1,4) + '-'
                     + copy(fieldbyname('to_date2').asstring,5,2) + '-'
                     + copy(fieldbyname('to_date2').asstring,7,2);
        Cells[10,i] := fieldbyname('rate2').asstring;
        //--AddCheckBox(11, i, False, False);
        Cells[15,i] := fieldbyname('goodscode').asstring;
        Next;
      end;
      AddCheckBoxColumn(11, False, False);
      EndUpdate;
      Row := 2;
      RowSelect[Row] := True;
    end else begin
      Application.messagebox('검색된 데이타가 없습니다.', ddinformation, mb_ok);
      edtFindGoodsName.SetFocus;
    end;
  end;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM171.btnEventModifyCancelClick(Sender: TObject);
begin
  EventModifyPanel.Visible := False;
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  grdMain.SetFocus;
end;

procedure TBM171.btnEventModifyClick(Sender: TObject);
var
  i : integer;
  xGoodsCode, xPrice, xEventPrice, xEventRate : string;
  tmpModify, tmpBool : Boolean;
begin
  tmpModify := False;
  if grdMain.Cells[2, 2] = '' then Exit;

  with grdMain do begin
    BeginUpdate;
    for i := 2 to RowCount-1 do begin
      GetCheckBoxState(11, i, tmpBool);
      if tmpBool then begin
        Cells[5, i] := Copy(FormatDateTime('yyyymmdd', dtpEventFromDate.Date), 1, 4) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpEventFromDate.Date), 5, 2) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpEventFromDate.Date), 7, 2);
        Cells[6, i] := Copy(FormatDateTime('yyyymmdd', dtpEventToDate.Date), 1, 4) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpEventToDate.Date), 5, 2) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpEventToDate.Date), 7, 2);
        Cells[7, i] := edtEventRate.Text;
        tmpModify := True;
      end;
      if RowSelect[i] then RowSelect[i] := False;
    end;
    EndUpdate;
  end;

  Screen.Cursor := crSQLWait;
  if tmpModify then begin
    dm1.OraSession1.StartTransaction;
    try
      with grdMain, dm1.OraQuery3 do begin
        for i := 2 to RowCount-1 do begin
          GetCheckBoxState(11, i, tmpBool);
          if tmpBool then begin
            xGoodsCode := Cells[15, i];
            xPrice := FloatToStr(Floats[4, i]);

            if chkbxEvent1.Checked then begin
              xEventRate := edtEventRate.Text;
              xEventPrice := FloatToStr(Floats[4, i] * (100 - StrToFloat(Remove_Comma(edtEventRate.Text))) * 0.01);
            end else begin
              xEventRate := FloatToStr(StrToFloat(Remove_Comma(edtEventPrice.Text)) / Floats[4, i] * 100);
              xEventPrice := Remove_Comma(edtEventPrice.Text);
            end;

            //--Event
            SQLText := 'select * from event '
                     + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and goodscode = ''' + xGoodsCode + ''' ';
            with dm1.OraQuery6 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 0 then begin
                SQLText := 'insert into event (branchcode, goodscode, from_date, '
                         + '  to_date, price, event_rate, event_price, reg_date, emp_no) '
                         + ' values ( '
                         + ' ''' + MainForm.UserBranchCode + ''', '
                         + ' ''' + xGoodsCode + ''', '
                         + ' ''' + FormatDateTime('YYYYMMDD', dtpEventFromDate.Date) + ''', '
                         + ' ''' + FormatDateTime('YYYYMMDD', dtpEventToDate.Date) + ''', '
                         + ' '   + xPrice + ', '
                         + ' '   + xEventRate + ', '
                         + ' '   + xEventPrice + ', '
                         + ' ''' + FormatDateTime('YYYYYMMDD', Now()) + ''', '
                         + ' ''' + MainForm.UserCode + ''') ';
              end else begin
                SQLText := 'update event set '
                         + '  from_date = ''' + FormatDateTime('YYYYMMDD', dtpEventFromDate.Date) + ''', '
                         + '  to_date = ''' + FormatDateTime('YYYYMMDD', dtpEventToDate.Date) + ''', '
                         + '  price = ' + xPrice + ', '
                         + '  event_rate = ' + xEventRate + ', '
                         + '  event_price = ' + xEventPrice + ', '
                         + '  emp_no = ''' + MainForm.UserCode + ''', '
                         + '  mod_date = ''' + FormatDateTime('YYYYYMMDD', Now()) + ''' '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and goodscode = ''' + xGoodsCode + ''' ';
              end;
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;

            //--GoodsRate
            {
            SQLText := 'select * from goodsrate '
                  + 'where goodscode = ''' + xGoodsCode + ''' '
                  + '  and branchcode = ''' + part_flag + ''' ';
            with dm1.OraQuery6 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if recordcount = 0 then begin
                SQLText := 'insert into goodsrate (goodscode, branchcode, wcost_or_rprice, '
                      + ' reg_date, emp_no, event_price) '
                      + ' values('
                      + ' ''' + xGoodsCode + ''', '
                      + ' ''' + MainForm.UserBranchCode + ''', '
                      + ' '   + xPrice + ', '
                      + ' ''' + FormatDateTime('YYYYMMDD', Now()) + ''', '
                      + ' ''' + userid_code + ''', '
                      + ' '   + xEventPrice + ') ';
              end else begin
                SQLText := 'update goodsrate set '
                      + '  event_price = ' + xEventPrice + ', '
                      + '  mod_date = ''' + FormatDateTime('YYYYYMMDD', Now()) + ''', '
                      + '  emp_no = ''' + userid_code + ''' '
                      + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                      + '   and goodscode = ''' + xGoodsCode + ''' ';
              end;
              with dm1.OraQuery8 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
            }
          end;
          SetCheckBoxState(11, i, False);
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('상품할인 적용이 정상적으로 처리되었습니다.', '확인', MB_OK);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('상품할인 적용이 실패하였습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crDefault;
  btnEventModifyCancel.OnClick(Self);
end;

procedure TBM171.btnExcelLoadClick(Sender: TObject);
var
  i, n : integer;
begin
  if OpenDialog1.Execute then ExcelLoadGrid.LoadFromXLS(OpenDialog1.FileName);
  ExcelLoadGrid.AutoSize := True;

  for i := 1 to ExceLloadGrid.RowCount-1 do begin
    ExcelLoadGrid.Row := i;
    ExcelLoadGrid.SetFocus();

    SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, '
             + '  g.writer, g.price '
             + 'from goods g, pub p, stock s '
             + 'where g.goodscode = s.goodscode '
             + '  and g.pubcode = p.pubcode '
             + '  and s.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and s.bizcode = ''16966'' '
             + '  and g.barcode = ''' + ExceLloadGrid.Cells[0, i] + ''' '
             + '  and g.price = ' + FloatToStr(ExceLloadGrid.Floats[3, i]) + ' ';
             //--+ '  and g.pubcode = ''' + ExceLloadGrid.Cells[2, i] + ''' ';
    //--showmessage(sqltext);
    with dm1.OraQuery5, grdMain do begin
      Close;
      SQL.Clear;
      SQl.Text := SQLText;
      Open;
      if RecordCount > 0 then begin
        if Cells[0, 2] = '' then begin
          GridClear(grdMain);
          RowCount := RecordCount + 2;
          n := 2;
        end else begin
          n := RowCount;
          RowCount := RowCount + RecordCount;
        end;
        BeginUpdate;
        while not EOF do begin

          Cells[0, n] := inttostr(n-1);
          Cells[1, n] := fieldbyname('barcode').asstring;
          Cells[2, n] := fieldbyname('goodsname').asstring;
          Cells[3, n] := fieldbyname('pubname').asstring;
          Floats[4,n] := fieldbyname('price').ascurrency;

          Cells[5, n] := '2023-11-17';
          Cells[6, n] := '2023-12-31';
          Floats[7,n] := 50;
          Cells[8, n] := '';
          Cells[9, n] := '';
          Cells[10,n] := '';

          AddCheckBox(11, n, False, False);
          Cells[15,n] := fieldbyname('goodscode').asstring;

          Inc(n);
          Next;
        end;
        EndUpdate;
        Application.ProcessMessages;
      end;

    end;
  end;
  grdMain.SetFocus;
end;

procedure TBM171.btnFindClick(Sender: TObject);
var
  i, n : integer;
  xKind : string;
  xGoodsCode, xCheckFlag : string;
  Codeflag : TCodeFlag;
begin
  xKind := '1';
  if rbKind1.Checked then xKind := '1';
  if rbKind2.Checked then xKind := '2';
  if rbKind3.Checked then xKind := '3';
  if rbKind4.Checked then xKind := '4';

  if (Length(Trim(edtFindPubName.Text)) = 0) and (Length(Trim(edtFindGoodsName.Text)) = 0) and
     (not chkbxOnCate.Checked) then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindGoodsName.SetFocus();
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, '
           + '  g.writer, g.price, e.from_date as from_date1, e.to_date as to_date1, '
           + '  e.event_rate as rate1, eg.from_date as from_date2, eg.to_date as to_date2, '
           + '  eg.event_rate1 as rate2 '
           + 'from goods g, pub p, '
           + '    (select * from event where branchcode = ''' + MainForm.UserBranchCode + ''') e, '
           + '    (select * from event_mileage where branchcode = ''' + MainForm.UserBranchCode + ''') eg '
           + 'where g.pubcode = p.pubcode '
           + '  and g.goodscode = e.goodscode(+) '
           + '  and g.goodscode = eg.goodscode(+) '
           + '  and g.book_or_not = ''' + xKind + ''' ';
  if Length(Trim(edtFindGoodsName.Text)) <> 0 then begin
    xGoodsCode := code_divergence(edtFindGoodsName.Text, CodeFlag);
    if CodeFlag = cd_ERROR then begin
      Application.MessageBox('상품코드를 정확히 입력하세요.', '확인', MB_OK);
      edtFindGoodsName.SetFocus;
      Exit;
    end;
    if CodeFlag = cd_INBOOK then begin
      SQLText := SQLText
               + ' and g.goodscode = ''' + xGoodsCode + ''' ';
    end else if CodeFlag = cd_NAME then begin
      SQLText := SQLText
           + '  and replace(g.name,'' '','''') like ''%' + StringReplace(TrimMask(edtFindGoodsName.Text),'''','''''',[rfReplaceAll]) + '%'' ';
    end else if CodeFlag = cd_MBOOKS then begin
      SQLText := SQLText
           + '  and g.barcode in ''' + xGoodsCode + ''' ';
    end else begin
      SQLText := SQLText
           + '  and g.barcode = ''' + xGoodsCode + ''' ';
    end;
  end;
  if Length(Trim(edtFindPubName.Text)) <> 0 then begin
    SQLText := SQLText
           + '  and p.name like ''%' + StringReplace(edtFindPubName.Text,'''','''''',[rfReplaceAll]) + '%'' ';
  end;
  if chkbxOnCate.Checked then begin
    SQLText := SQLText
           + '  and g.oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' ';
    if combxOncate2.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '  and g.oncate2_code = ' + IntToStr(Integer(combxOncate2.Items.Objects[combxOncate2.ItemIndex])) + ' ';
    end;
  end;
  SQLText := SQLText + 'order by goodsname, pubname ';
  //--showmessage(sqltext);
  grdMain.RowSelect[grdMain.Row] := False;
  with dm1.OraQuery5, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      if Length(Trim(edtFindGoodsName.Text)) <> 0 then begin
        if Cells[0, 2] = '' then begin
          GridClear(grdMain);
          RowCount := RecordCount + 2;
          n := 2;
        end else begin
          n := RowCount;
          RowCount := RowCount + RecordCount;
        end;
      end else begin
        GridClear(grdMain);
        RowCount := RecordCount + 2;
        n := 2;
      end;
      BeginUpdate;
      for i := n to RecordCount + n do begin
        Cells[0, i] := inttostr(i-1);
        Cells[1, i] := fieldbyname('barcode').asstring;
        Cells[2, i] := fieldbyname('goodsname').asstring;
        Cells[3, i] := fieldbyname('pubname').asstring;
        Floats[4,i] := fieldbyname('price').ascurrency;
        Cells[5, i] := copy(fieldbyname('from_date1').asstring,1,4) + '-'
                     + copy(fieldbyname('from_date1').asstring,5,2) + '-'
                     + copy(fieldbyname('from_date1').asstring,7,2);
        Cells[6, i] := copy(fieldbyname('to_date1').asstring,1,4) + '-'
                     + copy(fieldbyname('to_date1').asstring,5,2) + '-'
                     + copy(fieldbyname('to_date1').asstring,7,2);
        Floats[7,i] := fieldbyname('rate1').ascurrency;
        Cells[8, i] := copy(fieldbyname('from_date2').asstring,1,4) + '-'
                     + copy(fieldbyname('from_date2').asstring,5,2) + '-'
                     + copy(fieldbyname('from_date2').asstring,7,2);
        Cells[9, i] := copy(fieldbyname('to_date2').asstring,1,4) + '-'
                     + copy(fieldbyname('to_date2').asstring,5,2) + '-'
                     + copy(fieldbyname('to_date2').asstring,7,2);
        Cells[10,i] := fieldbyname('rate2').asstring;
        //--AddCheckBox(11, i, False, False);
        Cells[15,i] := fieldbyname('goodscode').asstring;
        Next;
      end;
      AddCheckBoxColumn(11, False, False);
      EndUpdate;
      Row := 2;
      RowSelect[Row] := True;
      SetFocus;
    end else begin
      Application.messagebox('검색된 데이타가 없습니다.', '확인', MB_OK);
      edtFindGoodsName.SetFocus;
    end;
  end;
  edtFindGoodsName.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM171.btnMileageFindClick(Sender: TObject);
var
  i, n : integer;
  xKind : string;
  xGoodsCode, xCheckFlag : string;
  Codeflag : TCodeFlag;
begin
  xKind := '1';
  if rbKind1.Checked then xKind := '1';
  if rbKind2.Checked then xKind := '2';
  if rbKind3.Checked then xKind := '3';
  if rbKind4.Checked then xKind := '4';

  Screen.Cursor := crSQLWait;
  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, p.name as pubname, '
           + '  g.writer, g.price, e.from_date as from_date1, e.to_date as to_date1, '
           + '  e.event_rate as rate1, eg.from_date as from_date2, eg.to_date as to_date2, '
           + '  eg.event_rate1 as rate2 '
           + 'from event_mileage eg, event e, goods g, pub p '
           + 'where g.pubcode = p.pubcode '
           + '  and g.book_or_not = ''' + xKind + ''' '
           + '  and g.goodscode = eg.goodscode '
           + '  and eg.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and eg.branchcode = e.branchcode(+) '
           + '  and eg.goodscode = e.goodscode(+) ';
  if Length(Trim(edtFindGoodsName.Text)) <> 0 then begin
    xGoodsCode := code_divergence(edtFindGoodsName.Text, CodeFlag);
    if CodeFlag = cd_ERROR then begin
      Application.MessageBox('상품코드를 정확히 입력하세요.', '확인', MB_OK);
      edtFindGoodsName.SetFocus;
      Exit;
    end;
    if CodeFlag = cd_INBOOK then begin
      SQLText := SQLText
               + ' and g.goodscode = ''' + xGoodsCode + ''' ';
    end else if CodeFlag = cd_NAME then begin
      SQLText := SQLText
               + '  and g.name like ''%' + StringReplace(edtFindGoodsName.Text,'''','''''',[rfReplaceAll]) + '%'' ';
    end else if CodeFlag = cd_MBOOKS then begin
      SQLText := SQLText
               + ' and g.barcode in ''' + xGoodsCode + ''' ';
    end else begin
      SQLText := SQLText
               + ' and g.barcode = ''' + xGoodsCode + ''' ';
    end;
  end;
  if Length(Trim(edtFindPubName.Text)) <> 0 then begin
    SQLText := SQLText
           + '  and p.name like ''%' + StringReplace(edtFindPubName.Text,'''','''''',[rfReplaceAll]) + '%'' ';
  end;
  if chkbxOnCate.Checked then begin
    SQLText := SQLText
           + '  and g.oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' ';
    if combxOncate2.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '  and g.oncate2_code = ' + IntToStr(Integer(combxOncate2.Items.Objects[combxOncate1.ItemIndex])) + ' ';
    end;
  end;
  SQLText := SQLText + 'order by goodsname, pubname ';
  with dm1.OraQuery5, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowSelect[Row] := False;

    if RecordCount > 0 then begin
      if Length(Trim(edtFindGoodsName.Text)) <> 0 then begin
        if Cells[0, 2] = '' then begin
          GridClear(grdMain);
          RowCount := RecordCount + 2;
          n := 2;
        end else begin
          RowCount := RowCount + RecordCount;
          n := RowCount - 1;
        end;
      end else begin
        GridClear(grdMain);
        RowCount := RecordCount + 2;
        n := 2;
      end;
      BeginUpdate;
      for i := n to RecordCount + n do begin
        Cells[0, i] := inttostr(i-1);
        Cells[1, i] := fieldbyname('barcode').asstring;
        Cells[2, i] := fieldbyname('goodsname').asstring;
        Cells[3, i] := fieldbyname('pubname').asstring;
        Floats[4,i] := fieldbyname('price').ascurrency;
        Cells[5, i] := copy(fieldbyname('from_date1').asstring,1,4) + '-'
                     + copy(fieldbyname('from_date1').asstring,5,2) + '-'
                     + copy(fieldbyname('from_date1').asstring,7,2);
        Cells[6, i] := copy(fieldbyname('to_date1').asstring,1,4) + '-'
                     + copy(fieldbyname('to_date1').asstring,5,2) + '-'
                     + copy(fieldbyname('to_date1').asstring,7,2);
        Floats[7,i] := fieldbyname('rate1').ascurrency;
        Cells[8, i] := copy(fieldbyname('from_date2').asstring,1,4) + '-'
                     + copy(fieldbyname('from_date2').asstring,5,2) + '-'
                     + copy(fieldbyname('from_date2').asstring,7,2);
        Cells[9, i] := copy(fieldbyname('to_date2').asstring,1,4) + '-'
                     + copy(fieldbyname('to_date2').asstring,5,2) + '-'
                     + copy(fieldbyname('to_date2').asstring,7,2);
        Cells[10,i] := fieldbyname('rate2').asstring;
        //--AddCheckBox(11, i, False, False);
        Cells[15,i] := fieldbyname('goodscode').asstring;
        Next;
      end;
      AddCheckBoxColumn(11, False, False);
      EndUpdate;
      Row := 2;
      RowSelect[Row] := True;
    end else begin
      Application.messagebox('검색된 데이타가 없습니다.', ddinformation, mb_ok);
      edtFindGoodsName.SetFocus;
    end;
  end;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM171.btnMileageModifyCancelClick(Sender: TObject);
begin
  MileageModifyPanel.Visible := False;
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  grdMain.SetFocus;
end;

procedure TBM171.btnMileageModifyClick(Sender: TObject);
var
  i : integer;
  xGoodsCode, xPrice, xEventPrice, xEventRate : string;
  tmpModify, tmpBool : Boolean;
begin
  tmpModify := False;
  if grdMain.Cells[1, 2] = '' then Exit;

  with grdMain do begin
    BeginUpdate;
    for i := 2 to RowCount-1 do begin
      GetCheckBoxState(11, i, tmpBool);
      if tmpBool then begin
        Cells[8, i] := Copy(FormatDateTime('yyyymmdd', dtpMileageFromDate.Date), 1, 4) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpMileageFromDate.Date), 5, 2) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpMileageFromDate.Date), 7, 2);
        Cells[9, i] := Copy(FormatDateTime('yyyymmdd', dtpMileageToDate.Date), 1, 4) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpMileageToDate.Date), 5, 2) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpMileageToDate.Date), 7, 2);
        Cells[10,i] := edtMileageRate.Text;
        tmpModify := True;
      end;
      if RowSelect[i] then RowSelect[i] := False;
    end;
    EndUpdate;
  end;

  Screen.Cursor := crSQLWait;
  if tmpModify then begin
    dm1.OraSession1.StartTransaction;
    try
      with grdMain, dm1.OraQuery3 do begin
        for i := 2 to RowCount-1 do begin
          GetCheckBoxState(11, i, tmpBool);
          if tmpBool then begin
            xGoodsCode := Cells[15, i];
            xPrice := FloatToStr(Floats[4, i]);

            xEventRate := edtMileageRate.Text;
            xEventPrice := FloatToStr(Floats[4, i] * (100 - StrToFloat(Remove_Comma(edtMileageRate.Text))) * 0.01);

            //--Event Mileage
            SQLText := 'select * from event_mileage '
                     + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and goodscode = ''' + xGoodsCode + ''' ';
            with dm1.OraQuery6 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 0 then begin
                SQLText := 'insert into event_mileage (branchcode, goodscode, from_date, '
                         + '  to_date, price, event_rate1, event_rate2, reg_date, emp_no) '
                         + ' values ( '
                         + ' ''' + MainForm.UserBranchCode + ''', '
                         + ' ''' + xGoodsCode + ''', '
                         + ' ''' + FormatDateTime('YYYYMMDD', dtpMileageFromDate.Date) + ''', '
                         + ' ''' + FormatDateTime('YYYYMMDD', dtpMileageToDate.Date) + ''', '
                         + ' '   + xPrice + ', '
                         + ' '   + xEventRate + ', '
                         + ' '   + xEventRate + ', '
                         + ' ''' + FormatDateTime('YYYYYMMDD', Now()) + ''', '
                         + ' ''' + MainForm.UserCode + ''') ';
              end else begin
                SQLText := 'update event_mileage set '
                         + '  from_date = ''' + FormatDateTime('YYYYMMDD', dtpMileageFromDate.Date) + ''', '
                         + '  to_date = ''' + FormatDateTime('YYYYMMDD', dtpMileageToDate.Date) + ''', '
                         + '  price = ' + xPrice + ', '
                         + '  event_rate1 = ' + xEventRate + ', '
                         + '  event_rate2 = ' + xEventRate + ', '
                         + '  emp_no = ''' + MainForm.UserCode + ''', '
                         + '  mod_date = ''' + FormatDateTime('YYYYYMMDD', Now()) + ''' '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and goodscode = ''' + xGoodsCode + ''' ';
              end;
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
          end;
          SetCheckBoxState(11, i, False);
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('상품 적립금 적용이 정상적으로 처리되었습니다.', '확인', MB_OK);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('상품 적립금 적용이 실패하였습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crDefault;
  btnMileageModifyCancel.OnClick(Self);
end;

procedure TBM171.btnOrdeBizClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '상품별 행사현황');
  grdMain.SetFocus;
end;

procedure TBM171.btnPartSelectCancelClick(Sender: TObject);
var
  i : integer;
begin
  with grdMain do begin
    BeginUpdate;
    for i := 2 to RowCount-1 do if RowSelect[i] then SetCheckBoxState(11, i, False);
    EndUpdate;
  end;
end;

procedure TBM171.btnPartSelectClick(Sender: TObject);
var
  i : integer;
begin
  with grdMain do begin
    BeginUpdate;
    for i := 2 to RowCount-1 do if RowSelect[i] then SetCheckBoxState(11, i, True);
    EndUpdate;
  end;
end;

procedure TBM171.btnRegistEventClick(Sender: TObject);
begin
  TopPanel.Enabled := False;
  MainPanel.Enabled := False;
  EventModifyPanel.Visible := True;
  EventModifyPanel.Left := 280;
  EventModifyPanel.Top := 230;

  dtpEventFromDate.Date := Now();
  dtpEventToDate.Date := Now();
  edtEventRate.Text := '0';
  edtEventPrice.Text := '0';

  chkbxEvent1.Checked := True;
  chkbxEvent2.Checked := False;

  edtEventRate.SetFocus;
end;

procedure TBM171.btnRegistMileageClick(Sender: TObject);
begin
  TopPanel.Enabled := False;
  MainPanel.Enabled := False;
  MileageModifyPanel.Visible := True;
  MileageModifyPanel.Left := 280;
  MileageModifyPanel.Top := 230;

  dtpMileageFromDate.Date := Now();
  dtpMileageToDate.Date := Now();
  edtMileageRate.Text := '0';

  edtMileageRate.SetFocus;
end;

procedure TBM171.chkbxEvent1Click(Sender: TObject);
begin
  if chkbxEvent1.Checked then begin
    chkbxEvent1.Checked := True;
    chkbxEvent2.Checked := False;
  end else begin
    chkbxEvent1.Checked := False;
    chkbxEvent2.Checked := True;
  end;
end;

procedure TBM171.chkbxEvent2Click(Sender: TObject);
begin
  if chkbxEvent2.Checked then begin
    chkbxEvent2.Checked := True;
    chkbxEvent1.Checked := False;
  end else begin
    chkbxEvent2.Checked := False;
    chkbxEvent1.Checked := True;
  end;
end;

procedure TBM171.chkbxOnCateClick(Sender: TObject);
var
  i : integer;
  xKind : string;
begin
  xKind := '1';
  if rbKind1.Checked then xKind := '1';
  if rbKind2.Checked then xKind := '2';
  if rbKind3.Checked then xKind := '3';
  if rbKind4.Checked then xKind := '4';

  if chkbxOnCate.Checked then begin
    combxOncate1.Enabled := True;
    combxOncate2.Enabled := True;
    //--OnCate1
    SQLText := 'select * from onlinecategory1 '
             + 'where oncate_kind = ''' + xKind + ''' '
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
             + 'where oncate_kind = ''' + xKind + ''' '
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
  end else begin
    combxOncate1.Clear;
    combxOncate2.Clear;
    combxOncate1.Enabled := False;
    combxOncate2.Enabled := False;
  end;
end;

procedure TBM171.combxOncate1Change(Sender: TObject);
var
  i : integer;
  xKind : string;
begin
  xKind := '1';
  if rbKind1.Checked then xKind := '1';
  if rbKind2.Checked then xKind := '2';
  if rbKind3.Checked then xKind := '3';
  if rbKind4.Checked then xKind := '4';

  SQLText := 'select * from onlinecategory2 ';
  if xKind <> '9' then begin
    SQLText := SQLText
             + 'where oncate_kind = ''' + xKind + ''' '
             + '  and oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' ';
   end else begin
     SQLText := SQLText
             + 'where oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' ';
  end;
  SQLText := SQLText + 'order by oncate2_code';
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

procedure TBM171.edtEventPriceExit(Sender: TObject);
begin
  if Length(Trim(edtEventPrice.Text)) = 0 then edtEventPrice.Text := '0';
  edtEventPrice.Text := Add_Comma(edtEventPrice.Text);
end;

procedure TBM171.edtEventRateExit(Sender: TObject);
begin
  if Length(Trim(edtEventRate.Text)) = 0 then edtEventRate.Text := '0';
end;

procedure TBM171.edtFindGoodsNameEnter(Sender: TObject);
begin
  edtFindGoodsName.Clear;
end;

procedure TBM171.edtFindGoodsNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key =#13 then begin
    Key := #0;
    //--SelectNext(Sender as TWinControl, True, True);
    btnFind.OnClick(Self);
  end;
end;

procedure TBM171.edtFindPubNameEnter(Sender: TObject);
begin
  edtFindPubName.Clear;
end;

procedure TBM171.edtMileageRateExit(Sender: TObject);
begin
  if Length(Trim(edtMileageRate.Text)) = 0 then edtMileageRate.Text := '0';
end;

procedure TBM171.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM171.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(12, 20);

  with grdMain do begin
    for i := 0 to 4 do MergeCells(i, 0, 1, 2);
    MergeCells(5, 0, 3, 1);
    Cells[5, 1] := '시작일';
    Cells[6, 1] := '종료일';
    Cells[7, 1] := '(%)';
    MergeCells(8, 0, 3, 1);
    Cells[8, 1] := '시작일';
    Cells[9, 1] := '종료일';
    Cells[10,1] := '(%)';
    MergeCells(11, 0, 1, 2);
  end;

  with grdMain do begin
    AddCheckBoxColumn(11);
    AddCheckBox(11, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
end;

procedure TBM171.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM171.FormShow(Sender: TObject);
begin
  rbKind1.Checked := True;
  rbKind2.Checked := False;
  rbKind3.Checked := False;
  rbKind4.Checked := False;
  chkbxOnCate.Checked := False;

  edtFindGoodsName.SetFocus;
end;

procedure TBM171.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM171.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 11 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM171.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol = 4) then HAlign := taRightJustify;
  if (ARow > 1) and (ACol in [1, 5..11]) then HAlign := taCenter;
end;

procedure TBM171.grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if (ACol = 11) and (ARow > 1) then AEditor := edCheckBox;
end;

procedure TBM171.rbKind1Click(Sender: TObject);
begin
  if chkbxOnCate.Checked then begin
    chkbxOnCate.Checked := False;
    chkbxOnCate.Checked := True;
  end;
end;

procedure TBM171.rbKind2Click(Sender: TObject);
begin
  if chkbxOnCate.Checked then begin
    chkbxOnCate.Checked := False;
    chkbxOnCate.Checked := True;
  end;
end;

procedure TBM171.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegistEvent, btnRegistMileage]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
