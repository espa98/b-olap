unit uBM956;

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
  TBM956 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    Label15: TLabel;
    edtFindBizName: TEdit;
    Label3: TLabel;
    btnFind: TLMDButton;
    grdDetail: TAdvStringGrid;
    Label4: TLabel;
    Label6: TLabel;
    LMDSimplePanel1: TLMDSimplePanel;
    Label7: TLabel;
    Label8: TLabel;
    grdPubGrid: TAdvStringGrid;
    edtFindBizCode: TEdit;
    cmbbxBranch: TComboBox;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    grdExcel: TAdvStringGrid;
    Panel1: TPanel;
    btnMainBizChange: TLMDButton;
    btnBizChange: TLMDButton;
    btnRateChange: TLMDButton;
    Label9: TLabel;
    Label10: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure edtFindBizNameExit(Sender: TObject);
    procedure grdPubGridGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdPubGridRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcelClick(Sender: TObject);
    procedure grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure btnRateChangeClick(Sender: TObject);
    procedure btnBizChangeClick(Sender: TObject);
    procedure btnMainBizChangeClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
  private
    { Private declarations }
    xStockSum, oldMoney, newMoney : Currency;
    procedure DetailDataFetch(iRow: Integer);
    procedure DetailDataFetch2(iRow: Integer);
    procedure DetailBizCodeChange(xBizCode: string);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM956: TBM956;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBM161, uBizFind1;

procedure TBM956.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
    if GridCol in [2..7] then Format.Format := '#,##0';
end;

procedure TBM956.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
    if GridCol in [0..3, 6] then ExportCellAsString := True;
  if GridCol in [5, 7..10] then ExportCellAsString := False;
end;

procedure TBM956.btnBizChangeClick(Sender: TObject);
var
  i : integer;
  xBizName, xBizCode : string;
  tmpModify, tmpBool, refreshBool : Boolean;
begin
  if grdDetail.Cells[1, 1] = '' then begin
    grdDetail.SetFocus;
    Exit;
  end;

  tmpModify := False;
  with grdDetail do begin
    for i := 1 to RowCount-2 do begin
      GetCheckBoxState(10, i, tmpBool);
      if tmpBool then tmpModify := True;
      if RowSelect[i] then RowSelect[i] := False;
    end;
  end;
  if tmpModify = False then begin
    grdDetail.SetFocus;
    Exit;
  end;

  xBizName := '';
  xBizCode := '';
  BizFind1 := TBizFind1.Create(Self);
  try
    BizFind1.txtSelectName := grdDetail.Cells[1, grdDetail.Row];
    BizFind1.ShowModal;
  finally
    if BizFind1.ModalResult = mrOk then begin
      xBizName := BizFind1.txtSelectName;
      xBizCode := BizFind1.txtSelectCode;
    end else begin
      xBizName := '';
      xBizCode := '';
    end;
    BizFind1.Free;
  end;
  if xBizCode = '' then begin
    grdDetail.SetFocus;
    Exit;
  end;

  DetailBizCodeChange(xBizCode);
end;

procedure TBM956.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM956.btnExcelClick(Sender: TObject);
var
  i, n, k : integer;
begin
  GridClear(grdExcel);
  grdExcel.BeginUpdate;
  for i := 1 to grdPubGrid.RowCount-2 do begin
    if i > 1 then grdExcel.AddRow;
    grdPubGrid.Row := i;
    grdExcel.Cells[0, grdExcel.RowCount-1] := grdPubGrid.Cells[0, i];
    grdExcel.Cells[1, grdExcel.RowCount-1] := grdPubGrid.Cells[1, i];
    grdExcel.Cells[2, grdExcel.RowCount-1] := grdPubGrid.Cells[2, i];
    grdExcel.Cells[15,grdExcel.RowCount-1] := '0';

    grdExcel.AddRow;
    grdExcel.Cells[1, grdExcel.RowCount-1] := 'NO';
    grdExcel.Cells[2, grdExcel.RowCount-1] := '도서명';
    grdExcel.Cells[3, grdExcel.RowCount-1] := '저자명';
    grdExcel.Cells[4, grdExcel.RowCount-1] := '정가';
    grdExcel.Cells[5, grdExcel.RowCount-1] := '재고수량';
    grdExcel.Cells[6, grdExcel.RowCount-1] := '반품예정';
    grdExcel.Cells[7, grdExcel.RowCount-1] := '납품예정';
    grdExcel.Cells[8, grdExcel.RowCount-1] := '재고합계';
    grdExcel.Cells[9, grdExcel.RowCount-1] := '재고금액';
    for n := 1 to grdMain.RowCount-2 do begin
      grdExcel.AddRow;
      grdMain.Row := n;
      grdExcel.Cells[1, grdExcel.RowCount-1] := grdMain.Cells[0, n];
      grdExcel.Cells[2, grdExcel.RowCount-1] := grdMain.Cells[1, n];
      grdExcel.Cells[3, grdExcel.RowCount-1] := grdMain.Cells[2, n];
      grdExcel.Cells[4, grdExcel.RowCount-1] := grdMain.Cells[3, n];
      grdExcel.Cells[5, grdExcel.RowCount-1] := grdMain.Cells[4, n];
      grdExcel.Cells[6, grdExcel.RowCount-1] := grdMain.Cells[5, n];
      grdExcel.Cells[7, grdExcel.RowCount-1] := grdMain.Cells[6, n];
      grdExcel.Cells[8, grdExcel.RowCount-1] := grdMain.Cells[7, n];
      grdExcel.Cells[9, grdExcel.RowCount-1] := grdMain.Cells[8, n];
      grdExcel.Cells[15,grdExcel.RowCount-1] := '1';

      grdExcel.AddRow;
      grdExcel.Cells[2, grdExcel.RowCount-1] := 'NO';
      grdExcel.Cells[3, grdExcel.RowCount-1] := '매입처명';
      grdExcel.Cells[4, grdExcel.RowCount-1] := '구분';
      grdExcel.Cells[5, grdExcel.RowCount-1] := '(%)';
      grdExcel.Cells[6, grdExcel.RowCount-1] := '단가금액';
      grdExcel.Cells[7, grdExcel.RowCount-1] := '재고수량';
      grdExcel.Cells[8, grdExcel.RowCount-1] := '반품예정';
      grdExcel.Cells[9, grdExcel.RowCount-1] := '납품예정';
      grdExcel.Cells[10,grdExcel.RowCount-1] := '재고합계';
      grdExcel.Cells[11,grdExcel.RowCount-1] := '재고금액';
      for k := 1 to grdDetail.RowCount-2 do begin
        grdExcel.AddRow;
        grdDetail.Row := k;
        grdExcel.Cells[2, grdExcel.RowCount-1] := grdDetail.Cells[0, k];
        grdExcel.Cells[3, grdExcel.RowCount-1] := grdDetail.Cells[1, k];
        grdExcel.Cells[4, grdExcel.RowCount-1] := grdDetail.Cells[2, k];
        grdExcel.Cells[5, grdExcel.RowCount-1] := grdDetail.Cells[3, k];
        grdExcel.Cells[6, grdExcel.RowCount-1] := grdDetail.Cells[4, k];
        grdExcel.Cells[7, grdExcel.RowCount-1] := grdDetail.Cells[5, k];
        grdExcel.Cells[8, grdExcel.RowCount-1] := grdDetail.Cells[6, k];
        grdExcel.Cells[9, grdExcel.RowCount-1] := grdDetail.Cells[7, k];
        grdExcel.Cells[10,grdExcel.RowCount-1] := grdDetail.Cells[8, k];
        grdExcel.Cells[11,grdExcel.RowCount-1] := grdDetail.Cells[9, k];
        grdExcel.Cells[15,grdExcel.RowCount-1] := '2';
      end;
    end;
  end;
  grdExcel.EndUpdate;
  grdExcel.HideColumns(12,15);
  ExcelExport1(grdExcel, AdvGridExcelIO1);
  grdExcel.UnHideColumns(12,15);
  grdPubGrid.Row := 1;
  grdPubGrid.SetFocus;
end;

procedure TBM956.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  if Length(Trim(edtFindBizName.Text)) = 0 then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindBizName.SetFocus();
    Exit;
  end;

  GridClear(grdPubGrid);
  GridClear(grdMain);
  GridClear(grdDetail);

  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select p.pubcode, p.name as pubname, nvl(s.stock_money,0) as stock_money '
             + 'from main_biz mb, pub p, '
             + '  (select g.pubcode, sum((s.commit_ea+s.sellout_ea+s.cashbuy_ea) * g.price * s.buy_rate * 0.01) as stock_money '
             + '   from stock s, goods g '
             + '   where s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '     and s.goodscode = g.goodscode '
             + '     and g.book_or_not = ''1'' '
             + '   group by g.pubcode '
             + '  ) s '
             + 'where mb.pubcode = p.pubcode '
             + '  and mb.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '  and mb.bizcode = ''' + edtFindBizCode.Text + ''' '
             + '  and mb.pubcode = s.pubcode '
             + 'order by pubname, p.pubcode ';
    Screen.Cursor := crSQLWait;
    with dm1.OraQuery1, grdPubGrid do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        RowCount := RecordCount+2;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('pubname').AsString;
          Floats[2,i] := FieldByName('stock_money').AsCurrency;

          Cells[5, i] := FieldByName('pubcode').AsString;
          Next;
        end;
        EndUpdate;
        Cells[0,  RowCount-1] := '';
        Cells[1,  RowCount-1] := '합   계';
        Floats[2, RowCount-1] := ColumnSum(2, 1, RowCount-2);
        FloatingFooter.Invalidate;
        Row := 1;
        SetFocus;
        Application.ProcessMessages;
      end else begin
        Screen.Cursor := crDefault;
        Application.MessageBox('조회하신 주매입처의 자료 존재하지 않습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    grdPubGrid.OnRowChanging(grdPubGrid, 0, 1, Allow);
  end;
end;

procedure TBM956.btnMainBizChangeClick(Sender: TObject);
var
  i : integer;
  tmpModify, tmpBool, refreshBool : Boolean;
begin
  if grdDetail.Cells[1, 1] = '' then begin
    grdDetail.SetFocus;
    Exit;
  end;

  tmpModify := False;
  with grdDetail do begin
    for i := 1 to RowCount-2 do begin
      GetCheckBoxState(10, i, tmpBool);
      if tmpBool then tmpModify := True;
      if RowSelect[i] then RowSelect[i] := False;
    end;
  end;
  if tmpModify = False then begin
    grdDetail.SetFocus;
    Exit;
  end;

  DetailBizCodeChange(edtFindBizCode.Text);
end;

procedure TBM956.btnRateChangeClick(Sender: TObject);
var
  i : integer;
  sRate : string;
  tmpModify, tmpBool, RefreshBool : Boolean;
begin
  tmpModify := False;
  if grdDetail.Cells[1, 1] = '' then begin
    grdDetail.SetFocus;
    Exit;
  end;

  sRate := InputBox('매입율변경', '매입율   ', '');
  if sRate = '' then begin
    Exit;
  end else if (sRate < '40') or (sRate > '99') then begin
    Application.MessageBox('매입율이 ''40%'' 보다 작고 ''99''보다 큽니다.', '확인', MB_OK);
    grdDetail.SetFocus;
    Exit;
  end;

  with grdDetail do begin
    for i := 1 to RowCount-2 do begin
      GetCheckBoxState(10, i, tmpBool);
      if tmpBool then tmpModify := True;
      if RowSelect[i] then RowSelect[i] := False;
    end;
  end;

  if tmpModify then begin
    dm1.OraSession1.StartTransaction;
    try
      Screen.Cursor := crSQLWait;
      with grdDetail do begin
        for i := 1 to RowCount-2 do begin
          GetCheckBoxState(10, i, tmpBool);
          if tmpBool then begin
            xStockSum := Floats[5, i] + Floats[6, i] + Floats[7, i];
            oldMoney := Floats[9, i];
            newMoney := Floats[20, i] * xStockSum * StrToFloat(sRate) * 0.01;
            SQLText := 'select * from stock '
                     + 'where branchcode = ''' + Cells[15, i] + ''' '
                     + '  and goodscode = ''' + Cells[16, i] + ''' '
                     + '  and bizcode = ''' + Cells[17, i] + ''' '
                     + '  and buydiv_flag = ''' + Cells[18, i] + ''' '
                     + '  and buy_rate = ' + sRate + ' ';
            with dm1.OraQuery3 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
            end;
            if dm1.OraQuery3.RecordCount = 0 then begin
              SQLText := 'update stock set buy_rate = ' + sRate + ' '
                       + 'where branchcode = ''' + Cells[15, i] + ''' '
                       + '  and goodscode = ''' + Cells[16, i] + ''' '
                       + '  and bizcode = ''' + Cells[17, i] + ''' '
                       + '  and buydiv_flag = ''' + Cells[18, i] + ''' '
                       + '  and buy_rate = ' + Cells[19, i];
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end else begin
              SQLText := 'update stock set ';
              case StrToInt(Cells[18, i]) of
                1 : SQLText := SQLText + ' commit_ea = commit_ea + ' + FloatToStr(Floats[5, i]) + ', ';
                2 : SQLText := SQLText + ' sellout_ea = sellout_ea + ' + FloatToStr(Floats[5, i]) + ', ';
                3 : SQLText := SQLText + ' cashbuy_ea = cashbuy_ea + ' + FloatToStr(Floats[5, i]) + ', ';
              end;
              SQLText := SQLText
                       + '  return_ea = return_ea + ' + FloatToStr(Floats[6, i]) + ', '
                       + '  deli_ea = deli_ea + ' + FloatToStr(Floats[7, i]) + ' '
                       + 'where branchcode = ''' + Cells[15, i] + ''' '
                       + '  and goodscode = ''' + Cells[16, i] + ''' '
                       + '  and bizcode = ''' + Cells[17, i] + ''' '
                       + '  and buydiv_flag = ''' + Cells[18, i] + ''' '
                       + '  and buy_rate = ' + sRate + ' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;

              SQLText := 'delete from stock '
                       + 'where branchcode = ''' + Cells[15, i] + ''' '
                       + '  and goodscode = ''' + Cells[16, i] + ''' '
                       + '  and bizcode = ''' + Cells[17, i] + ''' '
                       + '  and buydiv_flag = ''' + Cells[18, i] + ''' '
                       + '  and buy_rate = ' + Cells[19, i];
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
            if oldMoney <> newMoney then begin
              SQLText := 'update month_summary set ';
              case StrToInt(Cells[18, i]) of
                1 : SQLText := SQLText + ' stock_co_money = stock_co_money + ' + CurrToStr(newMoney - oldMoney) + ' ';
                2 : SQLText := SQLText + ' stock_se_money = stock_se_money + ' + CurrToStr(newMoney - oldMoney) + ' ';
                3 : SQLText := SQLText + ' stock_ca_money = stock_ca_money + ' + CurrToStr(newMoney - oldMoney) + ' ';
              end;
              SQLText := SQLText
                    + 'where branchcode = ''' + Cells[15, i] + ''' '
                    + '  and bizcode = ''' + Cells[17, i] + ''' '
                    + '  and summary_date = ''' + FormatDateTime('yyyymm',Now) + ''' ';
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
      Application.MessageBox('매입율 변경이 정상적으로 저장되었습니다.', '확인', MB_OK);

      grdMain.OnRowChanging(Sender, grdMain.Row, grdMain.Row, RefreshBool);
      grdMain.BeginUpdate;
      grdMain.Floats[8, grdMain.Row] := grdDetail.Floats[9, grdDetail.RowCount-1];
      grdMain.EndUpdate;
      grdMain.Cells[1, grdMain.RowCount-1] := '합         계';
      grdMain.Floats[4,grdMain.RowCount-1] := grdMain.ColumnSum(4, 1, grdMain.RowCount-2);
      grdMain.Floats[5,grdMain.RowCount-1] := grdMain.ColumnSum(5, 1, grdMain.RowCount-2);
      grdMain.Floats[6,grdMain.RowCount-1] := grdMain.ColumnSum(6, 1, grdMain.RowCount-2);
      grdMain.Floats[7,grdMain.RowCount-1] := grdMain.ColumnSum(7, 1, grdMain.RowCount-2);
      grdMain.Floats[8,grdMain.RowCount-1] := grdMain.ColumnSum(8, 1, grdMain.RowCount-2);
      grdMain.FloatingFooter.Invalidate;

      grdPubGrid.BeginUpdate;
      grdPubGrid.Floats[2, grdPubGrid.Row] := grdMain.Floats[8, grdMain.RowCount-1];
      grdPubGrid.EndUpdate;
      grdPubGrid.Cells[0, grdPubGrid.RowCount-1] := '합계';
      grdPubGrid.Floats[2,grdPubGrid.RowCount-1] := grdPubGrid.ColumnSum(2, 1, grdPubGrid.RowCount-2);
      grdPubGrid.FloatingFooter.Invalidate;
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('매입율 변경이 실패하였습니다.', '확인', MB_OK);
    end;
  end;
  grdDetail.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM956.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM956.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
end;

procedure TBM956.edtFindBizNameExit(Sender: TObject);
begin
  if not edtFindBizName.Modified then Exit;

  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    edtFindBizName.SetFocus;
    Exit;
  end;
end;

procedure TBM956.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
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

procedure TBM956.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM956.FormCreate(Sender: TObject);
var
  i, nIndex : integer;
begin
  grdPubGrid.HideColumns(3, 9);
  grdMain.HideColumns(9, 25);
  grdDetail.HideColumns(11, 25);

  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  with grdDetail do begin
    AddCheckBox(10, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
end;

procedure TBM956.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM956.FormShow(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizName.SetFocus;
end;

procedure TBM956.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 10 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM956.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2, 3, 10]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4..9]) then HAlign := taRightJustify;
end;

procedure TBM956.grdDetailGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  with grdDetail do begin
    if (ARow > 0) and (ARow < grdDetail.RowCount-1) and (ACol in [8, 9]) then ABrush.Color := clInfoBk;
  end;
end;

procedure TBM956.grdExcelGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if grdExcel.Cells[15, ARow] = '0' then begin
    if (ARow > 0) and (ACol = 2) then HAlign := taRightJustify;
  end else if grdExcel.Cells[15, ARow] = '1' then begin
    if (ARow > 0) and (ACol in [4..9]) then HAlign := taRightJustify;
  end else if grdExcel.Cells[15, ARow] = '2' then begin
    if (ARow > 0) and (ACol in [2, 4, 5]) then HAlign := taCenter;
    if (ARow > 0) and (ACol in [6..11]) then HAlign := taRightJustify;
  end else begin
    HAlign := taCenter;
  end;
end;

procedure TBM956.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 9 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM956.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol in [0, 9]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [3..8]) then HAlign := taRightJustify;
end;

procedure TBM956.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  with grdMain do begin
    if (ARow > 0) and (Ints[19, ARow] <> 0) then begin
      AFont.Color := clRed;
    end else begin
      AFont.Color := clBlack;
    end;
    if (ARow > 0) and (ARow < grdMain.RowCount-1) and (ACol = 9) then ABrush.Color := clInfoBk;
  end;
  if (ARow > 0) and (ARow < grdMain.RowCount-1) and (ACol in [7, 8]) then ABrush.Color := clInfoBk;
end;

procedure TBM956.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch2(NewRow);
end;

procedure TBM956.grdPubGridGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 2) then HAlign := taRightJustify;
end;

procedure TBM956.grdPubGridRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdPubGrid.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdPubGrid.SetFocus;
end;

procedure TBM956.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM956.DetailBizCodeChange(xBizCode: string);
var
  i : integer;
  tmpModify, tmpBool, refreshBool : Boolean;
begin
  dm1.OraSession1.StartTransaction;
  try
    Screen.Cursor := crSQLWait;
    with grdDetail do begin
      for i := 1 to RowCount-2 do begin
        GetCheckBoxState(10, i, tmpBool);
        if tmpBool then begin
          oldMoney := Floats[9, i];
          newMoney := oldMoney;
          SQLText := 'select * from stock '
                   + 'where branchcode = ''' + Cells[15, i] + ''' '
                   + '  and goodscode = ''' + Cells[16, i] + ''' '
                   + '  and bizcode = ''' + xBizCode + ''' '
                   + '  and buydiv_flag = ''' + Cells[18, i] + ''' '
                   + '  and buy_rate = ' + Cells[19, i] + ' ';
          with dm1.OraQuery3 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
          end;
          if dm1.OraQuery3.RecordCount = 0 then begin
            SQLText := 'update stock set bizcode = ''' + xBizCode + ''' '
                     + 'where branchcode = ''' + Cells[15, i] + ''' '
                     + '  and goodscode = ''' + Cells[16, i] + ''' '
                     + '  and bizcode = ''' + Cells[17, i] + ''' '
                     + '  and buydiv_flag = ''' + Cells[18, i] + ''' '
                     + '  and buy_rate = ' + Cells[19, i] + ' ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end else begin
            SQLText := 'update stock set ';
            case StrToInt(Cells[18, i]) of
              1 : SQLText := SQLText + ' commit_ea = commit_ea + ' + FloatToStr(Floats[5, i]) + ', ';
              2 : SQLText := SQLText + ' sellout_ea = sellout_ea + ' + FloatToStr(Floats[5, i]) + ', ';
              3 : SQLText := SQLText + ' cashbuy_ea = cashbuy_ea + ' + FloatToStr(Floats[5, i]) + ', ';
            end;
            SQLText := SQLText
                     + '  return_ea = return_ea + ' + FloatToStr(Floats[6, i]) + ', '
                     + '  deli_ea = deli_ea + ' + FloatToStr(Floats[7, i]) + ' '
                     + 'where branchcode = ''' + Cells[15, i] + ''' '
                     + '  and goodscode = ''' + Cells[16, i] + ''' '
                     + '  and bizcode = ''' + xBizCode + ''' '
                     + '  and buydiv_flag = ''' + Cells[18, i] + ''' '
                     + '  and buy_rate = ' + Cells[19, i] + ' ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;

            SQLText := 'delete from stock '
                     + 'where branchcode = ''' + Cells[15, i] + ''' '
                     + '  and goodscode = ''' + Cells[16, i] + ''' '
                     + '  and bizcode = ''' + Cells[17, i] + ''' '
                     + '  and buydiv_flag = ''' + Cells[18, i] + ''' '
                     + '  and buy_rate = ' + Cells[19, i] + ' ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;

            if oldMoney <> 0 then begin
              SQLText := 'update month_summary set ';
              case StrToInt(Cells[18, i]) of
                1 : SQLText := SQLText + ' stock_co_money = stock_co_money - ' + CurrToStr(oldMoney) + ' ';
                2 : SQLText := SQLText + ' stock_se_money = stock_se_money - ' + CurrToStr(oldMoney) + ' ';
                3 : SQLText := SQLText + ' stock_ca_money = stock_ca_money - ' + CurrToStr(oldMoney) + ' ';
              end;
              SQLText := SQLText
                       + 'where branchcode = ''' + Cells[15, i] + ''' '
                       + '  and bizcode = ''' + Cells[17, i] + ''' '
                       + '  and summary_date = ''' + FormatDateTime('yyyymm',Now) + ''' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
            if newMoney <> 0 then begin
              SQLText := 'update month_summary set ';
              case StrToInt(Cells[18, i]) of
                1 : SQLText := SQLText + ' stock_co_money = stock_co_money + ' + CurrToStr(newMoney) + ' ';
                2 : SQLText := SQLText + ' stock_se_money = stock_se_money + ' + CurrToStr(newMoney) + ' ';
                3 : SQLText := SQLText + ' stock_ca_money = stock_ca_money + ' + CurrToStr(newMoney) + ' ';
              end;
              SQLText := SQLText
                       + 'where branchcode = ''' + Cells[15, i] + ''' '
                       + '  and bizcode = ''' + xBizCode + ''' '
                       + '  and summary_date = ''' + FormatDateTime('yyyymm',Now) + ''' ';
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
    Application.MessageBox('매입처 변경이 정상적으로 저장되었습니다.', '확인', MB_OK);
    grdMain.OnRowChanging(grdMain, grdMain.Row, grdMain.Row, refreshBool);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('매입처 변경이 실패하였습니다.', '확인', MB_OK);
  end;
  grdDetail.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM956.DetailDataFetch(iRow: Integer);
var
  i : integer;
  Allow : Boolean;
begin
  if Length(grdPubGrid.Cells[1, iRow]) = 0 then Exit;

  lblMessage1.Caption := '출판사명 : ' + grdPubGrid.Cells[1, iRow];

  GridClear(grdMain);
  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.pubcode, g.writer, g.price, g.soldout_flag, '
           + '  nvl(s.stock_ea,0) as stock_ea, nvl(s.return_ea,0) as return_ea, '
           + '  nvl(s.deli_ea,0) as deli_ea, nvl(s.stock_money,0) as stock_money '
           + 'from goods g, pub p, '
           + ' (select s.goodscode, '
           + '    sum(s.commit_ea+s.cashbuy_ea) as stock_ea, sum(s.return_ea) as return_ea, sum(s.deli_ea) as deli_ea, '
           + '    sum((s.commit_ea+s.cashbuy_ea+s.return_ea+s.deli_ea)*g.price*s.buy_rate*0.01) as stock_money '
           + '  from stock s, goods g '
           + '  where s.goodscode = g.goodscode '
           + '    and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '    and g.pubcode = ''' + grdPubGrid.Cells[5, iRow] + ''' '
           //--+ '    and (s.commit_ea+s.cashbuy_ea+s.return_ea+s.deli_ea) <> 0 '
           + '  group by s.goodscode) s '
           + 'where g.goodscode = s.goodscode '
           + '  and g.pubcode = p.pubcode '
           + '  and p.pubcode = ''' + grdPubGrid.Cells[5, iRow] + ''' '
           + 'order by goodsname, writer, price desc ';
  with dm1.OraQuery5, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      First;
      BeginUpdate;
      RowCount := RecordCount+2;
      for i := 1 to RecordCount do begin
        Cells[0,  i] := IntToStr(i);
        Cells[1,  i] := FieldByName('goodsname').AsString;
        Cells[2,  i] := FieldByName('writer').AsString;
        Floats[3, i] := FieldByName('price').AsCurrency;
        Floats[4, i] := FieldByName('stock_ea').AsCurrency;
        Floats[5, i] := FieldByName('return_ea').AsCurrency;
        Floats[6, i] := FieldByName('deli_ea').AsCurrency;
        Floats[7, i] := Floats[4, i] + Floats[5, i] + Floats[6, i];
        Floats[8, i] := FieldByName('stock_money').AsCurrency;
        AddCheckBox(9, i, False, False);

        Cells[17, i] := FieldByName('goodscode').AsString;
        Cells[18, i] := FieldByName('pubcode').AsString;
        Cells[19, i] := FieldByName('soldout_flag').AsString;
        Cells[20, i] := FieldByName('barcode').AsString;
        Next;
      end;
      EndUpdate;
      Cells[0,  RowCount-1] := '';
      Cells[1,  RowCount-1] := '합   계';
      Floats[4, RowCount-1] := ColumnSum(4, 1, RowCount-2);
      Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 1, RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
      FloatingFooter.Invalidate;
      Row := 1;
      Application.ProcessMessages;
    end;
  end;
  grdMain.OnRowChanging(grdMain, 0, 1, Allow);
end;

procedure TBM956.DetailDataFetch2(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  lblMessage2.Caption := '도서명 : ' + grdMain.Cells[1, iRow];

  GridClear(grdDetail);
  SQLText := 'select s.branchcode, s.goodscode, b.name as bizname, s.buydiv_text, s.buydiv_flag, s.buy_rate, s.goods_cost, '
           + '  s.stock_ea, s.return_ea, s.deli_ea, s.stock_money, s.bizcode, s.price '
           + 'from biz b, '
           + ' (select s.branchcode, s.goodscode, s.bizcode, s.buydiv_flag, s.buy_rate, g.price, '
           + '    (g.price * s.buy_rate * 0.01) as goods_cost, '
           + '    decode(s.buydiv_flag, ''1'', ''위탁'', ''현매'') as buydiv_text, '
           + '    (s.commit_ea+s.cashbuy_ea) as stock_ea, s.return_ea, s.deli_ea, '
           + '    ((s.commit_ea+s.cashbuy_ea+s.return_ea+s.deli_ea)*g.price*s.buy_rate*0.01) as stock_money '
           + '  from stock s, goods g '
           + '  where s.goodscode = g.goodscode '
           + '    and s.branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '    and s.goodscode = ''' + grdMain.Cells[17, iRow] + ''') s '
           //--+ '    and (s.commit_ea+s.cashbuy_ea+s.return_ea+s.deli_ea) <> 0 '
           //--+ '  group by s.bizcode) s '
           + 'where s.bizcode = b.bizcode '
           + 'order by bizname, s.buydiv_flag, s.buy_rate ';
  with dm1.OraQuery5, grdDetail do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount <> 0 then begin
      First;
      BeginUpdate;
      RowCount := RecordCount+2;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('bizname').AsString;
        Cells[2, i] := FieldByName('buydiv_text').AsString;
        Floats[3,i] := FieldByName('buy_rate').AsCurrency;
        Floats[4,i] := FieldByName('goods_cost').AsCurrency;
        Floats[5,i] := FieldByName('stock_ea').AsCurrency;
        Floats[6,i] := FieldByName('return_ea').AsCurrency;
        Floats[7,i] := FieldByName('deli_ea').AsCurrency;
        Floats[8,i] := Floats[5, i] + Floats[6, i] + Floats[7, i];
        Floats[9,i] := FieldByName('stock_money').AsCurrency;
        AddCheckBox(10, i, False, False);

        Cells[15,i] := FieldByName('branchcode').AsString;
        Cells[16,i] := FieldByName('goodscode').AsString;
        Cells[17,i] := FieldByName('bizcode').AsString;
        Cells[18,i] := FieldByName('buydiv_flag').AsString;
        Cells[19,i] := FieldByName('buy_rate').AsString;
        Cells[20,i] := FieldByName('price').AsString;
        Next;
      end;
      EndUpdate;
      Cells[0,  RowCount-1] := '';
      Cells[1,  RowCount-1] := '합   계';
      Floats[5, RowCount-1] := ColumnSum(5, 1, RowCount-2);
      Floats[6, RowCount-1] := ColumnSum(6, 1, RowCount-2);
      Floats[7, RowCount-1] := ColumnSum(7, 1, RowCount-2);
      Floats[8, RowCount-1] := ColumnSum(8, 1, RowCount-2);
      Floats[9, RowCount-1] := ColumnSum(9, 1, RowCount-2);
      FloatingFooter.Invalidate;
      Row := 1;
    end;
  end;
  grdDetail.AddCheckBox(10, 0, False, False);
end;

end.
