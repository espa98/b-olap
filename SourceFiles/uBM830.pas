unit uBM830;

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
  TBM830 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    Label54: TLabel;
    Label3: TLabel;
    grdMain: TAdvStringGrid;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    grdDetail: TAdvStringGrid;
    btnConfirmAll: TLMDButton;
    btnConfirmPart: TLMDButton;
    Label44: TLabel;
    Label34: TLabel;
    cmbbxBranch: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnConfirmAllClick(Sender: TObject);
    procedure btnConfirmPartClick(Sender: TObject);
    procedure grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure DetailDataFetch(iRow: Integer);
  public
    { Public declarations }
  end;

var
  BM830: TBM830;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit;

procedure TBM830.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM830.btnConfirmPartClick(Sender: TObject);
begin
  if Length(grdMain.Cells[0, 1]) = 0 then begin
    Application.MessageBox('확정할 출고자료가 없습니다.', '확인', MB_OK);
    Exit;
  end;

  dm1.OraSession1.StartTransaction;
  try
    if grdMain.Cells[7, grdMain.Row] = '1' then begin
      SQLText := 'update intrade set '
               + '  putin_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
               + '  in_emp_no = ''' + MainForm.UserCode + ''', '
               + '  flow_flag = ''4'' '
               + ' where intra_no = ''' + grdMain.Cells[5, grdMain.Row] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end else if grdMain.Cells[7, grdMain.Row] = '2' then begin
      SQLText := 'update intrade2 set '
               + '  putin_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
               + '  in_emp_no = ''' + MainForm.UserCode + ''', '
               + '  flow_flag = ''4'' '
               + ' where intra_no = ''' + grdMain.Cells[5, grdMain.Row] + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('해당전표의 입고가 확정되었습니다.','확인', MB_OK);
    btnFind.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('해당 전표의 확정을 시ㄹ패하였습니다.', '확인', MB_OK);
  end;
end;

procedure TBM830.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  try
    SQLText := 'select i.kind, i.intra_no, i.putout_date, i.chit_date, e.name as emp_name, '
             + '  decode(i.kind,''1'',''일반'',''물류'') as kind_flag '
             + 'from (select ''1'' as kind, intra_no, putout_date, chit_date, out_emp_no '
             + '      from intrade '
             + '      where f_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and t_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and flow_flag in (2, 3) '
             + '        and did_print = ''1'' '
             + '     union all '
             + '      select ''2'' as kind, intra_no, putout_date, chit_date, out_emp_no '
             + '      from intrade2 '
             + '      where f_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '        and t_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '        and flow_flag in (2, 3) '
             + '        and did_print = ''1'' '
             + '     ) i, employeemanage e '
             + 'where i.out_emp_no = e.emp_no '
             + 'order by i.intra_no desc, i.kind ';
    with dm1.OraQuery8, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 2;
        Application.MessageBox('출고자료가 없습니다.', '확인', MB_OK);
        cmbbxBranch.SetFocus;
        Exit;
      end else begin
        BeginUpdate;
        RowCount := RecordCount+1;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := Copy(FieldByName('putout_date').AsString, 1, 4) + '-'
                       + copy(FieldByName('putout_date').AsString, 5, 2) + '-'
                       + copy(FieldByName('putout_date').AsString, 7, 2);
          Cells[2, i] := FieldByName('intra_no').AsString;
          Cells[3, i] := FieldByName('kind_flag').AsString;
          Cells[4, i] := FieldByName('emp_name').AsString;

          Cells[5, i] := FieldByName('intra_no').AsString;
          Cells[6, i] := FieldByName('chit_date').AsString;
          Cells[7, i] := FieldByName('kind').AsString;
          Next;
        end;
        EndUpdate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdMain.Row := 1;
    grdMain.OnRowChanging(Sender, 0, 1, Allow);
    grdMain.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM830.btnConfirmAllClick(Sender: TObject);
var
  i : integer;
begin
  if Length(grdMain.Cells[0, 1]) = 0 then begin
    Application.MessageBox('확정할 출고자료가 없습니다.', '확인', MB_OK);
    Exit;
  end;

  dm1.OraSession1.StartTransaction;
  try
    for i := 1 to grdMain.RowCount-1 do begin
      if grdMain.Cells[7, i] = '1' then begin
        SQLText := 'update intrade set '
                 + '  putin_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + '  in_emp_no = ''' + MainForm.UserCode + ''', '
                 + '  flow_flag = ''4'' '
                 + ' where intra_no = ''' + grdMain.Cells[5, i] + '''';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end else if grdMain.Cells[7, i] = '2' then begin
        SQLText := 'update intrade2 set '
                 + '  putin_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + '  in_emp_no = ''' + MainForm.UserCode + ''', '
                 + '  flow_flag = ''4'' '
                 + ' where intra_no = ''' + grdMain.Cells[5, i] + '''';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('전체전표의 입고가 확정되었습니다.', '확인', MB_OK);
    btnFind.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox(PChar('''' + grdMain.Cells[2, grdMain.Row] + '''의 입고 중에 에러가 발생했습니다.'), '확인', MB_OK);
  end;
end;

procedure TBM830.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM830.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM830.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  {
  if (btnRegist.Tag = 0) then begin
    CanClose := True;
  end else if btnRegist.Tag = 1 then begin
    Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end;
  }
end;

procedure TBM830.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(5, 10);
  grdDetail.HideColumns(9, 30);

  SQLText := 'select * from branch '
           + 'where branchcode <> ''' + MainForm.UserBranchCode + ''' '
           + 'order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxBranch.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxBranch.Items.AddObject(FieldByName('NickName').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
    cmbbxBranch.ItemIndex := 0;
  end;
end;

procedure TBM830.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
//  VK_F8 : btnRegistClick(Self);
  end;
end;

procedure TBM830.FormShow(Sender: TObject);
begin
  cmbbxBranch.SetFocus;
end;

procedure TBM830.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0..3]) then HAlign := taCenter;
end;

procedure TBM830.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM830.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 4, 5, 8]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3, 6, 7]) then HAlign := taRightJustify;
end;

procedure TBM830.grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol in [7, 8]) and (ARow > 0) then ABrush.Color := clInfoBk;
end;

procedure TBM830.DetailDataFetch(iRow: Integer);
var
  i : integer;
  kind : string;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  kind := grdMain.Cells[7, iRow];
  GridClear(grdDetail);

  if kind = '1' then begin
    SQLText := 'select i.intra_no, i.chit_date, id.goods_index, id.goodscode, id.goods_price, '
             + '  id.bizcode, id.buy_rate, id.buy_cost, id.intra_ea, id.buy_money, id.buydiv_flag, '
             + '  id.special_flag, g.barcode, g.name as goodsname, g.writer, z.name as bizname, '
             + '  decode(id.buydiv_flag,''1'',''위탁'',''매절'') as buydiv_kind '
             + 'from intrade i, intradede id, goods g, biz z '
             + 'where id.bizcode = z.bizcode '
             + '  and id.goodscode = g.goodscode '
             + '  and i.intra_no = id.intra_no '
             + '  and i.intra_no = ''' + grdMain.Cells[2, iRow] + ''' '
             + 'order by i.intra_no, id.goods_index ';
  end else begin
    SQLText := 'select i.intra_no, i.chit_date, id.goods_index, id.goodscode, id.goods_price, '
             + '  id.bizcode, id.buy_rate, id.buy_cost, id.intra_ea, id.buy_money, id.buydiv_flag, '
             + '  id.special_flag, g.barcode, g.name as goodsname, g.writer, z.name as bizname, '
             + '  decode(id.buydiv_flag,''1'',''위탁'',''매절'') as buydiv_kind '
             + 'from intrade2 i, intradede2 id, goods g, biz z '
             + 'where id.bizcode = z.bizcode '
             + '  and id.goodscode = g.goodscode '
             + '  and i.intra_no = id.intra_no '
             + '  and i.intra_no = ''' + grdMain.Cells[2, iRow] + ''' '
             + 'order by i.intra_no, id.goods_index ';
  end;
  with dm1.OraQuery7, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('goodsname').AsString;
        Cells[2, i] := FieldByName('bizname').AsString;
        Floats[3,i] := FieldByName('goods_price').AsCurrency;
        Cells[4, i] := FieldByName('buydiv_kind').AsString;
        Floats[5,i] := FieldByName('buy_rate').AsCurrency;
        Floats[6,i] := FieldByName('buy_cost').AsCurrency;
        Floats[7,i] := FieldByName('intra_ea').AsCurrency;
        case FieldByName('special_flag').AsInteger of
          0 : Cells[8, i] := '일반';
          1 : Cells[8, i] := '특판';
        end;

        Cells[15, i] := FieldByName('goodscode').AsString;
        Cells[16, i] := FieldByName('bizcode').AsString;
        Cells[17, i] := FieldByName('buydiv_flag').AsString;
        Cells[19, i] := FieldByName('intra_no').AsString;
        Cells[20, i] := FieldByName('chit_date').AsString;
        Cells[21, i] := FieldByName('goods_index').AsString;
        Cells[22, i] := FieldByName('intra_ea').AsString;
        Next;
      end;
      EndUpdate;
      Row := 1;
    end else begin
      RowCount := 2;
    end;
  end;
end;

procedure TBM830.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  //--if Self.Tag = 2 then HideControl([btnRegist]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
