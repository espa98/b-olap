unit uBM172;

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
  TBM172 = class(TForm)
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
    GroupBox1: TGroupBox;
    rbKind1: TRadioButton;
    rbKind2: TRadioButton;
    GroupBox2: TGroupBox;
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
    edtEventRate: TEdit;
    dtpEventFromDate: TDateTimePicker;
    dtpEventToDate: TDateTimePicker;
    Label4: TLabel;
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
    rbKind3: TRadioButton;
    rbKind4: TRadioButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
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
    procedure btnEventModifyCancelClick(Sender: TObject);
    procedure btnEventModifyClick(Sender: TObject);
    procedure edtEventRateExit(Sender: TObject);
    procedure btnRegistMileageClick(Sender: TObject);
    procedure edtMileageRateExit(Sender: TObject);
    procedure btnMileageModifyClick(Sender: TObject);
    procedure btnMileageModifyCancelClick(Sender: TObject);
    procedure combxOncate1KeyPress(Sender: TObject; var Key: Char);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM172: TBM172;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM172.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  //--if GridCol in [4] then Format.Format := '#,##0';
end;

procedure TBM172.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..10] then ExportCellAsString := True;
  //--if GridCol in [4] then ExportCellAsString := False;
end;

procedure TBM172.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM172.btnEventDeleteClick(Sender: TObject);
var
  i : integer;
  xBookOrNot, xOncate1_code, xOncate2_code : string;
  tmpModify, tmpBool : Boolean;
begin
  if grdMain.Cells[2, 2] = '' then Exit;

  if Application.MessageBox('할인분류 강제취소 입니다. 취소 하시겠습니까.?', '확인', MB_OKCANCEL) = IDCANCEL then Exit;

  tmpModify := False;
  with grdMain do begin
    BeginUpdate;
    for i := 1 to RowCount-1 do begin
      GetCheckBoxState(10, i, tmpBool);
      if tmpBool then begin
        Cells[4, i] := '--';
        Cells[5, i] := '--';
        Cells[6, i] := '0';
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
          GetCheckBoxState(10, i, tmpBool);
          if tmpBool then begin
            xOncate1_code := Cells[13, i];
            xOncate2_code := Cells[14, i];
            xBookOrNot := Cells[16, i];

            //--Event
            SQLText := 'select * from event_kind '
                     + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and oncate_kind = ''' + xBookOrNot + ''' '
                     + '  and oncate1_code = ' + xOncate1_code + ' '
                     + '  and oncate2_code = ' + xOncate2_code + ' ';
            with dm1.OraQuery6 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin
                SQLText := 'delete from event_kind '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and oncate_kind = ''' + xBookOrNot + ''' '
                         + '  and oncate1_code = ' + xOncate1_code + ' '
                         + '  and oncate2_code = ' + xOncate2_code + ' ';
                with dm1.OraQuery10 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
              end;
            end;
          end;
          SetCheckBoxState(10, i, False);
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('분류할인 취소가 정상적으로 처리되었습니다.', '확인', MB_OK);
      grdMain.SetFocus;
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('분류할인 취소 적용이 실패하였습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM172.btnEventModifyCancelClick(Sender: TObject);
begin
  EventModifyPanel.Visible := False;
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  grdMain.SetFocus;
end;

procedure TBM172.btnEventModifyClick(Sender: TObject);
var
  i : integer;
  xOncate_Kind, xOncate1_code, xOncate2_code, xEventRate : string;
  tmpModify, tmpBool : Boolean;
begin
  tmpModify := False;
  if grdMain.Cells[2, 2] = '' then Exit;

  with grdMain do begin
    BeginUpdate;
    for i := 1 to RowCount-1 do begin
      GetCheckBoxState(10, i, tmpBool);
      if tmpBool then begin
        Cells[4, i] := Copy(FormatDateTime('yyyymmdd', dtpEventFromDate.Date), 1, 4) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpEventFromDate.Date), 5, 2) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpEventFromDate.Date), 7, 2);
        Cells[5, i] := Copy(FormatDateTime('yyyymmdd', dtpEventToDate.Date), 1, 4) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpEventToDate.Date), 5, 2) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpEventToDate.Date), 7, 2);
        Cells[6, i] := edtEventRate.Text;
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
            xOncate1_code := Cells[13, i];
            xOncate2_code := Cells[14, i];
            xOncate_Kind := Cells[16, i];
            xEventRate := edtEventRate.Text;

            //--Event_Kind
            SQLText := 'select * from event_kind '
                     + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and oncate_kind = ''' + xOncate_Kind + ''' '
                     + '  and oncate1_code = ' + xOncate1_code + ' '
                     + '  and oncate2_code = ' + xOncate2_code + ' ';
            with dm1.OraQuery6 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 0 then begin
                SQLText := 'insert into event_kind (branchcode, oncate_kind, '
                         + '  oncate1_code, oncate2_code, from_date, '
                         + '  to_date, event_rate, reg_date, emp_no) '
                         + ' values ( '
                         + ' ''' + MainForm.UserBranchCode + ''', '
                         + ' ''' + xOncate_Kind + ''', '
                         + ' '   + xOncate1_code + ', '
                         + ' '   + xOncate2_code + ', '
                         + ' ''' + FormatDateTime('YYYYMMDD', dtpEventFromDate.Date) + ''', '
                         + ' ''' + FormatDateTime('YYYYMMDD', dtpEventToDate.Date) + ''', '
                         + ' '   + xEventRate + ', '
                         + ' ''' + FormatDateTime('YYYYYMMDD', Now()) + ''', '
                         + ' ''' + MainForm.UserCode + ''') ';
              end else begin
                SQLText := 'update event_kind set '
                         + '  from_date = ''' + FormatDateTime('YYYYMMDD', dtpEventFromDate.Date) + ''', '
                         + '  to_date = ''' + FormatDateTime('YYYYMMDD', dtpEventToDate.Date) + ''', '
                         + '  event_rate = ' + xEventRate + ', '
                         + '  emp_no = ''' + MainForm.UserCode + ''', '
                         + '  mod_date = ''' + FormatDateTime('YYYYYMMDD', Now()) + ''' '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and oncate_kind = ''' + xOncate_Kind + ''' '
                         + '  and oncate1_code = ' + xOncate1_code + ' '
                         + '  and oncate2_code = ' + xOncate2_code + ' ';
              end;
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
          end;
          SetCheckBoxState(10, i, False);
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('분류할인 적용이 정상적으로 처리되었습니다.', '확인', MB_OK);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('분류할인 적용이 실패하였습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crDefault;
  btnEventModifyCancel.OnClick(Self);
end;

procedure TBM172.btnFindClick(Sender: TObject);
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
  
  SQLText := 'select o1.oncate_kind, o1.oncate1_code, o1.oncate1_name, o2.oncate2_code, o2.oncate2_name '
           + 'from onlinecategory1 o1, onlinecategory2 o2 '
           + 'where o1.oncate_kind = ''' + xKind + ''' '
           + '  and o1.oncate_kind = o2.oncate_kind '
           + '  and o1.oncate1_code = o2.oncate1_code ';
  if chkbxOnCate.Checked then begin
    SQLText := SQLText
           + '  and o1.oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' ';
    if combxOncate2.ItemIndex <> 0 then begin
      SQLText := SQLText
           + '  and o2.oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' '
           + '  and o2.oncate2_code = ' + IntToStr(Integer(combxOncate2.Items.Objects[combxOncate2.ItemIndex])) + ' ';
    end;
  end;
  SQLText := SQLText + 'order by o1.oncate1_code, o2.oncate2_code ';
  with dm1.OraQuery5, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowSelect[Row] := False;

    if RecordCount > 0 then begin
      GridClear(grdMain);
      RowCount := RecordCount + 2;
      BeginUpdate;
      for i := 2 to RecordCount + 2 do begin
        Cells[0, i] := inttostr(i-1);
        Cells[1, i] := fieldbyname('oncate1_name').asstring;
        Cells[2, i] := fieldbyname('oncate2_name').asstring;

        //--Event
        SQLText := 'select * from event_kind '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and oncate_kind = ''' + xKind + ''' '
                 + '  and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' '
                 + '  and oncate2_code = ' + fieldbyname('oncate2_code').asstring + ' ';
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            Cells[4, i] := copy(fieldbyname('from_date').asstring,1,4) + '-'
                         + copy(fieldbyname('from_date').asstring,5,2) + '-'
                         + copy(fieldbyname('from_date').asstring,7,2);
            Cells[5, i] := copy(fieldbyname('to_date').asstring,1,4) + '-'
                         + copy(fieldbyname('to_date').asstring,5,2) + '-'
                         + copy(fieldbyname('to_date').asstring,7,2);
            Floats[6,i] := fieldbyname('event_rate').ascurrency;
          end;
        end;

        //--Event_mileagekind
        SQLText := 'select * from event_mileagekind '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and oncate_kind = ''' + xKind + ''' '
                 + '  and oncate1_code = ' + fieldbyname('oncate1_code').asstring + ' '
                 + '  and oncate2_code = ' + fieldbyname('oncate2_code').asstring + ' ';
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            Cells[7, i] := copy(fieldbyname('from_date').asstring,1,4) + '-'
                         + copy(fieldbyname('from_date').asstring,5,2) + '-'
                         + copy(fieldbyname('from_date').asstring,7,2);
            Cells[8, i] := copy(fieldbyname('to_date').asstring,1,4) + '-'
                         + copy(fieldbyname('to_date').asstring,5,2) + '-'
                         + copy(fieldbyname('to_date').asstring,7,2);
            Cells[9, i] := fieldbyname('event_rate1').asstring;
          end;
        end;

        Cells[13,i] := fieldbyname('oncate1_code').asstring;
        Cells[14,i] := fieldbyname('oncate2_code').asstring;
        Cells[16,i] := xKind;
        Next;
      end;
      AddCheckBoxColumn(10, False, False);
      EndUpdate;
      Row := 2;
      RowSelect[Row] := True;
    end else begin
      Application.MessageBox('검색된 데이타가 없습니다.', '확인', MB_OK);
    end;
  end;
  grdMain.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM172.btnMileageModifyCancelClick(Sender: TObject);
begin
  MileageModifyPanel.Visible := False;
  TopPanel.Enabled := True;
  MainPanel.Enabled := True;
  grdMain.SetFocus;
end;

procedure TBM172.btnMileageModifyClick(Sender: TObject);
var
  i : integer;
  xOncate_Kind, xOncate1_code, xOncate2_code, xEventRate : string;
  tmpModify, tmpBool : Boolean;
begin
  tmpModify := False;
  if grdMain.Cells[2, 2] = '' then Exit;

  with grdMain do begin
    BeginUpdate;
    for i := 2 to RowCount-1 do begin
      GetCheckBoxState(10, i, tmpBool);
      if tmpBool then begin
        Cells[7, i] := Copy(FormatDateTime('yyyymmdd', dtpMileageFromDate.Date), 1, 4) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpMileageFromDate.Date), 5, 2) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpMileageFromDate.Date), 7, 2);
        Cells[8, i] := Copy(FormatDateTime('yyyymmdd', dtpMileageToDate.Date), 1, 4) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpMileageToDate.Date), 5, 2) + '-'
                     + Copy(FormatDateTime('yyyymmdd', dtpMileageToDate.Date), 7, 2);
        Cells[9, i] := edtMileageRate.Text;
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
          GetCheckBoxState(10, i, tmpBool);
          if tmpBool then begin
            xOncate1_code := Cells[13, i];
            xOncate2_code := Cells[14, i];
            xOncate_Kind := Cells[16, i];
            xEventRate := edtMileageRate.Text;

            //--Event
            SQLText := 'select * from event_mileagekind '
                     + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and oncate_kind = ''' + xOncate_Kind + ''' '
                     + '  and oncate1_code = ' + xOncate1_code + ' '
                     + '  and oncate2_code = ' + xOncate2_code + ' ';
            with dm1.OraQuery6 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 0 then begin
                SQLText := 'insert into event_mileagekind (branchcode, oncate_kind, '
                         + '  oncate1_code, oncate2_code, from_date, '
                         + '  to_date, event_rate1, event_rate2, reg_date, emp_no) '
                         + ' values ( '
                         + ' ''' + MainForm.UserBranchCode + ''', '
                         + ' ''' + xOncate_Kind + ''', '
                         + ' '   + xOncate1_code + ', '
                         + ' '   + xOncate2_code + ', '
                         + ' ''' + FormatDateTime('YYYYMMDD', dtpMileageFromDate.Date) + ''', '
                         + ' ''' + FormatDateTime('YYYYMMDD', dtpMileageToDate.Date) + ''', '
                         + ' '   + xEventRate + ', '
                         + ' '   + xEventRate + ', '
                         + ' ''' + FormatDateTime('YYYYYMMDD', Now()) + ''', '
                         + ' ''' + MainForm.UserCode + ''') ';
              end else begin
                SQLText := 'update event_mileagekind set '
                         + '  from_date = ''' + FormatDateTime('YYYYMMDD', dtpMileageFromDate.Date) + ''', '
                         + '  to_date = ''' + FormatDateTime('YYYYMMDD', dtpMileageToDate.Date) + ''', '
                         + '  event_rate1 = ' + xEventRate + ', '
                         + '  event_rate2 = ' + xEventRate + ', '
                         + '  emp_no = ''' + MainForm.UserCode + ''', '
                         + '  mod_date = ''' + FormatDateTime('YYYYYMMDD', Now()) + ''' '
                         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                         + '  and oncate_kind = ''' + xOncate_Kind + ''' '
                         + '  and oncate1_code = ' + xOncate1_code + ' '
                         + '  and oncate2_code = ' + xOncate2_code + ' ';
              end;
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
          end;
          SetCheckBoxState(10, i, False);
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('분류 적립금 적용이 정상적으로 처리되었습니다.', '확인', MB_OK);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('분류 적립금 적용이 실패하였습니다.', '확인', MB_OK);
    end;
  end;
  Screen.Cursor := crDefault;
  btnMileageModifyCancel.OnClick(Self);
end;

procedure TBM172.btnOrdeBizClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '분류별 행사현황');
  grdMain.SetFocus;
end;

procedure TBM172.btnPartSelectCancelClick(Sender: TObject);
var
  i : integer;
begin
  with grdMain do begin
    BeginUpdate;
    for i := 2 to RowCount-1 do if RowSelect[i] then SetCheckBoxState(10, i, False);
    EndUpdate;
  end;
end;

procedure TBM172.btnPartSelectClick(Sender: TObject);
var
  i : integer;
begin
  with grdMain do begin
    BeginUpdate;
    for i := 2 to RowCount-1 do if RowSelect[i] then SetCheckBoxState(10, i, True);
    EndUpdate;
  end;
end;

procedure TBM172.btnRegistEventClick(Sender: TObject);
begin
  TopPanel.Enabled := False;
  MainPanel.Enabled := False;
  EventModifyPanel.Visible := True;
  EventModifyPanel.Left := 280;
  EventModifyPanel.Top := 230;

  dtpEventFromDate.Date := Now();
  dtpEventToDate.Date := Now();
  edtEventRate.Text := '0';

  edtEventRate.SetFocus;
end;

procedure TBM172.btnRegistMileageClick(Sender: TObject);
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

procedure TBM172.chkbxOnCateClick(Sender: TObject);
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
             + 'order by oncate1_code ';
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
             + 'order by oncate2_code ';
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

procedure TBM172.combxOncate1Change(Sender: TObject);
var
  i : integer;
  xKind : string;
begin
  xKind := '1';
  if rbKind1.Checked then xKind := '1';
  if rbKind2.Checked then xKind := '2';
  if rbKind3.Checked then xKind := '3';
  if rbKind4.Checked then xKind := '4';

  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + xKind + ''' '
           + '  and oncate1_code = ' + IntToStr(Integer(combxOncate1.Items.Objects[combxOncate1.ItemIndex])) + ' '
           + 'order by oncate2_code ';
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

procedure TBM172.combxOncate1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM172.edtEventRateExit(Sender: TObject);
begin
  if Length(Trim(edtEventRate.Text)) = 0 then edtEventRate.Text := '0';
end;

procedure TBM172.edtMileageRateExit(Sender: TObject);
begin
  if Length(Trim(edtMileageRate.Text)) = 0 then edtMileageRate.Text := '0';
end;

procedure TBM172.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM172.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(11, 20);

  with grdMain do begin
    for i := 0 to 3 do MergeCells(i, 0, 1, 2);
    MergeCells(4, 0, 3, 1);
    Cells[4, 1] := '시작일';
    Cells[5, 1] := '종료일';
    Cells[6, 1] := '(%)';
    MergeCells(7, 0, 3, 1);
    Cells[7, 1] := '시작일';
    Cells[8, 1] := '종료일';
    Cells[9, 1] := '(%)';
    MergeCells(10, 0, 1, 2);
  end;

  with grdMain do begin
    AddCheckBoxColumn(10);
    AddCheckBox(10, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
end;

procedure TBM172.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM172.FormShow(Sender: TObject);
begin
  rbKind1.Checked := True;
  rbKind2.Checked := False;
  rbKind3.Checked := False;
  rbKind4.Checked := False;
  chkbxOnCate.Checked := False;
end;

procedure TBM172.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM172.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 10 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM172.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0 ) or ( ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [4..10]) then HAlign := taCenter;
end;

procedure TBM172.rbKind1Click(Sender: TObject);
begin
  if chkbxOnCate.Checked then begin
    chkbxOnCate.Checked := False;
    chkbxOnCate.Checked := True;
  end;
end;

procedure TBM172.rbKind2Click(Sender: TObject);
begin
  if chkbxOnCate.Checked then begin
    chkbxOnCate.Checked := False;
    chkbxOnCate.Checked := True;
  end;
end;

procedure TBM172.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegistEvent, btnRegistMileage]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
