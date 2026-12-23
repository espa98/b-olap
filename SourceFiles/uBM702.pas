unit uBM702;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox;

type
  TBM702 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label54: TLabel;
    Label3: TLabel;
    grdDetail1: TAdvStringGrid;
    btnPaySave: TLMDButton;
    btnPaySaveCancel: TLMDButton;
    lblBranchName: TLabel;
    edtFindBizCode: TEdit;
    edtFindBizName: TEdit;
    Label4: TLabel;
    Label2: TLabel;
    btnFind: TLMDButton;
    edtPayDate: TEdit;
    Label5: TLabel;
    grdPayPlan: TAdvStringGrid;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    grdPayDecision: TAdvStringGrid;
    LMDSimplePanel1: TLMDSimplePanel;
    edtDraftNo: TEdit;
    edtDraftFinishDate: TEdit;
    Label15: TLabel;
    Shape10: TShape;
    Label16: TLabel;
    Shape11: TShape;
    Label14: TLabel;
    Shape9: TShape;
    memMemo: TMemo;
    grdDrafDate: TAdvStringGrid;
    StatusBar1: TStatusBar;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure edtFindBizNameExit(Sender: TObject);
    procedure edtDraftFinishDateExit(Sender: TObject);
    procedure edtPayDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnFindClick(Sender: TObject);
    procedure grdPayPlanGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtPayDateExit(Sender: TObject);
    procedure grdDrafDateGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdPayDecisionCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdPayDecisionCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdPayDecisionGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdPayDecisionGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure grdPayDecisionRowChanging(Sender: TObject; OldRow,
      NewRow: Integer; var Allow: Boolean);
    procedure btnPaySaveClick(Sender: TObject);
    procedure btnPaySaveCancelClick(Sender: TObject);
    procedure grdPayDecisionGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM702: TBM702;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM702.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM702.btnPaySaveClick(Sender: TObject);
var
  i : integer;
begin
  for i := 2 to grdPayDecision.RowCount-2 do begin
    if grdPayDecision.Cells[9, i] = '3' then begin
      Application.MessageBox('지불등록이 완료된 자료입니다.', '확인', MB_OK);
      grdPayDecision.SetFocus;
      Exit;
    end;
  end;

  dm1.OraSession1.StartTransaction;
  try
    with grdPayDecision do begin

      for i := 2 to RowCount-2 do begin
        if (Floats[1, i] = 0) and (Floats[2, i] = 0) and (Floats[3, i] = 0) and
           (Floats[4, i] = 0) and (Floats[5, i] = 0) and (Floats[6, i] = 0) then begin
          Continue;
        end;

        //--Payplan
        SQLText := 'select * from payplan '
                 + 'where branchcode = ''' + Cells[8, i] + ''' '
                 + '  and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
                 + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
        with dm1.OraQuery4 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 0 then begin
            SQLText := 'insert into payplan (branchcode, pay_month, bizcode, state_flag, decision_date, '
                     + '  co_ca_decisionmoney, co_dr_decisionmoney, '
                     + '  ca_ca_decisionmoney, ca_dr_decisionmoney) '
                     + 'values ('
                     + ' ''' + Cells[8, i] + ''', '
                     + ' ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''', '
                     + ' ''' + edtFindBizCode.Text + ''', '
                     + ' ''3'', '
                     + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                     + '   ' + FloatToStr(Floats[1, i]) + ', '
                     + '   ' + FloatToStr(Floats[2, i]) + ', '
                     + '   ' + FloatToStr(Floats[4, i]) + ', '
                     + '   ' + FloatToStr(Floats[5, i]) + ') ';
          end else begin
            SQLText := 'update payplan set '
                     + ' co_ca_decisionmoney = ' + FloatToStr(Floats[1, i]) + ', '
                     + ' co_dr_decisionmoney = ' + FloatToStr(Floats[2, i]) + ', '
                     + ' ca_ca_decisionmoney = ' + FloatToStr(Floats[4, i]) + ', '
                     + ' ca_dr_decisionmoney = ' + FloatToStr(Floats[5, i]) + ', '
                     + ' decision_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                     + ' state_flag = ''3'' '
                     + 'where branchcode = ''' + Cells[8, i] + ''' '
                     + '  and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
                     + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
          end;
          with dm1.OraQuery8 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;

        //--Pay
        SQLText := 'select nvl(max(pay_no+1),' + FormatDateTime('yyyymmdd', Now()) + '0001) as max_no '
                 + 'from pay '
                 + 'where branchcode = ''' + Cells[8, i] + ''' '
                 + '  and pay_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' ';
        with dm1.OraQuery3 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        SQLText := 'insert into pay (branchcode, pay_no, pay_date, bizcode, '
                 + '  co_ca_decisionmoney, co_dr_decisionmoney, co_on_decisionmoney, '
                 + '  ca_ca_decisionmoney, ca_dr_decisionmoney, ca_on_decisionmoney, '
                 + '  draft_finish_date, draft_no, emp_no, reg_date, memo) '
                 + 'values ('
                 + ' ''' + Cells[8, i] + ''', '
                 + ' ''' + dm1.OraQuery3.FieldByName('max_no').AsString + ''', '
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + ' ''' + edtFindBizCode.Text + ''', '
                 + ' '   + FloatToStr(Floats[1, i]) + ', '
                 + ' '   + FloatToStr(Floats[2, i]) + ', '
                 + ' '   + FloatToStr(Floats[3, i]) + ', '
                 + ' '   + FloatToStr(Floats[4, i]) + ', '
                 + ' '   + FloatToStr(Floats[5, i]) + ', '
                 + ' '   + FloatToStr(Floats[6, i]) + ', '
                 + ' ''' + StringReplace(edtDraftFinishDate.Text,'-','',[rfReplaceAll]) + ''', '
                 + ' ''' + edtDraftNo.Text + ''', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + ' ''' + memMemo.Text + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('지불결재금액 등록에 성공했습니다.', '확인', MB_OK);
    btnPaySaveCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('지불결재금액 등록에 실패했습니다.', '확인', MB_OK);
  end;
  edtFindBizName.SetFocus;
end;

procedure TBM702.btnPaySaveCancelClick(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
  GridClear(grdDetail1);
  GridClear(grdPayPlan);
  GridClear(grdPayDecision);
  GridClear(grdDrafDate);
  edtDraftNo.Clear;
  edtDraftFinishDate.Clear;
  memMemo.Clear;
  edtFindBizName.SetFocus;
end;

procedure TBM702.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  SQLText := 'select * from branch order by branchcode';
  with dm1.OraQuery3 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      grdDetail1.RowCount := 3;
      Exit;
    end else begin
      grdDetail1.RowCount := RecordCount+2;
    end;
  end;

  i := 0;
  grdDetail1.BeginUpdate;
  while not dm1.OraQuery3.Eof do begin
    Inc(i);
    grdDetail1.Cells[0, i] := dm1.OraQuery3.FieldByName('name').AsString;

    SQLText := 'select limit_money, guaranty_money, direct_flag, purchase_flag '
             + 'from bizde '
             + 'where branchcode = ''' + dm1.OraQuery3.fieldbyname('branchcode').asstring + ''' '
             + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
    with dm1.OraQuery4, grdDetail1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Floats[1,i] := 0;
        Floats[2,i] := 0;
        Cells[3, i] := '';
      end else begin
        Floats[1,i] := FieldByName('limit_money').AsCurrency;
        Floats[2,i] := FieldByName('guaranty_money').AsCurrency;
        Cells[3, i] := '';
        if (FieldByName('direct_flag').AsString = '1') and (FieldByName('purchase_flag').AsString = '0') then
          Cells[3, i] := '직거래';
        if (FieldByName('direct_flag').AsString = '0') and (FieldByName('purchase_flag').AsString = '1') then
          Cells[3, i] := '현매거래';
        if (FieldByName('direct_flag').AsString = '1') and (FieldByName('purchase_flag').AsString = '1') then
          Cells[3, i] := '직거래/현매';
      end;
    end;

    SQLText := 'select prev_left_money as prev_left_money, '
             + '  (prev_co_money+prev_se_money+prev_ca_money) as prev_stock_money, '
             + '  (buy_co_money+buy_se_money+buy_ca_money) as buy_money, '
             + '  buy_ca_money as buy_money3, '
             + '  (sale_co_money+sale_se_money+sale_ca_money) as sale_money, '
             + '  (return_co_money+return_se_money+return_ca_money) as return_money, '
             + '  (pay_co_money+pay_ca_money) as pay_money, '
             + '  (stockfix_co_money+stockfix_se_money+stockfix_ca_money) as stockfix_money, '
             + '  (stock_co_money+stock_se_money+stock_ca_money) as stock_money, '
             + '  left_money '
             + 'from month_summary '
             + 'where branchcode = ''' + dm1.OraQuery3.fieldbyname('branchcode').asstring + ''' '
             + '  and bizcode = ''' + edtFindBizCode.Text + ''' '
             + '  and summary_date = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' ';
    with dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        grdDetail1.Floats[4, i] := 0;
        grdDetail1.Floats[5, i] := 0;
        grdDetail1.Floats[6, i] := 0;
        grdDetail1.Floats[7, i] := 0;
        grdDetail1.Floats[8, i] := 0;
        grdDetail1.Floats[9, i] := 0;
        grdDetail1.Floats[10,i] := 0;
        grdDetail1.Floats[11,i] := 0;
        grdDetail1.Floats[12,i] := 0;
        grdDetail1.Floats[14,i] := 0;
      end else begin
        grdDetail1.Floats[4, i] := FieldByName('prev_left_money').AsCurrency;
        grdDetail1.Floats[5, i] := FieldByName('buy_money').AsCurrency;
        grdDetail1.Floats[6, i] := FieldByName('return_money').AsCurrency;
        grdDetail1.Floats[7, i] := FieldByName('pay_money').AsCurrency;
        grdDetail1.Floats[8, i] := FieldByName('left_money').AsCurrency;
        grdDetail1.Floats[9, i] := FieldByName('stock_money').AsCurrency;
        grdDetail1.Floats[10,i] := grdDetail1.Floats[8, i] - grdDetail1.Floats[9, i];
        grdDetail1.Floats[11,i] := FieldByName('sale_money').AsCurrency;
        grdDetail1.Floats[12,i] := FieldByName('buy_money3').AsCurrency;
        grdDetail1.Floats[14,i] := FieldByName('stockfix_money').AsCurrency;
      end;
    end;

    SQLText := 'select sum(money) as settle_money from settle '
             + 'where branchcode = ''' + dm1.OraQuery3.fieldbyname('branchcode').asstring + ''' '
             + '  and bizcode = ''' + edtFindBizCode.Text + ''' '
             + '  and settle_date like ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + '%'' ';
    with dm1.OraQuery4, grdDetail1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Floats[13, i] := 0;
      end else begin
        Floats[13, i] := FieldByName('settle_money').AsCurrency;
      end;
    end;
    dm1.OraQuery3.Next;
  end;
  grdDetail1.EndUpdate;

  with grdDetail1 do begin
    Cells[0,  RowCount-1] := '합      계';
    Floats[1, RowCount-1] := ColumnSum(1, 1,RowCount-1);
    Floats[2, RowCount-1] := ColumnSum(2, 1,RowCount-1);
    Floats[4, RowCount-1] := ColumnSum(4, 1,RowCount-1);
    Floats[5, RowCount-1] := ColumnSum(5, 1,RowCount-1);
    Floats[6, RowCount-1] := ColumnSum(6, 1,RowCount-1);
    Floats[7, RowCount-1] := ColumnSum(7, 1,RowCount-1);
    Floats[8, RowCount-1] := ColumnSum(8, 1,RowCount-1);
    Floats[9, RowCount-1] := ColumnSum(9, 1,RowCount-1);
    Floats[10,RowCount-1] := ColumnSum(10,1,RowCount-1);
    Floats[11,RowCount-1] := ColumnSum(11,1,RowCount-1);
    Floats[12,RowCount-1] := ColumnSum(12,1,RowCount-1);
    Floats[13,RowCount-1] := ColumnSum(13,1,RowCount-1);
    Floats[14,RowCount-1] := ColumnSum(14,1,RowCount-1);
    FloatingFooter.Invalidate;
  end;
  grdDetail1.Row := 1;

  SQLText := 'select distinct to_date(pay_date) as pay_date, to_date(draft_finish_date) as draft_date '
           + 'from pay '
           + 'where bizcode = ''' + edtFindBizCode.Text + ''' '
           + '  and draft_finish_date is not null '
           + 'order by pay_date ';
  with dm1.OraQuery7, grdDrafDate do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Dates[0, i] := FieldByName('pay_date').asdatetime;
        Dates[1, i] := FieldByName('draft_date').asdatetime;
        Next;
      end;
      EndUpdate;
      Row := RowCount-1;
    end else begin
      RowCount := 2;
    end;
  end;

  SQLText := 'select b.branchcode, b.name, '
           + '  nvl(p.co_ca_planmoney,0) co_ca_planmoney, nvl(p.co_dr_planmoney,0) co_dr_planmoney, '
           + '  nvl(p.ca_ca_planmoney,0) ca_ca_planmoney, nvl(p.ca_dr_planmoney,0) ca_dr_planmoney, '
           + '  nvl(p.co_ca_fixedmoney,0) co_ca_fixedmoney, nvl(p.co_dr_fixedmoney,0) co_dr_fixedmoney, '
           + '  nvl(p.ca_ca_fixedmoney,0) ca_ca_fixedmoney, nvl(p.ca_dr_fixedmoney,0) ca_dr_fixedmoney, '
           + '  nvl(p.co_ca_decisionmoney,0) co_ca_decisionmoney, nvl(p.co_dr_decisionmoney,0) co_dr_decisionmoney, '
           + '  nvl(p.co_on_decisionmoney,0) co_on_decisionmoney, nvl(p.ca_ca_decisionmoney,0) ca_ca_decisionmoney, '
           + '  nvl(p.ca_dr_decisionmoney,0) ca_dr_decisionmoney, nvl(p.ca_on_decisionmoney,0) ca_on_decisionmoney, '
           + '  nvl(p.state_flag,''2'') as state_flag '
           + 'from branch b, '
           + '    (select branchcode, '
           + '       co_ca_planmoney, co_dr_planmoney, ca_ca_planmoney, ca_dr_planmoney, '
           + '       co_ca_fixedmoney, co_dr_fixedmoney, ca_ca_fixedmoney, ca_dr_fixedmoney, '
           + '       co_ca_decisionmoney, co_dr_decisionmoney, co_on_decisionmoney, ca_ca_decisionmoney, '
           + '       ca_dr_decisionmoney, ca_on_decisionmoney, state_flag '
           + '     from payplan '
           + '     where pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '       and bizcode = ''' + edtFindBizCode.Text + ''') p '
           + 'where b.branchcode = p.branchcode(+) '
           + 'order by b.branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    grdPayPlan.RowCount := RecordCount + 3;
    grdPayDecision.RowCount := RecordCount + 3;
    grdPayPlan.BeginUpdate;
    grdPayDecision.BeginUpdate;
    for i := 2 to grdPayPlan.RowCount-2 do begin
      with grdPayPlan do begin
        Cells[0, i] := FieldByName('name').AsString;
        Floats[1,i] := FieldByName('co_ca_planmoney').AsFloat;
        Floats[2,i] := FieldByName('co_dr_planmoney').AsFloat;
        Floats[3,i] := FieldByName('ca_ca_planmoney').AsFloat;
        Floats[4,i] := FieldByName('ca_dr_planmoney').AsFloat;
        Floats[5,i] := FieldByName('co_ca_fixedmoney').AsFloat;
        Floats[6,i] := FieldByName('co_dr_fixedmoney').AsFloat;
        Floats[7,i] := FieldByName('ca_ca_fixedmoney').AsFloat;
        Floats[8,i] := FieldByName('ca_dr_fixedmoney').AsFloat;
        Floats[9,i] := Floats[5,i]+Floats[6,i]+Floats[7,i]+Floats[8,i];
        Cells[10,i] := FieldByName('branchcode').AsString;
        Cells[11,i] := FieldByName('state_flag').AsString;
      end;
      with grdPayDecision do begin
        Cells[0, i] := FieldByName('name').AsString;
        if FieldByName('state_flag').AsString = '3' then begin
          Floats[1,i] := FieldByName('co_ca_decisionmoney').AsFloat;
          Floats[2,i] := FieldByName('co_dr_decisionmoney').AsFloat;
          Floats[3,i] := FieldByName('co_on_decisionmoney').AsFloat;
          Floats[4,i] := FieldByName('ca_ca_decisionmoney').AsFloat;
          Floats[5,i] := FieldByName('ca_dr_decisionmoney').AsFloat;
          Floats[6,i] := FieldByName('ca_on_decisionmoney').AsFloat;
        end else begin
          Floats[1,i] := FieldByName('co_ca_fixedmoney').AsFloat;
          Floats[2,i] := FieldByName('co_dr_fixedmoney').AsFloat;
          Floats[3,i] := FieldByName('co_on_decisionmoney').AsFloat;
          Floats[4,i] := FieldByName('ca_ca_fixedmoney').AsFloat;
          Floats[5,i] := FieldByName('ca_dr_fixedmoney').AsFloat;
          Floats[6,i] := FieldByName('ca_on_decisionmoney').AsFloat;
        end;
        Floats[7,i] := Floats[1,i]+Floats[2,i]+Floats[3,i]+Floats[4,i]+Floats[5,i]+Floats[6,i];
        Cells[8, i] := FieldByName('branchcode').AsString;
        Cells[9, i] := FieldByName('state_flag').AsString;
      end;
      Next;
    end;
    grdPayPlan.EndUpdate;
    grdPayDecision.EndUpdate;

    with grdPayPlan do begin
      Cells[0, RowCount-1] := '합    계';
      Floats[1,RowCount-1] := ColumnSum(1,2,RowCount-2);
      Floats[2,RowCount-1] := ColumnSum(2,2,RowCount-2);
      Floats[3,RowCount-1] := ColumnSum(3,2,RowCount-2);
      Floats[4,RowCount-1] := ColumnSum(4,2,RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5,2,RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6,2,RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7,2,RowCount-2);
      Floats[8,RowCount-1] := ColumnSum(8,2,RowCount-2);
      Floats[9,RowCount-1] := ColumnSum(9,2,RowCount-2);
      FloatingFooter.Invalidate;
    end;
    with grdPayDecision do begin
      Cells[0, RowCount-1] := '합    계';
      Floats[1,RowCount-1] := ColumnSum(1,2,RowCount-2);
      Floats[2,RowCount-1] := ColumnSum(2,2,RowCount-2);
      Floats[3,RowCount-1] := ColumnSum(3,2,RowCount-2);
      Floats[4,RowCount-1] := ColumnSum(4,2,RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5,2,RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6,2,RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7,2,RowCount-2);
      FloatingFooter.Invalidate;
    end;
    grdPayDecision.OnRowChanging(Sender, 0, 2, Allow);
  end;
  Screen.Cursor := crDefault;

  edtDraftNo.Clear;
  edtDraftFinishDate.Clear;
  memMemo.Text := '정기지불';
  grdPayDecision.SetFocus;
end;

procedure TBM702.edtPayDateExit(Sender: TObject);
begin
  if Length(Trim(StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]))) = 0 then Exit;

  edtPayDate.Text := StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]);
  if Length(Trim(edtPayDate.Text)) = 6 then begin
    edtPayDate.Text := Copy(edtPayDate.Text,1,4) + '-' + Copy(edtPayDate.Text,5,2);
  end else begin
    edtPayDate.Text := '';
  end;
end;

procedure TBM702.edtPayDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM702.edtDraftFinishDateExit(Sender: TObject);
begin
  if Length(Trim(StringReplace(edtDraftFinishDate.Text,'-','',[rfReplaceAll]))) = 0 then Exit;

  edtDraftFinishDate.Text := StringReplace(edtDraftFinishDate.Text,'-','',[rfReplaceAll]);
  if Length(Trim(edtDraftFinishDate.Text)) = 8 then begin
    edtDraftFinishDate.Text := Copy(edtDraftFinishDate.Text,1,4) + '-'
                             + Copy(edtDraftFinishDate.Text,5,2) + '-'
                             + Copy(edtDraftFinishDate.Text,7,2);
  end else if Length(Trim(edtDraftFinishDate.Text)) = 6 then begin
    edtDraftFinishDate.Text := '20'
                             + Copy(edtDraftFinishDate.Text,1,2) + '-'
                             + Copy(edtDraftFinishDate.Text,3,2) + '-'
                             + Copy(edtDraftFinishDate.Text,5,2);
  end else begin
    edtDraftFinishDate.Text := '';
  end;
end;

procedure TBM702.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
end;

procedure TBM702.edtFindBizNameExit(Sender: TObject);
begin
  if not edtFindBizName.Modified then Exit;

  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    edtFindBizName.SetFocus;
    Exit;
  end;
end;

procedure TBM702.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtFindBizName.Text)) = 0 then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from biz where name Like ''%' + Trim(edtFindBizName.Text) + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtFindBizName.Text := FieldByName('name').AsString;
        edtFindBizCode.Text := FieldByName('bizcode').AsString;
      end else begin
        BizFind1 := TBizFind1.Create(Self);
        try
          BizFind1.txtSelectName := edtFindBizName.Text;
          BizFind1.ShowModal;
        finally
          if BizFind1.ModalResult = mrOk then begin
            Self.edtFindBizName.Text := BizFind1.txtSelectName;
            Self.edtFindBizCode.Text := BizFind1.txtSelectCode;
          end else begin
            Self.edtFindBizName.Clear;
            Self.edtFindBizCode.Clear;
          end;
          BizFind1.Free;
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM702.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM702.FormCreate(Sender: TObject);
begin
  grdPayPlan.HideColumns(10, 12);
  grdPayDecision.HideColumns(8, 10);
  with grdPayPlan do begin
    MergeCells(0,0,1,2);
    MergeCells(1,0,4,1);
    Cells[1,1] := '위탁/현금';
    Cells[2,1] := '위탁/어음';
    Cells[3,1] := '현매/현금';
    Cells[4,1] := '현매/어음';
    MergeCells(5,0,5,1);
    Cells[5,1] := '위탁/현금';
    Cells[6,1] := '위탁/어음';
    Cells[7,1] := '현매/현금';
    Cells[8,1] := '현매/어음';
    Cells[9,1] := '합계';
  end;
  with grdPayDecision do begin
    MergeCells(0,0,1,2);
    MergeCells(1,0,6,1);
    Cells[1,1] := '위탁/현금';
    Cells[2,1] := '위탁/어음';
    Cells[3,1] := '위탁/송금';
    Cells[4,1] := '현매/현금';
    Cells[5,1] := '현매/어음';
    Cells[6,1] := '현매/송금';
    MergeCells(7,0,1,2);
  end;
end;

procedure TBM702.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
    VK_F7 : btnPaySaveCancelClick(Self);
    VK_F8 : btnPaySaveClick(Self);
  end;
end;

procedure TBM702.FormShow(Sender: TObject);
begin
  edtPayDate.Text := FormatDateTime('yyyy-mm', IncMonth(Now(),-1));
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
  edtPayDate.SetFocus;
end;

procedure TBM702.grdDetail1GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 3) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1, 2, 4..14]) then HAlign := taRightJustify;
  if (ARow = grdDetail1.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM702.grdDrafDateGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  HAlign := taCenter;
end;

procedure TBM702.grdPayDecisionCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol in [1..6] then begin
    CanEdit := True;
  end else begin
    CanEdit := false;
  end;
end;

procedure TBM702.grdPayDecisionCellValidate(Sender: TObject; ACol,
  ARow: Integer; var Value: string; var Valid: Boolean);
begin
  if ACol in [1..6] then begin
    if Value = '' then Value := '0';
    grdPayDecision.BeginUpdate;
    Value := FormatFloat('#,##0',grdPayDecision.Floats[ACol, ARow]);
    grdPayDecision.Floats[7, ARow] := grdPayDecision.Floats[1, ARow]
                                    + grdPayDecision.Floats[2, ARow]
                                    + grdPayDecision.Floats[3, ARow]
                                    + grdPayDecision.Floats[4, ARow]
                                    + grdPayDecision.Floats[5, ARow]
                                    + grdPayDecision.Floats[6, ARow];
    grdPayDecision.EndUpdate;
    with grdPayDecision do begin
      Cells[0,RowCount-1] := '합계';
      Floats[1,RowCount-1] := ColumnSum(1,2,RowCount-2);
      Floats[2,RowCount-1] := ColumnSum(2,2,RowCount-2);
      Floats[3,RowCount-1] := ColumnSum(3,2,RowCount-2);
      Floats[4,RowCount-1] := ColumnSum(4,2,RowCount-2);
      Floats[5,RowCount-1] := ColumnSum(5,2,RowCount-2);
      Floats[6,RowCount-1] := ColumnSum(6,2,RowCount-2);
      Floats[7,RowCount-1] := ColumnSum(7,2,RowCount-2);
      FloatingFooter.Invalidate;
    end;
  end;
end;

procedure TBM702.grdPayDecisionGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..9]) then HAlign := taRightJustify;
  if (ARow = grdPayDecision.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TBM702.grdPayDecisionGetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if not (ARow in [0, 1, grdPayDecision.Rowcount-1]) then begin
    if (ACol in [1..6]) then begin
      ABrush.Color := clInfoBk;
      AFont.Color := clRed;
    end;
    if (ACol = 7) then ABrush.Color := $00F0D9BB;
  end;
end;

procedure TBM702.grdPayDecisionGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
  if ACol in [1..6] then AEditor := edPositiveNumeric;
end;

procedure TBM702.grdPayDecisionRowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
begin
  {
  SQLText := 'select plan_memo, draft_finish_date, draft_no '
           + 'from payplan '
           + 'where branchcode = ''' + grdPayDecision.Cells[8, NewRow] + ''' '
           + '  and pay_month = ''' + StringReplace(edtPayDate.Text,'-','',[rfReplaceAll]) + ''' '
           + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if recordcount = 0 then begin
      memMemo.Clear;
      edtDraftNo.Clear;
      edtDraftFinishDate.Clear;
    end else begin
      memMemo.Text := StringReplace(FieldByName('plan_memo').AsString,#10#10,#13,[rfReplaceAll]);
      edtDraftNo.Text := FieldByName('draft_no').AsString;
      edtDraftFinishDate.Text := FieldByName('draft_finish_date').AsString;
    end;
  end;
  }
end;

procedure TBM702.grdPayPlanGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow in [0, 1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1..9]) then HAlign := taRightJustify;
  if (ARow = grdPayPlan.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

end.
