unit uBM418;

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
  TBM418 = class(TForm)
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
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    btnFind: TLMDButton;
    Label1: TLabel;
    edtFindBizCode: TEdit;
    btnStockMerge: TLMDButton;
    chkbxMerge: TCheckBox;
    Label5: TLabel;
    Label6: TLabel;
    btnRegist: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnFindClick(Sender: TObject);
    procedure grdFindRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btnStockMergeClick(Sender: TObject);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure btnRegistClick(Sender: TObject);
  private
    { Private declarations }
    procedure DetailDataFetch(iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
    OpenState : string;
  end;

var
  BM418: TBM418;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM411, uBM412, uGoodsFind3;

procedure TBM418.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM418.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  GridClear(grdFind);
  SQLText := 'select ''납품예정'' hstate, To_date(d.reg_date,''yyyy-mm-dd'') reg_date, '
           + '  d.memo, d.biz_offerrate, d.out_totalmoney, d.deli_no, b.name '
           + 'from delivery d, biz b '
           + 'where d.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and d.bizcode = b.bizcode '
           + '  and d.state_flag = ''1'' '
           + '  and d.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''''
           + '  and d.bizcode = ''' + edtFindBizCode.Text + ''' '
           + ' order by name, deli_no, reg_date ';
  Screen.Cursor := crSQLWait;
  try
    with dm1.OraQuery3, grdFind do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Exit;
      end;
      RowCount := RecordCount+1;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('name').AsString;
        Cells[2, i] := Copy(FieldByName('deli_no').AsString,1,8) + '-' + Copy(FieldByName('deli_no').AsString,9,4);
        Dates[3, i] := FieldByName('reg_date').AsDateTime;
        Floats[4,i] := FieldByName('biz_offerrate').AsFloat;
        Floats[5,i] := FieldByName('out_totalmoney').AsFloat;
        Cells[6, i] := StringReplace(FieldByName('memo').AsString,#10#10,#13,[rfReplaceAll]);

        Cells[10,i] := FieldByName('deli_no').AsString;
        Next;
      end;
      OnRowChanging(Sender, 0, 1, Allow);
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM418.btnRegistClick(Sender: TObject);
var
  i, j, xDeli_Index, xDeli_MaxNo : integer;
  xDeliEa, xSummaryEa, xComputeEa, xStockEa, xTotalEa : integer;
  xBuyDiv_Flag, xBuy_Rate, xBizCode, xDivCheck : string;
begin
  if grdMain.Cells[1, 1] = '' then Exit;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'select max(deli_index) as maxno from deliveryde '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and deli_no = ''' + grdFind.Cells[10, grdFind.Row] + ''' ';
    with dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      xDeli_MaxNo := FieldByName('maxno').AsInteger+1;
    end;

    with grdMain do begin
      for i := 1 to RowCount-1 do begin
        xDivCheck := 'N';
        if (Cells[15, i] = '1') or (Floats[10, i] < 1) then Continue;

        SQLText := 'select * from deliveryde '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and deli_no = ''' + grdFind.Cells[10, grdFind.Row] + ''' '
                 + '  and org_index = ' + Cells[17, i];
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        while not dm1.OraQuery6.eof do begin
          xDeli_Index := dm1.OraQuery6.FieldByName('deli_index').AsInteger;
          xDeliEa := dm1.OraQuery6.FieldByName('deli_ea').AsInteger;
          xSummaryEa := dm1.OraQuery6.FieldByName('summary_ea').AsInteger;
          if xDeliEa <= xSummaryEa then begin
            dm1.OraQuery6.Next;
            Continue;
          end;

          xComputeEa := StrToInt(FloatToStr(Floats[10, i]));

          SQLText := 'select * from stock '
                   + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '   and goodscode = ''' + Cells[12, i] + ''' ';
          with dm1.OraQuery1 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
          end;
          if dm1.OraQuery1.RecordCount = 0 then begin
            SQLText := 'select nvl(bd.bizcode, ''00000'') as bizcode, '
                     + '  nvl(bd.buy_rate, 75) as buy_rate '
                     + 'from bizde bd, main_biz mb, goods g '
                     + 'where bd.bizcode = mb.bizcode '
                     + '  and bd.branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and g.goodscode = ''' + Cells[12,i] + ''' '
                     + '  and mb.branchcode = bd.branchcode '
                     + '  and mb.pubcode = g.pubcode ';
            with dm1.OraQuery2 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
            end;
            if dm1.OraQuery2.recordcount = 0 then begin
              xBuyDiv_Flag := '1';
              xBizCode := '00000';
              xBuy_Rate := '75';
            end else begin
              xBuyDiv_Flag := '1';
              xBizCode := dm1.OraQuery2.FieldByName('bizcode').AsString;
              xBuy_Rate := dm1.OraQuery2.FieldByName('buy_rate').AsString;
            end;

            SQLText := 'update deliveryde set '
                     + '  goodscode = ''' + Cells[12, i] + ''', '
                     + '  goodsname = ''' + StringReplace(Cells[1, i],'''','''''',[rfReplaceAll]) + ''', '
                     + '  pubcode = ''' + Cells[13, i] + ''', '
                     + '  pubname = ''' + Cells[2, i] + ''', '
                     + '  writer = ''' + StringReplace(Cells[3, i],'''','''''',[rfReplaceAll]) + ''', '
                     + '  force_flag = ''' + Cells[15, i] + ''', '
                     + '  summary_ea = summary_ea + ' + IntToStr(xComputeEa) + ', '
                     + '  buyrate = ' + xBuy_Rate + ', '
                     + '  bizcode = ''' + xBizCode + ''', '
                     + '  buydiv_flag = ''' + xBuyDiv_Flag + ''' '
                     + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and deli_no = ''' + grdFind.Cells[10, grdFind.Row] + ''' '
                     + '  and deli_index = ' + inttostr(xDeli_Index);
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end else begin
            SQLText := 'select bizcode, buydiv_flag, buy_rate, (commit_ea+sellout_ea+cashbuy_ea) as stock_ea '
                     + 'from stock '
                     + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                     + '  and goodscode = ''' + Cells[12, i] + ''' '
                     + '  and (commit_ea+sellout_ea+cashbuy_ea) > 0 '
                     + 'order by buydiv_flag desc, buy_rate ';
            with dm1.OraQuery1 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
            end;
            if dm1.OraQuery1.RecordCount <= 0 then begin
              SQLText := 'select bizcode, buydiv_flag, buy_rate, nvl(commit_ea+sellout_ea+cashbuy_ea, 0) as stock_ea '
                       + 'from stock '
                       + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                       + '  and goodscode = ''' + Cells[12, i] + ''' '
                       + 'order by buydiv_flag desc, buy_rate ';
              with dm1.OraQuery1 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                Open;
              end;

              xBizCode := dm1.OraQuery1.FieldByName('bizcode').AsString;
              xBuyDiv_Flag := dm1.OraQuery1.FieldByName('buydiv_flag').AsString;
              xBuy_Rate := dm1.OraQuery1.FieldByName('buy_rate').AsString;

              SQLText := 'update deliveryde set '
                       + '  goodscode = ''' + Cells[12, i] + ''', '
                       + '  goodsname = ''' + StringReplace(Cells[1, i],'''','''''',[rfReplaceAll]) + ''', '
                       + '  pubcode = ''' + Cells[13, i] + ''', '
                       + '  pubname = ''' + Cells[2, i] + ''', '
                       + '  writer = ''' + StringReplace(Cells[3, i],'''','''''',[rfReplaceAll]) + ''', '
                       + '  force_flag = ''' + Cells[15, i] + ''', '
                       + '  summary_ea = summary_ea + ' + IntToStr(xComputeEa) + ', '
                       + '  buyrate = ' + xBuy_Rate + ', '
                       + '  bizcode = ''' + xBizCode + ''', '
                       + '  buydiv_flag = ''' + xBuyDiv_Flag + ''' '
                       + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                       + '   and deli_no = ''' + grdFind.Cells[10, grdFind.Row] + ''' '
                       + '   and deli_index = ' + inttostr(xDeli_Index);
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end else begin
              for j := 1 to dm1.OraQuery1.RecordCount do begin
                xStockEa := dm1.OraQuery1.FieldByName('stock_ea').AsInteger;
                xBizCode := dm1.OraQuery1.FieldByName('bizcode').AsString;
                xBuyDiv_Flag := dm1.OraQuery1.FieldByName('buydiv_flag').AsString;
                xBuy_Rate := dm1.OraQuery1.FieldByName('buy_rate').AsString;

                xTotalEa := xStockEa - xComputeEa;
                if xTotalEa >= 0 then begin
                  if xDivCheck = 'N' then begin
                    SQLText := 'update deliveryde set '
                             + '  goodscode = ''' + Cells[12, i] + ''', '
                             + '  goodsname = ''' + StringReplace(Cells[1, i],'''','''''',[rfReplaceAll]) + ''', '
                             + '  pubcode = ''' + Cells[13, i] + ''', '
                             + '  pubname = ''' + Cells[2, i] + ''', '
                             + '  writer = ''' + StringReplace(Cells[3, i],'''','''''',[rfReplaceAll]) + ''', '
                             + '  force_flag = ''' + Cells[15, i] + ''', '
                             + '  summary_ea = summary_ea + ' + IntToStr(xComputeEa) + ', '
                             + '  buyrate = ' + xBuy_Rate + ', '
                             + '  bizcode = ''' + xBizCode + ''', '
                             + '  buydiv_flag = ''' + xBuyDiv_Flag + ''' '
                             + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                             + '   and deli_no = ''' + grdFind.Cells[10, grdFind.Row] + ''' '
                             + '   and deli_index = ' + IntToStr(xDeli_Index);
                    with dm1.OraQuery10 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      ExecSQL;
                    end;
                  end else if xDivCheck = 'Y' then begin
                    SQLText := 'delete from deliveryde '
                             + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                             + '   and deli_no = ''' + grdFind.Cells[10, grdFind.Row] + ''' '
                             + '   and deli_index = ' + IntToStr(xDeli_Index);
                    with dm1.OraQuery10 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      ExecSQL;
                    end;

                    SQLText := 'insert into deliveryde (branchcode, deli_no, deli_index, goodscode, '
                             + '  goodsname, pubcode, pubname, writer, deli_ea, summary_ea, offercost, '
                             + '  price, offerrate, buyrate, force_flag, emp_no, reg_date, carryin_flag, '
                             + '  bizcode, buydiv_flag, org_index) '
                             + ' values ('
                             + ' ''' + MainForm.UserBranchCode + ''', '
                             + ' ''' + grdFind.Cells[10, grdFind.Row] + ''', '
                             + ' '   + IntToStr(xDeli_Index) + ', '
                             + ' ''' + Cells[12, i] + ''', '
                             + ' ''' + StringReplace(Cells[1, i],'''','''''',[rfReplaceAll]) + ''', '
                             + ' ''' + Cells[13, i] + ''', '
                             + ' ''' + Cells[2, i] + ''', '
                             + ' ''' + StringReplace(Cells[3, i],'''','''''',[rfReplaceAll]) + ''', '
                             + ' '   + FloatToStr(xComputeEa) + ', '
                             + ' '   + FloatToStr(xComputeEa) + ', '
                             + ' '   + FloatToStr(Floats[6, i]) + ', '
                             + ' '   + FloatToStr(Floats[4, i]) + ', '
                             + ' '   + FloatToStr(Floats[5, i]) + ', '
                             + ' '   + xBuy_Rate + ', '
                             + ' ''' + Cells[15, i] + ''', '
                             + ' ''' + MainForm.UserCode + ''', '
                             + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                             + ' ''0'', '
                             + ' ''' + xBizCode + ''', '
                             + ' ''' + xBuyDiv_Flag + ''', '
                             + ' '   + IntToStr(xDeli_Index) + ')';
                    with dm1.OraQuery8 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      ExecSQL;
                    end;
                  end;
                  xTotalEa := 0;
                end else begin
                  if j < dm1.OraQuery1.RecordCount then begin
                    SQLText := 'delete from deliveryde '
                             + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                             + '   and deli_no = ''' + grdFind.Cells[10, grdFind.Row] + ''' '
                             + '   and deli_index = ' + IntToStr(xDeli_Index);
                    with dm1.OraQuery10 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      ExecSQL;
                    end;

                    SQLText := 'insert into deliveryde (branchcode, deli_no, deli_index, goodscode, '
                             + '  goodsname, pubcode, pubname, writer, deli_ea, summary_ea, offercost, '
                             + '  price, offerrate, buyrate, force_flag, emp_no, reg_date, carryin_flag, '
                             + '  bizcode, buydiv_flag, org_index) '
                             + ' values ('
                             + ' ''' + MainForm.UserBranchCode + ''', '
                             + ' ''' + grdFind.Cells[10, grdFind.Row] + ''', '
                             + ' '   + IntToStr(xDeli_MaxNo) + ', '
                             + ' ''' + Cells[12, i] + ''', '
                             + ' ''' + StringReplace(Cells[1, i],'''','''''',[rfReplaceAll]) + ''', '
                             + ' ''' + Cells[13, i] + ''', '
                             + ' ''' + Cells[2, i] + ''', '
                             + ' ''' + StringReplace(Cells[3, i],'''','''''',[rfReplaceAll]) + ''', '
                             + ' '   + FloatToStr(xStockEa) + ', '
                             + ' '   + FloatToStr(xStockEa) + ', '
                             + ' '   + FloatToStr(Floats[6, i]) + ', '
                             + ' '   + FloatToStr(Floats[4, i]) + ', '
                             + ' '   + FloatToStr(Floats[5, i]) + ', '
                             + ' '   + xBuy_Rate + ', '
                             + ' ''' + Cells[15, i] + ''', '
                             + ' ''' + MainForm.UserCode + ''', '
                             + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                             + ' ''0'', '
                             + ' ''' + xBizCode + ''', '
                             + ' ''' + xBuyDiv_Flag + ''', '
                             + ' '   + IntToStr(xDeli_Index) + ')';
                    with dm1.OraQuery8 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      ExecSQL;
                    end;

                    Inc(xDeli_MaxNo);
                    xComputeEa := xComputeEa - xStockEa;
                  end else begin
                    SQLText := 'delete from deliveryde '
                             + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
                             + '   and deli_no = ''' + grdFind.Cells[10, grdFind.Row] + ''' '
                             + '   and deli_index = ' + IntToStr(xDeli_Index);
                    with dm1.OraQuery10 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      ExecSQL;
                    end;

                    SQLText := 'insert into deliveryde (branchcode, deli_no, deli_index, goodscode, '
                             + '  goodsname, pubcode, pubname, writer, deli_ea, summary_ea, offercost, '
                             + '  price, offerrate, buyrate, force_flag, emp_no, reg_date, carryin_flag, '
                             + '  bizcode, buydiv_flag, org_index) '
                             + ' values ('
                             + ' ''' + MainForm.UserBranchCode + ''', '
                             + ' ''' + grdFind.Cells[10, grdFind.Row] + ''', '
                             + ' '   + IntToStr(xDeli_MaxNo) + ', '
                             + ' ''' + Cells[12, i] + ''', '
                             + ' ''' + StringReplace(Cells[1, i],'''','''''',[rfReplaceAll]) + ''', '
                             + ' ''' + Cells[13, i] + ''', '
                             + ' ''' + Cells[2, i] + ''', '
                             + ' ''' + StringReplace(Cells[3, i],'''','''''',[rfReplaceAll]) + ''', '
                             + ' '   + FloatToStr(xComputeEa) + ', '
                             + ' '   + FloatToStr(xComputeEa) + ', '
                             + ' '   + FloatToStr(Floats[6, i]) + ', '
                             + ' '   + FloatToStr(Floats[4, i]) + ', '
                             + ' '   + FloatToStr(Floats[5, i]) + ', '
                             + ' '   + xBuy_Rate + ', '
                             + ' ''' + Cells[15, i] + ''', '
                             + ' ''' + MainForm.UserCode + ''', '
                             + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                             + ' ''0'', '
                             + ' ''' + xBizCode + ''', '
                             + ' ''' + xBuyDiv_Flag + ''', '
                             + ' '   + IntToStr(xDeli_Index) + ')';
                    with dm1.OraQuery8 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      ExecSQL;
                    end;
                    Inc(xDeli_MaxNo);
                    xTotalEa := 0
                  end;
                  xDivCheck := 'Y';
                end;
                if xTotalEa = 0 then Break;
                dm1.OraQuery1.Next;
              end;
            end;
          end;
          dm1.OraQuery6.Next;
        end;
      end;
      dm1.OraSession1.Commit;
      Application.MessageBox('집책작업을 성공적으로 마쳤습니다.',ddconfirm,MB_OK);
    end;
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('집책작업을 실패했습니다.',dderror,MB_OK);
  end;
  //Grd_Deli_List_Move(grd_Deli_List.Row);
end;

procedure TBM418.btnStockMergeClick(Sender: TObject);
var
  i : integer;
begin
  with grdMain do begin
    for i := 1 to RowCount-1 do begin
      if Cells[15, i] = '1' then begin
        Application.MessageBox(PChar('강제입력된 도서가 존재합니다.'#13'강제입력도서를 연결해 주세요'), '확인', MB_OK);
        Continue;
      end;
      Floats[10, i] := Floats[7, i] - Floats[9, i];
      Floats[11, i] := Floats[7, i] - Floats[9, i] - Floats[10, i];
    end;
    SetFocus;
  end;
end;

procedure TBM418.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  GridClear(grdMain);
  SQLText := 'select goodscode, goodsname, org_index, writer, price, '
           + '  offercost, offerrate, pubcode, pubname, force_flag, reg_date, '
           + '  sum(deli_ea) as deli_ea, sum(summary_ea) as summary_ea, '
           + '  sum(deli_ea * offercost) as smoney '
           + 'from deliveryde '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and deli_no = ''' + grdFind.Cells[10, iRow] + ''' ';
  if chkbxMerge.Checked then begin
    SQLText := SQLText
           + '  and (deli_ea - summary_ea) <> 0 ';
  end;
  SQLText := SQLText
           + 'group by goodscode, goodsname, org_index, writer, price, offercost, offerrate, pubcode, pubname, force_flag, reg_date '
           + 'order by org_index ';
  with dm1.OraQuery5, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then Exit;
    BeginUpdate;
    RowCount := RecordCount+1;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Cells[3, i] := FieldByName('writer').AsString;
      Floats[4,i] := FieldByName('price').AsCurrency;
      Cells[5, i] := FieldByName('offerrate').AsString;
      Floats[6,i] := FieldByName('offercost').AsCurrency;
      Floats[7,i] := FieldByName('deli_ea').AsInteger;
      Floats[8,i] := FieldByName('smoney').AsCurrency;
      Floats[9,i] := FieldByName('summary_ea').AsCurrency;
      if FieldByName('force_flag').AsString = '1' then begin
        AddButton(11, i, ColWidths[12], RowHeights[i]-3, '연결', haCenter, vaCenter);
      end else begin
        Floats[11, i] := Floats[7, i] - Floats[9, i];
      end;
      Cells[12,i] := FieldByName('goodscode').AsString;
      Cells[13,i] := FieldByName('pubcode').AsString;
      Cells[14,i] := FieldByName('reg_date').AsString;
      Cells[15,i] := FieldByName('force_flag').AsString;
      //--Cells[16,i] := FieldByName('deli_index').AsString;
      Cells[17,i] := FieldByName('org_index').AsString;
      Next;
    end;
    EndUpdate;
  end;
end;

procedure TBM418.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender As TWinControl, True, True);
  end;
end;

procedure TBM418.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM418.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  {
  with grdMain do begin
    if Length(Cells[1, 1]) = 0 then begin
      CanClose := True;
    end else begin
      Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
      CanClose := False;
    end;
  end;
  }
end;

procedure TBM418.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(12, 30);
  grdFind.HideColumns(7, 20);
end;

procedure TBM418.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM418.FormShow(Sender: TObject);
begin
  btnFind.OnClick(Self);
end;

procedure TBM418.grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2, 3]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 5]) then hAlign := taRightJustify;
end;

procedure TBM418.grdFindRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdFind.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM418.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  xGoodsCode, xGoodsName : string;
begin
  xGoodsName := '';  //--grdMain.Cells[1, ARow];
  xGoodsCode := '';
  GoodsFind3 := TGoodsFind3.Create(self);
  try
    GoodsFind3.txtSelectName := xGoodsName;
    GoodsFind3.txtSelectCode := xGoodsCode;
    GoodsFind3.ShowModal;
  finally
    if GoodsFind3.ModalResult = mrOk then begin
      xGoodsName := GoodsFind3.txtSelectName;
      xGoodsCode := GoodsFind3.txtSelectCode;
    end else begin
      xGoodsName := '';
      xGoodsCode := '';
    end;
    GoodsFind3.Free;
  end;

  if Length(Trim(xGoodsCode)) = 0 then begin
    grdMain.SetFocus;
    Exit;
  end;

  SQLText := 'select g.goodscode, g.name as goodsname, g.writer, g.price, p.pubcode, p.name as pubname '
           + 'from goods g, pub p '
           + 'where g.pubcode = p.pubcode '
           + '  and g.goodscode = ''' + xGoodsCode + ''' ';
  with grdMain, dm1.OraQuery5 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;

    RemoveButton(11, ARow);
    //ClearRows(ARow, 1);

    Cells[1,  ARow] := FieldByName('goodsname').AsString;
    Cells[2,  ARow] := FieldByName('pubname').AsString;
    Cells[3,  ARow] := FieldByName('writer').AsString;
    Floats[4, ARow] := FieldByName('price').AsCurrency;
    Floats[6, ARow] := Floats[4, ARow] * Floats[5, ARow] / 100;
    Floats[8, ARow] := Floats[6, ARow] * Floats[7, ARow];
    Floats[11,ARow] := Floats[7, ARow] - Floats[9, ARow];

    Cells[12, ARow] := FieldByName('goodscode').AsString;
    Cells[13, ARow] := FieldByName('pubcode').AsString;
    Cells[15, ARow] := '0';

    RepaintRow(ARow);
  end;
end;

procedure TBM418.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  {
  if (ACol = 10) and ((ARow > 0) and (ARow <= grdMain.RowCount-1)) then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
  }
end;

procedure TBM418.grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  with grdMain do begin
    if ACol = 10 then begin
      if Value = '' then Value := '0';
      if StrToFloat(Value) + Floats[9, ARow] > Floats[7, ARow] then begin
        Application.MessageBox('전체집책수량이 납품수량보다 크게 입력됐습니다.', '확인', MB_OK);
        Value := '0';
        Valid := False;
      end else if StrToFloat(Value) + Floats[9, ARow] < 0 then begin
        Application.MessageBox('집책수량을 확인하세요.', '확인', MB_OK);
        Value := '0';
        Valid := False;
      end;
      Floats[11, ARow] := Floats[7, ARow] - Floats[9, ARow] - Floats[10, ARow];
    end;
  end;
end;

procedure TBM418.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [4..11]) then hAlign := taRightJustify;
end;

procedure TBM418.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ACol = 10) and (ARow > 0) then begin
    ABrush.Color := clYellow;
    AFont.Color := clRed;
  end;
  if grdMain.Cells[15, ARow] = '1' then if ACol > 0 then ABrush.Color := $0004DCFB;
end;

procedure TBM418.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
