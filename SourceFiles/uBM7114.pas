unit uBM7114;

interface

uses
  GUnit, ShellAPI, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass, LMDButtonControl, LMDCustomCheckBox, LMDCheckBox;

type
  TBM7114 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    grdMain: TAdvStringGrid;
    lblBranchName: TLabel;
    Label2: TLabel;
    btnFind: TLMDButton;
    edtPayDate: TEdit;
    Label6: TLabel;
    StatusBar1: TStatusBar;
    cmbbxBranch: TComboBox;
    Label7: TLabel;
    lblMessageBizName: TLabel;
    btnPaySave: TLMDButton;
    Label5: TLabel;
    Label17: TLabel;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    cmbbxBizKind: TComboBox;
    cmbbxBuyDiv: TComboBox;
    cmbbxSaleDiv: TComboBox;
    edtFindBizName: TEdit;
    Splitter1: TSplitter;
    chkbxConfirm: TCheckBox;
    Label3: TLabel;
    dtpPayDate: TDateTimePicker;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtPayDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnFindClick(Sender: TObject);
    procedure edtPayDateExit(Sender: TObject);
    procedure btnPaySaveClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdMainCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM7114: TBM7114;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM7114.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [6..9] then Format.Format := '#,##0';
end;

procedure TBM7114.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..5, 10..13] then ExportCellAsString := True;
  if GridCol in [6..9] then ExportCellAsString := False;
end;

procedure TBM7114.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM7114.btnPaySaveClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  dm1.OraSession1.StartTransaction;
  try
    for i := 1 to grdMain.RowCount-2 do begin
      grdMain.GetCheckBoxState(0, i, Allow);
      if Allow then begin
        SQLText := 'select * from payplan '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and state_flag = ''2'' '
                 + '  and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
                 + '  and bizcode = ''' + grdMain.Cells[13, i] + ''' ';
        with dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 1 then begin
            SQLText := 'update payplan set '
                     + '  co_ca_decisionmoney = 0, '
                     + '  co_dr_decisionmoney = 0, '
                     + '  co_on_decisionmoney = ' + FloatToStr(grdMain.Floats[6, i]) + ', '
                     + '  ca_ca_decisionmoney = ' + FloatToStr(grdMain.Floats[7, i]) + ', '
                     + '  ca_on_decisionmoney = ' + FloatToStr(grdMain.Floats[8, i]) + ', '
                     + '  ca_dr_decisionmoney = 0, '
                     + '  state_flag = ''4'' '
                     + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                     + '  and state_flag = ''2'' '
                     + '  and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
                     + '  and bizcode = ''' + grdMain.Cells[13, i] + ''' ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end;
        end;

        //--Pay_No
        SQLText := 'select nvl(max(pay_no+1),' + FormatDateTime('yyyymmdd', dtpPayDate.Date) + '0001) as maxno '
                 + 'from pay '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and pay_date = ''' + FormatDateTime('yyyymmdd', dtpPayDate.Date) + ''' ';
        with dm1.OraQuery3 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;

        //--Pay
        if grdMain.Floats[9, i] <> 0 then begin
          SQLText := 'insert into pay (branchcode, pay_no, pay_date, bizcode, '
                   + '  co_ca_decisionmoney, co_dr_decisionmoney, co_on_decisionmoney, '
                   + '  ca_ca_decisionmoney, ca_dr_decisionmoney, ca_on_decisionmoney, '
                   + '  draft_finish_date, draft_no, emp_no, reg_date, memo ) '
                   + 'values ( '
                   + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                   + ' ''' + dm1.OraQuery3.FieldByName('maxno').AsString + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', dtpPayDate.Date) + ''', '
                   + ' ''' + grdMain.Cells[13, i] + ''', '
                   + ' 0, '
                   + ' 0, '
                   + '    ' + FloatToStr(grdMain.Floats[6, i]) + ', '
                   + '    ' + FloatToStr(grdMain.Floats[7, i]) + ', '
                   + '    ' + FloatToStr(grdMain.Floats[8, i]) + ', '
                   + ' 0, '
                   + ' '''', '
                   + ' '''', '
                   + ' ''' + MainForm.UserCode + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now) + ''', '
                   + ' ''정기지불(송금)'') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
     end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('송금지불금액을 확정 하였습니다.', '확인', MB_OK);
  except
    dm1.oraSession1.Rollback;
    Application.MessageBox('송금지불금액 확정에 실패했습니다.', '확인', MB_OK);
    Showmessage(SQLText);
  end;
end;

procedure TBM7114.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[1, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '매입처별 매출분석현황');
  grdMain.SetFocus;
end;

procedure TBM7114.btnFindClick(Sender: TObject);
var
  i : integer;
begin
  GridClear(grdMain);
  Screen.Cursor := crSQLWait;
  SQLText := 'select bz.bizcode, bz.name as bizname, bk.name as bankname, bk.account_no, bk.master, bz.tel1_no, bz.tel2_no, bz.fax_no, '
           + '  pp.branchcode, pp.co_ca_planmoney,  pp.ca_ca_planmoney, pp.co_ca_fixedmoney,  pp.ca_ca_fixedmoney '
           + 'from biz bz, bank bk, payplan pp '
           + 'where bz.bizcode = bk.bizcode(+) '
           + '  and pp.bizcode = bz.bizcode(+) '
           + '  and pp.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and pp.pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' ';
  if chkbxConfirm.Checked then begin
    SQLText := SQLText
           + '  and pp.state_flag = ''4'' ';
  end else begin
    SQLText := SQLText
           + '  and pp.state_flag = ''2'' ';
  end;
  if cmbbxBizKind.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '  and bz.biz_kind = ''' + IntToStr(cmbbxBizKind.ItemIndex) + ''' ';
  end;
  if Length(Trim(edtFindBizName.Text)) <> 0 then begin
    SQLText := SQLText
           + '  and bz.name like ''%' + Trim(edtFindBizName.Text) + '%'' ';
  end;
  {
  if cmbbxBuyDiv.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '     and b.buy_div = ''' + IntToStr(cmbbxBuyDiv.ItemIndex-1) + ''' ';
  end;
  if cmbbxSaleDiv.ItemIndex <> 0 then begin
    SQLText := SQLText
           + '     and b.sale_div = ''' + IntToStr(cmbbxSaleDiv.ItemIndex-1) + ''' ';
  end;
  }
  SQLText := SQLText
           + 'order by bz.bizcode ';
  with dm1.OraQuery4, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 3;
    end else begin
      RowCount := RecordCount+2;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        AddCheckBox(0, i, True, False);
        Cells[1, i] := FieldByName('bizname').AsString;
        Cells[2, i] := FieldByName('bankname').AsString;
        Cells[3, i] := FieldByName('account_no').AsString;
        Cells[4, i] := FieldByName('master').AsString;
        AddCheckBox(5, i, False, False);
        Floats[6,i] := FieldByName('co_ca_fixedmoney').AsCurrency;
        Floats[7,i] := FieldByName('ca_ca_fixedmoney').AsCurrency;
        Floats[8,i] := 0;
        Floats[9,i] := FieldByName('co_ca_fixedmoney').AsCurrency + FieldByName('ca_ca_fixedmoney').AsCurrency;
        Cells[10,i] := FieldByName('tel1_no').AsString;
        Cells[11,i] := FieldByName('tel2_no').AsString;
        Cells[12,i] := FieldByName('fax_No').AsString;
        Cells[13,i] := FieldByName('bizcode').AsString;
        Next;
      end;
      EndUpdate;

      Cells[0,  RowCount-1] := '';
      Cells[1,  RowCount-1] := '합계 : ' + FloatToStr(RowCount-2) + ' 건';
      Cells[2,  RowCount-1] := '';
      Cells[3,  RowCount-1] := '';
      Cells[4,  RowCount-1] := '';
      Cells[5,  RowCount-1] := '';
      Floats[6, RowCount-1] := ColumnSum(6, 1,RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 1,RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 1,RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 1,RowCount-2);
      Cells[10, RowCount-1] := '';
      Cells[11, RowCount-1] := '';
      Cells[12, RowCount-1] := '';
      Cells[13, RowCount-1] := '';
      FloatingFooter.Invalidate;
    end;
    Application.ProcessMessages;
    Row := 1;
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM7114.edtPayDateExit(Sender: TObject);
begin
  if Length(Trim(StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]))) = 0 then Exit;

  edtPayDate.Text := StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]);
  if Length(Trim(edtPayDate.Text)) = 6 then begin
    edtPayDate.Text := Copy(edtPayDate.Text,1,4) + '-' + Copy(edtPayDate.Text,5,2);
  end else begin
    edtPayDate.Text := '';
  end;
end;

procedure TBM7114.edtPayDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM7114.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM7114.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  chkbxConfirm.Checked := False;
end;

procedure TBM7114.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFind.OnClick(Self);
    VK_F8 : btnPaySave.OnClick(Self);
  end;
end;

procedure TBM7114.FormShow(Sender: TObject);
begin
  dtpPayDate.Date := Now();
  edtPayDate.Text := FormatDateTime('yyyy-mm', IncMonth(Now(),-1));
  edtPayDate.SetFocus;
end;

procedure TBM7114.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..4, 6..13] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM7114.grdMainClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMain do begin
    SortSettings.Column := ACol;
    QSort;
  end;
end;

procedure TBM7114.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol in [0, 5]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [6..9]) then HAlign := taRightJustify;
end;

procedure TBM7114.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol = 9) and (ARow > 0) then ABrush.Color := clInfoBk;
end;

procedure TBM7114.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0, 5 : AStyle := ssCheckBox;
    1..4, 10..13 : AStyle := ssAlphabetic;
    6..9 : AStyle := ssFinancial;
  end;
end;

end.
