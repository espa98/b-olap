unit uBM134;

interface

uses
  GUnit, tmsuFlxFormats,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, LMDCustomStatusBar, LMDStatusBar,
  Vcl.StdCtrls, LMDControl, LMDCustomControl, LMDCustomPanel, Data.DB,
  LMDCustomBevelPanel, LMDSimplePanel, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Mask, Vcl.Buttons, LMDCustomButton, LMDButton,
  Vcl.Menus, LMDThemedComboBox, LMDCustomComboBox, LMDComboBox, frxClass,
  tmsAdvGridExcel;

type
  TBM134 = class(TForm)
    LMDSimplePanel1: TLMDSimplePanel;
    LMDStatusBar1: TLMDStatusBar;
    Label5: TLabel;
    Label23: TLabel;
    edtFindText: TEdit;
    lblBranchName: TLabel;
    Panel4: TPanel;
    btnRegist: TLMDButton;
    btnModify: TLMDButton;
    btnCancel: TLMDButton;
    btnClose: TLMDButton;
    btnPreview: TLMDButton;
    Label1: TLabel;
    btnFind: TLMDButton;
    LMDSimplePanel2: TLMDSimplePanel;
    MainPanel: TLMDSimplePanel;
    Label2: TLabel;
    grdMain: TAdvStringGrid;
    DetailPanel: TLMDSimplePanel;
    Label4: TLabel;
    Detail1Panel: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    btnPostFind: TSpeedButton;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label49: TLabel;
    cmbbxBizKind: TComboBox;
    edtBizCode: TEdit;
    edtName: TEdit;
    edtAddress: TEdit;
    edtCategory: TEdit;
    edtItem: TEdit;
    edtBuyRate1: TEdit;
    edtOfferRate1: TEdit;
    edtPayDate: TEdit;
    edtBizNo: TMaskEdit;
    edtPost: TMaskEdit;
    edtCeo: TEdit;
    edtIdNo: TMaskEdit;
    edtHomePage: TEdit;
    edtRegDate: TEdit;
    Detail2Panel: TPanel;
    Label22: TLabel;
    Label3: TLabel;
    Label17: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label48: TLabel;
    edtDetailBranchName: TEdit;
    edtDetailManager: TEdit;
    edtDetailEmail: TEdit;
    edtDetailMemo: TEdit;
    edtDetailTel1: TEdit;
    edtDetailTel2: TEdit;
    edtDetailFax: TEdit;
    edtDetailOfferRate: TEdit;
    Report130: TfrxReport;
    StringDS130: TfrxUserDataSet;
    btnPrint: TLMDButton;
    grdExcel: TAdvStringGrid;
    btnExcel: TLMDButton;
    AdvGridExcelIO1: TAdvGridExcelIO;
    edtAddress2: TEdit;
    Label18: TLabel;
    Label40: TLabel;
    Label19: TLabel;
    cmbbxBizStyle: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
      var Allow: Boolean);
    procedure btnPostFindClick(Sender: TObject);
    procedure btnModifyClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnRegistClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFindClick(Sender: TObject);
    procedure cmbbxSelectKindChange(Sender: TObject);
    procedure grdMainClickSort(Sender: TObject; ACol: Integer);
    procedure cmbbxSelectKindKeyPress(Sender: TObject; var Key: Char);
    procedure grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure edtPayDateKeyPress(Sender: TObject; var Key: Char);
    procedure edtBuyRate1Exit(Sender: TObject);
    procedure edtOfferRate1Exit(Sender: TObject);
    procedure edtDetailOfferRateExit(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edtNameExit(Sender: TObject);
    procedure grdMainGetFormat(Sender: TObject; ACol: Integer;
      var AStyle: TSortStyle; var aPrefix, aSuffix: string);
    procedure btnPreviewClick(Sender: TObject);
    procedure Report130GetValue(const VarName: string; var Value: Variant);
    procedure btnPrintClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var ExportCellAsString: Boolean);
    procedure edtFindTextEnter(Sender: TObject);
    procedure AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid; const GridCol,
      GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
      var Format: TFlxFormat);
  private
    { Private declarations }
    nInsertCheck : integer;
    NewBizCode : string;
    StringArray : array of array of string;
    procedure InitDataFetch;
    procedure ModifyDataFetch;
    procedure DetailDataFetch(iRow: Integer);
    procedure RightMessage(var message: TMessage); message WM_Right;
  public
    { Public declarations }
    OpenState : string;
  end;

var
  BM134: TBM134;
  SQLText : string;

implementation

{$R *.dfm}

uses uMainForm, GUnit_3, uPostFind, uBM130_1, uTransFind, uBM130_2, uDataUnit;

procedure TBM134.AdvGridExcelIO1CellFormat(Sender: TAdvStringGrid;
  const GridCol, GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var Format: TFlxFormat);
begin
  if GridCol in [10, 11] then Format.Format := '#,##0';
end;

procedure TBM134.AdvGridExcelIO1ExportColumnFormat(Sender: TObject; GridCol,
  GridRow, XlsCol, XlsRow: Integer; const Value: WideString;
  var ExportCellAsString: Boolean);
begin
  if GridCol in [0..9, 12..23] then ExportCellAsString := True;
  if GridCol in [10, 11] then ExportCellAsString := False;
end;

procedure TBM134.btnCancelClick(Sender: TObject);
begin
  MainPanel.Enabled := True;

  if btnRegist.Tag = 1 then begin
    if nInsertCheck = 0 then begin
      DetailDataFetch(grdMain.Row);
    end else begin
      //--InitDataFetch;
      edtFindText.Text := edtName.Text;
      btnFind.OnClick(Self);
    end;
  end;
  if btnModify.Tag = 1 then DetailDataFetch(grdMain.Row);

  btnRegist.Enabled := True;
  btnModify.Enabled := True;
  btnClose.Enabled := True;

  btnRegist.Caption := '등록(F8)';
  btnModify.Caption := '수정(F9)';
  btnRegist.Tag := 0;
  btnModify.Tag := 0;

  DetailPanel.Enabled := False;
end;

procedure TBM134.btnModifyClick(Sender: TObject);
var
  i, ARow : Integer;
  xPassword, xModDate : string;
  xBizStop, xDirect, xPurchase, xReturn : string;
begin
  ARow := grdMain.Row;

  if btnModify.Tag = 0 then begin
    btnModify.Tag := 1;
    btnRegist.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnModify.Caption := '수정완료(F9)';
    DetailPanel.Enabled := True;

    if Length(edtBuyRate1.Text) = 0 then edtBuyRate1.Text := '0';
    if Length(edtOfferRate1.Text) = 0 then edtOfferRate1.Text := '0';

    //--BizDe
    SQLText := 'select * from bizde '
             + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
             + '  and bizcode = ''' + edtBizCode.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 0 then begin
        edtDetailBranchName.Text := MainForm.UserBranchName;
        edtDetailManager.Text := '';
        edtDetailTel1.Text := '';
        edtDetailTel2.Text := '';
        edtDetailFax.Text := '';
        edtDetailEmail.Text := '';
        edtDetailOfferRate.Text := '0';
        edtDetailMemo.Text := '';
      end;
    end;
    edtName.SetFocus;
  end else if btnModify.Tag = 1 then begin
    if Length(edtName.Text) = 0 then begin
      Application.MessageBox('거래처명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;

    dm1.OraSession1.StartTransaction;
    try
      xModDate := FormatDateTime('yyyymmdd', Now());

      //--Biz
      SQLText := 'update biz set '
               + '  biz_div = ''2'', '  //--매출거래처
               + '  Password = ''' + edtName.Text + ''', '
               + '  name = ''' + edtName.Text + ''', '
               + '  ceo = ''' + edtCeo.Text + ''', '
               + '  biz_no = ''' + edtBizNo.Text + ''', '
               + '  id_no = ''' + edtIdNo.Text + ''', '
               + '  category = ''' + edtCategory.Text + ''', '
               + '  item = ''' + edtItem.Text + ''', '
               + '  tel1_no = ''' + edtDetailTel1.Text + ''', '
               + '  tel2_no = ''' + edtDetailTel2.Text + ''', '
               + '  fax_no = ''' + edtDetailFax.Text + ''', '
               + '  post = ''' + edtPost.Text + ''', '
               + '  addr = ''' + edtAddress.Text + ''', '
               + '  addr_detail = ''' + edtAddress2.Text + ''', '
               + '  biz_kind = ''' + IntToStr(cmbbxBizKind.ItemIndex+1) + ''', '  //--거래구분  1=도서  2=음반  3=문구  4=잡화  5=기타
               + '  biz_style = ''' + IntToStr(cmbbxBizStyle.ItemIndex) + ''', '  //--매출구분  0=일반특판  1=내부거래  2=인터넷매출 3=영업외매출
               + '  buy_rate = ' + edtBuyRate1.Text + ', '
               + '  mod_date = ''' + xModDate + ''', '
               + '  emp_no = ''' + MainForm.UserCode + ''' '
               + 'where bizcode = ''' + edtBizCode.Text + ''' ';
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      //--BizDe
      xDirect := '0';
      xPurchase := '0';
      xBizStop := '0';
      xReturn := '0';

      SQLText := 'select * from bizde '
               + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
               + '  and bizcode = ''' + edtBizCode.Text + ''' ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if RecordCount = 0 then begin
          xModDate := '';
          SQLText := 'insert into bizde (branchcode, bizcode, manager, tel1, tel2, fax, trans, transback, '
                   + '  buy_rate, avg_rate, offer_rate, limit_money, guaranty_money, '
                   + '  direct_Flag, purchase_flag, bizstop_flag, sendway_flag, '
                   + '  biz_div, buy_div, pay_div, sale_div, pay_kind, main_div, biz_scm, return_div, '
                   + '  locale_code, divbiz_code, email, tax_email, memo, order_branch, '
                   + '  emp_no, reg_date, mod_date) '
                   + 'values ('
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + edtBizCode.Text + ''', '
                   + ' ''' + edtDetailManager.Text + ''', '
                   + ' ''' + edtDetailTel1.Text + ''', '
                   + ' ''' + edtDetailTel2.Text + ''', '
                   + ' ''' + edtDetailFax.Text + ''', '
                   + ' '''', '
                   + ' '''', '
                   + '   ' + edtBuyRate1.Text + ', '
                   + '   0, '
                   + '   ' + edtOfferRate1.Text + ', '
                   + '   0, '
                   + '   0, '
                   + ' ''' + xDirect + ''', '
                   + ' ''' + xPurchase + ''', '
                   + ' ''' + xBizStop + ''', '
                   + ' ''0'', '  //--주문방법  0=팩스주문  1=메일주문
                   + ' ''2'', '
                   + ' ''1'', '
                   + ' ''1'', '
                   + ' ''1'', '
                   + ' ''1'', '
                   + ' ''0'', '  //--거래구분 0=위탁/현매  1=현매
                   + ' ''Y'', '
                   + ' ''' + xReturn + ''', '
                   + ' ''001'', '
                   + ' ''01'', '
                   + ' ''' + edtDetailEmail.Text + ''', '
                   + ' '''', '
                   + ' ''' + edtDetailMemo.Text + ''', '
                   + ' ''' + MainForm.UserBranchCode + ''', '
                   + ' ''' + MainForm.UserCode + ''', '
                   + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                   + ' ''' + xModDate + ''') ';
        end else begin
          xModDate := FormatDateTime('yyyymmdd', Now());
          SQLText := 'update bizde set '
                   + '  Manager = ''' + edtDetailManager.Text + ''', '
                   + '  Tel1 = ''' + edtDetailTel1.Text + ''', '
                   + '  Tel2 = ''' + edtDetailTel2.Text + ''', '
                   + '  Fax = ''' + edtDetailFax.Text + ''', '
                   + '  Email = ''' + edtDetailEmail.Text + ''', '
                   + '  Memo = ''' + edtDetailMemo.Text + ''', '
                   + '  Mod_Date = ''' + xModDate + ''', '
                   + '  Emp_no = ''' + MainForm.UserCode + ''' '
                   + 'where branchcode = ''' + MainForm.UserBranchCode + ''' '
                   + '  and bizcode = ''' + edtBizCode.Text + ''' ';
        end;
      end;
      with dm1.OraQuery10 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        ExecSQL;
      end;

      dm1.OraSession1.Commit;
      Application.MessageBox('거래처정보가 수정되었습니다.', '확인', MB_OK);
      btnCancel.OnClick(Self);
      ModifyDataFetch;
    except
      dm1.OraSession1.Rollback;
      Application.MessageBox('거래처정보 수정에 실패하였습니다.', '확인', MB_OK);
    end;
  end;
end;

procedure TBM134.btnRegistClick(Sender: TObject);
var
  i : Integer;
  xPassword, xModDate : string;
  xBizStop, xDirect, xPurchase, xReturn : string;
begin
  if btnRegist.Tag = 0 then begin
    nInsertCheck := 0;
    btnRegist.Tag := 1;
    btnModify.Enabled := False;
    btnClose.Enabled := False;
    MainPanel.Enabled := False;

    btnRegist.Caption := '등록완료(F8)';
    DetailPanel.Enabled := True;

    //--Biz
    edtBizCode.Clear;
    SQLText := 'select max(bizcode) as maxcode from biz ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if (RecordCount = 0) or (FieldByname('MaxCode').AsString = '') then begin
        edtBizCode.Text := '00001';
      end else begin
        edtBizCode.Text := Format('%5.5d', [StrToInt(FieldByname('MaxCode').AsString) + 1]);
      end;
    end;

    cmbbxBizKind.ItemIndex := 0;
    edtName.Clear;
    edtCeo.Clear;
    edtBizNo.Clear;
    edtIdNo.Clear;
    edtPost.Clear;
    edtAddress.Clear;
    edtItem.Clear;
    edtCategory.Clear;
    edtBuyRate1.Text := '0';
    edtOfferRate1.Text := '0';
    edtPayDate.Clear;
    edtRegDate.Text := FormatDateTime('yyyy-mm-dd', Now());
    edtHomePage.Clear;
    cmbbxBizStyle.ItemIndex := 0;

    //--BizDe
    edtDetailBranchName.Text := MainForm.UserBranchName;
    edtDetailManager.Text := '';
    edtDetailTel1.Text := '';
    edtDetailTel2.Text := '';
    edtDetailFax.Text := '';
    edtDetailEmail.Text := '';
    edtDetailOfferRate.Text := '0';
    edtDetailMemo.Text := '';

    cmbbxBizKind.SetFocus;
  end else if btnRegist.Tag = 1 then begin
    if Length(edtName.Text) = 0 then begin
      Application.MessageBox('거래처명은 필수 입력사항입니다.', '경고', MB_OK);
      Exit;
    end;

    //--Same BizName Insert Error
    SQLText := 'select * from biz where name = ''' + edtName.Text + ''' ';
    with dm1.OraQuery4 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        Application.MessageBox('동일한 거래처명이 존재합니다.', '경고', MB_OK);
        Exit;
      end;
    end;

    nInsertCheck := 1;

    dm1.OraSession1.StartTransaction;
    try
      //--NewBizCode Create
      SQLText := 'select max(bizcode) as maxcode from biz ';
      with dm1.OraQuery8 do begin
        Close;
        SQL.Clear;
        SQL.Text := SQLText;
        Open;
        if (RecordCount = 0) or (FieldByname('MaxCode').AsString = '') then begin
          NewBizCode := '00001';
        end else begin
          NewBizCode := Format('%5.5d', [StrToInt(FieldByname('MaxCode').AsString) + 1]);
        end;
      end;
      edtBizCode.Text := NewBizCode;

      xModDate := '';

      try
        //--Biz
        SQLText := 'insert into biz (bizcode, biz_div, Password, name, ceo, biz_no, id_no, '
                 + ' category, item, tel1_no, tel2_no, fax_no, post, addr, addr_detail, buy_div, '
                 + ' meet_div, gruaranty_money, biz_kind, biz_style, main_div, note_div, note_date, '
                 + ' paybill_kind, pay_div, limit_money, paybill_date, sale_div, buy_rate, sale_state, '
                 + ' tax_email, reg_date, mod_date, emp_no) '
                 + ' values ('
                 + ' ''' + edtBizCode.Text + ''', '
                 + ' ''2'', '
                 + ' ''' + edtName.Text + ''', '
                 + ' ''' + edtName.Text + ''', '
                 + ' ''' + edtCeo.Text + ''', '
                 + ' ''' + edtBizNo.Text + ''', '
                 + ' ''' + edtIdNo.Text + ''', '
                 + ' ''' + edtCategory.Text + ''', '
                 + ' ''' + edtItem.Text + ''', '
                 + ' ''' + edtDetailTel1.Text + ''', '
                 + ' ''' + edtDetailTel2.Text + ''', '
                 + ' ''' + edtDetailFax.Text + ''', '
                 + ' ''' + edtPost.Text + ''', '
                 + ' ''' + edtAddress.Text + ''', '
                 + ' ''' + edtAddress2.Text + ''', '
                 + ' ''0'', '       //--거래구분 0=일반  1=사입
                 + ' ''0'', '      //--계약서여부  0=미계약  1=계약
                 + '   0, '
                 + ' ''' + IntToStr(cmbbxBizKind.ItemIndex+1) + ''', '    //--거래구분  1=도서  2=음반  3=문구  4=잡화  5=기타
                 + ' ''' + IntToStr(cmbbxBizStyle.ItemIndex) + ''', '    //--매출구분  0=특판매출  1=내부거래  2=인터넷매출
                 + ' ''0'', '      //--거래구분 0=위탁/현매  1=현매
                 + ' ''1'', '      //--어음발행여부  0=어음발행  1=어음발행안함
                 + ' ''0'', '                                             //--어음기일  0.업음  1=30일  2=40일  3=60일  4=70일  5=100일
                 + ' ''1'', '      //--결제유형  0=어음  1=현금
                 + ' ''2'', '      //--지불유형  1=공간  2=판매금액  3=한도금액  4=한도(%)  5=월말지불  6=잔고(%)  7=현매
                 + '   0, '
                 + ' ''0'', '      //--지불마감일  0=말일  1=25일
                 + ' ''0'', '      //--매입구분  0=일반  1=판매분
                 + '   0, '
                 + ' ''0'', '      //--거래상태 0=거래  1=보류  2=불가
                 + ' '''', '
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + ' ''' + xModDate + ''', '
                 + ' ''' + MainForm.UserCode + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        //--BizDe
        xDirect := '0';
        xPurchase := '0';
        xBizStop := '0';
        xReturn := '0';

        SQLText := 'insert into bizde (branchcode, bizcode, manager, tel1, tel2, fax, trans, transback, '
                 + '  buy_rate, avg_rate, offer_rate, limit_money, guaranty_money, '
                 + '  direct_Flag, purchase_flag, bizstop_flag, sendway_flag, '
                 + '  biz_div, buy_div, pay_div, sale_div, pay_kind, main_div, biz_scm, return_div, '
                 + '  locale_code, divbiz_code, email, tax_email, memo, order_branch, '
                 + '  emp_no, reg_date, mod_date) '
                 + 'values ('
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + edtBizCode.Text + ''', '
                 + ' ''' + edtDetailManager.Text + ''', '
                 + ' ''' + edtDetailTel1.Text + ''', '
                 + ' ''' + edtDetailTel2.Text + ''', '
                 + ' ''' + edtDetailFax.Text + ''', '
                 + ' '''', '
                 + ' '''', '
                 + '   0, '
                 + '   0, '
                 + '   ' + edtDetailOfferRate.Text + ', '
                 + '   0, '
                 + '   0, '
                 + ' ''' + xDirect + ''', '
                 + ' ''' + xPurchase + ''', '
                 + ' ''' + xBizStop + ''', '
                 + ' ''0'', '  //--주문방법  0=팩스주문  1=메일주문
                 + ' ''2'', '
                 + ' ''1'', '
                 + ' ''1'', '
                 + ' ''1'', '
                 + ' ''1'', '
                 + ' ''0'', '  //--거래구분 0=위탁/현매  1=현매
                 + ' ''Y'', '
                 + ' ''' + xReturn + ''', '
                 + ' ''001'', '
                 + ' ''01'', '
                 + ' ''' + edtDetailEmail.Text + ''', '
                 + ' '''', '
                 + ' ''' + edtDetailMemo.Text + ''', '
                 + ' ''' + MainForm.UserBranchCode + ''', '
                 + ' ''' + MainForm.UserCode + ''', '
                 + ' ''' + FormatDateTime('yyyymmdd', Now()) + ''', '
                 + ' ''' + xModDate + ''') ';
        with dm1.OraQuery10 do begin
          Close;
          SQL.Clear;
          SQL.Text := SQLText;
          ExecSQL;
        end;

        dm1.OraSession1.Commit;
        Application.MessageBox('매출처정보가 등록되었습니다.', '확인', MB_OK);
      except
        dm1.OraSession1.Rollback;
        Application.MessageBox('매출처정보 등록에 실패하였습니다.', '확인', MB_OK);
      end;
    finally
      btnCancel.OnClick(Self);
    end;
  end;
end;

procedure TBM134.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TBM134.btnExcelClick(Sender: TObject);
var
  i : integer;
begin
  GridClear(grdExcel);
  grdExcel.RowCount := grdMain.RowCount;

  with grdMain do begin
    grdExcel.BeginUpdate;
    for i := 1 to RowCount-1 do begin
      grdExcel.Cells[0, i] := Cells[0, i];
      grdExcel.Cells[1, i] := Cells[1, i];
      grdExcel.Cells[2, i] := Cells[2, i];
      grdExcel.Cells[3, i] := Cells[3, i];
      grdExcel.Cells[4, i] := Cells[5, i];
      grdExcel.Cells[5, i] := Copy(Cells[6, i],1,3) + '-' + Copy(Cells[6, i],4,2) + '-' + Copy(Cells[6, i],6,5);
      grdExcel.Cells[6, i] := Cells[8, i];
      grdExcel.Cells[7, i] := Cells[9, i];
      grdExcel.Cells[8, i] := Cells[10, i];
      grdExcel.Cells[9, i] := Cells[11, i];
      grdExcel.Cells[10,i] := Cells[12, i];
      grdExcel.Cells[11,i] := Cells[13, i];
      grdExcel.Cells[12,i] := Cells[15, i];
      grdExcel.Cells[13,i] := Cells[17, i];
      grdExcel.Cells[14,i] := Cells[18, i];
      grdExcel.Cells[15,i] := Cells[19, i];
      grdExcel.Cells[16,i] := Cells[21, i];
      grdExcel.Cells[17,i] := Cells[22, i];
      grdExcel.Cells[18,i] := Cells[23, i];
      grdExcel.Cells[19,i] := Cells[24, i];
      grdExcel.Cells[20,i] := '';
      if Cells[29, i] = '1' then grdExcel.Cells[20,i] := '현매거래처';
      grdExcel.Cells[21,i] := '';
      if Cells[30, i] = '1' then grdExcel.Cells[21,i] := '직거래처';
      grdExcel.Cells[22,i] := '';
      if Cells[31, i] = '1' then grdExcel.Cells[22,i] := '거래종료';
      if Copy(Cells[38, i],1,1) = '=' then begin
        grdExcel.Cells[23,i] := Copy(Cells[38, i],2,Length(Cells[38, i])-1);
      end else begin
        grdExcel.Cells[23,i] := Cells[38, i];
      end;
    end;
    grdExcel.EndUpdate;
  end;

  ExcelExport1(grdMain, AdvGridExcelIO1);
  grdMain.SetFocus;
end;

procedure TBM134.btnFindClick(Sender: TObject);
var
  Allow : Boolean;
begin
  Screen.Cursor := crSQLWait;
  edtFindText.Text := TrimMASK(edtFindText.Text);
  try
    SQLText := 'select b.bizcode, b.name, b.ceo, b.biz_no, b.id_no, b.biz_div, b.biz_kind, '
             + '  b.post, b.addr, b.addr_detail, b.category, b.item, b.homepage, b.buy_rate, b.offer_rate, '
             + '  b.paybill_date, b.biz_style, b.tel1_no, b.tel2_no, b.fax_no, b.emp_no, b.reg_date, '
             + '  b.mod_date, bd.branchcode, bd.bizcode as bizde_bizcode, bd.manager, bd.emp_no, bd.tel1, '
             + '  bd.tel2, bd.fax, bd.reg_date as bizde_reg_date, bd.buy_rate as bizde_buy_rate, '
             + '  bd.offer_rate as bizde_offer_rate, bd.memo, bd.email, bd.mod_date as bizde_mod_date, '
             + '  bd.emp_no as bizde_emp_no, bd.order_branch '
             + 'from (select * from biz where biz_div in (''2'',''3'')) b, '
             + '  (select * from bizde where branchcode = ''' + MainForm.UserBranchCode + ''') bd '
             + 'where b.bizcode = bd.bizcode(+) '
             + '  and b.name like ''%' + edtFindText.Text + '%'' '
             + 'order by b.bizcode, b.name ';
    with dm1.OraQuery1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount <> 0 then begin
        InitDataFetch;
        grdMain.OnRowChanging(grdMain, 0, 1, Allow);
      end else begin
        GridClear(grdMain);
        grdMain.RowCount := 3;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TBM134.cmbbxSelectKindChange(Sender: TObject);
begin
  edtFindText.Clear;
end;

procedure TBM134.cmbbxSelectKindKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    SelectNext(Sender as TWinControl, True, True);
  end;
end;

procedure TBM134.edtBuyRate1Exit(Sender: TObject);
begin
  if Length(edtBuyRate1.Text) = 0 then edtBuyRate1.Text := '0';
end;

procedure TBM134.edtDetailOfferRateExit(Sender: TObject);
begin
  if Length(edtDetailOfferRate.Text) = 0 then edtDetailOfferRate.Text := '0';
end;

procedure TBM134.edtFindTextEnter(Sender: TObject);
begin
  edtFindText.Clear;
end;

procedure TBM134.edtNameExit(Sender: TObject);
begin
  if btnRegist.Tag = 1 then begin
    SQLText := 'select * from biz where name = ''' + edtName.Text + ''' ';
    with dm1.OraQuery8 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQLText;
      Open;
      if RecordCount = 1 then begin
        Application.MessageBox('동일한 이름의 거래처가 존재합니다.', '확인', MB_OK);
      end;
    end;
  end;
end;

procedure TBM134.edtOfferRate1Exit(Sender: TObject);
begin
  if Length(edtOfferRate1.Text) = 0 then edtOfferRate1.Text := '0';
end;

procedure TBM134.edtPayDateKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    edtHomePage.SetFocus;
  end;
end;

procedure TBM134.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TBM134.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (btnRegist.Tag = 0) and (btnModify.Tag = 0) then begin
    CanClose := True;
  end else if btnRegist.Tag = 1 then begin
    Application.MessageBox('등록작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end else if btnModify.Tag = 1 then begin
    Application.MessageBox('수정작업 중입니다.', '확인', MB_OK);
    CanClose := False;
  end;
end;

procedure TBM134.FormCreate(Sender: TObject);
var
  i : integer;
begin
  grdMain.HideColumns(4, 60);
  {
  SQLText := 'select * from branch order by branchcode ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    cmbbxDetailOrderBranch.Clear;
    for i := 0 to RecordCount-1 do begin
      cmbbxDetailOrderBranch.Items.AddObject(FieldByName('Name').AsString, TObject(FieldByName('branchcode').AsInteger));
      Next;
    end;
  end;
  }
  SQLText := 'select * from branch_kind order by kind ';
  with dm1.OraQuery6 do begin
    Close;
    SQL.Clear;
    SQL.Text := SQLText;
    Open;
    //--cmbbxBiz_Div.Clear;
    {
    cmbbxKindCategory.Clear;
    for i := 0 to RecordCount-1 do begin
      //cmbbxBiz_Div.Items.AddObject(FieldByName('kindname').AsString, TObject(FieldByName('kind').AsInteger));
      cmbbxKindCategory.Items.AddObject(FieldByName('kindname').AsString, TObject(FieldByName('kind').AsInteger));
      Next;
    end;
    }
    //--cmbbxBiz_Div.ItemIndex := 0;
    //--cmbbxKindCategory.ItemIndex := 0;
  end;
end;

procedure TBM134.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_F5 : btnFindClick(Self);
    VK_F7 : btnCancelClick(Self);
    VK_F8 : btnRegistClick(Self);
    VK_F9 : btnModifyClick(Self);
  end;
end;

procedure TBM134.FormShow(Sender: TObject);
var
  i : integer;
begin
  lblBranchName.Caption := MainForm.UserBranchName + ' / ' + MainForm.UserNickName;
  DetailPanel.Enabled := False;

  edtFindText.Clear;
  edtFindText.SetFocus;
end;

procedure TBM134.grdDetailCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
  CanEdit := True;
end;

procedure TBM134.grdMainClickSort(Sender: TObject; ACol: Integer);
var
  Allow : Boolean;
begin
  with grdMain do begin
    UnHideColumns(4, 60);
    if ACol in [0, 1] then SortSettings.Column := ACol;
    QSort;
    HideColumns(4, 60);
  end;
  grdMain.OnRowChanging(grdMain, 0, grdMain.Row, Allow);
end;

procedure TBM134.grdMainGetAlignment(Sender: TObject; ARow, ACol: Integer;
  var HAlign: TAlignment; var VAlign: TVAlignment);
begin
  VAlign := vtaCenter;
  if ARow = 0 then HAlign := taCenter;
  if (ARow > 0) and (ACol in [0, 2..4]) then HAlign := taCenter;
  if (ARow > 0) and (ACol = 1) then HAlign := taLeftJustify;
end;

procedure TBM134.grdMainGetFormat(Sender: TObject; ACol: Integer;
  var AStyle: TSortStyle; var aPrefix, aSuffix: string);
begin
  case ACol of
    0..1 : AStyle := ssAlphabetic;
    5..39 : AStyle := ssAlphabetic;
  end;
end;

procedure TBM134.grdMainRowChanging(Sender: TObject; OldRow, NewRow: Integer;
  var Allow: Boolean);
begin
  DetailDataFetch(NewRow);
  grdMain.SetFocus;
end;

procedure TBM134.InitDataFetch;
var
  i : integer;
begin
  Screen.Cursor := crSQLWait;
  GridClear(grdMain);
  with dm1.OraQuery1, grdMain do begin
    First;
    BeginUpdate;
    RowCount := RecordCount + 2;
    for i := 1 to RecordCount do begin
      Cells[0, i] := FieldByName('bizcode').AsString;
      Cells[1, i] := FieldByName('name').AsString;
      case FieldByname('biz_kind').AsInteger of
        1 : Cells[2, i] := '도서';
        2 : Cells[2, i] := '음반';
        3 : Cells[2, i] := '문구';
        4 : Cells[2, i] := '잡화';
        5 : Cells[2, i] := '기타';
      end;
      //--Ints[2, i] := FieldByName('biz_kind').AsInteger-1;
      
      //--Hide Column (Biz)
      Cells[5, i] := FieldByName('ceo').AsString;
      Cells[6, i] := FieldByName('biz_no').AsString;
      Cells[7, i] := FieldByName('id_no').AsString;
      Cells[8, i] := FieldByName('post').AsString;
      Cells[9, i] := FieldByName('addr').AsString;
      Cells[10,i] := FieldByName('category').AsString;
      Cells[11,i] := FieldByName('item').AsString;
      Cells[12,i] := FieldByName('buy_rate').AsString;
      Cells[13,i] := FieldByName('offer_rate').AsString;
      Cells[14,i] := FieldByName('paybill_date').AsString;
      Cells[15,i] := Copy(FieldByName('reg_date').AsString,1,4) + '-'
                   + Copy(FieldByName('reg_date').AsString,5,2) + '-'
                   + Copy(FieldByName('reg_date').AsString,7,2);
      Cells[16,i] := FieldByName('homepage').AsString;
      Cells[17,i] := FieldByName('addr_detail').AsString;
      
      Cells[40,i] := FieldByName('biz_kind').AsString;
      Cells[41,i] := FieldByName('biz_style').AsString;
      Cells[46,i] := FieldByName('tel1_no').AsString;
      Cells[47,i] := FieldByName('tel2_no').AsString;
      Cells[48,i] := FieldByName('fax_no').AsString;
      Cells[49,i] := FieldByName('addr_detail').AsString;

      //--Hide Column (BizDe)
      Cells[20,i] := MainForm.UserBranchName;
      Cells[21,i] := FieldByName('manager').AsString;
      Cells[22,i] := FieldByName('tel1').AsString;
      Cells[23,i] := FieldByName('tel2').AsString;
      Cells[24,i] := FieldByName('fax').AsString;
      Cells[25,i] := FieldByName('email').AsString;
      Cells[26,i] := FieldByName('bizde_buy_rate').AsString;
      Cells[27,i] := FieldByName('bizde_offer_rate').AsString;
      Cells[36,i] := FieldByName('order_branch').AsString;
      Cells[38,i] := StringReplace(FieldByName('memo').AsString, #10#10, #13, [rfReplaceAll]);
      Cells[39,i] := FieldByName('bizde_bizcode').AsString;
      Next;
    end;
    EndUpdate;
    for i := 0 to 4 do Cells[i, RowCount-1] := '';
    Cells[1, RowCount-1] := '거래처수 : ' + FormatFloat('#,##0', RecordCount) + ' 건';
    FloatingFooter.Invalidate;
  end;
end;

procedure TBM134.ModifyDataFetch;
var
  CurRow : integer;
begin
  CurRow := grdMain.Row;
  btnFind.OnClick(Self);
  grdMain.Row := CurRow;
end;

procedure TBM134.Report130GetValue(const VarName: string; var Value: Variant);
begin
  if CompareText(VarName, 'branch') = 0 then  Value := '지점명 : ' + lblBranchName.Caption;
  if CompareText(VarName, 'kind2') = 0 then  Value := '거래처명 : 전체';
  if CompareText(VarName, 'pdate') = 0 then  Value := '출력일자 : ' + HFormatDate(Now());

  if CompareText(VarName, 'no') = 0 then Value := StringArray[0][StringDS130.RecNo];
  if CompareText(VarName, 'bizcode') = 0 then Value := StringArray[1][StringDS130.RecNo];
  if CompareText(VarName, 'bizname') = 0 then Value := StringArray[2][StringDS130.RecNo];
  if CompareText(VarName, 'bizkind') = 0 then Value := StringArray[3][StringDS130.RecNo];
  if CompareText(VarName, 'tel1') = 0 then Value := StringArray[4][StringDS130.RecNo];
  if CompareText(VarName, 'tel2') = 0 then Value := StringArray[5][StringDS130.RecNo];
  if CompareText(VarName, 'fax') = 0 then Value := StringArray[6][StringDS130.RecNo];
  if StringArray[7][StringDS130.RecNo] = '0' then begin
    if CompareText(VarName, 'purchase_text') = 0 then Value := '';
  end else begin
    if CompareText(VarName, 'purchase_text') = 0 then Value := '현매';
  end;
  if StringArray[8][StringDS130.RecNo] = '0' then begin
    if CompareText(VarName, 'direct_text') = 0 then Value := '';
  end else begin
    if CompareText(VarName, 'direct_text') = 0 then Value := '직거래';
  end;
  if StringArray[9][StringDS130.RecNo] = '0' then begin
    if CompareText(VarName, 'bizstop_text') = 0 then Value := '';
  end else begin
    if CompareText(VarName, 'bizstop_text') = 0 then Value := '거래종료';
  end;
end;

procedure TBM134.RightMessage(var message: TMessage);
begin
  Self.Tag := message.WParam;
  if Self.Tag = 2 then HideControl([btnRegist, btnModify, btnCancel]);
  if Self.Tag = 2 then grdMain.ControlLook.NoDisabledButtonLook := False;
end;

procedure TBM134.btnPostFindClick(Sender: TObject);
begin
  PostFind := TPostFind.Create(Self);
  try
    PostFind.ShowModal;
  finally
    if PostFind.ModalResult = mrOK then begin
      Self.edtPost.Text := StringReplace(PostFind.txtPostCode,'-', '', [rfReplaceAll]);
      Self.edtAddress.Text := PostFind.txtAddress;
    end;
    PostFind.Free;
    edtAddress.SetFocus;
    edtAddress.SelStart := Length(edtAddress.Text);
  end;
end;

procedure TBM134.btnPreviewClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[22,i];
      StringArray[5, aIndex] := Cells[23,i];
      StringArray[6, aIndex] := Cells[24,i];
      StringArray[7, aIndex] := Cells[29,i];
      StringArray[8, aIndex] := Cells[30,i];
      StringArray[9, aIndex] := Cells[31,i];
    end;
    StringDS130.RangeEnd := reCount;
    StringDS130.RangeEndCount := iRow;
    Report130.ShowReport;
    //--Report130.PrepareReport();
    //--Report130.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM134.btnPrintClick(Sender: TObject);
var
  i, aIndex, iRow : integer;
begin
  if Length(grdMain.Cells[0,1]) = 0 then Exit;

  with grdMain do begin
    iRow := RowCount-Integer(FloatingFooter.Visible)-FixedRows;
    SetLength(StringArray, 10, iRow);
    for i := 1 to iRow do begin
      aIndex := i-1;
      StringArray[0, aIndex] := Cells[0, i];
      StringArray[1, aIndex] := Cells[1, i];
      StringArray[2, aIndex] := Cells[2, i];
      StringArray[3, aIndex] := Cells[3, i];
      StringArray[4, aIndex] := Cells[22,i];
      StringArray[5, aIndex] := Cells[23,i];
      StringArray[6, aIndex] := Cells[24,i];
      StringArray[7, aIndex] := Cells[29,i];
      StringArray[8, aIndex] := Cells[30,i];
      StringArray[9, aIndex] := Cells[31,i];
    end;
    StringDS130.RangeEnd := reCount;
    StringDS130.RangeEndCount := iRow;
    //--Report130.ShowReport;
    Report130.PrepareReport();
    Report130.Print;
    StringArray := Nil;
  end;
  grdMain.SetFocus;
end;

procedure TBM134.DetailDataFetch(iRow: Integer);
var
  i : integer;
  xBizCode : string;
begin
  with grdMain do begin
    //--Base info
    edtBizCode.Text := Cells[0, iRow];
    edtName.Text := Cells[1, iRow];
    cmbbxBizKind.ItemIndex := Ints[40, iRow]-1;
    cmbbxBizStyle.ItemIndex := Ints[41, iRow];

    edtCeo.Text := Cells[5, iRow];
    edtBizNo.Text := Cells[6, iRow];
    edtIdNo.Text := Cells[7, iRow];
    edtPost.Text := Cells[8, iRow];
    edtAddress.Text := Cells[9, iRow];
    edtAddress2.Text := Cells[17, iRow];
    edtCategory.Text := Cells[10, iRow];
    edtItem.Text := Cells[11, iRow];
    edtBuyRate1.Text := Cells[12, iRow];
    edtOfferRate1.Text := Cells[13, iRow];
    edtPayDate.Text := Cells[14, iRow];
    edtRegDate.Text := Cells[15, iRow];
    edtHomePage.Text := Cells[16, iRow];

    //--Branch Info
    if Length(Cells[39, iRow]) <> 0 then begin
      edtDetailBranchName.Text := Cells[20, iRow];
      edtDetailManager.Text := Cells[21, iRow];
      edtDetailTel1.Text := Cells[22, iRow];
      edtDetailTel2.Text := Cells[23, iRow];
      edtDetailFax.Text := TrimMASK(Cells[24, iRow]);
      edtDetailEmail.Text := Cells[25, iRow];
      edtDetailOfferRate.Text := Cells[27, iRow];
      edtDetailMemo.Text := Cells[38, iRow];
    end else begin
      edtDetailBranchName.Text := Cells[20, iRow];
      edtDetailManager.Text := '';
      edtDetailTel1.Text := '';
      edtDetailTel2.Text := '';
       edtDetailFax.Text := '';
      edtDetailEmail.Text := '';
      edtDetailOfferRate.Text := '';
      edtDetailMemo.Text := '';
    end;
  end;
  grdMain.SetFocus;
end;

end.
