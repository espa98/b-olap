unit uBM413;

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
  TBM413 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    grdMain: TAdvStringGrid;
    Label2: TLabel;
    Label34: TLabel;
    edtFindBizName: TEdit;
    Label4: TLabel;
    FindPanel: TLMDSimplePanel;
    Label3: TLabel;
    Label54: TLabel;
    grdFind: TAdvStringGrid;
    dtpFromDate1: TDateTimePicker;
    dtpToDate1: TDateTimePicker;
    btnFind: TLMDButton;
    Splitter1: TSplitter;
    grdFindMaster: TAdvStringGrid;
    grdMainMaster: TAdvStringGrid;
    Splitter2: TSplitter;
    Label1: TLabel;
    edtFindBizCode: TEdit;
    btnRegistCancel: TLMDButton;
    btnRegist: TLMDButton;
    Panel1: TPanel;
    btnListAppendCancel: TLMDButton;
    btnListAppend: TLMDButton;
    dtpFromDate2: TDateTimePicker;
    Label5: TLabel;
    dtpToDate2: TDateTimePicker;
    Label6: TLabel;
    edtChangeBizName: TEdit;
    edtChangeBizCode: TEdit;
    Label7: TLabel;
    Label8: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnFindClick(Sender: TObject);
    procedure grdFindMasterGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdFindMasterRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdMainMasterRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure dtpFromDate1KeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtChangeBizNameEnter(Sender: TObject);
    procedure edtChangeBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdFindCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure btnListAppendClick(Sender: TObject);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnListAppendCancelClick(Sender: TObject);
    procedure btnRegistCancelClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
  private
    { Private declarations }
    xFromEstiNo, xToEstiNo : string;
    function NewEstiNoCreate : string;
    procedure DetailDataFetch(iRow: Integer);
    procedure DetailDataFetch2(iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM413: TBM413;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_0, GUnit_3, GUnit_4, uDataUnit, uBizFind2;

procedure TBM413.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM413.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate1.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate1.Date);

  GridClear(grdFindMaster);
  GridClear(grdFind);
  SQLText := 'select decode(state_flag,''0'',''견적'',''1'',''납품전이'') as hstate, '
           + '  to_date(first_date,''yyyy-mm-dd'') as first_date, memo, esti_no '
           + 'from estimate '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode = ''' + edtFindBizCode.Text + ''' '
           + '  and first_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and state_flag in (''0'',''1'') '
           + 'order by esti_no desc ';
  with dm1.OraQuery3, grdFindMaster do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then begin
      RowCount := 2;
    end else begin
      RowCount := RecordCount+1;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('hstate').AsString;
        Cells[2, i] := FieldByName('first_date').AsString;
        Cells[3, i] := StringReplace(FieldByName('memo').AsString,#10#10,#13,[rfReplaceAll]);
        Cells[4, i] := FieldByName('esti_no').AsString;
        Next;
      end;
      OnRowChanging(Sender, 0, 1, Allow);
    end;
  end;

  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate2.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate2.Date);

  GridClear(grdMainMaster);
  GridClear(grdMain);
  SQLText := 'select decode(state_flag,''0'',''견적'',''1'',''납품전이'') as hstate, '
           + '  to_date(first_date,''yyyy-mm-dd'') as first_date, memo, esti_no '
           + 'from estimate '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and bizcode = ''' + edtChangeBizCode.Text + ''' '
           + '  and first_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and state_flag = ''0'' '
           + 'order by esti_no desc ';
  with dm1.OraQuery3, grdMainMaster do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    RowCount := RecordCount+2;
    for i := 0 to RecordCount+1 do begin
      if i = 0 then begin
        Cells[0, i+1] := IntToStr(i+1);
        MergeCells(1, i+1, 2, 1);
        Cells[1, i+1] := '새견적서로 전이';
        Cells[4, i+1] := '';
      end else begin
        Cells[0, i+1] := IntToStr(i+1);
        Cells[1, i+1] := FieldByName('hstate').AsString;
        Cells[2, i+1] := FieldByName('first_date').AsString;
        Cells[3, i+1] := StringReplace(FieldByName('memo').AsString,#10#10,#13,[rfReplaceAll]);
        Cells[4, i+1] := FieldByName('esti_no').AsString;
      end;
      Next;
    end;
  end;
  grdFindMaster.SetFocus;
end;

procedure TBM413.btnListAppendCancelClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  with grdMain do begin
    for i := 1 to RowCount-2 do begin
      GetCheckBoxState(9, i, Allow);
      if Allow then begin
        SelectRows(i, 1);
        if Trim(SelectedText()) <> '' then begin
          ClearRows(i, 1);
          if RowCount > 2 then begin
            RemoveSelectedRows;
            AutoNumberCol(0);
          end else begin
            GridClear(grdMain);
          end;
        end;
      end;
    end;
    for i := 1 to RowCount-2 do AddCheckBox(9, i, False, False);
    Cells[1, RowCount-1] := '합          계';
    Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
    FloatingFooter.Invalidate;
    Row := Rowcount-2;
    SetFocus;
  end;
end;

procedure TBM413.btnListAppendClick(Sender: TObject);
var
  i : integer;
  Res : integer;
  Allow : Boolean;
begin
  if Length(grdMainMaster.Cells[1, 1]) = 0 then begin
    Application.MessageBox('전이대상 목록이 존재하지 않습니다.', '확인', MB_OK);
    Exit;
  end;

  for i := 1 to grdFind.RowCount-2 do begin
    grdFind.GetCheckBoxState(9, i, Allow);
    if Allow then begin
      Res := FindCol(grdMain, 11, grdFind.Cells[11, i]);
      if Res = -1 then begin
        if (grdMain.Cells[10, grdMain.RowCount-2] <> '') or (grdMain.Cells[1, grdMain.RowCount-2] <> '') then grdMain.AddRow;
        grdMain.BeginUpdate;
        grdMain.Floats[0,grdMain.RowCount-2] := grdMain.RowCount-2;
        grdMain.Cells[1, grdMain.RowCount-2] := grdFind.Cells[1, i];
        grdMain.Cells[2, grdMain.RowCount-2] := grdFind.Cells[2, i];
        grdMain.Cells[3, grdMain.RowCount-2] := grdFind.Cells[3, i];
        grdMain.Floats[4,grdMain.RowCount-2] := grdFind.Floats[4, i];
        grdMain.Floats[5,grdMain.RowCount-2] := grdFind.Floats[5, i];
        grdMain.Floats[6,grdMain.RowCount-2] := grdFind.Floats[6, i];
        grdMain.Floats[7,grdMain.RowCount-2] := grdFind.Floats[7, i];
        grdMain.Floats[8,grdMain.RowCount-2] := grdFind.Floats[8, i];
        grdMain.AddCheckBox(9, grdMain.RowCount-2, False, False);

        grdMain.Cells[10,grdMain.RowCount-2] := '1';
        grdMain.Cells[11,grdMain.RowCount-2] := grdFind.Cells[11, i];
        grdMain.Cells[12,grdMain.RowCount-2] := grdFind.Cells[12, i];
        grdMain.Cells[13,grdMain.RowCount-2] := grdFind.Cells[13, i];
        grdMain.EndUpdate;
      end;
    end;
    grdMain.Cells[1, grdMain.RowCount-1] := '합          계';
    grdMain.Floats[7,grdMain.RowCount-1] := grdMain.ColumnSum(7, 1, grdMain.RowCount-2);
    grdMain.Floats[8,grdMain.RowCount-1] := grdMain.ColumnSum(8, 1, grdMain.RowCount-2);
    grdMain.FloatingFooter.Invalidate;
    grdMain.Row := grdMain.RowCount-2;
  end;
  grdMain.SetFocus;
end;

procedure TBM413.btnRegistCancelClick(Sender: TObject);
begin
  GridClear(grdMain);
  DetailDataFetch2(grdMainMaster.Row);
end;

procedure TBM413.btnRegistClick(Sender: TObject);
var
  i : integer;
  xEstimateNo, xOfferRate : string;
begin
  if Length(grdMain.Cells[1, 1]) = 0 then begin
    Application.MessageBox('전이된 도서가 없습니다.', '확인', MB_OK);
    Exit;
  end;
  if Length(Trim(edtChangeBizCode.Text)) = 0 then begin
    Application.MessageBox('전이 매출처를 선택해 주세요.', '확인', MB_OK);
    edtChangeBizCode.SetFocus;
    Exit;
  end;

  dm1.OraSession1.StartTransaction;
  try
    if xToEstiNo = '' then begin
      xEstimateNo := NewEstiNoCreate;
    end else begin
      xEstimateNo := xToEstiNo;
    end;

    if xToEstiNo = '' then begin
      SQLText := 'select esti_no, biz_offerrate '
               + 'from estimate '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and bizcode = ''' + edtChangeBizCode.Text + ''' '
               + 'order by esti_no desc';
      with dm1.OraQuery4 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        xOfferRate := FieldByName('biz_offerrate').AsString;
      end;

      SQLText := 'insert into estimate (branchcode, esti_no, first_date, bizcode, '
               + '  totalmoney, biz_offerrate, state_flag, print_date, emp_no) '
               + 'values ('
               + ' ''' + MainForm.UserBranchCode + ''',  '
               + ' ''' + xEstimateNo +  ''', '
               + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
               + ' ''' + edtChangeBizCode.Text + ''', '
               + ' ''' + FloatToStr(grdMain.ColumnSum(8, 1, grdMain.Rowcount-2)) + ''', '
               + ' '   + xOfferRate + ', '
               + ' ''0'', '
               + ' '''', '
               + ' ''' + MainForm.UserCode + ''' '
               + ') ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end else begin
      SQLText := 'update estimate set '
                 + '  totalmoney = ' + FloatToStr(grdMain.ColumnSum(8, 1, grdMain.Rowcount-2)) + ', '
                 + '  emp_no = ''' + MainForm.UserCode + ''' '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and esti_no = ''' + xToEstiNo + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        SQLText := 'delete from estimatede '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and esti_no = ''' + xToEstiNo + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
    end;

    with grdMain do begin
      for i := 1 to RowCount-2 do begin
        SQLText := 'insert into estimatede (branchcode, esti_no, esti_index, '
                 + '  goodscode, goodsname, writer, ea, price, offercost, '
                 + '  offerrate, pubcode, pubname, force_flag, emp_no, reg_date) '
                 + 'values ('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + xEstimateNo + ''', '
                 + ' '   + IntToStr(i) + ', '
                 + ' ''' + Cells[11, i] + ''', '
                 + ' ''' + StringReplace(Cells[1, i],'''','''''',[rfReplaceAll]) + ''', '
                 + ' ''' + StringReplace(Cells[3, i],'''','''''',[rfReplaceAll]) + ''', '
                 + ' '   + FloatToStr(Floats[7, i]) + ', '
                 + ' '   + FloatToStr(Floats[4, i]) + ', '
                 + ' '   + FloatToStr(Floats[6, i]) + ', '
                 + ' '   + FloatToStr(Floats[5, i]) + ', '
                 + ' ''' + Cells[12, i] + ''', '
                 + ' ''' + Cells[2, i] + ''', '
                 + ' ''' + Cells[13, i] + ''', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
                 + ') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;
    
    dm1.OraSession1.Commit;
    Application.MessageBox('견적서 전이에 성공했습니다.',ddconfirm,MB_OK);
    btnFind.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('건적서 전이에 실패했습니다.',dderror,MB_OK);
  end;
end;

procedure TBM413.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdFindMaster.Cells[1, iRow]) = 0 then Exit;

  with grdFind do begin
    AddCheckBoxColumn(9);
    AddCheckBox(9, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;

  GridClear(grdFind);
  SQLText := 'select esti_index, goodscode, goodsname, writer, ea, price, offercost, '
           + '  offerrate, pubcode, pubname, force_flag, (offercost*ea) smoney '
           + 'from estimatede '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and esti_no = ''' + grdFindMaster.Cells[4, iRow] + ''' '
           + 'order by esti_index ';
  with dm1.OraQuery5, grdFind do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then Exit;
    BeginUpdate;
    RowCount := RecordCount+2;
    for i := 1 to RowCount-2 do begin
      Cells[0, i] := FieldByName('esti_index').AsString;
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Cells[3, i] := FieldByName('writer').AsString;
      Floats[4,i] := FieldByName('price').AsCurrency;
      Cells[5, i] := FieldByName('offerrate').AsString;
      Floats[6,i] := FieldByName('offercost').AsCurrency;
      Floats[7,i] := FieldByName('ea').AsInteger;
      Floats[8,i] := FieldByName('smoney').asCurrency;
      AddCheckBox(9, i, False, False);

      Cells[10,i] := '0';
      Cells[11,i] := FieldByName('goodscode').AsString;
      Cells[12,i] := FieldByName('pubcode').AsString;
      Cells[13,i] := FieldByName('force_flag').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1, RowCount-1] := '합          계';
    Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
    FloatingFooter.Invalidate;
  end;
end;

procedure TBM413.DetailDataFetch2(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMainMaster.Cells[1, iRow]) = 0 then Exit;

  with grdMain do begin
    AddCheckBoxColumn(9);
    AddCheckBox(9, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;

  GridClear(grdMain);
  SQLText := 'select esti_index, goodscode, goodsname, writer, ea, price, offercost, '
           + '  offerrate, pubcode, pubname, force_flag, (offercost*ea) smoney '
           + 'from estimatede '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and esti_no = ''' + grdMainMaster.Cells[4, iRow] + ''' '
           + 'order by esti_index ';
  with dm1.OraQuery5, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then Exit;
    BeginUpdate;
    RowCount := RecordCount+2;
    for i := 1 to RowCount-2 do begin
      Cells[0, i] := FieldByName('esti_index').AsString;
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Cells[3, i] := FieldByName('writer').AsString;
      Floats[4,i] := FieldByName('price').AsCurrency;
      Cells[5, i] := FieldByName('offerrate').AsString;
      Floats[6,i] := FieldByName('offercost').AsCurrency;
      Floats[7,i] := FieldByName('ea').AsInteger;
      Floats[8,i] := FieldByName('smoney').asCurrency;
      AddCheckBox(9, i, False, False);

      Cells[10,i] := '0';
      Cells[11,i] := FieldByName('goodscode').AsString;
      Cells[12,i] := FieldByName('pubcode').AsString;
      Cells[13,i] := FieldByName('force_flag').AsString;
      Next;
    end;
    EndUpdate;
    Cells[1, RowCount-1] := '합          계';
    Floats[7,RowCount-1] := ColumnSum(7, 1, RowCount-2);
    Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
    FloatingFooter.Invalidate;
  end;
end;

procedure TBM413.dtpFromDate1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender As TWinControl, True, True);
  end;
end;

procedure TBM413.edtChangeBizNameEnter(Sender: TObject);
begin
  edtChangeBizName.Clear;
  edtChangeBizCode.Clear;
end;

procedure TBM413.edtChangeBizNameKeyPress(Sender: TObject; var Key: Char);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  if Length(Trim(edtChangeBizName.Text)) = 0 then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from biz where name like ''' + Trim(edtChangeBizName.Text) + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtChangeBizName.Text := FieldByName('name').AsString;
        edtChangeBizCode.Text := FieldByName('bizcode').AsString;
      end else begin
        BizFind2 := TBizFind2.Create(Self);
        try
          BizFind2.txtSelectName := edtChangeBizName.Text;
          BizFind2.ShowModal;
        finally
          if BizFind2.ModalResult = mrOk then begin
            Self.edtChangeBizName.Text := BizFind2.txtSelectName;
            Self.edtChangeBizCode.Text := BizFind2.txtSelectCode;
          end else begin
            Self.edtChangeBizName.Clear;
            Self.edtChangeBizCode.Clear;
          end;
          BizFind2.Free;
        end;
      end;
    end;

    xFromDate := FormatDateTime('yyyymmdd', dtpFromDate2.Date);
    xToDate := FormatDateTime('yyyymmdd', dtpToDate2.Date);

    GridClear(grdMainMaster);
    GridClear(grdMain);
    SQLText := 'select decode(state_flag,''0'',''견적'',''1'',''납품전이'') as hstate, '
             + '  to_date(first_date,''yyyy-mm-dd'') as first_date, memo, esti_no '
             + 'from estimate '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and bizcode = ''' + edtChangeBizCode.Text + ''' '
             + '  and first_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '  and state_flag = ''0'' '
             + 'order by esti_no desc ';
    with dm1.OraQuery3, grdMainMaster do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      RowCount := RecordCount+2;
      for i := 0 to RecordCount+1 do begin
        if i = 0 then begin
          Cells[0, i+1] := IntToStr(i+1);
          MergeCells(1, i+1, 2, 1);
          Cells[1, i+1] := '새견적서로 전이';
          Cells[4, i+1] := '';
        end else begin
          Cells[0, i+1] := IntToStr(i+1);
          Cells[1, i+1] := FieldByName('hstate').AsString;
          Cells[2, i+1] := FieldByName('first_date').AsString;
          Cells[3, i+1] := StringReplace(FieldByName('memo').AsString,#10#10,#13,[rfReplaceAll]);
          Cells[4, i+1] := FieldByName('esti_no').AsString;
        end;
        Next;
      end;
    end;
    grdMainMaster.SetFocus;
  end;
end;

procedure TBM413.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
end;

procedure TBM413.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtFindBizName.Text)) = 0  then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from biz where name like ''' + Trim(edtFindBizName.Text) + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        edtFindBizName.Text := FieldByName('name').AsString;
        edtFindBizCode.Text := FieldByName('bizcode').AsString;
      end else begin
        BizFind2 := TBizFind2.Create(Self);
        try
          BizFind2.txtSelectName := edtFindBizName.Text;
          BizFind2.ShowModal;
        finally
          if BizFind2.ModalResult = mrOk then begin
            Self.edtFindBizName.Text := BizFind2.txtSelectName;
            Self.edtFindBizCode.Text := BizFind2.txtSelectCode;
          end else begin
            Self.edtFindBizName.Clear;
            Self.edtFindBizCode.Clear;
          end;
          BizFind2.Free;
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM413.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM413.FormCreate(Sender: TObject);
begin
  grdMainMaster.HideColumns(3, 20);
  grdMain.HideColumns(10, 20);
  grdFindMaster.HideColumns(3, 20);
  grdFind.HideColumns(10, 20);

  with grdFind do begin
    AddCheckBoxColumn(9);
    AddCheckBox(9, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
  with grdMain do begin
    AddCheckBoxColumn(9);
    AddCheckBox(9, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
end;

procedure TBM413.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM413.FormShow(Sender: TObject);
begin
  dtpFromDate2.Date := dtpFromDate1.Date;
  dtpToDate2.Date := dtpToDate1.Date;
  edtChangeBizName.Text := edtFindBizName.Text;
  edtChangeBizCode.Text := edtFindBizCode.Text;

  xFromEstiNo := '';
  xToEstiNo := '';

  btnFind.OnClick(Self);
end;

procedure TBM413.grdFindCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 9 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM413.grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 9]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [4..8]) then hAlign := taRightJustify;
end;

procedure TBM413.grdFindMasterGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  HAlign := taCenter;
end;

procedure TBM413.grdFindMasterRowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
begin
  if grdFindMaster.Cells[0, 1] = '' then Exit;
  xFromEstiNo := grdFindMaster.Cells[4, NewRow];
  DetailDataFetch(NewRow);
  grdFind.SetFocus;
end;

procedure TBM413.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if grdMain.Cells[10, ARow] = '1' then if ACol <> 0 then ABrush.Color := $0004DCFB;
end;

procedure TBM413.grdMainMasterRowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
begin
  if grdMainMaster.Cells[0, 1] = '' then Exit;
  xToEstiNo := grdMainMaster.Cells[4, NewRow];
  DetailDataFetch2(NewRow);
  grdMain.SetFocus;
end;

function TBM413.NewEstiNoCreate: string;
begin
  SQLText := 'select max(esti_no)+1 as maxno '
           + 'from estimate '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and first_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if FieldByName('maxno').AsString = '' then begin
      Result := FormatDateTime('yyyymmdd', Now()) + '0001';
    end else begin
      Result := FieldByName('maxno').AsString;
    end;
  end;
end;

procedure TBM413.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
