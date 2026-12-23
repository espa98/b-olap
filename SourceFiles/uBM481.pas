unit uBM481;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids,
  AdvObj, BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, tmsAdvGridExcel, frxClass,
  LMDButtonControl, LMDCustomCheckBox, LMDCheckBox, CurrEdit, REST.Types,
  Data.Bind.EngExt, Vcl.Bind.DBEngExt, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Data.Bind.Components, REST.Response.Adapter, REST.Client,
  Data.Bind.ObjectScope;

type
  TBM481 = class(TForm)
    TopPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    BottomPanel: TPanel;
    btnClose: TLMDButton;
    Label1: TLabel;
    btnBuySave: TLMDButton;
    DetailPanel: TLMDSimplePanel;
    Label44: TLabel;
    grdDetail: TAdvStringGrid;
    Label8: TLabel;
    AdvGridExcelIO1: TAdvGridExcelIO;
    SaveDialog1: TSaveDialog;
    btnExcel: TLMDButton;
    cmbbxBranch: TComboBox;
    Label3: TLabel;
    OpenDialog1: TOpenDialog;
    btnExcelFileOpen1: TLMDButton;
    btnReturnSave: TLMDButton;
    btnSaleSave: TLMDButton;
    btnNewGoodsSave: TLMDButton;
    btnExcelFileSave: TLMDButton;
    btnSave: TLMDButton;
    btnExcelFileSave2: TLMDButton;
    btnSaleSaveReturn: TLMDButton;
    CurrencyEdit1: TCurrencyEdit;
    CurrencyEdit2: TCurrencyEdit;
    Label2: TLabel;
    Label4: TLabel;
    cmbbxKind: TComboBox;
    lblFileName: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnBuySaveClick(Sender: TObject);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
      GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure btnExcelFileOpen1Click(Sender: TObject);
    procedure cmbbxBranchChange(Sender: TObject);
    procedure btnExcelFileSaveClick(Sender: TObject);
    procedure btnNewGoodsSaveClick(Sender: TObject);
    procedure btnReturnSaveClick(Sender: TObject);
    procedure btnSaleSaveClick(Sender: TObject);
    procedure btnExcelFileSave2Click(Sender: TObject);
    procedure btnSaleSaveReturnClick(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
    procedure cmbbxKindChange(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
  private
    { Private declarations }
    xBranchCode : string;
  public
    { Public declarations }
  end;

var
  BM481: TBM481;
  SQLText: string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind3, uBizFind1, uPubFind1;

procedure TBM481.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [4, 7..16] then Format.Format := '#,##0';
end;

procedure TBM481.AdvGridExcelIO1ExportColumnFormat(Sender: TObject;
  GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0 .. 3, 5, 6, 17] then ExportCellAsString := True;
  if GridCol in [4, 7 .. 16] then ExportCellAsString := False;
end;

procedure TBM481.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM481.btnExcelClick(Sender: TObject);
begin
  if grdDetail.Cells[0, 2] = '' then begin
    ShowMessage('검색된 자료가 없습니다!!');
    Exit;
  end;

  ExcelExport1(grdDetail, AdvGridExcelIO1);
  grdDetail.SetFocus;
end;

procedure TBM481.btnExcelFileOpen1Click(Sender: TObject);
var
  i : integer;
begin
  if cmbbxKind.ItemIndex = 0 then Exit;

  if OpenDialog1.Execute then grdDetail.LoadFromXLS(OpenDialog1.FileName);

  lblFileName.Caption := '파일명 : ' + OpenDialog1.FileName;

  for i := grdDetail.RowCount-1 downto 1  do begin
    if grdDetail.Cells[0, i] = '' then grdDetail.RemoveRows(i, 1);
  end;
  grdDetail.AutoSize := True;

  if (cmbbxKind.ItemIndex = 1) or (cmbbxKind.ItemIndex = 3) then begin
    CurrencyEdit1.Value := grdDetail.ColumnSum(2, 1, grdDetail.RowCount-1);
    CurrencyEdit2.Value := grdDetail.ColumnSum(7, 1, grdDetail.RowCount-1);
  end else begin
    CurrencyEdit1.Value := grdDetail.ColumnSum(2, 1, grdDetail.RowCount-1);
    CurrencyEdit2.Value := grdDetail.ColumnSum(8, 1, grdDetail.RowCount-1);
  end;
end;

procedure TBM481.btnExcelFileSave2Click(Sender: TObject);
var
  i, nIndex : integer;
begin
  if grdDetail.Cells[1, 1] = '' then begin
    Application.MessageBox('등록할 자료가 없습니다.', '확인', MB_OK);
    cmbbxBranch.SetFocus;
    Exit;
  end;

  nIndex := 0;
  Screen.Cursor := crSQLWait;

  dm1.OraSession1.StartTransaction;
  try
    with grdDetail do begin

      SQLText := 'delete from smartlist3 ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      for i := 1 to RowCount-1 do begin

        Row := i;
        SetFocus;

        Inc(nIndex);

        SQLText := 'insert into smartlist3 (book_cnt, buy_date, barcode, quty, goodsname, '
                 + '  goodsprice, buy_rate, sale_rate, sale_cost, sale_money) '
                 + ' values('
                 + '   ' + IntToStr(nIndex) + ', '
                 + ' ''' + Cells[0, i] + ''', '
                 + ' ''' + Cells[1, i] + ''', '
                 + '   ' + FloatToStr(Floats[2, i]) + ', '
                 + ' ''' + StringReplace(Cells[3, i],'''','''''',[rfReplaceAll]) + ''', '
                 + '   ' + FloatToStr(Floats[4, i]) + ', '
                 + '   ' + FloatToStr(Floats[5, i]) + ', '
                 + '   ' + FloatToStr(Floats[6, i]) + ', '
                 + '   ' + FloatToStr(Floats[7, i]) + ', '
                 + '   ' + FloatToStr(Floats[8, i]) + ') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

      end;
    end;
    dm1.OraSession1.Commit;
    //--Application.MessageBox('자료가 정상적으로 저장되었습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    //--showmessage(SQLText);
    //--Application.MessageBox('자료 등록이 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM481.btnExcelFileSaveClick(Sender: TObject);
var
  i, nIndex : integer;
  xRegDate : string;
begin
  if grdDetail.Cells[1, 1] = '' then begin
    Application.MessageBox('등록할 자료가 없습니다.', '확인', MB_OK);
    cmbbxBranch.SetFocus;
    Exit;
  end;

  nIndex := 0;
  Screen.Cursor := crSQLWait;

  dm1.OraSession1.StartTransaction;
  try
    with grdDetail do begin

      SQLText := 'delete from smartlist2 ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      for i := 1 to RowCount-1 do begin

        Row := i;
        SetFocus;

        Inc(nIndex);

        xRegDate := StringReplace(Cells[0, i],'/','',[rfReplaceAll]);
        xRegDate := StringReplace(xRegDate,'-','',[rfReplaceAll]);

        SQLText := 'insert into smartlist2 (book_cnt, buy_date, barcode, quty, goodsname, '
                 + '  goodsprice, buy_rate, buy_cost, buy_money) '
                 + ' values('
                 + '   ' + IntToStr(nIndex) + ', '
                 + ' ''' + Cells[0, i] + ''', '
                 + ' ''' + Cells[1, i] + ''', '
                 + '   ' + FloatToStr(Floats[2, i]) + ', '
                 + ' ''' + StringReplace(Cells[3, i],'''','''''',[rfReplaceAll]) + ''', '
                 + '   ' + FloatToStr(Floats[4, i]) + ', '
                 + '   ' + FloatToStr(Floats[5, i]) + ', '
                 + '   ' + FloatToStr(Floats[6, i]) + ', '
                 + '   ' + FloatToStr(Floats[7, i]) + ') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

      end;
    end;
    dm1.OraSession1.Commit;
    //--Application.MessageBox('자료가 정상적으로 저장되었습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    //--showmessage(SQLText);
    //--Application.MessageBox('자료 등록이 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM481.btnBuySaveClick(Sender: TObject);
var
  i, nIndex : integer;
  xBranchCode, xRegDate, xBuyNo, xBizCode, xChitNo, xBuyDiv_Flag, xGoodsCode : string;
  commit_tea, commit_tmoney, commit_ttax : Extended;
  sellout_tea, sellout_tmoney, sellout_ttax : Extended;
  cashbuy_tea, cashbuy_tmoney, cashbuy_ttax : Extended;
begin
  if grdDetail.Cells[1, 1] = '' then begin
    Application.MessageBox('등록할 매입내역이 없습니다.', '확인', MB_OK);
    cmbbxBranch.SetFocus;
    Exit;
  end;

  btnExcelFileSave.OnClick(Self);

  btnNewGoodsSave.OnClick(Self);

  xBranchcode := '290';
  xRegDate := '';
  xBizCode := '07339';
  nIndex := 0;

  dm1.OraSession1.StartTransaction;
  try
    Screen.Cursor := crSQLWait;
    SQLText := 'select buy_date, sum(quty) as quty, sum(buy_money) as buy_money '
             + 'from smartlist2 '
             + 'group by buy_date '
             + 'order by buy_date ';
    with dm1.OraQuery5 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      First;
      while not EOF do begin

        xRegDate := StringReplace(FieldByName('buy_date').AsString,'-','',[rfReplaceAll]);
        xChitNo := Copy(xRegDate,3,6) + '-' + '001';

        SQLText := 'select max(buy_no) as max_no '
                 + 'from buy '
                 + 'where branchcode = ''' + xBranchCode + ''' '
                 + '  and buy_no like ''' + xRegDate + '%''';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        if (dm1.OraQuery8.RecordCount = 0) or
           (dm1.OraQuery8.FieldByName('max_no').AsString = '') then begin
          xBuyNo := xRegDate + '0001';
        end else begin
          xBuyNo := xRegDate + Format('%4.4d', [StrToInt(Copy(dm1.OraQuery8.FieldByName('max_no').AsString, 9, 4))+1]);
        end;

        commit_tea := FieldByName('quty').AsCurrency;
        commit_tmoney := FieldByName('buy_money').AsCurrency;
        commit_ttax := 0;
        sellout_tea := 0; sellout_tmoney := 0; sellout_ttax := 0;
        cashbuy_tea := 0; cashbuy_tmoney := 0; cashbuy_ttax := 0;

        //--Buy Insert
        SQLText := 'insert into buy (branchcode, buy_no, reg_date, chit_date, '
                 + '  bizcode, commit_tea, commit_tmoney, commit_ttax, sellout_tea, '
                 + '  sellout_tmoney, sellout_ttax, cashbuy_tea, cashbuy_tmoney, '
                 + '  cashbuy_ttax, call_person, call_memo, emp_no) '
                 + ' values ('
                 + ' ''' + xBranchCode + ''', '
                 + ' ''' + xBuyNo + ''', '
                 + ' ''' + xRegDate + ''', '
                 + ' ''' + xChitNo + ''', '
                 + ' ''' + xBizCode + ''', '
                 + '   ' + FloatToStr(commit_tea) + ', '
                 + '   ' + FloatToStr(commit_tmoney) + ', '
                 + '   ' + FloatToStr(commit_ttax) + ', '
                 + '   ' + FloatToStr(sellout_tea) + ', '
                 + '   ' + FloatToStr(sellout_tmoney) + ', '
                 + '   ' + FloatToStr(sellout_ttax) + ', '
                 + '   ' + FloatToStr(cashbuy_tea) + ', '
                 + '   ' + FloatToStr(cashbuy_tmoney) + ', '
                 + '   ' + FloatToStr(cashbuy_ttax) + ', '
                 + ' ''booxen'', '
                 + ' ''북센매입등록'', '
                 + ' ''' + MainForm.UserCode + ''')';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--BuyDe Insert
        SQLText := 'select buy_date, barcode, goodsprice as goods_price, buy_rate, buy_cost, '
                 + '  quty as buy_ea, buy_money, ''1'' as buydiv_flag, 0 as buy_tax '
                 + 'from smartlist2 '
                 + 'where buy_date = ''' + FieldByName('buy_date').AsString + ''' ';
        with dm1.OraQuery7 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          First;
          nIndex := 0;
          while not EOF do begin
            Inc(nIndex);
            SQLText := 'select * from goods '
                     + 'where barcode = ''' + FieldByName('barcode').AsString + ''' '
                     + '  and price = ' + FieldByName('goods_price').AsString + ' ';
            with dm1.OraQuery8 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 0 then begin
                xGoodsCode := dm1.OraQuery7.FieldByName('barcode').AsString;
              end else begin
                First;
                xGoodsCode := Fieldbyname('goodscode').AsString;
              end;
            end;

            SQLText := 'insert into buyde (branchcode, buy_no, goods_index, goodscode, goods_price, '
                     + '  buy_rate, buy_cost, buy_ea, buy_money, buydiv_flag, buy_tax) '
                     + ' values('
                     + ' ''' + xBranchCode + ''', '
                     + ' ''' + xBuyNo + ''', '
                     + '   ' + IntToStr(nIndex) + ', '
                     + ' ''' + xGoodsCode + ''', '
                     + '   ' + FieldByName('goods_price').AsString + ', '
                     + '   ' + FieldByName('buy_rate').AsString + ', '
                     + '   ' + FieldByName('buy_cost').AsString + ', '
                     + '   ' + FieldByName('buy_ea').AsString + ', '
                     + '   ' + FieldByName('buy_money').AsString + ', '
                     + ' ''' + FieldByName('buydiv_flag').AsString + ''', '
                     + '   ' + FieldByName('buy_tax').AsString + ')';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;

            Next;
          end;
        end;

        Next;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('매입이 정상적으로 저장되었습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    showmessage(sqltext);
    Application.MessageBox('매입 등록이 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM481.btnNewGoodsSaveClick(Sender: TObject);
var
  i : integer;
  xBarCode : string;
  xBranchCode, xGoodsCode, xGoodsName, xPubName, xPrice : WideString;
  xPubCode, xWriter, xTranslator, xPubDate : WideString;
  xClientSecret , xClientId : string;
begin
  Screen.Cursor := crSQLWait;

  for i := 1 to grdDetail.RowCount-1 do begin

    grdDetail.Row := i;
    grdDetail.SetFocus;

    xBarCode := grdDetail.Cells[1, i];
    xGoodsName := grdDetail.Cells[3, i];
    xPrice := grdDetail.Cells[4, i];

    SQLText := 'select * from goods '
             + 'where barcode = ''' + xBarCode + ''' '
             + '  and price = ' + xPrice + ' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount > 0 then Continue;
    end;

    xBranchCode := '290';
    xGoodsName := grdDetail.Cells[3, i];
    xPubName := '종로서적(주)';
    xWriter := '편집부';
    xTranslator := '';
    xPubDate := FormatDateTime('yyyymmdd', Now());

    //--PubCode
    SQLText := 'select * from pub where name = ''' + xPubName + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        SQLText := 'select max(pubcode) as maxcode from pub';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if (RecordCount = 0) or (FieldByname('MaxCode').AsString = '') then begin
            xPubCode := '00001';
          end else begin
            xPubCode := Format('%5.5d', [StrToInt(FieldByname('MaxCode').AsString) + 1]);
          end;
        end;

        dm1.OraSession1.StartTransaction;
        try
          SQLText := 'insert into pub (PubCode, Name, Ceo, Biz_No, Post, Category, Item, '
                   + '  Reg_Date, HomePage, Fax, Mod_Date, Emp_No, Addr, Tel1) '
                   + 'values ('
                   + ' ''' + xPubCode + ''', '
                   + ' ''' + xPubName + ''', '
                   + ' '''', '
                   + ' '''', '
                   + ' '''', '
                   + ' '''', '
                   + ' '''', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                   + ' ''booxen'', '
                   + ' '''', '
                   + ' '''', '
                   + ' ''' + MainForm.UserCode + ''', '
                   + ' '''', '
                   + ' '''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;

          //--Pub_Dup
          //--Main_Biz
          SQLText := 'insert into main_biz (BranchCode, PubCode, BizCode, Reg_Date, Mod_Date, Emp_No) '
                   + 'values ('
                   + ' ''' + xBranchCode + ''', '
                   + ' ''' + xPubCode + ''', '
                   + ' ''07339'', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                   + ' '''', '
                   + ' ''' + MainForm.UserCode + ''') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
          dm1.OraSession1.Commit;
        except
          dm1.OraSession1.Rollback;
          showmessage(SQLText);
        end;
      end else begin
        xPubCode := FieldByname('PubCode').AsString;
      end;
    end;

    //--New Goods Create
    xGoodsCode := '1';
    SQLText := 'select max(goodscode) from goods where goodscode like ''' + xGoodsCode + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
    end;
    if (dm1.oraQuery8.RecordCount <= 0) or (dm1.OraQuery8.FieldByName('max(goodscode)').asString = '') then begin
      xGoodsCode := xGoodsCode + '000000000001';
    end else begin
      xGoodsCode := FloatToStr(dm1.OraQuery8.FieldByName('max(goodscode)').AsFloat + 1);
    end;

    //--showmessage(xGoodsCode);

    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'insert into goods (goodscode, barcode, slip_flag, pubcode, name, cate1_code, cate2_code, '
               + ' oncate1_code, oncate2_code, obj_code, writer, translator, price, edition, pub_date, '
               + ' soldout_flag, book_or_not, use_flag, reg_date, emp_no, event_rate, goods_point, '
               + '  goods_size, page_no, tax_kind, booxen_flag) '
               + ' values('
               + ' ''' + xGoodsCode + ''', '
               + ' ''' + xBarCode + ''', '
               + ' ''0'', '
               + ' ''' + xPubCode + ''', '
               + ' ''' + StringReplace(Trim(xGoodsName),'''','''''',[rfReplaceAll]) + ''', '
               + ' ''00'', '
               + ' ''00'', '
               + ' ''99'', '
               + ' ''99'', '
               + ' 0, '
               + ' ''' + StringReplace(Trim(xWriter),'''','''''',[rfReplaceAll]) + ''', '
               + ' ''' + StringReplace(Trim(xTranslator),'''','''''',[rfReplaceAll]) + ''', '
               + ' '   + xPrice + ', '
               + ' ''booxen'', '
               + ' ''' + xPubDate + ''', '
               + ' ''0'', '
               + ' ''1'', '
               + ' ''Y'', '
               + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
               + ' ''' + MainForm.UserCode + ''', '
               + ' 0, '
               + ' 0, '
               + ' 0, '
               + ' 0, '
               + ' ''0'', '
               + ' ''Y'') ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      //--GoodsRate
      SQLText := 'select * from goodsrate '
               + 'where goodscode = ''' + xGoodsCode + ''' '
               + '  and branchcode = ''' + xBranchCode + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          SQLText := 'insert into goodsrate (goodscode, branchcode, wcost_or_rprice, '
                   + ' reg_date, emp_no, event_price) '
                   + ' values('
                   + ' ''' + xGoodsCode + ''', '
                   + ' ''' + xBranchCode + ''', '
                   + ' 0, '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                   + ' ''' + MainForm.UserCode + ''', '
                   + ' 0)';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;

      //--stockmanage table
      SQLText := 'select * from stockmanage '
               + 'where goodscode = ''' + xGoodsCode + ''' '
               + '  and branchcode = ''' + xBranchCode + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          SQLText := 'insert into stockmanage (branchcode, goodscode, last_buyrate, '
                   + '  displaycode2, displaycode1) '
                   + ' values('
                   + ' ''' + xBranchCode + ''', '
                   + ' ''' + xGoodsCode + ''', '
                   + ' 0, '
                   + ' 1, '
                   + ' 1) ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;
      dm1.OraSession1.Commit;
    except
      dm1.OraSession1.Rollback;
      showmessage(SQLText);
    end;
  end;
  Screen.Cursor := crDefault;
  //--Application.MessageBox('상품정보가 등록되었습니다.', '확인', MB_OK);
end;

procedure TBM481.btnReturnSaveClick(Sender: TObject);
var
  i, nIndex : integer;
  xBranchCode, xRegDate, xReturnNo, xBizCode, xBuyDiv_Flag, xGoodsCode : string;
  commit_tea, commit_tmoney, commit_ttax : Extended;
  sellout_tea, sellout_tmoney, sellout_ttax : Extended;
  cashbuy_tea, cashbuy_tmoney, cashbuy_ttax : Extended;
begin
  if grdDetail.Cells[1, 1] = '' then begin
    Application.MessageBox('등록할 반품내역이 없습니다.', '확인', MB_OK);
    cmbbxBranch.SetFocus;
    Exit;
  end;

  btnExcelFileSave.OnClick(Self);

  btnNewGoodsSave.OnClick(Self);

  xBranchcode := '290';
  xRegDate := '';
  xBizCode := '07339';
  nIndex := 0;

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'select buy_date, sum(quty) as quty, sum(buy_money) as buy_money '
             + 'from smartlist2 '
             + 'group by buy_date '
             + 'order by buy_date ';
    with dm1.OraQuery5 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      First;
      while not EOF do begin

        xRegDate := StringReplace(FieldByName('buy_date').AsString,'-','',[rfReplaceAll]);

        SQLText := 'select max(return_no) as max_no '
                 + 'from return '
                 + 'where branchcode = ''' + xBranchCode + ''' '
                 + '  and return_no like ''' + xRegDate + '%''';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        if (dm1.OraQuery8.RecordCount = 0) or
           (dm1.OraQuery8.FieldByName('max_no').AsString = '') then begin
          xReturnNo := xRegDate + '0001';
        end else begin
          xReturnNo := xRegDate + Format('%4.4d', [StrToInt(Copy(dm1.OraQuery8.FieldByName('max_no').AsString, 9, 4))+1]);
        end;

        commit_tea := FieldByName('quty').AsCurrency;
        commit_tmoney := FieldByName('buy_money').AsCurrency;
        commit_ttax := 0;
        sellout_tea := 0; sellout_tmoney := 0; sellout_ttax := 0;
        cashbuy_tea := 0; cashbuy_tmoney := 0; cashbuy_ttax := 0;

        //--Return Insert
        SQLText := 'insert into return (branchcode, return_no, reg_date, bizcode, return_flag, '
                 + '  commit_ea, commit_tmoney, commit_ttax, sellout_ea, sellout_tmoney, sellout_ttax, '
                 + '  cashbuy_ea, cashbuy_tmoney, cashbuy_ttax, decision_date, decision_flag, emp_no, '
                 + '  print_flag, return_no_ref, memo) '
                 + ' values ('
                 + ' ''' + xBranchCode + ''', '
                 + ' ''' + xReturnNo + ''', '
                 + ' ''' + xRegDate + ''', '
                 + ' ''' + xBizCode + ''', '
                 + ' ''1'', '
                 + '   ' + FloatToStr(commit_tea) + ', '
                 + '   ' + FloatToStr(commit_tmoney) + ', '
                 + '   ' + FloatToStr(commit_ttax) + ', '
                 + '   ' + FloatToStr(sellout_tea) + ', '
                 + '   ' + FloatToStr(sellout_tmoney) + ', '
                 + '   ' + FloatToStr(sellout_ttax) + ', '
                 + '   ' + FloatToStr(cashbuy_tea) + ', '
                 + '   ' + FloatToStr(cashbuy_tmoney) + ', '
                 + '   ' + FloatToStr(cashbuy_ttax) + ', '
                 + ' '''', '
                 + ' ''0'', '
                 + ' ''' + MainForm.UserCode + ''','
                 + ' ''0'', '
                 + ' '''', '
                 + ' ''Booxen'') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--ReturnDe Insert
        SQLText := 'select buy_date, barcode, goodsprice as goods_price, buy_rate, buy_cost, '
                 + '  quty as buy_ea, buy_money, ''1'' as buydiv_flag, 0 as buy_tax '
                 + 'from smartlist2 '
                 + 'where buy_date = ''' + FieldByName('buy_date').AsString + ''' ';
        with dm1.OraQuery7 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          First;
          nIndex := 0;
          while not EOF do begin
            Inc(nIndex);
            xBuyDiv_Flag := '1';
            SQLText := 'select * from goods '
                     + 'where barcode = ''' + FieldByName('barcode').AsString + ''' '
                     + '  and price = ' + FieldByName('goods_price').AsString + ' ';
            with dm1.OraQuery8 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
              if RecordCount = 0 then begin
                xGoodsCode := dm1.OraQuery7.FieldByName('barcode').AsString;
              end else begin
                First;
                xGoodsCode := Fieldbyname('goodscode').AsString;
              end;
            end;

            SQLText := 'insert into returnde (branchcode, return_no, goods_index, goodscode, buydiv_flag, '
                     + '  buy_rate, price, return_cost, return_ea, return_price, emp_no, mod_date, bizcode) '
                     + ' values('
                     + ' ''' + xBranchCode + ''', '
                     + ' ''' + xReturnNo + ''', '
                     + '   ' + IntToStr(nIndex) + ', '
                     + ' ''' + xGoodsCode + ''', '
                     + ' ''' + xBuyDiv_Flag + ''', '
                     + '   ' + FieldByName('buy_rate').AsString + ', '
                     + '   ' + FieldByName('goods_price').AsString + ', '
                     + '   ' + FieldByName('buy_cost').AsString + ', '
                     + '   ' + FieldByName('buy_ea').AsString + ', '
                     + '   ' + FieldByName('buy_money').AsString + ', '
                     + ' ''' + MainForm.UserCode + ''','
                     + ' '''','
                     + ' ''' + xBizCode + ''') ';
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;

            Next;
          end;
        end;

        Next;
      end;
    end;
    dm1.OraSession1.Commit;

    //--Confirm
    dm1.OraSession1.StartTransaction;
    try
      SQLText := 'update return set '
               + '  decision_flag = ''1'', '
               + '  decision_date = ''' + xRegDate + ''', '
               + '  emp_no = ''' + MainForm.UserCode + ''' '
               + 'where branchcode = ''' + xBranchCode + ''' '
               + '  and decision_flag = ''0'' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
      dm1.OraSession1.Commit;
    except
      dm1.OraSession1.Rollback;
      //==Application.MessageBox('반품서 확정이 실패하였습니다',ddcaution,mb_ok);
    end;
    //--
    Application.MessageBox('반품이 정상적으로 저장되었습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    //--showmessage(sqltext);
    Application.MessageBox('반품 등록이 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM481.btnSaleSaveClick(Sender: TObject);
var
  i, nIndex : integer;
  xBranchCode, xPosNo, xRegDate, xSaleTime, xSaleCode, xBizCode, xBuyDiv_Flag, xGoodsCode : string;
  xSaleMoney, xReceiveMoney, xDcMoney, xCardMoney :Currency;
begin
  if grdDetail.Cells[1, 1] = '' then begin
    Application.MessageBox('등록할 판매내역이 없습니다.', '확인', MB_OK);
    cmbbxBranch.SetFocus;
    Exit;
  end;

  //--btnExcelFileSave2.OnClick(Self);

  btnNewGoodsSave.OnClick(Self);

  xBranchcode := '290';
  xPosNo := '29011';
  xRegDate := '';
  xSaleTime := '100101';
  xBizCode := '07339';
  nIndex := 0;

  dm1.OraSession1.StartTransaction;
  try
    Screen.Cursor := crSQLWait;
    with grdDetail do begin

      for i := 1 to RowCount-1 do begin

        Row := i;
        SetFocus;

        if xRegDate = '' then begin  //--init value
          xRegDate := StringReplace(Cells[0,i],'-','',[rfReplaceAll]);

          //--saleCode create
          SQLText := 'select max(salecode) as max_no from sale '
                 + 'where branchcode = ''' + xBranchCode + ''' '
                 + '  and pos_no = ''' + xPosNo + ''''
                 + '  and salecode like ''' + xRegDate + '%''';
          with dm1.OraQuery8 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
          end;
          if (dm1.OraQuery8.RecordCount = 0) or
             (dm1.OraQuery8.FieldByName('max_no').AsString = '') then begin
            xSaleCode := xRegDate + '0001';
          end else begin
            xSaleCode := xRegDate + Format('%4.4d', [StrToInt(Copy(dm1.OraQuery8.FieldByName('max_no').AsString, 9, 4))+1]);
          end;

          nIndex := 0;
          xSaleMoney := 0;  xReceiveMoney := 0;  xDcMoney := 0;  xCardMoney := 0;
        end;

        if xRegDate <> StringReplace(Cells[0,i],'-','',[rfReplaceAll]) then begin  //--RegDate change register

          //--Sale Insert
          SQLText := 'insert into sale (branchcode, pos_no, salecode, sale_date, sale_time, '
                   + '  sale_money, receive_money, card_money, emp_no, mem_no, cancel_flag, '
                   + '  card_no, dc_money) '
                   + ' values ('
                   + ' ''' + xBranchCode + ''', '
                   + ' ''' + xPosNo + ''', '
                   + ' ''' + xSaleCode + ''', '
                   + ' ''' + xRegDate + ''', '
                   + ' ''' + xSaleTime + ''', '
                   + '   ' + FloatToStr(xSaleMoney) + ', '
                   + '   ' + FloatToStr(xReceiveMoney) + ', '
                   + '   ' + FloatToStr(xCardMoney) + ', '
                   + ' ''' + MainForm.UserCode + ''','
                   + ' '''','
                   + ' ''0'','
                   + ' '''','
                   + '   ' + FloatToStr(xDcMoney) + ') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;

          xRegDate := StringReplace(Cells[0,i],'-','',[rfReplaceAll]);

          SQLText := 'select max(salecode) as max_no from sale '
                   + 'where branchcode = ''' + xBranchCode + ''' '
                   + '  and pos_no = ''' + xPosNo + ''''
                   + '  and salecode like ''' + xRegDate + '%''';
          with dm1.OraQuery8 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
          end;
          if (dm1.OraQuery8.RecordCount = 0) or
             (dm1.OraQuery8.FieldByName('max_no').AsString = '') then begin
            xSaleCode := xRegDate + '0001';
          end else begin
            xSaleCode := xRegDate + Format('%4.4d', [StrToInt(Copy(dm1.OraQuery8.FieldByName('max_no').AsString, 9, 4))+1]);
          end;

          nIndex := 0;
          xSaleMoney := 0;  xReceiveMoney := 0;  xDcMoney := 0;  xCardMoney := 0;
        end;

        Inc(nIndex);

        xBuyDiv_Flag := '1';

        xSaleMoney := xSaleMoney + (Floats[4, i] * Floats[2, i]);
        xReceiveMoney := xReceiveMoney + Floats[8, i];
        xDcMoney := xDcMoney + Floats[8, i];
        xCardMoney := xCardMoney + Floats[8, i];

        //--Salede Insert
        SQLText := 'select * from goods '
                 + 'where barcode = ''' + Cells[1, i] + ''' '
                 + '  and price = ' + FloatToStr(Floats[4, i]) + ' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 0 then begin
            SQLText := 'select * from goods where barcode = ''' + Cells[1, i] + ''' ';
            with dm1.OraQuery8 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
            end;
            if RecordCount = 0 then begin
              xGoodsCode := Cells[1, i];
            end else begin
              First;
              xGoodsCode := Fieldbyname('goodscode').AsString;
            end;
          end else begin
            First;
            xGoodsCode := Fieldbyname('goodscode').AsString;
          end;
        end;

        SQLText := 'insert into salede (branchcode, pos_no, salecode, sale_date, salede_index, '
                 + '  goodscode, salediv_flag, goodsname, ea, price, dc_price, sale_money, event_flag, '
                 + '  bizcode, buydiv_flag, buy_rate, vat_flag) '
                 + ' values('
                 + ' ''' + xBranchCode + ''', '
                 + ' ''' + xPosNo + ''', '
                 + ' ''' + xSaleCode + ''', '
                 + ' ''' + xRegDate + ''', '
                 + '   ' + IntToStr(nIndex) + ', '
                 + ' ''' + xGoodsCode + ''', '
                 + ' ''1'', '
                 + ' ''' + Copy(Cells[3, i],1,180) + ''', '
                 + '   ' + FloatToStr(Floats[2, i]) + ', '
                 + '   ' + FloatToStr(Floats[4, i]) + ', '
                 + '   ' + FloatToStr(Floats[7, i]) + ', '
                 + '   ' + FloatToStr(Floats[8, i]) + ', '
                 + ' ''1'', '
                 + ' ''' + xBizCode + ''', '
                 + ' ''' + xBuyDiv_Flag + ''', '
                 + '   ' + FloatToStr(Floats[5, i]) + ', '
                 + ' ''F'') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

      end;
    end;

    //--Sale Insert
    SQLText := 'insert into sale (branchcode, pos_no, salecode, sale_date, sale_time, '
             + '  sale_money, receive_money, card_money, emp_no, mem_no, cancel_flag, '
             + '  card_no, dc_money) '
             + ' values ('
             + ' ''' + xBranchCode + ''', '
             + ' ''' + xPosNo + ''', '
             + ' ''' + xSaleCode + ''', '
             + ' ''' + xRegDate + ''', '
             + ' ''' + xSaleTime + ''', '
             + '   ' + FloatToStr(xSaleMoney) + ', '
             + '   ' + FloatToStr(xReceiveMoney) + ', '
             + '   ' + FloatToStr(xCardMoney) + ', '
             + ' ''' + MainForm.UserCode + ''','
             + ' '''','
             + ' ''0'','
             + ' '''','
             + ' ' + FloatToStr(xDcMoney) + ') ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    dm1.OraSession1.Commit;
    Application.MessageBox('판매가 정상적으로 저장되었습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    showmessage(sqltext);
    Application.MessageBox('판매 등록이 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM481.btnSaleSaveReturnClick(Sender: TObject);
var
  i, nIndex : integer;
  xBranchCode, xPosNo, xRegDate, xSaleTime, xSaleCode, xBizCode, xBuyDiv_Flag, xGoodsCode : string;
  xSaleMoney, xReceiveMoney, xDcMoney, xCardMoney :Currency;
begin
  if grdDetail.Cells[1, 1] = '' then begin
    Application.MessageBox('등록할 반입내역이 없습니다.', '확인', MB_OK);
    cmbbxBranch.SetFocus;
    Exit;
  end;

  //--btnExcelFileSave2.OnClick(Self);
  //--btnNewGoodsSave.OnClick(Self);

  xBranchcode := '290';
  xPosNo := '29011';
  xRegDate := '';
  xSaleTime := '100101';
  xBizCode := '07339';
  nIndex := 0;

  dm1.OraSession1.StartTransaction;
  try
    Screen.Cursor := crSQLWait;
    with grdDetail do begin

      for i := 1 to RowCount-1 do begin

        Row := i;
        SetFocus;

        if xRegDate = '' then begin  //--init value
          xRegDate := StringReplace(Cells[0,i],'-','',[rfReplaceAll]);

          //--saleCode create
          SQLText := 'select max(salecode) as max_no from sale '
                   + 'where branchcode = ''' + xBranchCode + ''' '
                   + '  and pos_no = ''' + xPosNo + ''''
                   + '  and salecode like ''' + xRegDate + '%''';
          with dm1.OraQuery8 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
          end;
          if (dm1.OraQuery8.RecordCount = 0) or
             (dm1.OraQuery8.FieldByName('max_no').AsString = '') then begin
            xSaleCode := xRegDate + '0001';
          end else begin
            xSaleCode := xRegDate + Format('%4.4d', [StrToInt(Copy(dm1.OraQuery8.FieldByName('max_no').AsString, 9, 4))+1]);
          end;

          nIndex := 0;
          xSaleMoney := 0;  xReceiveMoney := 0;  xDcMoney := 0;  xCardMoney := 0;
        end;

        if xRegDate <> StringReplace(Cells[0,i],'-','',[rfReplaceAll]) then begin  //--RegDate change register

          //--Sale Insert
          SQLText := 'insert into sale (branchcode, pos_no, salecode, sale_date, sale_time, '
                   + '  sale_money, receive_money, card_repay, emp_no, mem_no, cancel_flag, '
                   + '  card_no, dc_money) '
                   + ' values ('
                   + ' ''' + xBranchCode + ''', '
                   + ' ''' + xPosNo + ''', '
                   + ' ''' + xSaleCode + ''', '
                   + ' ''' + xRegDate + ''', '
                   + ' ''' + xSaleTime + ''', '
                   + '   ' + FloatToStr(xSaleMoney) + ', '
                   + '   ' + FloatToStr(xReceiveMoney) + ', '
                   + '   ' + FloatToStr(xCardMoney) + ', '
                   + ' ''' + MainForm.UserCode + ''','
                   + ' '''','
                   + ' ''0'','
                   + ' '''','
                   + '   ' + FloatToStr(xDcMoney) + ') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;

          xRegDate := StringReplace(Cells[0,i],'-','',[rfReplaceAll]);

          SQLText := 'select max(salecode) as max_no from sale '
                   + 'where branchcode = ''' + xBranchCode + ''' '
                   + '  and pos_no = ''' + xPosNo + ''''
                   + '  and salecode like ''' + xRegDate + '%''';
          with dm1.OraQuery8 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
          end;
          if (dm1.OraQuery8.RecordCount = 0) or
             (dm1.OraQuery8.FieldByName('max_no').AsString = '') then begin
            xSaleCode := xRegDate + '0001';
          end else begin
            xSaleCode := xRegDate + Format('%4.4d', [StrToInt(Copy(dm1.OraQuery8.FieldByName('max_no').AsString, 9, 4))+1]);
          end;

          nIndex := 0;
          xSaleMoney := 0;  xReceiveMoney := 0;  xDcMoney := 0;  xCardMoney := 0;
        end;

        Inc(nIndex);

        xBuyDiv_Flag := '1';

        xSaleMoney := xSaleMoney + (Floats[4, i] * 0.9 * Floats[2, i]) * (-1);
        xReceiveMoney := 0 ;
        xDcMoney := xDcMoney + (Floats[4, i] * 0.9 * Floats[2, i]) * (-1);
        xCardMoney := xCardMoney + (Floats[4, i] * 0.9 * Floats[2, i]);

        //--Salede Insert
        SQLText := 'select * from goods '
                 + 'where barcode = ''' + Cells[1, i] + ''' '
                 + '  and price = ' + FloatToStr(Floats[4, i]) + ' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 0 then begin
            SQLText := 'select * from goods '
                     + 'where barcode = ''' + Cells[1, i] + ''' ';
            with dm1.OraQuery8 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              Open;
            end;
            if RecordCount = 0 then begin
              xGoodsCode := Cells[1, i];
            end else begin
              First;
              xGoodsCode := Fieldbyname('goodscode').AsString;
            end;
          end else begin
            First;
            xGoodsCode := Fieldbyname('goodscode').AsString;
          end;
        end;

        SQLText := 'insert into salede (branchcode, pos_no, salecode, sale_date, salede_index, '
                 + '  goodscode, salediv_flag, goodsname, ea, price, dc_price, sale_money, event_flag, '
                 + '  bizcode, buydiv_flag, buy_rate, vat_flag) '
                 + ' values('
                 + ' ''' + xBranchCode + ''', '
                 + ' ''' + xPosNo + ''', '
                 + ' ''' + xSaleCode + ''', '
                 + ' ''' + xRegDate + ''', '
                 + '   ' + IntToStr(nIndex) + ', '
                 + ' ''' + xGoodsCode + ''', '
                 + ' ''2'', '
                 + ' ''' + Copy(Cells[3, i],1,180) + ''', '
                 + '   ' + FloatToStr(Floats[2, i]*(-1)) + ', '
                 + '   ' + FloatToStr(Floats[4, i]) + ', '
                 + '   ' + FloatToStr(Floats[4, i]*0.9) + ', '
                 + '   ' + FloatToStr(Floats[2, i]*Floats[4, i]*0.9*(-1)) + ', '
                 + ' ''1'', '
                 + ' ''' + xBizCode + ''', '
                 + ' ''' + xBuyDiv_Flag + ''', '
                 + '   ' + FloatToStr(Floats[5, i]) + ', '
                 + ' ''F'') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

      end;
    end;

    //--Sale Insert
    SQLText := 'insert into sale (branchcode, pos_no, salecode, sale_date, sale_time, '
             + '  sale_money, receive_money, card_repay, emp_no, mem_no, cancel_flag, '
             + '  card_no, dc_money) '
             + ' values ('
             + ' ''' + xBranchCode + ''', '
             + ' ''' + xPosNo + ''', '
             + ' ''' + xSaleCode + ''', '
             + ' ''' + xRegDate + ''', '
             + ' ''' + xSaleTime + ''', '
             + '   ' + FloatToStr(xSaleMoney) + ', '
             + '   ' + FloatToStr(xReceiveMoney) + ', '
             + '   ' + FloatToStr(xCardMoney) + ', '
             + ' ''' + MainForm.UserCode + ''','
             + ' '''','
             + ' ''0'','
             + ' '''','
             + ' ' + FloatToStr(xDcMoney) + ') ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    dm1.OraSession1.Commit;
    Application.MessageBox('판매가 정상적으로 저장되었습니다.', '확인', MB_OK);
  except
    dm1.OraSession1.Rollback;
    showmessage(sqltext);
    Application.MessageBox('판매 등록이 실패하였습니다.', '확인', MB_OK);
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM481.btnSaveClick(Sender: TObject);
begin
  if cmbbxKind.ItemIndex = 0 then Exit;

  case cmbbxKind.ItemIndex of
    1 : btnBuySave.OnClick(Self);
    2 : btnSaleSave.OnClick(Self);
    3 : btnReturnSave.OnClick(Self);
    4 : btnSaleSaveReturn.OnClick(Self);
  end;
end;

procedure TBM481.cmbbxBranchChange(Sender: TObject);
var
  i : integer;
begin
  if grdDetail.Cells[1, 1] = '' then Exit;
  if xBranchCode = IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) then Exit;
  xBranchCode := IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex]));
end;

procedure TBM481.cmbbxKindChange(Sender: TObject);
begin
  case cmbbxKind.ItemIndex of
    0 : btnExcelFileOpen1.Caption := '불러오기';
    1 : btnExcelFileOpen1.Caption := '매입 불러오기';
    2 : btnExcelFileOpen1.Caption := '판매 불러오기';
    3 : btnExcelFileOpen1.Caption := '반품 불러오기';
    4 : btnExcelFileOpen1.Caption := '반입 불러오기';
  end;
end;

procedure TBM481.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM481.FormCreate(Sender: TObject);
var
  i, nIndex: Integer;
begin
  nIndex := 0;
  cmbbxBranch.Clear;
  for i := 0 to Length(MainForm.AccessBranch)-1 do begin
    cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i].ToInteger));
    //--cmbbxBranch.Items.AddObject(MainForm.AccessNickname[i], TObject(MainForm.AccessBranch[i]));
    if MainForm.AccessBranch[i] = '290' then nIndex := i;
  end;
  cmbbxBranch.ItemIndex := nIndex;
  cmbbxKind.ItemIndex := 0;
  lblFileName.Caption := '';
end;

procedure TBM481.FormShow(Sender: TObject);
begin
  //
end;

procedure TBM481.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [2, 4..8]) then HAlign := taRightJustify;
end;

end.
