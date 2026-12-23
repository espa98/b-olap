unit uBM311;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass,
  CurrEdit;

type
  TBM311 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnRegist: TLMDButton;
    btnClose: TLMDButton;
    grdMain: TAdvStringGrid;
    Label2: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    edtFindBizName: TEdit;
    Label4: TLabel;
    edtFindBizCode: TEdit;
    FindPanel: TLMDSimplePanel;
    Label3: TLabel;
    Label54: TLabel;
    grdFind: TAdvStringGrid;
    Label12: TLabel;
    edtCallMemo: TEdit;
    SearchPanel: TLMDSimplePanel;
    Label11: TLabel;
    edtFindGoods: TEdit;
    btnCancel: TLMDButton;
    dtpRegDate: TDateTimePicker;
    grdReturnDelete: TAdvStringGrid;
    btnPrint: TLMDButton;
    frxReport1: TfrxReport;
    StringDS: TfrxUserDataSet;
    btnBizChange: TLMDButton;
    btnGoodsAppend: TLMDButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnRegistClick(Sender: TObject);
    procedure grdDetailHistoryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure edtFindBizNameExit(Sender: TObject);
    procedure edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnGoodsAppendClick(Sender: TObject);
    procedure edtFindGoodsKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindBizNameEnter(Sender: TObject);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdFindDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdFindKeyPress(Sender: TObject; var Key: Char);
    procedure btnCancelClick(Sender: TObject);
    procedure dtpRegDateKeyPress(Sender: TObject; var Key: Char);
    procedure grdFindCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdFindCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure btnPrintClick(Sender: TObject);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure frxReport1GetValue(const VarName: string; var Value: Variant);
    procedure edtFindBizCodeEnter(Sender: TObject);
    procedure btnBizChangeClick(Sender: TObject);
    procedure grdFindCanSort(Sender: TObject; ACol: Integer;
      var DoSort: Boolean);
    procedure grdFindClickSort(Sender: TObject; ACol: Integer);
    procedure grdFindGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
  private
    { Private declarations }
    xCancelFlag, xBizChangeFlag : string;
    StringArray : array of array of string;
    CurrentPage, TotalPage : string;
    Sub_1, Sub_2, Tot_1, Tot_2 : Currency;
    procedure WMSCANCODE(var message: TMessage); message WM_SCANCODE;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure GoodsAppend(iRow : integer);
    procedure GoodsAppendDirect(iRow : integer);
    procedure DataFetch(xReturn_No: string);
    procedure UpdateSum;
  public
    { Public declarations }
    R_Return_No : string;
  end;

var
  BM311: TBM311;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uBizFind1, uBM310_1, uGoodsDetail;

procedure TBM311.btnBizChangeClick(Sender: TObject);
var
  i : integer;
begin
  if Length(grdMain.Cells[1, 1]) <> 0 then begin
    for i := 1 to grdMain.RowCount-2 do begin
      if grdMain.Cells[17, i] = '1' then begin
        Application.MessageBox('추가등록에서는 매입처를 변경할 수 없습니다.', '확인', MB_OK);
        edtFindGoods.SetFocus;
        Exit;
      end;
    end;
  end;
  edtFindBizName.ReadOnly := False;
  edtFindBizName.Modified := True;
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
  edtFindBizName.SetFocus;
  xBizChangeFlag := 'Y';
end;

procedure TBM311.btnCancelClick(Sender: TObject);
begin
  if xCancelFlag = 'N' then begin
    if Application.MessageBox('취소하시겠습니까?', '확인', MB_YESNO)= IDNO then begin
      xCancelFlag := 'N';
      Exit;
    end;
  end;
  xCancelFlag := 'N';
  dtpRegDate.Date := Now();
  GridClear(grdFind);
  GridClear(grdMain);
  GridClear(grdReturnDelete);

  edtFindBizName.ReadOnly := False;
  edtFindBizName.Modified := True;
  edtFindBizName.Clear;
  edtFindBizCode.Clear;
  edtCallMemo.Clear;
  R_Return_No := '';
  edtFindBizName.SetFocus;
end;

procedure TBM311.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM311.btnGoodsAppendClick(Sender: TObject);
var
  barcode, trans_name : string;
  i : integer;
  codeflag :Tcodeflag;
begin
  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    Application.MessageBox('매입처를 입력하세요.', '확인', MB_OK);
    edtFindBizName.SetFocus;
    Exit;
  end;
  if Length(Trim(edtFindGoods.Text)) = 0 then begin
    Application.MessageBox('검색할 상품을 입력하세요.', '확인', MB_OK);
    edtFindGoods.SetFocus;
    Exit;
  end;

  GridClear(grdFind);
  Screen.Cursor := crSQLWait;

  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.writer, g.price, s.bizcode, '
           + '  z.name as bizname, p.name as pubname, s.buydiv_flag, s.buy_rate, s.return_ea, '
           + '  decode(buydiv_flag,''1'',s.commit_ea,''2'',s.sellout_ea,s.cashbuy_ea) as stock_ea, '
           + '  decode(buydiv_flag,''1'',''위탁'',''2'',''매절'',''현매'') as buydiv_text '
           + 'from goods g, stock s, biz z, pub p '
           + 'where g.goodscode = s.goodscode '
           + '  and g.pubcode = p.pubcode '
           + '  and s.bizcode = z.bizcode '
           + '  and s.branchcode = ''' + MainForm.UserBranchCode + ''' ';
  barcode := code_divergence(Copy(edtFindGoods.Text,1,13), codeflag);
  case CodeFlag of
    cd_ERROR : begin
                Application.MessageBox('상품코드를 정확히 입력해야 합니다.', '확인', MB_OK);
                edtFindGoods.SetFocus;
                Exit;
               end;
    cd_INBOOK : SQLText := SQLText + ' and g.goodscode = ''' + barcode + ''' ';
    cd_MBOOKS : SQLText := SQLText + ' and g.barcode = ''' + barcode + ''' ';
    cd_NAME   : begin
                  SQLText := SQLText + ' and g.name like ''' + StringReplace(edtFindGoods.Text,'''','''''',[rfReplaceAll]) + '%'' ';
                end;
    else        SQLText := SQLText + ' and g.barcode = ''' + barcode + ''' ';
  end;
  SQLText := SQLText + 'order by goodsname, z.name, s.buy_rate desc ';
  try
    with dm1.OraQuery3, grdFind do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        Application.MessageBox('검색된 상품이 없습니다.', ddinformation, mb_ok);
        RowCount := 2;
        Screen.Cursor := crDefault;
        Exit;
      end else if RecordCount = 1 then begin
        GoodsAppendDirect(grdMain.RowCount-2);
      end else begin
        RowCount := RecordCount+1;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := IntToStr(i);
          Cells[1, i] := FieldByName('goodsname').AsString;
          Cells[2, i] := FieldByName('pubname').AsString;
          Cells[3, i] := FieldByName('writer').AsString;
          Floats[4,i] := FieldByName('price').AsCurrency;
          Cells[5, i] := FieldByName('bizname').AsString;
          Cells[6, i] := FieldByName('buydiv_text').AsString;
          Floats[7,i] := FieldByName('buy_rate').AsCurrency;
          Floats[8,i] := FieldByName('stock_ea').AsCurrency;
          Floats[9,i] := FieldByName('return_ea').AsCurrency;

          Floats[10,i] := 0;
          Cells[11, i] := FieldByName('goodscode').AsString;
          Cells[12, i] := FieldByName('bizcode').AsString;
          Cells[13, i] := FieldByName('buydiv_flag').AsString;
          Cells[14, i] := '1';
          Floats[15,i] := FieldByName('price').AsCurrency;
          Floats[16,i] := Floats[4, i] * Floats[7, i] * 0.01;
          Next;
        end;
        EndUpdate;
        Row := 1;
        SelectRange(10, 10, 1, 1);
        SetFocus;
      end;
    end;
    Screen.Cursor := crDefault;
  except
    Screen.Cursor := crDefault;
    Application.MessageBox('상품 검색을 하던중에 오류가 발생했습니다.', '확인', MB_OK);
  end;
end;

procedure TBM311.btnPrintClick(Sender: TObject);
var
  i, n, aIndex, iRow, iPage, iRem, nRow : integer;
  sRow, eRow : integer;

  tmpBranchCode, S_Minus : string;
  hN : Extended;
begin
  if Length(grdMain.Cells[0,1]) = 0 then Exit;

  Tot_1 := 0;
  Tot_2 := 0;
  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    iPage := iRow div 15;
    iRem := iRow mod 15;
    if iRem > 0 then iPage := iPage + 1;
    TotalPage := IntToStr(iPage);
    nRow := 0;
    sRow := 0;
    eRow := 0;
    for n := 1 to iPage do begin
      CurrentPage := IntToStr(n);
      sRow := n*15-14;
      eRow := n*15;
      SetLength(StringArray, 8, 15);
      aIndex := 0;
      Sub_1 := 0;
      Sub_2 := 0;
      for i := sRow to eRow do begin
        if i > RowCount-2 then begin
          StringArray[0, aIndex] := '';
          StringArray[1, aIndex] := '';
          StringArray[2, aIndex] := '';
          StringArray[3, aIndex] := '';
          StringArray[4, aIndex] := '';
          StringArray[5, aIndex] := '';
          StringArray[6, aIndex] := '';
          StringArray[7, aIndex] := '';
        end else begin
          StringArray[0, aIndex] := Cells[0, i];
          StringArray[1, aIndex] := Cells[1, i];
          StringArray[2, aIndex] := Cells[2, i];
          StringArray[3, aIndex] := Cells[5, i];
          StringArray[4, aIndex] := Cells[6, i];
          StringArray[5, aIndex] := Cells[7, i];
          StringArray[6, aIndex] := Cells[8, i];
          StringArray[7, aIndex] := Cells[9, i];

          Sub_1 := Sub_1 + Floats[8, i];
          Sub_2 := Sub_2 + Floats[9, i];
          Tot_1 := Tot_1 + Floats[8, i];
          Tot_2 := Tot_2 + Floats[9, i];
        end;
        Inc(aIndex);
      end;
      StringDS.RangeEnd := reCount;
      StringDS.RangeEndCount := 15; //sl.Count;
      //--frxReport1.ShowReport;
      frxReport1.PrepareReport();
      frxReport1.Print;
      StringArray := Nil;
    end;
  end;
end;

procedure TBM311.btnRegistClick(Sender: TObject);
var
  S_Return_No, S_Goods_Index :String;
  i : Integer;
begin
  if grdMain.Cells[1, grdMain.RowCount-2] = '' then begin
    Application.MessageBox('등록할 자료가 없습니다', '확인', MB_OK);
    Exit;
  end;

  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    Application.MessageBox('반품대상 매입처명을 확인하세요', '확인', MB_OK);
    edtFindBizName.SetFocus;
    Exit;
  end;

  //--Return_No Search
  if R_Return_No = '' then begin
    SQLText := 'select max(return_no)+1 as max_no '
             + 'from return '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and return_no like ''' + FormatDateTime('yyyymmdd', dtpRegDate.Date) + '%'' ';
    with dm1.OraQuery7 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if Length(FieldByName('max_no').AsString) = 0 then begin
        S_Return_No := FormatDateTime('YYYYMMDD', dtpRegDate.Date) + '0001';
      end else begin
        S_Return_No := FieldByName('max_no').AsString;
      end;
    end;
  end else begin
    S_Return_No := R_Return_No;
  end;

  dm1.OraSession1.StartTransaction;
  Try
    if R_Return_No <> '' then begin

      if grdReturnDelete.Cells[0, 1] <> '' then begin
        for i := 1 to grdReturnDelete.RowCount-1 do begin
          SQLText := 'delete from returnde '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and return_no = ''' + S_Return_No + ''' '
                   + '  and goods_index = ' + grdReturnDelete.Cells[2, i];
          with dm1.OraQuery8 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;

      SQLText := 'update return set '
               + '  commit_ea = 0, commit_tmoney = 0, '
               + '  sellout_ea = 0, sellout_tmoney = 0, '
               + '  cashbuy_ea = 0, cashbuy_tmoney = 0 '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and return_no = ''' + S_Return_No + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      i := 0;
      SQLText := 'select * from returnde '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and return_no = ''' + S_Return_No + ''' '
               + 'order by goods_index ';
      with dm1.OraQuery5 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
      end;
      while not dm1.OraQuery5.Eof do begin
        Inc(i);
        SQLText := 'update returnde set goods_index = ' + IntToStr(i) + ' '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and return_no = ''' + S_Return_No + ''' '
                 + '  and goods_index = ' + dm1.OraQuery5.FieldByName('goods_index').AsString;
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
        dm1.OraQuery5.Next;
      end;
    end else begin
      SQLText := 'insert into return (branchCode, return_no, reg_date, bizcode, '
               + '  return_flag, decision_flag, print_flag, memo)'
               + ' Values (''' + MainForm.UserBranchCode + ''', '
               + '         ''' + S_Return_No + ''', '
               + '         ''' + FormatDateTime('YYYYMMDD', dtpRegDate.Date) + ''', '
               + '         ''' + edtFindBizCode.Text + ''', '
               + '         ''1'', '
               + '         ''0'', '
               + '         ''0'', '
               + '         ''' + Trim(edtCallMemo.Text) + ''') ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;
    end;

    with grdMain do begin
      for i := 1 to RowCount-2 do begin
        //-- Return Update
        SQLText := 'update return set ';
        Case StrToInt(Cells[13, i]) of
          1 : SQLText := SQLText
                 + '  commit_ea = commit_ea + ' + CurrToStr(Floats[8, i]) + ','
                 + '  commit_tmoney = Commit_tmoney + ' + CurrToStr(Floats[9, i]) + ',';
          2 : SQLText := SQLText
                 + '  sellOut_ea = sellOut_ea + ' + CurrToStr(Floats[8, i]) + ','
                 + '  sellOut_tmoney = sellOut_tmoney + ' + CurrToStr(Floats[9, i]) + ',';
          3 : SQLText := SQLText
                 + '  cashBuy_ea = cashBuy_ea + ' + CurrToStr(Floats[8, i]) + ','
                 + '  cashBuy_tmoney = cashBuy_tmoney + ' + CurrToStr(Floats[9, i]) + ',';
        end;
        SQLText := SQLText
                 + '  memo = ''' + Trim(edtCallMemo.Text) + ''' '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and return_no = ''' + S_Return_No + '''';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //-- ReturnDe Insert & Update
        S_Goods_Index := IntToStr(i);
        SQLText := 'select * from returnde '
                 + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                 + '  and return_no = ''' + S_Return_No + ''' '
                 + '  and goods_index = ' + S_Goods_Index + ' ';
        with dm1.OraQuery5 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
        end;
        if dm1.OraQuery5.RecordCount = 0 then begin
          SQLText := 'insert into returnde (branchcode, return_no, goods_index, '
                   + '  goodscode, buydiv_flag, buy_rate, price, '
                   + '  return_cost, return_ea, return_price, bizcode, emp_no)'
                   + 'values ('
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + S_Return_No + ''', '
                   + '   ' + S_Goods_Index + ', '
                   + ' ''' + Cells[11, i] + ''', '
                   + ' ''' + Cells[13, i] + ''', '
                   + '   ' + CurrToStr(Floats[6, i]) + ', '
                   + '   ' + CurrToStr(Floats[15,i]) + ', '
                   + '   ' + CurrToStr(Floats[7, i]) + ', '
                   + '   ' + CurrToStr(Floats[8, i]) + ', '
                   + '   ' + CurrToStr(Floats[9, i]) + ', '
                   + ' ''' + Cells[12, i] + ''', '
                   + ' ''' + MainForm.UserCode + ''') ';
        end else begin
          SQLText := 'update returnde Set '
                   + '  goodscode = '''+ Cells[11, i] + ''', '
                   + '  buydiv_flag = '''+ Cells[13, i] + ''', '
                   + '  buy_rate = ' + CurrToStr(Floats[6, i]) + ', '
                   + '  price = ' + CurrToStr(Floats[15,i]) + ', '
                   + '  return_cost = ' + CurrToStr(Floats[7, i]) + ', '
                   + '  return_ea = ' + CurrToStr(Floats[8, i]) + ', '
                   + '  return_price = ' + CurrToStr(Floats[9, i]) + ', '
                   + '  bizcode = ''' + Cells[12, i] + ''', '
                   + '  emp_no = ''' + MainForm.UserCode + ''' '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and return_no = ''' + S_Return_No + ''' '
                   + '  and goods_index = ' + S_Goods_Index + ' ';
        end;
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;
    dm1.OraSession1.Commit;
    if Application.MessageBox('반품서를출력하시겠습니까?',ddcaution,mb_okCancel)= idOK then begin
      R_Return_No := S_Return_No;
      btnPrint.OnClick(Self);
    end;
    Application.MessageBox('반품이 정상적으로 등록 되었습니다',ddcaution,mb_ok);
    xCancelFlag := 'Y';
    btnCancel.OnClick(self);
  Except
    dm1.OraSession1.RollBack;
    Application.MessageBox('반품이 등록이 실패하였습니다',ddcaution,mb_ok);
    edtFindBizName.SetFocus;
  end;
end;

procedure TBM311.DataFetch(xReturn_No: string);
var
  i : integer;
begin
  GridClear(grdMain);
  GridClear(grdReturnDelete);

  SQLText := 'select rd.goods_index, g.name as goodsname, p.name as pubname, g.writer, '
           + '  rd.buydiv_flag, rd.price, rd.return_cost, rd.buy_rate, rd.return_ea, rd.return_price, '
           + '  rd.goodscode, rd.bizcode, r.reg_date, r.memo '
           + 'from return r, returnde rd, biz b, goods g, pub p '
           + 'where r.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and r.branchcode = rd.BranchCode '
           + '  and r.return_no = ''' + xReturn_No + ''' '
           + '  and r.return_no = rd.return_no '
           + '  and r.decision_flag = ''0'' '
           + '  and r.return_flag = ''1'' '
           + '  and rd.goodscode = g.goodscode '
           + '  and r.bizcode = b.bizcode '
           + '  and g.pubcode = p.pubcode '
           + 'order by rd.goods_index ';
  with dm1.OraQuery3, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 0 then Exit;
    RowCount := RecordCount+2;
    BeginUpdate;
    for i := 1 to RecordCount do begin
      Cells[0, i] := IntToStr(i);
      Cells[1, i] := FieldByName ('goodsname').AsString;
      Cells[2, i] := FieldByName ('pubname').AsString;
      Cells[3, i] := FieldByName ('writer').AsString;
      Case FieldByName('buydiv_flag').AsInteger of
        1 : Cells[4, i] := '위탁';
        2 : Cells[4, i] := '매절';
        3 : Cells[4, i] := '현매';
      end;
      Floats[5, i] := FieldByName('price').AsCurrency;
      Floats[6, i] := FieldByName('buy_rate').AsInteger;
      Floats[7, i] := FieldByName('return_cost').AsCurrency;
      Floats[8, i] := FieldByName('return_ea').Ascurrency;
      Floats[9, i] := FieldByName('return_price').Ascurrency;
      AddButton(10, i, 32, 19, '삭제', AdvGrid.haCenter, AdvGrid.vaCenter);

      Cells[11, i] := FieldByName('goodscode').AsString;
      Cells[12, i] := FieldByName('bizcode').AsString;
      Cells[13, i] := FieldByName('buydiv_flag').AsString;
      Cells[14, i] := '0';
      Cells[15, i] := FieldByName('price').AsString;
      Cells[16, i] := FieldByName('return_cost').AsString;
      Cells[17, i] := '1';  //--신규:0 , 기존:1
      Cells[18, i] := FieldByName('goods_index').AsString;
      Next;
    end;
    EndUpdate;
    UpdateSum;
    edtCallMemo.Text := FieldByName('Memo').AsString;
  end;
  grdMain.Row := 1;
  grdMain.SelectRange(8, 8, 1, 1);
end;

procedure TBM311.dtpRegDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender As TWinControl, True, True);
  end;
end;

procedure TBM311.edtFindBizCodeEnter(Sender: TObject);
begin
  if edtFindBizName.ReadOnly = False then begin
    edtFindBizName.SetFocus;
  end else begin
    edtFindGoods.SetFocus;
  end;
end;

procedure TBM311.edtFindBizNameEnter(Sender: TObject);
begin
  if Length(grdMain.Cells[1, 1]) = 0 then begin
    edtFindBizName.ReadOnly := False;
    edtFindBizName.Modified := True;
    edtFindBizName.Clear;
    edtFindBizCode.Clear;
    edtFindBizName.SetFocus;
  end else begin
    if edtFindBizName.ReadOnly = False then begin
      edtFindBizName.Clear;
      edtFindBizCode.Clear;
    end else begin
      edtFindGoods.SetFocus;
    end;
  end;
end;

procedure TBM311.edtFindBizNameExit(Sender: TObject);
begin
  if not edtFindBizName.Modified then Exit;

  if Length(Trim(edtFindBizCode.Text)) = 0 then begin
    edtFindBizName.SetFocus;
    Exit;
  end;

  Application.ProcessMessages;
  {
  if xBizChangeFlag = 'N' then begin
    SQLText := 'select * from return '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and bizcode = ''' + edtFindBizCode.Text + ''' '
             + '  and return_flag = ''1'' '
             + '  and decision_flag = ''0'' ';
    with dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount > 0 then begin
        R_Return_No := '';
        BM310_1 := TBM310_1.Create(Self);
        try
          BM310_1.PublicReturnBizCode := edtFindBizCode.Text;
          BM310_1.PublicReturnBizName := edtFindBizName.Text;
          BM310_1.ShowModal;
        finally
          if BM310_1.ModalResult = mrOk then begin
            dtpRegDate.Date := StrToDate(BM310_1.grdFind.Cells[2, BM310_1.grdFind.Row]);
            R_Return_No := BM310_1.grdFind.Cells[1, BM310_1.grdFind.Row];
          end;
          BM310_1.Free;
          if Length(Trim(R_Return_No)) <> 0 then begin
            DataFetch(R_Return_No);
            edtFindGoods.SetFocus;
          end;
        end;
      end;
    end;
  end;
  }
  edtFindBizName.ReadOnly := True;
  edtFindBizName.Modified := False;
  xCancelFlag := 'N';
  xBizChangeFlag := 'N';
end;

procedure TBM311.edtFindBizNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Length(Trim(edtFindBizName.Text)) = 0  then Exit;

  if Key = #13 then begin
    Key := #0;

    SQLText := 'select * from biz where name like ''%' + Trim(edtFindBizName.Text) + '%'' ';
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
      end;
    end;
    //--SelectNext(Sender as TWinControl, True, True);
    if Length(edtFindBizCode.Text) = 0 then begin
      edtFindBizName.Modified := False;
      edtFindBizName.SetFocus;
    end else begin
      edtFindBizName.Modified := True;
      edtFindGoods.SetFocus;
    end;
  end;
end;

procedure TBM311.edtFindGoodsKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnGoodsAppend.OnClick(Self);
  end;
end;

procedure TBM311.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM311.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with grdMain do begin
    if Length(Cells[1, 1]) = 0 then begin
      CanClose := True;
    end else begin
      if Application.MessageBox('자료가 남아있습니다'+#13+#13+'그래도 닫고 싶으시면  확인 버튼을 누르십시요', '확인', MB_OKCANCEL)= IDOK then begin
        CanClose := True;
      end else begin
        CanClose := False;
      end;
    end;
  end;
end;

procedure TBM311.FormCreate(Sender: TObject);
begin
  dtpRegDate.Date := Now();

  grdMain.HideColumns(11, 30);
  grdFind.HideColumns(11, 20);
end;

procedure TBM311.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F7 : btnCancelClick(Self);
    VK_F8 : btnRegistClick(Self);
    VK_F9 : btnCloseClick(Self);
  end;
end;

procedure TBM311.FormShow(Sender: TObject);
begin
  if Length(Trim(edtFindBizCode.Text)) <> 0 then begin
    edtFindBizName.ReadOnly := True;
    DataFetch(R_Return_No);
    edtFindGoods.SetFocus;
  end else begin
    dtpRegDate.Date := Now();
    edtFindBizName.ReadOnly := False;
    edtFindBizName.Clear;
    edtFindBizCode.Clear;
    edtFindBizName.SetFocus;
  end;
  xBizChangeFlag := 'N';
end;

procedure TBM311.frxReport1GetValue(const VarName: string; var Value: Variant);
var
  tmpBranchCode, S_Minus : string;
  hN : Extended;
begin
  with grdMain do begin
    hN := Floats[9, RowCount-1];
    if hN > 0 then
      S_Minus :=''
    else begin
      S_Minus :='-';
    end;
    hN := ABS(hN);
    if CompareText(VarName, 'totalsum') = 0 then
      Value := '  합 계 : ' + S_Minus+NumberToHangle(hN)+' 원' + ' ' + '(\' + Cells[9, RowCount-1]+' 원)' + '     '
             + ' 부수 : ' + Cells[8, RowCount-1]+' 부';
    if CompareText(VarName, 'page1') = 0 then Value := 'Page ' + CurrentPage + ' of ' + TotalPage;

    try
      SQLText := 'select * from bizde '
            + 'where BranchCode = ''' + MainForm.UserBranchCode + ''' '
            + '  and BizCode = ''' + edtFindBizCode.Text + ''' ';
      with dm1.OraQuery1 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          tmpBranchCode := fieldbyname('order_branch').asstring;
        end else begin
          tmpBranchCode := MainForm.UserBranchCode;
        end;
      end;
      SQLText := 'select * from Branch where BranchCode = ''' + tmpBranchCode + '''';
      with dm1.OraQuery1 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if CompareText(VarName, 'branchname') = 0 then Value := FieldByName('Name').AsString;
        if CompareText(VarName, 'branchceo') = 0 then Value := FieldByName('Ceo').AsString;
        if CompareText(VarName, 'branchbizno') = 0 then
          Value := Copy(FieldByName('Biz_No').AsString,1,3) + '-'
                 + Copy(FieldByName('Biz_No').AsString,4,2) + '-'
                 + Copy(FieldByName('Biz_No').AsString,6,5);
        if CompareText(VarName, 'branchaddr') = 0 then Value := FieldByName('Addr').AsString;
        if CompareText(VarName, 'branchtel') = 0 then Value := FieldByName('Tel').AsString;
        if CompareText(VarName, 'branchfax') = 0 then Value := FieldByName('Fax').AsString;
      end;

      with grdMain, dm1.OraQuery1 do begin
        if CompareText(VarName, 'regdate') = 0 then Value := '등록일자 : ' + HFormatDate(dtpRegDate.Date);
        if CompareText(VarName, 'bizname') = 0 then Value := edtFindBizName.Text;
        if CompareText(VarName, 'returnno') = 0 then Value := '전표번호 : ' + R_Return_No;

        SQLText := 'select bd.tel1, bd.fax, nvl(t.name,'''') as transname '
              + ' from bizde bd, trans t '
              + ' where bd.transback = t.transcode(+) '
              + '   and bd.branchCode =''' + MainForm.UserBranchCode + ''' '
              + '   and bd.bizCode = ''' + edtFindBizCode.Text + ''' ';
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if CompareText(VarName, 'biztel') = 0 then Value := '전화번호 : ' + FieldByName('tel1').AsString
                                                          + '      '
                                                          + '팩스번호 : ' + FieldByName('fax').AsString;
        if CompareText(VarName, 'transname') = 0 then Value := FieldByName('transname').AsString;
      end;
    finally
      if CompareText(VarName, 'printdate') = 0 then Value := '출력일자 : ' + HFormatDate(now);
      SQLText := 'select * from employeemanage where emp_no = ''' + MainForm.UserCode + '''';
      with dm1.OraQuery7 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if CompareText(VarName, 'printemp') = 0 then Value := '출력담당 : ' + Trim(FieldByName('Name').AsString);
      end;
    end;
  end;

  if CompareText(VarName, 'no011') = 0 then Value := StringArray[0][0];
  if CompareText(VarName, 'no021') = 0 then Value := StringArray[0][1];
  if CompareText(VarName, 'no031') = 0 then Value := StringArray[0][2];
  if CompareText(VarName, 'no041') = 0 then Value := StringArray[0][3];
  if CompareText(VarName, 'no051') = 0 then Value := StringArray[0][4];
  if CompareText(VarName, 'no061') = 0 then Value := StringArray[0][5];
  if CompareText(VarName, 'no071') = 0 then Value := StringArray[0][6];
  if CompareText(VarName, 'no081') = 0 then Value := StringArray[0][7];
  if CompareText(VarName, 'no091') = 0 then Value := StringArray[0][8];
  if CompareText(VarName, 'no101') = 0 then Value := StringArray[0][9];
  if CompareText(VarName, 'no111') = 0 then Value := StringArray[0][10];
  if CompareText(VarName, 'no121') = 0 then Value := StringArray[0][11];
  if CompareText(VarName, 'no131') = 0 then Value := StringArray[0][12];
  if CompareText(VarName, 'no141') = 0 then Value := StringArray[0][13];
  if CompareText(VarName, 'no151') = 0 then Value := StringArray[0][14];

  if CompareText(VarName, 'name011') = 0 then Value := StringArray[1][0];
  if CompareText(VarName, 'name021') = 0 then Value := StringArray[1][1];
  if CompareText(VarName, 'name031') = 0 then Value := StringArray[1][2];
  if CompareText(VarName, 'name041') = 0 then Value := StringArray[1][3];
  if CompareText(VarName, 'name051') = 0 then Value := StringArray[1][4];
  if CompareText(VarName, 'name061') = 0 then Value := StringArray[1][5];
  if CompareText(VarName, 'name071') = 0 then Value := StringArray[1][6];
  if CompareText(VarName, 'name081') = 0 then Value := StringArray[1][7];
  if CompareText(VarName, 'name091') = 0 then Value := StringArray[1][8];
  if CompareText(VarName, 'name101') = 0 then Value := StringArray[1][9];
  if CompareText(VarName, 'name111') = 0 then Value := StringArray[1][10];
  if CompareText(VarName, 'name121') = 0 then Value := StringArray[1][11];
  if CompareText(VarName, 'name131') = 0 then Value := StringArray[1][12];
  if CompareText(VarName, 'name141') = 0 then Value := StringArray[1][13];
  if CompareText(VarName, 'name151') = 0 then Value := StringArray[1][14];

  if CompareText(VarName, 'pub011') = 0 then Value := StringArray[2][0];
  if CompareText(VarName, 'pub021') = 0 then Value := StringArray[2][1];
  if CompareText(VarName, 'pub031') = 0 then Value := StringArray[2][2];
  if CompareText(VarName, 'pub041') = 0 then Value := StringArray[2][3];
  if CompareText(VarName, 'pub051') = 0 then Value := StringArray[2][4];
  if CompareText(VarName, 'pub061') = 0 then Value := StringArray[2][5];
  if CompareText(VarName, 'pub071') = 0 then Value := StringArray[2][6];
  if CompareText(VarName, 'pub081') = 0 then Value := StringArray[2][7];
  if CompareText(VarName, 'pub091') = 0 then Value := StringArray[2][8];
  if CompareText(VarName, 'pub101') = 0 then Value := StringArray[2][9];
  if CompareText(VarName, 'pub111') = 0 then Value := StringArray[2][10];
  if CompareText(VarName, 'pub121') = 0 then Value := StringArray[2][11];
  if CompareText(VarName, 'pub131') = 0 then Value := StringArray[2][12];
  if CompareText(VarName, 'pub141') = 0 then Value := StringArray[2][13];
  if CompareText(VarName, 'pub151') = 0 then Value := StringArray[2][14];

  if CompareText(VarName, 'price011') = 0 then Value := StringArray[3][0];
  if CompareText(VarName, 'price021') = 0 then Value := StringArray[3][1];
  if CompareText(VarName, 'price031') = 0 then Value := StringArray[3][2];
  if CompareText(VarName, 'price041') = 0 then Value := StringArray[3][3];
  if CompareText(VarName, 'price051') = 0 then Value := StringArray[3][4];
  if CompareText(VarName, 'price061') = 0 then Value := StringArray[3][5];
  if CompareText(VarName, 'price071') = 0 then Value := StringArray[3][6];
  if CompareText(VarName, 'price081') = 0 then Value := StringArray[3][7];
  if CompareText(VarName, 'price091') = 0 then Value := StringArray[3][8];
  if CompareText(VarName, 'price101') = 0 then Value := StringArray[3][9];
  if CompareText(VarName, 'price111') = 0 then Value := StringArray[3][10];
  if CompareText(VarName, 'price121') = 0 then Value := StringArray[3][11];
  if CompareText(VarName, 'price131') = 0 then Value := StringArray[3][12];
  if CompareText(VarName, 'price141') = 0 then Value := StringArray[3][13];
  if CompareText(VarName, 'price151') = 0 then Value := StringArray[3][14];

  if CompareText(VarName, 'rate011') = 0 then Value := StringArray[4][0];
  if CompareText(VarName, 'rate021') = 0 then Value := StringArray[4][1];
  if CompareText(VarName, 'rate031') = 0 then Value := StringArray[4][2];
  if CompareText(VarName, 'rate041') = 0 then Value := StringArray[4][3];
  if CompareText(VarName, 'rate051') = 0 then Value := StringArray[4][4];
  if CompareText(VarName, 'rate061') = 0 then Value := StringArray[4][5];
  if CompareText(VarName, 'rate071') = 0 then Value := StringArray[4][6];
  if CompareText(VarName, 'rate081') = 0 then Value := StringArray[4][7];
  if CompareText(VarName, 'rate091') = 0 then Value := StringArray[4][8];
  if CompareText(VarName, 'rate101') = 0 then Value := StringArray[4][9];
  if CompareText(VarName, 'rate111') = 0 then Value := StringArray[4][10];
  if CompareText(VarName, 'rate121') = 0 then Value := StringArray[4][11];
  if CompareText(VarName, 'rate131') = 0 then Value := StringArray[4][12];
  if CompareText(VarName, 'rate141') = 0 then Value := StringArray[4][13];
  if CompareText(VarName, 'rate151') = 0 then Value := StringArray[4][14];

  if CompareText(VarName, 'cost011') = 0 then Value := StringArray[5][0];
  if CompareText(VarName, 'cost021') = 0 then Value := StringArray[5][1];
  if CompareText(VarName, 'cost031') = 0 then Value := StringArray[5][2];
  if CompareText(VarName, 'cost041') = 0 then Value := StringArray[5][3];
  if CompareText(VarName, 'cost051') = 0 then Value := StringArray[5][4];
  if CompareText(VarName, 'cost061') = 0 then Value := StringArray[5][5];
  if CompareText(VarName, 'cost071') = 0 then Value := StringArray[5][6];
  if CompareText(VarName, 'cost081') = 0 then Value := StringArray[5][7];
  if CompareText(VarName, 'cost091') = 0 then Value := StringArray[5][8];
  if CompareText(VarName, 'cost101') = 0 then Value := StringArray[5][9];
  if CompareText(VarName, 'cost111') = 0 then Value := StringArray[5][10];
  if CompareText(VarName, 'cost121') = 0 then Value := StringArray[5][11];
  if CompareText(VarName, 'cost131') = 0 then Value := StringArray[5][12];
  if CompareText(VarName, 'cost141') = 0 then Value := StringArray[5][13];
  if CompareText(VarName, 'cost151') = 0 then Value := StringArray[5][14];

  if CompareText(VarName, 'quty011') = 0 then Value := StringArray[6][0];
  if CompareText(VarName, 'quty021') = 0 then Value := StringArray[6][1];
  if CompareText(VarName, 'quty031') = 0 then Value := StringArray[6][2];
  if CompareText(VarName, 'quty041') = 0 then Value := StringArray[6][3];
  if CompareText(VarName, 'quty051') = 0 then Value := StringArray[6][4];
  if CompareText(VarName, 'quty061') = 0 then Value := StringArray[6][5];
  if CompareText(VarName, 'quty071') = 0 then Value := StringArray[6][6];
  if CompareText(VarName, 'quty081') = 0 then Value := StringArray[6][7];
  if CompareText(VarName, 'quty091') = 0 then Value := StringArray[6][8];
  if CompareText(VarName, 'quty101') = 0 then Value := StringArray[6][9];
  if CompareText(VarName, 'quty111') = 0 then Value := StringArray[6][10];
  if CompareText(VarName, 'quty121') = 0 then Value := StringArray[6][11];
  if CompareText(VarName, 'quty131') = 0 then Value := StringArray[6][12];
  if CompareText(VarName, 'quty141') = 0 then Value := StringArray[6][13];
  if CompareText(VarName, 'quty151') = 0 then Value := StringArray[6][14];

  if CompareText(VarName, 'money011') = 0 then Value := StringArray[7][0];
  if CompareText(VarName, 'money021') = 0 then Value := StringArray[7][1];
  if CompareText(VarName, 'money031') = 0 then Value := StringArray[7][2];
  if CompareText(VarName, 'money041') = 0 then Value := StringArray[7][3];
  if CompareText(VarName, 'money051') = 0 then Value := StringArray[7][4];
  if CompareText(VarName, 'money061') = 0 then Value := StringArray[7][5];
  if CompareText(VarName, 'money071') = 0 then Value := StringArray[7][6];
  if CompareText(VarName, 'money081') = 0 then Value := StringArray[7][7];
  if CompareText(VarName, 'money091') = 0 then Value := StringArray[7][8];
  if CompareText(VarName, 'money101') = 0 then Value := StringArray[7][9];
  if CompareText(VarName, 'money111') = 0 then Value := StringArray[7][10];
  if CompareText(VarName, 'money121') = 0 then Value := StringArray[7][11];
  if CompareText(VarName, 'money131') = 0 then Value := StringArray[7][12];
  if CompareText(VarName, 'money141') = 0 then Value := StringArray[7][13];
  if CompareText(VarName, 'money151') = 0 then Value := StringArray[7][14];

  if CompareText(VarName, 'qutysum1') = 0 then Value := Add_Comma(FloatToStr(Sub_1));
  if CompareText(VarName, 'moneysum1') = 0 then Value := Add_Comma(FloatToStr(Sub_2));
  if CompareText(VarName, 'qutytot1') = 0 then Value := Add_Comma(FloatToStr(Tot_1));
  if CompareText(VarName, 'moneytot1') = 0 then Value := Add_Comma(FloatToStr(Tot_2));
end;

procedure TBM311.GoodsAppend(iRow: integer);
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;
  with grdFind  do begin
    if (Cells[10, Row] = '0') or (Cells[10, Row] = '') then begin
      Application.MessageBox('수량을 정확하게 입력하여 주십시요',ddcaution,mb_ok);
      Exit;
    end;
    if (edtFindBizCode.Text <> Cells[12, Row]) then begin
      if Application.MessageBox('반품처와 매입처가 다른 도서입니다.'+#13+'그래도 추가 하고 싶으시면 확인버튼을 누르십시요',ddcaution,mb_OkCancel) = idCancel then begin
        Screen.Cursor := crDefault;
        Exit;
      end;
    end;

    for i := 1 to grdMain.RowCount-2 do begin
      if (grdMain.Cells[11, i] = Cells[11, row]) and
         (grdMain.Cells[6, i] = Cells[7, row]) and
         (grdMain.Cells[13, i] = Cells[13, row]) then begin
        if Application.MessageBox('도서명,매입률이 일치하는 도서가 존재합니다 '+#13+#13+
                                  '추가하고 싶으시면 확인버튼을 누르십시요',ddcaution,mb_OkCancel) = IDcancel then begin
          grdMain.Row := i;
          grdMain.SetFocus;
          Screen.Cursor := crDefault;
          Exit;
        end;
      end;
    end;

    if (grdMain.RowCount = 3) and (grdMain.Cells[0, 1] = '') then
    else begin
      grdMain.RowCount := grdMain.RowCount+1;
    end;
    grdMain.BeginUpdate;
    grdMain.Cells[0, grdMain.RowCount-2] := IntToStr(grdMain.RowCount-2);
    grdMain.Cells[1, grdMain.RowCount-2] := Cells[1, row];
    grdMain.Cells[2, grdMain.RowCount-2] := Cells[2, row];
    grdMain.Cells[3, grdMain.RowCount-2] := Cells[3, row];
    grdMain.Cells[4, grdMain.RowCount-2] := Cells[6, row];
    grdMain.Floats[5,grdMain.RowCount-2] := Floats[15,row];
    grdMain.Cells[6, grdMain.RowCount-2] := Cells[7, row];
    grdMain.Floats[7,grdMain.RowCount-2] := Floats[16,row];
    grdMain.Floats[8,grdMain.RowCount-2] := Floats[10,row];
    grdMain.Floats[9,grdMain.RowCount-2] := Floats[10,row] * Floats[16,row];
    grdMain.AddButton(10, grdMain.RowCount-2, 32, 19, '삭제', AdvGrid.haCenter, AdvGrid.vaCenter);

    grdMain.Cells[11,grdMain.RowCount-2] := Cells[11, row];
    grdMain.Cells[12,grdMain.RowCount-2] := Cells[12, row];
    grdMain.Cells[13,grdMain.RowCount-2] := Cells[13, row];
    grdMain.Cells[14,grdMain.RowCount-2] := '1';
    grdMain.Cells[15,grdMain.RowCount-2] := Cells[15, row];
    grdMain.Cells[16,grdMain.RowCount-2] := Cells[16, row];
    grdMain.Cells[17,grdMain.RowCount-2] := '0';  //--신규:0, 기존:1
    grdMain.Cells[18,grdMain.RowCount-2] := IntToStr(grdMain.RowCount-2);
    grdMain.EndUpdate;
    UpdateSum;
    grdMain.Row := grdMain.RowCount-2;
    grdMain.SetFocus;
  end;
  edtFindGoods.Clear;
  edtFindGoods.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TBM311.GoodsAppendDirect(iRow: integer);
var
  i : integer;
begin
  if (edtFindBizCode.Text <> dm1.OraQuery3.FieldByName('bizcode').AsString) then begin
    if Application.MessageBox('반품처와 매입처가 다른 도서입니다.'+#13+'그래도 추가 하고 싶으시면 확인버튼을 누르십시요',ddcaution,mb_OkCancel) = idCancel then begin
      Screen.Cursor := crDefault;
      Exit;
    end;
  end;
  {
  for i := 1 to grdMain.RowCount-2 do begin
    if (grdMain.Cells[12, i] = dm1.OraQuery3.FieldByName('bizcode').AsString) and
       (grdMain.Cells[11, i] = dm1.OraQuery3.FieldByName('goodscode').AsString) and
       (grdMain.Floats[6, i] = dm1.OraQuery3.FieldByName('buy_rate').AsCurrency) and
       (grdMain.Cells[13, i] = dm1.OraQuery3.FieldByName('buydiv_flag').AsString) then begin
      grdMain.Row := i;
      grdMain.BeginUpdate;
      grdMain.Floats[8,grdMain.Row] := grdMain.Floats[8,grdMain.Row] + 1;
      grdMain.Floats[9,grdMain.Row] := grdMain.Floats[7, grdMain.Row] * grdMain.Floats[8, grdMain.Row];
      grdMain.EndUpdate;

      UpdateSum;
      grdMain.SetFocus;

      edtFindGoods.Clear;
      edtFindGoods.SetFocus;
      Exit;
    end;
  end;
  }
  if (grdMain.RowCount = 3) and (grdMain.Cells[0, 1] = '') then
    //--
  else begin
    grdMain.RowCount := grdMain.RowCount+1;
  end;

  with dm1.OraQuery3 do begin
  grdMain.BeginUpdate;
  grdMain.Cells[0, grdMain.RowCount-2] := IntToStr(grdMain.RowCount-2);
  grdMain.Cells[1, grdMain.RowCount-2] := FieldByName('goodsname').AsString;
  grdMain.Cells[2, grdMain.RowCount-2] := FieldByName('pubname').AsString;
  grdMain.Cells[3, grdMain.RowCount-2] := FieldByName('writer').AsString;
  grdMain.Cells[4, grdMain.RowCount-2] := FieldByName('buydiv_text').AsString;
  grdMain.Floats[5,grdMain.RowCount-2] := FieldByName('price').AsCurrency;
  grdMain.Floats[6,grdMain.RowCount-2] := FieldByName('buy_rate').AsCurrency;
  grdMain.Floats[7,grdMain.RowCount-2] := grdMain.Floats[5, grdMain.RowCount-2] * grdMain.Floats[6, grdMain.RowCount-2] * 0.01;
  grdMain.Floats[8,grdMain.RowCount-2] := 1;
  grdMain.Floats[9,grdMain.RowCount-2] := grdMain.Floats[7, grdMain.RowCount-2] * grdMain.Floats[8, grdMain.RowCount-2];
  grdMain.AddButton(10, grdMain.RowCount-2, 32, 19, '삭제', AdvGrid.haCenter, AdvGrid.vaCenter);

  grdMain.Cells[11, grdMain.RowCount-2] := FieldByName('goodscode').AsString;
  grdMain.Cells[12, grdMain.RowCount-2] := FieldByName('bizcode').AsString;
  grdMain.Cells[13, grdMain.RowCount-2] := FieldByName('buydiv_flag').AsString;
  grdMain.Cells[14, grdMain.RowCount-2] := '1';
  grdMain.Floats[15,grdMain.RowCount-2] := FieldByName('price').AsCurrency;
  grdMain.Floats[16,grdMain.RowCount-2] := grdMain.Floats[7,grdMain.RowCount-2];
  grdMain.Cells[17, grdMain.RowCount-2] := '0';  //--신규:0, 기존:1
  grdMain.Cells[18, grdMain.RowCount-2] := IntToStr(grdMain.RowCount-2);
  grdMain.EndUpdate;

  UpdateSum;
  grdMain.Row := grdMain.RowCount-2;
  grdMain.SetFocus;
  end;

  edtFindGoods.Clear;
  edtFindGoods.SetFocus;
end;

procedure TBM311.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM311.grdDetailHistoryGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..7]) then HAlign := taCenter;
end;

procedure TBM311.grdFindCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if ACol = 10 then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM311.grdFindCanSort(Sender: TObject; ACol: Integer;
  var DoSort: Boolean);
begin
  if ACol in [1..9] then begin
    DoSort := True;
  end else begin
    DoSort := False;
  end;
end;

procedure TBM311.grdFindCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  with grdFind do begin
    if (ACol = 4) and (ARow <= RowCount-1) then begin
      Floats[15, ARow] := Floats[4, ARow];
      Floats[16, ARow] := Floats[4, ARow] * Floats[7, ARow] * 0.01;
    end;
    if (ACol = 7) and (ARow <= RowCount-1) then begin
      Floats[16, ARow] := Floats[4, ARow] * Floats[7, ARow] * 0.01;
    end;
  end;
end;

procedure TBM311.grdFindClickSort(Sender: TObject; ACol: Integer);
begin
  with grdFind do begin
    UnHideColumns(11, 20);
    SortSettings.Column := ACol;
    QSort;
    HideColumns(11, 20);
    AutoNumberCol(0);
  end;
end;

procedure TBM311.grdFindDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  grdFind.Row := ARow;
  GoodsDetail := TGoodsDetail.Create(self);
  try
    GoodsDetail.xPublicModifyCheck := 'N';
    GoodsDetail.xPublicDetailGoodsCode := grdFind.Cells[11, ARow];
    GoodsDetail.ShowModal;
  finally
    GoodsDetail.Free;
  end;
end;

procedure TBM311.grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ACol = 0) or (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol = 6) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [4, 6..10]) then hAlign := taRightJustify;
end;

procedure TBM311.grdFindGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
     0..6 : AStyle := ssAlphabetic;
    7..10 : AStyle := ssFinancial;
  end;
end;

procedure TBM311.grdFindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    GoodsAppend(grdFind.Row);
    Enter_Key(Sender, Key);
  end;
end;

procedure TBM311.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
var
  iRow : integer;
begin
  grdMain.Row := ARow;
  if Length(grdMain.Cells[1, ARow]) = 0 then Exit;

  with grdMain do begin
    if (R_Return_No <> '') and (Cells[17, Row] = '1') then begin
      if grdReturnDelete.Cells[0, 1] <> '' then grdReturnDelete.AddRow;
      iRow := grdReturnDelete.RowCount-1;
      grdReturnDelete.Update;
      grdReturnDelete.Cells[0, iRow] := MainForm.UserBranchCode;
      grdReturnDelete.Cells[1, iRow] := R_Return_No;
      grdReturnDelete.Cells[2, iRow] := Cells[18, Row];
      grdReturnDelete.Cells[3, iRow] := Cells[11, Row];
      grdReturnDelete.EndUpdate;
    end;
    grdMain.SelectRows(ARow, 1);
    if Trim(SelectedText()) <> '' then begin
      ClearRows(ARow, 1);
      if RowCount > 3 then begin
        RemoveSelectedRows;
        AutoNumberCol(0);
      end;
    end;

    UpdateSum;
  end;
end;

procedure TBM311.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ACol in [8, 10]) and ((ARow > 0) and (ARow <= grdMain.RowCount-1)) then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM311.grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  UpdateSum;
end;

procedure TBM311.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 4, 10]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [5..9]) then hAlign := taRightJustify;
end;

procedure TBM311.grdMainKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  with grdMain do begin
    BeginUpdate;
    if Col = 6 then begin
      if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
        Floats[7, Row] := Floats[5, Row] * Floats[6, Row] * 0.01;
        Floats[16,Row] := Floats[7, Row];
        Floats[9, Row] := Floats[7, Row] * Floats[8, Row];
      end;
    end else if Col = 8 then begin
      if Key in [Ord('0')..Ord('9'),VK_NUMPAD0..VK_NUMPAD9,VK_DELETE,VK_BACK] then begin
        Floats[9, Row] := Floats[7, Row] * Floats[8, Row];
      end;
    end;
    EndUpdate;
    UpdateSum;
  end;
end;

procedure TBM311.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM311.UpdateSum;
begin
  with grdMain do begin
    Cells[0, RowCount-1] := '';
    Cells[1, RowCount-1] := '합          계';
    Floats[8,RowCount-1] := ColumnSum(8, 1, RowCount-2);
    Floats[9,RowCount-1] := ColumnSum(9, 1, RowCount-2);
    FloatingFooter.Invalidate;
  end;
end;

procedure TBM311.WMSCANCODE(var message: TMessage);
begin
  edtFindGoods.Clear;
  edtFindGoods.Text := PString(Message.WParam)^;
  DisposeStr(PAnsiString(Message.WParam));
  if Length(edtFindGoods.Text) > 13 then begin
    if Length(edtFindGoods.Text) = 14 then begin
      edtFindGoods.Text := copy(edtFindGoods.Text,2,12);
    end else begin
      edtFindGoods.Text := copy(edtFindGoods.Text,1,13);
    end;
  end;
  btnGoodsAppend.OnClick(Self);
end;

end.
