unit uBM340;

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
  TotalSum = record
    ea : Currency;
    money : Currency;
    tax : Currency;
  end;

  TBM340 = class(TForm)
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
    btnReRerurn: TLMDButton;
    Label44: TLabel;
    Label34: TLabel;
    edtFindBizName: TEdit;
    Label12: TLabel;
    edtCallMemo: TEdit;
    btnReturnBack: TLMDButton;
    Label52: TLabel;
    dtpFromDate: TDateTimePicker;
    Label2: TLabel;
    dtpToDate: TDateTimePicker;
    Label7: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    grdDetail2: TAdvStringGrid;
    edtFindBizCode: TEdit;
    btnCancel: TLMDButton;
    SearchPanel: TLMDSimplePanel;
    Label11: TLabel;
    edtFindGoods: TEdit;
    btnGoodsAppend: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure dtpFromDateKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdDetail2CanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdDetail2CellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdDetail2GetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnCancelClick(Sender: TObject);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure edtFindBizNameExit(Sender: TObject);
    procedure grdDetail2ButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure btnReturnBackClick(Sender: TObject);
    procedure btnReRerurnClick(Sender: TObject);
    procedure btnGoodsAppendClick(Sender: TObject);
    procedure edtFindGoodsEnter(Sender: TObject);
    procedure edtFindGoodsKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetail2KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    xSearchGoodsCode : string;
    procedure DetailDataFetch(iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
  end;

var
  BM340: TBM340;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1, uBM340_1, uGoodsFind3;

procedure TBM340.btnCancelClick(Sender: TObject);
begin
  if Application.MessageBox('취소하시겠습니까?', '확인', MB_YESNO)= IDNO then Exit;

  GridClear(grdMain);
  GridClear(grdDetail);
  GridClear(grdDetail2);

  edtFindBizName.Clear;
  edtFindBizCode.Clear;
  edtFindBizName.SetFocus;
end;

procedure TBM340.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM340.btnFindClick(Sender: TObject);
var
  i : integer;
  Allow : Boolean;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpToDate.Date);

  if xFromDate > xToDate then begin
    Application.MessageBox('반품일자를 확인하세요.', '확인', MB_OK);
    dtpFromDate.SetFocus;
    Exit;
  end;

  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  GridClear(grdDetail);
  //--GridClear(grdDetail2);
  SQLText := 'select b.name as bizname, b.bizcode, r.return_flag, to_date(r.reg_date, ''yyyy-mm-dd'') as reg_date, '
           + '  (r.commit_tmoney+r.sellout_tmoney+r.cashbuy_tmoney) as money, r.return_no '
           + 'from return r, biz b '
           + 'where r.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and r.bizcode = ''' + edtFindBizCode.Text + ''' '
           + '  and r.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
           + '  and r.decision_Flag = ''1'' '
           + '  and r.bizcode = b.bizcode '
           + 'order by r.reg_date desc, return_no ';
  try
    with dm1.OraQuery3, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        //--Application.MessageBox('검색조건에 만족하는 반품가 존재하지 않습니다',ddcaution,mb_ok);
        //--edtFindBizName.SetFocus;
      end else begin
        RowCount := RecordCount+1;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('reg_date').AsString;
          Cells[2, i] := Copy(FieldByName('return_no').AsString, 1, 8) + '-'
                       + Copy(FieldByName('return_no').AsString, 9, 4);
          Floats[3,i] := FieldByName('money').AsCurrency;
          Cells[5, i] := FieldByName ('return_no').AsString;
          Cells[6, i] := FieldByName ('bizcode').AsString;
          Next;
        end;
        EndUpdate;
        Row := 1;
        OnRowChanging(Sender, 0, 1, Allow);
      end;
    end;
  finally
    edtFindGoods.SetFocus;
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM340.btnGoodsAppendClick(Sender: TObject);
var
  xSearchCode, xGoodsCode, xGoodsName : string;
  i, xBuyRate : integer;
  CodeFlag :TCodeFlag;
  Allow : Boolean;
begin
  try
    SQLText := 'select goodscode, name, barcode from goods ';
    xSearchCode := Code_Divergence(edtFindGoods.Text, CodeFlag);
    case CodeFlag of
      cd_ERROR : begin
                  Application.MessageBox('상품코드를 정확히 입력해야 합니다.', '확인', MB_OK);
                  edtFindGoods.SetFocus;
                  Exit;
                 end;
      cd_INBOOK : SQLText := SQLText + 'where goodscode = ''' + xSearchCode + ''' ';
      cd_MBOOKS : SQLText := SQLText + 'where barcode = ''' + xSearchCode + ''' ';
      cd_NAME   : begin
                    SQLText := SQLText + 'where name like ''' + StringReplace(edtFindGoods.Text,'''','''''',[rfReplaceAll]) + '%'' ';
                  end;
      else        SQLText := SQLText + 'where barcode = ''' + xSearchCode + ''' ';
    end;
    with dm1.OraQuery5 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('검색된 상품이 없습니다.', '확인', MB_OK);
        edtFindGoods.SetFocus;
        Exit;
      end;
      if RecordCount = 1 then begin
        xGoodsCode := FieldByName('goodscode').AsString;
        xGoodsName := FieldByName('name').AsString;
      end else begin
        xGoodsCode := '';
        xGoodsName := '';
        case CodeFlag of
          cd_NAME : xGoodsName := edtFindGoods.Text;
        else
          xGoodsCode := xSearchCode;
        end;

        GoodsFind3 := TGoodsFind3.Create(self);
        try
          GoodsFind3.txtSelectName := xGoodsName;
          GoodsFind3.txtSelectCode := xGoodsCode;
          GoodsFind3.ShowModal;
        finally
          if GoodsFind3.ModalResult = mrOk then begin
            Self.edtFindGoods.Text := GoodsFind3.txtSelectName;
            xGoodsName := GoodsFind3.txtSelectName;
            xGoodsCode := GoodsFind3.txtSelectCode;
          end else begin
            Self.edtFindGoods.Clear;
          end;
          GoodsFind3.Free;
        end;
      end;
    end;

    if xGoodsCode = '' then begin
      edtFindGoods.SetFocus;
      Exit;
    end;

    xSearchGoodsCode := xGoodsCode;
    SQLText := 'select b.name as bizname, b.bizcode, r.return_flag, to_date(r.reg_date, ''yyyy-mm-dd'') as reg_date, '
           + '  (r.commit_tmoney+r.sellout_tmoney+r.cashbuy_tmoney) as money, r.return_no '
             + 'from return r, returnde rd, biz b '
             + 'where r.branchcode = rd.branchcode '
             + '  and r.return_no = rd.return_no '
             + '  and r.bizcode = b.bizcode '
             + '  and r.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and r.bizcode = ''' + edtFindBizCode.Text + ''' '
             + '  and r.decision_flag = ''1'' '
             + '  and rd.goodscode = ''' + xSearchGoodsCode + ''' '
             + 'order by r.reg_date desc, r.return_no ';
    with dm1.OraQuery3, grdMain do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        RowCount := RecordCount+1;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('reg_date').AsString;
          Cells[2, i] := Copy(FieldByName('return_no').AsString, 1, 8) + '-' + Copy(FieldByName('return_no').AsString, 9, 4);
          Floats[3,i] := FieldByName('money').AsCurrency;

          Cells[5, i] := FieldByName ('return_no').AsString;
          Cells[6, i] := FieldByName ('bizcode').AsString;
          Next;
        end;
        EndUpdate;
        Row := 1;
        OnRowChanging(Sender, 0, 1, Allow);
      end;
    end;
  finally
    if dm1.OraQuery3.RecordCount = 1 then begin
      grdDetail.OnDblClickCell(Sender, 1, 1);
    end;
    if dm1.OraQuery3.RecordCount = 0 then begin
      Application.MessageBox('반품 등록이 없는 상품입니다.', '확인', MB_OK);

      SQLText := 'select bizcode, buy_rate '
               + 'from bizde '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and bizcode = ''' + edtFindBizCode.Text + ''' ';
      with dm1.OraQuery4 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          xBuyRate := 80;
        end else begin
          xBuyRate := FieldByName('buy_rate').AsInteger;
        end;
      end;

      SQLText := 'select g.goodscode, g.name goodsname, p.name pubname, '
               + '  g.pubcode, g.writer, g.price '
               + 'from goods g, pub p '
               + 'where g.pubcode = p.pubcode '
               + '  and g.goodscode = ''' + xSearchGoodsCode + ''' ';
      with dm1.OraQuery4, grdDetail2 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 0 then begin
          RowSelect[Row] := False;
          if not((RowCount = 2) and (Cells[1,1] = '')) then AddRow;
          BeginUpdate;
          Cells[0, RowCount-1] := IntToStr(RowCount-1);
          Cells[1, RowCount-1] := FieldByName('goodsname').AsString;
          Cells[2, RowCount-1] := FieldByName('pubname').AsString;
          Cells[3, RowCount-1] := FieldByName('writer').AsString;
          Floats[4,RowCount-1] := FieldByName('price').AsCurrency;
          Cells[5, RowCount-1] := '위탁';
          Cells[6, RowCount-1] := IntToStr(xBuyRate);
          Floats[7,RowCount-1] := -1;
          AddButton(8, RowCount-1, 32, 19, '삭제', AdvGrid.haCenter, AdvGrid.vaCenter);

          Cells[10, RowCount-1] := FieldByName('goodscode').asstring;
          Cells[11, RowCount-1] := grdMain.Cells[6, grdMain.Row];
          Cells[12, RowCount-1] := '1';
          Floats[15,RowCount-1] := FieldByName('price').AsCurrency;
          Cells[16, RowCount-1] := FieldByName('goodscode').asstring;
          Cells[17, RowCount-1] := grdMain.Cells[6, grdMain.Row];
          Cells[20, RowCount-1] := '1';
          EndUpdate;
          Row := RowCount-1;
          RowSelect[Row] := True;
          SetFocus;
          SelectRange(7, 7, Row, Row);
        end;
      end;
    end;
  end;
end;

procedure TBM340.btnReRerurnClick(Sender: TObject);
var
  i : integer;
  xCheckDouble : string;
begin
  if Length(grdDetail2.Cells[10, grdDetail2.Row]) = 0 then begin
    Application.MessageBox('도서를 먼저 선택하여 주십시요', '확인', MB_OK);
    Exit;
  end;

  if grdDetail2.Cells[20, grdDetail2.Row] = '0' then begin    //--"0"이면 반품처리
    Application.MessageBox('회송할 목록중에 선택하여주십시요', '확인', MB_OK);
    Exit;
  end;

  BM340_1 := TBM340_1.Create(Self);
  try
    BM340_1.PublicReturnGoodsCode := grdDetail2.Cells[10, grdDetail2.Row];
    BM340_1.PublicReturnGoodsName := grdDetail2.Cells[1, grdDetail2.Row];
    BM340_1.ShowModal;
  finally
    xCheckDouble := 'N';
    if BM340_1.ModalResult = mrOk then begin
      for i := 1 to grdDetail2.RowCount-1 do begin
        if (grdDetail2.Cells[10, i] = BM340_1.grdFind.Cells[10, BM340_1.grdFind.Row]) and
           (grdDetail2.Cells[12, i] = BM340_1.grdFind.Cells[12, BM340_1.grdFind.Row]) and
           (grdDetail2.Cells[6, i] = BM340_1.grdFind.Cells[4, BM340_1.grdFind.Row] ) and
           (grdDetail2.Cells[20,i] = '0' ) then begin
          Application.MessageBox('도서가 중복됩니다.', '확인', MB_OK);
          xCheckDouble := 'Y';
        end
      end;
      if xCheckDouble = 'N' then begin
        grdDetail2.RowCount := grdDetail2.RowCount+1;
        grdDetail2.BeginUpdate;
        grdDetail2.Cells[0, grdDetail2.RowCount-1] := IntToStr(grdDetail2.Rowcount-1);
        grdDetail2.Cells[1, grdDetail2.RowCount-1] := BM340_1.grdFind.Cells[1,BM340_1.grdFind.Row];
        grdDetail2.Cells[2, grdDetail2.RowCount-1] := BM340_1.grdFind.Cells[2,BM340_1.grdFind.Row];
        grdDetail2.Cells[3, grdDetail2.RowCount-1] := BM340_1.grdFind.Cells[3,BM340_1.grdFind.Row];
        grdDetail2.Floats[4,grdDetail2.RowCount-1] := grdDetail2.Floats[4,grdDetail2.Row];
        grdDetail2.Cells[5, grdDetail2.RowCount-1] := BM340_1.grdFind.Cells[3,BM340_1.grdFind.Row];
        grdDetail2.Floats[6,grdDetail2.RowCount-1] := BM340_1.grdFind.Floats[4,BM340_1.grdFind.Row];
        grdDetail2.Floats[7,grdDetail2.RowCount-1] := BM340_1.grdFind.Floats[5,BM340_1.grdFind.Row];
        grdDetail2.AddButton(8, grdDetail2.RowCount-1, 32, 19, '삭제', AdvGrid.haCenter, AdvGrid.vaCenter);

        grdDetail2.Cells[10,grdDetail2.RowCount-1] := BM340_1.grdFind.Cells[10,BM340_1.grdFind.Row];
        grdDetail2.Cells[11,grdDetail2.RowCount-1] := BM340_1.grdFind.Cells[11,BM340_1.grdFind.Row];
        grdDetail2.Cells[12,grdDetail2.RowCount-1] := BM340_1.grdFind.Cells[12,BM340_1.grdFind.Row];
        grdDetail2.Cells[15,grdDetail2.RowCount-1] := BM340_1.grdFind.Cells[15,BM340_1.grdFind.Row];
        grdDetail2.Cells[16,grdDetail2.RowCount-1] := BM340_1.grdFind.Cells[16,BM340_1.grdFind.Row];
        grdDetail2.Cells[17,grdDetail2.RowCount-1] := BM340_1.grdFind.Cells[17,BM340_1.grdFind.Row];
        grdDetail2.Cells[20,grdDetail2.RowCount-1] := '0';
        grdDetail2.EndUpdate;
      end;
    end;
    BM340_1.Free;
  end;
end;

procedure TBM340.btnReturnBackClick(Sender: TObject);
var
  i, IsReturnBack : integer;
  Sum1, Sum2, Sum3 : TotalSum;
  xReturnNo : String;
begin
  //--Stock 확인
  dm1.OraSession1.StartTransaction;
  try
    for i := 1 to grdDetail2.RowCount-1 do begin
      SQLText := 'select * from stock '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and bizcode = ''' + grdDetail2.Cells[17, i] + ''' '
               + '  and goodscode = ''' + grdDetail2.Cells[10, i] + ''' '
               + '  and buydiv_flag = ''' + grdDetail2.Cells[12, i] + ''' '
               + '  and buy_rate = ' + CurrToStr(grdDetail2.Floats[6, i]) + ' ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          SQLText := 'insert into stock (branchcode, bizcode, goodscode, buydiv_flag, buy_rate, '
                   + ' commit_ea, sellout_ea, cashbuy_ea, return_ea, deli_ea, use_check) '
                   + 'values ('
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + grdDetail2.Cells[17, i] + ''', '
                   + ' ''' + grdDetail2.Cells[10, i] + ''', '
                   + ' ''' + grdDetail2.Cells[12, i] + ''', '
                   + ' '   + CurrToStr(grdDetail2.Floats[6, i]) + ', '
                   + ' 0, 0, 0, 0, 0, '
                   + ' ''0'') ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;

      SQLText := 'select * from stock_summary '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and goodscode = ''' + grdDetail2.Cells[10, i] + ''' ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          SQLText := 'insert into stock_summary (branchcode, goodscode, sum1_ea, sum2_ea) '
                   + 'values ('
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + grdDetail2.Cells[10, i] + ''', '
                   + ' 0, 0) ';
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
  except
    dm1.OraSession1.Rollback;
  end;

  Sum1.ea := 0;  Sum1.money := 0;  Sum1.tax :=0;
  Sum2.ea := 0;  Sum2.money := 0;  Sum2.tax :=0;
  Sum3.ea := 0;  Sum3.money := 0;  Sum3.tax :=0;

  with grdDetail2 do begin
    IsReturnBack := 2;
    for i := 1 to RowCount-1 do begin
      case StrToInt(Cells[12, i]) of
        1: begin
            Sum1.ea := Sum1.ea + Floats[7, i];
            Sum1.money := Sum1.money + (Floats[7, i] * Floats[16, i]);
            Sum1.tax := 0;
           end;
        2: begin
            Sum2.ea := Sum2.ea + Floats[7, i];
            Sum2.money := Sum2.money + (Floats[7, i] * Floats[16, i]);
            Sum2.tax := 0;
           end;
        3: begin
            Sum3.ea := Sum3.ea + Floats[7, i];
            Sum3.money := Sum3.money + (Floats[7, i] * Floats[16, i]);
            Sum3.tax := 0;
           end;
      end;
      if Cells[20, i] = '0' then IsReturnBack := 3;
    end;
  end;

  dm1.OraSession1.StartTransaction;
  Try
    SQLText := 'select nvl(max(return_no)+1, to_char(sysdate, ''YYYYMMDD'')||''0001'') as max_no '
             + 'from return '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and return_no like ''' + FormatDateTime('yyyymmdd', now()) + '%'' ';
    with dm1.OraQuery5 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      xReturnNo := FieldByName('max_no').AsString;
    end;

    //--Return Insert
    SQLText := 'insert into return (BranchCode , Return_No, Reg_Date, BizCode,'
             + '  Return_Flag, Commit_Ea, Commit_Tmoney, Commit_Ttax, '
             + '  SellOut_Ea, SellOut_Tmoney, SellOut_Ttax, CashBuy_Ea, '
             + '  CashBuy_Tmoney, CashBuy_Ttax, Decision_Flag, '
             + '  Print_Flag, Return_No_Ref, Memo) '
             + 'values ('
             + ' ''' + MainForm.UserBranchCode + ''', '
             + ' ''' + xReturnNo + ''', '
             + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
             + ' ''' + grdMain.Cells[6, grdMain.Row] + ''', '
             + ' ''' + IntToStr(IsReturnBack) + ''', '
             + '   ' + CurrToStr(Sum1.ea) + ', '
             + '   ' + CurrToStr(Sum1.money) + ', '
             + '   ' + CurrToStr(Sum1.tax) + ', '
             + '   ' + CurrToStr(Sum2.ea) + ', '
             + '   ' + CurrToStr(Sum2.money) + ', '
             + '   ' + CurrToStr(Sum2.tax) + ', '
             + '   ' + CurrToStr(Sum3.ea) + ', '
             + '   ' + CurrToStr(Sum3.money) + ', '
             + '   ' + CurrToStr(Sum3.tax) + ', '
             + ' ''0'', '
             + ' ''0'', '
             + ' ''' + grdMain.Cells[5, grdMain.Row] + ''', '
             + ' ''' + Trim(edtCallMemo.Text) + ''') ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    //-- ReturnDe Insert
    for i := 1 to grdDetail2.RowCount-1 do begin

      SQLText := 'Insert Into ReturnDe (BranchCode, Return_No, Goods_Index, '
               + '  GoodsCode, BuyDiv_Flag, Buy_Rate, Price, '
               + '  Return_Cost, Return_Ea, Return_Price, BizCode, Emp_No) '
               + 'values ('
               + ' ''' + MainForm.UserBranchCode + ''', '
               + ' ''' + xReturnNo + ''', '
               + '   ' + IntToStr(i) + ', '
               + ' ''' + grdDetail2.Cells[10, i] + ''', '
               + ' ''' + grdDetail2.Cells[12, i] + ''', '
               + '   ' + grdDetail2.Cells[6, i] + ', '
               + '   ' + CurrToStr(grdDetail2.Floats[15, i]) + ', '
               + '   ' + CurrToStr(grdDetail2.Floats[16, i]) + ', '
               + '   ' + CurrToStr(grdDetail2.Floats[7, i]) + ', '
               + '   ' + CurrToStr(grdDetail2.Floats[16, i]* grdDetail2.Floats[7, i]) + ', '
               + ' ''' + grdDetail2.Cells[17, i] + ''', '
               + ' ''' + MainForm.UserCode + ''') ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;
    dm1.OraSession1.Commit;
    Application.MessageBox('회송이 정상적으로 처리되었습니다', '확인', MB_OK);
    gridclear(grdDetail2);
  except
    dm1.OraSession1.Rollback;
    Application.MessageBox('회송이 실패하였습니다', '확인', MB_OK);
  end;
end;

procedure TBM340.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM340.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Form_Close(grdDetail2) then begin
    Canclose := True;
  end else begin
    if Application.MessageBox('자료가 남아있습니다'+#13+#13+'그래도 닫고 싶으시면 확인 버튼을 누르십시요', '확인', MB_OKCANCEL)= IDOK then begin
      Canclose := True;
    end else begin
      Canclose := False;
    end;
  end
end;

procedure TBM340.FormCreate(Sender: TObject);
begin
  grdMain.HideColumns(4, 11);
  grdDetail.HideColumns(8, 31);
  grdDetail2.HideColumns(9, 11);
end;

procedure TBM340.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM340.FormShow(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
  dtpFromDate.Date := Now();
  dtpToDate.Date := Now();

  dtpFromDate.SetFocus;
end;

procedure TBM340.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol in [0..2] ) or ( ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 3) then HAlign := taRightJustify;
end;

procedure TBM340.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  if grdMain.Cells[0, 1] = '' then Exit;
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM340.grdDetail2ButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  grdDetail2.Row := ARow;
  if Length(grdDetail2.Cells[1, ARow]) = 0 then Exit;

  grdDetail2.SelectRows(ARow, 1);
  if Trim(grdDetail2.SelectedText()) <> '' then begin
    grdDetail2.ClearRows(ARow, 1);
    if grdDetail2.RowCount > 2 then begin
      grdDetail2.RemoveSelectedRows;
      grdDetail2.AutoNumberCol(0);
    end;
  end;
end;

procedure TBM340.grdDetail2CanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ARow > 0) and (ACol = 7) then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM340.grdDetail2CellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  if (ARow > 0) and (ACol = 7) then begin
    if Length(Value) = 0 then begin
      Value := '0';
    end else begin
      if grdDetail2.Cells[20, ARow] = '1' then begin
        Value := CurrtoStr(-abs(grdDetail2.Floats[7, ARow]));
      end else begin
        Value := CurrtoStr(abs(grdDetail2.Floats[7, ARow]));
      end;
    end;
  end;
end;

procedure TBM340.grdDetail2GetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 5]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..8]) then HAlign := taRightJustify;
end;

procedure TBM340.grdDetail2GetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if ARow > 0 then begin
    if (grdDetail2.Cells[20, Arow] = '1' ) then begin
      ABrush.Color := $00FEFBDA;
    end else begin
      ABrush.Color := clWindow ;
    end;
  end;
end;

procedure TBM340.grdDetail2KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtFindGoods.SetFocus;
  end;
end;

procedure TBM340.grdDetailDblClickCell(Sender: TObject; ARow, ACol: Integer);
var
  i : integer;
begin
  with grdDetail do begin

    for i := 1 to grdDetail2.RowCount-1 do begin
      if (grdDetail2.Cells[10, i] = Cells[10, ARow]) and
         (grdDetail2.Cells[12, i] = Cells[12, ARow]) and
         (grdDetail2.Cells[6, i] = Cells[6, ARow]) and
         (grdDetail2.Cells[20, i] = '1' ) then begin
        Application.MessageBox('도서가 중복됩니다.', '확인', MB_OK);
        Exit;
      end
    end;

    if grdDetail2.Cells[1, 1] <> '' then begin
      grdDetail2.RowCount := grdDetail2.RowCount+1;
    end;

    grdDetail2.Cells[0,  grdDetail2.RowCount-1] := IntToStr(grdDetail2.RowCount-1);
    grdDetail2.Cells[1,  grdDetail2.RowCount-1] := Cells[1, ARow];
    grdDetail2.Cells[2,  grdDetail2.RowCount-1] := Cells[2, ARow];
    grdDetail2.Cells[3,  grdDetail2.RowCount-1] := Cells[3, ARow];
    grdDetail2.Floats[4, grdDetail2.RowCount-1] := Floats[4,ARow];
    grdDetail2.Cells[5,  grdDetail2.RowCount-1] := Cells[5, ARow];
    grdDetail2.Floats[6, grdDetail2.RowCount-1] := Floats[6,ARow];
    grdDetail2.Floats[7, grdDetail2.RowCount-1] := Floats[7,ARow] * (-1);
    grdDetail2.AddButton(8, grdDetail2.RowCount-1, 32, 19, '삭제', AdvGrid.haCenter, AdvGrid.vaCenter);

    grdDetail2.Cells[10, grdDetail2.RowCount-1] := Cells[10,ARow];
    grdDetail2.Cells[11, grdDetail2.RowCount-1] := grdMain.Cells[6, grdMain.Row];
    grdDetail2.Cells[12, grdDetail2.RowCount-1] := Cells[12,ARow];
    grdDetail2.Floats[15,grdDetail2.RowCount-1] := Floats[15,ARow];
    grdDetail2.Floats[16,grdDetail2.RowCount-1] := Floats[16,ARow];
    grdDetail2.Cells[17, grdDetail2.RowCount-1] := Cells[17, ARow];
    grdDetail2.Cells[20, grdDetail2.RowCount-1] := '1';
  end;
  grdDetail2.Row := grdDetail2.RowCount-1;
  grdDetail2.RowSelect[grdDetail2.Row] := True;
  grdDetail2.SetFocus;
  grdDetail2.SelectRange(7, 7, grdDetail2.Row, grdDetail2.Row);
end;

procedure TBM340.grdDetailGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 5]) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..8]) then HAlign := taRightJustify;
end;

procedure TBM340.DetailDataFetch(iRow: Integer);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, iRow]) = 0 then Exit;

  GridClear(grdDetail);

  SQLText := 'select g.name as goodsname, p.name as pubname, g.writer, rd.buydiv_flag, '
           + '  rd.buy_rate, rd.return_ea, rd.goods_index, rd.price, '
           + '  rd.return_cost, rd.goodscode, rd.bizcode '
           + 'from returnde rd, goods g, pub p '
           + 'where rd.goodscode = g.goodscode '
           + '  and g.pubcode = p.pubcode '
           + '  and rd.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and rd.return_no = ''' + grdMain.Cells[5, iRow] + ''' ';
  if Length(Trim(xSearchGoodsCode)) <> 0 then begin
    SQLText := SQLText
           + '  and rd.goodscode = ''' + xSearchGoodsCode + ''' ';
  end;
  SQLText := SQLText
           + 'order by goodsname, pubname, buydiv_flag, buy_rate ';
  with grdDetail, dm1.OraQuery5 do Begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then Exit;
    RowCount := RecordCount+1;
    BeginUpdate ;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(I);
      Cells[1, i] := FieldByName('goodsname').AsString;
      Cells[2, i] := FieldByName('pubname').AsString;
      Cells[3, i] := FieldByName('writer').AsString;
      Floats[4,i] := FieldByName('price').AsCurrency;
      Case FieldByName('buydiv_flag').AsInteger of
        1 : Cells[5, i] := '위탁';
        2 : Cells[5, i] := '매절';
        3 : Cells[5, i] := '현매';
      end;
      Floats[6, i] := FieldByName('buy_rate').AsInteger;
      Floats[7, i] := FieldByName('return_ea').AsCurrency;

      Cells[10, i] := FieldByName('goodscode').AsString;
      Cells[12, i] := FieldByName('buydiv_flag').AsString;
      Floats[15,i] := FieldByName('price').AsCurrency;
      Floats[16,i] := FieldByName('return_cost').AsCurrency;
      Cells[17, i] := FieldByName('bizcode').AsString;
      Next;
    end;
    EndUpdate;
  end;
  edtCallMemo.Text := StringReplace(grdMain.Cells[9, iRow], #10#10, #13, [rfReplaceAll]);
end;

procedure TBM340.dtpFromDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM340.edtFindBizNameEnter(Sender: TObject);
begin
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
end;

procedure TBM340.edtFindBizNameExit(Sender: TObject);
begin
  if not edtFindBizName.Modified then Exit;

  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    edtFindBizName.SetFocus;
    Exit;
  end;
end;

procedure TBM340.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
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
        BizFind1 := TBizFind1.Create(Self);
        try
          BizFind1.txtSelectName := edtFindBizName.Text;
          BizFind1.ShowModal;
        finally
          if BizFind1.ModalResult = mrOk then begin
            edtFindBizName.Text := BizFind1.txtSelectName;
            edtFindBizCode.Text := BizFind1.txtSelectCode;
          end else begin
            edtFindBizName.Clear;
            edtFindBizCode.Clear;
          end;
          BizFind1.Free;
        end;
        edtFindBizName.Modified := True;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM340.edtFindGoodsEnter(Sender: TObject);
begin
  xSearchGoodsCode := '';
  edtFindGoods.Clear;
end;

procedure TBM340.edtFindGoodsKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnGoodsAppend.OnClick(Self);
  end;
end;

procedure TBM340.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnReRerurn, btnReturnBack]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

end.
