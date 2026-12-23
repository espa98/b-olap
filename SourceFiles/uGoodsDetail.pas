unit uGoodsDetail;

interface

uses
  GUnit,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, LMDControl, Data.DB,
  LMDCustomControl, LMDCustomPanel, LMDCustomBevelPanel, LMDSimplePanel,
  Vcl.Grids, AdvObj, BaseGrid, AdvGrid, LMDCustomStatusBar, LMDStatusBar,
  Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.Buttons;

type
  TGoodsDetail = class(TForm)
    LMDStatusBar1: TLMDStatusBar;
    Detail1Panel: TLMDSimplePanel;
    Label44: TLabel;
    lblDetailCaption: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label18: TLabel;
    Shape1: TShape;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    btnDetailHistoryRetry: TSpeedButton;
    Label36: TLabel;
    Shape4: TShape;
    edtDetailBarCode: TEdit;
    edtDetailGoodsName: TEdit;
    Panel9: TPanel;
    btnDetail1Close: TButton;
    btnDetailModify: TButton;
    btnDetailCancel: TButton;
    edtDetailPubName: TEdit;
    edtDetailWriter: TEdit;
    edtDetailGoodsCode: TEdit;
    edtDetailTranslator: TEdit;
    edtDetailPrice: TEdit;
    edtDetailOncate1Name: TEdit;
    edtDetailLocateName: TEdit;
    edtDetailPubDate: TEdit;
    edtDetailRegDate: TEdit;
    edtDetailOncate2Name: TEdit;
    edtDetailPubCode: TEdit;
    edtDetailOncate1Code: TEdit;
    edtDetailOncate2Code: TEdit;
    edtDetailSoldOut_Flag: TEdit;
    edtDetailLocateCode: TEdit;
    edtDetailRealPrice: TEdit;
    edtDetailMainBizName: TEdit;
    edtDetailMainBizCode: TEdit;
    edtDetailModDate: TEdit;
    edtDetailFirstBuy: TEdit;
    edtDetailFirstReturn: TEdit;
    edtDetailFirstSale: TEdit;
    edtDetailLastOrderName: TEdit;
    edtDetailLastBuy: TEdit;
    edtDetailLastReturn: TEdit;
    edtDetailLastSale: TEdit;
    edtDetailOrderRate: TEdit;
    edtDetailLastOrderCode: TEdit;
    grdDetailStock: TAdvStringGrid;
    chkbxDetailStockZero: TCheckBox;
    grdDetailHistory: TAdvStringGrid;
    dtpDetailFromDate: TDateTimePicker;
    dtpDetailToDate: TDateTimePicker;
    cmbbxDetailSoldOut_Flag: TComboBox;
    lstbxDetailOncate2Name: TListBox;
    lstbxDetailOncate1Name: TListBox;
    lstbxDetailPubName: TListBox;
    lstbxDetailLocateName: TListBox;
    combxKind: TComboBox;
    procedure edtDetailBarCodeExit(Sender: TObject);
    procedure edtDetailBarCodeKeyPress(Sender: TObject; var Key: Char);
    procedure edtDetailPubNameChange(Sender: TObject);
    procedure edtDetailPubNameEnter(Sender: TObject);
    procedure edtDetailPubNameExit(Sender: TObject);
    procedure edtDetailPubNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lstbxDetailPubNameDblClick(Sender: TObject);
    procedure lstbxDetailPubNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtDetailPriceExit(Sender: TObject);
    procedure edtDetailRealPriceExit(Sender: TObject);
    procedure edtDetailOncate1NameChange(Sender: TObject);
    procedure edtDetailOncate1NameEnter(Sender: TObject);
    procedure edtDetailOncate1NameExit(Sender: TObject);
    procedure edtDetailOncate1NameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lstbxDetailOncate1NameDblClick(Sender: TObject);
    procedure lstbxDetailOncate1NameKeyPress(Sender: TObject; var Key: Char);
    procedure edtDetailOncate2NameChange(Sender: TObject);
    procedure edtDetailOncate2NameEnter(Sender: TObject);
    procedure edtDetailOncate2NameExit(Sender: TObject);
    procedure edtDetailOncate2NameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lstbxDetailOncate2NameDblClick(Sender: TObject);
    procedure lstbxDetailOncate2NameKeyPress(Sender: TObject; var Key: Char);
    procedure edtDetailLocateNameChange(Sender: TObject);
    procedure edtDetailLocateNameEnter(Sender: TObject);
    procedure edtDetailLocateNameExit(Sender: TObject);
    procedure edtDetailLocateNameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lstbxDetailLocateNameDblClick(Sender: TObject);
    procedure lstbxDetailLocateNameKeyPress(Sender: TObject; var Key: Char);
    procedure cmbbxDetailSoldOut_FlagChange(Sender: TObject);
    procedure chkbxDetailStockZeroClick(Sender: TObject);
    procedure grdDetailStockGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdDetailHistoryGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure btnDetailHistoryRetryClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnDetailModifyClick(Sender: TObject);
    procedure btnDetailCancelClick(Sender: TObject);
    procedure btnDetail1CloseClick(Sender: TObject);
  private
    { Private declarations }
    xPubSearchFlag, xLocateSearchFlag : string;
    xOnCate1SearchFlag, xOnCate2SearchFlag, xOnCate3SearchFlag : string;
    dModifyPubCode, dModifyPubName, dModifyBizCode, dModifyBizName : string;
    dModifyOncate1Code, dModifyOncate1Name : string;
    dModifyOncate2Code, dModifyOncate2Name : string;
    dModifyLocateCode, dModifyLocateName : string;
    dModifySoloutFlagCode, dModifySoloutFlagName : string;

    procedure DetailStockFetch(xGoodsCode: string);
    procedure DetailHistoryFetch(xGoodsCode: string);
    procedure DetailEditReadOnly(nTag: Integer);
  public
    { Public declarations }
    xPublicModifyCheck, xPublicDetailGoodsCode : string;
  end;

var
  GoodsDetail: TGoodsDetail;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, uDataUnit, GUnit_3, GUnit_4, uBM142, uOncateFind1, uPubFind1,
  uOncateFind2, uOncateFind3, uLocateFind1;

procedure TGoodsDetail.btnDetail1CloseClick(Sender: TObject);
begin
  if btnDetailModify.Tag = 1 then begin
    if Application.MessageBox('수정작업을 취소하시겠습니까?', '확인', MB_OKCANCEL) = IDCANCEL then Exit;
    btnDetailCancel.OnClick(Self);
  end;
  Close;
end;

procedure TGoodsDetail.btnDetailCancelClick(Sender: TObject);
begin
  if btnDetailModify.Tag = 0 then Exit;

  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.pubcode, g.writer, '
           + '  g.price, g.translator, g.oncate1_code, g.oncate2_code, '
           + '  g.pub_date, g.reg_date, g.book_or_not, g.soldout_flag, g.mod_date, p.name as pubname, '
           + '  nvl(o1.oncate1_name, '''') as oncate1_Name, nvl(o2.oncate2_name, '''') as oncate2_Name, '
           + '  nvl(l.locate1_code, '''') as locate_code, nvl(l.stand_info, '''') as locate_name, '
           + '  nvl(mb.mainbiz_code, '''') as mainbiz_code, nvl(mb.mainbiz_name, '''') as mainbiz_name, '
           + '  nvl(gr.wcost_or_rprice, 0) as wcost_or_rprice '
           + 'from goods g, pub p, onlinecategory1 o1, onlinecategory2 o2, '
           + ' (select lg.branchcode, lg.goodscode, lg.locate1_code, lb.stand_info '
           //--+ '   (''[''||lb.section_code||'' ''||lb.stand_code||''-''||lb.layer_no||'']  ''||lb.layer_name||''  / ''||lb.stand_name) as stand_info '
           + '  from locate_goods lg, locate_base lb '
           + '  where lg.branchcode = lb.branchcode '
           + '    and lg.locate1_code = lb.locate_code '
           + '    and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    and lg.goodscode = ''' + edtDetailGoodsCode.Text + ''') l, '
           + ' (select mb.branchcode, mb.pubcode, mb.bizcode as mainbiz_code, b.name as mainbiz_name '
           + '  from main_biz mb, biz b, goods g '
           + '  where mb.bizcode = b.bizcode '
           + '    and mb.pubcode = g.pubcode '
           + '    and mb.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    and g.goodscode = ''' + edtDetailGoodsCode.Text + ''') mb, '
           + ' (select branchcode, goodscode, wcost_or_rprice '
           + '  from goodsrate '
           + '  where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    and goodscode = ''' + edtDetailGoodsCode.Text + ''') gr '
           + 'where g.pubcode = p.pubcode '
           + '  and g.book_or_not = o1.oncate_kind(+) '
           + '  and g.oncate1_code = o1.oncate1_code(+) '
           + '  and g.oncate1_code = o2.oncate1_code(+) '
           + '  and g.book_or_not = o2.oncate_kind(+) '
           + '  and g.oncate2_code = o2.oncate2_code(+) '
           + '  and g.goodscode = l.goodscode(+) '
           + '  and g.pubcode = mb.pubcode(+) '
           + '  and g.goodscode = gr.goodscode(+) '
           + '  and g.goodscode = ''' + edtDetailGoodsCode.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtDetailBarCode.Text := FieldByName('barcode').AsString;
      edtDetailGoodsCode.Text := FieldByName('goodscode').AsString;
      edtDetailGoodsName.Text := FieldByName('goodsname').AsString;
      edtDetailPubName.Text := FieldByName('pubname').AsString;
      edtDetailMainBizName.Text := FieldByName('mainbiz_name').AsString;
      edtDetailWriter.Text := FieldByName('writer').AsString;
      edtDetailTranslator.Text := FieldByName('translator').AsString;
      edtDetailPrice.Text := Add_Comma(FieldByName('price').AsString);
      edtDetailRealPrice.Text := Add_Comma(FieldByName('wcost_or_rprice').AsString);
      edtDetailOncate1Name.Text := FieldByName('oncate1_name').AsString;
      edtDetailOncate2Name.Text := FieldByName('oncate2_name').AsString;
      edtDetailLocateName.Text := FieldByName('locate_name').AsString;

      if Length(Trim(FieldByName('pub_date').AsString)) <> 0 then begin
        edtDetailPubDate.Text := Copy(FieldByName('pub_date').AsString,1,4) + '-'
                               + Copy(FieldByName('pub_date').AsString,5,2) + '-'
                               + Copy(FieldByName('pub_date').AsString,7,2);
      end else begin
        edtDetailPubDate.Text := '';
      end;
      cmbbxDetailSoldOut_Flag.ItemIndex := StrToInt(FieldByName('soldout_flag').AsString);
      if Length(Trim(FieldByName('reg_date').AsString)) <> 0 then begin
        edtDetailRegDate.Text := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                               + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                               + Copy(FieldByName('reg_date').AsString,7,2);
      end else begin
        edtDetailRegDate.Text := '';
      end;
      if Length(Trim(FieldByName('mod_date').AsString)) <> 0 then begin
        edtDetailModDate.Text := Copy(FieldByName('mod_date').AsString,1,4) + '-'
                               + Copy(FieldByName('mod_date').AsString,5,2) + '-'
                               + Copy(FieldByName('mod_date').AsString,7,2);
      end else begin
        edtDetailModDate.Text := '';
      end;

      edtDetailPubCode.Text := FieldByName('pubcode').AsString;
      edtDetailOncate1Code.Text := FieldByName('oncate1_code').AsString;
      edtDetailOncate2Code.Text := FieldByName('oncate2_code').AsString;
      edtDetailSoldOut_Flag.Text := FieldByName('soldout_flag').AsString;
      edtDetailLocateCode.Text := FieldByName('locate_code').AsString;
      edtDetailMainBizCode.Text := FieldByName('mainbiz_code').AsString;

      dModifyPubName := edtDetailPubName.Text;
      dModifyBizName := edtDetailMainBizName.Text;
      dModifyPubCode := edtDetailPubCode.Text;
      dModifyBizCode := edtDetailMainBizCode.Text;
      dModifyOncate1Name := edtDetailOncate1Name.Text;
      dModifyOncate2Name := edtDetailOncate2Name.Text;
      dModifyOncate1Code := edtDetailOncate1Code.Text;
      dModifyOncate2Code := edtDetailOncate2Code.Text;
      dModifyLocateName := edtDetailLocateName.Text;
      dModifyLocateCode := edtDetailLocateCode.Text;
      dModifySoloutFlagCode := edtDetailSoldout_Flag.Text;
      dModifySoloutFlagName := Trim(cmbbxDetailSoldOut_Flag.Text);
    end;
  end;
  lstbxDetailPubName.Visible := False;
  lstbxDetailOncate1Name.Visible := False;
  lstbxDetailOncate2Name.Visible := False;
  lstbxDetailLocateName.Visible := False;

  btnDetailModify.Tag := 0;
  btnDetailModify.Caption := '수정';
  DetailEditReadOnly(1);
end;

procedure TGoodsDetail.btnDetailHistoryRetryClick(Sender: TObject);
begin
  DetailHistoryFetch(xPublicDetailGoodsCode);
  grdDetailHistory.Row := 1;
  grdDetailHistory.SetFocus;
end;

procedure TGoodsDetail.btnDetailModifyClick(Sender: TObject);
var
  xBookOrNot, xModDate : string;
begin
  if btnDetailModify.Tag = 0 then begin
    btnDetailModify.Tag := 1;
    btnDetailModify.Caption := '수정완료';

    DetailEditReadOnly(0);

    edtDetailBarCode.SetFocus;
  end else begin
    //--Pub Confirm
    SQLText := 'select * from pub where pubcode = ''' + edtDetailPubCode.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 1 then begin
        Application.MessageBox('출판사명을 확인 바랍니다.', '경고', MB_OK);
        edtDetailPubName.SetFocus;
        Exit;
      end;
    end;

    //--Oncate Confirm
    SQLText := 'select * from onlinecategory1 '
             + 'where oncate_kind = ''' + IntToStr(combxKind.ItemIndex+1) + ''' '
             + '  and oncate1_code = ''' + edtDetailOncate1Code.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 1 then begin
        Application.MessageBox('내용분류명을 확인 바랍니다.', '경고', MB_OK);
        edtDetailOncate1Name.SetFocus;
        Exit;
      end;
    end;
    SQLText := 'select * from onlinecategory2 '
             + 'where oncate_kind = ''' + IntToStr(combxKind.ItemIndex+1) + ''' '
             + '  and oncate1_code = ''' + edtDetailOncate1Code.Text + ''' '
             + '  and oncate2_code = ''' + edtDetailOncate2Code.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 1 then begin
        Application.MessageBox('내용분류명을 확인 바랍니다.', '경고', MB_OK);
        edtDetailOncate2Name.SetFocus;
        Exit;
      end;
    end;

    //--Locate Confirm
    if Length(Trim(edtDetailLocateName.Text)) <> 0 then begin
      SQLText := 'select * from locate_base '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and locate_code = ''' + edtDetailLocateCode.Text + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount <> 1 then begin
          Application.MessageBox('위치분류명을 확인 바랍니다.', '경고', MB_OK);
          edtDetailLocateName.SetFocus;
          Exit;
        end;
      end;
    end;

    dm1.OraSession1.StartTransaction;
    try
      //--Goods
      SQLText := 'update goods set '
               + '  book_or_not = ''' + IntToStr(combxKind.ItemIndex+1) + ''', '
               + '  barcode = ''' + edtDetailBarCode.Text + ''', '
               + '  name = ''' + StringReplace(Trim(edtDetailGoodsName.Text),'''','''''',[rfReplaceAll]) + ''', '
               + '  pubcode = ''' + edtDetailPubCode.Text + ''', '
               + '  writer = ''' + StringReplace(Trim(edtDetailWriter.Text),'''','''''',[rfReplaceAll]) + ''', '
               + '  translator = ''' + StringReplace(Trim(edtDetailTranslator.Text),'''','''''',[rfReplaceAll]) + ''', '
               + '  oncate1_code = ''' + Format('%2.2d', [StrToInt(edtDetailOncate1Code.Text)]) + ''', '
               + '  oncate2_code = ''' + Format('%2.2d', [StrToInt(edtDetailOncate2Code.Text)]) + ''', '
               + '  price = ' + Remove_Comma(edtDetailPrice.Text) + ', '
               + '  soldout_flag = ''' + edtDetailSoldOut_Flag.Text + ''', '
               + '  pub_date = ''' + StringReplace(Trim(edtDetailPubDate.Text),'-','',[rfReplaceAll]) + ''', '
               + '  emp_no= ''' + MainForm.UserCode + ''', '
               + '  mod_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
               + ' where goodscode = ''' + edtDetailGoodsCode.Text + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      //--Locate
      if Length(Trim(edtDetailLocateName.Text)) <> 0 then begin
        SQLText := 'select * from locate_goods '
                 + 'where goodscode = ''' + edtDetailGoodsCode.Text + ''' '
                 + '  and branchcode = ''' + MainForm.UserBranchCode + ''' ';
        with dm1.OraQuery8 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          Open;
          if RecordCount = 0 then begin
            SQLText := 'insert into locate_goods (goodscode, branchcode, locate1_code) '
                     + ' values( '
                     + ' ''' + edtDetailGoodsCode.Text + ''', '
                     + ' ''' + MainForm.UserBranchCode + ''', '
                     + ' ''' + edtDetailLocateCode.Text + ''') ';
          end else begin
            SQLText := 'update locate_goods set '
                     + '  locate1_code = ''' + edtDetailLocateCode.Text + ''' '
                     + ' where goodscode = ''' + edtDetailGoodsCode.Text + ''' '
                     + '   and branchcode = ''' + MainForm.UserBranchCode + ''' ';
          end;
          with dm1.OraQuery10 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            ExecSQL;
          end;
        end;
      end;

      //--GoodsRate
      if Length(Trim(edtDetailRealPrice.Text)) = 0 then edtDetailRealPrice.Text := edtDetailPrice.Text;

      SQLText := 'select * from goodsrate '
               + 'where goodscode = ''' + edtDetailGoodsCode.Text + ''' '
               + '  and branchcode = ''' + MainForm.UserBranchCode + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          SQLText := 'insert into goodsrate (goodscode, branchcode, wcost_or_rprice, '
                   + '  reg_date, emp_no, event_price) '
                   + ' values('
                   + ' ''' + edtDetailGoodsCode.Text + ''', '
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' '   + Remove_Comma(edtDetailRealPrice.Text) + ', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                   + ' ''' + MainForm.UserCode + ''', '
                   + ' 0)';
        end else begin
          SQLText := 'update goodsrate set '
                   + '  wcost_or_rprice = ' + Remove_Comma(edtDetailRealPrice.Text) + ', '
                   + '  emp_no = ''' + MainForm.UserCode + ''', '
                   + '  mod_date = ''' + FormatDateTime('yyyymmdd', Now()) + ''' '
                   + ' where goodscode = ''' + edtDetailGoodsCode.Text + ''' '
                   + '   and branchcode = ''' + MainForm.UserBranchCode + ''' ';
        end;
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;
      end;

      //--Stock
      {
      SQLText := 'select * from stock '
               + 'where goodscode = ''' + edtDetailGoodsCode.Text + ''' '
               + '  and branchcode = ''' + MainForm.UserBranchCode + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          SQLText := ' select bd.bizcode, bd.buy_rate '
                   + ' from bizde bd, main_biz mb '
                   + ' where bd.bizcode = mb.bizcode '
                   + '   and bd.branchcode = mb.branchcode '
                   + '   and bd.branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '   and mb.pubcode = ''' + edtDetailPubCode.Text + ''' ';
          with dm1.OraQuery9 do begin
            Close;
            SQL.Clear;
            SQL.Text := SQLText;
            Open;
            if RecordCount = 0 then begin
              SQLText := 'insert into stock (branchcode, bizcode, goodscode, buydiv_flag, '
                       + '  buy_rate, commit_ea, sellout_ea, cashbuy_ea, return_ea, deli_ea) '
                       + ' values ( '
                       + ' ''' + MainForm.UserBranchCode + ''', '
                       + ' ''00001'', '
                       + ' ''' + edtDetailGoodsCode.Text + ''', '
                       + ' ''1'', '
                       + ' ''75'', '
                       + ' 0, '
                       + ' 0, '
                       + ' 0, '
                       + ' 0, '
                       + ' 0) ';
            end else begin
              SQLText := 'insert into stock (branchcode, bizcode, goodscode, buydiv_flag, '
                       + '  buy_rate, commit_ea, sellout_ea, cashbuy_ea, return_ea, deli_ea) '
                       + ' values ( '
                       + ' ''' + MainForm.UserBranchCode + ''', '
                       + ' ''' + edtDetailMainBizCode.Text + ''', '
                       + ' ''' + edtDetailGoodsCode.Text + ''', '
                       + ' ''1'', '
                       + ' '   + dm1.OraQuery9.fieldbyname('buy_rate').asString + ', '
                       + ' 0, '
                       + ' 0, '
                       + ' 0, '
                       + ' 0, '
                       + ' 0) ';
            end;
            with dm1.OraQuery10 do begin
              Close;
              SQL.Clear;
              SQL.Text := SQLText;
              ExecSQL;
            end;
          end;
        end;
      end;
      }

      //--StockManage
      SQLText := 'select * from stockmanage '
               + 'where goodscode = ''' + edtDetailGoodsCode.Text + ''' '
               + '  and branchcode = ''' + MainForm.UserBranchCode + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          SQLText := 'insert into stockmanage (branchcode, goodscode, last_buyrate, '
                   + '   displaycode2, displaycode1) '
                   + ' values('
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + edtDetailGoodsCode.Text + ''', '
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
      Application.MessageBox('도서정보가 수정되었습니다.', '확인', MB_OK);
      btnDetailModify.Tag := 0;
      btnDetailModify.Caption := '수정';
      DetailEditReadOnly(1);
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('도서정보 수정에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TGoodsDetail.chkbxDetailStockZeroClick(Sender: TObject);
begin
  DetailStockFetch(xPublicDetailGoodsCode);
  grdDetailStock.Row := 1;
  grdDetailStock.SetFocus;
end;

procedure TGoodsDetail.cmbbxDetailSoldOut_FlagChange(Sender: TObject);
begin
  edtDetailSoldOut_Flag.Text := IntToStr(cmbbxDetailSoldOut_Flag.ItemIndex);
end;

procedure TGoodsDetail.DetailEditReadOnly(nTag: Integer);
begin
  if nTag = 0 then begin
    edtDetailBarCode.ReadOnly := False;
    edtDetailGoodsCode.ReadOnly := True;
    edtDetailGoodsName.ReadOnly := False;
    edtDetailPubName.ReadOnly := False;
    edtDetailMainBizName.ReadOnly := True;
    edtDetailWriter.ReadOnly := False;
    edtDetailTranslator.ReadOnly := False;
    edtDetailPrice.ReadOnly := False;
    edtDetailRealPrice.ReadOnly := False;
    edtDetailOncate1Name.ReadOnly := False;
    edtDetailOncate2Name.ReadOnly := False;
    edtDetailLocateName.ReadOnly := False;
    edtDetailPubDate.ReadOnly := False;
    edtDetailRegDate.ReadOnly := True;
    edtDetailModDate.ReadOnly := True;
  end else begin
    edtDetailBarCode.ReadOnly := True;
    edtDetailGoodsCode.ReadOnly := True;
    edtDetailGoodsName.ReadOnly := True;
    edtDetailPubName.ReadOnly := True;
    edtDetailMainBizName.ReadOnly := True;
    edtDetailWriter.ReadOnly := True;
    edtDetailTranslator.ReadOnly := True;
    edtDetailPrice.ReadOnly := True;
    edtDetailRealPrice.ReadOnly := True;
    edtDetailOncate1Name.ReadOnly := True;
    edtDetailOncate2Name.ReadOnly := True;
    edtDetailLocateName.ReadOnly := True;
    edtDetailPubDate.ReadOnly := True;
    edtDetailRegDate.ReadOnly := True;
    edtDetailModDate.ReadOnly := True;
  end;
end;

procedure TGoodsDetail.DetailHistoryFetch(xGoodsCode : string);
var
  i : integer;
  xFromDate, xToDate : string;
begin
  xFromDate := FormatDateTime('yyyymmdd', dtpDetailFromDate.Date);
  xToDate := FormatDateTime('yyyymmdd', dtpDetailToDate.Date);

  GridClear(grdDetailHistory);
  Screen.Cursor := crSQLWait;
  try
    SQLText := 'select reg_date, '
             + '  sum(buy_ea) as buy_ea, sum(return_ea) as return_ea, sum(ea) as sale_ea, '
             + '  sum(deli_ea) as deli_ea, sum(intra_ea1) as intra_ea1, sum(intra_ea2) as intra_ea2, '
             + '  sum(differ_ea) as differ_ea '
             + 'from ('
             + ' select b.branchcode, b.reg_date, bd.goodscode, bd.buy_ea, 0 as return_ea, '
             + '   0 as ea, 0 as deli_ea, 0 as intra_ea1, 0 as intra_ea2, 0 as differ_ea '
             + ' from buy b, buyde bd '
             + ' where b.branchcode = bd.branchcode '
             + '   and b.buy_no = bd.buy_no '
             + '   and b.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '   and b.reg_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '   and bd.goodscode = ''' + xGoodsCode + ''' '
             + ' union all '
             + ' select r.branchcode, r.decision_date as reg_date, rd.goodscode, 0 as buy_ea, '
             + '   rd.return_ea, 0 as ea, 0 as deli_ea, 0 as intra_ea1, 0 as intra_ea2, 0 as differ_ea '
             + ' from return r, returnde rd '
             + ' where r.branchcode = rd.branchcode '
             + '   and r.return_no = rd.return_no '
             + '   and r.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '   and r.decision_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '   and r.decision_flag = ''1'' '
             + '   and rd.goodscode = ''' + xGoodsCode + ''' '
             + ' union all '
             + ' select branchcode, sale_date as reg_date, goodscode, 0 as buy_ea, 0 as return_ea, '
             + '   ea, 0 as deli_ea, 0 as intra_ea1, 0 as intra_ea2, 0 as differ_ea '
             + ' from (select * from salede union all select * from tsalede) '
             + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '   and salediv_flag in (''1'',''2'') '
             + '   and sale_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '   and goodscode = ''' + xGoodsCode + ''' '
             + ' union all '
             + ' select d.branchcode, d.complete_date as reg_date, dd.goodscode, 0 as buy_ea, '
             + '   0 as return_ea, 0 as ea, dd.deli_ea, 0 as intra_ea1, 0 as intra_ea2, 0 as differ_ea '
             + ' from delivery d, deliveryde dd '
             + ' where d.branchcode = dd.branchcode '
             + '   and d.deli_no = dd.deli_no '
             + '   and d.branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '   and d.complete_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '   and d.state_flag in (''2'',''4'') '
             + '   and dd.goodscode = ''' + xGoodsCode + ''' '
             + ' union all '
             + ' select i.f_branchcode as branchcode, i.putout_date as reg_date, id.goodscode, 0 as buy_ea, '
             + '   0 as return_ea, 0 as ea, 0 as deli_ea, id.intra_ea as intra_ea1, 0 as intra_ea2, 0 as differ_ea '
             + ' from intrade i, intradede id '
             + ' where i.intra_no = id.intra_no '
             + '   and i.f_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '   and i.flow_flag = ''4'' '
             + '   and i.putout_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '   and id.goodscode = ''' + xGoodsCode + ''' '
             + ' union all '
             + ' select i.t_branchcode as branchcode, i.putin_date as reg_date, id.goodscode, '
             + '   0 as buy_ea, 0 as return_ea, 0 as ea, 0 as deli_ea, 0 as intra_ea1, id.intra_ea as intra_ea2, 0 as differ_ea '
             + ' from intrade i, intradede id '
             + ' where i.intra_no = id.intra_no '
             + '   and i.t_branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '   and i.flow_flag = ''4'' '
             + '   and i.putin_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '   and id.goodscode = ''' + xGoodsCode + ''' '
             + ' union all '
             + ' select branchcode, deci_date as reg_date, goodscode, 0 as buy_ea, 0 as return_ea, '
             + '   0 as ea, 0 as deli_ea, 0 as intra_ea1, 0 as intra_ea2, differ_ea '
             + ' from stock_decision '
             + ' where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '   and deci_date between ''' + xFromDate + ''' and ''' + xToDate + ''' '
             + '   and goodscode = ''' + xGoodsCode + ''' '
             + ' ) '
             + 'group by reg_date '
             + 'order by reg_date desc ';
    with dm1.OraQuery8, grdDetailHistory do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
      end else begin
        RowCount := RecordCount+2;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0, i] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                       + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                       + Copy(FieldByName('reg_date').AsString,7,2);
          Floats[1,i] := FieldByName('buy_ea').AsCurrency;
          Floats[2,i] := FieldByName('return_ea').AsCurrency;
          Floats[3,i] := FieldByName('sale_ea').AsCurrency;
          Floats[4,i] := FieldByName('deli_ea').AsCurrency;
          Floats[5,i] := FieldByName('intra_ea1').AsCurrency;
          Floats[6,i] := FieldByName('intra_ea2').AsCurrency;
          Floats[7,i] := FieldByName('differ_ea').AsCurrency;
          Cells[10,i] := FieldByName('reg_date').AsString;
          Next;
        end;
        EndUpdate;
        Cells[0, RowCount-1] := '합  계';
        for i := 1 to 7 do Floats[i, RowCount-1] := ColumnSum(i, 1, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
  finally
    grdDetailHistory.Row := 1;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGoodsDetail.DetailStockFetch(xGoodsCode : string);
var
  i, n : integer;
  xBranchString : string;
begin
  GridClear(grdDetailStock);

  SQLText := 'select branchcode, name, NickName '
           + 'from branch '
           + 'where stock_flag = ''0'' '
           + 'order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    grdDetailStock.ColCount := RecordCount + 4;
    xBranchString := '';
    for i := 1 to RecordCount do begin
      if Length(xBranchString) = 0 then begin
        xBranchString := xBranchString + '''' + FieldByName('Branchcode').AsString + '''';
      end else begin
        xBranchString := xBranchString + ',''' + FieldByName('Branchcode').AsString + '''';
      end;
      grdDetailStock.Cells[i+2, 0] := FieldByName('NickName').AsString;
      grdDetailStock.ColWidths[i+2] := 68;
      Next;
    end;
    //--showmessage(xBranchString);
    grdDetailStock.Cells[grdDetailStock.ColCount-1, 0] := '합  계';
    grdDetailStock.ColWidths[0] := 130;
    grdDetailStock.ColWidths[1] := 45;
    grdDetailStock.ColWidths[2] := 30;
  end;

  try
    SQLText := 'select * '
             + 'from '
             + '( '
             + '  select s.branchcode, s.bizcode, nvl(b.name,s.bizcode) as bizname, '
             + '    decode(buydiv_flag,''1'',''위탁'',''2'',''매절'',''3'',''현매'','''') as buydiv_text, '
             + '    s.buy_rate, s.commit_ea, s.cashbuy_ea, s.sellout_ea '
             + '  from stock s, biz b '
             + '  where s.bizcode = b.bizcode(+) '
             + '    and s.goodscode = ''' + xGoodsCode + ''' ';
    if chkbxDetailStockZero.Checked then begin
      SQLText := SQLText
             + '    and (s.commit_ea+s.sellout_ea+s.cashbuy_ea) <> 0 '
             + '    and s.branchcode in (' + xBranchString + ') ';
    end;
    SQLText := SQLText
             + ') '
             + 'pivot '
             + '( '
             + '  sum(commit_ea+cashbuy_ea+sellout_ea) for branchcode in (' + xBranchString + ') '
             + ') '
             + 'order by bizname ';
    with dm1.OraQuery8, grdDetailStock do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        RowCount := 3;
      end else begin
        RowCount := RecordCount+2;
        BeginUpdate;
        for i := 1 to RecordCount do begin
          Cells[0,  i] := Fields[1].AsString;  //--FieldByName('bizname').AsString;
          Cells[1,  i] := Fields[2].AsString;  //--FieldByName('buydiv_text').AsString;
          Floats[2, i] := Fields[3].AsCurrency;  //--FieldByName('buy_rate').AsCurrency;
          Cells[20, i] := Fields[0].AsString;  //--FieldByName('bizcode').AsString;

          for n := 4 to grdDetailStock.ColCount-1 do begin
            Floats[n-1, i] := Fields[n].AsCurrency;  //--FieldByName('stock_ea').AsCurrency;
          end;
          Next;
        end;
        EndUpdate;

        Cells[0, RowCount-1] := '합  계';
        for i := 1 to RowCount-1 do Floats[ColCount-1, i] := RowSum(i, 3, ColCount-2);
        for n := 3 to ColCount-1 do Floats[n, RowCount-1] := ColumnSum(n, 1, RowCount-2);
        FloatingFooter.Invalidate;
      end;
    end;
  finally
    grdDetailStock.Row := 1;
  end;
end;

procedure TGoodsDetail.edtDetailBarCodeExit(Sender: TObject);
begin
  if not edtDetailBarCode.Modified then Exit;

  if Length(Trim(edtDetailBarCode.Text)) = 0 then Exit;
  if Length(Trim(edtDetailBarCode.Text)) = 8 then edtDetailBarCode.Text := FromIssn_ToEAN(edtDetailBarCode.Text);
  if Length(Trim(edtDetailBarCode.Text)) = 10 then edtDetailBarCode.Text := FromIsbn_ToEAN(edtDetailBarCode.Text);
  edtDetailBarCode.Text := Copy(edtDetailBarCode.Text, 1, 13);
  //--중복도서 확인 Rootine 필요
end;

procedure TGoodsDetail.edtDetailBarCodeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    xPubSearchFlag := 'N';
    xLocateSearchFlag := 'N';
    xOnCate1SearchFlag := 'N';
    xOnCate2SearchFlag := 'N';
    xOnCate3SearchFlag := 'N';
    if Sender = edtDetailPubName then lstbxDetailPubName.Visible := False;
    if Sender = edtDetailOncate1Name then lstbxDetailOncate1Name.Visible := False;
    if Sender = edtDetailOncate2Name then lstbxDetailOncate2Name.Visible := False;
    if Sender = edtDetailLocateName then lstbxDetailLocateName.Visible := False;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TGoodsDetail.edtDetailLocateNameChange(Sender: TObject);
begin
  if not edtDetailLocateName.Modified then Exit;

  if not lstbxDetailLocateName.Visible then begin
    lstbxDetailLocateName.Visible := True;
    lstbxDetailLocateName.Left := edtDetailLocateName.Left;
    lstbxDetailLocateName.Top := edtDetailLocateName.Top + edtDetailLocateName.Height;
    lstbxDetailLocateName.Height := 100;
    lstbxDetailLocateName.Width := edtDetailLocateName.Width;
  end;

  SQLText := 'select locate_code, locate_name '
           + 'from locate_base '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and locate_name like ''%' + edtDetailLocateName.Text + '%'' '
           + '  and rownum < 16 '
           //--+ 'order by locate_sort, locate_name ';
           + 'order by locate_name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxDetailLocateName.Clear;
    while not EOF do begin
      lstbxDetailLocateName.Items.Add(fieldbyname('locate_name').asstring);
      Next;
    end;
  end;
end;

procedure TGoodsDetail.edtDetailLocateNameEnter(Sender: TObject);
begin
  xLocateSearchFlag := 'Y';
end;

procedure TGoodsDetail.edtDetailLocateNameExit(Sender: TObject);
begin
  if (not edtDetailLocateName.Modified) or (xLocateSearchFlag = 'Y') then Exit;

  SQLText := 'select locate_code, locate_name '
           + 'from locate_base '
           + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and locate_name = ''' + edtDetailLocateName.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtDetailLocateName.Text := FieldByName('locate_name').AsString;
      edtDetailLocateCode.Text := FieldByName('locate_code').AsString;
    end else begin
      LocateFind1 := TLocateFind1.Create(Self);
      try
        LocateFind1.txtSelectName := edtDetailLocateName.Text;
        LocateFind1.ShowModal;
      finally
        if LocateFind1.ModalResult = mrOK then begin
          edtDetailLocateName.Text := LocateFind1.txtSelectName;
          edtDetailLocateCode.Text := LocateFind1.txtSelectCode;
        end else begin
          edtDetailLocateName.Clear;
          edtDetailLocateCode.Clear;
        end;
        LocateFind1.Free;
      end;
    end;
  end;
end;

procedure TGoodsDetail.edtDetailLocateNameKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxDetailLocateName.Visible = True then begin
                lstbxDetailLocateName.ItemIndex := 0;
                lstbxDetailLocateName.SetFocus;
              end;
  end;
end;

procedure TGoodsDetail.edtDetailOncate1NameChange(Sender: TObject);
begin
  if not edtDetailOncate1Name.Modified then Exit;

  if not lstbxDetailOncate1Name.Visible then begin
    lstbxDetailOncate1Name.Visible := True;
    lstbxDetailOncate1Name.Left := edtDetailOncate1Name.Left;
    lstbxDetailOncate1Name.Top := edtDetailOncate1Name.Top + edtDetailOncate1Name.Height;
    lstbxDetailOncate1Name.Height := 100;
    lstbxDetailOncate1Name.Width := edtDetailOncate1Name.Width+100;
  end;

  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + IntToStr(combxKind.ItemIndex+1) + ''' '
           + '  and oncate1_name like ''%' + edtDetailOncate1Name.Text + '%'' '
           + 'order by oncate1_code, oncate1_name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxDetailOncate1Name.Clear;
    while not EOF do begin
      lstbxDetailOncate1Name.Items.Add(fieldbyname('oncate1_name').asstring);
      Next;
    end;
  end;
end;

procedure TGoodsDetail.edtDetailOncate1NameEnter(Sender: TObject);
begin
  xOnCate1SearchFlag := 'Y';
end;

procedure TGoodsDetail.edtDetailOncate1NameExit(Sender: TObject);
begin
  if (not edtDetailOncate1Name.Modified) or (xOnCate1SearchFlag = 'Y') then Exit;

  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + IntToStr(combxKind.ItemIndex+1) + ''' '
           + '  and oncate1_name like ''' + edtDetailOncate1Name.Text + '%'' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtDetailOncate1Name.Text := FieldByName('oncate1_name').AsString;
      edtDetailOncate1Code.Text := FieldByName('oncate1_code').AsString;
    end else begin
      OncateFind1 := TOncateFind1.Create(Self);
      try
        OncateFind1.txtSelectKind := IntToStr(combxKind.ItemIndex+1);
        OncateFind1.txtSelectName := edtDetailOncate1Name.Text;
        OncateFind1.ShowModal;
      finally
        if OncateFind1.ModalResult = mrOK then begin
          edtDetailOncate1Name.Text := OncateFind1.txtSelectName;
          edtDetailOncate1Code.Text := OncateFind1.txtSelectCode;
        end else begin
          edtDetailOncate1Name.Clear;
          edtDetailOncate1Code.Clear;
        end;
        OncateFind1.Free;
      end;
    end;
  end;
end;

procedure TGoodsDetail.edtDetailOncate1NameKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxDetailOncate1Name.Visible = True then begin
                lstbxDetailOncate1Name.ItemIndex := 0;
                lstbxDetailOncate1Name.SetFocus;
              end;
  end;
end;

procedure TGoodsDetail.edtDetailOncate2NameChange(Sender: TObject);
begin
  if not edtDetailOncate2Name.Modified then Exit;

  if not lstbxDetailOncate2Name.Visible then begin
    lstbxDetailOncate2Name.Visible := True;
    lstbxDetailOncate2Name.Left := edtDetailOncate2Name.Left;
    lstbxDetailOncate2Name.Top := edtDetailOncate2Name.Top + edtDetailOncate2Name.Height;
    lstbxDetailOncate2Name.Height := 80;
    lstbxDetailOncate2Name.Width := edtDetailOncate2Name.Width+100;
  end;

  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + IntToStr(combxKind.ItemIndex+1) + ''' '
           + '  and oncate1_code = ''' + edtDetailOncate1Code.Text + ''' '
           + '  and oncate2_name like ''%' + edtDetailOncate2Name.Text + '%'' '
           + 'order by oncate1_code, oncate2_code, oncate2_name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxDetailOncate2Name.Clear;
    while not EOF do begin
      lstbxDetailOncate2Name.Items.Add(fieldbyname('oncate2_name').asstring);
      Next;
    end;
  end;
end;

procedure TGoodsDetail.edtDetailOncate2NameEnter(Sender: TObject);
begin
  xOnCate2SearchFlag := 'Y';
  if dModifyOncate1Name <> edtDetailOncate1Name.Text then begin
    edtDetailOncate2Name.Clear;
    edtDetailOncate2Code.Clear;
    edtDetailOncate2Name.Modified := True;
    edtDetailOncate2Name.OnChange(Self);
    dModifyOncate1Name := edtDetailOncate1Name.Text;
  end;
end;

procedure TGoodsDetail.edtDetailOncate2NameExit(Sender: TObject);
begin
  if (not edtDetailOncate2Name.Modified) or (xOnCate2SearchFlag = 'Y') then Exit;

  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + IntToStr(combxKind.ItemIndex+1) + ''' '
           + '  and oncate1_code = ''' + edtDetailOncate1Code.Text + ''' '
           + '  and oncate2_name like ''' + edtDetailOncate2Name.Text + '%'' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtDetailOncate2Name.Text := FieldByName('oncate2_name').AsString;
      edtDetailOncate2Code.Text := FieldByName('oncate2_code').AsString;
    end else begin
      OncateFind2 := TOncateFind2.Create(Self);
      try
        OncateFind2.txtSelectKind := IntToStr(combxKind.ItemIndex+1);
        OncateFind2.txtSelectCode1 := edtDetailOncate1Code.Text;
        OncateFind2.lblOncate1_name.Caption := '대분류명 : ' + edtDetailOncate1Name.Text;
        OncateFind2.txtSelectName := edtDetailOncate2Name.Text;
        OncateFind2.ShowModal;
      finally
        if OncateFind2.ModalResult = mrOK then begin
          edtDetailOncate2Name.Text := OncateFind2.txtSelectName;
          edtDetailOncate2Code.Text := OncateFind2.txtSelectCode;
        end else begin
          edtDetailOncate2Name.Clear;
          edtDetailOncate2Code.Clear;
        end;
        OncateFind2.Free;
      end;
    end;
  end;
end;

procedure TGoodsDetail.edtDetailOncate2NameKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxDetailOncate2Name.Visible = True then begin
                lstbxDetailOncate2Name.ItemIndex := 0;
                lstbxDetailOncate2Name.SetFocus;
              end;
  end;
end;

procedure TGoodsDetail.edtDetailPriceExit(Sender: TObject);
begin
  if not edtDetailPrice.Modified then Exit;
  edtDetailPrice.Text := Add_Comma(Remove_Comma(edtDetailPrice.Text));
  edtDetailRealPrice.Text := Add_Comma(Remove_Comma(edtDetailPrice.Text));
end;

procedure TGoodsDetail.edtDetailPubNameChange(Sender: TObject);
begin
  if not edtDetailPubName.Modified then Exit;

  if not lstbxDetailPubName.Visible then begin
    lstbxDetailPubName.Visible := True;
    lstbxDetailPubName.Left := edtDetailPubName.Left;
    lstbxDetailPubName.Top := edtDetailPubName.Top + edtDetailPubName.Height;
    lstbxDetailPubName.Height := 100;
    lstbxDetailPubName.Width := edtDetailPubName.Width+100;
  end;

  SQLText := 'select pubcode, name '
           + 'from pub '
           + 'where name like ''%' + edtDetailPubName.Text + '%'' '
           + '  and rownum < 11 '
           + 'order by name ';
  with dm1.OraQuery9 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    First;
    lstbxDetailPubName.Clear;
    while not EOF do begin
      lstbxDetailPubName.Items.Add('(' + fieldbyname('pubcode').asString + ') ' + fieldbyname('name').asstring);
      Next;
    end;
  end;
end;

procedure TGoodsDetail.edtDetailPubNameEnter(Sender: TObject);
begin
  xPubSearchFlag := 'Y';
end;

procedure TGoodsDetail.edtDetailPubNameExit(Sender: TObject);
begin
  if (not edtDetailPubName.Modified) or (xPubSearchFlag = 'Y') then Exit;

  SQLText := 'select * from pub where name like ''' + edtDetailPubName.Text + '%'' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtDetailPubName.Text := FieldByName('name').AsString;
      edtDetailPubCode.Text := FieldByName('pubcode').AsString;
    end else begin
      PubFind1 := TPubFind1.Create(Self);
      try
        PubFind1.txtSelectName := edtDetailPubName.Text;
        PubFind1.ShowModal;
      finally
        if PubFind1.ModalResult = mrOK then begin
          edtDetailPubName.Text := PubFind1.txtSelectName;
          edtDetailPubCode.Text := PubFind1.txtSelectCode;
        end else begin
          edtDetailPubName.Clear;
          edtDetailPubCode.Clear;
        end;
        PubFind1.Free;
      end;
    end;
  end;

  if edtDetailPubCode.Text = '' then begin
    edtDetailPubName.SetFocus;
    Exit;
  end;

  SQLText := 'select mb.pubcode, mb.bizcode, b.name as bizname '
           + 'from main_biz mb, biz b '
           + 'where mb.bizcode = b.bizcode '
           + '  and mb.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '  and mb.pubcode = ''' + edtDetailPubCode.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtDetailMainBizName.Text := FieldByName('bizname').AsString;
      edtDetailMainBizCode.Text := FieldByName('bizcode').AsString;
    end else begin
      edtDetailMainBizName.Clear;
      edtDetailMainBizCode.Clear;
    end;
  end;
end;

procedure TGoodsDetail.edtDetailPubNameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN : if lstbxDetailPubName.Visible = True then begin
                lstbxDetailPubName.ItemIndex := 0;
                lstbxDetailPubName.SetFocus;
              end;
  end;
end;

procedure TGoodsDetail.edtDetailRealPriceExit(Sender: TObject);
begin
  if not edtDetailRealPrice.Modified then Exit;
  edtDetailRealPrice.Text := Add_Comma(edtDetailRealPrice.Text);
end;

procedure TGoodsDetail.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  //--
end;

procedure TGoodsDetail.FormCreate(Sender: TObject);
begin
  //--
end;

procedure TGoodsDetail.FormShow(Sender: TObject);
var
  i, n : integer;
begin
  xPublicModifyCheck := 'N';
  if (MainForm.UserCode = '20191008002') or (MainForm.UserCode = '20191008001')  or (MainForm.UserCode = '20200101006') then xPublicModifyCheck := 'Y';

  if xPublicModifyCheck = 'Y' then begin
    btnDetailModify.Visible := True;
    btnDetailCancel.Visible := True;
  end else begin
    btnDetailModify.Visible := False;
    btnDetailCancel.Visible := False;
  end;

  SQLText := 'select * from branch ';
  if (Copy(MainForm.UserBranchCode,1,1) = '2') or (Copy(MainForm.UserBranchCode,1,1) = '4') then begin
    SQLText := SQLText
           + 'where branchcode not like ''3%'' ';
  end else begin
    SQLText := SQLText
           + 'where branchcode like ''' + Copy(MainForm.UserBranchCode,1,1) + '%'' ';
  end;
  SQLText := SQLText
           + '  and stock_flag = ''0'' '
           + 'order by branchcode ';
  with dm1.OraQuery4 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
  end;
  n := 2;
  grdDetailStock.BeginUpdate;
  while not dm1.OraQuery4.EOF do begin
    Inc(n);
    grdDetailStock.Cells[n, 0] := dm1.OraQuery4.FieldByName('NickName').AsString;
    dm1.OraQuery4.Next;
  end;
  grdDetailStock.EndUpdate;

  SQLText := 'select * from goodskind order by kind_code ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    combxKind.Clear;
    for i := 0 to RecordCount-1 do begin
      combxKind.Items.AddObject(FieldByName('kind_name').AsString, TObject(FieldByName('kind_code').AsInteger));
      Next;
    end;
    combxKind.ItemIndex := 0;
  end;

  chkbxDetailStockZero.Checked := True;

  //--Base info
  SQLText := 'select g.goodscode, g.barcode, g.name as goodsname, g.pubcode, g.writer, g.price, g.translator, g.oncate1_code, g.oncate2_code, '
           + '  g.pub_date, g.reg_date, g.soldout_flag, g.mod_date, p.name as pubname, nvl(o1.oncate1_name, '''') as oncate1_Name, '
           + '  nvl(o2.oncate2_name, '''') as oncate2_Name, g.book_or_not, nvl(l.locate1_code, '''') as locate_code, nvl(l.stand_info, '''') as locate_name, '
           + '  nvl(mb.mainbiz_code, '''') as mainbiz_code, nvl(mb.mainbiz_name, '''') as mainbiz_name, '
           + '  nvl(sm.first_instockdate,'''') as first_instockdate, nvl(sm.last_instockdate, '''') as last_instockdate, '
           + '  nvl(sm.first_returndate, '''') as first_returndate, nvl(sm.last_returndate,'''') as last_returndate, '
           + '  nvl(sm.first_saledate,'''') as first_saledate, nvl(sm.last_saledate, '''') as last_saledate, '
           + '  nvl(sm.last_bizcode, '''') as last_bizcode, nvl(sm.last_buyrate, 0) as last_buyrate, '
           + '  nvl(sm.orderbizname, '''') as orderbizname, nvl(gr.wcost_or_rprice, 0) as wcost_or_rprice '
           + 'from goods g, pub p, onlinecategory1 o1, onlinecategory2 o2, '
           + ' (select lg.branchcode, lg.goodscode, lg.locate1_code, '
           + '   (''[''||lb.section_code||'' ''||lb.stand_code||''-''||lb.layer_no||''-''||lb.layer_sort||'']  ''||lb.layer_name||''  / ''||lb.stand_name) as stand_info '
           + '  from locate_goods lg, locate_base lb '
           + '  where lg.branchcode = lb.branchcode '
           + '    and lg.locate1_code = lb.locate_code '
           + '    and lg.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    and lg.goodscode = ''' + xPublicDetailGoodsCode + ''') l, '
           + ' (select mb.branchcode, mb.pubcode, mb.bizcode as mainbiz_code, b.name as mainbiz_name '
           + '  from main_biz mb, biz b, goods g '
           + '  where mb.bizcode = b.bizcode '
           + '    and mb.pubcode = g.pubcode '
           + '    and mb.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    and g.goodscode = ''' + xPublicDetailGoodsCode + ''') mb, '
           + ' (select sm.branchcode, sm.goodscode, sm.first_instockdate, sm.last_instockdate, '
           + '    sm.first_returndate, sm.last_returndate, sm.first_saledate, sm.last_saledate, '
           + '    sm.last_bizcode, sm.last_buyrate, nvl(b.name,'''') as orderbizname '
           + '  from stockmanage sm, biz b '
           + '  where sm.last_bizcode = b.bizcode(+) '
           + '    and sm.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    and sm.goodscode = ''' + xPublicDetailGoodsCode + ''') sm, '
           + ' (select branchcode, goodscode, wcost_or_rprice '
           + '  from goodsrate '
           + '  where branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    and goodscode = ''' + xPublicDetailGoodsCode + ''') gr '
           + 'where g.pubcode = p.pubcode '
           + '  and g.book_or_not = o1.oncate_kind(+) '
           + '  and g.oncate1_code = o1.oncate1_code(+) '
           + '  and g.book_or_not = o2.oncate_kind(+) '
           + '  and g.oncate1_code = o2.oncate1_code(+) '
           + '  and g.oncate2_code = o2.oncate2_code(+) '
           + '  and g.goodscode = l.goodscode(+) '
           + '  and g.pubcode = mb.pubcode(+) '
           + '  and g.goodscode = sm.goodscode(+) '
           + '  and g.goodscode = gr.goodscode(+) '
           + '  and g.goodscode = ''' + xPublicDetailGoodsCode + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin

      lblDetailCaption.Caption := FieldByName('goodsname').AsString + '   '
                                + '< ' + FieldByName('pubname').AsString + ' '
                                + ' (' + FieldByName('pubcode').AsString + ') / '
                                + Add_Comma(FieldByName('price').AsString) + '원 >';

      combxKind.ItemIndex := FieldByName('book_or_not').AsInteger-1;

      edtDetailBarCode.Text := FieldByName('barcode').AsString;
      edtDetailGoodsCode.Text := FieldByName('goodscode').AsString;
      edtDetailGoodsName.Text := FieldByName('goodsname').AsString;
      edtDetailPubName.Text := FieldByName('pubname').AsString;
      edtDetailMainBizName.Text := FieldByName('mainbiz_name').AsString;
      edtDetailWriter.Text := FieldByName('writer').AsString;
      edtDetailTranslator.Text := FieldByName('translator').AsString;
      edtDetailPrice.Text := Add_Comma(FieldByName('price').AsString);
      edtDetailRealPrice.Text := Add_Comma(FieldByName('wcost_or_rprice').AsString);
      edtDetailOncate1Name.Text := FieldByName('oncate1_name').AsString;
      edtDetailOncate2Name.Text := FieldByName('oncate2_name').AsString;
      edtDetailLocateName.Text := FieldByName('locate_name').AsString;

      if Length(Trim(FieldByName('pub_date').AsString)) <> 0 then begin
        edtDetailPubDate.Text := Copy(FieldByName('pub_date').AsString,1,4) + '-'
                               + Copy(FieldByName('pub_date').AsString,5,2) + '-'
                               + Copy(FieldByName('pub_date').AsString,7,2);
      end else begin
        edtDetailPubDate.Text := '';
      end;
      cmbbxDetailSoldOut_Flag.ItemIndex := StrToInt(FieldByName('soldout_flag').AsString);
      if Length(Trim(FieldByName('reg_date').AsString)) <> 0 then begin
        edtDetailRegDate.Text := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                               + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                               + Copy(FieldByName('reg_date').AsString,7,2);
      end else begin
        edtDetailRegDate.Text := '';
      end;
      if Length(Trim(FieldByName('mod_date').AsString)) <> 0 then begin
        edtDetailModDate.Text := Copy(FieldByName('mod_date').AsString,1,4) + '-'
                               + Copy(FieldByName('mod_date').AsString,5,2) + '-'
                               + Copy(FieldByName('mod_date').AsString,7,2);
      end else begin
        edtDetailModDate.Text := '';
      end;

      if Length(Trim(FieldByName('first_instockdate').AsString)) <> 0 then begin
        edtDetailFirstBuy.Text := Copy(FieldByName('first_instockdate').AsString,1,4) + '-'
                                + Copy(FieldByName('first_instockdate').AsString,5,2) + '-'
                                + Copy(FieldByName('first_instockdate').AsString,7,2);
      end else begin
        edtDetailFirstBuy.Text := '';
      end;
      if Length(Trim(FieldByName('last_instockdate').AsString)) <> 0 then begin
        edtDetailLastBuy.Text := Copy(FieldByName('last_instockdate').AsString,1,4) + '-'
                               + Copy(FieldByName('last_instockdate').AsString,5,2) + '-'
                               + Copy(FieldByName('last_instockdate').AsString,7,2);
      end else begin
        edtDetailLastBuy.Text := '';
      end;
      if Length(Trim(FieldByName('first_returndate').AsString)) <> 0 then begin
        edtDetailFirstReturn.Text := Copy(FieldByName('first_returndate').AsString,1,4) + '-'
                                   + Copy(FieldByName('first_returndate').AsString,5,2) + '-'
                                   + Copy(FieldByName('first_returndate').AsString,7,2);
      end else begin
        edtDetailFirstReturn.Text := '';
      end;
      if Length(Trim(FieldByName('last_returndate').AsString)) <> 0 then begin
        edtDetailLastReturn.Text := Copy(FieldByName('last_returndate').AsString,1,4) + '-'
                                  + Copy(FieldByName('last_returndate').AsString,5,2) + '-'
                                  + Copy(FieldByName('last_returndate').AsString,7,2);
      end else begin
        edtDetailLastReturn.Text := '';
      end;
      if Length(Trim(FieldByName('first_saledate').AsString)) <> 0 then begin
        edtDetailFirstSale.Text := Copy(FieldByName('first_saledate').AsString,1,4) + '-'
                                 + Copy(FieldByName('first_saledate').AsString,5,2) + '-'
                                 + Copy(FieldByName('first_saledate').AsString,7,2);
      end else begin
        edtDetailFirstSale.Text := '';
      end;
      if Length(Trim(FieldByName('last_saledate').AsString)) <> 0 then begin
        edtDetailLastSale.Text := Copy(FieldByName('last_saledate').AsString,1,4) + '-'
                                + Copy(FieldByName('last_saledate').AsString,5,2) + '-'
                                + Copy(FieldByName('last_saledate').AsString,7,2);
      end else begin
        edtDetailLastSale.Text := '';
      end;
      edtDetailLastOrderName.Text := FieldByName('orderbizname').AsString;
      edtDetailOrderRate.Text := FieldByName('last_buyrate').AsString;

      edtDetailPubCode.Text := FieldByName('pubcode').AsString;
      edtDetailOncate1Code.Text := FieldByName('oncate1_code').AsString;
      edtDetailOncate2Code.Text := FieldByName('oncate2_code').AsString;
      edtDetailSoldOut_Flag.Text := FieldByName('soldout_flag').AsString;
      edtDetailLocateCode.Text := FieldByName('locate_code').AsString;
      edtDetailMainBizCode.Text := FieldByName('mainbiz_code').AsString;
      edtDetaillastorderCode.Text := FieldByName('last_bizcode').AsString;

      dModifyPubName := edtDetailPubName.Text;
      dModifyBizName := edtDetailMainBizName.Text;
      dModifyPubCode := edtDetailPubCode.Text;
      dModifyBizCode := edtDetailMainBizCode.Text;
      dModifyOncate1Name := edtDetailOncate1Name.Text;
      dModifyOncate2Name := edtDetailOncate2Name.Text;
      dModifyOncate1Code := edtDetailOncate1Code.Text;
      dModifyOncate2Code := edtDetailOncate2Code.Text;
      dModifyLocateName := edtDetailLocateName.Text;
      dModifyLocateCode := edtDetailLocateCode.Text;
      dModifySoloutFlagCode := edtDetailSoldout_Flag.Text;
      dModifySoloutFlagName := Trim(cmbbxDetailSoldOut_Flag.Text);
    end;
  end;
   Application.ProcessMessages;

  //--Stock info
  DetailStockFetch(xPublicDetailGoodsCode);
  Application.ProcessMessages;

  //--History info
  dtpDetailFromDate.Date := Now() - 60;
  dtpDetailToDate.Date := Now();
  //--DetailHistoryFetch(xPublicDetailGoodsCode);  //--검색버튼 클릭
  Application.ProcessMessages;

  DetailEditReadOnly(1);
end;

procedure TGoodsDetail.grdDetailHistoryGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if (ARow = 0) or (ACol = 0) then HAlign := taCenter;
  if (ARow > 0) and (ACol in [1..7]) then HAlign := taCenter;
end;

procedure TGoodsDetail.grdDetailStockGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol = 0) then HAlign := taLeftJustify;
  if (ARow > 0) and (ACol > 1) then HAlign := taCenter;
  if (ARow = grdDetailStock.RowCount-1) and (ACol = 0) then HAlign := taCenter;
end;

procedure TGoodsDetail.lstbxDetailLocateNameDblClick(Sender: TObject);
begin
  xLocateSearchFlag := 'N';
  edtDetailLocateName.Text := lstbxDetailLocateName.Items.Strings[lstbxDetailLocateName.ItemIndex];
  SQLText := 'select locate_code, locate_name '
         + 'from locate_base '
         + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
         + '  and locate_name = ''' + edtDetailLocateName.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtDetailLocateName.Text := FieldByName('locate_name').AsString;
      edtDetailLocateCode.Text := FieldByName('locate_code').AsString;
    end;
  end;
  lstbxDetailLocateName.Visible := False;
  edtDetailPubDate.SetFocus;
end;

procedure TGoodsDetail.lstbxDetailLocateNameKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxDetailLocateName.OnDblClick(Self);
  end;
end;

procedure TGoodsDetail.lstbxDetailOncate1NameDblClick(Sender: TObject);
begin
  xOnCate1SearchFlag := 'N';
  edtDetailOncate1Name.Text := lstbxDetailOncate1Name.Items.Strings[lstbxDetailOncate1Name.ItemIndex];
  SQLText := 'select * from onlinecategory1 '
           + 'where oncate_kind = ''' + IntToStr(combxKind.ItemIndex+1) + ''' '
           + '  and oncate1_name = ''' + edtDetailOncate1Name.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtDetailOncate1Name.Text := FieldByName('oncate1_name').AsString;
      edtDetailOncate1Code.Text := FieldByName('oncate1_code').AsString;
    end;
  end;
  lstbxDetailOncate1Name.Visible := False;
  edtDetailOncate2Name.SetFocus;
end;

procedure TGoodsDetail.lstbxDetailOncate1NameKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxDetailOncate1Name.OnDblClick(Self);
  end;
end;

procedure TGoodsDetail.lstbxDetailOncate2NameDblClick(Sender: TObject);
begin
  xOnCate2SearchFlag := 'N';
  edtDetailOncate2Name.Text := lstbxDetailOncate2Name.Items.Strings[lstbxDetailOncate2Name.ItemIndex];
  SQLText := 'select * from onlinecategory2 '
           + 'where oncate_kind = ''' + IntToStr(combxKind.ItemIndex+1) + ''' '
           + '  and oncate1_code = ''' + edtDetailOncate1Code.Text + ''' '
           + '  and oncate2_name = ''' + edtDetailOncate2Name.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtDetailOncate2Name.Text := FieldByName('oncate2_name').AsString;
      edtDetailOncate2Code.Text := FieldByName('oncate2_code').AsString;
    end;
  end;
  lstbxDetailOncate2Name.Visible := False;
end;

procedure TGoodsDetail.lstbxDetailOncate2NameKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxDetailOncate2Name.OnDblClick(Self);
  end;
end;

procedure TGoodsDetail.lstbxDetailPubNameDblClick(Sender: TObject);
begin
  xPubSearchFlag := 'N';
  edtDetailPubCode.Text := Copy(lstbxDetailPubName.Items.Strings[lstbxDetailPubName.ItemIndex],2,5);
  edtDetailPubName.Text := Copy(lstbxDetailPubName.Items.Strings[lstbxDetailPubName.ItemIndex],8,Length(lstbxDetailPubName.Items.Strings[lstbxDetailPubName.ItemIndex]));
  SQLText := 'select p.pubcode, p.name as pubname, mb.bizcode, mb.bizname '
           + 'from pub p, '
           + ' (select mb.pubcode, mb.bizcode, b.name as bizname '
           + '  from main_biz mb, biz b '
           + '  where mb.branchcode = ''' + MainForm.UserBranchCode + ''' '
           + '    and mb.bizcode = b.bizcode) mb '
           + 'where p.pubcode = mb.pubcode(+) '
           + '  and p.pubcode = ''' + edtDetailPubCode.Text + ''' ';
  with dm1.OraQuery8 do begin
    Close;
     SQL.Clear;
    SQL.Text := SQLText;
    Open;
    if RecordCount = 1 then begin
      edtDetailPubName.Text := FieldByName('pubname').AsString;
      edtDetailMainBizName.Text := FieldByName('bizname').AsString;
      edtDetailPubCode.Text := FieldByName('pubcode').AsString;
      edtDetailMainBizCode.Text := FieldByName('bizcode').AsString;
    end;
  end;
  lstbxDetailPubName.Visible := False;
  edtDetailWriter.SetFocus;
end;

procedure TGoodsDetail.lstbxDetailPubNameKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    lstbxDetailPubName.OnDblClick(Self);
  end;
end;

end.

