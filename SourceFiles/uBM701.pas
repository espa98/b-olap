unit uBM701;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, CurrEdit;

type
  TBM701 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    btnPayRegist: TLMDButton;
    btnPayRegistCancel: TLMDButton;
    lblBranchName: TLabel;
    LMDSimplePanel1: TLMDSimplePanel;
    Label4: TLabel;
    btnAddPayment: TLMDButton;
    dtpPayDate: TDateTimePicker;
    edtFindBizName: TEdit;
    edtFindBizCode: TEdit;
    Label2: TLabel;
    Shape1: TShape;
    Shape3: TShape;
    Shape4: TShape;
    Shape5: TShape;
    Shape9: TShape;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label14: TLabel;
    memMemo: TMemo;
    edtDraftFinishDate: TEdit;
    edtDraftNo: TEdit;
    btnCancelPayment: TLMDButton;
    Label17: TLabel;
    cedtCoCash: TCurrencyEdit;
    cedtCoDraft: TCurrencyEdit;
    cedtCoOnline: TCurrencyEdit;
    cedtCaDraft: TCurrencyEdit;
    cedtCaOnline: TCurrencyEdit;
    cmbbxBranch: TComboBox;
    Label18: TLabel;
    cedtCaCash: TCurrencyEdit;
    Label26: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure edtFindBizNameExit(Sender: TObject);
    procedure btnCancelPaymentClick(Sender: TObject);
    procedure dtpPayDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtDraftFinishDateExit(Sender: TObject);
    procedure btnAddPaymentClick(Sender: TObject);
    procedure btnPayRegistCancelClick(Sender: TObject);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnPayRegistClick(Sender: TObject);
    procedure cedtCoCashKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM701: TBM701;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1;

procedure TBM701.btnAddPaymentClick(Sender: TObject);
begin
  with grdMain do begin
    if Cells[1, RowCount-2] <> '' then AddRow;
    BeginUpdate;
    AddButton(0, RowCount-2, 32, 20, '취소', haCenter, vaCenter);
    Dates[1, RowCount-2] := dtpPayDate.Date;
    Cells[2, RowCount-2] := edtFindBizName.Text;
    Floats[3,RowCount-2] := StrToFloat(Remove_Comma(cedtCoCash.Text));
    Floats[4,RowCount-2] := StrToFloat(Remove_Comma(cedtCoDraft.Text));
    Floats[5,RowCount-2] := StrToFloat(Remove_Comma(cedtCoOnline.Text));
    Cells[6, RowCount-2] := '';
    Cells[7, RowCount-2] := '';
    Cells[8,RowCount-2] := memMemo.Lines.Text;


    //--Floats[6,RowCount-2] := StrToFloat(Remove_Comma(cedtCaCash.Text));
    //--Floats[7,RowCount-2] := StrToFloat(Remove_Comma(cedtCaDraft.Text));
    //--Floats[8,RowCount-2] := StrToFloat(Remove_Comma(cedtCaOnline.Text));
    //--if Length(Trim(edtDraftFinishDate.Text)) <> 0 then begin
    //--  Dates[9,RowCount-2] := StrToDate(edtDraftFinishDate.Text);
    //--end else begin
    //--  Cells[9,RowCount-2] := edtDraftFinishDate.Text;
    //--end;
    //--Cells[10,RowCount-2] := edtDraftNo.Text;

    Cells[12,RowCount-2] := edtFindBizCode.Text;
    EndUpdate;

    Cells[1, RowCount-1] := '합  계';
    Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-2);
    Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
    FloatingFooter.Invalidate;
    Row := RowCount-2;
    SetFocus;
  end;
  btnCancelPayment.OnClick(Self);
end;

procedure TBM701.btnCancelPaymentClick(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
  cedtCoCash.Value := 0;
  cedtCoDraft.Value := 0;
  cedtCoOnline.Value := 0;
  cedtCaCash.Value := 0;
  cedtCaDraft.Value := 0;
  cedtCaOnline.Value := 0;
  memMemo.Clear;
  edtDraftFinishDate.Clear;
  edtDraftNo.Clear;
  dtpPayDate.SetFocus;
end;

procedure TBM701.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM701.btnPayRegistClick(Sender: TObject);
var
  i : integer;
  xPayNo : string;
begin
  if grdMain.Cells[1, 2] = '' then Exit;

  dm1.OraSession1.StartTransaction;
  try
    with grdMain do begin
      for i := 2 to RowCount-2 do begin
        SQLText := 'select nvl(max(pay_no+1),' + FormatDateTime('yyyymmdd', Dates[1, i]) + '0001) as max_no '
                 + 'from pay '
                 + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                 + '  and pay_date = ''' + FormatDateTime('yyyymmdd', Dates[1, i]) + ''' ';
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          xPayNo := FieldByName('max_no').AsString;
        end;

        SQLText := 'insert into pay (branchcode, pay_no, pay_date, bizcode, '
                 + '  co_ca_decisionmoney, co_dr_decisionmoney, co_on_decisionmoney, '
                 + '  ca_ca_decisionmoney, ca_dr_decisionmoney, ca_on_decisionmoney, '
                 + '  draft_finish_date, draft_no, emp_no, reg_date, memo) '
                 + ' values ('
                 + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                 + ' ''' + xPayNo + ''', '
                 + ' ''' + FormatDateTime('yyyymmdd', Dates[1, i]) + ''', '
                 + ' ''' + Cells[12, i] + ''', '
                 + ' '   + FloatToStr(Floats[3, i]) + ', '
                 + ' '   + FloatToStr(Floats[4, i]) + ', '
                 + ' '   + FloatToStr(Floats[5, i]) + ', '
                 + ' 0, '
                 + ' 0, '
                 + ' 0, '
                 + ' ''' + StringReplace(Cells[6, i], '-', '', [rfReplaceAll]) + ''', '
                 + ' ''' + Cells[7, i] + ''', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + ' ''' + StringReplace(Cells[8, i],'''','''''',[rfReplaceAll]) + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('지불 등록을 성공했습니다.', '확인', MB_OK);
    GridClear(grdMain);
    btnCancelPayment.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('지불 등록을 실패했습니다.', '확인', MB_OK);
  end;
end;

procedure TBM701.cedtCoCashKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F7 : btnCancelPaymentClick(Self);
    VK_F8 : btnAddPaymentClick(Self);
  end;
end;

procedure TBM701.btnPayRegistCancelClick(Sender: TObject);
begin
  if Application.MessageBox('등록자료 전체를 취소하시겠습니까?', '확인', MB_YESNO) = IDNO then Exit;
  GridClear(grdMain);
  btnCancelPayment.OnClick(Self);
end;

procedure TBM701.dtpPayDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM701.edtDraftFinishDateExit(Sender: TObject);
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

procedure TBM701.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
end;

procedure TBM701.edtFindBizNameExit(Sender: TObject);
begin
  if not edtFindBizName.Modified then Exit;

  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    edtFindBizName.SetFocus;
    Exit;
  end;
end;

procedure TBM701.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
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
    //--SelectNext(Sender as TWinControl, True, True);
    cedtCoCash.SetFocus;
  end;
end;

procedure TBM701.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM701.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdMain.HideColumns(9, 13);
  with grdMain do begin
    for i := 0 to 2 do MergeCells(i,0,1,2);
    MergeCells(3,0,3,1);
    Cells[3,1] := '수시지불';
    Cells[4,1] := '지불공제';
    Cells[5,1] := '정기지불';
    for i := 6 to 8 do MergeCells(i,0,1,2);
  end;

  nIndex := 0;
  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxBranch.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      if FieldByName('branchcode').AsString = MainForm.UserBranchCode then begin
        nIndex := i;
        lblBranchName.Caption := FieldByName('Name').AsString + ' / ' + FieldByName('NickName').AsString;
      end;
      Next;
    end;
    cmbbxBranch.ItemIndex := nIndex;
  end;
end;

procedure TBM701.FormShow(Sender: TObject);
begin
  btnCancelPayment.OnClick(Self);
  dtpPayDate.Date := Now();
  dtpPayDate.SetFocus;
end;

procedure TBM701.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  grdMain.SelectRows(ARow, 1);
  with grdMain do begin
    if Trim(SelectedText()) <> '' then begin
      grdMain.UnHideColumns(9, 13);
      ClearRows(ARow, 1);
      if RowCount > 4 then begin
        RemoveSelectedRows;
      end;
      grdMain.HideColumns(9, 13);
    end;
    Cells[1, RowCount-1] := '합  계';
    Floats[3,RowCount-1] := ColumnSum(3, 2, RowCount-2);
    Floats[4,RowCount-1] := ColumnSum(4, 2, RowCount-2);
    Floats[5,RowCount-1] := ColumnSum(5, 2, RowCount-2);
    Floats[6,RowCount-1] := ColumnSum(6, 2, RowCount-2);
    Floats[7,RowCount-1] := ColumnSum(7, 2, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 2, RowCount-2);
  end;
end;

procedure TBM701.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow in [0,1]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [1, 9, 10]) then HAlign := taCenter;
  if (ARow > 1) and (ACol in [3..8]) then HAlign := taRightJustify;
end;

end.

