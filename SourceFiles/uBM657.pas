unit uBM657;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids,
  AdvObj, BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel, frxClass;

type
  TBM657 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    Label52: TLabel;
    btnFind: TLMDButton;
    DetailPanel: TLMDSimplePanel;
    Label44: TLabel;
    Label34: TLabel;
    edtFindBizName: TEdit;
    Label2: TLabel;
    grdDetail: TAdvStringGrid;
    Label8: TLabel;
    lblMessage1: TLabel;
    lblMessage2: TLabel;
    edtFindBizCode: TEdit;
    AdvGridExcelIO1: TAdvGridExcelIO;
    btnExcel: TLMDButton;
    cmbbxBranch: TComboBox;
    Label3: TLabel;
    dtpFromDate: TDateTimePicker;
    dtpToDate: TDateTimePicker;
    btnBizChange: TLMDButton;
    btnSelect: TLMDButton;
    btnSelectCancel: TLMDButton;
    chkbxBiz00000: TCheckBox;
    lblBiz00000: TLabel;
    BizChangePanel: TLMDSimplePanel;
    Label53: TLabel;
    Label77: TLabel;
    Label55: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    Label7: TLabel;
    Panel2: TPanel;
    btnSaleBizChange: TButton;
    btnSaleBizChangeCancel: TButton;
    edtSaleBizNameChange: TEdit;
    edtSaleBizCodeChange: TEdit;
    GroupBox5: TGroupBox;
    rbSelectSaledeBiz: TRadioButton;
    rbSelectSaledeStockBiz: TRadioButton;
    RateChangePanel: TLMDSimplePanel;
    Label4: TLabel;
    Label6: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Panel1: TPanel;
    btnSaleRateChange: TButton;
    btnSaleRateChangeCancel: TButton;
    edtSaleRateChange: TEdit;
    GroupBox1: TGroupBox;
    rbSelectSaledeRate: TRadioButton;
    rbSelectSaledeStockRate: TRadioButton;
    btnRateChange: TLMDButton;
    PriceChangePanel: TLMDSimplePanel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Panel3: TPanel;
    btnSalePriceChange: TButton;
    btnSalePriceChangeCancel: TButton;
    edtSalePriceChange: TEdit;
    GroupBox2: TGroupBox;
    rbSelectSaledePrice: TRadioButton;
    rbSelectSaledeStockPrice: TRadioButton;
    btnPriceChange: TLMDButton;
    PubChangePanel: TLMDSimplePanel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Panel4: TPanel;
    btnSalePubChange: TButton;
    btnSalePubChangeCancel: TButton;
    edtSalePubNameChange: TEdit;
    edtSalePubCodeChange: TEdit;
    LMDButton1: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
      GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure btnSelectClick(Sender: TObject);
    procedure btnSelectCancelClick(Sender: TObject);
    procedure lblBiz00000Click(Sender: TObject);
    procedure btnBizChangeClick(Sender: TObject);
    procedure grdDetailCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure grdDetailClickSort(Sender: TObject; ACol: Integer);
    procedure grdDetailGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure btnSaleBizChangeCancelClick(Sender: TObject);
    procedure edtSaleBizNameChangeEnter(Sender: TObject);
    procedure edtSaleBizNameChangeExit(Sender: TObject);
    procedure edtSaleBizNameChangeKeyPress(Sender: TObject; var Key: Char);
    procedure btnSaleBizChangeClick(Sender: TObject);
    procedure edtSaleRateChangeKeyPress(Sender: TObject; var Key: Char);
    procedure btnSaleRateChangeClick(Sender: TObject);
    procedure btnRateChangeClick(Sender: TObject);
    procedure btnSaleRateChangeCancelClick(Sender: TObject);
    procedure btnPriceChangeClick(Sender: TObject);
    procedure btnSalePriceChangeCancelClick(Sender: TObject);
    procedure edtSalePriceChangeKeyPress(Sender: TObject; var Key: Char);
    procedure btnSalePriceChangeClick(Sender: TObject);
    procedure btnSalePubChangeCancelClick(Sender: TObject);
    procedure LMDButton1Click(Sender: TObject);
    procedure edtSalePubNameChangeEnter(Sender: TObject);
    procedure edtSalePubNameChangeExit(Sender: TObject);
    procedure edtSalePubNameChangeKeyPress(Sender: TObject; var Key: Char);
    procedure btnSalePubChangeClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BM657: TBM657;
  SQLText: string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1, uPubFind1;

procedure TBM657.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 7..16] then Format.Format := '#,##0';
end;

procedure TBM657.AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
  GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0 .. 3, 5, 6, 17] then ExportCellAsString := True;
  if GridCol in [4, 7..16] then ExportCellAsString := False;
end;

procedure TBM657.btnBizChangeClick(Sender: TObject);
begin
  with BizChangePanel do begin
    if (grdDetail.Row > 0) and (grdDetail.Row < grdDetail.RowCount) then begin
      DetailPanel.Enabled := False;
      BizChangePanel.Visible := True;
      BizChangePanel.Top := 161;
      BizChangePanel.Left := 345;
      rbSelectSaledeBiz.Checked := False;
      rbSelectSaledeStockBiz.Checked := True;
      edtSaleBizNameChange.Clear;
      edtSaleBizCodeChange.Clear;
      edtSaleBizNameChange.SetFocus;
    end;
  end;
end;

procedure TBM657.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM657.btnExcelClick(Sender: TObject);
begin
  if grdDetail.Cells[0, 1] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail, AdvGridExcelIO1);
  grdDetail.SetFocus;
end;

procedure TBM657.btnFindClick(Sender: TObject);
var
  i: Integer;
  xFromDate, xToDate: string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  GridClear(grdDetail);
  try
    SQLText := 'select g.barcode, g.name as goodsname, p.name as pubname, s.bizcode, b.name as bizname, '
             + '  g.writer, g.price, s.goodscode, s.buydiv_flag, decode(s.buydiv_flag, ''1'', ''위탁'', ''현매'') as buydiv_text, '
             + '  s.buy_rate, s.dc_price, s.sale_ea '
             + 'from goods g, pub p, biz b, '
             + '  (select branchcode, goodscode, bizcode, buydiv_flag, buy_rate, dc_price, sum(ea) as sale_ea '
             + '   from (select * from salede union all select * from tsalede) '
             + '   where sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '     and salediv_flag in (''1'', ''2'') '
             + '     and branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
             + '   group by branchcode, goodscode, bizcode, buydiv_flag, buy_rate, dc_price '
             + '   ) s '
             + 'where g.goodscode = s.goodscode '
             + '  and s.bizcode = b.bizcode ';
    if chkbxBiz00000.Checked then begin
      SQLText := SQLText
             + '  and s.bizcode = ''00000'' ';
    end else begin
      SQLText := SQLText
             + '  and b.name like ''%' + edtFindBizName.Text + '%'' '
             + '  and g.book_or_not <> ''1'' '
    end;
    SQLText := SQLText
             + '  and g.pubcode = p.pubcode '
             + 'order by bizname, goodsname, pubname, g.writer, g.price, s.buydiv_flag, s.buy_rate ';
    with dm1.OraQuery8, grdDetail do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 2;
        Application.MessageBox('판매자료가 없습니다.', '확인', MB_OK);
        edtFindBizName.SetFocus;
        Exit;
      end else begin
        RowCount := RecordCount + 1;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('bizname').AsString;
          Cells[2, i] := FieldByName('barcode').AsString;
          Cells[3, i] := FieldByName('goodsname').AsString;
          Cells[4, i] := FieldByName('pubname').AsString;
          Floats[5,i] := FieldByName('dc_price').AsCurrency;
          Floats[6,i] := FieldByName('buy_rate').AsCurrency;
          Floats[7,i] := FieldByName('sale_ea').AsCurrency;
          Cells[8, i] := FieldByName('goodscode').AsString;
          Cells[9, i] := FieldByName('bizcode').AsString;
          AddCheckBox(10, i, False, False);
          Next;
        end;
        EndUpdate;
      end;
    end;
    Screen.Cursor := crDefault;
    grdDetail.Row := 1;
    grdDetail.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM657.btnPriceChangeClick(Sender: TObject);
begin
  with PriceChangePanel do begin
    if (grdDetail.Row > 0) and (grdDetail.Row < grdDetail.RowCount) then begin
      DetailPanel.Enabled := False;
      PriceChangePanel.Visible := True;
      PriceChangePanel.Top := 161;
      PriceChangePanel.Left := 345;
      rbSelectSaledePrice.Checked := False;
      rbSelectSaledeStockPrice.Checked := True;
      edtSalePriceChange.Clear;
      edtSalePriceChange.SetFocus;
    end;
  end;
end;

procedure TBM657.btnSaleBizChangeCancelClick(Sender: TObject);
begin
  BizChangePanel.Visible := False;
  DetailPanel.Enabled := True;
  btnFind.OnClick(Self);
  //--grdDetail.SetFocus;
end;

procedure TBM657.btnSaleBizChangeClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate, xGoodsKind : string;
  Allow, PriceZero : Boolean;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  dm1.OraSession1.StartTransaction;
  try
    with grdDetail do begin
      for i := 1 to RowCount-1 do begin
        GetCheckBoxState(10, i, Allow);
        if Allow then begin

          xGoodsKind := '4';
          PriceZero := False;
          SQLText := 'select * from goods where goodscode = ''' + Cells[8, i] + ''' ';
          with dm1.OraQuery6 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount = 1 then begin
              if FieldByName('Price').AsInteger = 0 then PriceZero := True;
              xGoodsKind := FieldByName('book_or_not').AsString;
            end;
          end;

          if PriceZero = True then  begin
            SQLText := 'select * from salede '
                     + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                     + '  and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
                     + '  and salediv_flag in (''1'', ''2'') '
                     + '  and bizcode = ''' + Cells[9, i] + ''' '
                     + '  and goodscode = ''' + Cells[8, i] + ''' '
                     + '  and dc_price = ' + FloatToStr(Floats[5, i]) + ' ';
            with dm1.OraQuery6 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount <> 0 then begin
                SQLText := 'update salede set bizcode = ''' + edtSaleBizCodeChange.Text + ''' '
                         + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                         + '  and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
                         + '  and salediv_flag in (''1'', ''2'') '
                         + '  and bizcode = ''' + Cells[9, i] + ''' '
                         + '  and goodscode = ''' + Cells[8, i] + ''' '
                         + '  and dc_price = ' + FloatToStr(Floats[5, i]) + ' ';
                with dm1.OraQuery10 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
              end;
            end;
          end else begin
            SQLText := 'select * from salede '
                     + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                     + '  and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
                     + '  and salediv_flag in (''1'', ''2'') '
                     + '  and bizcode = ''' + Cells[9, i] + ''' '
                     + '  and goodscode = ''' + Cells[8, i] + ''' ';
            with dm1.OraQuery6 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount <> 0 then begin
                SQLText := 'update salede set bizcode = ''' + edtSaleBizCodeChange.Text + ''' '
                         + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                         + '  and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
                         + '  and salediv_flag in (''1'', ''2'') '
                         + '  and bizcode = ''' + Cells[9, i] + ''' '
                         + '  and goodscode = ''' + Cells[8, i] + ''' ';
                with dm1.OraQuery10 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
              end;
            end;

            if rbSelectSaledeStockBiz.Checked then begin

              SQLText := 'select * from goods where goodscode = ''' + Cells[8, i] + ''' ';
              with dm1.OraQuery7 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                Open;
                if RecordCount = 1 then begin

                end;
              end;

              if xGoodsKind = '1' then begin  //--도서
                SQLText := 'select * from stock '
                         + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                         + '  and bizcode = ''' + Cells[9, i] + ''' '
                         + '  and goodscode = ''' + Cells[8, i] + ''' '
                         + '  and buy_rate = ' + Cells[6, i] + ' ';
                with dm1.OraQuery8 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  while not dm1.OraQuery8.EOF do begin
                    SQLText := 'select * from stock '
                             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                             + '  and bizcode = ''' + edtSaleBizCodeChange.Text + ''' '
                             + '  and goodscode = ''' + dm1.OraQuery8.FieldByName('goodscode').AsString + ''' '
                             + '  and buydiv_flag = ''' + dm1.OraQuery8.FieldByName('buydiv_flag').AsString + ''' '
                             + '  and buy_rate = ' + dm1.OraQuery8.FieldByName('buy_rate').AsString + ' ';
                    with dm1.OraQuery6 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      Open;
                      if RecordCount = 0 then begin
                        SQLText := 'update stock set bizcode = ''' + edtSaleBizCodeChange.Text + ''' '
                                 + 'where branchcode = ''' + dm1.OraQuery8.FieldByName('branchcode').AsString + ''' '
                                 + '  and bizcode = ''' + dm1.OraQuery8.FieldByName('bizcode').AsString + ''' '
                                 + '  and goodscode = ''' + dm1.OraQuery8.FieldByName('goodscode').AsString + ''' '
                                 + '  and buydiv_flag = ''' + dm1.OraQuery8.FieldByName('buydiv_flag').AsString + ''' '
                                 + '  and buy_rate = ' + dm1.OraQuery8.FieldByName('buy_rate').AsString + ' ';
                        with dm1.OraQuery10 do begin
                          Close;
                          SQL.Clear;
                          SQL.Text := SQLText;
                          ExecSQL;
                        end;
                      end else begin
                        SQLText := 'update stock set '
                                 + '  commit_ea = commit_ea + ' + dm1.OraQuery8.FieldByName('commit_ea').AsString + ', '
                                 + '  sellout_ea = sellout_ea + ' + dm1.OraQuery8.FieldByName('sellout_ea').AsString + ', '
                                 + '  cashbuy_ea = cashbuy_ea + ' + dm1.OraQuery8.FieldByName('cashbuy_ea').AsString + ' '
                                 + 'where branchcode = ''' + dm1.OraQuery8.FieldByName('branchcode').AsString + ''' '
                                 + '  and bizcode = ''' + edtSaleBizCodeChange.Text + ''' '
                                 + '  and goodscode = ''' + dm1.OraQuery8.FieldByName('goodscode').AsString + ''' '
                                 + '  and buydiv_flag = ''' + dm1.OraQuery8.FieldByName('buydiv_flag').AsString + ''' '
                                 + '  and buy_rate = ' + dm1.OraQuery8.FieldByName('buy_rate').AsString + ' ';
                        with dm1.OraQuery10 do begin
                          Close;
                          SQL.Clear;
                          SQL.Text := SQLText;
                          ExecSQL;
                        end;
                      end;
                    end;
                    dm1.OraQuery8.Next;
                  end;
                  SQLText := 'delete from stock '
                           + 'where branchcode = ''' + dm1.OraQuery8.FieldByName('branchcode').AsString + ''' '
                           + '  and bizcode = ''' + dm1.OraQuery8.FieldByName('bizcode').AsString + ''' '
                           + '  and goodscode = ''' + dm1.OraQuery8.FieldByName('goodscode').AsString + ''' '
                           + '  and buy_rate = ' + dm1.OraQuery8.FieldByName('buy_rate').AsString + ' ';
                  with dm1.OraQuery10 do begin
                    Close;
                    SQL.Clear;
                    SQL.Text := SQLText;
                    ExecSQL;
                  end;
                end;
              end else begin  //-도서외
                SQLText := 'select * from stock '
                         + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                         + '  and goodscode = ''' + Cells[8, i] + ''' ';
                with dm1.OraQuery6 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 0 then begin
                    SQLText := 'insert into stock (branchcode, bizcode, goodscode, buydiv_flag, buy_rate, '
                             + '  commit_ea, sellout_ea, cashbuy_ea, return_ea, deli_ea, use_check) '
                             + 'values ('
                             + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                             + ' ''' + Cells[9, i] + ''', '
                             + ' ''' + Cells[8, i] + ''', '
                             + '  ''1'', '
                             + '   ' + Cells[6, i] + ', '
                             + '  0, 0, 0, 0, 0, '
                             + '  ''0'') ';
                    with dm1.OraQuery10 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      ExecSQL;
                    end;
                  end;
                end;

                SQLText := 'select * from stock '
                         + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                         + '  and goodscode = ''' + Cells[8, i] + ''' ';
                with dm1.OraQuery6 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  Open;
                  if RecordCount = 1 then begin
                    SQLText := 'update stock set bizcode = ''' + edtSaleBizCodeChange.Text + ''' '
                             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                             + '  and goodscode = ''' + Cells[8, i] + ''' ';
                    with dm1.OraQuery10 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      ExecSQL;
                    end;
                  end else if RecordCount > 1 then begin
                    SQLText := 'delete from stock '
                             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                             + '  and bizcode <> ''' + Cells[9, i] + ''' '
                             + '  and goodscode = ''' + Cells[8, i] + ''' ';
                    with dm1.OraQuery10 do begin
                      Close;
                      SQL.Clear;
                      SQL.Text := SQLText;
                      ExecSQL;
                    end;

                    SQLText := 'update stock set bizcode = ''' + edtSaleBizCodeChange.Text + ''' '
                             + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                             + '  and bizcode = ''' + Cells[9, i] + ''' '
                             + '  and goodscode = ''' + Cells[8, i] + ''' ';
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
        end;
      end;
    end;
    dm1.OraSession1.Commit;

    Application.MessageBox('매입처를 변경하였습니다.', '확인', MB_OK);
    btnSaleBizChangeCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('매입처 변경에 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM657.btnSalePriceChangeCancelClick(Sender: TObject);
begin
  PriceChangePanel.Visible := False;
  DetailPanel.Enabled := True;
  btnFind.OnClick(Self);
end;

procedure TBM657.btnSalePriceChangeClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate: string;
  Allow : Boolean;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  dm1.OraSession1.StartTransaction;
  try
    with grdDetail do begin
      for i := 1 to RowCount-1 do begin
        GetCheckBoxState(10, i, Allow);
        if Allow then begin
          SQLText := 'select * from salede '
                   + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                   + '  and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
                   + '  and salediv_flag in (''1'', ''2'') '
                   + '  and goodscode = ''' + Cells[8, i] + ''' ';
          with dm1.OraQuery6 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount <> 0 then begin
              SQLText := 'update salede set '
                       + '  price = ' + edtSalePriceChange.Text + ', '
                       + '  dc_price = ' + edtSalePriceChange.Text + ', '
                       + '  sale_money = ea * dc_price '
                       + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                       + '  and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
                       + '  and salediv_flag in (''1'', ''2'') '
                       + '  and goodscode = ''' + Cells[8, i] + ''' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
          end;

          if rbSelectSaledeStockPrice.Checked then begin
            SQLText := 'select * from goodsrate '
                     + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                     + '  and goodscode = ''' + Cells[8, i] + ''' ';
            with dm1.OraQuery6 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount <> 0 then begin
                SQLText := 'update goodsrate '
                         + '  set wcost_or_rprice = ' + edtSalePriceChange.Text + ' '
                         + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                         + '  and goodscode = ''' + Cells[8, i] + ''' ';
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
    end;
    dm1.OraSession1.Commit;

    Application.MessageBox('판매가를 변경하였습니다.', '확인', MB_OK);
    btnSalePriceChangeCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('판매가 변경에 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM657.btnSalePubChangeCancelClick(Sender: TObject);
begin
  PubChangePanel.Visible := False;
  DetailPanel.Enabled := True;
  btnFind.OnClick(Self);
  //--grdDetail.SetFocus;
end;

procedure TBM657.btnSalePubChangeClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  dm1.OraSession1.StartTransaction;
  try
    with grdDetail do begin
      for i := 1 to RowCount-1 do begin
        GetCheckBoxState(10, i, Allow);
        if Allow then begin
          SQLText := 'select * from goods where goodscode = ''' + Cells[8, i] + ''' ';
          with dm1.OraQuery6 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount = 1 then begin
              SQLText := 'update goods set pubcode = ''' + edtSalePubCodeChange.Text + ''' '
                       + 'where goodscode = ''' + Cells[8, i] + ''' ';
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

    Application.MessageBox('제작사를 변경하였습니다.', '확인', MB_OK);
    btnSalePubChangeCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('제작사 변경에 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM657.btnSaleRateChangeCancelClick(Sender: TObject);
begin
  RateChangePanel.Visible := False;
  DetailPanel.Enabled := True;
  btnFind.OnClick(Self);
end;

procedure TBM657.btnSaleRateChangeClick(Sender: TObject);
var
  i : integer;
  xFromDate, xToDate: string;
  Allow : Boolean;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  Screen.Cursor := crSQLWait;
  dm1.OraSession1.StartTransaction;
  try
    with grdDetail do begin
      for i := 1 to RowCount-1 do begin
        GetCheckBoxState(10, i, Allow);
        if Allow then begin
          SQLText := 'select * from salede '
                   + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                   + '  and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
                   + '  and salediv_flag in (''1'', ''2'') '
                   + '  and goodscode = ''' + Cells[8, i] + ''' ';
          with dm1.OraQuery6 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount <> 0 then begin
              SQLText := 'update salede set buy_rate = ' + edtSaleRateChange.Text + ' '
                       + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                       + '  and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
                       + '  and salediv_flag in (''1'', ''2'') '
                       + '  and goodscode = ''' + Cells[8, i] + ''' ';
              with dm1.OraQuery10 do begin
                Close;
                SQL.Clear;
                SQL.Text := SQLText;
                ExecSQL;
              end;
            end;
          end;

          if rbSelectSaledeStockRate.Checked then begin
            SQLText := 'select * from stock '
                     + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                     + '  and bizcode = ''' + Cells[9, i] + ''' '
                     + '  and goodscode = ''' + Cells[8, i] + ''' '
                     + '  and buydiv_flag = ''1'' '
                     + '  and buy_rate = ' + Cells[6, i] + ' ';
            with dm1.OraQuery6 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 0 then begin
                SQLText := 'insert into stock (branchcode, bizcode, goodscode, buydiv_flag, buy_rate, '
                         + '  commit_ea, sellout_ea, cashbuy_ea, return_ea, deli_ea, use_check) '
                         + 'values ('
                         + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
                         + ' ''' + Cells[9, i] + ''', '
                         + ' ''' + Cells[8, i] + ''', '
                         + '  ''1'', '
                         + '   ' + Cells[6, i] + ', '
                         + '  0, 0, 0, 0, 0, '
                         + '  ''0'') ';
                with dm1.OraQuery10 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
              end;
            end;

            SQLText := 'select * from stock '
                     + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                     //--+ '  and bizcode = ''' + Cells[9, i] + ''' '
                     + '  and goodscode = ''' + Cells[8, i] + ''' ';
            with dm1.OraQuery6 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 1 then begin
                SQLText := 'update stock set buy_rate = ' + edtSaleRateChange.Text + ' '
                         + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                         //--+ '  and bizcode = ''' + Cells[9, i] + ''' '
                         + '  and goodscode = ''' + Cells[8, i] + ''' ';
                with dm1.OraQuery10 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;
              end else if RecordCount > 1 then begin
                SQLText := 'delete from stock '
                         + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                         + '  and bizcode = ''' + Cells[9, i] + ''' '
                         + '  and goodscode = ''' + Cells[8, i] + ''' '
                         + '  and buy_rate <> ' + Cells[6, i] + ' ';
                with dm1.OraQuery10 do begin
                  Close;
                  SQL.Clear;
                  SQL.Text := SQLText;
                  ExecSQL;
                end;

                SQLText := 'update stock set buy_rate = ' + edtSaleRateChange.Text + ' '
                         + 'where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                         + '  and bizcode = ''' + Cells[9, i] + ''' '
                         + '  and goodscode = ''' + Cells[8, i] + ''' ';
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
    end;
    dm1.OraSession1.Commit;

    Application.MessageBox('매입율을 변경하였습니다.', '확인', MB_OK);
    btnSaleRateChangeCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('매입율 변경에 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM657.btnSelectCancelClick(Sender: TObject);
var
  i : integer;
begin
  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-1 do begin
      if RowSelect[i] then SetCheckBoxState(10, i, False);
    end;
    EndUpdate;
  end;
end;

procedure TBM657.btnSelectClick(Sender: TObject);
var
  i : integer;
begin
  with grdDetail do begin
    BeginUpdate;
    for i := 1 to RowCount-1 do begin
      if RowSelect[i] then SetCheckBoxState(10, i, True);
    end;
    EndUpdate;
  end;
end;

procedure TBM657.edtSaleRateChangeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM657.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM657.edtSaleBizNameChangeEnter(Sender: TObject);
begin
  edtSaleBizNameChange.Clear;
  edtSaleBizCodeChange.Clear;
end;

procedure TBM657.edtSaleBizNameChangeExit(Sender: TObject);
begin
  if (not edtSaleBizNameChange.Modified) or (edtSaleBizNameChange.Text = '') then Exit;

  SQLText := 'select * from biz where name = ''' + Trim(edtSaleBizNameChange.Text) + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtSaleBizNameChange.Text := FieldByName('name').AsString;
      edtSaleBizNameChange.Modified := False;
      edtSaleBizCodeChange.Text := FieldByName('bizcode').AsString;
    end else begin
      BizFind1 := TBizFind1.Create(Self);
      try
        BizFind1.txtSelectName := edtSaleBizNameChange.Text;
        BizFind1.ShowModal;
      finally
        if BizFind1.ModalResult = mrOk then begin
          edtSaleBizNameChange.Text := BizFind1.txtSelectName;
          edtSaleBizCodeChange.Text := BizFind1.txtSelectCode;
        end else begin
          edtSaleBizNameChange.Clear;
          edtSaleBizCodeChange.Clear;
        end;
        BizFind1.Free;
      end;
      if edtSaleBizCodeChange.Text = '' then edtSaleBizNameChange.SetFocus;
    end;
  end;
end;

procedure TBM657.edtSaleBizNameChangeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM657.edtSalePriceChangeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM657.edtSalePubNameChangeEnter(Sender: TObject);
begin
  edtSalePubNameChange.Clear;
  edtSalePubCodeChange.Clear;
end;

procedure TBM657.edtSalePubNameChangeExit(Sender: TObject);
begin
  if (not edtSalePubNameChange.Modified) or (edtSalePubNameChange.Text = '') then Exit;

  SQLText := 'select * from pub where name = ''' + Trim(edtSalePubNameChange.Text) + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtSalePubNameChange.Text := FieldByName('name').AsString;
      edtSalePubNameChange.Modified := False;
      edtSalePubCodeChange.Text := FieldByName('pubcode').AsString;
    end else begin
      PubFind1 := TPubFind1.Create(Self);
      try
        PubFind1.txtSelectName := edtSalePubNameChange.Text;
        PubFind1.ShowModal;
      finally
        if PubFind1.ModalResult = mrOk then begin
          edtSalePubNameChange.Text := PubFind1.txtSelectName;
          edtSalePubCodeChange.Text := PubFind1.txtSelectCode;
        end else begin
          edtSalePubNameChange.Clear;
          edtSalePubCodeChange.Clear;
        end;
        PubFind1.Free;
      end;
      if edtSalePubCodeChange.Text = '' then edtSalePubNameChange.SetFocus;
    end;
  end;
end;

procedure TBM657.edtSalePubNameChangeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM657.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM657.FormCreate(Sender: TObject);
var
  i, nIndex: Integer;
begin
  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = MainForm.UserBranchCode then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;

  with grdDetail do begin
    AddCheckBoxColumn(10);
    AddCheckBox(10, 0, False, False);
    MouseActions.CheckAllCheck := True;
  end;
end;

procedure TBM657.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5: btnFindClick(Self);
  end;
end;

procedure TBM657.FormShow(Sender: TObject);
begin
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();
  dtpFromDate.SetFocus;
end;

procedure TBM657.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 10 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM657.grdDetailCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..9] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM657.grdDetailClickSort(Sender: TObject; ACol: Integer);
begin
  with grdDetail do begin
    SortSettings.Column := ACol;
    QSort;
    AutoNumberCol(0);
  end;
end;

procedure TBM657.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 6, 8..10]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 7]) then HAlign := taRightJustify;
end;

procedure TBM657.grdDetailGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    1..4, 8, 9 : AStyle := ssAlphabetic;
    5, 6, 7 : AStyle := ssFinancial;
  end;
end;

procedure TBM657.lblBiz00000Click(Sender: TObject);
begin
  chkbxBiz00000.Checked := not chkbxBiz00000.Checked;
end;

procedure TBM657.LMDButton1Click(Sender: TObject);
begin
  with PubChangePanel do begin
    if (grdDetail.Row > 0) and (grdDetail.Row < grdDetail.RowCount) then begin
      DetailPanel.Enabled := False;
      PubChangePanel.Visible := True;
      PubChangePanel.Top := 161;
      PubChangePanel.Left := 345;
      edtSalePubNameChange.Clear;
      edtSalePubCodeChange.Clear;
      edtSalePubNameChange.SetFocus;
    end;
  end;
end;

procedure TBM657.btnRateChangeClick(Sender: TObject);
begin
  with RateChangePanel do begin
    if (grdDetail.Row > 0) and (grdDetail.Row < grdDetail.RowCount) then begin
      DetailPanel.Enabled := False;
      RateChangePanel.Visible := True;
      RateChangePanel.Top := 161;
      RateChangePanel.Left := 345;
      rbSelectSaledeRate.Checked := False;
      rbSelectSaledeStockRate.Checked := True;
      edtSaleRateChange.Clear;
      edtSaleRateChange.SetFocus;
    end;
  end;
end;

end.
