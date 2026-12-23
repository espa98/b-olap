unit uBM7112;

interface

uses
  GUnit, ShellAPI, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel,
  frxClass, LMDButtonControl, LMDCustomCheckBox, LMDCheckBox, CurrEdit;

type
  TBM7112 = class(TForm)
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
    Label7: TLabel;
    lblMessageBizName: TLabel;
    AppendPanel: TLMDSimplePanel;
    btnPaySave: TLMDButton;
    Label5: TLabel;
    Label17: TLabel;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    Label20: TLabel;
    cmbbxBizKind: TComboBox;
    Splitter1: TSplitter;
    grdDetail: TAdvStringGrid;
    CurrencyEdit1: TCurrencyEdit;
    Label3: TLabel;
    Button1: TButton;
    lblConfirmAfter: TLabel;
    chkbxConfirmAfter: TCheckBox;
    btnPaySaveCancel: TLMDButton;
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
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure lblConfirmAfterClick(Sender: TObject);
    procedure btnPaySaveCancelClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM7112: TBM7112;
  SQLText : string;
  FixedColCount, HideColCount : integer;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM7112.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [3..grdMain.ColCount-2] then Format.Format := '#,##0';
end;

procedure TBM7112.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0, 1, 2, grdMain.ColCount-1] then ExportCellAsString := True;
  if GridCol in [3..grdMain.ColCount-2] then ExportCellAsString := False;
end;

procedure TBM7112.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM7112.btnPaySaveCancelClick(Sender: TObject);
var
  xPayMonth : string;
begin
  if MainForm.UserLevel3 = 'N' then begin
    dm1.OraSession1.StartTransaction;
    try
      xPayMonth := StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]);

      SQLText := 'update payplan set '
               + '  co_ca_fixedmoney = 0, '
               + '  co_dr_fixedmoney = 0, '
               + '  ca_ca_fixedmoney = 0, '
               + '  ca_dr_fixedmoney = 0, '
               + '  state_flag = ''1'' '
               + 'where state_flag = ''2'' '
               + '  and pay_month = ''' + xPayMonth + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('지불확정금액을 등록쉬소  하였습니다.', '확인', MB_OK);
      btnFind.OnClick(Self);
    except
      dm1.oraSession1.Rollback;
      Application.MessageBox('지불확정금액 등록취소에 실패했습니다.', '확인', MB_OK);
    end;
  end else begin
    dm1.OraSession1.StartTransaction;
    try
      xPayMonth := StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]);

      SQLText := 'update payplan set '
               + '  co_ca_fixedmoney = 0, '
               + '  co_dr_fixedmoney = 0, '
               + '  ca_ca_fixedmoney = 0, '
               + '  ca_dr_fixedmoney = 0, '
               + '  state_flag = ''1'' '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and state_flag = ''2'' '
               + '  and pay_month = ''' + xPayMonth + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('지불확정금액을 등록쉬소  하였습니다.', '확인', MB_OK);
      btnFind.OnClick(Self);
    except
      dm1.oraSession1.Rollback;
      Application.MessageBox('지불확정금액 등록취소에 실패했습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM7112.btnPaySaveClick(Sender: TObject);
var
  i, n : integer;
  xBranchCode, xPayMonth, xBizCode : string;
  ca_fixedmoney, dr_fixedmoney : Extended;
  Allow : Boolean;
begin
  if MainForm.UserLevel3 = 'N' then begin
    dm1.OraSession1.StartTransaction;
    try
      for i := 2 to grdMain.RowCount-2 do begin
        grdMain.GetCheckBoxState(0, i, Allow);
        if Allow then begin
          for n := 1 to 11 do begin
            ca_fixedmoney := 0;
            dr_fixedmoney := 0;
            case n of
              1 : begin
                    xBranchCode := '201';
                    ca_fixedmoney := grdMain.Floats[5, i];
                    dr_fixedmoney := grdMain.Floats[6, i];
                  end;
              2 : begin
                    xBranchCode := '202';
                    ca_fixedmoney := grdMain.Floats[7, i];
                    dr_fixedmoney := grdMain.Floats[8, i];
                  end;
              3 : begin
                    xBranchCode := '203';
                    ca_fixedmoney := grdMain.Floats[9, i];
                    dr_fixedmoney := grdMain.Floats[10,i];
                  end;
              4 : begin
                    xBranchCode := '204';
                    ca_fixedmoney := grdMain.Floats[11, i];
                    dr_fixedmoney := grdMain.Floats[12, i];
                  end;
              5 : begin
                    xBranchCode := '205';
                    ca_fixedmoney := grdMain.Floats[13, i];
                    dr_fixedmoney := grdMain.Floats[14, i];
                  end;
              6 : begin
                    xBranchCode := '206';
                    ca_fixedmoney := grdMain.Floats[15, i];
                    dr_fixedmoney := grdMain.Floats[16, i];
                  end;
              7 : begin
                    xBranchCode := '207';
                    ca_fixedmoney := grdMain.Floats[17, i];
                    dr_fixedmoney := grdMain.Floats[18, i];
                  end;
              8 : begin
                    xBranchCode := '208';
                    ca_fixedmoney := grdMain.Floats[19, i];
                    dr_fixedmoney := grdMain.Floats[20, i];
                  end;
              9 : begin
                    xBranchCode := '209';
                    ca_fixedmoney := grdMain.Floats[21, i];
                    dr_fixedmoney := grdMain.Floats[22, i];
                  end;
             10 : begin
                    xBranchCode := '210';
                    ca_fixedmoney := grdMain.Floats[23, i];
                    dr_fixedmoney := grdMain.Floats[24, i];
                  end;
             11 : begin
                    xBranchCode := '211';
                    ca_fixedmoney := grdMain.Floats[25, i];
                    dr_fixedmoney := grdMain.Floats[26, i];
                  end;
            end;
            xPayMonth := StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]);
            xBizCode := grdMain.Cells[27, i];

            SQLText := 'select * from payplan '
                     + 'where branchcode = ''' + xBranchCode + ''' '
                     + '  and state_flag = ''1'' '
                     + '  and pay_month = ''' + xPayMonth + ''' '
                     + '  and bizcode = ''' + xBizCode + ''' ';
            with dm1.OraQuery4 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin

                if chkbxConfirmAfter.Checked then begin
                  SQLText := 'update payplan set '
                           + '  co_ca_fixedmoney = ' + FloatToStr(ca_fixedmoney) + ', '
                           + '  co_dr_fixedmoney = ' + FloatToStr(dr_fixedmoney) + ', '
                           + '  ca_ca_fixedmoney = 0, '
                           + '  ca_dr_fixedmoney = 0, '
                           + '  state_flag = ''2'' '
                           + 'where branchcode = ''' + xBranchCode + ''' '
                           + '  and state_flag = ''2'' '
                           + '  and pay_month = ''' + xPayMonth + ''' '
                           + '  and bizcode = ''' + xBizCode + ''' ';
                end else begin
                  SQLText := 'update payplan set '
                           + '  co_ca_fixedmoney = ' + FloatToStr(ca_fixedmoney) + ', '
                           + '  co_dr_fixedmoney = ' + FloatToStr(dr_fixedmoney) + ', '
                           + '  ca_ca_fixedmoney = 0, '
                           + '  ca_dr_fixedmoney = 0, '
                           + '  state_flag = ''2'' '
                           + 'where branchcode = ''' + xBranchCode + ''' '
                           + '  and state_flag = ''1'' '
                           + '  and pay_month = ''' + xPayMonth + ''' '
                           + '  and bizcode = ''' + xBizCode + ''' ';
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
      dm1.OraSession1.Commit;
      Application.MessageBox('지불확정금액을 등록 하였습니다.', '확인', MB_OK);
    except
      dm1.oraSession1.Rollback;
      Application.MessageBox('지불확정금액 등록에 실패했습니다.', '확인', MB_OK);
    end;
  end else begin  //--대리점=단독지점
    dm1.OraSession1.StartTransaction;
    try
      for i := 2 to grdMain.RowCount-2 do begin
        grdMain.GetCheckBoxState(0, i, Allow);
        if Allow then begin
          xBranchCode := MainForm.UserBranchCode;
          ca_fixedmoney := grdMain.Floats[5, i];
          dr_fixedmoney := grdMain.Floats[6, i];
          xPayMonth := StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]);
          xBizCode := grdMain.Cells[27, i];

          SQLText := 'select * from payplan '
                   + 'where branchcode = ''' + xBranchCode + ''' '
                   + '  and state_flag = ''1'' '
                   + '  and pay_month = ''' + xPayMonth + ''' '
                   + '  and bizcode = ''' + xBizCode + ''' ';
          with dm1.OraQuery4 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount = 1 then begin
              if chkbxConfirmAfter.Checked then begin
                SQLText := 'update payplan set '
                         + '  co_ca_fixedmoney = ' + FloatToStr(ca_fixedmoney) + ', '
                         + '  co_dr_fixedmoney = ' + FloatToStr(dr_fixedmoney) + ', '
                         + '  ca_ca_fixedmoney = 0, '
                         + '  ca_dr_fixedmoney = 0, '
                         + '  state_flag = ''2'' '
                         + 'where branchcode = ''' + xBranchCode + ''' '
                         + '  and state_flag = ''2'' '
                         + '  and pay_month = ''' + xPayMonth + ''' '
                         + '  and bizcode = ''' + xBizCode + ''' ';
              end else begin
                SQLText := 'update payplan set '
                         + '  co_ca_fixedmoney = ' + FloatToStr(ca_fixedmoney) + ', '
                         + '  co_dr_fixedmoney = ' + FloatToStr(dr_fixedmoney) + ', '
                         + '  ca_ca_fixedmoney = 0, '
                         + '  ca_dr_fixedmoney = 0, '
                         + '  state_flag = ''2'' '
                         + 'where branchcode = ''' + xBranchCode + ''' '
                         + '  and state_flag = ''1'' '
                         + '  and pay_month = ''' + xPayMonth + ''' '
                         + '  and bizcode = ''' + xBizCode + ''' ';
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
      Application.MessageBox('지불확정금액을 등록 하였습니다.', '확인', MB_OK);
    except
      dm1.oraSession1.Rollback;
      Application.MessageBox('지불확정금액 등록에 실패했습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM7112.btnExcelClick(Sender: TObject);
begin
  if grdMain.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport2(grdMain, AdvGridExcelIO1, '지불 예정 명세서');
  grdMain.SetFocus;
end;

procedure TBM7112.btnFindClick(Sender: TObject);
var
  i, n : integer;
begin
  grdMain.ColCount := 5;
  grdDetail.ColCount := 3;

  if MainForm.UserLevel3 = 'N' then begin
    //--SQLText := 'select * from branch where substr(branchcode,1,2) = ''20'' order by branchcode ';
    SQLText := 'select * from branch where pay_flag = ''0'' order by branchcode ';
  end else begin
    SQLText := 'select * from branch where branchcode = ''' + MainForm.UserBranchCode + ''' ';
  end;

  with dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    i := 4;
    n := 2;
    while not EOF do begin
      with grdMain do begin
        AddColumn;
        AddColumn;
        Cells[i+1, 0] := FieldByName('NickName').AsString;
        MergeCells(i+1, 0, 2, 1);
        Cells[i+1, 1] := '현금';
        Cells[i+2, 1] := '어음';
        ColWidths[i+1] := 100;
        ColWidths[i+2] := 100;
      end;
      with grdDetail do begin
        AddColumn;
        AddColumn;
        Cells[n+1, 0] := FieldByName('NickName').AsString;
        MergeCells(n+1, 0, 2, 1);
        Cells[n+1, 1] := '현금';
        Cells[n+2, 1] := '어음';
        ColWidths[n+1] := 100;
        ColWidths[n+2] := 100;
      end;
      i := i + 2;
      n := n + 2;
      Next;
    end;
    FixedColCount := grdMain.ColCount;
    HideColCount := (27 - grdMain.ColCount);
    grdMain.ColCount := FixedColCount + HideColCount;
    grdMain.HideColumns(FixedColCount, FixedColCount + HideColCount-1);
  end;

  GridClear(grdMain);
  Screen.Cursor := crSQLWait;

  if chkbxConfirmAfter.Checked then begin
    //--확정 후
    if MainForm.UserLevel3 = 'N' then begin
      SQLText := 'select b.bizcode, b.name, b.paybill_kind, decode(b.paybill_kind,''0'',''현금'',''어음'') as paybill_text, '
               + '  b.bizcode, b.biz_no, p.plan201, p.plan202, p.plan203, p.plan204, p.plan205, p.plan206, '
               + '  p.plan207, p.plan208, p.plan209, p.plan210, p.plan211 '
               + 'from biz b, '
               + '  (select bizcode, '
               + '     sum(plan201) as plan201, sum(plan202) as plan202, sum(plan203) as plan203, sum(plan204) as plan204, '
               + '     sum(plan205) as plan205, sum(plan206) as plan206, sum(plan206) as plan207, sum(plan208) as plan208, '
               + '     sum(plan209) as plan209, sum(plan210) as plan210, sum(plan211) as plan211 '
               + '   from '
               + '   (select bizcode, co_ca_fixedmoney as plan201, 0 as plan202, 0 as plan203, 0 as plan204, '
               + '      0 as plan205, 0 as plan206, 0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''201'' '
               + '      and state_flag = ''2'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, co_ca_fixedmoney as plan202, 0 as plan203, 0 as plan204, '
               + '      0 as plan205, 0 as plan206, 0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''202'' '
               + '      and state_flag = ''2'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, co_ca_fixedmoney as plan203, 0 as plan204, '
               + '      0 as plan205, 0 as plan206, 0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''203'' '
               + '      and state_flag = ''2'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, co_ca_fixedmoney as plan204, '
               + '      0 as plan205, 0 as plan206, 0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''204'' '
               + '      and state_flag = ''2'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, 0 as plan204, '
               + '      co_ca_fixedmoney as plan205, 0 as plan206, 0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210 '
               + '    from payplan '
               + '    where branchcode = ''205'' '
               + '      and state_flag = ''2'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, 0 as plan204, 0 as plan205, '
               + '      co_ca_fixedmoney as plan206, 0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''206'' '
               + '      and state_flag = ''2'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, 0 as plan204, 0 as plan205, 0 as plan206, '
               + '      co_ca_fixedmoney as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''207'' '
               + '      and state_flag = ''2'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, 0 as plan204, 0 as plan205, 0 as plan206, '
               + '      0 as plan207, co_ca_fixedmoney as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''208'' '
               + '      and state_flag = ''2'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, 0 as plan204, 0 as plan205, 0 as plan206, '
               + '      0 as plan207, 0 as plan208, co_ca_fixedmoney as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''209'' '
               + '      and state_flag = ''2'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, 0 as plan204, 0 as plan205, 0 as plan206, '
               + '      0 as plan207, 0 as plan208, 0 as plan209, co_ca_fixedmoney as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''210'' '
               + '      and state_flag = ''2'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, 0 as plan204, 0 as plan205, 0 as plan206, '
               + '      0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, co_ca_fixedmoney as plan211 '
               + '    from payplan '
               + '    where branchcode = ''211'' '
               + '      and state_flag = ''2'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   ) '
               + '   group by bizcode) p '
               + 'where p.bizcode = b.bizcode ';
      if cmbbxBizKind.ItemIndex <> 0 then begin
        SQLText := SQLText
               + '  and b.biz_kind = ''' + IntToStr(cmbbxBizKind.ItemIndex) + ''' ';
      end;
      SQLText := SQLText
               + 'order by b.bizcode ';
    end else begin
      SQLText := 'select b.bizcode, b.name, b.paybill_kind, decode(b.paybill_kind,''0'',''현금'',''어음'') as paybill_text, '
               + '  b.bizcode, b.biz_no, p.plan201, p.plan202, p.plan203, p.plan204, p.plan205, p.plan206, '
               + '  p.plan207, p.plan208, p.plan209, p.plan210, p.plan211 '
               + 'from biz b, '
               + '  (select bizcode, '
               + '     sum(plan201) as plan201, sum(plan202) as plan202, sum(plan203) as plan203, sum(plan204) as plan204, '
               + '     sum(plan205) as plan205, sum(plan206) as plan206, sum(plan207) as plan207, sum(plan208) as plan208, '
               + '     sum(plan209) as plan209, sum(plan210) as plan210, sum(plan211) as plan211 '
               + '   from '
               + '   (select bizcode, co_ca_fixedmoney as plan201, 0 as plan202, 0 as plan203, 0 as plan204, '
               + '      0 as plan205, 0 as plan206, 0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '      and state_flag = ''2'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   ) '
               + '   group by bizcode) p '
               + 'where p.bizcode = b.bizcode ';
      if cmbbxBizKind.ItemIndex <> 0 then begin
        SQLText := SQLText
               + '  and b.biz_kind = ''' + IntToStr(cmbbxBizKind.ItemIndex) + ''' ';
      end;
      SQLText := SQLText
               + 'order by b.bizcode ';
    end;
  end else begin
    //--확정 전
    if MainForm.UserLevel3 = 'N' then begin
      SQLText := 'select b.bizcode, b.name, b.paybill_kind, decode(b.paybill_kind,''0'',''현금'',''어음'') as paybill_text, '
               + '  b.bizcode, b.biz_no, p.plan201, p.plan202, p.plan203, p.plan204, p.plan205, p.plan206, '
               + '  p.plan207, p.plan208, p.plan209, p.plan210, p.plan211 '
               + 'from biz b, '
               + '  (select bizcode, '
               + '     sum(plan201) as plan201, sum(plan202) as plan202, sum(plan203) as plan203, sum(plan204) as plan204, '
               + '     sum(plan205) as plan205, sum(plan206) as plan206, sum(plan207) as plan207, sum(plan208) as plan208, '
               + '     sum(plan209) as plan209, sum(plan210) as plan210, sum(plan211) as plan211 '
               + '   from '
               + '   (select bizcode, co_ca_planmoney as plan201, 0 as plan202, 0 as plan203, 0 as plan204, '
               + '      0 as plan205, 0 as plan206, 0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''201'' '
               + '      and state_flag = ''1'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, co_ca_planmoney as plan202, 0 as plan203, 0 as plan204, '
               + '      0 as plan205, 0 as plan206, 0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''202'' '
               + '      and state_flag = ''1'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, co_ca_planmoney as plan203, 0 as plan204, '
               + '      0 as plan205, 0 as plan206, 0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''203'' '
               + '      and state_flag = ''1'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, co_ca_planmoney as plan204, '
               + '      0 as plan205, 0 as plan206, 0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''204'' '
               + '      and state_flag = ''1'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, 0 as plan204, '
               + '      co_ca_planmoney as plan205, 0 as plan206, 0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''205'' '
               + '      and state_flag = ''1'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, 0 as plan204, 0 as plan205, '
               + '      co_ca_planmoney as plan206, 0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''206'' '
               + '      and state_flag = ''1'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, 0 as plan204, 0 as plan205, 0 as plan206, '
               + '      co_ca_planmoney as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''207'' '
               + '      and state_flag = ''1'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, 0 as plan204, 0 as plan205, 0 as plan206, '
               + '      0 as plan207, co_ca_planmoney as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''208'' '
               + '      and state_flag = ''1'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, 0 as plan204, 0 as plan205, 0 as plan206, '
               + '      0 as plan207, 0 as plan208, co_ca_planmoney as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''209'' '
               + '      and state_flag = ''1'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, 0 as plan204, 0 as plan205, 0 as plan206, '
               + '      0 as plan207, 0 as plan208, 0 as plan209, co_ca_planmoney as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''210'' '
               + '      and state_flag = ''1'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   union all '
               + '    select bizcode, 0 as plan201, 0 as plan202, 0 as plan203, 0 as plan204, 0 as plan205, 0 as plan206, '
               + '      0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, co_ca_planmoney as plan211 '
               + '    from payplan '
               + '    where branchcode = ''211'' '
               + '      and state_flag = ''1'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   ) '
               + '   group by bizcode) p '
               + 'where p.bizcode = b.bizcode ';
      if cmbbxBizKind.ItemIndex <> 0 then begin
        SQLText := SQLText
               + '  and b.biz_kind = ''' + IntToStr(cmbbxBizKind.ItemIndex) + ''' ';
      end;
      SQLText := SQLText
               + 'order by b.bizcode ';
    end else begin
      SQLText := 'select b.bizcode, b.name, b.paybill_kind, decode(b.paybill_kind,''0'',''현금'',''어음'') as paybill_text, '
               + '  b.bizcode, b.biz_no, p.plan201, p.plan202, p.plan203, p.plan204, p.plan205, p.plan206, '
               + '  p.plan207, p.plan208, p.plan209, p.plan210, p.plan211 '
               + 'from biz b, '
               + '  (select bizcode, '
               + '     sum(plan201) as plan201, sum(plan202) as plan202, sum(plan203) as plan203, sum(plan204) as plan204, '
               + '     sum(plan205) as plan205, sum(plan206) as plan206, sum(plan207) as plan207, sum(plan208) as plan208, '
               + '     sum(plan209) as plan209, sum(plan210) as plan210, sum(plan211) as plan211 '
               + '   from '
               + '   (select bizcode, co_ca_planmoney as plan201, 0 as plan202, 0 as plan203, 0 as plan204, '
               + '      0 as plan205, 0 as plan206, 0 as plan207, 0 as plan208, 0 as plan209, 0 as plan210, 0 as plan211 '
               + '    from payplan '
               + '    where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '      and state_flag = ''1'' '
               + '      and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
               + '   ) '
               + '   group by bizcode) p '
               + 'where p.bizcode = b.bizcode ';
      if cmbbxBizKind.ItemIndex <> 0 then begin
        SQLText := SQLText
               + '  and b.biz_kind = ''' + IntToStr(cmbbxBizKind.ItemIndex) + ''' ';
      end;
      SQLText := SQLText
               + 'order by b.bizcode ';
    end;
  end;
  with dm1.OraQuery4, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 4;
    end else begin
      RowCount := RecordCount+3;
      BeginUpdate;
      for i := 2 to RecordCount+1 do begin
        AddCheckBox(0, i, False, True);
        Cells[1,  i] := FieldByName('name').AsString;
        Cells[2,  i] := FieldByName('paybill_text').AsString;
        Floats[3, i] := FieldByName('plan201').AsFloat + FieldByName('plan202').AsFloat
                      + FieldByName('plan203').AsFloat + FieldByName('plan204').AsFloat
                      + FieldByName('plan205').AsFloat + FieldByName('plan206').AsFloat
                      + FieldByName('plan207').AsFloat + FieldByName('plan208').AsFloat
                      + FieldByName('plan209').AsFloat + FieldByName('plan210').AsFloat
                      + FieldByName('plan211').AsFloat;
        Floats[4, i] := 0;
        Floats[5, i] := FieldByName('plan201').AsFloat;
        Floats[6, i] := 0;
        Floats[7, i] := FieldByName('plan202').AsFloat;
        Floats[8, i] := 0;
        Floats[9, i] := FieldByName('plan203').AsFloat;
        Floats[10,i] := 0;
        Floats[11,i] := FieldByName('plan204').AsFloat;
        Floats[12,i] := 0;
        Floats[13,i] := FieldByName('plan205').AsFloat;
        Floats[14,i] := 0;
        Floats[15,i] := FieldByName('plan206').AsFloat;
        Floats[16,i] := 0;
        Floats[17,i] := FieldByName('plan207').AsFloat;
        Floats[18,i] := 0;
        Floats[19,i] := FieldByName('plan208').AsFloat;;
        Floats[20,i] := 0;
        Floats[21,i] := FieldByName('plan209').AsFloat;;
        Floats[22,i] := 0;
        Floats[23,i] := FieldByName('plan210').AsFloat;;
        Floats[24,i] := 0;
        Floats[25,i] := FieldByName('plan211').AsFloat;;
        Floats[26,i] := 0;

        Cells[27, i] := FieldByName('bizcode').AsString;
        Next;
      end;
      for i := 1 to RowCount-2 do SetCheckBoxState(0, i, True);
      EndUpdate;

      Cells[0,  RowCount-1] := '';
      Cells[1,  RowCount-1] := '합계 : ' + FloatToStr(RowCount-2) + ' 건';
      Cells[2,  RowCount-1] := '';
      Floats[3, RowCount-1] := ColumnSum(3, 1,RowCount-2);
      Floats[4, RowCount-1] := ColumnSum(4, 1,RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 1,RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 1,RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 1,RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 1,RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 1,RowCount-2);
      Floats[10,RowCount-1] := ColumnSum(10,1,RowCount-2);
      Floats[11,RowCount-1] := ColumnSum(11,1,RowCount-2);
      Floats[12,RowCount-1] := ColumnSum(12,1,RowCount-2);
      Floats[13,RowCount-1] := ColumnSum(13,1,RowCount-2);
      Floats[14,RowCount-1] := ColumnSum(14,1,RowCount-2);
      Floats[15,RowCount-1] := ColumnSum(15,1,RowCount-2);
      Floats[16,RowCount-1] := ColumnSum(16,1,RowCount-2);
      Floats[17,RowCount-1] := ColumnSum(17,1,RowCount-2);
      Floats[18,RowCount-1] := ColumnSum(18,1,RowCount-2);
      Floats[19,RowCount-1] := ColumnSum(19,1,RowCount-2);
      Floats[20,RowCount-1] := ColumnSum(20,1,RowCount-2);
      Floats[21,RowCount-1] := ColumnSum(21,1,RowCount-2);
      Floats[22,RowCount-1] := ColumnSum(22,1,RowCount-2);
      Floats[23,RowCount-1] := ColumnSum(23,1,RowCount-2);
      Floats[24,RowCount-1] := ColumnSum(24,1,RowCount-2);
      Floats[25,RowCount-1] := ColumnSum(25,1,RowCount-2);
      Floats[26,RowCount-1] := ColumnSum(26,1,RowCount-2);
      FloatingFooter.Invalidate;
    end;

    grdDetail.BeginUpdate;
    for n := 1 to 24 do grdDetail.Floats[n, 2] := 0;
    for n := 1 to 24 do grdDetail.Floats[n, 3] := grdMain.Floats[n+2, grdMain.RowCount-1];
    for n := 1 to 24 do grdDetail.Floats[n, 4] := grdDetail.Floats[n, 3]- grdDetail.Floats[n, 2];
    grdDetail.EndUpdate;
    Application.ProcessMessages;
    Row := 2;
    SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM7112.edtPayDateExit(Sender: TObject);
begin
  if Length(Trim(StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]))) = 0 then Exit;

  edtPayDate.Text := StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]);
  if Length(Trim(edtPayDate.Text)) = 6 then begin
    edtPayDate.Text := Copy(edtPayDate.Text,1,4) + '-' + Copy(edtPayDate.Text,5,2);
  end else begin
    edtPayDate.Text := '';
  end;
end;

procedure TBM7112.edtPayDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM7112.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM7112.FormCreate(Sender: TObject);
var
  i : integer;
begin
  with grdMain do begin
    for i := 0 to 2 do begin
      MergeCells(i, 0, 1, 2);
    end;
    MergeCells(3, 0, 2, 1);
    Cells[3, 1] := '현금';
    Cells[4, 1] := '어음';
  end;
  with grdDetail do begin
    MergeCells(0, 0, 1, 2);
    MergeCells(1, 0, 2, 1);
    Cells[1, 1] := '현금';
    Cells[2, 1] := '어음';
  end;
end;

procedure TBM7112.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFind.OnClick(Self);
    VK_F8 : btnPaySave.OnClick(Self);
    VK_F9 : btnPaySaveCancel.OnClick(Self);
  end;
end;

procedure TBM7112.FormShow(Sender: TObject);
begin
  edtPayDate.Text := FormatDateTime('yyyy-mm', IncMonth(Now(),-1));
  cmbbxBizKind.ItemIndex := 1;
  edtPayDate.SetFocus;
end;

procedure TBM7112.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..25]) then HAlign := taRightJustify;
end;

procedure TBM7112.grdMainCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [0..grdMain.ColCount-1] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM7112.grdMainClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMain do begin
    SortSettings.Column := ACol;
    grdMain.UnHideColumns(FixedColCount, FixedColCount + HideColCount-1);
    QSort;
    grdMain.HideColumns(FixedColCount, FixedColCount + HideColCount-1);
  end;
end;

procedure TBM7112.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) or (ACol in [0, 2, grdMain.ColCount-1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..grdMain.ColCount-2]) then HAlign := taRightJustify;
end;

procedure TBM7112.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol in [3, 4]) and (ARow > 1) and (ARow < grdMain.RowCount-1) then ABrush.Color := clInfoBk;
end;

procedure TBM7112.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0, 1, 2 : AStyle := ssAlphabetic;
    3..26 : AStyle := ssFinancial;
  end;
end;

procedure TBM7112.lblConfirmAfterClick(Sender: TObject);
begin
  chkbxConfirmAfter.Checked := not chkbxConfirmAfter.Checked;
end;

end.
