unit uBM820;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, QRCtrls,
  QuickRpt;

type
  TBM820 = class(TForm)
    TopPanel: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label23: TLabel;
    Label26: TLabel;
    BottomPanel: TPanel;
    btnRegist1: TLMDButton;
    btnClose: TLMDButton;
    grdMain: TAdvStringGrid;
    Label2: TLabel;
    Label34: TLabel;
    edtFindPubName: TEdit;
    btnFind: TLMDButton;
    btnGoodsAppend: TLMDButton;
    Label4: TLabel;
    edtFindPubCode: TEdit;
    FindPanel: TLMDSimplePanel;
    Label3: TLabel;
    Label54: TLabel;
    grdFind: TAdvStringGrid;
    btnCancel: TLMDButton;
    edtFindGoods: TEdit;
    Label11: TLabel;
    cmbbxBranch: TComboBox;
    Label1: TLabel;
    Label5: TLabel;
    btnRegist2: TLMDButton;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    grdRequest: TAdvStringGrid;
    qreport_out: TQuickRep;
    ColumnHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    qr_no: TQRLabel;
    qr_goodsname: TQRLabel;
    qr_buydiv_flag: TQRLabel;
    qr_buycost: TQRLabel;
    qr_outmoney: TQRLabel;
    qr_outea: TQRLabel;
    qr_specialflag: TQRLabel;
    QRShape20: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    DetailBand1: TQRBand;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    qr_no1: TQRLabel;
    qr_goodsname1: TQRLabel;
    qr_buydiv_flag1: TQRLabel;
    qr_buycost1: TQRLabel;
    qr_outmoney1: TQRLabel;
    qr_outea1: TQRLabel;
    qr_specialflag1: TQRLabel;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    qr_pubname: TQRLabel;
    qr_writer: TQRLabel;
    qr_price: TQRLabel;
    qr_bizname: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel2: TQRLabel;
    qrsys_pageno: TQRSysData;
    QRLabel3: TQRLabel;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape21: TQRShape;
    qr_subsum: TQRLabel;
    qr_subsum_ea: TQRLabel;
    qr_subsum_money: TQRLabel;
    QRShape15: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    qr_totsum: TQRLabel;
    qr_totsum_ea: TQRLabel;
    qr_totsum_money: TQRLabel;
    qr_pageno: TQRLabel;
    qr_outempno2: TQRLabel;
    qr_outempno: TQRLabel;
    TitleBand1: TQRBand;
    qr_title: TQRLabel;
    qr_outbranch: TQRLabel;
    qr_inbranch: TQRLabel;
    qr_outbranch2: TQRLabel;
    qr_inbranch2: TQRLabel;
    qr_outdate: TQRLabel;
    qr_outdate2: TQRLabel;
    qr_chitdate1: TQRLabel;
    qr_chitdate: TQRLabel;
    Label9: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure btnRegist1Click(Sender: TObject);
    procedure edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure btnGoodsAppendClick(Sender: TObject);
    procedure edtFindGoodsKeyPress(Sender: TObject; var Key: Char);
    procedure edtFindPubNameEnter(Sender: TObject);
    procedure grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
    procedure grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure grdMainComboChange(Sender: TObject; ACol, ARow,
      AItemIndex: Integer; ASelection: string);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdFindKeyPress(Sender: TObject; var Key: Char);
    procedure btnCancelClick(Sender: TObject);
    procedure cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
    procedure grdFindGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure grdFindDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: string; var Valid: Boolean);
    procedure grdMainEnter(Sender: TObject);
    procedure btnRegist2Click(Sender: TObject);
    procedure cmbbxBranchChange(Sender: TObject);
    procedure grdRequestGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure qreport_outAfterPrint(Sender: TObject);
    procedure qreport_outBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure qreport_outNeedData(Sender: TObject; var MoreData: Boolean);
    procedure qreport_outStartPage(Sender: TCustomQuickRep);
  private
    { Private declarations }
    xCancelFlag, xIntraNo : string;
    subsum_ea, subsum_money, totsum_ea, totsum_money : currency;
    procedure WMSCANCODE(var message: TMessage); message WM_SCANCODE;
    procedure RightMessage(var message: TMessage); message WM_Right;
    procedure AppendIntrade(kind : integer);
    procedure Print_OutList;
  public
    { Public declarations }
  end;

var
  BM820: TBM820;
  SQLText : string;
  qr_chit_date : string;
  r_row_inc:integer = 0;
  line_count:integer = 0;
  const pageline_count = 19;
  const pageline_count_2 = 23;
  const reqpageline_count = 23;
  const reqpageline_count_2 = 26;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, GUnit_4, uDataUnit, uPubFind1;

procedure TBM820.AppendIntrade(kind: integer);
var
  i, istoday_wait : integer;
  commit_tea, sellout_tea, cashbuy_tea : Extended;
  commit_tmoney, sellout_tmoney, cashbuy_tmoney : Extended;
  xChitDate, xPutOutDate, xSpecialFlag : string;
begin
  xIntraNo := '';
  xChitDate := '';

  if grdMain.Cells[1, 1] = '' then begin
    Application.MessageBox('출고할 상품이 없습니다.', '확인', MB_OK);
    grdFind.SetFocus;
    Exit;
  end;

  for i := 1 to grdMain.RowCount-1 do begin
    if grdMain.Cells[12, i] = '' then grdMain.Cells[12, i] := '일반';
  end;

  if kind = 1 then begin
    xPutOutDate := '';
  end else if kind = 2 then begin
    if Application.MessageBox('출고등록을하고 출고명세서를 발행하시겠습니까?', '확인', MB_YESNO) = ID_NO then begin
      if Application.MessageBox('출고명세서를 발행하지 않으면 출고대기로 등록이됩니다.'+#13+#13+'출고명세서를 발행하시겠습니까?', '확인', MB_YESNO) = ID_NO then begin
        kind := 1;
        xPutOutDate := '';
      end else begin
        kind := 2;
        xPutOutDate := FormatDateTime('yyyymmdd', Now());
      end;
    end else begin
      kind := 2;
      xPutOutDate := FormatDateTime('yyyymmdd', Now());
    end;
  end;

  //--summary
  commit_tea := 0;  sellout_tea := 0;  cashbuy_tea := 0;
  commit_tmoney := 0;  sellout_tmoney := 0;  cashbuy_tmoney := 0;

  with grdMain do begin
    for i := 1 to RowCount-1 do begin
      if Cells[17, i] = '1' then begin
        commit_tea := commit_tea + Floats[11, i];
        commit_tmoney := commit_tmoney + (Floats[10, i] * Floats[11, i]);
      end else if (Cells[17, i] = '2') then begin
        sellout_tea := sellout_tea + Floats[11, i];
        sellout_tmoney := sellout_tmoney + (Floats[10, i] * Floats[11, i]);
      end else if (Cells[17, i] = '3') then begin
        cashbuy_tea := cashbuy_tea + Floats[11, i];
        cashbuy_tmoney := cashbuy_tmoney + (Floats[10, i] * Floats[11, i]);
      end;
    end;
  end;

  dm1.OraSession1.StartTransaction;
  try
    with grdMain do begin
      for i := 1 to RowCount-1 do begin
        if Cells[18, i] = '0' then Continue;

        SQLText := 'delete from intradede '
                 + 'where intra_no = ''' + Cells[19, i] + ''' '
                 + '  and goods_index = ' + Cells[21, i] + ' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        SQLText := 'update intrade set ';
        if cells[17, i] = '1' then begin
          SQLText := SQLText
                 + '  commit_tea = commit_tea - ' + FloatToStr(Floats[22,i]) + ', '
                 + '  commit_tmoney = commit_tmoney - ' + FloatToStr(Floats[10,i] * Floats[22,i]) + ' ';
         end else begin
          SQLText := SQLText
                 + ' cashbuy_tea = cashbuy_tea - ' + FloatToStr(Floats[22,i]) + ', '
                 + ' cashbuy_tmoney = cashbuy_tmoney - ' + FloatToStr(Floats[10,i] * floats[22,i]) + ' ';
        end;
        SQLText := SQLText
                 + 'where intra_no = ''' + Cells[19, i] + ''' ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;
    end;

    SQLText := 'delete from intrade '
             + 'where not exists (select * from intradede where intrade.intra_no = intradede.intra_no) ';
    with dm1.OraQuery10 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;

    istoday_wait := 1;

    SQLText := 'select max(intra_no) as now_intrano '
             + 'from intrade '
             + 'where intra_no like ''' + FormatDateTime('yyyymmdd', Now()) + '%'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then
        xIntraNo := FormatDateTime('yyyymmdd', Now()) + '0001'
      else begin
        if FieldByName('now_intrano').asstring = '' then begin
          xIntraNo := FormatDateTime('yyyymmdd', Now()) + '0001';
        end else begin
          xIntraNo := FormatDateTime('yyyymmdd', Now()) + Format('%4.4d', [StrToInt(Copy(FieldByName('now_intrano').AsString, 9, 4))+1]);
        end;
      end;
    end;

    SQLText := 'select max(chit_date) as now_chitdate from intrade where intra_style = ''1'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if (RecordCount <= 0) or (FieldByName('now_chitdate').AsString = '') then begin
        xChitDate := '000000001';
      end else begin
        xChitDate := Format('%9.9d', [FieldByName('now_chitdate').AsInteger + 1]);
      end;
    end;

    qr_chit_date := xChitDate;

    with grdMain do begin
      SQLText := 'insert into intrade (intra_no, chit_date, f_branchcode, t_branchcode, '
               + '  putout_date, out_emp_no, flow_flag, intra_style, commit_tea, commit_tmoney, '
               + '  sellout_tea, sellout_tmoney, cashbuy_tea, cashbuy_tmoney, did_print) '
               + 'values('
               + ' ''' + xIntraNo + ''', '
               + ' ''' + xChitDate + ''', '
               + ' ''' + MainForm.UserBranchCode + ''', '
               + ' ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''', '
               + ' ''' + xPutOutDate + ''', '
               + ' ''' + MainForm.UserCode + ''', '
               + ' ''' + IntToStr(kind) + ''', '
               + ' ''1'', '
               + ' '   + FloatToStr(commit_tea) + ', '
               + ' '   + FloatToStr(commit_tmoney) + ', '
               + ' '   + FloatToStr(sellout_tea) + ', '
               + ' '   + FloatToStr(sellout_tmoney) + ', '
               + ' '   + FloatToStr(cashbuy_tea) + ', '
               + ' '   + FloatToStr(cashbuy_tmoney) + ', '
               + ' ''0'')';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      for i := 1 to RowCount-1 do begin
        if Cells[12, i] = '일반' then begin
          xSpecialFlag := '0';
        end else if Cells[12, i] = '특판' then begin
          xSpecialFlag := '1';
        end;

        SQLText := 'insert into intradede (intra_no, goods_index, goodscode, goods_price, '
                 + '  bizcode, buy_rate, buy_cost, intra_ea, buy_money, buydiv_flag, special_flag) '
                 + 'values('
                 + ' ''' + xIntraNo + ''', '
                 + ' '   + IntToStr(i) + ', '
                 + ' ''' + Cells[15, i] + ''', '
                 + ' '   + FloatToStr(Floats[6, i]) + ', '
                 + ' ''' + Cells[16, i] + ''', '
                 + ' '   + FloatToStr(Floats[9, i]) + ', '
                 + ' '   + FloatToStr(Floats[10,i]) + ', '
                 + ' '   + FloatToStr(Floats[11,i]) + ', '
                 + ' '   + FloatToStr(Floats[10,i] * Floats[11,i]) + ', '
                 + ' ''' + Cells[17, i] + ''', '
                 + ' ''1'')';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        if kind = 2 then begin  //--request change
          SQLText := 'update request set req_yn = ''3'' '
                   + 'where goodscode = ''' + Cells[15, i] + ''' '
                   + '  and special_flag = ''' + xSpecialFlag + ''' '
                   + '  and f_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
                   + '  and t_branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and req_yn = ''2'' ';
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;
      dm1.OraSession1.Commit;
    end;
    if kind = 2 then begin
      Application.MessageBox('상품을 출고등록 하였습니다.'+#13+#13+' 출고명세서가 발행됩니다.', '확인', MB_OK);
      print_outlist;
    end else if kind = 1 then begin
      Application.MessageBox('상품을 대기등록 하였습니다.', '확인', MB_OK);
    end;
    xCancelFlag := 'Y';
    btnCancel.OnClick(Self);
  except
    dm1.OraSession1.Rollback;
    if kind = 2 then begin
      Application.MessageBox('상품 출고등록을 실패하였습니다.', '확인', MB_OK);
    end else if kind = 1 then begin
      Application.MessageBox('상품 대기등록을 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM820.btnCancelClick(Sender: TObject);
begin
  if xCancelFlag = 'N' then begin
    if Application.MessageBox('취소하시겠습니까?', '확인', MB_YESNO)= IDNO then begin
      xCancelFlag := 'N';
      Exit;
    end;
  end;

  GridClear(grdFind);
  grdFind.RowCount := 2;
  GridClear(grdRequest);
  grdRequest.RowCount := 2;
  GridClear(grdMain);
  grdMain.RowCount := 2;

  cmbbxBranch.OnChange(Self);
  edtFindPubName.Clear;
  edtFindPubCode.Clear;
  edtFindGoods.Clear;
  edtFindPubName.SetFocus;
  xCancelFlag := 'N';
end;

procedure TBM820.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM820.btnFindClick(Sender: TObject);
var
  xBarcode : string;
  i: integer;
  codeflag : TCodeFlag;
  goods_code, TargetBranchCode : string;
begin
  if (Length(Trim(edtFindPubCode.Text)) = 0) and (Length(Trim(edtFindGoods.Text)) = 0) then begin
    Application.MessageBox('검색어를 입력하세요.', '확인', MB_OK);
    edtFindGoods.SetFocus;
    Exit;
  end;

  if (grdFind.RowSelectCount > 0) and (grdFind.Cells[0, 1] <> '') then begin
    for i := 1 to grdFind.RowCount-1 do
      if grdFind.IsSelected(0, i) then grdFind.RowSelect[i] := False;
  end;

  Screen.Cursor := crSQLWait;

  GridClear(grdFind);

  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.writer, g.price, '
           + '  g.soldout_flag, g.book_or_not, p.pubcode, p.name as pubname, '
           + '  s.bizcode, z.name as bizname, s.buydiv_flag, s.buy_rate, nvl(s.stock_ea,0) as stock_ea, '
           + '  decode(s.buydiv_flag,''1'',''위탁'',''매절'') as buydiv_kind '
           + 'from goods g, pub p, biz z, '
           + '    (select goodscode, bizcode, buydiv_flag, buy_rate, (commit_ea+cashbuy_ea) as stock_ea '
           + '     from stock '
           + '     where branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '     ) s '
           + 'where g.pubcode = p.pubcode '
           + '  and g.goodscode = s.goodscode '
           + '  and s.bizcode = z.bizcode ';
  if Length(Trim(edtFindPubCode.Text)) <> 0 then begin
    SQLText := SQLText + ' and g.pubcode = ''' + edtFindPubCode.Text + ''' ';
  end;
  if Length(Trim(edtFindGoods.Text)) <> 0 then begin
    xBarcode := Code_Divergence(edtFindGoods.Text, codeflag);
    case codeflag of
      cd_ERROR : begin
                  Screen.Cursor := crDefault;
                  Application.MessageBox('상품코드를 정확히 입력해야 합니다.', '확인', MB_OK);
                  edtFindGoods.SetFocus;
                  Exit;
                 end;
      cd_INBOOK : SQLText := SQLText + ' and g.goodscode = ''' + xBarcode + ''' ';
      cd_MBOOKS : SQLText := SQLText + ' and g.goodscode in ' + xBarcode;
      cd_NAME   : begin
                    SQLText := SQLText + ' and g.name like ''%' + StringReplace(edtFindGoods.Text,'''','''''',[rfReplaceAll]) + '%'' ';
                  end;
      else        SQLText := SQLText + ' and g.barcode = ''' + xBarcode + ''' ';
    end;
  end;
  SQLText := SQLText + 'order by goodsname ';
  with dm1.OraQuery3, grdFind do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0,  i] := IntToStr(i);
        Cells[1,  i] := FieldByName('barcode').AsString;
        Cells[2,  i] := FieldByName('goodsname').AsString;
        Cells[3,  i] := FieldByName('pubname').AsString;
        Cells[4,  i] := FieldByName('writer').AsString;
        Floats[5, i] := FieldByName('price').AsCurrency;
        Cells[6,  i] := FieldByName('bizname').AsString;
        Cells[7,  i] := FieldByName('buydiv_kind').AsString;
        Floats[8, i] := FieldByName('buy_rate').AsCurrency;
        Floats[9, i] := Floats[5, i] * Floats[8, i] * 0.01;
        Floats[10,i] := FieldByName('stock_ea').AsCurrency;

        Cells[12, i] := FieldByName('buydiv_flag').AsString;
        Cells[13, i] := FieldByName('soldout_flag').AsString;
        Cells[14, i] := FieldByName('bizcode').AsString;
        Cells[15, i] := FieldByName('goodscode').AsString;
        Next;
      end;
      EndUpdate;
      Row := 1;
      grdFind.RowSelect[1];
      SetFocus;
    end else begin
      RowCount := 2;
      Application.MessageBox('검색된 자료가 없습니다.', '확인', MB_OK);
      edtFindGoods.SetFocus;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TBM820.btnGoodsAppendClick(Sender: TObject);
var
  i, j, nRow : integer;
  skip : Boolean;
begin
  with grdFind do begin
    if (RowSelectCount > 0) and (Cells[0, 1] <> '') then begin
      for i := 1 to RowCount-1 do begin
        skip := False;
        if IsSelected(0, i) then begin
          RowSelect[i] := False;
          for j := 1 to grdMain.RowCount-1 do begin
            if (Cells[15,i] = grdMain.cells[15,j]) and (Cells[14,i] = grdMain.Cells[16,j]) and
               (cells[12,i] = grdMain.cells[17,j]) and (Cells[8, i] = grdMain.Cells[9, j]) then begin
              grdMain.SelectRange(11, 11, j, j);
              skip := True;
            end;
          end;

          if not(skip) then begin
            if (grdMain.cells[1, 1] = '') then
              grdMain.RowCount := 2
            else begin
              grdMain.RowCount := grdMain.RowCount+1;
            end;
            nRow := grdMain.RowCount-1;
            grdMain.AddButton(0, nRow, 32, 19, '취소', haCenter, vaCenter);
            grdMain.Cells[1,  nRow] := IntToStr(nRow);
            grdMain.Cells[2,  nRow] := Cells[1, i];
            grdMain.Cells[3,  nRow] := Cells[2, i];
            grdMain.Cells[4,  nRow] := Cells[3, i];
            grdMain.Cells[5,  nRow] := Cells[4, i];
            grdMain.Floats[6, nRow] := Floats[5,i];
            grdMain.Cells[7,  nRow] := Cells[6, i];
            grdMain.Cells[8,  nRow] := Cells[7, i];
            grdMain.Floats[9, nRow] := Floats[8,i];
            grdMain.Floats[10,nRow] := Floats[9,i];
            grdMain.Floats[11,nRow] := 1;
            grdMain.Cells[12, nRow] := '일반';

            grdMain.Cells[15, nRow] := Cells[15,i];  //--goodscode
            grdMain.Cells[16, nRow] := Cells[14,i];  //--bizcode
            grdMain.Cells[17, nRow] := Cells[12,i];  //--buydiv_flag
            grdMain.Cells[18, nRow] := '0';  //new adding='0'
          end;
        end;
      end;
    end;

    with grdMain do begin
      for i := 1 to RowCount-1 do RowSelect[i] := False;
      Row := Rowcount-1;
      RowSelect[Row] := True;
      SelectRange(11, 11, Row, Row);
      SetFocus;
    end;
  end;
end;

procedure TBM820.btnRegist1Click(Sender: TObject);
begin
  AppendIntrade(2);
end;

procedure TBM820.btnRegist2Click(Sender: TObject);
begin
  AppendIntrade(1);
end;

procedure TBM820.cmbbxBranchChange(Sender: TObject);
var
  i, n, iRow : integer;
  xOldGoodsCode, xNewGoodsCode : string;
begin
  GridClear(grdRequest);

  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.writer, g.price, '
           + '  p.name as pubname, r.special_flag, r.req_ea, e.name as empname, r.req_date '
           + 'from request r, goods g, pub p, employeemanage e '
           + 'where r.goodscode = g.goodscode '
           + '  and g.pubcode = p.pubcode '
           + '  and r.emp_no = e.emp_no '
           + '  and r.req_yn = ''2'' '
           + '  and r.f_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and r.t_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + 'order by goodsname, writer, goodscode ';
  with dm1.OraQuery3, grdRequest do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        Cells[0, i] := IntToStr(i);
        Cells[1, i] := FieldByName('barcode').AsString;
        Cells[2, i] := FieldByName('goodsname').AsString;
        Cells[3, i] := FieldByName('pubname').AsString;
        Cells[4, i] := FieldByName('writer').AsString;
        Floats[5,i] := FieldByName('price').AsCurrency;
        Floats[6,i] := FieldByName('req_ea').AsInteger;
        Cells[7, i] := FieldByName('empname').AsString;

        Cells[8, i] := FieldByName('goodscode').AsString;
        Cells[9, i] := Copy(FieldByName('req_date').AsString, 1, 4) + '-'
                     + Copy(FieldByName('req_date').AsString, 5, 2) + '-'
                     + Copy(FieldByName('req_date').AsString, 7, 2);
        Cells[10,i] := FieldByName('special_flag').AsString;
        Next;
      end;
      EndUpdate;

      GridClear(grdFind);
      grdFind.RowCount := 2;

      xOldGoodsCode := '';
      for i := 1 to RowCount-1 do begin
        xNewGoodsCode := Cells[8, i];
        if xOldGoodsCode = xNewGoodsCode then Continue;
        xOldGoodsCode := xNewGoodsCode;

        SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.writer, g.price, g.soldout_flag, '
                + '  g.book_or_not, p.pubcode, p.name as pubname, z.name as bizname, z.bizcode, '
                + '  s.buy_rate, decode(s.buydiv_flag,''1'',''위탁'',''매절'') as buydiv_kind, '
                + '  s.buydiv_flag, (s.commit_ea+s.cashbuy_ea) as stock_ea '
                + ' from goods g, pub p, stock s, biz z '
                + ' where s.bizcode = z.bizcode '
                + '   and g.pubcode = p.pubcode '
                + '   and g.goodscode = s.goodscode '
                + '   and s.branchcode = ''' + MainForm.UserBranchCode + ''' '
                + '   and g.goodscode = ''' + xNewGoodsCode + ''' ';
        with dm1.OraQuery6 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount > 0 then begin
            grdFind.BeginUpdate;
            for n := 1 to RecordCount do begin
              if grdFind.Cells[0, 1] <> '' then begin
                iRow := grdFind.RowCount;
                grdFind.RowCount := grdFind.RowCount+1;
              end else begin
                iRow := grdFind.RowCount-1;
              end;
              grdFind.Cells[0,  iRow] := IntToStr(iRow);
              grdFind.Cells[1,  iRow] := FieldByName('barcode').AsString;
              grdFind.Cells[2,  iRow] := FieldByName('goodsname').AsString;
              grdFind.Cells[3,  iRow] := FieldByName('pubname').AsString;
              grdFind.Cells[4,  iRow] := FieldByName('writer').AsString;
              grdFind.Floats[5, iRow] := FieldByName('price').AsCurrency;
              grdFind.Cells[6,  iRow] := FieldByName('bizname').AsString;
              grdFind.Cells[7,  iRow] := FieldByName('buydiv_kind').AsString;
              grdFind.Floats[8, iRow] := FieldByName('buy_rate').AsCurrency;
              grdFind.Floats[9, iRow] := grdFind.Floats[5, iRow] * grdFind.Floats[8, iRow] * 0.01;
              grdFind.Floats[10,iRow] := FieldByName('stock_ea').AsCurrency;

              grdFind.Cells[12, iRow] := FieldByName('buydiv_flag').AsString;
              grdFind.Cells[13, iRow] := FieldByName('soldout_flag').AsString;
              grdFind.Cells[14, iRow] := FieldByName('bizcode').AsString;
              grdFind.Cells[15, iRow] := FieldByName('goodscode').AsString;
              Next;
            end;
            grdFind.EndUpdate;
          end;
        end;
        grdFind.RowSelect[1];
      end;
    end else begin
      RowCount := 2;
    end;
  end;

  //--출고대기등록자료

  GridClear(grdMain);

  SQLText := 'select i.intra_no, i.chit_date, id.goods_index, id.goodscode, id.goods_price, '
           + '  id.bizcode, id.buy_rate, id.buy_cost, id.intra_ea, id.buy_money, id.buydiv_flag, '
           + '  id.special_flag, g.barcode, g.name as goodsname, g.writer, z.name as bizname, p.pubcode, '
           + '  p.name as pubname, decode(id.buydiv_flag,''1'',''위탁'',''매절'') as buydiv_kind '
           + 'from intrade i, intradede id, goods g, biz z, pub p '
           + 'where id.bizcode = z.bizcode '
           + '  and g.pubcode = p.pubcode '
           + '  and id.goodscode = g.goodscode '
           + '  and i.intra_no = id.intra_no '
           + '  and i.f_branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and i.t_branchcode = ''' + IntToStr(Integer(cmbbxBranch.Items.Objects[cmbbxBranch.ItemIndex])) + ''' '
           + '  and i.intra_style = ''1'' '
           + '  and i.flow_flag = ''1'' '
           + 'order by i.intra_no, id.goods_index ';
  with dm1.OraQuery7, grdMain do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount > 0 then begin
      RowCount := RecordCount+1;
      BeginUpdate;
      for i := 1 to RecordCount do begin
        grdMain.AddButton(0, i, 32, 19, '취소', haCenter, vaCenter);
        Cells[1,  i] := IntToStr(i);
        Cells[2,  i] := FieldByName('barcode').AsString;
        Cells[3,  i] := FieldByName('goodsname').AsString;
        Cells[4,  i] := FieldByName('pubname').AsString;
        Cells[5,  i] := FieldByName('writer').AsString;
        Floats[6, i] := FieldByName('goods_price').AsCurrency;
        Cells[7,  i] := FieldByName('bizname').AsString;
        Cells[8,  i] := FieldByName('buydiv_kind').AsString;
        Floats[9, i] := FieldByName('buy_rate').AsCurrency;
        Floats[10,i] := FieldByName('buy_cost').AsCurrency;
        Floats[11,i] := FieldByName('intra_ea').AsCurrency;
        case FieldByName('special_flag').AsInteger of
          0 : Cells[12, i] := '일반';
          1 : Cells[12, i] := '특판';
        end;

        Cells[15, i] := FieldByName('goodscode').AsString;
        Cells[16, i] := FieldByName('bizcode').AsString;
        Cells[17, i] := FieldByName('buydiv_flag').AsString;
        Cells[18, i] := '1';
        Cells[19, i] := FieldByName('intra_no').AsString;
        Cells[20, i] := FieldByName('chit_date').AsString;
        Cells[21, i] := FieldByName('goods_index').AsString;
        Cells[22, i] := FieldByName('intra_ea').AsString;
        Next;
      end;
      EndUpdate;
    end else begin
      RowCount := 2;
    end;
  end;
end;

procedure TBM820.cmbbxBranchKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM820.edtFindPubNameEnter(Sender: TObject);
begin
  edtFindPubName.Clear;
  edtFindPubCode.Clear;
end;

procedure TBM820.edtFindPubNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    if Length(Trim(edtFindPubName.Text)) <> 0  then begin
      SQLText := 'select * from pub where name Like ''' + Trim(edtFindPubName.Text) + '%'' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 1 then begin
          edtFindPubName.Text := FieldByName('name').AsString;
          edtFindPubCode.Text := FieldByName('pubcode').AsString;
        end else begin
          PubFind1 := TPubFind1.Create(Self);
          try
            PubFind1.txtSelectName := edtFindPubName.Text;
            PubFind1.ShowModal;
          finally
            if PubFind1.ModalResult = mrOk then begin
              Self.edtFindPubName.Text := PubFind1.txtSelectName;
              Self.edtFindPubCode.Text := PubFind1.txtSelectCode;
            end else begin
              Self.edtFindPubName.Clear;
              Self.edtFindPubCode.Clear;
            end;
            PubFind1.Free;
          end;
        end;
      end;
    end;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM820.edtFindGoodsKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    btnGoodsAppend.OnClick(Self);
  end;
end;

procedure TBM820.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM820.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdFind.HideColumns(11, 20);
  grdRequest.HideColumns(8, 20);
  grdMain.HideColumns(13, 30);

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

procedure TBM820.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
  end;
end;

procedure TBM820.FormShow(Sender: TObject);
begin
  cmbbxBranch.OnChange(Self);
  edtFindPubName.Clear;
  edtFindPubCode.Clear;
  edtFindGoods.Clear;

  edtFindPubName.SetFocus;
end;

procedure TBM820.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM820.grdFindDblClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  btnGoodsAppend.OnClick(Self);
end;

procedure TBM820.grdFindGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 7, 8]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 9, 10]) then hAlign := taRightJustify;
end;

procedure TBM820.grdFindGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  with grdFind do begin
    if (ARow > 0) and (Length(Cells[11, ARow]) > 0) then begin
      if (Ints[11, ARow] > 0) then begin
        AFont.Color := clRed;
      end else begin
        AFont.Color := clBlack;
      end;
    end;
  end;
end;

procedure TBM820.grdFindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    grdFind.OnDblClickCell(Self, grdFind.Row, grdMain.Col);
  end;
end;

procedure TBM820.grdMainButtonClick(Sender: TObject; ACol, ARow: Integer);
begin
  grdMain.SelectRows(ARow, 1);
  with grdMain do begin
    if Trim(SelectedText()) <> '' then begin
      ClearRows(ARow, 1);
      if RowCount > 2 then begin
        RemoveSelectedRows;
        AutoNumberCol(1);
      end;
    end;
  end;
end;

procedure TBM820.grdMainCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  if (ACol in [11, 12]) and ((ARow > 0) and (ARow <= grdMain.RowCount-1)) then begin
    CanEdit := True;
  end else begin
    CanEdit := False;
  end;
end;

procedure TBM820.grdMainCellValidate(Sender: TObject; ACol, ARow: Integer;
  var Value: string; var Valid: Boolean);
begin
  if (ARow > 0) and (ACol = 11) then begin
    if (Value = '') or (Value = '0') then Value := '1';
    grdMain.BeginUpdate;
    grdMain.Floats[11, ARow] := StrToFloat(Value);
    grdMain.EndUpdate;
  end;
end;

procedure TBM820.grdMainClickSort(Sender: TObject; ACol: Integer);
begin
  with grdMain do begin
    if ACol in [2, 3, 4] then begin
      UnHideColumns(12, 30);
      SortSettings.Column := ACol;
      QSort;
      grdMain.HideColumns(12, 30);
      AutoNumberCol(1);
      Row := 1;
      SetFocus;
    end;
  end;
end;

procedure TBM820.grdMainComboChange(Sender: TObject; ACol, ARow,
  AItemIndex: Integer; ASelection: string);
begin
  with grdMain do begin
    if ACol = 12 then begin
      BeginUpdate;
      if ComboBox.ItemIndex = 0 then begin
        Cells[ACol, ARow] := '일반'
      end else if ComboBox.ItemIndex = 1 then begin
        Cells[ACol, ARow] := '특판'
      end;
      EndUpdate;
      Keybd_Event(VK_Return, 0, 0, 0);
    end;
  end;
end;

procedure TBM820.grdMainEnter(Sender: TObject);
begin
  grdMain.SelectRange(11, 11, grdMain.Row, grdMain.Row);
end;

procedure TBM820.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  vAlign := vtaCenter;
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1, 2, 8, 9, 12]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [6, 10, 11]) then hAlign := taRightJustify;
end;

procedure TBM820.grdMainGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow > 0) and (ACol in [11, 12]) then ABrush.Color := clInfoBk;
end;

procedure TBM820.grdMainGetEditorType(Sender: TObject; ACol, ARow: Integer;
  var AEditor: TEditorType);
begin
  if (ARow > 0) and (ACol = 11) then AEditor := edFloat;
  if (ARow > 0) and (ACol = 12) then begin
    AEditor := edComboList;
    with grdMain do begin
      ClearComboString();
      Combobox.Items.Add('일반');
      Combobox.Items.Add('특판');
      Combobox.ItemIndex := 0;
    end;
  end;
end;

procedure TBM820.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
         0 : AStyle := ssAlphabetic;
         1 : AStyle := ssAlphaNumeric;
      2..5 : AStyle := ssAlphabetic;
         6 : AStyle := ssAlphaNumeric;
         7 : AStyle := ssAlphabetic;
         8 : AStyle := ssAlphaNumeric;
     9..11 : AStyle := ssAlphabetic;
        12 : AStyle := ssAlphaNumeric;
  end;
end;

procedure TBM820.grdRequestGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  if (ARow = 0) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 1]) then hAlign := taCenter;
  if (ARow > 0) and (ACol in [5, 6]) then hAlign := taRightJustify;
end;

procedure TBM820.Print_OutList;
begin
  qreport_out.print();

  dm1.OraSession1.StartTransaction;
  try
    SQLText := 'update intrade set did_print = ''1'', '
             + '  putout_date = ''' + formatdatetime('yyyymmdd', now()) + ''' '
             + 'where intra_no = ''' + xIntraNo + ''' '
             + '  and flow_flag = ''2'' '
             + '  and did_print = ''0'' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      ExecSQL;
    end;
    dm1.OraSession1.Commit;
  except
    dm1.OraSession1.Rollback;
  end;
end;

procedure TBM820.qreport_outAfterPrint(Sender: TObject);
begin
  qr_chit_date := '';
end;

procedure TBM820.qreport_outBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  subsum_ea := 0;   subsum_money := 0;
  totsum_ea := 0;   totsum_money := 0;
  r_row_inc := 0;

  SQLText := 'select name from branch where branchcode = ''' + MainForm.UserBranchCode + '''';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;
  qr_outbranch2.Caption := dm1.OraQuery6.fieldbyname('name').asstring;
  qr_inbranch2.Caption := cmbbxBranch.Items[cmbbxBranch.ItemIndex];

  SQLText := 'select name from employeemanage where emp_no = ''' + MainForm.UserCode + '''';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;
  qr_outempno2.Caption := dm1.OraQuery6.fieldbyname('name').asstring;
  qr_outdate2.Caption := formatdatetime('yyyy', now())+'년 '
                       + formatdatetime('mm', now())+ '월 ' + formatdatetime('dd', now())+'일';
  qr_chitdate1.Caption := qr_chit_date;
end;

procedure TBM820.qreport_outNeedData(Sender: TObject; var MoreData: Boolean);
begin
  if (r_row_inc <= grdMain.RowCount-2) then
    moredata := true
  else if (qreport_out.PageNumber = 1) then begin
    if (line_count mod pageline_count = 0) then
      moredata := false
    else begin
      moredata := true;
    end;
  end else if (qreport_out.PageNumber > 1) then begin
    if (line_count mod pageline_count_2 = 0) then
      moredata := false
    else begin
      moredata := true;
    end;
  end;
  if moredata then begin
    with grdMain do begin
      if (r_row_inc > grdMain.RowCount-2) then begin
        qr_no1.Caption := '';
        qr_goodsname1.Caption := '';
        qr_pubname.Caption := '';
        qr_writer.Caption := '';
        qr_price.Caption := '';
        qr_bizname.Caption := '';
        qr_buydiv_flag1.Caption := '';
        qr_buycost1.Caption := '';
        qr_outea1.Caption := '';
        qr_outmoney1.Caption := '';
        qr_specialflag1.Caption := '';
      end else begin
        qr_no1.Caption := cells[0, r_row_inc+1];
        qr_goodsname1.Caption := cells[1, r_row_inc+1];
        qr_pubname.Caption := Cells[19, r_row_inc+1];
        qr_writer.Caption := Cells[21, r_row_inc+1];
        qr_price.Caption := cells[2, r_row_inc+1];
        qr_bizname.Caption := Cells[20, r_row_inc+1];
        qr_buydiv_flag1.Caption := cells[3, r_row_inc+1];
        qr_buycost1.Caption := cells[7, r_row_inc+1];
        qr_outea1.Caption := cells[5, r_row_inc+1];
        qr_outmoney1.Caption := cells[18, r_row_inc+1];
        qr_specialflag1.Caption := cells[6, r_row_inc+1];
      end;
    end;
  end;
end;

procedure TBM820.qreport_outStartPage(Sender: TCustomQuickRep);
begin
  line_count := 0;
end;

procedure TBM820.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist1, btnRegist2]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM820.WMSCANCODE(var message: TMessage);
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
